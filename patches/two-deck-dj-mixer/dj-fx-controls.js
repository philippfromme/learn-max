inlets = 1;
outlets = 9;

const effects = {
    filter: { target: 2, enabled: 0 },
    echo: { target: 2, enabled: 0 },
    reverb: { target: 2, enabled: 0 },
    roll: { target: 0, enabled: 0 }
};

const divisions = {
    echo_beats: [0.25, 0.5, 0.75, 1, 1.5, 2, 4],
    roll_beats: [0.125, 0.25, 0.5, 1]
};

const sharedParameters = new Set([
    "filter_sweep", "filter_resonance", "filter_mix",
    "echo_feedback", "echo_mix", "reverb_decay", "reverb_tone",
    "reverb_predelay", "reverb_mix", "filter_drive", "echo_modulation",
    "roll_mix", "roll_fade", "fx_mix"
]);

const decks = [{ bpm: 0, pitch: 0 }, { bpm: 0, pitch: 0 }];
const sentTempos = [null, null];
let manualBpm = 120;
let followDeck = true;

function cycle(effect) {
    if (effect !== "filter" && effect !== "echo" && effect !== "reverb") return;
    // The target parameter sends the resulting index back through *_target.
    outlet(8, effect, (effects[effect].target + 1) % 3);
}

function playingBpm(deck) {
    return deck.bpm * (1 + deck.pitch / 100);
}
playingBpm.local = 1;

function sync(index) {
    if (index !== 0 && index !== 1) return;
    const deck = decks[index];
    const reference = playingBpm(decks[1 - index]);
    if (!(deck.bpm > 0 && reference > 0)) {
        outlet(4 + index, "set", "Set both BPMs");
        return;
    }

    const requiredPitch = 100 * (reference / deck.bpm - 1);
    // Keep Sync within the same ±8% range as the deck pitch faders.
    const pitch = Math.max(-8, Math.min(8, requiredPitch));
    outlet(6 + index, pitch);
    if (Math.abs(requiredPitch - pitch) > 0.000001) {
        const closest = deck.bpm * (1 + pitch / 100);
        outlet(4 + index, "set", "Limit · " + closest.toFixed(2) + " BPM");
    }
}

function updateTempos() {
    const playingTempos = decks.map(playingBpm);
    const tempos = playingTempos.map(bpm => followDeck && bpm > 0 ? bpm : manualBpm);
    for (let i = 0; i < tempos.length; i++) {
        if (tempos[i] !== sentTempos[i]) {
            sentTempos[i] = tempos[i];
            outlet(i, "bpm", tempos[i]);
        }
        outlet(4 + i, "set", playingTempos[i] > 0 ? "Now " + playingTempos[i].toFixed(2) + " BPM" : "Now — BPM");
    }

    // With both decks targeted, the two echo racks still use their own tempos.
    const describeTempo = i => (i === 0 ? "A " : "B ") +
        Number(tempos[i].toFixed(1)) + (decks[i].bpm ? "" : "*");
    for (const [effect, index] of [["echo", 2], ["roll", 3]]) {
        const target = effects[effect].target;
        const label = target === 2 ? describeTempo(0) + " / " + describeTempo(1) : describeTempo(target);
        outlet(index, "set", followDeck ? label + " BPM" : "Manual " + Number(tempos[0].toFixed(1)) + " BPM");
    }
}
updateTempos.local = 1;

function anything(value) {
    if (!Number.isFinite(value)) return;
    const name = messagename;
    if (name === "bpm") {
        if (value > 0) manualBpm = value;
        updateTempos();
        return;
    }
    if (name === "follow_deck") {
        followDeck = value === 1;
        updateTempos();
        return;
    }
    const deckTempo = /^deck_([ab])_(bpm|pitch)$/.exec(name);
    if (deckTempo) {
        decks[deckTempo[1] === "a" ? 0 : 1][deckTempo[2]] = value;
        updateTempos();
        return;
    }
    if (sharedParameters.has(name)) {
        outlet(0, name, value);
        outlet(1, name, value);
        return;
    }

    if (Object.prototype.hasOwnProperty.call(divisions, name)) {
        const beats = divisions[name][value];
        if (beats !== undefined) {
            outlet(0, name, beats);
            outlet(1, name, beats);
        }
        return;
    }

    const [effect, control] = name.split("_");
    if (!Object.prototype.hasOwnProperty.call(effects, effect) || (control !== "target" && control !== "on")) return;
    const state = effects[effect];
    if (control === "target") {
        if (value !== 0 && value !== 1 && (value !== 2 || effect === "roll")) return;
        state.target = value;
        if (effect === "echo" || effect === "roll") updateTempos();
    } else state.enabled = value === 1 ? 1 : 0;

    if (state.target === 2) {
        outlet(0, effect + "_on", state.enabled);
        outlet(1, effect + "_on", state.enabled);
    } else {
        // Close the other deck's send before opening the selected one.
        outlet(1 - state.target, effect + "_on", 0);
        outlet(state.target, effect + "_on", state.enabled);
    }
}
