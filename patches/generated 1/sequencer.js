// Max v8. Six pulses per sixteenth allow duplets and triplets on one clock.
inlets = 1;
outlets = 4;

let active = true;
let pulse = 0;
let bpm = 142;
let chance = 0.68;
let seed = 41;
let locked = false;
let loopStart = 0;
let breakUntil = 0;
let repeats = [];

function tempo(value) { bpm = value; }
function chaos(value) { chance = value / 100; }
function pattern(value) { seed = value; }

function lock(value) {
    locked = !!value;
    loopStart = Math.floor(pulse / 384) * 64;
}

function reset() {
    pulse = 0;
    loopStart = 0;
    breakUntil = 0;
    repeats = [];
    outlet(1, "tone", 180, 1850, 6500, 691, 1037);
    outlet(2, "silence", 0, 8);
}

function transport(value) {
    if (!value) reset();
}

function mutate(value) {
    active = !!value;
    reset();
}

function rupture() {
    breakUntil = pulse + 96;
}

// Each lane has its own deterministic stream. A fill cannot shift later decisions.
function dice(step, lane) {
    let x = Math.imul(step + 1, 0x45d9f3b) ^ Math.imul(seed + 1, 0x27d4eb2d) ^ Math.imul(lane, 0x165667b1);
    x = Math.imul(x ^ (x >>> 16), 0x7feb352d);
    x = Math.imul(x ^ (x >>> 15), 0x846ca68b);
    return ((x ^ (x >>> 16)) >>> 0) / 4294967296;
}

function pick(items, step, lane) {
    return items[Math.floor(dice(step, lane) * items.length)];
}

function fm(note, ratio, depth, level, tail) {
    outlet(1, "carrier", note, note * ratio);
    outlet(1, "index", note * depth, tail * 0.58);
    outlet(1, "amp", level, tail);
    outlet(3, "hit", 4);
}

function audition() {
    fm(73.42, 3.51, 8, 0.65, 230);
}

function slice(step) {
    const beat = 15000 / bpm;
    const duration = beat * pick([0.44, 0.66, 0.88], step, 17);
    const offset = beat * pick([1, 2, 3], step, 18);
    // At slope +2 the read head runs backwards. The opposite channel
    // runs forward at double speed, or at half speed.
    const reverse = [offset, offset + 2 * duration, duration];
    const start = offset + duration;
    const forward = [start, start + pick([-1, 0.5], step, 19) * duration, duration];
    const swap = dice(step, 20) < 0.5;
    outlet(2, "left", ...(swap ? reverse : forward));
    outlet(2, "right", ...(swap ? forward : reverse));
    outlet(2, "grain", pick([0.078, 0.16, 0.33, 0.75], step, 21), pick([6, 8, 12], step, 22));
    outlet(2, "window", duration - 6);
    outlet(3, "hit", 5);
}

function rewind() {
    slice(Math.floor(pulse / 6));
}

function bang() {
    if (!active) return;
    const tick = pulse++;
    const sub = tick % 6;
    const absolute = Math.floor(tick / 6);
    const step = locked ? loopStart + absolute % 64 : absolute;
    const pos = step % 16;
    const bar = Math.floor(step / 16);
    const burst = tick < breakUntil;
    const energy = burst ? 1 : chance;

    if (sub) {
        if (repeats[sub]) outlet(0, repeats[sub], 1);
        return;
    }

    outlet(3, "step", pos);
    repeats = [];
    const root = [49, 49, 55, 46.25, 49, 61.74, 41.2, 46.25][bar % 8];
    const metal = root * pick([7, 11, 13, 17, 23], step, 1);
    outlet(1, "tone", root * pick([3, 4, 5], step, 2), 950 + 3850 * dice(step, 3),
           3600 + 5000 * dice(step, 4), metal, metal * pick([1.414, 1.503, 2.71, 3.07], step, 5));

    // A one-beat hole at the end of every eighth bar lets the delays surface.
    if (!burst && bar % 8 === 7 && pos >= 12) {
        if (pos === 12) slice(step);
        return;
    }

    const rotation = (seed + Math.floor(bar / 2)) % 13;
    const kick = pos === 0 || (step * 4 + rotation) % 13 < 4;
    const backbeat = pos === 4 || pos === (bar % 2 ? 11 : 12);
    const hat = (step * 6 + seed) % 11 < 6;
    const clang = (step * 2 + rotation) % 7 < 2;
    if (kick || dice(step, 6) < energy * 0.13) outlet(0, "kick", 1);
    if (backbeat || dice(step, 7) < energy * 0.16) outlet(0, "snare", 1);
    if (hat || dice(step, 8) < energy * 0.5) outlet(0, "hat", 1);
    if (clang && dice(step, 9) < 0.38 + energy) outlet(0, "metal", 1);

    if ((!kick && (step + seed) % 5 === 0) || dice(step, 10) < energy * 0.24) {
        const frequency = root * pick([1, 1.5, 2, 3, 5], step, 11);
        fm(frequency, pick([1.01, 2, 3.5, 5.13], step, 12), 2 + 11 * energy,
           0.58, pick([48, 96, 155, 310], step, 13));
    }

    if (dice(step, 14) < energy * (pos >= 12 || burst ? 0.93 : 0.39)) {
        const voice = pick(["hat", "snare", "metal", "hat"], step, 15);
        const spacing = pick([[3], [2, 4], [1, 3, 4], [1, 2, 3, 4, 5]], step, 16);
        for (const index of spacing) repeats[index] = voice;
    }
    if (dice(step, 23) < energy * (burst ? 0.8 : 0.43)) slice(step);
}
