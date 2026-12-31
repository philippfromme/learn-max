// Max owns the window bounds. The browser lays out its contents inside jweb.
const patch = this.patcher;
const resizeTask = new Task(fitBrowser, this);
resizeTask.interval = 100;

function loadbang() {
    resizeTask.repeat();
}

function fitBrowser() {
    const window = patch.wind;
    if (!window || !window.visible) return;

    const view = patch.getnamed("track_browser_view");
    const [width, height] = window.size;
    if (!view || !Number.isFinite(width) || !Number.isFinite(height) ||
        width <= 0 || height <= 0) return;

    const rect = view.getattr("presentation_rect");
    if (rect[2] !== width || rect[3] !== height) {
        view.setattr("presentation_rect", [0, 0, width, height]);
    }
}

function notifydeleted() {
    resizeTask.cancel();
}
