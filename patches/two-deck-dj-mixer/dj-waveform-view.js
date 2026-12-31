inlets = 1;
outlets = 9;

const zoomLevelsMs = [Infinity, 30000, 8000, 4000, 2000, 500];
let zoomLevel = zoomLevelsMs.indexOf(4000);
let durationMs = 0;
let positionMs = 0;
let viewStart = -1;
let viewLength = -1;
let dragView = null;
let acceptPlayheadAfter = 0;
let markerStart = 0;

function duration(milliseconds) {
    durationMs = Number.isFinite(milliseconds) ? Math.max(0, milliseconds) : 0;
    positionMs = 0;
    viewStart = -1;
    viewLength = -1;
    dragView = null;
    acceptPlayheadAfter = 0;
    clearcue();
    render();
}

function clearcue() {
    outlet(3, "line", -1);
    outlet(8, "text", "No cue");
    outlet(8, "activebgcolor", 0.31, 0.31, 0.31, 1);
    outlet(8, "activetextcolor", 0.94, 0.94, 0.94, 1);
}

function cue(milliseconds) {
    if (!durationMs || !Number.isFinite(milliseconds)) return;
    // waveform~ keeps its line at this absolute time as the view scrolls.
    outlet(3, "line", clamp(milliseconds, 0, durationMs));
    outlet(8, "text", "Cue set");
    outlet(8, "activebgcolor", 1, 0.7, 0.17, 1);
    outlet(8, "activetextcolor", 0.1, 0.1, 0.1, 1);
}

function zoom(index) {
    if (!Number.isInteger(index) || index < 0 || index >= zoomLevelsMs.length) return;
    zoomLevel = index;
    dragView = null;
    render();
}

function playhead(milliseconds) {
    if (!durationMs || !Number.isFinite(milliseconds) || Date.now() < acceptPlayheadAfter) return;
    positionMs = clamp(milliseconds, 0, durationMs);
    render();
}

function seeked(milliseconds) {
    if (!durationMs || !Number.isFinite(milliseconds)) return;
    positionMs = clamp(milliseconds, 0, durationMs);
    // Let groove~ report from the new position before taking another timing sample.
    acceptPlayheadAfter = Date.now() + 55;
    render();
}

function scrub(value) {
    if (!durationMs || !Number.isInteger(value) || value < 0 || value > 127) return;
    const steps = clamp(value - 64, -16, 16);
    if (steps === 0) return;
    const stepMs = clamp(Math.min(zoomLevelsMs[zoomLevel], durationMs) / 160, 3, 250);
    seek(positionMs + steps * stepMs);
}

function mouse(x, _y, phase) {
    if (!durationMs || !Number.isFinite(x)) return;
    if (phase === 1) {
        dragView = { start: viewStart, length: viewLength };
    } else if (phase === 0 && dragView) {
        const milliseconds = dragView.start + clamp(x, 0, 1) * dragView.length;
        dragView = null;
        seek(milliseconds);
    }
}

function seek(milliseconds) {
    const target = clamp(milliseconds, 0, Math.max(0, durationMs - 1));
    if (target === positionMs) {
        render();
        return;
    }
    // The existing seek path calls seeked(), which also handles restart and cue recall.
    outlet(0, target);
}
seek.local = 1;

function render() {
    if (durationMs && !dragView) {
        const length = Math.min(durationMs, zoomLevelsMs[zoomLevel]);
        const start = clamp(positionMs - length / 2, 0, durationMs - length);
        if (length !== viewLength) {
            viewLength = length;
            outlet(2, length);
        }
        if (start !== viewStart) {
            viewStart = start;
            outlet(1, start);
        }
    }
    outlet(4, positionMs);
    outlet(5, "set", formatTime(positionMs));
    markPosition();
}
render.local = 1;

function markPosition() {
    // Draw a narrow playhead on waveform~'s own surface.
    const widthMs = durationMs && viewLength > 0 ? viewLength / 300 : 0;
    const start = clamp(positionMs - widthMs / 2, 0, Math.max(0, durationMs - widthMs));
    const end = clamp(start + widthMs, 0, durationMs);
    if (start < markerStart) {
        outlet(6, start);
        outlet(7, end);
    } else {
        outlet(7, end);
        outlet(6, start);
    }
    markerStart = start;
}
markPosition.local = 1;

function formatTime(milliseconds) {
    const total = Math.floor(milliseconds);
    const minutes = Math.floor(total / 60000);
    const seconds = String(Math.floor(total / 1000) % 60).padStart(2, "0");
    const fraction = String(total % 1000).padStart(3, "0");
    return minutes + ":" + seconds + "." + fraction;
}
formatTime.local = 1;

function clamp(value, minimum, maximum) {
    return Math.max(minimum, Math.min(value, maximum));
}
clamp.local = 1;
