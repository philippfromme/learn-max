// The first five outputs feed the voice gains, followed by Splice, dry + delay,
// and the row display. Each incoming pair is [mute, solo] for one lane.
inlets = 1;
outlets = 8;

function list(...buttons) {
    const solo = buttons.filter((value, index) => index % 2 === 1);
    const voiceSolo = solo.slice(0, 5).some(Boolean);
    const spliceOnly = solo[5] && !voiceSolo;
    const audible = [];
    for (let lane = 0; lane < 6; lane++) {
        const muted = buttons[2 * lane];
        // Splice needs a live input from the unmuted voices even when soloed.
        const enabled = !muted && (!voiceSolo || solo[lane]);
        outlet(lane, Number(enabled), 5);
        audible.push(Number(enabled && (lane === 5 || !spliceOnly)));
    }
    outlet(6, Number(!spliceOnly), 5);
    outlet(7, "audible", ...audible);
}
