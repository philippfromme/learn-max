inlets = 1;
outlets = 2;

const analysisSeconds = 18;
const framesPerPass = 16384;
let audio;
let job = null;
const worker = new Task(analyzeChunk, this);

function bang() {
    worker.cancel();
    job = null;
    outlet(0, 0);
    outlet(1, "set", "Scanning");
    try {
        if (!audio) audio = new Buffer(jsarguments[1]);
        const frames = audio.framecount();
        const milliseconds = audio.length();
        const channels = Math.min(2, audio.channelcount());
        const sampleRate = frames * 1000 / milliseconds;
        if (milliseconds < 6000 || !channels || !Number.isFinite(sampleRate) || sampleRate < 1000) {
            outlet(1, "set", "Set BPM");
            return;
        }

        const windowFrames = Math.floor(sampleRate * analysisSeconds);
        const windows = frames <= 2 * windowFrames
            ? [{ start: 0, end: frames }]
            : [0.12, 0.5, 0.86].map(fraction => {
                const start = Math.floor((frames - windowFrames) * fraction);
                return { start, end: start + windowFrames };
            });
        const hop = Math.round(sampleRate / 200);
        job = {
            windows, channels, hop, sampleRate, index: 0, excerpts: [],
            filters: [35, 180, 2200].map(hertz => 1 - Math.exp(-2 * Math.PI * hertz / sampleRate))
        };
        beginExcerpt(job);
        worker.schedule(1);
    } catch (error) {
        analysisFailed(error);
    }
}

function msg_int(value) { msg_float(value); }

function msg_float(value) {
    if (!Number.isFinite(value)) return;
    // An override wins over any pending analysis for this file.
    worker.cancel();
    job = null;
    const bpm = value > 0 ? Math.min(300, Math.max(40, value)) : 0;
    outlet(0, bpm);
    outlet(1, "set", bpm ? "Manual" : "Set BPM");
}

function beginExcerpt(run) {
    run.cursor = run.windows[run.index].start;
    run.envelopes = [[], [], []];
    run.bandSums = [0, 0, 0];
    run.history = Array.from({ length: run.channels }, () => [0, 0, 0]);
    run.hopFrames = 0;
}

function analyzeChunk() {
    const run = job;
    if (!run) return;
    try {
        const size = Math.min(framesPerPass, run.windows[run.index].end - run.cursor);
        const samples = Array.from({ length: run.channels }, (_, channel) => {
            const values = audio.peek(channel + 1, run.cursor, size);
            return typeof values === "number" ? [values] : values;
        });
        if (samples.some(channel => channel.length !== size)) throw new Error("Could not read the deck buffer");
        const [lowFeed, kickFeed, midFeed] = run.filters;
        const sums = run.bandSums;
        for (let frame = 0; frame < size; frame++) {
            for (let channel = 0; channel < run.channels; channel++) {
                const value = samples[channel][frame];
                const state = run.history[channel];
                state[0] += lowFeed * (value - state[0]);
                state[1] += kickFeed * (value - state[1]);
                state[2] += midFeed * (value - state[2]);
                const kick = state[1] - state[0];
                const mid = state[2] - state[1];
                const bright = value - state[2];
                sums[0] += kick * kick;
                sums[1] += mid * mid;
                sums[2] += bright * bright;
            }
            if (++run.hopFrames === run.hop) {
                for (let band = 0; band < sums.length; band++) {
                    run.envelopes[band].push(Math.sqrt(sums[band] / (run.hop * run.channels)));
                    sums[band] = 0;
                }
                run.hopFrames = 0;
            }
        }

        run.cursor += size;
        if (run.cursor < run.windows[run.index].end) {
            worker.schedule(1);
            return;
        }
        run.excerpts.push(run.envelopes);
        if (++run.index < run.windows.length) {
            beginExcerpt(run);
            worker.schedule(1);
            return;
        }

        const bpm = estimateTempo(run.excerpts, run.sampleRate / run.hop);
        job = null;
        outlet(0, bpm);
        outlet(1, "set", bpm ? "Detected" : "Set BPM");
    } catch (error) {
        analysisFailed(error);
    }
}

function analysisFailed(error) {
    job = null;
    outlet(1, "set", "Set BPM");
    post("DJ BPM analysis: " + error.message + "\n");
}

function onsetCurve(envelopes) {
    const onset = new Float64Array(envelopes[0].length);
    const weights = [0.55, 0.30, 0.15];
    for (let band = 0; band < envelopes.length; band++) {
        const levels = envelopes[band];
        const mean = levels.reduce((sum, level) => sum + level, 0) / levels.length;
        if (!(mean > 0.00005)) continue;
        const floor = Math.max(0.0001, mean * 0.1);
        let previous = Math.log1p(levels[0] / floor);
        for (let i = 1; i < levels.length; i++) {
            const level = Math.log1p(levels[i] / floor);
            onset[i] += weights[band] * Math.max(0, level - previous);
            previous = 0.65 * previous + 0.35 * level;
        }
    }
    // Combine energy across adjacent frames so short transients stay comparable
    // when they fall at different positions within the analysis hop.
    const raw = onset.slice();
    for (let i = 2; i < onset.length - 2; i++) {
        onset[i] = (raw[i - 2] + 2 * raw[i - 1] + 3 * raw[i] + 2 * raw[i + 1] + raw[i + 2]) / 9;
    }
    const mean = onset.reduce((sum, level) => sum + level, 0) / onset.length;
    for (let i = 0; i < onset.length; i++) onset[i] -= mean;
    return onset;
}

function estimateTempo(excerpts, featureRate) {
    const minimumLag = Math.ceil(60 * featureRate / 200);
    const maximumLag = Math.floor(60 * featureRate / 65);
    const correlations = new Float64Array(maximumLag * 3 + 2);
    const activeExcerpts = [];
    for (const excerpt of excerpts) {
        const curve = onsetCurve(excerpt);
        if (curve.length < maximumLag * 5 ||
            curve.reduce((sum, value) => sum + value * value, 0) / curve.length < 0.0001) continue;
        activeExcerpts.push(excerpt);
        for (let lag = Math.floor(minimumLag / 3) - 1; lag < correlations.length; lag++) {
            correlations[lag] += normalizedCorrelation(curve, lag);
        }
    }
    const count = activeExcerpts.length;
    if (!count) return 0;

    // A plausible beat should recur at the next beat and subsequent multiples.
    // A stronger half-lag peak is evidence that this candidate skips beats.
    let peak = 0, peakStrength = 0, bestScore = -Infinity;
    for (let lag = minimumLag; lag <= maximumLag; lag += 0.25) {
        const strength = correlationAt(correlations, lag);
        const subdivision = Math.max(correlationAt(correlations, lag / 2), correlationAt(correlations, lag / 3));
        const bpm = 60 * featureRate / lag;
        const score = (strength + 0.5 * correlationAt(correlations, lag * 2) + 0.2 * correlationAt(correlations, lag * 3)
            - 0.65 * Math.max(0, subdivision - 0.55 * strength)) / count
            - 0.055 * Math.abs(Math.log2(bpm / 120));
        if (score > bestScore) {
            bestScore = score;
            peak = lag;
            peakStrength = strength;
        }
    }
    if (peakStrength / count < 0.2 || bestScore < 0.3) return 0;
    let bpm = 60 * featureRate / peak;
    // Alternating accents can favor every other kick in the full-band score.
    // Require recurring low-band onsets between those beats before doubling.
    if (bpm < 90 && activeExcerpts.filter(excerpt => hasDoubleTimeKick(excerpt, peak)).length > count / 2) {
        bpm *= 2;
    }
    return Math.round(bpm * 10) / 10;
}

function normalizedCorrelation(curve, lag) {
    let product = 0, currentEnergy = 0, shiftedEnergy = 0;
    for (let i = lag; i < curve.length; i++) {
        const current = curve[i], shifted = curve[i - lag];
        product += current * shifted;
        currentEnergy += current * current;
        shiftedEnergy += shifted * shifted;
    }
    const energy = Math.sqrt(currentEnergy * shiftedEnergy);
    return energy ? product / energy : 0;
}

function hasDoubleTimeKick(excerpt, slowLag) {
    const kickOnsets = onsetCurve([excerpt[0]]);
    const slow = normalizedCorrelation(kickOnsets, Math.round(slowLag));
    const fast = normalizedCorrelation(kickOnsets, Math.round(slowLag / 2));
    return fast >= Math.max(0.30, 0.38 * slow);
}

function correlationAt(correlations, lag) {
    const index = Math.round(lag);
    const fraction = lag - index;
    const left = correlations[index - 1], center = correlations[index], right = correlations[index + 1];
    return center + 0.5 * fraction * (right - left + fraction * (left - 2 * center + right));
}

beginExcerpt.local = analyzeChunk.local = analysisFailed.local = onsetCurve.local = estimateTempo.local = correlationAt.local = 1;
normalizedCorrelation.local = hasDoubleTimeKick.local = 1;
