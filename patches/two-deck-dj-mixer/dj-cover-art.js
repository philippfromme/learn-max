// Node for Max. Pull a local cover out of a tag without reading the audio data.
const fs = require("node:fs/promises");
const os = require("node:os");
const path = require("node:path");
const max = require("max-api");

const { readTrackCover, imageExtension } = require("./dj-audio-tags");
const revisions = new Map();
const extracted = new Set();
let directory;

async function release(file) {
    if (!extracted.delete(file)) return;
    await fs.unlink(file).catch(() => {});
}

max.addHandler("release", release);
max.addHandler("load", async (deck, ...parts) => {
    if (deck !== "a" && deck !== "b") return;
    const revision = (revisions.get(deck) || 0) + 1;
    revisions.set(deck, revision);
    await max.outlet(deck, "cover");
    let output;
    try {
        const artwork = await readTrackCover(parts.join(" "));
        if (!artwork || revisions.get(deck) !== revision) return;
        const extension = imageExtension(artwork);
        if (!extension) return;
        if (!directory) directory = fs.mkdtemp(path.join(os.tmpdir(), "max-dj-covers-"));
        output = path.join(await directory, deck + "-" + revision + extension).replace(/\\/g, "/");
        await fs.writeFile(output, artwork);
        extracted.add(output);
        if (revisions.get(deck) === revision) await max.outlet(deck, "cover", output);
        else await release(output);
    } catch (error) {
        if (output) await release(output);
        max.post("DJ cover art: " + error.message);
    }
});
