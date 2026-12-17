---
name: max-patch-walkthrough
description: Capture and annotate a Max or Max for Live patch screenshot to explain wiring, trace a message or signal, or diagnose a patch. Use when a visual walkthrough or annotated screenshot is requested.
---

# Max patch walkthrough

1. Confirm the patch name and relevant tab or subpatcher. Use the user's screenshot if they supplied one. Otherwise, use the available native window capture tool and its computer-use instructions. Select the Max patch window by title and verify the actual pixels before exporting. If the capture shows another app, bring the target window forward and recapture. If capture is unavailable, ask for a screenshot or present a clearly labeled diagram from the saved patch.
2. Follow the project instructions for inspection. Use Max MCP for requested live inspection and confirm its target, including the subpatcher. When relying on saved .maxpat JSON, identify the matching nested patcher and describe the trace as predicted. A screenshot records visible state. It cannot establish message order, live values, or whether audio played. Preserve unsaved work and obtain permission before sending test events, enabling DSP, or changing Live state.
3. Trace one concrete event with outlet and inlet roles, values, and the difference between messages and signals where relevant. For debugging, mark the earliest confirmed break or label the next place to check. Keep labels short and place them in empty space. Highlight existing wiring with arrows or outline boxes and preserve the original capture.
4. Save an annotated copy in a user-visible output folder, inspect the rendered result for aligned pointers and readable labels, and show it inline with a short explanation of what was observed and what was inferred.

On Windows, scripts/annotate.ps1 draws deterministic callouts on a local screenshot with System.Drawing. Pass -Source, -Layout, and -Output. The layout JSON has an optional crop array [x, y, width, height] and a callouts array. Each callout has box [x, y, width, height], target [x, y], title, and body. Coordinates are source pixels, including when cropped. Leave room inside each box for the title and wrapped body. Use the source and output as distinct files.
