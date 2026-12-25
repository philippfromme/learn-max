---
name: max-event-walkthrough
description: Walk the user through one aspect of a Max or Max for Live patch by tracing a concrete event on the patch canvas with native comments or probes when useful.
---

# Max event walkthrough

1. Pick one behavior from the user's request and confirm the patch and tab or subpatcher. Follow the workspace's `AGENTS.md` for live inspection, edits, and static inspection. For live work, use upstream `maxmsp` MCP and confirm the active patcher before tracing anything. Prefer targeted attribute and connection queries when scripting names matter. The upstream object-listing query can assign names to unnamed objects.
2. Trace one event from the action that starts it to the result the user can see or hear. Name the relevant outlets and inlets in canvas terms, such as “the right outlet of `ctlin`.” Include the message or signal, execution order, and any stored value or name binding that changes the result. Label predictions and observed results separately.
3. Give the user one action to try and say what to expect. Pick one observation point if useful. For messages, point to the exact cord for a Monitor Watchpoint. Use a Print Watchpoint for a log or a Break Watchpoint when execution order is the question. For signals, suggest a `meter~` for level or a `scope~` for shape. If the bridge has no watchpoint tool, show where to right-click the cord and choose **Add Watchpoint**. [Max debugging and probing](https://docs.cycling74.com/userguide/debugging_and_probing/)
4. Add in-patch annotations only when the user asks for an edit. Put a short `comment` beside the relevant object or cord in open space. Confirm its placement and leave existing wiring, object layout, and scripting names intact. Get explicit permission before sending Max events or enabling DSP, as specified in `AGENTS.md`.

For example, to explain a slider bound to `pattr`, ask the user to move the slider to 74. Point out that `@bindto level` resolves the slider's scripting name, then watch the cord from the left outlet of `pattr` to `print` for `74`. If asked to annotate, place “Binds to the slider named level” beside `pattr`. Stop after that event so the user can choose the next step.
