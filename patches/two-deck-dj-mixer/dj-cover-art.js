// Node for Max. Pull a local cover out of a tag without reading the audio data.
const fs = require("node:fs/promises");
const os = require("node:os");
const path = require("node:path");
const max = require("max-api");

const maxTagBytes = 24 * 1024 * 1024;
const revisions = new Map();
const extracted = new Set();
let directory;

async function read(handle, offset, length) {
    if (length <= 0 || length > maxTagBytes) return Buffer.alloc(0);
    const bytes = Buffer.alloc(length);
    const { bytesRead } = await handle.read(bytes, 0, length, offset);
    return bytes.subarray(0, bytesRead);
}

function syncSafe(bytes, offset) {
    return bytes[offset] * 0x200000 + bytes[offset + 1] * 0x4000 + bytes[offset + 2] * 0x80 + bytes[offset + 3];
}

function skipTerminator(bytes, start, wide) {
    const size = wide ? 2 : 1;
    for (let cursor = start; cursor + size <= bytes.length; cursor += size) {
        if (!bytes[cursor] && (!wide || !bytes[cursor + 1])) return cursor + size;
    }
    return bytes.length;
}

function removeUnsynchronization(bytes) {
    const output = Buffer.alloc(bytes.length);
    let length = 0;
    for (let i = 0; i < bytes.length; i++) {
        output[length++] = bytes[i];
        if (bytes[i] === 255 && bytes[i + 1] === 0) i++;
    }
    return output.subarray(0, length);
}

function parseId3(bytes, major, flags) {
    if (major < 2 || major > 4 || (major === 2 && flags & 0x40)) return null;
    if (major < 4 && flags & 0x80) bytes = removeUnsynchronization(bytes);
    const headerSize = major === 2 ? 6 : 10;
    let offset = 0;
    let fallback;
    if (major > 2 && flags & 0x40 && bytes.length >= 4) {
        offset = major === 4 ? syncSafe(bytes, 0) : bytes.readUInt32BE(0) + 4;
    }
    while (offset + headerSize <= bytes.length) {
        const name = bytes.toString("ascii", offset, offset + (major === 2 ? 3 : 4));
        if (!/^[A-Z0-9]+$/.test(name)) break;
        const size = major === 2 ? bytes.readUIntBE(offset + 3, 3) :
            major === 3 ? bytes.readUInt32BE(offset + 4) : syncSafe(bytes, offset + 4);
        const formatFlags = major === 2 ? 0 : bytes[offset + 9];
        const start = offset + headerSize;
        offset = start + size;
        if (!size || offset > bytes.length) break;
        if (name !== "APIC" && name !== "PIC") continue;
        if ((major === 3 && formatFlags & 0xe0) || (major === 4 && formatFlags & 0x4c)) continue;
        let frame = bytes.subarray(start, offset);
        if (major === 4 && ((flags & 0x80) || (formatFlags & 2))) frame = removeUnsynchronization(frame);
        if (major === 4 && formatFlags & 1) frame = frame.subarray(4);
        const typeAt = major === 2 ? 4 : skipTerminator(frame, 1, false);
        const picture = frame.subarray(skipTerminator(frame, typeAt + 1, frame[0] === 1 || frame[0] === 2));
        if (!imageExtension(picture)) continue;
        if (frame[typeAt] === 3) return picture;
        if (!fallback) fallback = picture;
    }
    return fallback;
}

function flacPicture(bytes) {
    if (bytes.length < 32) return null;
    const detail = 8 + bytes.readUInt32BE(4);
    if (detail + 4 > bytes.length) return null;
    const sizeAt = detail + 4 + bytes.readUInt32BE(detail) + 16;
    if (sizeAt + 4 > bytes.length) return null;
    const start = sizeAt + 4;
    const end = start + bytes.readUInt32BE(sizeAt);
    return end <= bytes.length ? bytes.subarray(start, end) : null;
}

async function readFlac(handle, end) {
    let offset = 4;
    let fallback;
    while (offset + 4 <= end) {
        const header = await read(handle, offset, 4);
        if (header.length !== 4) break;
        const length = header.readUIntBE(1, 3);
        offset += 4;
        if (offset + length > end) break;
        if ((header[0] & 127) === 6) {
            const bytes = await read(handle, offset, length);
            const picture = flacPicture(bytes);
            if (picture && imageExtension(picture)) {
                if (bytes.readUInt32BE(0) === 3) return picture;
                if (!fallback) fallback = picture;
            }
        }
        offset += length;
        if (header[0] & 128) break;
    }
    return fallback;
}

async function readMp4(handle, offset, end, parents) {
    if (!parents.length) return null;
    while (offset + 8 <= end) {
        const header = await read(handle, offset, Math.min(16, end - offset));
        if (header.length < 8) break;
        const shortSize = header.readUInt32BE(0);
        const extended = shortSize === 1;
        if (extended && header.length !== 16) break;
        const headerSize = extended ? 16 : 8;
        const size = extended ? Number(header.readBigUInt64BE(8)) : shortSize || end - offset;
        if (!Number.isSafeInteger(size) || size < headerSize || offset + size > end) break;
        const name = header.toString("latin1", 4, 8);
        if (parents[0].includes(name)) {
            const start = offset + headerSize + (name === "meta" ? 4 : 0);
            const picture = name === "data"
                ? await read(handle, start + 8, size - headerSize - 8)
                : await readMp4(handle, start, offset + size, parents.slice(1));
            if (picture && imageExtension(picture)) return picture;
        }
        offset += size;
    }
    return null;
}

function imageExtension(bytes) {
    if (bytes.length < 8) return "";
    if (bytes[0] === 0xff && bytes[1] === 0xd8 && bytes[2] === 0xff) return ".jpg";
    if (bytes.subarray(0, 8).equals(Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]))) return ".png";
    return "";
}

async function readCover(file) {
    const handle = await fs.open(file, "r");
    try {
        const { size } = await handle.stat();
        const head = await read(handle, 0, Math.min(size, 12));
        if (head.length >= 10 && head.toString("ascii", 0, 3) === "ID3") {
            const tag = await read(handle, 10, Math.min(syncSafe(head, 6), size - 10));
            return parseId3(tag, head[3], head[5]);
        }
        if (head.toString("ascii", 0, 4) === "fLaC") return await readFlac(handle, size);
        if (head.toString("ascii", 4, 8) === "ftyp") {
            const moov = [["moov"], ["udta"], ["meta"], ["ilst"], ["covr"], ["data"]];
            return await readMp4(handle, 0, size, moov) ||
                await readMp4(handle, 0, size, moov.filter((_, index) => index !== 1));
        }
        return null;
    } finally {
        await handle.close();
    }
}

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
        const artwork = await readCover(parts.join(" "));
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
