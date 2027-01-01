# Nord Drum 3P Remote

Open [patch.maxpat](patch.maxpat) in Max 9 for the six-voice editor, kit library, and a 16-step sequencer. Buttons **1–6** switch the voice shown in the editor. Its controls are grouped into Noise, Click, Voice Sends, Tone, Mix, and EQ and Distortion. The kit selector and the shared **Kit FX** controls stay visible as you switch voices.

## First use

1. In Max, add this checkout's `library` folder under **Options → File Preferences**. Do this once per machine so the editor can find its shared voice and kit panels by name.
2. Connect your interface's MIDI Out to the Nord's MIDI In. On the Nord, use global MIDI channel **11** for triggering pads and individual channels **5–10** for pad controls. Set **CC** to **Receive** or **Send/Receive**.
3. Open the demo's **main** tab and lock the patch. The MIDI output defaults to **Steinberg UR44-1**. If your interface name differs, edit the **MIDI output port** message and click it.
4. Click an **Audition** note to check playback. Use the editor's numbered voice buttons to choose which voice to edit. The six audition notes are `60 62 64 65 67 69` on global channel 11.

## Play and save a sequence

Click cells in the **Step Sequencer** and turn on **Run**. Rows 1–6 select pads, and the 16 columns are sixteenth-note steps. Set the BPM next to Run. **Clear Grid** empties the current pattern.

**Shift-click** a slot under **Patterns** to store a sequence, then click a filled slot to recall it. Save the demo patch to embed the slots. Use **Export Patterns** to keep a separate bank file you can track in Git, and **Import Patterns** to restore it. Pattern slots store the hit grid.

## Recall and capture kits

The **Kit** section at the top of the editor opens the shared library of 296 kits. Pick a kit in the menu, step through the list with **◀** and **▶**, or click `loadkit A01` or `loadkit A02`. Recall sends the complete kit to the configured MIDI output and silently updates the editor's 21 settings for each of the six voices and three shared FX settings. The kit status reports an incomplete read when some settings could not be decoded.

**Delay Time** shows the stored rate in milliseconds. **Rate CC** sends the existing CC 44 control. Turning that dial or receiving a Rate CC from the Nord clears the time display until the next kit dump or recall, since the conversion from CC 44 to milliseconds is still unverified.

Click **Save Kit As…** and enter a new name. On the Nord, use **Shift + MIDI** to find **Send**, then press **Drum Kit Select**. The new preset is selected in the menu as soon as the dump is saved. Each preset gets its own `.syx` file next to `library/nord-drum-3p-kits/nord-drum-3p-kits.json`. If the name already exists, choose another name.

**Capture Kit** uses a timestamped name. For automation, send `savekit "My Kit"` before triggering Send Dump. The existing `capture "My Kit"` example also accepts a name.

## Reuse the editor in another patch

Load [nord-drum-3p-editor.maxpat](../../library/nord-drum-3p-editor.maxpat) in one `bpatcher` per Nord. Use a presentation rectangle of **688 × 270**. Send `port "<output name>"` and `inputport "<input name>"` to the left inlet to set the MIDI interface. The default global channel is **11**. Set the bpatcher's first argument to a different global channel if needed.

The left inlet accepts voice, parameter, and kit messages including `pad 2`, `param 2 noise_filter_freq 64`, `kit delay_feedback 32`, and `loadkit A02`. Send MIDI note numbers to the right inlet, or send `note <number>` to the left inlet. The outlets report incoming CC as `value CC channel`, Program Change, kit status, and SysEx byte count. If you relocate the preset library, send `library "<folder path>"` with the folder containing `nord-drum-3p-kits.json`.

## Move the dials

Open [nord-drum-3p-remote.maxpat](../../library/nord-drum-3p-remote.maxpat) directly in Max. It opens with the full voice and FX panel in Presentation Mode. Unlock the patch, drag the controls, and save. Reopen any host patch that uses the editor to see the saved layout. To move the whole voice panel or the kit selector, edit [nord-drum-3p-editor.maxpat](../../library/nord-drum-3p-editor.maxpat).

## Reuse a compact remote

Load `nord-drum-3p-remote.maxpat` in a `bpatcher` for the panel, or use a `nord-drum-3p-remote` abstraction for message-only control. Send messages to its left inlet.

- Set **Arguments** to a pad number from **1–6** for a dedicated panel. It ignores `param` messages for other pads.
- Leave **Arguments** empty for a selectable panel.
- Use one panel with **Arguments** set to `kit 11` for shared effects. Replace 11 if your Nord uses a different global MIDI channel.

Pad panels have **Quick**, **Tone**, **Tone Mod**, **Noise**, **Click / Mix**, and **Pad FX** pages. Instances keep their own values and port settings. Two instances addressing the same hardware pad can both change its sound.

## Send automation messages

Click **Automation Examples** in the demo to build a message for any implemented parameter. Set the pad, parameter, and value, then click the generated message to send it to the editor. The example window also lets you try `pad`, `randomize`, `commands`, and simulated MIDI readback. The **Commands** button lists the available parameters and values in the Max Console. Hover over a control in the locked editor to see its message syntax.

The **Filter LFO** sends `param 2 noise_filter_freq <value>` while **Run** is on. **Rate** is in Hz. **Center** and **Depth** use MIDI CC units. **Sine** sweeps the filter, and **Stepped Random** picks one value per cycle and holds it. The readout shows the last value sent. When you turn **Run** off, the filter stays at that value.

| Message | What it does |
|---|---|
| `param 2 tone_decay 80` | Sets Tone Decay on pad 2. |
| `param 2 tone_pitch 60.5` | Sets Tone Pitch using the two pitch CCs. |
| `kit delay_feedback 32` | Sets shared Delay Feedback through the Kit FX panel. |
| `pad 2` | Selects pad 2 in a panel with no pad argument. |
| `randomize` | Randomizes every implemented parameter on the selected voice. |
| `randomize_all` | Randomizes all six voices. |
| `mutate` | Nudges the selected voice's known settings by up to 8 CC units or one semitone for Tone Pitch. |
| `mutate_all` | Applies the same small changes across all six voices. |
| `commands` | Shows the messages and ranges supported by the panel. |
| `port "Steinberg UR44-1"` | Selects the panel's MIDI output. |
| `midi 6 50 80` | Updates the panel as if Max received CC 50 with value 80 on MIDI channel 6. This is readback and sends no MIDI to the Nord. |

Use the four buttons beside the voice selector for the same actions. **Mutate** and **Mutate All** skip settings the editor has neither set nor read for the current kit, and keep the Noise Filter Type. Both **All** actions target the voices. Shared Kit FX settings are independent.

## Read values from the Nord

Connect **Nord MIDI Out → interface MIDI In** and set the Nord's CC mode to **Send/Receive**. Set **Nord MIDI Return** in the demo if your input port differs from the default. Select a pad with the Nord's **Channel Select** buttons and turn a parameter on the hardware. The corresponding dial in Max updates silently.

To forward CCs from another host patch, send `midi <channel> <CC> <value>` to the remote. Individual channels 5–10 identify pads directly. For pad edits on the global channel, CC 70 from the Nord's **Channel Select** buttons identifies the target pad. Shared Kit FX uses the global channel.

To inspect a kit dump, click **Read from Nord** in the demo and use **Send Dump** on the Nord. You can also choose a saved `.syx` with **Open Kit Dump**. Both commands update the editor silently. Use **Save Kit Dump** to export the complete SysEx to a file of your choice. [Nord Drum 3P manual](https://images.equipboard.com/uploads/item/manual/48392/nord-drum-3p-manual.pdf#page=14)

To verify another field, capture the same kit twice. Change only the parameter being measured and record the pad and both values shown on the Nord. Save each dump under a different filename.

## Parameter reference

The full editor dials use the Nord's display ranges, with Pan shown as signed left and right steps. Automation messages `param <pad> <parameter> <value>` and `kit <parameter> <value>` still use raw CC values **0–127** for continuous controls. Tone Pitch uses **0–127.5** in half-semitone steps, and menus use their item index. The editor scales between dial and CC ranges linearly. The table includes controls that are still planned. [Nord Drum 3P MIDI CC list](https://images.equipboard.com/uploads/item/manual/48392/nord-drum-3p-manual.pdf#page=15)

| Group | Parameter key | CC | Scope | Control | Remote |
|---|---|---:|---|---|---|
| Tone | `tone_level` | 19 | Pad | Dial | Implemented |
| Tone | `tone_spectra` | 30 | Pad | Wave-dependent selection | Planned |
| Tone | `tone_pitch` | 31 + 63 | Pad | Pitch in 0.5-semitone steps | Implemented |
| Tone | `tone_wave` | 46 | Pad | Menu | Planned |
| Tone | `tone_decay_mode` | 49 | Pad | Menu | Planned |
| Tone | `tone_decay` | 50 | Pad | Dial | Implemented |
| Tone | `tone_freq` | 52 | Pad | Dial | Implemented |
| Tone | `tone_dyn_filter` | 53 | Pad | Dial | Implemented |
| Tone | `tone_bend_amount` | 54 | Pad | Bipolar dial | Implemented |
| Tone | `tone_bend_time` | 55 | Pad | Dial | Implemented |
| Noise | `noise_filter_freq` | 14 | Pad | Dial | Implemented |
| Noise | `noise_filter_type` | 15 | Pad | Seven-mode menu | Hardware test |
| Noise | `noise_dyn_filter` | 16 | Pad | Dial | Implemented |
| Noise | `noise_filter_resonance` | 17 | Pad | Dial | Implemented |
| Noise | `noise_level` | 18 | Pad | Dial | Implemented |
| Noise | `noise_decay_mode` | 20 | Pad | Menu | Planned |
| Noise | `noise_decay` | 21 | Pad | Dial | Implemented |
| Click | `click_level` | 56 | Pad | Dial | Implemented |
| Click | `click_type` | 57 | Pad | Menu | Planned |
| Mix | `level` | 7 | Pad | Dial | Implemented |
| Mix | `pan` | 10 | Pad | Bipolar dial | Implemented |
| Mix | `mono_group` | 59 | Pad | Toggle | Planned |
| EQ | `eq_freq` | 25 | Pad | Dial | Implemented |
| EQ | `eq_gain` | 26 | Pad | Bipolar dial | Implemented |
| Distortion | `dist_amount` | 23 | Pad | Dial | Implemented |
| Distortion | `dist_type` | 24 | Pad | Menu | Planned |
| Delay | `delay_rate` | 44 | Kit | Dial | Implemented |
| Delay | `delay_feedback` | 45 | Kit | Dial | Implemented |
| Delay | `delay_amount` | 47 | Pad | Dial | Implemented |
| Reverb | `reverb_type` | 12 | Kit | Menu | Planned |
| Reverb | `reverb_color` | 13 | Kit | Bipolar dial | Implemented |
| Reverb | `reverb_amount` | 48 | Pad | Dial | Implemented |
| MIDI | Bank Select | 0 + 32 | Kit selection | MSB + LSB | Outside remote scope |
| MIDI | Channel Select | 70 | Global-channel routing | Pad selection | Outside remote scope |

### Pitch and filter checks

The demo has test messages for Pad 2, which uses MIDI channel 6. Select Pad 2 on the Nord to check the display. To inspect its outgoing filter values, use the demo's **CC 15** readout.

| Message | Expected MIDI |
|---|---|
| `param 2 tone_pitch 60` | CC 31 = 60, then CC 63 = 0 |
| `param 2 tone_pitch 60.5` | CC 31 = 60, then CC 63 = 64 |
| `param 2 noise_filter_type 0` | CC 15 = 0 |
| `param 2 noise_filter_type 6` | CC 15 = 6 |

The pitch range is 0–127.5 in half-semitone steps. The [observed MIDI encoding](https://forums.steinberg.net/t/building-a-device-panel-but-msb-lsb-are-not-working-as-expected-solved/842874) uses CC 31 for whole semitones and CC 63 for the half step.

The filter menu uses the manual’s mode order: **L1, L2, b1, b2, H1, H2, H3**. Raw CC values **0–6** are a provisional mapping for this test. If the panel displays a different mode, capture the actual bytes from the Nord with `[ctlin 15]` while stepping through the seven modes.
