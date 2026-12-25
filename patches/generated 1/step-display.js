// jsui monitor. Counts the actual triggers arriving at each voice.
inlets = 1;
outlets = 0;
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

var lanes = 6;
var gold = [1, 0.75, 0.08];
var cyan = [0.12, 0.88, 0.93];
var ink = [0.07, 0.07, 0.075];
var current = -1;
var hits = [];
var activeRows = [1, 1, 1, 1, 1, 1];
for (var i = 0; i < lanes; i++) hits.push([]);

function audible() {
    activeRows = Array.prototype.slice.call(arguments);
    mgraphics.redraw();
}

function step(position) {
    current = position;
    for (var lane = 0; lane < lanes; lane++) hits[lane][current] = 0;
    mgraphics.redraw();
}

function hit(lane) {
    if (current < 0) step(0);
    hits[lane][current]++;
    mgraphics.redraw();
}

function block(x, y, width, height, color) {
    mgraphics.set_source_rgb(color[0], color[1], color[2]);
    mgraphics.rectangle(x, y, width, height);
    mgraphics.fill();
}

function paint() {
    var width = mgraphics.size[0];
    var height = mgraphics.size[1];
    var pitch = (width - 6) / 16;
    var row = (height - 28) / lanes;
    block(0, 0, width, height, ink);
    mgraphics.select_font_face("Arial");
    mgraphics.set_font_size(12);
    for (var column = 0; column < 16; column++) {
        var x = 3 + column * pitch;
        var gap = column % 4 === 3 ? 5 : 2;
        var span = pitch - gap;
        var playing = column === current;
        block(x, 1, span, 20, playing ? [1, 0.93, 0.68] : gold);
        mgraphics.set_source_rgb(ink[0], ink[1], ink[2]);
        mgraphics.move_to(x + span / 2 - (column < 9 ? 3 : 7), 15);
        mgraphics.show_text(String(column + 1));

        for (var lane = 0; lane < lanes; lane++) {
            var y = 24 + lane * row;
            var drums = lane < 3;
            var base = drums ? [0.055, 0.195, 0.20] : [0.205, 0.18, 0.115];
            var cursor = drums ? [0.035, 0.395, 0.41] : [0.40, 0.32, 0.105];
            var background = playing ? cursor : base;
            var fill = drums ? cyan : gold;
            if (!activeRows[lane]) {
                background = playing ? [0.21, 0.21, 0.21] : [0.13, 0.13, 0.13];
                fill = [0.32, 0.32, 0.32];
            }
            block(x, y, span, row - 2, background);
            // A taller, split bar shows repeated hits inside one step.
            var count = Math.min(6, hits[lane][column] || 0);
            var bar = Math.min(row - 2, 12 + count * 5);
            for (var n = 0; n < count; n++) {
                var left = Math.round(n * (span + 1) / count);
                var right = Math.round((n + 1) * (span + 1) / count);
                block(x + left, y + row - 2 - bar, right - left - 1, bar, fill);
            }
        }
    }
}
