inlets = 1;
outlets = 2;

const effects = {
    filter: { target: 0, enabled: 0 },
    echo: { target: 0, enabled: 0 },
    reverb: { target: 0, enabled: 0 },
    roll: { target: 0, enabled: 0 }
};

const divisions = {
    echo_beats: [0.25, 0.5, 0.75, 1, 1.5, 2, 4],
    roll_beats: [0.125, 0.25, 0.5, 1]
};

const sharedParameters = new Set([
    "bpm", "filter_sweep", "filter_resonance", "filter_mix",
    "echo_feedback", "echo_mix", "reverb_decay", "reverb_tone",
    "reverb_predelay", "reverb_mix", "filter_drive", "echo_modulation",
    "roll_mix", "roll_fade", "fx_mix"
]);

function anything(value) {
    if (!Number.isFinite(value)) return;
    const name = messagename;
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
    if (control === "target") state.target = value === 1 ? 1 : 0;
    else state.enabled = value === 1 ? 1 : 0;

    // Close the other deck's send before opening the selected one.
    outlet(1 - state.target, effect + "_on", 0);
    outlet(state.target, effect + "_on", state.enabled);
}
