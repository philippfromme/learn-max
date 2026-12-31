// Read tagged containers without loading their audio payloads into memory.
const fs = require("node:fs/promises");
const maxTagBytes = 24 * 1024 * 1024;
const id3Names = {
    TIT2: "title", TT2: "title", TPE1: "artist", TP1: "artist",
    TALB: "album", TAL: "album"
};
const mp4Names = { "©nam": "title", "©ART": "artist", "©alb": "album", aART: "albumArtist" };
const riffNames = { INAM: "title", IART: "artist", IPRD: "album" };

async function read(handle, offset, length) {
    if (!Number.isSafeInteger(length) || length <= 0 || length > maxTagBytes) return Buffer.alloc(0);
    const bytes = Buffer.alloc(length);
    const { bytesRead } = await handle.read(bytes, 0, length, offset);
    return bytes.subarray(0, bytesRead);
}

function syncSafe(bytes, offset) {
    return bytes[offset] * 0x200000 + bytes[offset + 1] * 0x4000 + bytes[offset + 2] * 0x80 + bytes[offset + 3];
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

function* id3Frames(bytes, major, flags) {
    if (major < 2 || major > 4 || (major === 2 && flags & 0x40)) return;
    if (major < 4 && flags & 0x80) bytes = removeUnsynchronization(bytes);
    const nameSize = major === 2 ? 3 : 4;
    const headerSize = major === 2 ? 6 : 10;
    let offset = 0;
    if (major > 2 && flags & 0x40 && bytes.length >= 4) {
        offset = major === 4 ? syncSafe(bytes, 0) : bytes.readUInt32BE(0) + 4;
    }
    while (offset + headerSize <= bytes.length) {
        const name = bytes.toString("ascii", offset, offset + nameSize);
        if (!/^[A-Z0-9]+$/.test(name)) break;
        const size = major === 2 ? bytes.readUIntBE(offset + 3, 3) :
            major === 3 ? bytes.readUInt32BE(offset + 4) : syncSafe(bytes, offset + 4);
        const formatFlags = major === 2 ? 0 : bytes[offset + 9];
        const start = offset + headerSize;
        offset = start + size;
        if (!size || offset > bytes.length) break;
        if ((major === 3 && formatFlags & 0xe0) || (major === 4 && formatFlags & 0x4c)) continue;
        let frame = bytes.subarray(start, offset);
        if (major === 4 && ((flags & 0x80) || (formatFlags & 2))) frame = removeUnsynchronization(frame);
        if (major === 4 && formatFlags & 1) frame = frame.subarray(4);
        yield { name, frame };
    }
}

async function readId3(handle, offset, end) {
    const header = await read(handle, offset, Math.min(10, end - offset));
    if (header.length !== 10 || header.toString("ascii", 0, 3) !== "ID3") return [];
    const tag = await read(handle, offset + 10, Math.min(syncSafe(header, 6), end - offset - 10));
    return id3Frames(tag, header[3], header[5]);
}

async function* flacBlocks(handle, end) {
    let offset = 4;
    while (offset + 4 <= end) {
        const header = await read(handle, offset, 4);
        if (header.length !== 4) break;
        const length = header.readUIntBE(1, 3);
        offset += 4;
        if (offset + length > end) break;
        yield { name: header[0] & 127, start: offset, end: offset + length };
        offset += length;
        if (header[0] & 128) break;
    }
}

async function* mp4Atoms(handle, offset, end) {
    while (offset + 8 <= end) {
        const header = await read(handle, offset, Math.min(16, end - offset));
        if (header.length < 8) break;
        const shortSize = header.readUInt32BE(0);
        const extended = shortSize === 1;
        if (extended && header.length !== 16) break;
        const headerSize = extended ? 16 : 8;
        const size = extended ? Number(header.readBigUInt64BE(8)) : shortSize || end - offset;
        if (!Number.isSafeInteger(size) || size < headerSize || offset + size > end) break;
        yield { name: header.toString("latin1", 4, 8), start: offset + headerSize, end: offset + size };
        offset += size;
    }
}

async function* mp4Metadata(handle, end) {
    for await (const movie of mp4Atoms(handle, 0, end)) {
        if (movie.name !== "moov") continue;
        yield* mp4Items(handle, movie.start, movie.end);
        break;
    }
}

async function* mp4Items(handle, start, end, allowUserData = true) {
    for await (const atom of mp4Atoms(handle, start, end)) {
        if (atom.name === "udta" && allowUserData) {
            yield* mp4Items(handle, atom.start, atom.end, false);
        }
        if (atom.name !== "meta") continue;
        for await (const list of mp4Atoms(handle, atom.start + 4, atom.end)) {
            if (list.name !== "ilst") continue;
            for await (const item of mp4Atoms(handle, list.start, list.end)) {
                for await (const data of mp4Atoms(handle, item.start, item.end)) {
                    if (data.name === "data" && data.end - data.start >= 8) {
                        yield { name: item.name, start: data.start + 8, end: data.end };
                        break;
                    }
                }
            }
        }
    }
}

function put(tags, field, value) {
    if (!field || tags[field]) return;
    const cleaned = value.replace(/[\u0000-\u001f]/g, " ").trim().replace(/ +/g, " ");
    if (cleaned) tags[field] = cleaned;
}

function id3Text(frame) {
    const payload = frame.subarray(1);
    if (frame[0] === 0) return payload.toString("latin1");
    if (frame[0] === 3) return payload.toString("utf8");
    if (frame[0] === 1 || frame[0] === 2) {
        const littleEndian = frame[0] === 1 && payload[0] === 255 && payload[1] === 254;
        return new TextDecoder(littleEndian ? "utf-16le" : "utf-16be").decode(payload);
    }
    return "";
}

function readVorbisComments(bytes, tags) {
    if (bytes.length < 8) return;
    let offset = 4 + bytes.readUInt32LE(0);
    if (offset + 4 > bytes.length) return;
    const count = bytes.readUInt32LE(offset);
    offset += 4;
    for (let i = 0; i < count && offset + 4 <= bytes.length; i++) {
        const length = bytes.readUInt32LE(offset);
        offset += 4;
        if (offset + length > bytes.length) break;
        const entry = bytes.toString("utf8", offset, offset + length);
        offset += length;
        const separator = entry.indexOf("=");
        if (separator <= 0) continue;
        const key = entry.slice(0, separator).toUpperCase();
        const field = { TITLE: "title", ARTIST: "artist", ALBUM: "album", ALBUMARTIST: "albumArtist" }[key];
        if (typeof field === "string") put(tags, field, entry.slice(separator + 1));
    }
}

async function* chunks(handle, start, end, littleEndian) {
    let offset = start;
    while (offset + 8 <= end) {
        const header = await read(handle, offset, 8);
        if (header.length !== 8) break;
        const size = littleEndian ? header.readUInt32LE(4) : header.readUInt32BE(4);
        const data = offset + 8;
        if (data + size > end) break;
        yield { name: header.toString("ascii", 0, 4), start: data, end: data + size };
        offset = data + size + size % 2;
    }
}

async function readChunkTags(handle, end, wave, tags) {
    for await (const chunk of chunks(handle, 12, end, wave)) {
        if (chunk.name.toLowerCase() === "id3 ") {
            for (const { name, frame } of await readId3(handle, chunk.start, chunk.end)) {
                const field = id3Names[name];
                if (field) put(tags, field, id3Text(frame));
            }
        } else if (wave && chunk.name === "LIST") {
            const listType = await read(handle, chunk.start, Math.min(4, chunk.end - chunk.start));
            if (listType.toString("ascii") !== "INFO") continue;
            for await (const info of chunks(handle, chunk.start + 4, chunk.end, true)) {
                const field = riffNames[info.name];
                if (!field) continue;
                const bytes = await read(handle, info.start, info.end - info.start);
                put(tags, field, bytes.toString("latin1"));
            }
        } else if (!wave && (chunk.name === "NAME" || chunk.name === "AUTH")) {
            const bytes = await read(handle, chunk.start, chunk.end - chunk.start);
            put(tags, chunk.name === "NAME" ? "title" : "artist", bytes.toString("latin1"));
        }
    }
}

async function readTrackTags(file) {
    const tags = {};
    const handle = await fs.open(file, "r");
    try {
        const { size } = await handle.stat();
        const head = await read(handle, 0, Math.min(12, size));
        const format = head.toString("ascii", 0, 4);
        if (head.toString("ascii", 0, 3) === "ID3") {
            for (const { name, frame } of await readId3(handle, 0, size)) {
                const field = id3Names[name];
                if (field) put(tags, field, id3Text(frame));
            }
        }
        if (format === "fLaC") {
            for await (const block of flacBlocks(handle, size)) {
                if (block.name !== 4) continue;
                readVorbisComments(await read(handle, block.start, block.end - block.start), tags);
                break;
            }
        } else if (head.toString("ascii", 4, 8) === "ftyp") {
            for await (const item of mp4Metadata(handle, size)) {
                const field = mp4Names[item.name];
                if (!field) continue;
                const bytes = await read(handle, item.start, item.end - item.start);
                put(tags, field, bytes.toString("utf8"));
            }
        } else if ((format === "RIFF" && head.toString("ascii", 8, 12) === "WAVE") ||
            (format === "FORM" && ["AIFF", "AIFC"].includes(head.toString("ascii", 8, 12)))) {
            await readChunkTags(handle, size, format === "RIFF", tags);
        } else if (size >= 128 && /\.mp3$/i.test(file) && (!tags.title || !tags.artist || !tags.album)) {
            const footer = await read(handle, size - 128, 128);
            if (footer.toString("ascii", 0, 3) === "TAG") {
                put(tags, "title", footer.toString("latin1", 3, 33));
                put(tags, "artist", footer.toString("latin1", 33, 63));
                put(tags, "album", footer.toString("latin1", 63, 93));
            }
        }
        return { title: tags.title, artist: tags.artist || tags.albumArtist, album: tags.album };
    } finally {
        await handle.close();
    }
}

function skipTerminator(bytes, start, wide) {
    const size = wide ? 2 : 1;
    for (let cursor = start; cursor + size <= bytes.length; cursor += size) {
        if (!bytes[cursor] && (!wide || !bytes[cursor + 1])) return cursor + size;
    }
    return bytes.length;
}

function id3Cover(frames) {
    let fallback;
    for (const { name, frame } of frames) {
        if (name !== "APIC" && name !== "PIC") continue;
        const typeAt = name === "PIC" ? 4 : skipTerminator(frame, 1, false);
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

async function flacCover(handle, end) {
    let fallback;
    for await (const block of flacBlocks(handle, end)) {
        if (block.name !== 6) continue;
        const bytes = await read(handle, block.start, block.end - block.start);
        const picture = flacPicture(bytes);
        if (!picture || !imageExtension(picture)) continue;
        if (bytes.readUInt32BE(0) === 3) return picture;
        if (!fallback) fallback = picture;
    }
    return fallback;
}

function imageExtension(bytes) {
    if (bytes.length < 8) return "";
    if (bytes[0] === 0xff && bytes[1] === 0xd8 && bytes[2] === 0xff) return ".jpg";
    if (bytes.subarray(0, 8).equals(Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]))) return ".png";
    return "";
}

async function readTrackCover(file) {
    const handle = await fs.open(file, "r");
    try {
        const { size } = await handle.stat();
        const head = await read(handle, 0, Math.min(size, 12));
        if (head.length >= 10 && head.toString("ascii", 0, 3) === "ID3") {
            return id3Cover(await readId3(handle, 0, size));
        }
        if (head.toString("ascii", 0, 4) === "fLaC") return await flacCover(handle, size);
        if (head.toString("ascii", 4, 8) === "ftyp") {
            for await (const item of mp4Metadata(handle, size)) {
                if (item.name !== "covr") continue;
                const picture = await read(handle, item.start, item.end - item.start);
                if (imageExtension(picture)) return picture;
            }
        }
        const format = head.toString("ascii", 0, 4);
        const subtype = head.toString("ascii", 8, 12);
        const wave = format === "RIFF" && subtype === "WAVE";
        const aiff = format === "FORM" && (subtype === "AIFF" || subtype === "AIFC");
        if (wave || aiff) {
            for await (const chunk of chunks(handle, 12, size, wave)) {
                if (chunk.name.toLowerCase() !== "id3 ") continue;
                const picture = id3Cover(await readId3(handle, chunk.start, chunk.end));
                if (picture) return picture;
            }
        }
        return null;
    } finally {
        await handle.close();
    }
}

module.exports = { readTrackTags, readTrackCover, imageExtension };
