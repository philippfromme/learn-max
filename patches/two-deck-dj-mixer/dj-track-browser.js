// Node for Max. Keep the folder index in memory and send one result page at a time.
const fs = require("node:fs/promises");
const { rmSync } = require("node:fs");
const os = require("node:os");
const path = require("node:path");
const { pathToFileURL } = require("node:url");
const max = require("max-api");
const { imageExtension, readTrackCover, readTrackTags } = require("./dj-audio-tags");

const extensions = new Set([".aif", ".aiff", ".aifc", ".flac", ".m4a", ".mp3", ".wav", ".wave"]);
const pageSize = 30;
const collator = new Intl.Collator(undefined, { numeric: true, sensitivity: "base" });
let scanId = 0;
let nextTrackId = 1;
let scanning = false;
let folder = "";
let tracks = [];
let byId = new Map();
let activeRequest = 0;
let coverDirectory;
let coverDirectoryReady;
const coverFiles = new Set();

process.once("exit", () => {
    if (!coverDirectory) return;
    try {
        rmSync(coverDirectory, { recursive: true, force: true });
    } catch {
        // Shutdown can overlap with the browser releasing an image.
    }
});

function clearCovers() {
    for (const file of coverFiles) fs.unlink(file).catch(() => {});
    coverFiles.clear();
}

async function publishCover(track, request, serial, revision) {
    const isCurrent = () => serial === activeRequest && revision === scanId;
    try {
        const artwork = await readTrackCover(track.file);
        if (!artwork || !isCurrent()) return;
        if (!coverDirectoryReady) {
            coverDirectoryReady = fs.mkdtemp(path.join(os.tmpdir(), "max-dj-browser-covers-"))
                .then(directory => { coverDirectory = directory; return directory; })
                .catch(error => { coverDirectoryReady = undefined; throw error; });
        }
        const directory = await coverDirectoryReady;
        if (!isCurrent()) return;
        const file = path.join(directory, serial + "-" + track.id + imageExtension(artwork));
        await fs.writeFile(file, artwork);
        if (!isCurrent()) {
            await fs.unlink(file);
            return;
        }
        coverFiles.add(file);
        await max.outlet("result_cover", request, track.id, pathToFileURL(file).href);
    } catch {
        // Artwork is optional. Leave the placeholder if the file or image cannot be read.
    }
}

function searchKey(value) {
    return value.normalize("NFKD").replace(/\p{M}/gu, "").toLowerCase();
}

function shuffledTracks() {
    // Sample without replacement, keeping only the swaps needed for this page.
    const swaps = new Map();
    const sample = [];
    for (let remaining = tracks.length; remaining > 0 && sample.length < pageSize; remaining--) {
        const index = Math.floor(Math.random() * remaining);
        const last = remaining - 1;
        sample.push(tracks[swaps.get(index) ?? index]);
        swaps.set(index, swaps.get(last) ?? last);
        swaps.delete(last);
    }
    return sample;
}

function searchTracks(query) {
    const terms = searchKey(query.trim()).split(/\s+/).filter(Boolean);
    if (!terms.length) return tracks;
    return tracks.filter(track => terms.every(term => track.search.includes(term)));
}

async function* filesIn(directory, currentScan) {
    const directories = [directory];
    while (directories.length && currentScan === scanId) {
        const next = directories.pop();
        let entries;
        try {
            entries = await fs.readdir(next, { withFileTypes: true });
        } catch (error) {
            if (next === directory) throw error;
            continue;
        }
        for (const entry of entries) {
            if (currentScan !== scanId) return;
            const file = path.join(next, entry.name);
            if (entry.isDirectory()) directories.push(file);
            if (entry.isFile() && !entry.name.startsWith("._") &&
                extensions.has(path.extname(entry.name).toLowerCase())) yield file;
        }
    }
}

async function indexTrack(file, directory) {
    // Missing or damaged tags should not hide a playable file.
    const tags = await readTrackTags(file).catch(() => ({}));
    const title = tags.title || path.basename(file, path.extname(file));
    const artist = tags.artist || "";
    const album = tags.album || "";
    return {
        id: nextTrackId++, file, title, artist, album,
        relativePath: path.relative(directory, file),
        search: searchKey([title, artist, album].join(" "))
    };
}

max.addHandler("scan", async (...parts) => {
    const requested = parts.join(" ");
    if (!requested || !path.isAbsolute(requested)) return;
    const currentScan = ++scanId;
    clearCovers();
    scanning = true;
    folder = path.normalize(requested);
    tracks = [];
    byId = new Map();
    const directory = folder;
    await max.outlet("scan_begin", directory);
    const found = [];
    let batch = [];
    try {
        for await (const file of filesIn(directory, currentScan)) {
            batch.push(file);
            if (batch.length < 12) continue;
            for (const track of await Promise.all(batch.map(file => indexTrack(file, directory)))) found.push(track);
            batch = [];
            if (currentScan !== scanId) return;
            if (found.length % 96 === 0) await max.outlet("scan_progress", found.length);
        }
        for (const track of await Promise.all(batch.map(file => indexTrack(file, directory)))) found.push(track);
        if (currentScan !== scanId) return;
        found.sort((a, b) => collator.compare(a.title, b.title) ||
            collator.compare(a.artist, b.artist) || collator.compare(a.relativePath, b.relativePath));
        tracks = found;
        byId = new Map(tracks.map(track => [track.id, track]));
        scanning = false;
        await max.outlet("scan_end", directory, tracks.length);
    } catch (error) {
        if (currentScan !== scanId) return;
        scanning = false;
        folder = "";
        max.post("DJ Track Browser: " + error.message);
        await max.outlet("browser_error", "Could not read the selected folder.");
    }
});

max.addHandler("browser_ready", async () => {
    if (scanning) await max.outlet("scan_begin", folder);
    else if (folder) await max.outlet("scan_end", folder, tracks.length);
});

max.addHandler("browse", async (request, requestedPage, mode, ...query) => {
    if (!Number.isInteger(request) || !Number.isInteger(requestedPage) || scanning) return;
    const revision = scanId;
    const serial = ++activeRequest;
    clearCovers();
    const matching = mode === "shuffle" ? shuffledTracks() : searchTracks(query.join(" "));
    const page = Math.max(0, Math.min(requestedPage, Math.ceil(matching.length / pageSize) - 1));
    const pageTracks = matching.slice(page * pageSize, (page + 1) * pageSize);
    await max.outlet("result_begin", request, page, matching.length, tracks.length, pageSize);
    for (const track of pageTracks) {
        if (serial !== activeRequest || revision !== scanId) return;
        await max.outlet("result_track", request, track.id, track.title.slice(0, 512),
            track.artist.slice(0, 512), track.album.slice(0, 512), track.relativePath);
    }
    if (serial !== activeRequest || revision !== scanId) return;
    await max.outlet("result_end", request);

    // Populate artwork after the rows can already be searched, scrolled and loaded.
    for (let offset = 0; offset < pageTracks.length; offset += 4) {
        if (serial !== activeRequest || revision !== scanId) return;
        await Promise.all(pageTracks.slice(offset, offset + 4)
            .map(track => publishCover(track, request, serial, revision)));
    }
});

max.addHandler("load_track", async (deck, id) => {
    if (deck !== "a" && deck !== "b") return;
    const track = byId.get(id);
    if (!track) return;
    try {
        await fs.access(track.file);
        if (byId.get(id) !== track) return;
        const filename = path.sep === "\\" ? track.file.replace(/\\/g, "/") : track.file;
        await max.outlet("deck_" + deck, filename);
        await max.outlet("load_requested", deck, track.title.slice(0, 512));
    } catch (_) {
        await max.outlet("browser_error", "This file is unavailable. Choose the folder again to refresh the list.");
    }
});
