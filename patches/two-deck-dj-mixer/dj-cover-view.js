// Show the track's embedded cover at its original aspect ratio.
inlets = 1;
outlets = 1;
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;

let artwork = null;

function cover(path) {
    if (artwork) {
        artwork.freepeer();
        artwork = null;
    }
    if (path) {
        let image;
        try {
            image = new Image(path);
            const [width, height] = image.size;
            if (width > 0 && height > 0) {
                const scale = 128 / Math.max(width, height);
                image.scale(Math.max(1, Math.round(width * scale)), Math.max(1, Math.round(height * scale)));
                artwork = image;
            }
        } catch (_) {
            // An unreadable tag leaves the cover slot empty.
        } finally {
            if (image && image !== artwork) image.freepeer();
            outlet(0, "release", path);
        }
    }
    mgraphics.redraw();
}

function paint() {
    const [width, height] = mgraphics.size;
    mgraphics.set_source_rgb(0.13, 0.13, 0.13);
    mgraphics.rectangle(0, 0, width, height);
    mgraphics.fill();
    if (!artwork) return;
    const [sourceWidth, sourceHeight] = artwork.size;
    const scale = Math.min(width / sourceWidth, height / sourceHeight);
    mgraphics.save();
    mgraphics.translate((width - sourceWidth * scale) / 2, (height - sourceHeight * scale) / 2);
    mgraphics.scale(scale, scale);
    mgraphics.image_surface_draw(artwork);
    mgraphics.restore();
}

function notifydeleted() {
    if (artwork) artwork.freepeer();
}
