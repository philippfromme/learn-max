{
	"patcher": {
		"fileversion": 1,
		"appversion": {
			"major": 9,
			"minor": 2,
			"revision": 2,
			"architecture": "x64",
			"modernui": 1
		},
		"classnamespace": "box",
		"rect": [
			35,
			94,
			1039,
			816
		],
		"showontab": 0,
		"boxes": [
			{
				"box": {
					"id": "obj-1",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 0,
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 2,
							"revision": 2,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							35,
							120,
							1039,
							790
						],
						"showontab": 2,
						"boxes": [
							{
								"box": {
									"fontname": "Arial Bold",
									"fontsize": 10,
									"id": "obj-1",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"int"
									],
									"patching_rect": [
										48,
										34,
										40,
										20
									],
									"text": "midiin"
								}
							},
							{
								"box": {
									"fontname": "Arial Bold",
									"fontsize": 10,
									"id": "obj-2",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										48,
										210,
										55,
										22
									],
									"text": "midiout"
								}
							},
							{
								"box": {
									"id": "obj-19",
									"maxclass": "v8.codebox",
									"varname": "decay_sender",
									"filename": "none",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12,
									"numinlets": 1,
									"numoutlets": 5,
									"outlettype": [
										"",
										"",
										"",
										"int",
										""
									],
									"patching_rect": [
										145,
										137,
										475,
										220
									],
									"saved_object_attributes": {
										"parameter_enable": 0
									},
									"code": "outlets = 5;\n\nconst panel = this.patcher;\n\nconst selectValues = new Map([[1,0],[2,26],[3,51],[4,77],[5,102],[6,127]]);\nconst parameters = new Map([\n    [50,{\"min\":0,\"max\":50,\"voiceKey\":\"tone_decay\"}],\n    [19,{\"min\":0,\"max\":50,\"voiceKey\":\"tone_level\"}],\n    [31,{\"min\":0,\"max\":127.5,\"fineCC\":63,\"voiceKey\":\"tone_pitch\"}],\n    [52,{\"min\":0,\"max\":50,\"voiceKey\":\"tone_freq\"}],\n    [53,{\"min\":0,\"max\":9,\"voiceKey\":\"tone_dyn_filter\"}],\n    [54,{\"min\":-9,\"max\":50,\"voiceKey\":\"tone_bend_amount\"}],\n    [55,{\"min\":0,\"max\":50,\"voiceKey\":\"tone_bend_time\"}],\n    [46,{\"min\":0,\"max\":127,\"controlKey\":\"tone_wave\"}],\n    [30,{\"min\":0,\"max\":127,\"controlKey\":\"tone_spectra\"}],\n    [49,{\"min\":0,\"max\":127,\"controlKey\":\"tone_decay_mode\"}],\n    [21,{\"min\":0,\"max\":50,\"voiceKey\":\"noise_decay\"}],\n    [18,{\"min\":0,\"max\":50,\"voiceKey\":\"noise_level\"}],\n    [14,{\"min\":0,\"max\":50,\"voiceKey\":\"noise_filter_freq\"}],\n    [17,{\"min\":0,\"max\":20,\"voiceKey\":\"noise_filter_resonance\"}],\n    [16,{\"min\":-9,\"max\":9,\"voiceKey\":\"noise_dyn_filter\"}],\n    [15,{\"min\":0,\"max\":127,\"controlKey\":\"noise_filter_type\"}],\n    [20,{\"min\":0,\"max\":127,\"controlKey\":\"noise_decay_mode\"}],\n    [56,{\"min\":0,\"max\":50,\"voiceKey\":\"click_level\"}],\n    [57,{\"min\":0,\"max\":127,\"controlKey\":\"click_type\"}],\n    [7,{\"min\":0,\"max\":50,\"voiceKey\":\"level\"}],\n    [10,{\"min\":-9,\"max\":9,\"voiceKey\":\"pan\"}],\n    [59,{\"min\":0,\"max\":127,\"controlKey\":\"mono_group\"}],\n    [25,{\"min\":0,\"max\":50,\"voiceKey\":\"eq_freq\"}],\n    [26,{\"min\":-9,\"max\":9,\"voiceKey\":\"eq_gain\"}],\n    [23,{\"min\":0,\"max\":50,\"voiceKey\":\"dist_amount\"}],\n    [24,{\"min\":0,\"max\":127,\"controlKey\":\"dist_type\"}],\n    [47,{\"min\":0,\"max\":50,\"voiceKey\":\"delay_amount\"}],\n    [48,{\"min\":0,\"max\":50,\"voiceKey\":\"reverb_amount\"}],\n    [44,{\"min\":0,\"max\":127,\"shared\":true,\"controlKey\":\"delay_rate\"}],\n    [45,{\"min\":0,\"max\":20,\"shared\":true,\"controlKey\":\"delay_feedback\"}],\n    [13,{\"min\":-9,\"max\":9,\"shared\":true,\"controlKey\":\"reverb_color\"}],\n    [12,{\"min\":0,\"max\":127,\"shared\":true,\"controlKey\":\"reverb_type\"}],\n]);\nconst midiGapMs = 20;\nconst kitGapMs = 120;\nconst controllerByName = new Map(Array.from(parameters, ([cc, definition]) => [definition.voiceKey ?? definition.controlKey, cc]));\nconst pending = new Map();\nconst knownVoiceValues = new Map();\nconst channelsBySelectValue = new Map(Array.from(selectValues, ([channel, value]) => [value, channel]));\nconst pitchController = 31;\nconst pitchFineController = parameters.get(pitchController).fineCC;\nconst pitchByChannel = new Map();\nlet focusedChannel = 0;\nlet lastFeedbackController;\nlet ready = false;\nlet mutationHintVisible = false;\nlet busy = false;\nlet activeEdit;\nlet pendingKit;\nlet messageIndex = 0;\nconst editTask = new Task(sendEdit);\nconst nextTask = new Task(sendNext);\n\nfunction bang() {\n    // Ignore parameter initialization output until live.thisdevice reports readiness.\n    ready = true;\n}\n\nfunction edit(channel, controller, value) {\n    const key = enqueueEdit(channel, controller, value);\n    if (key) outlet(4, \"kit_edits\", key);\n}\n\nfunction enqueueEdit(channel, controller, value) {\n    const parameter = parameters.get(controller);\n    if (!ready || !parameter || !Number.isFinite(value) || value < parameter.min || value > parameter.max) return;\n    if (parameter.shared ? channel !== 0 : !selectValues.has(channel)) return;\n\n    const key = channel + \":\" + controller;\n    const stepsPerUnit = parameter.fineCC === undefined ? 1 : 2;\n    const steps = Math.round(value * stepsPerUnit);\n    rememberVoiceValue(parameter, key, steps);\n\n    let messages;\n    if (parameter.fineCC !== undefined) {\n        const halfSteps = steps;\n        messages = [[Math.floor(halfSteps / 2), controller], [(halfSteps % 2) * 64, parameter.fineCC]];\n    } else {\n        const midiValue = Math.ceil((steps - parameter.min) * 127 / (parameter.max - parameter.min));\n        messages = [[midiValue, controller]];\n    }\n\n    // Keep the latest waiting value for each control. The in-flight edit is immutable.\n    pending.set(key, { key, channel, messages });\n    if (!busy) sendNext();\n    return key;\n}\nenqueueEdit.local = 1;\n\nfunction restore_kit_edits(keys) {\n    if (!ready || typeof keys !== \"string\") return;\n    for (const key of new Set(keys.split(\",\"))) {\n        const match = /^([0-6]):(\\d{1,3})$/.exec(key);\n        if (!match) continue;\n        const channel = Number(match[1]);\n        const controller = Number(match[2]);\n        const parameter = parameters.get(controller);\n        if (!parameter || (parameter.shared ? channel !== 0 : !selectValues.has(channel))) continue;\n\n        const name = parameter.voiceKey ?? parameter.controlKey;\n        const target = parameter.shared ? name : \"pad_\" + channel + \"_\" + name;\n        const stored = panel.getnamed(target).getvalueof();\n        const value = Array.isArray(stored) ? stored[0] : stored;\n        enqueueEdit(channel, controller, value);\n    }\n}\n\nfunction rememberVoiceValue(parameter, key, steps) {\n    if (parameter.voiceKey) {\n        knownVoiceValues.set(key, steps);\n        if (mutationHintVisible) {\n            panel.getnamed(\"variation_status\").message(\"set\", \"\");\n            mutationHintVisible = false;\n        }\n    }\n}\nrememberVoiceValue.local = 1;\n\nfunction feedback(value, controller) {\n    if (!ready || !Number.isInteger(value) || value < 0 || value > 127) return;\n    if (controller !== lastFeedbackController) {\n        panel.getnamed(\"feedback_status\").message(\"set\", \"Receiving Nord MIDI\");\n        lastFeedbackController = controller;\n    }\n    if (controller === 70) {\n        focusedChannel = channelsBySelectValue.get(value) ?? 0;\n        if (focusedChannel) outlet(2, \"follow_channel\", focusedChannel - 1);\n        return;\n    }\n\n    const parameterCC = controller === pitchFineController ? pitchController : controller;\n    const parameter = parameters.get(parameterCC);\n    if (!parameter || (!parameter.shared && focusedChannel === 0)) return;\n\n    const channel = parameter.shared ? 0 : focusedChannel;\n    const key = channel + \":\" + parameterCC;\n    // An outbound edit already waiting for this control takes precedence.\n    if (pending.has(key) || activeEdit?.key === key) return;\n\n    let displayed;\n    if (parameter.fineCC !== undefined) {\n        if (controller === pitchFineController && value !== 0 && value !== 64) return;\n        const pitch = pitchByChannel.get(channel) ?? {};\n        if (controller === pitchController) pitch.coarse = value;\n        else pitch.fine = value;\n        pitchByChannel.set(channel, pitch);\n        if (pitch.coarse === undefined || pitch.fine === undefined) return;\n        displayed = pitch.coarse + pitch.fine / 128;\n    } else {\n        displayed = parameter.min + Math.floor(value * (parameter.max - parameter.min) / 127);\n    }\n\n    const name = parameter.voiceKey ?? parameter.controlKey;\n    const target = parameter.shared ? name : \"pad_\" + channel + \"_\" + name;\n    // Display and store the Nord value without triggering the dial’s MIDI outlet.\n    panel.getnamed(target).message(\"set\", displayed);\n    rememberVoiceValue(parameter, key, parameter.fineCC === undefined ? displayed : displayed * 2);\n}\n\nfunction variation(action, channel) {\n    if (!ready || (action !== \"randomize\" && action !== \"mutate\")) return;\n    if (channel !== 0 && !selectValues.has(channel)) return;\n\n    const voices = channel === 0 ? selectValues.keys() : [channel];\n    const changed = [];\n    for (const voice of voices) {\n        for (const [controller, parameter] of parameters) {\n            if (!parameter.voiceKey) continue;\n\n            const pitch = parameter.fineCC !== undefined;\n            const stepsPerUnit = pitch ? 2 : 1;\n            const minimum = parameter.min * stepsPerUnit;\n            const maximum = parameter.max * stepsPerUnit;\n            let next;\n            if (action === \"mutate\") {\n                const current = knownVoiceValues.get(voice + \":\" + controller);\n                if (current === undefined) continue;\n\n                // Approximate eight MIDI CC units, with at least one display step.\n                const radius = pitch ? 2 : Math.max(1, Math.floor((maximum - minimum) * 8 / 127));\n                const low = Math.max(minimum, current - radius);\n                const high = Math.min(maximum, current + radius);\n                const draw = low + Math.floor(Math.random() * (high - low));\n                next = draw < current ? draw : draw + 1;\n            } else {\n                next = minimum + Math.floor(Math.random() * (maximum - minimum + 1));\n            }\n\n            const value = next / stepsPerUnit;\n            panel.getnamed(\"pad_\" + voice + \"_\" + parameter.voiceKey).message(\"set\", value);\n            const key = enqueueEdit(voice, controller, value);\n            if (key) changed.push(key);\n        }\n    }\n\n    if (changed.length) {\n        outlet(4, \"kit_edits\", changed.join(\",\"));\n    } else {\n        panel.getnamed(\"variation_status\").message(\"set\", \"Edit a voice knob first\");\n        mutationHintVisible = true;\n    }\n}\n\nfunction send_kit(hex) {\n    if (!ready || typeof hex !== \"string\" || !/^f0[0-7][0-9a-f](?:[0-7][0-9a-f]){292}f7$/.test(hex)) return;\n    const bytes = hex.match(/../g).map(pair => parseInt(pair, 16));\n    // The full kit supersedes any older edits still waiting to go out.\n    pending.clear();\n    pendingKit = bytes;\n    if (!busy) sendNext();\n}\n\nfunction kit_read_reset() {\n    knownVoiceValues.clear();\n    pitchByChannel.clear();\n}\n\nfunction read_voice(channel, name, value, updateDials = 1) {\n    const controller = controllerByName.get(name);\n    const parameter = parameters.get(controller);\n    if (!selectValues.has(channel) || !parameter?.voiceKey) return;\n    const key = channel + \":\" + controller;\n    if (updateDials) panel.getnamed(\"pad_\" + channel + \"_\" + name).message(\"set\", value);\n    if (parameter.fineCC !== undefined) {\n        const steps = Math.round(value * 2);\n        pitchByChannel.set(channel, { coarse: Math.floor(steps / 2), fine: (steps % 2) * 64 });\n        rememberVoiceValue(parameter, key, steps);\n    } else {\n        rememberVoiceValue(parameter, key, value);\n    }\n}\n\nfunction read_kit(name, value, updateDials = 1) {\n    // The dump stores delay time in milliseconds; the Delay Rate dial uses raw CC.\n    if (updateDials && (name === \"delay_feedback\" || name === \"reverb_color\")) panel.getnamed(name).message(\"set\", value);\n}\n\nfunction sendNext() {\n    if (pendingKit) {\n        const bytes = pendingKit;\n        pendingKit = null;\n        busy = true;\n        for (const byte of bytes) outlet(3, byte);\n        nextTask.schedule(kitGapMs);\n        return;\n    }\n    const next = pending.entries().next();\n    if (next.done) {\n        busy = false;\n        return;\n    }\n\n    busy = true;\n    const [key, request] = next.value;\n    pending.delete(key);\n    activeEdit = request;\n    messageIndex = 0;\n\n    if (request.channel === 0) {\n        sendEdit();\n    } else {\n        focusedChannel = request.channel;\n        outlet(0, selectValues.get(request.channel));\n        editTask.schedule(midiGapMs);\n    }\n}\nsendNext.local = 1;\n\nfunction sendEdit() {\n    // unpack sets the controller inlet before the value triggers ctlout.\n    outlet(1, activeEdit.messages[messageIndex++]);\n    if (messageIndex < activeEdit.messages.length) {\n        editTask.schedule(midiGapMs);\n    } else {\n        if (activeEdit.messages.length === 2) {\n            const [[coarse], [fine]] = activeEdit.messages;\n            pitchByChannel.set(activeEdit.channel, { coarse, fine });\n        }\n        activeEdit = undefined;\n        nextTask.schedule(midiGapMs);\n    }\n}\nsendEdit.local = 1;\n"
								}
							},
							{
								"box": {
									"id": "obj-14",
									"text": "ctlout 70 1",
									"maxclass": "newobj",
									"numinlets": 3,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										145,
										374,
										69,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-26",
									"maxclass": "newobj",
									"text": "unpack i i",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"int",
										"int"
									],
									"patching_rect": [
										551,
										374,
										69,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-16",
									"text": "ctlout 50 1",
									"maxclass": "newobj",
									"numinlets": 3,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										551,
										409,
										69,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-439",
									"maxclass": "newobj",
									"text": "live.thisdevice",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"bang",
										"int",
										"int"
									],
									"patching_rect": [
										145,
										29,
										88,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-440",
									"maxclass": "newobj",
									"text": "deferlow",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										145,
										63,
										53,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-434",
									"maxclass": "live.tab",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"int",
										"",
										"float"
									],
									"varname": "browse_channel",
									"parameter_enable": 1,
									"presentation": 1,
									"presentation_rect": [
										6,
										5,
										460,
										18
									],
									"patching_rect": [
										660,
										28,
										430,
										20
									],
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Editor Channel",
											"parameter_shortname": "Editor Channel",
											"parameter_type": 2,
											"parameter_mmax": 5,
											"parameter_enum": [
												"Ch 1",
												"Ch 2",
												"Ch 3",
												"Ch 4",
												"Ch 5",
												"Ch 6"
											],
											"parameter_initial": [
												1
											],
											"parameter_initial_enable": 1,
											"parameter_invisible": 2
										}
									}
								}
							},
							{
								"box": {
									"id": "obj-435",
									"maxclass": "live.tab",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"int",
										"",
										"float"
									],
									"varname": "browse_page",
									"parameter_enable": 1,
									"presentation": 1,
									"presentation_rect": [
										6,
										26,
										460,
										18
									],
									"patching_rect": [
										660,
										61,
										430,
										20
									],
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Editor Page",
											"parameter_shortname": "Editor Page",
											"parameter_type": 2,
											"parameter_mmax": 4,
											"parameter_enum": [
												"Tone",
												"Noise",
												"Click / Mix",
												"Voice FX",
												"Kit FX"
											],
											"parameter_initial": [
												0
											],
											"parameter_initial_enable": 1,
											"parameter_invisible": 2
										}
									}
								}
							},
							{
								"box": {
									"id": "obj-436",
									"maxclass": "newobj",
									"text": "prepend channel",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										660,
										94,
										97,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-437",
									"maxclass": "newobj",
									"text": "prepend page",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										780,
										94,
										90,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-438",
									"maxclass": "v8.codebox",
									"varname": "control_pages",
									"filename": "none",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12,
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										660,
										137,
										430,
										220
									],
									"saved_object_attributes": {
										"parameter_enable": 0
									},
									"code": "const panel = this.patcher;\nconst pages = [\n    [\"tone_decay\",\"tone_level\",\"tone_pitch\",\"tone_freq\",\"tone_dyn_filter\",\"tone_bend_amount\",\"tone_bend_time\",\"tone_wave\",\"tone_spectra\",\"tone_decay_mode\"],\n    [\"noise_decay\",\"noise_level\",\"noise_filter_freq\",\"noise_filter_resonance\",\"noise_dyn_filter\",\"noise_filter_type\",\"noise_decay_mode\"],\n    [\"click_level\",\"click_type\",\"level\",\"pan\",\"mono_group\"],\n    [\"eq_freq\",\"eq_gain\",\"dist_amount\",\"dist_type\",\"delay_amount\",\"reverb_amount\"],\n    [\"delay_rate\",\"delay_feedback\",\"reverb_color\",\"reverb_type\"],\n];\nconst kitPage = 4;\nconst slots = [[5,55,92,48],[98,55,92,48],[191,55,92,48],[284,55,92,48],[377,55,92,48],[5,108,92,48],[98,108,92,48],[191,108,92,48],[284,108,92,48],[377,108,92,48]];\nlet selectedChannel = 2;\nlet selectedPage = 0;\nlet visible;\n\nfunction bang() {\n    showPage();\n}\n\nfunction channel(index) {\n    if (!Number.isInteger(index) || index < 0 || index > 5) return;\n    selectedChannel = index + 1;\n    showPage();\n}\n\nfunction follow_channel(index) {\n    if (!Number.isInteger(index) || index < 0 || index > 5) return;\n    panel.getnamed(\"browse_channel\").message(\"set\", index);\n    channel(index);\n}\n\nfunction page(index) {\n    if (!Number.isInteger(index) || index < 0 || index >= pages.length) return;\n    selectedPage = index;\n    showPage();\n}\n\nfunction vary(action, allVoices) {\n    if (allVoices) outlet(0, \"variation\", action, 0);\n    else if (selectedPage !== kitPage) outlet(0, \"variation\", action, selectedChannel);\n}\n\nfunction showPage() {\n    const shared = selectedPage === kitPage;\n    const prefix = shared ? \"\" : \"pad_\" + selectedChannel + \"_\";\n    const next = pages[selectedPage].map(key => prefix + key);\n\n    if (!visible) {\n        visible = [];\n        panel.apply(object => {\n            if (object.maxclass === \"live.dial\" && object.getattr(\"presentation\")) {\n                visible.push(object.varname);\n            }\n        });\n    }\n\n    for (const name of visible) {\n        if (!next.includes(name)) panel.getnamed(name).setattr(\"presentation\", 0);\n    }\n    for (const [index, name] of next.entries()) {\n        const dial = panel.getnamed(name);\n        if (!visible.includes(name)) dial.setattr(\"presentation\", 1);\n        // Max can reset the rectangle to the patching position when a dial is added to Presentation.\n        dial.setattr(\"presentation_rect\", slots[index]);\n    }\n    panel.getnamed(\"browse_channel\").setattr(\"active\", shared ? 0 : 1);\n    panel.getnamed(\"randomize_voice\").setattr(\"active\", shared ? 0 : 1);\n    panel.getnamed(\"mutate_voice\").setattr(\"active\", shared ? 0 : 1);\n    visible = next;\n}\nshowPage.local = 1;\n"
								}
							},
							{
								"box": {
									"id": "obj-100",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_tone_decay",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Tone Decay",
											"parameter_shortname": "Tone Decay",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Tone Decay.",
									"patching_rect": [
										25,
										500,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-102",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_tone_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Tone Level",
											"parameter_shortname": "Tone Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												25
											]
										}
									},
									"annotation": "Nord Channel 1 Tone Level.",
									"patching_rect": [
										168,
										500,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-104",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_tone_pitch",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Tone Pitch",
											"parameter_shortname": "Tone Pitch",
											"parameter_mmin": 0,
											"parameter_mmax": 127.5,
											"parameter_type": 0,
											"parameter_unitstyle": 1,
											"parameter_invisible": 0,
											"parameter_steps": 256,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												60
											]
										}
									},
									"annotation": "Nord Channel 1 Tone Pitch.",
									"patching_rect": [
										311,
										500,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-106",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_tone_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Tone Freq",
											"parameter_shortname": "Tone Freq",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Tone Freq.",
									"patching_rect": [
										454,
										500,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-108",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_tone_dyn_filter",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Tone Dyn Filter",
											"parameter_shortname": "Tone Dyn Filter",
											"parameter_mmin": 0,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Tone Dyn Filter.",
									"patching_rect": [
										597,
										500,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-110",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_tone_bend_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Bend Amount",
											"parameter_shortname": "Bend Amount",
											"parameter_mmin": -9,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Bend Amount.",
									"patching_rect": [
										740,
										500,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-112",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_tone_bend_time",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Bend Time",
											"parameter_shortname": "Bend Time",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Bend Time.",
									"patching_rect": [
										883,
										500,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-114",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_tone_wave",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Tone Wave CC",
											"parameter_shortname": "Tone Wave CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Tone Wave CC. Raw MIDI CC 46, range 0 to 127.",
									"patching_rect": [
										1026,
										500,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-116",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_tone_spectra",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Spectra CC",
											"parameter_shortname": "Spectra CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Spectra CC. Raw MIDI CC 30, range 0 to 127.",
									"patching_rect": [
										1169,
										500,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-118",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_tone_decay_mode",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Tone Decay Mode CC",
											"parameter_shortname": "Tone Decay Mode CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Tone Decay Mode CC. Raw MIDI CC 49, range 0 to 127.",
									"patching_rect": [
										1312,
										500,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-10",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_tone_decay",
									"annotation": "Nord Channel 2 Tone Decay.",
									"parameter_enable": 1,
									"patching_rect": [
										25,
										916,
										92,
										48
									],
									"presentation": 1,
									"presentation_rect": [
										5,
										55,
										92,
										48
									],
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Pad 2 Tone Decay",
											"parameter_shortname": "Ch 2 Decay",
											"parameter_type": 1,
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_unitstyle": 0
										}
									}
								}
							},
							{
								"box": {
									"id": "obj-20",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_tone_level",
									"annotation": "Nord Channel 2 Tone Level.",
									"parameter_enable": 1,
									"patching_rect": [
										168,
										916,
										92,
										48
									],
									"presentation": 1,
									"presentation_rect": [
										98,
										55,
										92,
										48
									],
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Channel 2 Tone Level",
											"parameter_shortname": "Ch 2 Tone Level",
											"parameter_type": 1,
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_unitstyle": 0,
											"parameter_initial": [
												25
											],
											"parameter_initial_enable": 1
										}
									}
								}
							},
							{
								"box": {
									"id": "obj-120",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_tone_pitch",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Tone Pitch",
											"parameter_shortname": "Tone Pitch",
											"parameter_mmin": 0,
											"parameter_mmax": 127.5,
											"parameter_type": 0,
											"parameter_unitstyle": 1,
											"parameter_invisible": 0,
											"parameter_steps": 256,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												60
											]
										}
									},
									"annotation": "Nord Channel 2 Tone Pitch.",
									"patching_rect": [
										311,
										916,
										92,
										48
									],
									"presentation": 1,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-122",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_tone_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Tone Freq",
											"parameter_shortname": "Tone Freq",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Tone Freq.",
									"patching_rect": [
										454,
										916,
										92,
										48
									],
									"presentation": 1,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-124",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_tone_dyn_filter",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Tone Dyn Filter",
											"parameter_shortname": "Tone Dyn Filter",
											"parameter_mmin": 0,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Tone Dyn Filter.",
									"patching_rect": [
										597,
										916,
										92,
										48
									],
									"presentation": 1,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-126",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_tone_bend_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Bend Amount",
											"parameter_shortname": "Bend Amount",
											"parameter_mmin": -9,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Bend Amount.",
									"patching_rect": [
										740,
										916,
										92,
										48
									],
									"presentation": 1,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-128",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_tone_bend_time",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Bend Time",
											"parameter_shortname": "Bend Time",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Bend Time.",
									"patching_rect": [
										883,
										916,
										92,
										48
									],
									"presentation": 1,
									"presentation_rect": [
										98,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-130",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_tone_wave",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Tone Wave CC",
											"parameter_shortname": "Tone Wave CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Tone Wave CC. Raw MIDI CC 46, range 0 to 127.",
									"patching_rect": [
										1026,
										916,
										92,
										48
									],
									"presentation": 1,
									"presentation_rect": [
										191,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-132",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_tone_spectra",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Spectra CC",
											"parameter_shortname": "Spectra CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Spectra CC. Raw MIDI CC 30, range 0 to 127.",
									"patching_rect": [
										1169,
										916,
										92,
										48
									],
									"presentation": 1,
									"presentation_rect": [
										284,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-134",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_tone_decay_mode",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Tone Decay Mode CC",
											"parameter_shortname": "Tone Decay Mode CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Tone Decay Mode CC. Raw MIDI CC 49, range 0 to 127.",
									"patching_rect": [
										1312,
										916,
										92,
										48
									],
									"presentation": 1,
									"presentation_rect": [
										377,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-136",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_tone_decay",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Tone Decay",
											"parameter_shortname": "Tone Decay",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Tone Decay.",
									"patching_rect": [
										25,
										1332,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-138",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_tone_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Tone Level",
											"parameter_shortname": "Tone Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												25
											]
										}
									},
									"annotation": "Nord Channel 3 Tone Level.",
									"patching_rect": [
										168,
										1332,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-140",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_tone_pitch",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Tone Pitch",
											"parameter_shortname": "Tone Pitch",
											"parameter_mmin": 0,
											"parameter_mmax": 127.5,
											"parameter_type": 0,
											"parameter_unitstyle": 1,
											"parameter_invisible": 0,
											"parameter_steps": 256,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												60
											]
										}
									},
									"annotation": "Nord Channel 3 Tone Pitch.",
									"patching_rect": [
										311,
										1332,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-142",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_tone_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Tone Freq",
											"parameter_shortname": "Tone Freq",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Tone Freq.",
									"patching_rect": [
										454,
										1332,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-144",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_tone_dyn_filter",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Tone Dyn Filter",
											"parameter_shortname": "Tone Dyn Filter",
											"parameter_mmin": 0,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Tone Dyn Filter.",
									"patching_rect": [
										597,
										1332,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-146",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_tone_bend_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Bend Amount",
											"parameter_shortname": "Bend Amount",
											"parameter_mmin": -9,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Bend Amount.",
									"patching_rect": [
										740,
										1332,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-148",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_tone_bend_time",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Bend Time",
											"parameter_shortname": "Bend Time",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Bend Time.",
									"patching_rect": [
										883,
										1332,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-150",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_tone_wave",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Tone Wave CC",
											"parameter_shortname": "Tone Wave CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Tone Wave CC. Raw MIDI CC 46, range 0 to 127.",
									"patching_rect": [
										1026,
										1332,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-152",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_tone_spectra",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Spectra CC",
											"parameter_shortname": "Spectra CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Spectra CC. Raw MIDI CC 30, range 0 to 127.",
									"patching_rect": [
										1169,
										1332,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-154",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_tone_decay_mode",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Tone Decay Mode CC",
											"parameter_shortname": "Tone Decay Mode CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Tone Decay Mode CC. Raw MIDI CC 49, range 0 to 127.",
									"patching_rect": [
										1312,
										1332,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-17",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_tone_decay",
									"annotation": "Nord Channel 4 Tone Decay.",
									"parameter_enable": 1,
									"patching_rect": [
										25,
										1748,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									],
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Pad 4 Tone Decay",
											"parameter_shortname": "Ch 4 Decay",
											"parameter_type": 1,
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_unitstyle": 0
										}
									}
								}
							},
							{
								"box": {
									"id": "obj-21",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_tone_level",
									"annotation": "Nord Channel 4 Tone Level.",
									"parameter_enable": 1,
									"patching_rect": [
										168,
										1748,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									],
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Channel 4 Tone Level",
											"parameter_shortname": "Ch 4 Tone Level",
											"parameter_type": 1,
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_unitstyle": 0,
											"parameter_initial": [
												25
											],
											"parameter_initial_enable": 1
										}
									}
								}
							},
							{
								"box": {
									"id": "obj-156",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_tone_pitch",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Tone Pitch",
											"parameter_shortname": "Tone Pitch",
											"parameter_mmin": 0,
											"parameter_mmax": 127.5,
											"parameter_type": 0,
											"parameter_unitstyle": 1,
											"parameter_invisible": 0,
											"parameter_steps": 256,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												60
											]
										}
									},
									"annotation": "Nord Channel 4 Tone Pitch.",
									"patching_rect": [
										311,
										1748,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-158",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_tone_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Tone Freq",
											"parameter_shortname": "Tone Freq",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Tone Freq.",
									"patching_rect": [
										454,
										1748,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-160",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_tone_dyn_filter",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Tone Dyn Filter",
											"parameter_shortname": "Tone Dyn Filter",
											"parameter_mmin": 0,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Tone Dyn Filter.",
									"patching_rect": [
										597,
										1748,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-162",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_tone_bend_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Bend Amount",
											"parameter_shortname": "Bend Amount",
											"parameter_mmin": -9,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Bend Amount.",
									"patching_rect": [
										740,
										1748,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-164",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_tone_bend_time",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Bend Time",
											"parameter_shortname": "Bend Time",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Bend Time.",
									"patching_rect": [
										883,
										1748,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-166",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_tone_wave",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Tone Wave CC",
											"parameter_shortname": "Tone Wave CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Tone Wave CC. Raw MIDI CC 46, range 0 to 127.",
									"patching_rect": [
										1026,
										1748,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-168",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_tone_spectra",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Spectra CC",
											"parameter_shortname": "Spectra CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Spectra CC. Raw MIDI CC 30, range 0 to 127.",
									"patching_rect": [
										1169,
										1748,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-170",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_tone_decay_mode",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Tone Decay Mode CC",
											"parameter_shortname": "Tone Decay Mode CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Tone Decay Mode CC. Raw MIDI CC 49, range 0 to 127.",
									"patching_rect": [
										1312,
										1748,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-172",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_tone_decay",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Tone Decay",
											"parameter_shortname": "Tone Decay",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Tone Decay.",
									"patching_rect": [
										25,
										2164,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-174",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_tone_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Tone Level",
											"parameter_shortname": "Tone Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												25
											]
										}
									},
									"annotation": "Nord Channel 5 Tone Level.",
									"patching_rect": [
										168,
										2164,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-176",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_tone_pitch",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Tone Pitch",
											"parameter_shortname": "Tone Pitch",
											"parameter_mmin": 0,
											"parameter_mmax": 127.5,
											"parameter_type": 0,
											"parameter_unitstyle": 1,
											"parameter_invisible": 0,
											"parameter_steps": 256,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												60
											]
										}
									},
									"annotation": "Nord Channel 5 Tone Pitch.",
									"patching_rect": [
										311,
										2164,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-178",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_tone_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Tone Freq",
											"parameter_shortname": "Tone Freq",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Tone Freq.",
									"patching_rect": [
										454,
										2164,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-180",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_tone_dyn_filter",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Tone Dyn Filter",
											"parameter_shortname": "Tone Dyn Filter",
											"parameter_mmin": 0,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Tone Dyn Filter.",
									"patching_rect": [
										597,
										2164,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-182",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_tone_bend_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Bend Amount",
											"parameter_shortname": "Bend Amount",
											"parameter_mmin": -9,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Bend Amount.",
									"patching_rect": [
										740,
										2164,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-184",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_tone_bend_time",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Bend Time",
											"parameter_shortname": "Bend Time",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Bend Time.",
									"patching_rect": [
										883,
										2164,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-186",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_tone_wave",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Tone Wave CC",
											"parameter_shortname": "Tone Wave CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Tone Wave CC. Raw MIDI CC 46, range 0 to 127.",
									"patching_rect": [
										1026,
										2164,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-188",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_tone_spectra",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Spectra CC",
											"parameter_shortname": "Spectra CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Spectra CC. Raw MIDI CC 30, range 0 to 127.",
									"patching_rect": [
										1169,
										2164,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-190",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_tone_decay_mode",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Tone Decay Mode CC",
											"parameter_shortname": "Tone Decay Mode CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Tone Decay Mode CC. Raw MIDI CC 49, range 0 to 127.",
									"patching_rect": [
										1312,
										2164,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-192",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_tone_decay",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Tone Decay",
											"parameter_shortname": "Tone Decay",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Tone Decay.",
									"patching_rect": [
										25,
										2580,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-194",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_tone_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Tone Level",
											"parameter_shortname": "Tone Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												25
											]
										}
									},
									"annotation": "Nord Channel 6 Tone Level.",
									"patching_rect": [
										168,
										2580,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-196",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_tone_pitch",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Tone Pitch",
											"parameter_shortname": "Tone Pitch",
											"parameter_mmin": 0,
											"parameter_mmax": 127.5,
											"parameter_type": 0,
											"parameter_unitstyle": 1,
											"parameter_invisible": 0,
											"parameter_steps": 256,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												60
											]
										}
									},
									"annotation": "Nord Channel 6 Tone Pitch.",
									"patching_rect": [
										311,
										2580,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-198",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_tone_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Tone Freq",
											"parameter_shortname": "Tone Freq",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Tone Freq.",
									"patching_rect": [
										454,
										2580,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-200",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_tone_dyn_filter",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Tone Dyn Filter",
											"parameter_shortname": "Tone Dyn Filter",
											"parameter_mmin": 0,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Tone Dyn Filter.",
									"patching_rect": [
										597,
										2580,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-202",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_tone_bend_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Bend Amount",
											"parameter_shortname": "Bend Amount",
											"parameter_mmin": -9,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Bend Amount.",
									"patching_rect": [
										740,
										2580,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-204",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_tone_bend_time",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Bend Time",
											"parameter_shortname": "Bend Time",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Bend Time.",
									"patching_rect": [
										883,
										2580,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-206",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_tone_wave",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Tone Wave CC",
											"parameter_shortname": "Tone Wave CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Tone Wave CC. Raw MIDI CC 46, range 0 to 127.",
									"patching_rect": [
										1026,
										2580,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-208",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_tone_spectra",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Spectra CC",
											"parameter_shortname": "Spectra CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Spectra CC. Raw MIDI CC 30, range 0 to 127.",
									"patching_rect": [
										1169,
										2580,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-210",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_tone_decay_mode",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Tone Decay Mode CC",
											"parameter_shortname": "Tone Decay Mode CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Tone Decay Mode CC. Raw MIDI CC 49, range 0 to 127.",
									"patching_rect": [
										1312,
										2580,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-212",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_noise_decay",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Noise Decay",
											"parameter_shortname": "Noise Decay",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Noise Decay.",
									"patching_rect": [
										25,
										604,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-214",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_noise_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Noise Level",
											"parameter_shortname": "Noise Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Noise Level.",
									"patching_rect": [
										168,
										604,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-216",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_noise_filter_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Noise Filter Freq",
											"parameter_shortname": "Noise Filter Freq",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Noise Filter Freq.",
									"patching_rect": [
										311,
										604,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-218",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_noise_filter_resonance",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Noise Resonance",
											"parameter_shortname": "Noise Resonance",
											"parameter_mmin": 0,
											"parameter_mmax": 20,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Noise Resonance.",
									"patching_rect": [
										454,
										604,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-220",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_noise_dyn_filter",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Noise Dyn Filter",
											"parameter_shortname": "Noise Dyn Filter",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Noise Dyn Filter.",
									"patching_rect": [
										597,
										604,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-222",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_noise_filter_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Noise Filter Type CC",
											"parameter_shortname": "Noise Filter Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Noise Filter Type CC. Raw MIDI CC 15, range 0 to 127.",
									"patching_rect": [
										740,
										604,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-224",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_noise_decay_mode",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Noise Decay Mode CC",
											"parameter_shortname": "Noise Decay Mode CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Noise Decay Mode CC. Raw MIDI CC 20, range 0 to 127.",
									"patching_rect": [
										883,
										604,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-226",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_noise_decay",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Noise Decay",
											"parameter_shortname": "Noise Decay",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Noise Decay.",
									"patching_rect": [
										25,
										1020,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-228",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_noise_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Noise Level",
											"parameter_shortname": "Noise Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Noise Level.",
									"patching_rect": [
										168,
										1020,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-230",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_noise_filter_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Noise Filter Freq",
											"parameter_shortname": "Noise Filter Freq",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Noise Filter Freq.",
									"patching_rect": [
										311,
										1020,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-232",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_noise_filter_resonance",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Noise Resonance",
											"parameter_shortname": "Noise Resonance",
											"parameter_mmin": 0,
											"parameter_mmax": 20,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Noise Resonance.",
									"patching_rect": [
										454,
										1020,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-234",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_noise_dyn_filter",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Noise Dyn Filter",
											"parameter_shortname": "Noise Dyn Filter",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Noise Dyn Filter.",
									"patching_rect": [
										597,
										1020,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-236",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_noise_filter_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Noise Filter Type CC",
											"parameter_shortname": "Noise Filter Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Noise Filter Type CC. Raw MIDI CC 15, range 0 to 127.",
									"patching_rect": [
										740,
										1020,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-238",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_noise_decay_mode",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Noise Decay Mode CC",
											"parameter_shortname": "Noise Decay Mode CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Noise Decay Mode CC. Raw MIDI CC 20, range 0 to 127.",
									"patching_rect": [
										883,
										1020,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-240",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_noise_decay",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Noise Decay",
											"parameter_shortname": "Noise Decay",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Noise Decay.",
									"patching_rect": [
										25,
										1436,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-242",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_noise_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Noise Level",
											"parameter_shortname": "Noise Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Noise Level.",
									"patching_rect": [
										168,
										1436,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-244",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_noise_filter_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Noise Filter Freq",
											"parameter_shortname": "Noise Filter Freq",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Noise Filter Freq.",
									"patching_rect": [
										311,
										1436,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-246",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_noise_filter_resonance",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Noise Resonance",
											"parameter_shortname": "Noise Resonance",
											"parameter_mmin": 0,
											"parameter_mmax": 20,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Noise Resonance.",
									"patching_rect": [
										454,
										1436,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-248",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_noise_dyn_filter",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Noise Dyn Filter",
											"parameter_shortname": "Noise Dyn Filter",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Noise Dyn Filter.",
									"patching_rect": [
										597,
										1436,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-250",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_noise_filter_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Noise Filter Type CC",
											"parameter_shortname": "Noise Filter Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Noise Filter Type CC. Raw MIDI CC 15, range 0 to 127.",
									"patching_rect": [
										740,
										1436,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-252",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_noise_decay_mode",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Noise Decay Mode CC",
											"parameter_shortname": "Noise Decay Mode CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Noise Decay Mode CC. Raw MIDI CC 20, range 0 to 127.",
									"patching_rect": [
										883,
										1436,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-254",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_noise_decay",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Noise Decay",
											"parameter_shortname": "Noise Decay",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Noise Decay.",
									"patching_rect": [
										25,
										1852,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-256",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_noise_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Noise Level",
											"parameter_shortname": "Noise Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Noise Level.",
									"patching_rect": [
										168,
										1852,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-258",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_noise_filter_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Noise Filter Freq",
											"parameter_shortname": "Noise Filter Freq",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Noise Filter Freq.",
									"patching_rect": [
										311,
										1852,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-260",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_noise_filter_resonance",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Noise Resonance",
											"parameter_shortname": "Noise Resonance",
											"parameter_mmin": 0,
											"parameter_mmax": 20,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Noise Resonance.",
									"patching_rect": [
										454,
										1852,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-262",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_noise_dyn_filter",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Noise Dyn Filter",
											"parameter_shortname": "Noise Dyn Filter",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Noise Dyn Filter.",
									"patching_rect": [
										597,
										1852,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-264",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_noise_filter_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Noise Filter Type CC",
											"parameter_shortname": "Noise Filter Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Noise Filter Type CC. Raw MIDI CC 15, range 0 to 127.",
									"patching_rect": [
										740,
										1852,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-266",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_noise_decay_mode",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Noise Decay Mode CC",
											"parameter_shortname": "Noise Decay Mode CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Noise Decay Mode CC. Raw MIDI CC 20, range 0 to 127.",
									"patching_rect": [
										883,
										1852,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-268",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_noise_decay",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Noise Decay",
											"parameter_shortname": "Noise Decay",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Noise Decay.",
									"patching_rect": [
										25,
										2268,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-270",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_noise_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Noise Level",
											"parameter_shortname": "Noise Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Noise Level.",
									"patching_rect": [
										168,
										2268,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-272",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_noise_filter_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Noise Filter Freq",
											"parameter_shortname": "Noise Filter Freq",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Noise Filter Freq.",
									"patching_rect": [
										311,
										2268,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-274",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_noise_filter_resonance",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Noise Resonance",
											"parameter_shortname": "Noise Resonance",
											"parameter_mmin": 0,
											"parameter_mmax": 20,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Noise Resonance.",
									"patching_rect": [
										454,
										2268,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-276",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_noise_dyn_filter",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Noise Dyn Filter",
											"parameter_shortname": "Noise Dyn Filter",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Noise Dyn Filter.",
									"patching_rect": [
										597,
										2268,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-278",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_noise_filter_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Noise Filter Type CC",
											"parameter_shortname": "Noise Filter Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Noise Filter Type CC. Raw MIDI CC 15, range 0 to 127.",
									"patching_rect": [
										740,
										2268,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-280",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_noise_decay_mode",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Noise Decay Mode CC",
											"parameter_shortname": "Noise Decay Mode CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Noise Decay Mode CC. Raw MIDI CC 20, range 0 to 127.",
									"patching_rect": [
										883,
										2268,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-282",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_noise_decay",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Noise Decay",
											"parameter_shortname": "Noise Decay",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Noise Decay.",
									"patching_rect": [
										25,
										2684,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-284",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_noise_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Noise Level",
											"parameter_shortname": "Noise Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Noise Level.",
									"patching_rect": [
										168,
										2684,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-286",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_noise_filter_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Noise Filter Freq",
											"parameter_shortname": "Noise Filter Freq",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Noise Filter Freq.",
									"patching_rect": [
										311,
										2684,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-288",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_noise_filter_resonance",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Noise Resonance",
											"parameter_shortname": "Noise Resonance",
											"parameter_mmin": 0,
											"parameter_mmax": 20,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Noise Resonance.",
									"patching_rect": [
										454,
										2684,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-290",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_noise_dyn_filter",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Noise Dyn Filter",
											"parameter_shortname": "Noise Dyn Filter",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Noise Dyn Filter.",
									"patching_rect": [
										597,
										2684,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-292",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_noise_filter_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Noise Filter Type CC",
											"parameter_shortname": "Noise Filter Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Noise Filter Type CC. Raw MIDI CC 15, range 0 to 127.",
									"patching_rect": [
										740,
										2684,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-294",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_noise_decay_mode",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Noise Decay Mode CC",
											"parameter_shortname": "Noise Decay Mode CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Noise Decay Mode CC. Raw MIDI CC 20, range 0 to 127.",
									"patching_rect": [
										883,
										2684,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-296",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_click_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Click Level",
											"parameter_shortname": "Click Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Click Level.",
									"patching_rect": [
										25,
										708,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-298",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_click_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Click Type CC",
											"parameter_shortname": "Click Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Click Type CC. Raw MIDI CC 57, range 0 to 127.",
									"patching_rect": [
										168,
										708,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-300",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Channel Level",
											"parameter_shortname": "Channel Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												25
											]
										}
									},
									"annotation": "Nord Channel 1 Channel Level.",
									"patching_rect": [
										311,
										708,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-302",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_pan",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Pan",
											"parameter_shortname": "Pan",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Pan.",
									"patching_rect": [
										454,
										708,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-304",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_mono_group",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Mono Group CC",
											"parameter_shortname": "Mono Group CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Mono Group CC. Raw MIDI CC 59, range 0 to 127.",
									"patching_rect": [
										597,
										708,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-306",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_click_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Click Level",
											"parameter_shortname": "Click Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Click Level.",
									"patching_rect": [
										25,
										1124,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-308",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_click_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Click Type CC",
											"parameter_shortname": "Click Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Click Type CC. Raw MIDI CC 57, range 0 to 127.",
									"patching_rect": [
										168,
										1124,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-310",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Channel Level",
											"parameter_shortname": "Channel Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												25
											]
										}
									},
									"annotation": "Nord Channel 2 Channel Level.",
									"patching_rect": [
										311,
										1124,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-312",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_pan",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Pan",
											"parameter_shortname": "Pan",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Pan.",
									"patching_rect": [
										454,
										1124,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-314",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_mono_group",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Mono Group CC",
											"parameter_shortname": "Mono Group CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Mono Group CC. Raw MIDI CC 59, range 0 to 127.",
									"patching_rect": [
										597,
										1124,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-316",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_click_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Click Level",
											"parameter_shortname": "Click Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Click Level.",
									"patching_rect": [
										25,
										1540,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-318",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_click_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Click Type CC",
											"parameter_shortname": "Click Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Click Type CC. Raw MIDI CC 57, range 0 to 127.",
									"patching_rect": [
										168,
										1540,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-320",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Channel Level",
											"parameter_shortname": "Channel Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												25
											]
										}
									},
									"annotation": "Nord Channel 3 Channel Level.",
									"patching_rect": [
										311,
										1540,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-322",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_pan",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Pan",
											"parameter_shortname": "Pan",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Pan.",
									"patching_rect": [
										454,
										1540,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-324",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_mono_group",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Mono Group CC",
											"parameter_shortname": "Mono Group CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Mono Group CC. Raw MIDI CC 59, range 0 to 127.",
									"patching_rect": [
										597,
										1540,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-326",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_click_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Click Level",
											"parameter_shortname": "Click Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Click Level.",
									"patching_rect": [
										25,
										1956,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-328",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_click_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Click Type CC",
											"parameter_shortname": "Click Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Click Type CC. Raw MIDI CC 57, range 0 to 127.",
									"patching_rect": [
										168,
										1956,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-330",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Channel Level",
											"parameter_shortname": "Channel Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												25
											]
										}
									},
									"annotation": "Nord Channel 4 Channel Level.",
									"patching_rect": [
										311,
										1956,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-332",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_pan",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Pan",
											"parameter_shortname": "Pan",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Pan.",
									"patching_rect": [
										454,
										1956,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-334",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_mono_group",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Mono Group CC",
											"parameter_shortname": "Mono Group CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Mono Group CC. Raw MIDI CC 59, range 0 to 127.",
									"patching_rect": [
										597,
										1956,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-336",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_click_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Click Level",
											"parameter_shortname": "Click Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Click Level.",
									"patching_rect": [
										25,
										2372,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-338",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_click_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Click Type CC",
											"parameter_shortname": "Click Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Click Type CC. Raw MIDI CC 57, range 0 to 127.",
									"patching_rect": [
										168,
										2372,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-340",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Channel Level",
											"parameter_shortname": "Channel Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												25
											]
										}
									},
									"annotation": "Nord Channel 5 Channel Level.",
									"patching_rect": [
										311,
										2372,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-342",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_pan",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Pan",
											"parameter_shortname": "Pan",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Pan.",
									"patching_rect": [
										454,
										2372,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-344",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_mono_group",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Mono Group CC",
											"parameter_shortname": "Mono Group CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Mono Group CC. Raw MIDI CC 59, range 0 to 127.",
									"patching_rect": [
										597,
										2372,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-346",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_click_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Click Level",
											"parameter_shortname": "Click Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Click Level.",
									"patching_rect": [
										25,
										2788,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-348",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_click_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Click Type CC",
											"parameter_shortname": "Click Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Click Type CC. Raw MIDI CC 57, range 0 to 127.",
									"patching_rect": [
										168,
										2788,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-350",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_level",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Channel Level",
											"parameter_shortname": "Channel Level",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0,
											"parameter_initial_enable": 1,
											"parameter_initial": [
												25
											]
										}
									},
									"annotation": "Nord Channel 6 Channel Level.",
									"patching_rect": [
										311,
										2788,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-352",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_pan",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Pan",
											"parameter_shortname": "Pan",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Pan.",
									"patching_rect": [
										454,
										2788,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-354",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_mono_group",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Mono Group CC",
											"parameter_shortname": "Mono Group CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Mono Group CC. Raw MIDI CC 59, range 0 to 127.",
									"patching_rect": [
										597,
										2788,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-356",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_eq_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 EQ Frequency",
											"parameter_shortname": "EQ Frequency",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 EQ Frequency.",
									"patching_rect": [
										25,
										812,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-358",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_eq_gain",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 EQ Gain",
											"parameter_shortname": "EQ Gain",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 EQ Gain.",
									"patching_rect": [
										168,
										812,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-360",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_dist_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Dist Amount",
											"parameter_shortname": "Dist Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Dist Amount.",
									"patching_rect": [
										311,
										812,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-362",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_dist_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Dist Type CC",
											"parameter_shortname": "Dist Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Dist Type CC. Raw MIDI CC 24, range 0 to 127.",
									"patching_rect": [
										454,
										812,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-364",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_delay_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Delay Amount",
											"parameter_shortname": "Delay Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Delay Amount.",
									"patching_rect": [
										597,
										812,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-366",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_1_reverb_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 1 Reverb Amount",
											"parameter_shortname": "Reverb Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 1 Reverb Amount.",
									"patching_rect": [
										740,
										812,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-368",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_eq_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 EQ Frequency",
											"parameter_shortname": "EQ Frequency",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 EQ Frequency.",
									"patching_rect": [
										25,
										1228,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-370",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_eq_gain",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 EQ Gain",
											"parameter_shortname": "EQ Gain",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 EQ Gain.",
									"patching_rect": [
										168,
										1228,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-372",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_dist_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Dist Amount",
											"parameter_shortname": "Dist Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Dist Amount.",
									"patching_rect": [
										311,
										1228,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-374",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_dist_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Dist Type CC",
											"parameter_shortname": "Dist Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Dist Type CC. Raw MIDI CC 24, range 0 to 127.",
									"patching_rect": [
										454,
										1228,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-376",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_delay_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Delay Amount",
											"parameter_shortname": "Delay Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Delay Amount.",
									"patching_rect": [
										597,
										1228,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-378",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_2_reverb_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 2 Reverb Amount",
											"parameter_shortname": "Reverb Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 2 Reverb Amount.",
									"patching_rect": [
										740,
										1228,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-380",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_eq_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 EQ Frequency",
											"parameter_shortname": "EQ Frequency",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 EQ Frequency.",
									"patching_rect": [
										25,
										1644,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-382",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_eq_gain",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 EQ Gain",
											"parameter_shortname": "EQ Gain",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 EQ Gain.",
									"patching_rect": [
										168,
										1644,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-384",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_dist_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Dist Amount",
											"parameter_shortname": "Dist Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Dist Amount.",
									"patching_rect": [
										311,
										1644,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-386",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_dist_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Dist Type CC",
											"parameter_shortname": "Dist Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Dist Type CC. Raw MIDI CC 24, range 0 to 127.",
									"patching_rect": [
										454,
										1644,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-388",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_delay_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Delay Amount",
											"parameter_shortname": "Delay Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Delay Amount.",
									"patching_rect": [
										597,
										1644,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-390",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_3_reverb_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 3 Reverb Amount",
											"parameter_shortname": "Reverb Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 3 Reverb Amount.",
									"patching_rect": [
										740,
										1644,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-392",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_eq_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 EQ Frequency",
											"parameter_shortname": "EQ Frequency",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 EQ Frequency.",
									"patching_rect": [
										25,
										2060,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-394",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_eq_gain",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 EQ Gain",
											"parameter_shortname": "EQ Gain",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 EQ Gain.",
									"patching_rect": [
										168,
										2060,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-396",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_dist_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Dist Amount",
											"parameter_shortname": "Dist Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Dist Amount.",
									"patching_rect": [
										311,
										2060,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-398",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_dist_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Dist Type CC",
											"parameter_shortname": "Dist Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Dist Type CC. Raw MIDI CC 24, range 0 to 127.",
									"patching_rect": [
										454,
										2060,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-400",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_delay_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Delay Amount",
											"parameter_shortname": "Delay Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Delay Amount.",
									"patching_rect": [
										597,
										2060,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-402",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_4_reverb_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 4 Reverb Amount",
											"parameter_shortname": "Reverb Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 4 Reverb Amount.",
									"patching_rect": [
										740,
										2060,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-404",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_eq_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 EQ Frequency",
											"parameter_shortname": "EQ Frequency",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 EQ Frequency.",
									"patching_rect": [
										25,
										2476,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-406",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_eq_gain",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 EQ Gain",
											"parameter_shortname": "EQ Gain",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 EQ Gain.",
									"patching_rect": [
										168,
										2476,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-408",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_dist_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Dist Amount",
											"parameter_shortname": "Dist Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Dist Amount.",
									"patching_rect": [
										311,
										2476,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-410",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_dist_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Dist Type CC",
											"parameter_shortname": "Dist Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Dist Type CC. Raw MIDI CC 24, range 0 to 127.",
									"patching_rect": [
										454,
										2476,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-412",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_delay_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Delay Amount",
											"parameter_shortname": "Delay Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Delay Amount.",
									"patching_rect": [
										597,
										2476,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-414",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_5_reverb_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 5 Reverb Amount",
											"parameter_shortname": "Reverb Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 5 Reverb Amount.",
									"patching_rect": [
										740,
										2476,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-416",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_eq_freq",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 EQ Frequency",
											"parameter_shortname": "EQ Frequency",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 EQ Frequency.",
									"patching_rect": [
										25,
										2892,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-418",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_eq_gain",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 EQ Gain",
											"parameter_shortname": "EQ Gain",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 EQ Gain.",
									"patching_rect": [
										168,
										2892,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-420",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_dist_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Dist Amount",
											"parameter_shortname": "Dist Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Dist Amount.",
									"patching_rect": [
										311,
										2892,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-422",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_dist_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Dist Type CC",
											"parameter_shortname": "Dist Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Dist Type CC. Raw MIDI CC 24, range 0 to 127.",
									"patching_rect": [
										454,
										2892,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-424",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_delay_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Delay Amount",
											"parameter_shortname": "Delay Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Delay Amount.",
									"patching_rect": [
										597,
										2892,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										377,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-426",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "pad_6_reverb_amount",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Ch 6 Reverb Amount",
											"parameter_shortname": "Reverb Amount",
											"parameter_mmin": 0,
											"parameter_mmax": 50,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Nord Channel 6 Reverb Amount.",
									"patching_rect": [
										740,
										2892,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										108,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-428",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "delay_rate",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Delay Rate CC",
											"parameter_shortname": "Delay Rate CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Kit Delay Rate CC. Raw MIDI CC 44, range 0 to 127.",
									"patching_rect": [
										25,
										2996,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										5,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-22",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "delay_feedback",
									"annotation": "Kit Delay Feedback.",
									"parameter_enable": 1,
									"patching_rect": [
										168,
										2996,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										98,
										55,
										92,
										48
									],
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Delay Feedback",
											"parameter_shortname": "Delay Feedback",
											"parameter_type": 1,
											"parameter_mmin": 0,
											"parameter_mmax": 20,
											"parameter_unitstyle": 0
										}
									}
								}
							},
							{
								"box": {
									"id": "obj-430",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "reverb_color",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Reverb Color",
											"parameter_shortname": "Reverb Color",
											"parameter_mmin": -9,
											"parameter_mmax": 9,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Kit Reverb Color.",
									"patching_rect": [
										311,
										2996,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										191,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-432",
									"maxclass": "live.dial",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"float"
									],
									"varname": "reverb_type",
									"parameter_enable": 1,
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Reverb Type CC",
											"parameter_shortname": "Reverb Type CC",
											"parameter_mmin": 0,
											"parameter_mmax": 127,
											"parameter_type": 1,
											"parameter_unitstyle": 0,
											"parameter_invisible": 0
										}
									},
									"annotation": "Kit Reverb Type CC. Raw MIDI CC 12, range 0 to 127.",
									"patching_rect": [
										454,
										2996,
										92,
										48
									],
									"presentation": 0,
									"presentation_rect": [
										284,
										55,
										92,
										48
									]
								}
							},
							{
								"box": {
									"id": "obj-101",
									"maxclass": "newobj",
									"text": "prepend edit 1 50",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										553,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-103",
									"maxclass": "newobj",
									"text": "prepend edit 1 19",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										553,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-105",
									"maxclass": "newobj",
									"text": "prepend edit 1 31",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										553,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-107",
									"maxclass": "newobj",
									"text": "prepend edit 1 52",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										553,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-109",
									"maxclass": "newobj",
									"text": "prepend edit 1 53",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										553,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-111",
									"maxclass": "newobj",
									"text": "prepend edit 1 54",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										553,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-113",
									"maxclass": "newobj",
									"text": "prepend edit 1 55",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										883,
										553,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-115",
									"maxclass": "newobj",
									"text": "prepend edit 1 46",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1026,
										553,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-117",
									"maxclass": "newobj",
									"text": "prepend edit 1 30",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1169,
										553,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-119",
									"maxclass": "newobj",
									"text": "prepend edit 1 49",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1312,
										553,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-11",
									"maxclass": "newobj",
									"text": "prepend edit 2 50",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										969,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-23",
									"maxclass": "newobj",
									"text": "prepend edit 2 19",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										969,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-121",
									"maxclass": "newobj",
									"text": "prepend edit 2 31",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										969,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-123",
									"maxclass": "newobj",
									"text": "prepend edit 2 52",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										969,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-125",
									"maxclass": "newobj",
									"text": "prepend edit 2 53",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										969,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-127",
									"maxclass": "newobj",
									"text": "prepend edit 2 54",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										969,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-129",
									"maxclass": "newobj",
									"text": "prepend edit 2 55",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										883,
										969,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-131",
									"maxclass": "newobj",
									"text": "prepend edit 2 46",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1026,
										969,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-133",
									"maxclass": "newobj",
									"text": "prepend edit 2 30",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1169,
										969,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-135",
									"maxclass": "newobj",
									"text": "prepend edit 2 49",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1312,
										969,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-137",
									"maxclass": "newobj",
									"text": "prepend edit 3 50",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										1385,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-139",
									"maxclass": "newobj",
									"text": "prepend edit 3 19",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										1385,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-141",
									"maxclass": "newobj",
									"text": "prepend edit 3 31",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										1385,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-143",
									"maxclass": "newobj",
									"text": "prepend edit 3 52",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										1385,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-145",
									"maxclass": "newobj",
									"text": "prepend edit 3 53",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										1385,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-147",
									"maxclass": "newobj",
									"text": "prepend edit 3 54",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										1385,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-149",
									"maxclass": "newobj",
									"text": "prepend edit 3 55",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										883,
										1385,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-151",
									"maxclass": "newobj",
									"text": "prepend edit 3 46",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1026,
										1385,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-153",
									"maxclass": "newobj",
									"text": "prepend edit 3 30",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1169,
										1385,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-155",
									"maxclass": "newobj",
									"text": "prepend edit 3 49",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1312,
										1385,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-18",
									"maxclass": "newobj",
									"text": "prepend edit 4 50",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										1801,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-24",
									"maxclass": "newobj",
									"text": "prepend edit 4 19",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										1801,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-157",
									"maxclass": "newobj",
									"text": "prepend edit 4 31",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										1801,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-159",
									"maxclass": "newobj",
									"text": "prepend edit 4 52",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										1801,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-161",
									"maxclass": "newobj",
									"text": "prepend edit 4 53",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										1801,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-163",
									"maxclass": "newobj",
									"text": "prepend edit 4 54",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										1801,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-165",
									"maxclass": "newobj",
									"text": "prepend edit 4 55",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										883,
										1801,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-167",
									"maxclass": "newobj",
									"text": "prepend edit 4 46",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1026,
										1801,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-169",
									"maxclass": "newobj",
									"text": "prepend edit 4 30",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1169,
										1801,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-171",
									"maxclass": "newobj",
									"text": "prepend edit 4 49",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1312,
										1801,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-173",
									"maxclass": "newobj",
									"text": "prepend edit 5 50",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										2217,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-175",
									"maxclass": "newobj",
									"text": "prepend edit 5 19",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										2217,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-177",
									"maxclass": "newobj",
									"text": "prepend edit 5 31",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										2217,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-179",
									"maxclass": "newobj",
									"text": "prepend edit 5 52",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										2217,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-181",
									"maxclass": "newobj",
									"text": "prepend edit 5 53",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										2217,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-183",
									"maxclass": "newobj",
									"text": "prepend edit 5 54",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										2217,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-185",
									"maxclass": "newobj",
									"text": "prepend edit 5 55",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										883,
										2217,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-187",
									"maxclass": "newobj",
									"text": "prepend edit 5 46",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1026,
										2217,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-189",
									"maxclass": "newobj",
									"text": "prepend edit 5 30",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1169,
										2217,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-191",
									"maxclass": "newobj",
									"text": "prepend edit 5 49",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1312,
										2217,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-193",
									"maxclass": "newobj",
									"text": "prepend edit 6 50",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										2633,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-195",
									"maxclass": "newobj",
									"text": "prepend edit 6 19",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										2633,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-197",
									"maxclass": "newobj",
									"text": "prepend edit 6 31",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										2633,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-199",
									"maxclass": "newobj",
									"text": "prepend edit 6 52",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										2633,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-201",
									"maxclass": "newobj",
									"text": "prepend edit 6 53",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										2633,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-203",
									"maxclass": "newobj",
									"text": "prepend edit 6 54",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										2633,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-205",
									"maxclass": "newobj",
									"text": "prepend edit 6 55",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										883,
										2633,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-207",
									"maxclass": "newobj",
									"text": "prepend edit 6 46",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1026,
										2633,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-209",
									"maxclass": "newobj",
									"text": "prepend edit 6 30",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1169,
										2633,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-211",
									"maxclass": "newobj",
									"text": "prepend edit 6 49",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1312,
										2633,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-213",
									"maxclass": "newobj",
									"text": "prepend edit 1 21",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										657,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-215",
									"maxclass": "newobj",
									"text": "prepend edit 1 18",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										657,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-217",
									"maxclass": "newobj",
									"text": "prepend edit 1 14",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										657,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-219",
									"maxclass": "newobj",
									"text": "prepend edit 1 17",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										657,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-221",
									"maxclass": "newobj",
									"text": "prepend edit 1 16",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										657,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-223",
									"maxclass": "newobj",
									"text": "prepend edit 1 15",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										657,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-225",
									"maxclass": "newobj",
									"text": "prepend edit 1 20",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										883,
										657,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-227",
									"maxclass": "newobj",
									"text": "prepend edit 2 21",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										1073,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-229",
									"maxclass": "newobj",
									"text": "prepend edit 2 18",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										1073,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-231",
									"maxclass": "newobj",
									"text": "prepend edit 2 14",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										1073,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-233",
									"maxclass": "newobj",
									"text": "prepend edit 2 17",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										1073,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-235",
									"maxclass": "newobj",
									"text": "prepend edit 2 16",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										1073,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-237",
									"maxclass": "newobj",
									"text": "prepend edit 2 15",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										1073,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-239",
									"maxclass": "newobj",
									"text": "prepend edit 2 20",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										883,
										1073,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-241",
									"maxclass": "newobj",
									"text": "prepend edit 3 21",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										1489,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-243",
									"maxclass": "newobj",
									"text": "prepend edit 3 18",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										1489,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-245",
									"maxclass": "newobj",
									"text": "prepend edit 3 14",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										1489,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-247",
									"maxclass": "newobj",
									"text": "prepend edit 3 17",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										1489,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-249",
									"maxclass": "newobj",
									"text": "prepend edit 3 16",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										1489,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-251",
									"maxclass": "newobj",
									"text": "prepend edit 3 15",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										1489,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-253",
									"maxclass": "newobj",
									"text": "prepend edit 3 20",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										883,
										1489,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-255",
									"maxclass": "newobj",
									"text": "prepend edit 4 21",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										1905,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-257",
									"maxclass": "newobj",
									"text": "prepend edit 4 18",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										1905,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-259",
									"maxclass": "newobj",
									"text": "prepend edit 4 14",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										1905,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-261",
									"maxclass": "newobj",
									"text": "prepend edit 4 17",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										1905,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-263",
									"maxclass": "newobj",
									"text": "prepend edit 4 16",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										1905,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-265",
									"maxclass": "newobj",
									"text": "prepend edit 4 15",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										1905,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-267",
									"maxclass": "newobj",
									"text": "prepend edit 4 20",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										883,
										1905,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-269",
									"maxclass": "newobj",
									"text": "prepend edit 5 21",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										2321,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-271",
									"maxclass": "newobj",
									"text": "prepend edit 5 18",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										2321,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-273",
									"maxclass": "newobj",
									"text": "prepend edit 5 14",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										2321,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-275",
									"maxclass": "newobj",
									"text": "prepend edit 5 17",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										2321,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-277",
									"maxclass": "newobj",
									"text": "prepend edit 5 16",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										2321,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-279",
									"maxclass": "newobj",
									"text": "prepend edit 5 15",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										2321,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-281",
									"maxclass": "newobj",
									"text": "prepend edit 5 20",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										883,
										2321,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-283",
									"maxclass": "newobj",
									"text": "prepend edit 6 21",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										2737,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-285",
									"maxclass": "newobj",
									"text": "prepend edit 6 18",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										2737,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-287",
									"maxclass": "newobj",
									"text": "prepend edit 6 14",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										2737,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-289",
									"maxclass": "newobj",
									"text": "prepend edit 6 17",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										2737,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-291",
									"maxclass": "newobj",
									"text": "prepend edit 6 16",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										2737,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-293",
									"maxclass": "newobj",
									"text": "prepend edit 6 15",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										2737,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-295",
									"maxclass": "newobj",
									"text": "prepend edit 6 20",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										883,
										2737,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-297",
									"maxclass": "newobj",
									"text": "prepend edit 1 56",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										761,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-299",
									"maxclass": "newobj",
									"text": "prepend edit 1 57",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										761,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-301",
									"maxclass": "newobj",
									"text": "prepend edit 1 7",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										761,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-303",
									"maxclass": "newobj",
									"text": "prepend edit 1 10",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										761,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-305",
									"maxclass": "newobj",
									"text": "prepend edit 1 59",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										761,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-307",
									"maxclass": "newobj",
									"text": "prepend edit 2 56",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										1177,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-309",
									"maxclass": "newobj",
									"text": "prepend edit 2 57",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										1177,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-311",
									"maxclass": "newobj",
									"text": "prepend edit 2 7",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										1177,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-313",
									"maxclass": "newobj",
									"text": "prepend edit 2 10",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										1177,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-315",
									"maxclass": "newobj",
									"text": "prepend edit 2 59",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										1177,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-317",
									"maxclass": "newobj",
									"text": "prepend edit 3 56",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										1593,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-319",
									"maxclass": "newobj",
									"text": "prepend edit 3 57",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										1593,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-321",
									"maxclass": "newobj",
									"text": "prepend edit 3 7",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										1593,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-323",
									"maxclass": "newobj",
									"text": "prepend edit 3 10",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										1593,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-325",
									"maxclass": "newobj",
									"text": "prepend edit 3 59",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										1593,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-327",
									"maxclass": "newobj",
									"text": "prepend edit 4 56",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										2009,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-329",
									"maxclass": "newobj",
									"text": "prepend edit 4 57",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										2009,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-331",
									"maxclass": "newobj",
									"text": "prepend edit 4 7",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										2009,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-333",
									"maxclass": "newobj",
									"text": "prepend edit 4 10",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										2009,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-335",
									"maxclass": "newobj",
									"text": "prepend edit 4 59",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										2009,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-337",
									"maxclass": "newobj",
									"text": "prepend edit 5 56",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										2425,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-339",
									"maxclass": "newobj",
									"text": "prepend edit 5 57",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										2425,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-341",
									"maxclass": "newobj",
									"text": "prepend edit 5 7",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										2425,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-343",
									"maxclass": "newobj",
									"text": "prepend edit 5 10",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										2425,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-345",
									"maxclass": "newobj",
									"text": "prepend edit 5 59",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										2425,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-347",
									"maxclass": "newobj",
									"text": "prepend edit 6 56",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										2841,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-349",
									"maxclass": "newobj",
									"text": "prepend edit 6 57",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										2841,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-351",
									"maxclass": "newobj",
									"text": "prepend edit 6 7",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										2841,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-353",
									"maxclass": "newobj",
									"text": "prepend edit 6 10",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										2841,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-355",
									"maxclass": "newobj",
									"text": "prepend edit 6 59",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										2841,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-357",
									"maxclass": "newobj",
									"text": "prepend edit 1 25",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										865,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-359",
									"maxclass": "newobj",
									"text": "prepend edit 1 26",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										865,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-361",
									"maxclass": "newobj",
									"text": "prepend edit 1 23",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										865,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-363",
									"maxclass": "newobj",
									"text": "prepend edit 1 24",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										865,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-365",
									"maxclass": "newobj",
									"text": "prepend edit 1 47",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										865,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-367",
									"maxclass": "newobj",
									"text": "prepend edit 1 48",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										865,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-369",
									"maxclass": "newobj",
									"text": "prepend edit 2 25",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										1281,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-371",
									"maxclass": "newobj",
									"text": "prepend edit 2 26",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										1281,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-373",
									"maxclass": "newobj",
									"text": "prepend edit 2 23",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										1281,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-375",
									"maxclass": "newobj",
									"text": "prepend edit 2 24",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										1281,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-377",
									"maxclass": "newobj",
									"text": "prepend edit 2 47",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										1281,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-379",
									"maxclass": "newobj",
									"text": "prepend edit 2 48",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										1281,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-381",
									"maxclass": "newobj",
									"text": "prepend edit 3 25",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										1697,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-383",
									"maxclass": "newobj",
									"text": "prepend edit 3 26",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										1697,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-385",
									"maxclass": "newobj",
									"text": "prepend edit 3 23",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										1697,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-387",
									"maxclass": "newobj",
									"text": "prepend edit 3 24",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										1697,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-389",
									"maxclass": "newobj",
									"text": "prepend edit 3 47",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										1697,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-391",
									"maxclass": "newobj",
									"text": "prepend edit 3 48",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										1697,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-393",
									"maxclass": "newobj",
									"text": "prepend edit 4 25",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										2113,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-395",
									"maxclass": "newobj",
									"text": "prepend edit 4 26",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										2113,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-397",
									"maxclass": "newobj",
									"text": "prepend edit 4 23",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										2113,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-399",
									"maxclass": "newobj",
									"text": "prepend edit 4 24",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										2113,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-401",
									"maxclass": "newobj",
									"text": "prepend edit 4 47",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										2113,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-403",
									"maxclass": "newobj",
									"text": "prepend edit 4 48",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										2113,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-405",
									"maxclass": "newobj",
									"text": "prepend edit 5 25",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										2529,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-407",
									"maxclass": "newobj",
									"text": "prepend edit 5 26",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										2529,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-409",
									"maxclass": "newobj",
									"text": "prepend edit 5 23",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										2529,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-411",
									"maxclass": "newobj",
									"text": "prepend edit 5 24",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										2529,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-413",
									"maxclass": "newobj",
									"text": "prepend edit 5 47",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										2529,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-415",
									"maxclass": "newobj",
									"text": "prepend edit 5 48",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										2529,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-417",
									"maxclass": "newobj",
									"text": "prepend edit 6 25",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										2945,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-419",
									"maxclass": "newobj",
									"text": "prepend edit 6 26",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										2945,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-421",
									"maxclass": "newobj",
									"text": "prepend edit 6 23",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										2945,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-423",
									"maxclass": "newobj",
									"text": "prepend edit 6 24",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										2945,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-425",
									"maxclass": "newobj",
									"text": "prepend edit 6 47",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										597,
										2945,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-427",
									"maxclass": "newobj",
									"text": "prepend edit 6 48",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										740,
										2945,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-429",
									"maxclass": "newobj",
									"text": "prepend edit 0 44",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										25,
										3049,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-25",
									"maxclass": "newobj",
									"text": "prepend edit 0 45",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										168,
										3049,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-431",
									"maxclass": "newobj",
									"text": "prepend edit 0 13",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										311,
										3049,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-433",
									"maxclass": "newobj",
									"text": "prepend edit 0 12",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										454,
										3049,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-441",
									"maxclass": "live.text",
									"varname": "randomize_voice",
									"mode": 0,
									"text": "Randomize",
									"annotation": "Randomize mapped sound controls for the selected voice.",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"parameter_enable": 0,
									"presentation": 1,
									"presentation_rect": [
										490,
										26,
										94,
										18
									],
									"patching_rect": [
										1110,
										30,
										79,
										20
									]
								}
							},
							{
								"box": {
									"id": "obj-442",
									"maxclass": "message",
									"text": "vary randomize 0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1215,
										30,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-443",
									"maxclass": "live.text",
									"varname": "mutate_voice",
									"mode": 0,
									"text": "Mutate",
									"annotation": "Nudge mapped controls this device has edited for the selected voice.",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"parameter_enable": 0,
									"presentation": 1,
									"presentation_rect": [
										588,
										26,
										76,
										18
									],
									"patching_rect": [
										1110,
										60,
										61,
										20
									]
								}
							},
							{
								"box": {
									"id": "obj-444",
									"maxclass": "message",
									"text": "vary mutate 0",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1215,
										60,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-445",
									"maxclass": "live.text",
									"varname": "randomize_all",
									"mode": 0,
									"text": "Randomize All",
									"annotation": "Randomize mapped sound controls across all six voices.",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"parameter_enable": 0,
									"presentation": 1,
									"presentation_rect": [
										490,
										5,
										94,
										18
									],
									"patching_rect": [
										1110,
										90,
										99,
										20
									]
								}
							},
							{
								"box": {
									"id": "obj-446",
									"maxclass": "message",
									"text": "vary randomize 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1215,
										90,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-447",
									"maxclass": "live.text",
									"varname": "mutate_all",
									"mode": 0,
									"text": "Mutate All",
									"annotation": "Nudge mapped controls this device has edited across all six voices.",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"parameter_enable": 0,
									"presentation": 1,
									"presentation_rect": [
										588,
										5,
										76,
										18
									],
									"patching_rect": [
										1110,
										120,
										76,
										20
									]
								}
							},
							{
								"box": {
									"id": "obj-448",
									"maxclass": "message",
									"text": "vary mutate 1",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1215,
										120,
										115,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-449",
									"maxclass": "live.comment",
									"varname": "variation_status",
									"text": "",
									"numinlets": 1,
									"numoutlets": 0,
									"presentation": 1,
									"presentation_rect": [
										490,
										149,
										174,
										18
									],
									"patching_rect": [
										1110,
										162,
										155,
										20
									]
								}
							},
							{
								"box": {
									"id": "obj-450",
									"maxclass": "newobj",
									"text": "r nord_drum_3p_feedback",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										147,
										90,
										153,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-451",
									"maxclass": "newobj",
									"text": "prepend feedback",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										422,
										90,
										105,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-452",
									"maxclass": "newobj",
									"text": "route test_link",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										311,
										90,
										92,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-453",
									"maxclass": "message",
									"text": "set Feedback linked",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										545,
										90,
										127,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-454",
									"maxclass": "live.comment",
									"text": "",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										1109,
										198,
										155,
										18
									],
									"varname": "feedback_status",
									"presentation": 1,
									"presentation_rect": [
										560,
										98,
										104,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-455",
									"maxclass": "newobj",
									"text": "s nord_drum_3p_feedback_ack",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										681,
										90,
										177,
										22
									]
								}
							},
							{
								"box": {
									"code": "inlets = 1;\noutlets = 5;\n\nconst header = [0xf0, 0x33, 0x7f, 0x1a, 8, 5, 6, 0, 0, 1];\nconst firstPadOffset = 50;\nconst padBlockSize = 40;\n// Offsets count from the most significant bit of the first packed 7-bit byte.\nconst voiceFields = [\n    // Name, bit offset within a pad block, bit width, maximum encoded value, optional display offset.\n    [\"noise_filter_type\",       3, 3,  6],\n    [\"noise_filter_resonance\",  6, 5, 20],\n    [\"noise_filter_freq\",      11, 6, 50],\n    [\"noise_dyn_filter\",       19, 5, 18, -9],\n    [\"noise_decay\",            36, 6, 50],\n    [\"tone_freq\",              73, 6, 50],\n    [\"tone_dyn_filter\",        81, 4,  9],\n    [\"tone_pitch\",             91, 8, 255],\n    [\"tone_bend_amount\",      100, 6, 59, -9],\n    [\"tone_bend_time\",        106, 6, 50],\n    [\"tone_decay\",            112, 6, 50],\n    [\"click_level\",           127, 6, 50],\n    [\"noise_level\",           139, 6, 50],\n    [\"tone_level\",            145, 6, 50],\n    [\"eq_gain\",               152, 5, 18, -9],\n    [\"eq_freq\",               157, 6, 50],\n    [\"level\",                 163, 6, 50],\n    [\"pan\",                   170, 5, 18, -9],\n    [\"dist_amount\",           175, 6, 50],\n    [\"delay_amount\",          186, 6, 50],\n    [\"reverb_amount\",         192, 6, 50]\n];\nconst sharedFieldCount = 3;\nlet folder = \"\";\nlet presets = new Map();\nlet ids = [];\nlet selectedKit = null;\nlet pending = null;\nlet savedKit = null;\nconst editedControls = new Set();\nlet startupReady = false;\nlet startupResolved = false;\n\nfunction init() {\n    if (startupReady) return;\n    startupReady = true;\n    findLibrary();\n    // The host initializes its stored parameters before live.thisdevice fires.\n    outlet(4, \"bang\");\n}\n\nfunction findLibrary() {\n    if (folder) return;\n    for (let patcher = this.patcher; patcher; patcher = patcher.parentpatcher) {\n        const path = (patcher.filepath || \"\").replace(/\\\\/g, \"/\");\n        if (!path.includes(\"/\")) continue;\n        const base = path.slice(0, path.lastIndexOf(\"/\"));\n        for (const candidate of [base + \"/nord-drum-3p-kits\", base + \"/../../library/nord-drum-3p-kits\"]) {\n            const index = readIndex(candidate);\n            if (index) {\n                folder = candidate;\n                populate(index);\n                return;\n            }\n        }\n    }\n    status(\"Choose the kit library\");\n}\nfindLibrary.local = 1;\n\nfunction library(...parts) {\n    const candidate = parts.join(\" \").replace(/\\\\/g, \"/\").replace(/\\/$/, \"\");\n    const index = readIndex(candidate);\n    if (!index) {\n        status(\"Could not open nord-drum-3p-kits.json\");\n        return;\n    }\n    folder = candidate;\n    populate(index);\n}\n\nfunction readIndex(path) {\n    const file = new File(path + \"/nord-drum-3p-kits.json\", \"read\");\n    if (!file.isopen) return null;\n    try {\n        const chunks = [];\n        while (file.position < file.eof) {\n            const chunk = file.readstring(Math.min(4096, file.eof - file.position));\n            if (!chunk.length) return null;\n            chunks.push(chunk);\n        }\n        const index = JSON.parse(chunks.join(\"\"));\n        return index && typeof index === \"object\" && !Array.isArray(index) ? index : null;\n    } catch (error) {\n        return null;\n    } finally {\n        file.close();\n    }\n}\nreadIndex.local = 1;\n\nfunction listPresets(index) {\n    const entries = new Map(Object.entries(index));\n    const directory = new Folder(folder);\n    try {\n        while (!directory.end) {\n            const filename = directory.filename;\n            const match = filename && /^([a-z0-9][a-z0-9 _-]{0,63})\\.syx$/i.exec(filename);\n            if (match && !hasName(entries, match[1])) entries.set(match[1], { filename });\n            directory.next();\n        }\n    } finally {\n        directory.close();\n    }\n    return entries;\n}\nlistPresets.local = 1;\n\nfunction populate(index) {\n    presets = listPresets(index);\n    refreshMenu();\n    status(\"\");\n}\npopulate.local = 1;\n\nfunction refreshMenu() {\n    const choices = new Set(presets.keys());\n    if (savedKit) choices.add(savedKit.id);\n    ids = Array.from(choices).sort((a, b) => a.localeCompare(b));\n    outlet(0, \"clear\");\n    outlet(0, \"append\", \"No kit selected\");\n    for (const id of ids) outlet(0, \"append\", id);\n    outlet(0, \"set\", ids.indexOf(selectedKit) + 1);\n}\nrefreshMenu.local = 1;\n\nfunction select(index) {\n    if (index === 0) {\n        startupResolved = true;\n        savedKit = null;\n        selectedKit = null;\n        editedControls.clear();\n        outlet(4, \"symbol\", \"none\");\n        refreshMenu();\n        status(\"Kit recall cleared\");\n    } else if (index > 0 && index <= ids.length) {\n        loadkit(ids[index - 1]);\n    }\n}\n\nfunction previous_kit() {\n    stepKit(-1);\n}\n\nfunction next_kit() {\n    stepKit(1);\n}\n\nfunction stepKit(direction) {\n    if (!ids.length) {\n        status(\"No kits available\");\n        return;\n    }\n    const current = ids.indexOf(selectedKit);\n    const next = current === -1\n        ? (direction > 0 ? 0 : ids.length - 1)\n        : (current + direction + ids.length) % ids.length;\n    loadkit(ids[next]);\n}\nstepKit.local = 1;\n\nfunction loadkit(...parts) {\n    const requested = parts.join(\" \");\n    const id = ids.find(candidate => candidate.toLowerCase() === requested.toLowerCase());\n    if (!id) {\n        status(\"Unknown kit · \" + requested);\n        return;\n    }\n    const preset = presets.get(id);\n    let bytes = preset?.filename ? readDump(folder + \"/\" + preset.filename) : decodeHex(preset);\n    if (!validDump(bytes) && savedKit?.id === id) bytes = decodeHex(savedKit.hex);\n    if (!validDump(bytes)) {\n        status(\"Invalid kit dump · \" + id);\n        return;\n    }\n    rememberKit(id, bytes);\n    outlet(2, \"send_kit\", savedKit.hex);\n    outlet(0, \"set\", ids.indexOf(id) + 1);\n    const mapped = applyKit(bytes);\n    status(\"Recall \" + id + incompleteRead(mapped));\n}\n\nfunction decodeHex(hex) {\n    return typeof hex === \"string\" && /^[0-9a-f]{590}$/.test(hex)\n        ? hex.match(/../g).map(pair => parseInt(pair, 16)) : null;\n}\ndecodeHex.local = 1;\n\nfunction rememberKit(id, bytes) {\n    startupResolved = true;\n    selectedKit = id;\n    const hex = bytes.map(byte => byte.toString(16).padStart(2, \"0\")).join(\"\");\n    savedKit = { id, hex };\n    editedControls.clear();\n    storeSnapshot();\n}\nrememberKit.local = 1;\n\nfunction storeSnapshot() {\n    const edits = Array.from(editedControls).join(\",\");\n    outlet(4, \"symbol\", JSON.stringify({ ...savedKit, edits }));\n}\nstoreSnapshot.local = 1;\n\nfunction kit_edits(keys) {\n    if (!savedKit || typeof keys !== \"string\") return;\n    const previousSize = editedControls.size;\n    for (const key of keys.split(\",\")) {\n        if (/^[0-6]:\\d{1,3}$/.test(key)) editedControls.add(key);\n    }\n    if (editedControls.size !== previousSize) storeSnapshot();\n}\n\nfunction restore_snapshot(...parts) {\n    if (!startupReady || startupResolved) return;\n    startupResolved = true;\n    if (parts[0] === \"symbol\") parts.shift();\n    const record = parts.join(\" \");\n    if (!record || record === \"0\" || record === \"none\") return;\n    let snapshot;\n    if (record[590] === \"|\") {\n        // Older Sets store the base kit without an edit list.\n        snapshot = { hex: record.slice(0, 590), id: record.slice(591) };\n    } else {\n        try {\n            snapshot = JSON.parse(record);\n        } catch {\n            status(\"Saved kit is invalid\");\n            return;\n        }\n    }\n    const bytes = decodeHex(snapshot?.hex);\n    if (typeof snapshot?.id !== \"string\" || !snapshot.id.trim() || !validDump(bytes)) {\n        status(\"Saved kit is invalid\");\n        return;\n    }\n\n    const { id, hex, edits } = snapshot;\n    savedKit = { id, hex };\n    selectedKit = id;\n    editedControls.clear();\n    if (typeof edits === \"string\") {\n        for (const key of edits.split(\",\")) {\n            if (/^[0-6]:\\d{1,3}$/.test(key)) editedControls.add(key);\n        }\n    }\n    refreshMenu();\n    outlet(2, \"send_kit\", hex);\n    // Seed Mutate with the hardware baseline without replacing the dials Live restored.\n    applyKit(bytes, 0);\n    if (editedControls.size) outlet(3, \"restore_kit_edits\", Array.from(editedControls).join(\",\"));\n    status(\"Recall \" + id);\n}\n\nfunction capture(...parts) {\n    if (pending && !parts.length) {\n        pending = null;\n        status(\"Capture cancelled\");\n        return;\n    }\n    const id = parts.join(\" \").trim() || \"Capture \" + new Date().toISOString().replace(/[:.]/g, \"-\");\n    beginCapture(id);\n}\n\nfunction savekit(...parts) {\n    beginCapture(parts.join(\" \").trim());\n}\n\nfunction savekit_dialog(...parts) {\n    // Max's dialog prefixes its text with the symbol message selector.\n    if (parts[0] === \"symbol\") parts.shift();\n    savekit(...parts);\n}\n\nfunction beginCapture(id) {\n    pending = null;\n    if (!folder) {\n        status(\"Load a kit library before capturing\");\n        return;\n    }\n    if (!/^[a-z0-9][a-z0-9 _-]{0,63}$/i.test(id)) {\n        status(\"Use letters, numbers, spaces, hyphens or underscores for the kit name\");\n        return;\n    }\n    if (/^(con|prn|aux|nul|com[0-9]|lpt[0-9])$/i.test(id)) {\n        status(\"Choose a different kit name\");\n        return;\n    }\n    if (hasName(presets, id)) {\n        status(\"Kit name already exists · \" + id);\n        return;\n    }\n    pending = { id, folder };\n    status(\"Send kit from Nord\");\n}\nbeginCapture.local = 1;\n\nfunction hasName(entries, name) {\n    const lowercase = name.toLowerCase();\n    for (const id of entries.keys()) {\n        if (id.toLowerCase() === lowercase) return true;\n    }\n    return false;\n}\nhasName.local = 1;\n\nfunction kit_dump(hex) {\n    if (!pending) return;\n    const bytes = decodeHex(hex);\n    if (!validDump(bytes)) {\n        status(\"Invalid kit dump; retry\");\n        return;\n    }\n    const request = pending;\n    pending = null;\n    const index = readIndex(request.folder);\n    if (folder !== request.folder || !index) {\n        status(\"Choose the kit library again\");\n        return;\n    }\n    if (hasName(listPresets(index), request.id)) {\n        status(\"Kit name already exists\");\n        return;\n    }\n    if (!saveDump(folder + \"/\" + request.id + \".syx\", bytes)) return;\n    const mapped = applyKit(bytes);\n    rememberKit(request.id, bytes);\n    populate(index);\n    status(\"Kit saved\" + incompleteRead(mapped));\n}\n\nfunction validDump(bytes) {\n    if (!bytes || bytes.length !== 295 || bytes[294] !== 0xf7 ||\n        !header.every((byte, index) => byte === bytes[index])) return false;\n    let crc = 0xffff;\n    for (let index = 0; index < 293; index++) {\n        const byte = bytes[index];\n        if (!Number.isInteger(byte) || byte < 0 || (index !== 0 && byte > 127)) return false;\n        crc ^= byte << 8;\n        for (let bit = 0; bit < 8; bit++) {\n            crc = ((crc << 1) ^ ((crc & 0x8000) ? 0x1021 : 0)) & 0xffff;\n        }\n    }\n    return bytes[293] === (crc >> 9);\n}\nvalidDump.local = 1;\n\nfunction applyKit(bytes, updateDials = 1) {\n    outlet(3, \"kit_read_reset\");\n    let mapped = 0;\n    for (let pad = 1; pad <= 6; pad++) {\n        const firstBit = (firstPadOffset + (pad - 1) * padBlockSize) * 7;\n        for (const [name, offset, width, max, displayOffset = 0] of voiceFields) {\n            const raw = readBits(bytes, firstBit + offset, width);\n            if (raw > max) continue;\n            const value = name === \"tone_pitch\" ? raw / 2 : raw + displayOffset;\n            outlet(3, \"read_voice\", pad, name, value, updateDials);\n            mapped++;\n        }\n    }\n\n    // Delay time is a 16-bit fixed-point word in seconds with 15 fractional bits.\n    const ms = readBits(bytes, 136, 16) * 1000 / 32768;\n    outlet(3, \"read_kit\", \"delay_rate\", ms, updateDials);\n    mapped++;\n    const feedback = readBits(bytes, 153, 5);\n    // A few archived kits encode minimum feedback as 0 instead of 1.\n    if (feedback <= 21) {\n        outlet(3, \"read_kit\", \"delay_feedback\", Math.max(0, feedback - 1), updateDials);\n        mapped++;\n    }\n    const color = readBits(bytes, 171, 5);\n    if (color <= 18) {\n        outlet(3, \"read_kit\", \"reverb_color\", color - 9, updateDials);\n        mapped++;\n    }\n    return mapped;\n}\nfunction readBits(bytes, offset, width) {\n    let value = 0;\n    for (let bit = offset; bit < offset + width; bit++) {\n        value = (value << 1) | ((bytes[Math.floor(bit / 7)] >> (6 - bit % 7)) & 1);\n    }\n    return value;\n}\nreadBits.local = 1;\napplyKit.local = 1;\n\nfunction readDump(path) {\n    const file = new File(path, \"read\");\n    if (!file.isopen) return null;\n    try {\n        return file.eof === 295 ? file.readbytes(295) : null;\n    } finally {\n        file.close();\n    }\n}\nreadDump.local = 1;\n\nfunction saveDump(path, bytes) {\n    const file = new File(path, \"write\");\n    if (!file.isopen) {\n        status(\"Could not write kit dump\");\n        return false;\n    }\n    try {\n        file.position = 0;\n        file.writebytes(bytes);\n        file.eof = file.position;\n    } finally {\n        file.close();\n    }\n    if (!validDump(readDump(path))) {\n        status(\"Could not verify the saved kit dump\");\n        return false;\n    }\n    return true;\n}\nsaveDump.local = 1;\n\nfunction incompleteRead(mapped) {\n    const total = 6 * voiceFields.length + sharedFieldCount;\n    return mapped < total ? \" · \" + mapped + \"/\" + total + \" decoded\" : \"\";\n}\nincompleteRead.local = 1;\n\nfunction status(message) {\n    outlet(1, \"set\", message);\n}\nstatus.local = 1;\n",
									"filename": "none",
									"fontface": 0,
									"fontname": "<Monospaced>",
									"fontsize": 12,
									"id": "obj-456",
									"maxclass": "v8.codebox",
									"numinlets": 1,
									"numoutlets": 5,
									"outlettype": [
										"",
										"",
										"",
										"",
										""
									],
									"patching_rect": [
										1110,
										350,
										425,
										218
									],
									"saved_object_attributes": {
										"parameter_enable": 0
									},
									"varname": "kit_library"
								}
							},
							{
								"box": {
									"id": "obj-457",
									"maxclass": "umenu",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"int",
										"",
										""
									],
									"patching_rect": [
										1110,
										227,
										155,
										20
									],
									"varname": "kit_menu",
									"parameter_enable": 0,
									"items": [
										"No kit selected"
									],
									"presentation": 1,
									"presentation_rect": [
										490,
										53,
										120,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-458",
									"maxclass": "live.text",
									"text": "‹",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										1271,
										227,
										26,
										20
									],
									"annotation": "Recall the previous kit.",
									"mode": 0,
									"parameter_enable": 0,
									"presentation": 1,
									"presentation_rect": [
										614,
										53,
										22,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-459",
									"maxclass": "live.text",
									"text": "›",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										1301,
										227,
										26,
										20
									],
									"annotation": "Recall the next kit.",
									"mode": 0,
									"parameter_enable": 0,
									"presentation": 1,
									"presentation_rect": [
										640,
										53,
										22,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-460",
									"maxclass": "live.text",
									"text": "Capture Kit",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										1332,
										227,
										78,
										20
									],
									"annotation": "Arm a timestamped capture. Press again to cancel.",
									"mode": 0,
									"parameter_enable": 0,
									"presentation": 1,
									"presentation_rect": [
										490,
										76,
										82,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-461",
									"maxclass": "live.text",
									"text": "Save Kit As…",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										1415,
										227,
										85,
										20
									],
									"annotation": "Name a capture, then send the kit from the Nord.",
									"mode": 0,
									"parameter_enable": 0,
									"presentation": 1,
									"presentation_rect": [
										576,
										76,
										86,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-462",
									"maxclass": "live.text",
									"text": "Library…",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										1505,
										227,
										68,
										20
									],
									"annotation": "Choose the folder containing nord-drum-3p-kits.json.",
									"mode": 0,
									"parameter_enable": 0,
									"presentation": 1,
									"presentation_rect": [
										490,
										99,
										66,
										18
									]
								}
							},
							{
								"box": {
									"id": "obj-463",
									"maxclass": "live.comment",
									"text": "",
									"numinlets": 1,
									"numoutlets": 0,
									"outlettype": [],
									"patching_rect": [
										1544,
										372,
										174,
										28
									],
									"varname": "kit_status",
									"presentation": 1,
									"presentation_rect": [
										490,
										122,
										174,
										26
									]
								}
							},
							{
								"box": {
									"id": "obj-464",
									"maxclass": "newobj",
									"text": "prepend select",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1110,
										261,
										96,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-465",
									"maxclass": "message",
									"text": "previous_kit",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1220,
										261,
										83,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-466",
									"maxclass": "message",
									"text": "next_kit",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1311,
										261,
										62,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-467",
									"maxclass": "message",
									"text": "capture",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1381,
										261,
										55,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-468",
									"maxclass": "newobj",
									"text": "dialog \"Name the new kit\"",
									"numinlets": 2,
									"numoutlets": 3,
									"outlettype": [
										"",
										"bang",
										"bang"
									],
									"patching_rect": [
										1444,
										261,
										158,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-469",
									"maxclass": "newobj",
									"text": "prepend savekit_dialog",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1444,
										290,
										142,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-470",
									"maxclass": "newobj",
									"text": "opendialog fold",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										"bang"
									],
									"patching_rect": [
										1610,
										261,
										96,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-471",
									"maxclass": "newobj",
									"text": "prepend library",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1610,
										290,
										97,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-472",
									"maxclass": "newobj",
									"text": "r nord_drum_3p_kit_dump",
									"numinlets": 0,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1110,
										312,
										156,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-473",
									"maxclass": "message",
									"text": "init",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1275,
										312,
										31,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-474",
									"maxclass": "newobj",
									"text": "pattr kit_snapshot @autorestore 0 @thru 0",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										""
									],
									"patching_rect": [
										1561,
										416,
										236,
										22
									],
									"varname": "kit_snapshot",
									"saved_object_attributes": {
										"parameter_enable": 1
									},
									"saved_attribute_attributes": {
										"valueof": {
											"parameter_longname": "Saved Nord Kit",
											"parameter_shortname": "Saved Nord Kit",
											"parameter_type": 3,
											"parameter_unitstyle": 10,
											"parameter_invisible": 1,
											"parameter_initial_enable": 0
										}
									}
								}
							},
							{
								"box": {
									"id": "obj-475",
									"maxclass": "newobj",
									"text": "deferlow",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1561,
										453,
										54,
										22
									]
								}
							},
							{
								"box": {
									"id": "obj-476",
									"maxclass": "newobj",
									"text": "prepend restore_snapshot",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										1561,
										489,
										146,
										22
									]
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"source": [
										"obj-1",
										0
									],
									"destination": [
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										0
									],
									"destination": [
										"obj-14",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										1
									],
									"destination": [
										"obj-26",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-26",
										0
									],
									"destination": [
										"obj-16",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-26",
										1
									],
									"destination": [
										"obj-16",
										1
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-439",
										0
									],
									"destination": [
										"obj-440",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-440",
										0
									],
									"destination": [
										"obj-438",
										0
									],
									"order": 0
								}
							},
							{
								"patchline": {
									"source": [
										"obj-440",
										0
									],
									"destination": [
										"obj-19",
										0
									],
									"order": 1
								}
							},
							{
								"patchline": {
									"source": [
										"obj-434",
										0
									],
									"destination": [
										"obj-436",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-435",
										0
									],
									"destination": [
										"obj-437",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-436",
										0
									],
									"destination": [
										"obj-438",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-437",
										0
									],
									"destination": [
										"obj-438",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-100",
										0
									],
									"destination": [
										"obj-101",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-101",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-102",
										0
									],
									"destination": [
										"obj-103",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-103",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-104",
										0
									],
									"destination": [
										"obj-105",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-105",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-106",
										0
									],
									"destination": [
										"obj-107",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-107",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-108",
										0
									],
									"destination": [
										"obj-109",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-109",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-110",
										0
									],
									"destination": [
										"obj-111",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-111",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-112",
										0
									],
									"destination": [
										"obj-113",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-113",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-114",
										0
									],
									"destination": [
										"obj-115",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-115",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-116",
										0
									],
									"destination": [
										"obj-117",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-117",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-118",
										0
									],
									"destination": [
										"obj-119",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-119",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-10",
										0
									],
									"destination": [
										"obj-11",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-11",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-20",
										0
									],
									"destination": [
										"obj-23",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-23",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-120",
										0
									],
									"destination": [
										"obj-121",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-121",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-122",
										0
									],
									"destination": [
										"obj-123",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-123",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-124",
										0
									],
									"destination": [
										"obj-125",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-125",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-126",
										0
									],
									"destination": [
										"obj-127",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-127",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-128",
										0
									],
									"destination": [
										"obj-129",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-129",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-130",
										0
									],
									"destination": [
										"obj-131",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-131",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-132",
										0
									],
									"destination": [
										"obj-133",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-133",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-134",
										0
									],
									"destination": [
										"obj-135",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-135",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-136",
										0
									],
									"destination": [
										"obj-137",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-137",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-138",
										0
									],
									"destination": [
										"obj-139",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-139",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-140",
										0
									],
									"destination": [
										"obj-141",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-141",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-142",
										0
									],
									"destination": [
										"obj-143",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-143",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-144",
										0
									],
									"destination": [
										"obj-145",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-145",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-146",
										0
									],
									"destination": [
										"obj-147",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-147",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-148",
										0
									],
									"destination": [
										"obj-149",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-149",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-150",
										0
									],
									"destination": [
										"obj-151",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-151",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-152",
										0
									],
									"destination": [
										"obj-153",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-153",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-154",
										0
									],
									"destination": [
										"obj-155",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-155",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-17",
										0
									],
									"destination": [
										"obj-18",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-18",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-21",
										0
									],
									"destination": [
										"obj-24",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-24",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-156",
										0
									],
									"destination": [
										"obj-157",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-157",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-158",
										0
									],
									"destination": [
										"obj-159",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-159",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-160",
										0
									],
									"destination": [
										"obj-161",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-161",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-162",
										0
									],
									"destination": [
										"obj-163",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-163",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-164",
										0
									],
									"destination": [
										"obj-165",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-165",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-166",
										0
									],
									"destination": [
										"obj-167",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-167",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-168",
										0
									],
									"destination": [
										"obj-169",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-169",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-170",
										0
									],
									"destination": [
										"obj-171",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-171",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-172",
										0
									],
									"destination": [
										"obj-173",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-173",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-174",
										0
									],
									"destination": [
										"obj-175",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-175",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-176",
										0
									],
									"destination": [
										"obj-177",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-177",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-178",
										0
									],
									"destination": [
										"obj-179",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-179",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-180",
										0
									],
									"destination": [
										"obj-181",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-181",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-182",
										0
									],
									"destination": [
										"obj-183",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-183",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-184",
										0
									],
									"destination": [
										"obj-185",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-185",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-186",
										0
									],
									"destination": [
										"obj-187",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-187",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-188",
										0
									],
									"destination": [
										"obj-189",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-189",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-190",
										0
									],
									"destination": [
										"obj-191",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-191",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-192",
										0
									],
									"destination": [
										"obj-193",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-193",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-194",
										0
									],
									"destination": [
										"obj-195",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-195",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-196",
										0
									],
									"destination": [
										"obj-197",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-197",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-198",
										0
									],
									"destination": [
										"obj-199",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-199",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-200",
										0
									],
									"destination": [
										"obj-201",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-201",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-202",
										0
									],
									"destination": [
										"obj-203",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-203",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-204",
										0
									],
									"destination": [
										"obj-205",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-205",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-206",
										0
									],
									"destination": [
										"obj-207",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-207",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-208",
										0
									],
									"destination": [
										"obj-209",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-209",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-210",
										0
									],
									"destination": [
										"obj-211",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-211",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-212",
										0
									],
									"destination": [
										"obj-213",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-213",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-214",
										0
									],
									"destination": [
										"obj-215",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-215",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-216",
										0
									],
									"destination": [
										"obj-217",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-217",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-218",
										0
									],
									"destination": [
										"obj-219",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-219",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-220",
										0
									],
									"destination": [
										"obj-221",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-221",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-222",
										0
									],
									"destination": [
										"obj-223",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-223",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-224",
										0
									],
									"destination": [
										"obj-225",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-225",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-226",
										0
									],
									"destination": [
										"obj-227",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-227",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-228",
										0
									],
									"destination": [
										"obj-229",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-229",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-230",
										0
									],
									"destination": [
										"obj-231",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-231",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-232",
										0
									],
									"destination": [
										"obj-233",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-233",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-234",
										0
									],
									"destination": [
										"obj-235",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-235",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-236",
										0
									],
									"destination": [
										"obj-237",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-237",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-238",
										0
									],
									"destination": [
										"obj-239",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-239",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-240",
										0
									],
									"destination": [
										"obj-241",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-241",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-242",
										0
									],
									"destination": [
										"obj-243",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-243",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-244",
										0
									],
									"destination": [
										"obj-245",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-245",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-246",
										0
									],
									"destination": [
										"obj-247",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-247",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-248",
										0
									],
									"destination": [
										"obj-249",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-249",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-250",
										0
									],
									"destination": [
										"obj-251",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-251",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-252",
										0
									],
									"destination": [
										"obj-253",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-253",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-254",
										0
									],
									"destination": [
										"obj-255",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-255",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-256",
										0
									],
									"destination": [
										"obj-257",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-257",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-258",
										0
									],
									"destination": [
										"obj-259",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-259",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-260",
										0
									],
									"destination": [
										"obj-261",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-261",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-262",
										0
									],
									"destination": [
										"obj-263",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-263",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-264",
										0
									],
									"destination": [
										"obj-265",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-265",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-266",
										0
									],
									"destination": [
										"obj-267",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-267",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-268",
										0
									],
									"destination": [
										"obj-269",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-269",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-270",
										0
									],
									"destination": [
										"obj-271",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-271",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-272",
										0
									],
									"destination": [
										"obj-273",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-273",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-274",
										0
									],
									"destination": [
										"obj-275",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-275",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-276",
										0
									],
									"destination": [
										"obj-277",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-277",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-278",
										0
									],
									"destination": [
										"obj-279",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-279",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-280",
										0
									],
									"destination": [
										"obj-281",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-281",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-282",
										0
									],
									"destination": [
										"obj-283",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-283",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-284",
										0
									],
									"destination": [
										"obj-285",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-285",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-286",
										0
									],
									"destination": [
										"obj-287",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-287",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-288",
										0
									],
									"destination": [
										"obj-289",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-289",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-290",
										0
									],
									"destination": [
										"obj-291",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-291",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-292",
										0
									],
									"destination": [
										"obj-293",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-293",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-294",
										0
									],
									"destination": [
										"obj-295",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-295",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-296",
										0
									],
									"destination": [
										"obj-297",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-297",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-298",
										0
									],
									"destination": [
										"obj-299",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-299",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-300",
										0
									],
									"destination": [
										"obj-301",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-301",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-302",
										0
									],
									"destination": [
										"obj-303",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-303",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-304",
										0
									],
									"destination": [
										"obj-305",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-305",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-306",
										0
									],
									"destination": [
										"obj-307",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-307",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-308",
										0
									],
									"destination": [
										"obj-309",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-309",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-310",
										0
									],
									"destination": [
										"obj-311",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-311",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-312",
										0
									],
									"destination": [
										"obj-313",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-313",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-314",
										0
									],
									"destination": [
										"obj-315",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-315",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-316",
										0
									],
									"destination": [
										"obj-317",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-317",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-318",
										0
									],
									"destination": [
										"obj-319",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-319",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-320",
										0
									],
									"destination": [
										"obj-321",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-321",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-322",
										0
									],
									"destination": [
										"obj-323",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-323",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-324",
										0
									],
									"destination": [
										"obj-325",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-325",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-326",
										0
									],
									"destination": [
										"obj-327",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-327",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-328",
										0
									],
									"destination": [
										"obj-329",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-329",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-330",
										0
									],
									"destination": [
										"obj-331",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-331",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-332",
										0
									],
									"destination": [
										"obj-333",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-333",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-334",
										0
									],
									"destination": [
										"obj-335",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-335",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-336",
										0
									],
									"destination": [
										"obj-337",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-337",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-338",
										0
									],
									"destination": [
										"obj-339",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-339",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-340",
										0
									],
									"destination": [
										"obj-341",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-341",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-342",
										0
									],
									"destination": [
										"obj-343",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-343",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-344",
										0
									],
									"destination": [
										"obj-345",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-345",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-346",
										0
									],
									"destination": [
										"obj-347",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-347",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-348",
										0
									],
									"destination": [
										"obj-349",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-349",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-350",
										0
									],
									"destination": [
										"obj-351",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-351",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-352",
										0
									],
									"destination": [
										"obj-353",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-353",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-354",
										0
									],
									"destination": [
										"obj-355",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-355",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-356",
										0
									],
									"destination": [
										"obj-357",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-357",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-358",
										0
									],
									"destination": [
										"obj-359",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-359",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-360",
										0
									],
									"destination": [
										"obj-361",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-361",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-362",
										0
									],
									"destination": [
										"obj-363",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-363",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-364",
										0
									],
									"destination": [
										"obj-365",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-365",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-366",
										0
									],
									"destination": [
										"obj-367",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-367",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-368",
										0
									],
									"destination": [
										"obj-369",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-369",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-370",
										0
									],
									"destination": [
										"obj-371",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-371",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-372",
										0
									],
									"destination": [
										"obj-373",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-373",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-374",
										0
									],
									"destination": [
										"obj-375",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-375",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-376",
										0
									],
									"destination": [
										"obj-377",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-377",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-378",
										0
									],
									"destination": [
										"obj-379",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-379",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-380",
										0
									],
									"destination": [
										"obj-381",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-381",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-382",
										0
									],
									"destination": [
										"obj-383",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-383",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-384",
										0
									],
									"destination": [
										"obj-385",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-385",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-386",
										0
									],
									"destination": [
										"obj-387",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-387",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-388",
										0
									],
									"destination": [
										"obj-389",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-389",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-390",
										0
									],
									"destination": [
										"obj-391",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-391",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-392",
										0
									],
									"destination": [
										"obj-393",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-393",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-394",
										0
									],
									"destination": [
										"obj-395",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-395",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-396",
										0
									],
									"destination": [
										"obj-397",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-397",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-398",
										0
									],
									"destination": [
										"obj-399",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-399",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-400",
										0
									],
									"destination": [
										"obj-401",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-401",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-402",
										0
									],
									"destination": [
										"obj-403",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-403",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-404",
										0
									],
									"destination": [
										"obj-405",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-405",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-406",
										0
									],
									"destination": [
										"obj-407",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-407",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-408",
										0
									],
									"destination": [
										"obj-409",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-409",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-410",
										0
									],
									"destination": [
										"obj-411",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-411",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-412",
										0
									],
									"destination": [
										"obj-413",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-413",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-414",
										0
									],
									"destination": [
										"obj-415",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-415",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-416",
										0
									],
									"destination": [
										"obj-417",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-417",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-418",
										0
									],
									"destination": [
										"obj-419",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-419",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-420",
										0
									],
									"destination": [
										"obj-421",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-421",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-422",
										0
									],
									"destination": [
										"obj-423",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-423",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-424",
										0
									],
									"destination": [
										"obj-425",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-425",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-426",
										0
									],
									"destination": [
										"obj-427",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-427",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-428",
										0
									],
									"destination": [
										"obj-429",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-429",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-22",
										0
									],
									"destination": [
										"obj-25",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-25",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-430",
										0
									],
									"destination": [
										"obj-431",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-431",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-432",
										0
									],
									"destination": [
										"obj-433",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-433",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-441",
										0
									],
									"destination": [
										"obj-442",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-442",
										0
									],
									"destination": [
										"obj-438",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-443",
										0
									],
									"destination": [
										"obj-444",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-444",
										0
									],
									"destination": [
										"obj-438",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-445",
										0
									],
									"destination": [
										"obj-446",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-446",
										0
									],
									"destination": [
										"obj-438",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-447",
										0
									],
									"destination": [
										"obj-448",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-448",
										0
									],
									"destination": [
										"obj-438",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-438",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-450",
										0
									],
									"destination": [
										"obj-452",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-451",
										0
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										2
									],
									"destination": [
										"obj-438",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-452",
										1
									],
									"destination": [
										"obj-451",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-452",
										0
									],
									"destination": [
										"obj-453",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-453",
										0
									],
									"destination": [
										"obj-454",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-452",
										0
									],
									"destination": [
										"obj-455",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-457",
										0
									],
									"destination": [
										"obj-464",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-464",
										0
									],
									"destination": [
										"obj-456",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-458",
										0
									],
									"destination": [
										"obj-465",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-465",
										0
									],
									"destination": [
										"obj-456",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-459",
										0
									],
									"destination": [
										"obj-466",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-466",
										0
									],
									"destination": [
										"obj-456",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-460",
										0
									],
									"destination": [
										"obj-467",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-467",
										0
									],
									"destination": [
										"obj-456",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-461",
										0
									],
									"destination": [
										"obj-468",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-468",
										0
									],
									"destination": [
										"obj-469",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-469",
										0
									],
									"destination": [
										"obj-456",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-462",
										0
									],
									"destination": [
										"obj-470",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-470",
										0
									],
									"destination": [
										"obj-471",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-471",
										0
									],
									"destination": [
										"obj-456",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-472",
										0
									],
									"destination": [
										"obj-456",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-440",
										0
									],
									"destination": [
										"obj-473",
										0
									],
									"order": 2
								}
							},
							{
								"patchline": {
									"source": [
										"obj-473",
										0
									],
									"destination": [
										"obj-456",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-456",
										0
									],
									"destination": [
										"obj-457",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-456",
										1
									],
									"destination": [
										"obj-463",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-456",
										3
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-456",
										2
									],
									"destination": [
										"obj-19",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										3
									],
									"destination": [
										"obj-2",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-456",
										4
									],
									"destination": [
										"obj-474",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-474",
										0
									],
									"destination": [
										"obj-475",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-475",
										0
									],
									"destination": [
										"obj-476",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-476",
										0
									],
									"destination": [
										"obj-456",
										0
									]
								}
							},
							{
								"patchline": {
									"source": [
										"obj-19",
										4
									],
									"destination": [
										"obj-456",
										0
									]
								}
							}
						]
					},
					"patching_rect": [
						15,
						75,
						45,
						22
					],
					"text": "p main"
				}
			},
			{
				"box": {
					"id": "obj-21",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						135,
						15,
						102,
						22
					],
					"text": "remove_varname",
					"varname": "maxmcpid-303"
				}
			},
			{
				"box": {
					"id": "obj-19",
					"maxclass": "message",
					"numinlets": 2,
					"numoutlets": 1,
					"outlettype": [
						""
					],
					"patching_rect": [
						255,
						15,
						205,
						22
					],
					"text": "assign_mcp_identifier_to_all_objects",
					"varname": "maxmcpid-302"
				}
			},
			{
				"box": {
					"color": [
						0.865085244178772,
						0.586760640144348,
						0.054060600697994,
						1
					],
					"id": "obj-7",
					"maxclass": "newobj",
					"numinlets": 2,
					"numoutlets": 3,
					"outlettype": [
						"",
						"",
						""
					],
					"patching_rect": [
						135,
						75,
						85,
						22
					],
					"saved_object_attributes": {
						"filename": "max_mcp.js",
						"parameter_enable": 0
					},
					"text": "js max_mcp.js",
					"varname": "maxmcpid-301"
				}
			},
			{
				"box": {
					"id": "obj-16",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 0,
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 2,
							"revision": 2,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							0,
							26,
							1039,
							790
						],
						"showontab": 2,
						"boxes": [
							{
								"box": {
									"id": "obj-1",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"bang"
									],
									"patching_rect": [
										15,
										15,
										58,
										22
									],
									"text": "loadbang"
								}
							},
							{
								"box": {
									"color": [
										0.869177997112274,
										0.548376858234406,
										0,
										1
									],
									"id": "obj-8",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										""
									],
									"patcher": {
										"fileversion": 1,
										"appversion": {
											"major": 9,
											"minor": 2,
											"revision": 2,
											"architecture": "x64",
											"modernui": 1
										},
										"classnamespace": "box",
										"rect": [
											478,
											168,
											1000,
											780
										],
										"boxes": [
											{
												"box": {
													"id": "obj-15",
													"maxclass": "newobj",
													"numinlets": 0,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														424,
														238,
														122,
														22
													],
													"text": "r 1155-ready-for-dicts",
													"varname": "maxmcpid-300"
												}
											},
											{
												"box": {
													"id": "obj-8",
													"maxclass": "newobj",
													"numinlets": 2,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patcher": {
														"fileversion": 1,
														"appversion": {
															"major": 9,
															"minor": 2,
															"revision": 2,
															"architecture": "x64",
															"modernui": 1
														},
														"classnamespace": "box",
														"rect": [
															300,
															126,
															1094,
															543
														],
														"boxes": [
															{
																"box": {
																	"id": "obj-39",
																	"maxclass": "newobj",
																	"numinlets": 10,
																	"numoutlets": 9,
																	"outlettype": [
																		"",
																		"",
																		"",
																		"",
																		"",
																		"",
																		"",
																		"",
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			84,
																			129,
																			833,
																			824
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						50,
																						428,
																						37,
																						22
																					],
																					"text": "zl.rev",
																					"varname": "maxmcpid-299"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-48",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						50,
																						496,
																						79,
																						22
																					],
																					"text": "append bang",
																					"varname": "maxmcpid-298"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-47",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						50,
																						465,
																						47,
																						22
																					],
																					"text": "zl.iter 1",
																					"varname": "maxmcpid-297"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-46",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 9,
																					"outlettype": [
																						"",
																						"",
																						"",
																						"",
																						"",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						50,
																						529,
																						103,
																						22
																					],
																					"text": "spray 9 1",
																					"varname": "maxmcpid-296"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-44",
																					"maxclass": "message",
																					"numinlets": 2,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						50,
																						142,
																						29.5,
																						22
																					],
																					"text": "$1",
																					"varname": "maxmcpid-295"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-42",
																					"maxclass": "newobj",
																					"numinlets": 9,
																					"numoutlets": 1,
																					"outlettype": [
																						"list"
																					],
																					"patching_rect": [
																						50,
																						100,
																						103,
																						22
																					],
																					"text": "funnel 9 1",
																					"varname": "maxmcpid-294"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-36",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						50,
																						394,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-293"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-35",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 3,
																					"outlettype": [
																						"int",
																						"bang",
																						"int"
																					],
																					"patching_rect": [
																						50,
																						184,
																						91,
																						22
																					],
																					"text": "t i b i",
																					"varname": "maxmcpid-292"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-34",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						78,
																						272,
																						63,
																						22
																					],
																					"text": "zl.filter",
																					"varname": "maxmcpid-291"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-30",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						50,
																						318,
																						39,
																						22
																					],
																					"text": "zl.join",
																					"varname": "maxmcpid-290"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-29",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						78,
																						234,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-289"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-14",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						50,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-288"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-16",
																					"index": 10,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						"bang"
																					],
																					"patching_rect": [
																						423,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-287"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-17",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						99,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-286"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-18",
																					"index": 3,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						134,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-285"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-19",
																					"index": 4,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						169,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-284"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-20",
																					"index": 5,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						204,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-283"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-21",
																					"index": 6,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						239,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-282"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-22",
																					"index": 7,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						274,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-281"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-23",
																					"index": 8,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						309,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-280"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-24",
																					"index": 9,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						344,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-279"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-25",
																					"index": 2,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						86,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-278"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-26",
																					"index": 3,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						121,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-277"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-27",
																					"index": 4,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						156,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-276"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-28",
																					"index": 5,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						191,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-275"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-31",
																					"index": 6,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						226,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-274"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-32",
																					"index": 7,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						261,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-273"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-33",
																					"index": 8,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						296,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-272"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-37",
																					"index": 9,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						331,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-271"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-38",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						50,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-270"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						0
																					],
																					"source": [
																						"obj-14",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-36",
																						0
																					],
																					"source": [
																						"obj-16",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						1
																					],
																					"source": [
																						"obj-17",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						2
																					],
																					"source": [
																						"obj-18",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						3
																					],
																					"source": [
																						"obj-19",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						4
																					],
																					"source": [
																						"obj-20",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						5
																					],
																					"source": [
																						"obj-21",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						6
																					],
																					"source": [
																						"obj-22",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						7
																					],
																					"source": [
																						"obj-23",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						8
																					],
																					"source": [
																						"obj-24",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-34",
																						0
																					],
																					"source": [
																						"obj-29",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-29",
																						1
																					],
																					"midpoints": [
																						59.5,
																						350,
																						187,
																						350,
																						187,
																						223,
																						106.5,
																						223
																					],
																					"order": 0,
																					"source": [
																						"obj-30",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-36",
																						1
																					],
																					"order": 1,
																					"source": [
																						"obj-30",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-30",
																						1
																					],
																					"source": [
																						"obj-34",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-29",
																						0
																					],
																					"source": [
																						"obj-35",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-30",
																						0
																					],
																					"source": [
																						"obj-35",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-34",
																						1
																					],
																					"source": [
																						"obj-35",
																						2
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-36",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-44",
																						0
																					],
																					"source": [
																						"obj-42",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-35",
																						0
																					],
																					"source": [
																						"obj-44",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-25",
																						0
																					],
																					"source": [
																						"obj-46",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-26",
																						0
																					],
																					"source": [
																						"obj-46",
																						2
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-27",
																						0
																					],
																					"source": [
																						"obj-46",
																						3
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-28",
																						0
																					],
																					"source": [
																						"obj-46",
																						4
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-31",
																						0
																					],
																					"source": [
																						"obj-46",
																						5
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-32",
																						0
																					],
																					"source": [
																						"obj-46",
																						6
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-33",
																						0
																					],
																					"source": [
																						"obj-46",
																						7
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-37",
																						0
																					],
																					"source": [
																						"obj-46",
																						8
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-38",
																						0
																					],
																					"source": [
																						"obj-46",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-48",
																						0
																					],
																					"source": [
																						"obj-47",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-46",
																						0
																					],
																					"source": [
																						"obj-48",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-47",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		783.25,
																		219,
																		113.5,
																		22
																	],
																	"text": "p initializer-storage",
																	"varname": "maxmcpid-269"
																}
															},
															{
																"box": {
																	"comment": "",
																	"id": "obj-49",
																	"index": 1,
																	"maxclass": "outlet",
																	"numinlets": 1,
																	"numoutlets": 0,
																	"patching_rect": [
																		110.5,
																		418,
																		30,
																		30
																	],
																	"varname": "maxmcpid-268"
																}
															},
															{
																"box": {
																	"id": "obj-45",
																	"maxclass": "newobj",
																	"numinlets": 1,
																	"numoutlets": 1,
																	"outlettype": [
																		"bang"
																	],
																	"patching_rect": [
																		1016,
																		144,
																		22,
																		22
																	],
																	"text": "t b",
																	"varname": "maxmcpid-267"
																}
															},
															{
																"box": {
																	"comment": "",
																	"id": "obj-12",
																	"index": 2,
																	"maxclass": "inlet",
																	"numinlets": 0,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patching_rect": [
																		1016,
																		21,
																		30,
																		30
																	],
																	"varname": "maxmcpid-266"
																}
															},
															{
																"box": {
																	"id": "obj-7",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-265"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-264"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-263"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-262"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-261"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-260"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-259"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-258"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-257"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		727.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-256"
																}
															},
															{
																"box": {
																	"id": "obj-6",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-255"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-254"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-253"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-252"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-251"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-250"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-249"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-248"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-247"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		648.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-246"
																}
															},
															{
																"box": {
																	"id": "obj-5",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-245"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-244"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-243"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-242"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-241"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-240"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-239"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-238"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-237"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		568.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-236"
																}
															},
															{
																"box": {
																	"id": "obj-4",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-235"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-234"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-233"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-232"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-231"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-230"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-229"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-228"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-227"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		489.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-226"
																}
															},
															{
																"box": {
																	"id": "obj-3",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-225"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-224"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-223"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-222"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-221"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-220"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-219"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-218"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-217"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		412.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-216"
																}
															},
															{
																"box": {
																	"id": "obj-13",
																	"linecount": 3,
																	"maxclass": "comment",
																	"numinlets": 1,
																	"numoutlets": 0,
																	"patching_rect": [
																		149,
																		21,
																		151,
																		47
																	],
																	"text": "Threading and dicts go together like peanut butter and tomatoes",
																	"varname": "maxmcpid-215"
																}
															},
															{
																"box": {
																	"id": "obj-11",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-214"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-213"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-212"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-211"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-210"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-209"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-208"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-207"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-206"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		335.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-205"
																}
															},
															{
																"box": {
																	"id": "obj-10",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-204"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-203"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-202"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-201"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-200"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-199"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-198"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-197"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-196"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		260.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-195"
																}
															},
															{
																"box": {
																	"id": "obj-9",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-194"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-193"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-192"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-191"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-190"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-189"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-188"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-187"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-186"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		185.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-185"
																}
															},
															{
																"box": {
																	"id": "obj-8",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-184"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-183"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-182"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-181"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-180"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-179"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-178"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-177"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-176"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		110.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-175"
																}
															},
															{
																"box": {
																	"comment": "",
																	"id": "obj-2",
																	"index": 1,
																	"maxclass": "inlet",
																	"numinlets": 0,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patching_rect": [
																		100,
																		21,
																		30,
																		30
																	],
																	"varname": "maxmcpid-174"
																}
															},
															{
																"box": {
																	"id": "obj-1",
																	"maxclass": "newobj",
																	"numinlets": 10,
																	"numoutlets": 10,
																	"outlettype": [
																		"",
																		"",
																		"",
																		"",
																		"",
																		"",
																		"",
																		"",
																		"",
																		""
																	],
																	"patching_rect": [
																		110.5,
																		144,
																		490,
																		22
																	],
																	"text": "routepass restarted start stop terminated processStatus npm status manager debug_break",
																	"varname": "maxmcpid-173"
																}
															}
														],
														"lines": [
															{
																"patchline": {
																	"destination": [
																		"obj-10",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		2
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-11",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		3
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-3",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		4
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		8
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		8
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		7
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		7
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		6
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		6
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		5
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		5
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		4
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		4
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		3
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		3
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		2
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		2
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		1
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		1
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		0
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-4",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		5
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-5",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		6
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-6",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		7
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-7",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		8
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-8",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-9",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		1
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-10",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-11",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-45",
																		0
																	],
																	"source": [
																		"obj-12",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-1",
																		0
																	],
																	"source": [
																		"obj-2",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-3",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-10",
																		1
																	],
																	"source": [
																		"obj-39",
																		2
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-11",
																		1
																	],
																	"source": [
																		"obj-39",
																		3
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-3",
																		1
																	],
																	"source": [
																		"obj-39",
																		4
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-4",
																		1
																	],
																	"source": [
																		"obj-39",
																		5
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-5",
																		1
																	],
																	"source": [
																		"obj-39",
																		6
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-6",
																		1
																	],
																	"source": [
																		"obj-39",
																		7
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-7",
																		1
																	],
																	"source": [
																		"obj-39",
																		8
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-8",
																		1
																	],
																	"source": [
																		"obj-39",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-9",
																		1
																	],
																	"source": [
																		"obj-39",
																		1
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-4",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		9
																	],
																	"source": [
																		"obj-45",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-5",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-6",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-7",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-8",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-9",
																		0
																	]
																}
															}
														]
													},
													"patching_rect": [
														330,
														275,
														113,
														22
													],
													"text": "p retain-dictionaries",
													"varname": "maxmcpid-172"
												}
											},
											{
												"box": {
													"id": "obj-22",
													"maxclass": "newobj",
													"numinlets": 0,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														584,
														321,
														71,
														22
													],
													"text": "r 1155-jweb",
													"varname": "maxmcpid-171"
												}
											},
											{
												"box": {
													"id": "obj-16",
													"maxclass": "newobj",
													"numinlets": 1,
													"numoutlets": 2,
													"outlettype": [
														"",
														""
													],
													"patching_rect": [
														302,
														238,
														29.5,
														22
													],
													"text": "t l l",
													"varname": "maxmcpid-170"
												}
											},
											{
												"box": {
													"id": "obj-31",
													"maxclass": "newobj",
													"numinlets": 1,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														376,
														321,
														198,
														22
													],
													"text": "loadmess readfile n4m.monitor.html",
													"varname": "maxmcpid-169"
												}
											},
											{
												"box": {
													"id": "obj-35",
													"maxclass": "newobj",
													"numinlets": 2,
													"numoutlets": 2,
													"outlettype": [
														"",
														""
													],
													"patching_rect": [
														298,
														183,
														79,
														22
													],
													"text": "route running",
													"varname": "maxmcpid-168"
												}
											},
											{
												"box": {
													"id": "obj-45",
													"maxclass": "newobj",
													"numinlets": 2,
													"numoutlets": 2,
													"outlettype": [
														"",
														""
													],
													"patching_rect": [
														50,
														211,
														60,
														22
													],
													"text": "route port",
													"varname": "maxmcpid-167"
												}
											},
											{
												"box": {
													"id": "obj-36",
													"maxclass": "newobj",
													"numinlets": 2,
													"numoutlets": 2,
													"outlettype": [
														"",
														""
													],
													"patching_rect": [
														189,
														183,
														92,
														22
													],
													"text": "route command",
													"varname": "maxmcpid-166"
												}
											},
											{
												"box": {
													"color": [
														0.993703722953796,
														0.693519413471222,
														0.151275768876076,
														1
													],
													"id": "obj-37",
													"maxclass": "newobj",
													"numinlets": 1,
													"numoutlets": 2,
													"outlettype": [
														"",
														""
													],
													"patching_rect": [
														115,
														100,
														168,
														22
													],
													"saved_object_attributes": {
														"autostart": 0,
														"defer": 0,
														"node_bin_path": "",
														"npm_bin_path": "",
														"watch": 0
													},
													"text": "node.script max_mcp_node.js",
													"textfile": {
														"filename": "max_mcp_node.js",
														"flags": 0,
														"embed": 0,
														"autowatch": 1
													},
													"varname": "maxmcpid-165"
												}
											},
											{
												"box": {
													"id": "obj-38",
													"maxclass": "newobj",
													"numinlets": 2,
													"numoutlets": 2,
													"outlettype": [
														"",
														""
													],
													"patching_rect": [
														93,
														183,
														79,
														22
													],
													"text": "route request",
													"varname": "maxmcpid-164"
												}
											},
											{
												"box": {
													"comment": "",
													"id": "obj-1",
													"index": 1,
													"maxclass": "inlet",
													"numinlets": 0,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														115,
														40,
														30,
														30
													],
													"varname": "maxmcpid-163"
												}
											},
											{
												"box": {
													"comment": "",
													"id": "obj-2",
													"index": 2,
													"maxclass": "outlet",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [
														243,
														435,
														30,
														30
													],
													"varname": "maxmcpid-162"
												}
											},
											{
												"box": {
													"comment": "",
													"id": "obj-4",
													"index": 3,
													"maxclass": "outlet",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [
														322.5,
														423,
														30,
														30
													],
													"varname": "maxmcpid-161"
												}
											},
											{
												"box": {
													"comment": "",
													"id": "obj-6",
													"index": 1,
													"maxclass": "outlet",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [
														102,
														423,
														30,
														30
													],
													"varname": "maxmcpid-160"
												}
											}
										],
										"lines": [
											{
												"patchline": {
													"destination": [
														"obj-37",
														0
													],
													"source": [
														"obj-1",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-8",
														1
													],
													"source": [
														"obj-15",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-6",
														0
													],
													"source": [
														"obj-16",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-8",
														0
													],
													"source": [
														"obj-16",
														1
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-6",
														0
													],
													"source": [
														"obj-22",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-6",
														0
													],
													"source": [
														"obj-31",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-16",
														0
													],
													"source": [
														"obj-35",
														1
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-4",
														0
													],
													"source": [
														"obj-36",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-35",
														0
													],
													"source": [
														"obj-37",
														1
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-36",
														0
													],
													"order": 0,
													"source": [
														"obj-37",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-38",
														0
													],
													"order": 1,
													"source": [
														"obj-37",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-45",
														0
													],
													"order": 2,
													"source": [
														"obj-37",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-4",
														0
													],
													"source": [
														"obj-38",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-2",
														0
													],
													"source": [
														"obj-45",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-6",
														0
													],
													"source": [
														"obj-8",
														0
													]
												}
											}
										]
									},
									"patching_rect": [
										15,
										119.6875,
										103,
										22
									],
									"text": "p MaxMSP-Agent",
									"varname": "maxmcpid-159"
								}
							},
							{
								"box": {
									"color": [
										0.988235294117647,
										0.745098039215686,
										0.388235294117647,
										1
									],
									"filename": "max_mcp_v8_add_on.js",
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										165,
										208.75,
										155,
										22
									],
									"saved_object_attributes": {
										"embed": 0,
										"parameter_enable": 0
									},
									"text": "v8 max_mcp_v8_add_on.js",
									"textfile": {
										"filename": "max_mcp_v8_add_on.js",
										"flags": 0,
										"embed": 0,
										"autowatch": 1
									},
									"varname": "maxmcpid-158"
								}
							},
							{
								"box": {
									"id": "obj-47",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patcher": {
										"fileversion": 1,
										"appversion": {
											"major": 9,
											"minor": 2,
											"revision": 2,
											"architecture": "x64",
											"modernui": 1
										},
										"classnamespace": "box",
										"rect": [
											59,
											119,
											1000,
											780
										],
										"boxes": [
											{
												"box": {
													"id": "obj-4",
													"maxclass": "newobj",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [
														400,
														176.5,
														124,
														22
													],
													"text": "s 1155-ready-for-dicts",
													"varname": "maxmcpid-157"
												}
											},
											{
												"box": {
													"id": "obj-25",
													"maxclass": "newobj",
													"numinlets": 1,
													"numoutlets": 2,
													"outlettype": [
														"bang",
														"bang"
													],
													"patching_rect": [
														351,
														141.5,
														62,
														22
													],
													"text": "bangbang",
													"varname": "maxmcpid-156"
												}
											},
											{
												"box": {
													"id": "obj-18",
													"linecount": 2,
													"maxclass": "message",
													"numinlets": 2,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														164,
														165,
														134,
														35
													],
													"text": ";\r\nmax openfilefront $1 $2",
													"varname": "maxmcpid-155"
												}
											},
											{
												"box": {
													"id": "obj-34",
													"maxclass": "newobj",
													"numinlets": 4,
													"numoutlets": 4,
													"outlettype": [
														"",
														"",
														"",
														""
													],
													"patching_rect": [
														50,
														100,
														161,
														22
													],
													"text": "route reveal open onloadend",
													"varname": "maxmcpid-154"
												}
											},
											{
												"box": {
													"id": "obj-2",
													"linecount": 2,
													"maxclass": "message",
													"numinlets": 2,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														50,
														165,
														84,
														35
													],
													"text": ";\r\nmax reveal $1",
													"varname": "maxmcpid-153"
												}
											},
											{
												"box": {
													"comment": "",
													"id": "obj-46",
													"index": 1,
													"maxclass": "inlet",
													"numinlets": 0,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														50,
														40,
														30,
														30
													],
													"varname": "maxmcpid-152"
												}
											}
										],
										"lines": [
											{
												"patchline": {
													"destination": [
														"obj-4",
														0
													],
													"source": [
														"obj-25",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-18",
														0
													],
													"source": [
														"obj-34",
														1
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-2",
														0
													],
													"source": [
														"obj-34",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-25",
														0
													],
													"source": [
														"obj-34",
														2
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-34",
														0
													],
													"source": [
														"obj-46",
														0
													]
												}
											}
										]
									},
									"patching_rect": [
										15,
										540,
										46,
										22
									],
									"text": "p other",
									"varname": "maxmcpid-151"
								}
							},
							{
								"box": {
									"id": "obj-48",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										57.1875,
										254.0625,
										159,
										22
									],
									"text": "print port-number @popup 1",
									"varname": "maxmcpid-148"
								}
							},
							{
								"box": {
									"id": "obj-44",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										165,
										58.75,
										59,
										22
									],
									"text": "port 5002",
									"varname": "maxmcpid-147"
								}
							},
							{
								"box": {
									"id": "obj-28",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										90,
										58.75,
										65,
										22
									],
									"text": "script stop",
									"varname": "maxmcpid-146"
								}
							},
							{
								"box": {
									"id": "obj-12",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										15,
										58.75,
										66,
										22
									],
									"text": "script start",
									"varname": "maxmcpid-145"
								}
							},
							{
								"box": {
									"color": [
										0.905882352941176,
										0.709803921568627,
										0.341176470588235,
										1
									],
									"id": "obj-7",
									"maxclass": "newobj",
									"numinlets": 2,
									"numoutlets": 3,
									"outlettype": [
										"",
										"",
										""
									],
									"patching_rect": [
										99.375,
										165,
										85,
										22
									],
									"saved_object_attributes": {
										"filename": "max_mcp.js",
										"parameter_enable": 0
									},
									"text": "js max_mcp.js",
									"varname": "maxmcpid-144"
								}
							},
							{
								"box": {
									"disablefind": 0,
									"id": "obj-33",
									"maxclass": "jweb",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										15,
										299.375,
										277,
										220
									],
									"rendermode": 0,
									"url": "file://n4m.monitor.html",
									"varname": "maxmcpid-143"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"destination": [
										"obj-12",
										0
									],
									"source": [
										"obj-1",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-8",
										0
									],
									"source": [
										"obj-12",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-8",
										0
									],
									"midpoints": [
										99.5,
										105,
										24.5,
										105
									],
									"source": [
										"obj-28",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-8",
										0
									],
									"midpoints": [
										310.5,
										244.3030303030303,
										330,
										244.3030303030303,
										330,
										105,
										24.5,
										105
									],
									"source": [
										"obj-3",
										1
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-47",
										0
									],
									"source": [
										"obj-33",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-8",
										0
									],
									"midpoints": [
										174.5,
										105,
										24.5,
										105
									],
									"source": [
										"obj-44",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-3",
										0
									],
									"source": [
										"obj-7",
										2
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-8",
										0
									],
									"midpoints": [
										141.875,
										198,
										329.87878787878753,
										198,
										329.87878787878753,
										105.4848484848485,
										24.5,
										105.4848484848485
									],
									"source": [
										"obj-7",
										1
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-33",
										0
									],
									"source": [
										"obj-8",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-48",
										0
									],
									"source": [
										"obj-8",
										1
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-7",
										0
									],
									"source": [
										"obj-8",
										2
									]
								}
							}
						]
					},
					"patching_rect": [
						15,
						45,
						101,
						22
					],
					"text": "p run-agent",
					"varname": "maxmcpid-142"
				}
			},
			{
				"box": {
					"id": "obj-14",
					"maxclass": "newobj",
					"numinlets": 0,
					"numoutlets": 0,
					"patcher": {
						"fileversion": 1,
						"appversion": {
							"major": 9,
							"minor": 2,
							"revision": 2,
							"architecture": "x64",
							"modernui": 1
						},
						"classnamespace": "box",
						"rect": [
							0,
							26,
							1039,
							790
						],
						"showontab": 2,
						"boxes": [
							{
								"box": {
									"id": "obj-3",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										"bang"
									],
									"patching_rect": [
										159,
										75,
										58,
										22
									],
									"text": "loadbang"
								}
							},
							{
								"box": {
									"id": "obj-2",
									"linecount": 3,
									"maxclass": "comment",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										15,
										15,
										372,
										48
									],
									"text": "The communication between Max and MCP is through Socket.IO. Therefore, we'll need to install a few Node for Max modules with npm. ",
									"varname": "maxmcpid-2[1]"
								}
							},
							{
								"box": {
									"id": "obj-6",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patcher": {
										"fileversion": 1,
										"appversion": {
											"major": 9,
											"minor": 2,
											"revision": 2,
											"architecture": "x64",
											"modernui": 1
										},
										"classnamespace": "box",
										"rect": [
											0,
											0,
											1000,
											780
										],
										"boxes": [
											{
												"box": {
													"id": "obj-15",
													"maxclass": "newobj",
													"numinlets": 0,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														172,
														100,
														122,
														22
													],
													"text": "r 1155-ready-for-dicts",
													"varname": "maxmcpid-141"
												}
											},
											{
												"box": {
													"id": "obj-2",
													"maxclass": "newobj",
													"numinlets": 2,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patcher": {
														"fileversion": 1,
														"appversion": {
															"major": 9,
															"minor": 2,
															"revision": 2,
															"architecture": "x64",
															"modernui": 1
														},
														"classnamespace": "box",
														"rect": [
															300,
															126,
															1094,
															543
														],
														"boxes": [
															{
																"box": {
																	"id": "obj-39",
																	"maxclass": "newobj",
																	"numinlets": 10,
																	"numoutlets": 9,
																	"outlettype": [
																		"",
																		"",
																		"",
																		"",
																		"",
																		"",
																		"",
																		"",
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			84,
																			129,
																			833,
																			824
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						50,
																						428,
																						37,
																						22
																					],
																					"text": "zl.rev",
																					"varname": "maxmcpid-140"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-48",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						50,
																						496,
																						79,
																						22
																					],
																					"text": "append bang",
																					"varname": "maxmcpid-139"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-47",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						50,
																						465,
																						47,
																						22
																					],
																					"text": "zl.iter 1",
																					"varname": "maxmcpid-138"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-46",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 9,
																					"outlettype": [
																						"",
																						"",
																						"",
																						"",
																						"",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						50,
																						529,
																						103,
																						22
																					],
																					"text": "spray 9 1",
																					"varname": "maxmcpid-137"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-44",
																					"maxclass": "message",
																					"numinlets": 2,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						50,
																						142,
																						29.5,
																						22
																					],
																					"text": "$1",
																					"varname": "maxmcpid-136"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-42",
																					"maxclass": "newobj",
																					"numinlets": 9,
																					"numoutlets": 1,
																					"outlettype": [
																						"list"
																					],
																					"patching_rect": [
																						50,
																						100,
																						103,
																						22
																					],
																					"text": "funnel 9 1",
																					"varname": "maxmcpid-135"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-36",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						50,
																						394,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-134"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-35",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 3,
																					"outlettype": [
																						"int",
																						"bang",
																						"int"
																					],
																					"patching_rect": [
																						50,
																						184,
																						91,
																						22
																					],
																					"text": "t i b i",
																					"varname": "maxmcpid-133"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-34",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						78,
																						272,
																						63,
																						22
																					],
																					"text": "zl.filter",
																					"varname": "maxmcpid-132"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-30",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						50,
																						318,
																						39,
																						22
																					],
																					"text": "zl.join",
																					"varname": "maxmcpid-131"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-29",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						78,
																						234,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-130"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-14",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						50,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-129"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-16",
																					"index": 10,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						"bang"
																					],
																					"patching_rect": [
																						423,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-128"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-17",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						99,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-127"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-18",
																					"index": 3,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						134,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-126"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-19",
																					"index": 4,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						169,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-125"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-20",
																					"index": 5,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						204,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-124"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-21",
																					"index": 6,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						239,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-123"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-22",
																					"index": 7,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						274,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-122"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-23",
																					"index": 8,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						309,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-121"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-24",
																					"index": 9,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						344,
																						40,
																						30,
																						30
																					],
																					"varname": "maxmcpid-120"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-25",
																					"index": 2,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						86,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-119"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-26",
																					"index": 3,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						121,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-118"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-27",
																					"index": 4,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						156,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-117"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-28",
																					"index": 5,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						191,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-116"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-31",
																					"index": 6,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						226,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-115"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-32",
																					"index": 7,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						261,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-114"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-33",
																					"index": 8,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						296,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-113"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-37",
																					"index": 9,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						331,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-112"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-38",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						50,
																						606,
																						30,
																						30
																					],
																					"varname": "maxmcpid-111"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						0
																					],
																					"source": [
																						"obj-14",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-36",
																						0
																					],
																					"source": [
																						"obj-16",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						1
																					],
																					"source": [
																						"obj-17",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						2
																					],
																					"source": [
																						"obj-18",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						3
																					],
																					"source": [
																						"obj-19",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						4
																					],
																					"source": [
																						"obj-20",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						5
																					],
																					"source": [
																						"obj-21",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						6
																					],
																					"source": [
																						"obj-22",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						7
																					],
																					"source": [
																						"obj-23",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-42",
																						8
																					],
																					"source": [
																						"obj-24",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-34",
																						0
																					],
																					"source": [
																						"obj-29",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-29",
																						1
																					],
																					"midpoints": [
																						59.5,
																						350,
																						187,
																						350,
																						187,
																						223,
																						106.5,
																						223
																					],
																					"order": 0,
																					"source": [
																						"obj-30",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-36",
																						1
																					],
																					"order": 1,
																					"source": [
																						"obj-30",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-30",
																						1
																					],
																					"source": [
																						"obj-34",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-29",
																						0
																					],
																					"source": [
																						"obj-35",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-30",
																						0
																					],
																					"source": [
																						"obj-35",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-34",
																						1
																					],
																					"source": [
																						"obj-35",
																						2
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-36",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-44",
																						0
																					],
																					"source": [
																						"obj-42",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-35",
																						0
																					],
																					"source": [
																						"obj-44",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-25",
																						0
																					],
																					"source": [
																						"obj-46",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-26",
																						0
																					],
																					"source": [
																						"obj-46",
																						2
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-27",
																						0
																					],
																					"source": [
																						"obj-46",
																						3
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-28",
																						0
																					],
																					"source": [
																						"obj-46",
																						4
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-31",
																						0
																					],
																					"source": [
																						"obj-46",
																						5
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-32",
																						0
																					],
																					"source": [
																						"obj-46",
																						6
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-33",
																						0
																					],
																					"source": [
																						"obj-46",
																						7
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-37",
																						0
																					],
																					"source": [
																						"obj-46",
																						8
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-38",
																						0
																					],
																					"source": [
																						"obj-46",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-48",
																						0
																					],
																					"source": [
																						"obj-47",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-46",
																						0
																					],
																					"source": [
																						"obj-48",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-47",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		783.25,
																		219,
																		113.5,
																		22
																	],
																	"text": "p initializer-storage",
																	"varname": "maxmcpid-110"
																}
															},
															{
																"box": {
																	"comment": "",
																	"id": "obj-49",
																	"index": 1,
																	"maxclass": "outlet",
																	"numinlets": 1,
																	"numoutlets": 0,
																	"patching_rect": [
																		110.5,
																		418,
																		30,
																		30
																	],
																	"varname": "maxmcpid-109"
																}
															},
															{
																"box": {
																	"id": "obj-45",
																	"maxclass": "newobj",
																	"numinlets": 1,
																	"numoutlets": 1,
																	"outlettype": [
																		"bang"
																	],
																	"patching_rect": [
																		1016,
																		144,
																		22,
																		22
																	],
																	"text": "t b",
																	"varname": "maxmcpid-108"
																}
															},
															{
																"box": {
																	"comment": "",
																	"id": "obj-12",
																	"index": 2,
																	"maxclass": "inlet",
																	"numinlets": 0,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patching_rect": [
																		1016,
																		21,
																		30,
																		30
																	],
																	"varname": "maxmcpid-107"
																}
															},
															{
																"box": {
																	"id": "obj-7",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-106"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-105"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-104"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-103"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-102"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-101"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-100"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-99"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-98"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		727.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-97"
																}
															},
															{
																"box": {
																	"id": "obj-6",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-96"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-95"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-94"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-93"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-92"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-91"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-90"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-89"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-88"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		648.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-87"
																}
															},
															{
																"box": {
																	"id": "obj-5",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-86"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-85"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-84"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-83"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-82"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-81"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-80"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-79"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-78"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		568.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-77"
																}
															},
															{
																"box": {
																	"id": "obj-4",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-76"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-75"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-74"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-73"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-72"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-71"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-70"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-69"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-68"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		489.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-67"
																}
															},
															{
																"box": {
																	"id": "obj-3",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-66"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-65"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-64"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-63"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-62"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-61"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-60"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-59"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-58"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		412.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-57"
																}
															},
															{
																"box": {
																	"id": "obj-13",
																	"linecount": 3,
																	"maxclass": "comment",
																	"numinlets": 1,
																	"numoutlets": 0,
																	"patching_rect": [
																		149,
																		21,
																		151,
																		47
																	],
																	"text": "Threading and dicts go together like peanut butter and tomatoes",
																	"varname": "maxmcpid-56"
																}
															},
															{
																"box": {
																	"id": "obj-11",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-55"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-54"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-53"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-52"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-51"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-50"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-49"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-48"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-47"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		335.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-46"
																}
															},
															{
																"box": {
																	"id": "obj-10",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-45"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-44"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-43"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-42"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-41"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-40"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-39"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-38"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-37"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		260.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-36"
																}
															},
															{
																"box": {
																	"id": "obj-9",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-35"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-34"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-33"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-32"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-31"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-30"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-29"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-28"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-27"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		185.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-26"
																}
															},
															{
																"box": {
																	"id": "obj-8",
																	"maxclass": "newobj",
																	"numinlets": 2,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patcher": {
																		"fileversion": 1,
																		"appversion": {
																			"major": 9,
																			"minor": 2,
																			"revision": 2,
																			"architecture": "x64",
																			"modernui": 1
																		},
																		"classnamespace": "box",
																		"rect": [
																			963,
																			462,
																			640,
																			480
																		],
																		"boxes": [
																			{
																				"box": {
																					"id": "obj-9",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						122,
																						55,
																						22
																					],
																					"text": "zl.slice 1",
																					"varname": "maxmcpid-25"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-8",
																					"index": 1,
																					"maxclass": "outlet",
																					"numinlets": 1,
																					"numoutlets": 0,
																					"patching_rect": [
																						243,
																						335,
																						30,
																						30
																					],
																					"varname": "maxmcpid-24"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-2",
																					"index": 2,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						243,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-23"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-1",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						243,
																						162,
																						38,
																						22
																					],
																					"text": "zl.reg",
																					"varname": "maxmcpid-22"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-6",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 5,
																					"outlettype": [
																						"dictionary",
																						"",
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						273,
																						50.5,
																						22
																					],
																					"saved_object_attributes": {
																						"legacy": 1,
																						"parameter_enable": 0,
																						"parameter_mappable": 0
																					},
																					"text": "dict",
																					"varname": "maxmcpid-21"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-5",
																					"maxclass": "newobj",
																					"numinlets": 1,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						234,
																						86,
																						22
																					],
																					"text": "prepend name",
																					"varname": "maxmcpid-20"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-4",
																					"maxclass": "newobj",
																					"numinlets": 2,
																					"numoutlets": 2,
																					"outlettype": [
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						200,
																						91,
																						22
																					],
																					"text": "route dictionary",
																					"varname": "maxmcpid-19"
																				}
																			},
																			{
																				"box": {
																					"id": "obj-3",
																					"maxclass": "newobj",
																					"numinlets": 3,
																					"numoutlets": 3,
																					"outlettype": [
																						"",
																						"",
																						""
																					],
																					"patching_rect": [
																						98,
																						162,
																						111,
																						22
																					],
																					"text": "route success error",
																					"varname": "maxmcpid-18"
																				}
																			},
																			{
																				"box": {
																					"comment": "",
																					"id": "obj-7",
																					"index": 1,
																					"maxclass": "inlet",
																					"numinlets": 0,
																					"numoutlets": 1,
																					"outlettype": [
																						""
																					],
																					"patching_rect": [
																						98,
																						48,
																						30,
																						30
																					],
																					"varname": "maxmcpid-17"
																				}
																			}
																		],
																		"lines": [
																			{
																				"patchline": {
																					"destination": [
																						"obj-8",
																						0
																					],
																					"source": [
																						"obj-1",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						0
																					],
																					"source": [
																						"obj-2",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						1
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-4",
																						0
																					],
																					"source": [
																						"obj-3",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-5",
																						0
																					],
																					"source": [
																						"obj-4",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-6",
																						0
																					],
																					"source": [
																						"obj-5",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-1",
																						1
																					],
																					"order": 0,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-9",
																						0
																					],
																					"order": 1,
																					"source": [
																						"obj-7",
																						0
																					]
																				}
																			},
																			{
																				"patchline": {
																					"destination": [
																						"obj-3",
																						0
																					],
																					"source": [
																						"obj-9",
																						1
																					]
																				}
																			}
																		]
																	},
																	"patching_rect": [
																		110.5,
																		359,
																		71,
																		22
																	],
																	"text": "p retain-dict",
																	"varname": "maxmcpid-16"
																}
															},
															{
																"box": {
																	"comment": "",
																	"id": "obj-2",
																	"index": 1,
																	"maxclass": "inlet",
																	"numinlets": 0,
																	"numoutlets": 1,
																	"outlettype": [
																		""
																	],
																	"patching_rect": [
																		100,
																		21,
																		30,
																		30
																	],
																	"varname": "maxmcpid-15"
																}
															},
															{
																"box": {
																	"id": "obj-1",
																	"maxclass": "newobj",
																	"numinlets": 10,
																	"numoutlets": 10,
																	"outlettype": [
																		"",
																		"",
																		"",
																		"",
																		"",
																		"",
																		"",
																		"",
																		"",
																		""
																	],
																	"patching_rect": [
																		110.5,
																		144,
																		490,
																		22
																	],
																	"text": "routepass restarted start stop terminated processStatus npm status manager debug_break",
																	"varname": "maxmcpid-14"
																}
															}
														],
														"lines": [
															{
																"patchline": {
																	"destination": [
																		"obj-10",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		2
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-11",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		3
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-3",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		4
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		8
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		8
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		7
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		7
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		6
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		6
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		5
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		5
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		4
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		4
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		3
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		3
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		2
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		2
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		1
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		1
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		0
																	],
																	"order": 0,
																	"source": [
																		"obj-1",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-4",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		5
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-5",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		6
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-6",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		7
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-7",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		8
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-8",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-9",
																		0
																	],
																	"order": 1,
																	"source": [
																		"obj-1",
																		1
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-10",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-11",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-45",
																		0
																	],
																	"source": [
																		"obj-12",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-1",
																		0
																	],
																	"source": [
																		"obj-2",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-3",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-10",
																		1
																	],
																	"source": [
																		"obj-39",
																		2
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-11",
																		1
																	],
																	"source": [
																		"obj-39",
																		3
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-3",
																		1
																	],
																	"source": [
																		"obj-39",
																		4
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-4",
																		1
																	],
																	"source": [
																		"obj-39",
																		5
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-5",
																		1
																	],
																	"source": [
																		"obj-39",
																		6
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-6",
																		1
																	],
																	"source": [
																		"obj-39",
																		7
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-7",
																		1
																	],
																	"source": [
																		"obj-39",
																		8
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-8",
																		1
																	],
																	"source": [
																		"obj-39",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-9",
																		1
																	],
																	"source": [
																		"obj-39",
																		1
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-4",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-39",
																		9
																	],
																	"source": [
																		"obj-45",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-5",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-6",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-7",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-8",
																		0
																	]
																}
															},
															{
																"patchline": {
																	"destination": [
																		"obj-49",
																		0
																	],
																	"source": [
																		"obj-9",
																		0
																	]
																}
															}
														]
													},
													"patching_rect": [
														78,
														137,
														113,
														22
													],
													"text": "p retain-dictionaries",
													"varname": "maxmcpid-13"
												}
											},
											{
												"box": {
													"id": "obj-22",
													"maxclass": "newobj",
													"numinlets": 0,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														332,
														183,
														71,
														22
													],
													"text": "r 1155-jweb",
													"varname": "maxmcpid-12"
												}
											},
											{
												"box": {
													"id": "obj-16",
													"maxclass": "newobj",
													"numinlets": 1,
													"numoutlets": 2,
													"outlettype": [
														"",
														""
													],
													"patching_rect": [
														50,
														100,
														29.5,
														22
													],
													"text": "t l l",
													"varname": "maxmcpid-11"
												}
											},
											{
												"box": {
													"id": "obj-31",
													"maxclass": "newobj",
													"numinlets": 1,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														124,
														183,
														198,
														22
													],
													"text": "loadmess readfile n4m.monitor.html",
													"varname": "maxmcpid-10"
												}
											},
											{
												"box": {
													"comment": "",
													"id": "obj-3",
													"index": 1,
													"maxclass": "inlet",
													"numinlets": 0,
													"numoutlets": 1,
													"outlettype": [
														""
													],
													"patching_rect": [
														50,
														40,
														30,
														30
													],
													"varname": "maxmcpid-9"
												}
											},
											{
												"box": {
													"comment": "",
													"id": "obj-5",
													"index": 1,
													"maxclass": "outlet",
													"numinlets": 1,
													"numoutlets": 0,
													"patching_rect": [
														140,
														265,
														30,
														30
													],
													"varname": "maxmcpid-8"
												}
											}
										],
										"lines": [
											{
												"patchline": {
													"destination": [
														"obj-2",
														1
													],
													"source": [
														"obj-15",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-2",
														0
													],
													"source": [
														"obj-16",
														1
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-5",
														0
													],
													"source": [
														"obj-16",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-5",
														0
													],
													"source": [
														"obj-2",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-5",
														0
													],
													"source": [
														"obj-22",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-16",
														0
													],
													"source": [
														"obj-3",
														0
													]
												}
											},
											{
												"patchline": {
													"destination": [
														"obj-5",
														0
													],
													"source": [
														"obj-31",
														0
													]
												}
											}
										]
									},
									"patching_rect": [
										164,
										270,
										75,
										22
									],
									"text": "p debug-tool",
									"varname": "maxmcpid-7"
								}
							},
							{
								"box": {
									"disablefind": 0,
									"id": "obj-33",
									"maxclass": "jweb",
									"numinlets": 1,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										164,
										315,
										400,
										220
									],
									"rendermode": 0,
									"url": "file://n4m.monitor.html",
									"varname": "maxmcpid-6"
								}
							},
							{
								"box": {
									"id": "obj-4",
									"linecount": 2,
									"maxclass": "comment",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										15,
										120,
										86,
										34
									],
									"text": "Check npm installation",
									"varname": "maxmcpid-5"
								}
							},
							{
								"box": {
									"id": "obj-7",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										15,
										165,
										106,
										22
									],
									"text": "script npm version",
									"varname": "maxmcpid-4"
								}
							},
							{
								"box": {
									"id": "obj-8",
									"maxclass": "message",
									"numinlets": 2,
									"numoutlets": 1,
									"outlettype": [
										""
									],
									"patching_rect": [
										159,
										165,
										98,
										22
									],
									"text": "script npm install",
									"varname": "maxmcpid-3"
								}
							},
							{
								"box": {
									"id": "obj-21",
									"linecount": 2,
									"maxclass": "comment",
									"numinlets": 1,
									"numoutlets": 0,
									"patching_rect": [
										159,
										120,
										222,
										34
									],
									"text": "Install all dependencies declared in the package.json file",
									"varname": "maxmcpid-2"
								}
							},
							{
								"box": {
									"id": "obj-1",
									"maxclass": "newobj",
									"numinlets": 1,
									"numoutlets": 2,
									"outlettype": [
										"",
										""
									],
									"patching_rect": [
										15,
										225,
										168,
										22
									],
									"saved_object_attributes": {
										"autostart": 0,
										"defer": 0,
										"node_bin_path": "",
										"npm_bin_path": "",
										"watch": 0
									},
									"text": "node.script max_mcp_node.js",
									"textfile": {
										"filename": "max_mcp_node.js",
										"flags": 0,
										"embed": 0,
										"autowatch": 1
									},
									"varname": "maxmcpid-1"
								}
							}
						],
						"lines": [
							{
								"patchline": {
									"destination": [
										"obj-6",
										0
									],
									"source": [
										"obj-1",
										1
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-8",
										0
									],
									"source": [
										"obj-3",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-33",
										0
									],
									"source": [
										"obj-6",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-1",
										0
									],
									"source": [
										"obj-7",
										0
									]
								}
							},
							{
								"patchline": {
									"destination": [
										"obj-1",
										0
									],
									"midpoints": [
										168.5,
										210,
										24.5,
										210
									],
									"source": [
										"obj-8",
										0
									]
								}
							}
						]
					},
					"patching_rect": [
						15,
						15,
						49,
						22
					],
					"text": "p install",
					"varname": "maxmcpid-0"
				}
			}
		],
		"lines": [
			{
				"patchline": {
					"destination": [
						"obj-7",
						0
					],
					"midpoints": [
						264.5,
						54,
						144.5,
						54
					],
					"source": [
						"obj-19",
						0
					]
				}
			},
			{
				"patchline": {
					"destination": [
						"obj-7",
						0
					],
					"source": [
						"obj-21",
						0
					]
				}
			}
		],
		"autosave": 0,
		"parameters": {
			"obj-1::obj-10": [
				"Pad 2 Tone Decay",
				"Ch 2 Decay",
				0
			],
			"obj-1::obj-17": [
				"Pad 4 Tone Decay",
				"Ch 4 Decay",
				0
			],
			"obj-1::obj-20": [
				"Channel 2 Tone Level",
				"Ch 2 Tone Level",
				0
			],
			"obj-1::obj-21": [
				"Channel 4 Tone Level",
				"Ch 4 Tone Level",
				0
			],
			"obj-1::obj-22": [
				"Delay Feedback",
				"Delay Feedback",
				0
			],
			"obj-1::obj-100": [
				"Ch 1 Tone Decay",
				"Tone Decay",
				0
			],
			"obj-1::obj-102": [
				"Ch 1 Tone Level",
				"Tone Level",
				0
			],
			"obj-1::obj-104": [
				"Ch 1 Tone Pitch",
				"Tone Pitch",
				0
			],
			"obj-1::obj-106": [
				"Ch 1 Tone Freq",
				"Tone Freq",
				0
			],
			"obj-1::obj-108": [
				"Ch 1 Tone Dyn Filter",
				"Tone Dyn Filter",
				0
			],
			"obj-1::obj-110": [
				"Ch 1 Bend Amount",
				"Bend Amount",
				0
			],
			"obj-1::obj-112": [
				"Ch 1 Bend Time",
				"Bend Time",
				0
			],
			"obj-1::obj-114": [
				"Ch 1 Tone Wave CC",
				"Tone Wave CC",
				0
			],
			"obj-1::obj-116": [
				"Ch 1 Spectra CC",
				"Spectra CC",
				0
			],
			"obj-1::obj-118": [
				"Ch 1 Tone Decay Mode CC",
				"Tone Decay Mode CC",
				0
			],
			"obj-1::obj-120": [
				"Ch 2 Tone Pitch",
				"Tone Pitch",
				0
			],
			"obj-1::obj-122": [
				"Ch 2 Tone Freq",
				"Tone Freq",
				0
			],
			"obj-1::obj-124": [
				"Ch 2 Tone Dyn Filter",
				"Tone Dyn Filter",
				0
			],
			"obj-1::obj-126": [
				"Ch 2 Bend Amount",
				"Bend Amount",
				0
			],
			"obj-1::obj-128": [
				"Ch 2 Bend Time",
				"Bend Time",
				0
			],
			"obj-1::obj-130": [
				"Ch 2 Tone Wave CC",
				"Tone Wave CC",
				0
			],
			"obj-1::obj-132": [
				"Ch 2 Spectra CC",
				"Spectra CC",
				0
			],
			"obj-1::obj-134": [
				"Ch 2 Tone Decay Mode CC",
				"Tone Decay Mode CC",
				0
			],
			"obj-1::obj-136": [
				"Ch 3 Tone Decay",
				"Tone Decay",
				0
			],
			"obj-1::obj-138": [
				"Ch 3 Tone Level",
				"Tone Level",
				0
			],
			"obj-1::obj-140": [
				"Ch 3 Tone Pitch",
				"Tone Pitch",
				0
			],
			"obj-1::obj-142": [
				"Ch 3 Tone Freq",
				"Tone Freq",
				0
			],
			"obj-1::obj-144": [
				"Ch 3 Tone Dyn Filter",
				"Tone Dyn Filter",
				0
			],
			"obj-1::obj-146": [
				"Ch 3 Bend Amount",
				"Bend Amount",
				0
			],
			"obj-1::obj-148": [
				"Ch 3 Bend Time",
				"Bend Time",
				0
			],
			"obj-1::obj-150": [
				"Ch 3 Tone Wave CC",
				"Tone Wave CC",
				0
			],
			"obj-1::obj-152": [
				"Ch 3 Spectra CC",
				"Spectra CC",
				0
			],
			"obj-1::obj-154": [
				"Ch 3 Tone Decay Mode CC",
				"Tone Decay Mode CC",
				0
			],
			"obj-1::obj-156": [
				"Ch 4 Tone Pitch",
				"Tone Pitch",
				0
			],
			"obj-1::obj-158": [
				"Ch 4 Tone Freq",
				"Tone Freq",
				0
			],
			"obj-1::obj-160": [
				"Ch 4 Tone Dyn Filter",
				"Tone Dyn Filter",
				0
			],
			"obj-1::obj-162": [
				"Ch 4 Bend Amount",
				"Bend Amount",
				0
			],
			"obj-1::obj-164": [
				"Ch 4 Bend Time",
				"Bend Time",
				0
			],
			"obj-1::obj-166": [
				"Ch 4 Tone Wave CC",
				"Tone Wave CC",
				0
			],
			"obj-1::obj-168": [
				"Ch 4 Spectra CC",
				"Spectra CC",
				0
			],
			"obj-1::obj-170": [
				"Ch 4 Tone Decay Mode CC",
				"Tone Decay Mode CC",
				0
			],
			"obj-1::obj-172": [
				"Ch 5 Tone Decay",
				"Tone Decay",
				0
			],
			"obj-1::obj-174": [
				"Ch 5 Tone Level",
				"Tone Level",
				0
			],
			"obj-1::obj-176": [
				"Ch 5 Tone Pitch",
				"Tone Pitch",
				0
			],
			"obj-1::obj-178": [
				"Ch 5 Tone Freq",
				"Tone Freq",
				0
			],
			"obj-1::obj-180": [
				"Ch 5 Tone Dyn Filter",
				"Tone Dyn Filter",
				0
			],
			"obj-1::obj-182": [
				"Ch 5 Bend Amount",
				"Bend Amount",
				0
			],
			"obj-1::obj-184": [
				"Ch 5 Bend Time",
				"Bend Time",
				0
			],
			"obj-1::obj-186": [
				"Ch 5 Tone Wave CC",
				"Tone Wave CC",
				0
			],
			"obj-1::obj-188": [
				"Ch 5 Spectra CC",
				"Spectra CC",
				0
			],
			"obj-1::obj-190": [
				"Ch 5 Tone Decay Mode CC",
				"Tone Decay Mode CC",
				0
			],
			"obj-1::obj-192": [
				"Ch 6 Tone Decay",
				"Tone Decay",
				0
			],
			"obj-1::obj-194": [
				"Ch 6 Tone Level",
				"Tone Level",
				0
			],
			"obj-1::obj-196": [
				"Ch 6 Tone Pitch",
				"Tone Pitch",
				0
			],
			"obj-1::obj-198": [
				"Ch 6 Tone Freq",
				"Tone Freq",
				0
			],
			"obj-1::obj-200": [
				"Ch 6 Tone Dyn Filter",
				"Tone Dyn Filter",
				0
			],
			"obj-1::obj-202": [
				"Ch 6 Bend Amount",
				"Bend Amount",
				0
			],
			"obj-1::obj-204": [
				"Ch 6 Bend Time",
				"Bend Time",
				0
			],
			"obj-1::obj-206": [
				"Ch 6 Tone Wave CC",
				"Tone Wave CC",
				0
			],
			"obj-1::obj-208": [
				"Ch 6 Spectra CC",
				"Spectra CC",
				0
			],
			"obj-1::obj-210": [
				"Ch 6 Tone Decay Mode CC",
				"Tone Decay Mode CC",
				0
			],
			"obj-1::obj-212": [
				"Ch 1 Noise Decay",
				"Noise Decay",
				0
			],
			"obj-1::obj-214": [
				"Ch 1 Noise Level",
				"Noise Level",
				0
			],
			"obj-1::obj-216": [
				"Ch 1 Noise Filter Freq",
				"Noise Filter Freq",
				0
			],
			"obj-1::obj-218": [
				"Ch 1 Noise Resonance",
				"Noise Resonance",
				0
			],
			"obj-1::obj-220": [
				"Ch 1 Noise Dyn Filter",
				"Noise Dyn Filter",
				0
			],
			"obj-1::obj-222": [
				"Ch 1 Noise Filter Type CC",
				"Noise Filter Type CC",
				0
			],
			"obj-1::obj-224": [
				"Ch 1 Noise Decay Mode CC",
				"Noise Decay Mode CC",
				0
			],
			"obj-1::obj-226": [
				"Ch 2 Noise Decay",
				"Noise Decay",
				0
			],
			"obj-1::obj-228": [
				"Ch 2 Noise Level",
				"Noise Level",
				0
			],
			"obj-1::obj-230": [
				"Ch 2 Noise Filter Freq",
				"Noise Filter Freq",
				0
			],
			"obj-1::obj-232": [
				"Ch 2 Noise Resonance",
				"Noise Resonance",
				0
			],
			"obj-1::obj-234": [
				"Ch 2 Noise Dyn Filter",
				"Noise Dyn Filter",
				0
			],
			"obj-1::obj-236": [
				"Ch 2 Noise Filter Type CC",
				"Noise Filter Type CC",
				0
			],
			"obj-1::obj-238": [
				"Ch 2 Noise Decay Mode CC",
				"Noise Decay Mode CC",
				0
			],
			"obj-1::obj-240": [
				"Ch 3 Noise Decay",
				"Noise Decay",
				0
			],
			"obj-1::obj-242": [
				"Ch 3 Noise Level",
				"Noise Level",
				0
			],
			"obj-1::obj-244": [
				"Ch 3 Noise Filter Freq",
				"Noise Filter Freq",
				0
			],
			"obj-1::obj-246": [
				"Ch 3 Noise Resonance",
				"Noise Resonance",
				0
			],
			"obj-1::obj-248": [
				"Ch 3 Noise Dyn Filter",
				"Noise Dyn Filter",
				0
			],
			"obj-1::obj-250": [
				"Ch 3 Noise Filter Type CC",
				"Noise Filter Type CC",
				0
			],
			"obj-1::obj-252": [
				"Ch 3 Noise Decay Mode CC",
				"Noise Decay Mode CC",
				0
			],
			"obj-1::obj-254": [
				"Ch 4 Noise Decay",
				"Noise Decay",
				0
			],
			"obj-1::obj-256": [
				"Ch 4 Noise Level",
				"Noise Level",
				0
			],
			"obj-1::obj-258": [
				"Ch 4 Noise Filter Freq",
				"Noise Filter Freq",
				0
			],
			"obj-1::obj-260": [
				"Ch 4 Noise Resonance",
				"Noise Resonance",
				0
			],
			"obj-1::obj-262": [
				"Ch 4 Noise Dyn Filter",
				"Noise Dyn Filter",
				0
			],
			"obj-1::obj-264": [
				"Ch 4 Noise Filter Type CC",
				"Noise Filter Type CC",
				0
			],
			"obj-1::obj-266": [
				"Ch 4 Noise Decay Mode CC",
				"Noise Decay Mode CC",
				0
			],
			"obj-1::obj-268": [
				"Ch 5 Noise Decay",
				"Noise Decay",
				0
			],
			"obj-1::obj-270": [
				"Ch 5 Noise Level",
				"Noise Level",
				0
			],
			"obj-1::obj-272": [
				"Ch 5 Noise Filter Freq",
				"Noise Filter Freq",
				0
			],
			"obj-1::obj-274": [
				"Ch 5 Noise Resonance",
				"Noise Resonance",
				0
			],
			"obj-1::obj-276": [
				"Ch 5 Noise Dyn Filter",
				"Noise Dyn Filter",
				0
			],
			"obj-1::obj-278": [
				"Ch 5 Noise Filter Type CC",
				"Noise Filter Type CC",
				0
			],
			"obj-1::obj-280": [
				"Ch 5 Noise Decay Mode CC",
				"Noise Decay Mode CC",
				0
			],
			"obj-1::obj-282": [
				"Ch 6 Noise Decay",
				"Noise Decay",
				0
			],
			"obj-1::obj-284": [
				"Ch 6 Noise Level",
				"Noise Level",
				0
			],
			"obj-1::obj-286": [
				"Ch 6 Noise Filter Freq",
				"Noise Filter Freq",
				0
			],
			"obj-1::obj-288": [
				"Ch 6 Noise Resonance",
				"Noise Resonance",
				0
			],
			"obj-1::obj-290": [
				"Ch 6 Noise Dyn Filter",
				"Noise Dyn Filter",
				0
			],
			"obj-1::obj-292": [
				"Ch 6 Noise Filter Type CC",
				"Noise Filter Type CC",
				0
			],
			"obj-1::obj-294": [
				"Ch 6 Noise Decay Mode CC",
				"Noise Decay Mode CC",
				0
			],
			"obj-1::obj-296": [
				"Ch 1 Click Level",
				"Click Level",
				0
			],
			"obj-1::obj-298": [
				"Ch 1 Click Type CC",
				"Click Type CC",
				0
			],
			"obj-1::obj-300": [
				"Ch 1 Channel Level",
				"Channel Level",
				0
			],
			"obj-1::obj-302": [
				"Ch 1 Pan",
				"Pan",
				0
			],
			"obj-1::obj-304": [
				"Ch 1 Mono Group CC",
				"Mono Group CC",
				0
			],
			"obj-1::obj-306": [
				"Ch 2 Click Level",
				"Click Level",
				0
			],
			"obj-1::obj-308": [
				"Ch 2 Click Type CC",
				"Click Type CC",
				0
			],
			"obj-1::obj-310": [
				"Ch 2 Channel Level",
				"Channel Level",
				0
			],
			"obj-1::obj-312": [
				"Ch 2 Pan",
				"Pan",
				0
			],
			"obj-1::obj-314": [
				"Ch 2 Mono Group CC",
				"Mono Group CC",
				0
			],
			"obj-1::obj-316": [
				"Ch 3 Click Level",
				"Click Level",
				0
			],
			"obj-1::obj-318": [
				"Ch 3 Click Type CC",
				"Click Type CC",
				0
			],
			"obj-1::obj-320": [
				"Ch 3 Channel Level",
				"Channel Level",
				0
			],
			"obj-1::obj-322": [
				"Ch 3 Pan",
				"Pan",
				0
			],
			"obj-1::obj-324": [
				"Ch 3 Mono Group CC",
				"Mono Group CC",
				0
			],
			"obj-1::obj-326": [
				"Ch 4 Click Level",
				"Click Level",
				0
			],
			"obj-1::obj-328": [
				"Ch 4 Click Type CC",
				"Click Type CC",
				0
			],
			"obj-1::obj-330": [
				"Ch 4 Channel Level",
				"Channel Level",
				0
			],
			"obj-1::obj-332": [
				"Ch 4 Pan",
				"Pan",
				0
			],
			"obj-1::obj-334": [
				"Ch 4 Mono Group CC",
				"Mono Group CC",
				0
			],
			"obj-1::obj-336": [
				"Ch 5 Click Level",
				"Click Level",
				0
			],
			"obj-1::obj-338": [
				"Ch 5 Click Type CC",
				"Click Type CC",
				0
			],
			"obj-1::obj-340": [
				"Ch 5 Channel Level",
				"Channel Level",
				0
			],
			"obj-1::obj-342": [
				"Ch 5 Pan",
				"Pan",
				0
			],
			"obj-1::obj-344": [
				"Ch 5 Mono Group CC",
				"Mono Group CC",
				0
			],
			"obj-1::obj-346": [
				"Ch 6 Click Level",
				"Click Level",
				0
			],
			"obj-1::obj-348": [
				"Ch 6 Click Type CC",
				"Click Type CC",
				0
			],
			"obj-1::obj-350": [
				"Ch 6 Channel Level",
				"Channel Level",
				0
			],
			"obj-1::obj-352": [
				"Ch 6 Pan",
				"Pan",
				0
			],
			"obj-1::obj-354": [
				"Ch 6 Mono Group CC",
				"Mono Group CC",
				0
			],
			"obj-1::obj-356": [
				"Ch 1 EQ Frequency",
				"EQ Frequency",
				0
			],
			"obj-1::obj-358": [
				"Ch 1 EQ Gain",
				"EQ Gain",
				0
			],
			"obj-1::obj-360": [
				"Ch 1 Dist Amount",
				"Dist Amount",
				0
			],
			"obj-1::obj-362": [
				"Ch 1 Dist Type CC",
				"Dist Type CC",
				0
			],
			"obj-1::obj-364": [
				"Ch 1 Delay Amount",
				"Delay Amount",
				0
			],
			"obj-1::obj-366": [
				"Ch 1 Reverb Amount",
				"Reverb Amount",
				0
			],
			"obj-1::obj-368": [
				"Ch 2 EQ Frequency",
				"EQ Frequency",
				0
			],
			"obj-1::obj-370": [
				"Ch 2 EQ Gain",
				"EQ Gain",
				0
			],
			"obj-1::obj-372": [
				"Ch 2 Dist Amount",
				"Dist Amount",
				0
			],
			"obj-1::obj-374": [
				"Ch 2 Dist Type CC",
				"Dist Type CC",
				0
			],
			"obj-1::obj-376": [
				"Ch 2 Delay Amount",
				"Delay Amount",
				0
			],
			"obj-1::obj-378": [
				"Ch 2 Reverb Amount",
				"Reverb Amount",
				0
			],
			"obj-1::obj-380": [
				"Ch 3 EQ Frequency",
				"EQ Frequency",
				0
			],
			"obj-1::obj-382": [
				"Ch 3 EQ Gain",
				"EQ Gain",
				0
			],
			"obj-1::obj-384": [
				"Ch 3 Dist Amount",
				"Dist Amount",
				0
			],
			"obj-1::obj-386": [
				"Ch 3 Dist Type CC",
				"Dist Type CC",
				0
			],
			"obj-1::obj-388": [
				"Ch 3 Delay Amount",
				"Delay Amount",
				0
			],
			"obj-1::obj-390": [
				"Ch 3 Reverb Amount",
				"Reverb Amount",
				0
			],
			"obj-1::obj-392": [
				"Ch 4 EQ Frequency",
				"EQ Frequency",
				0
			],
			"obj-1::obj-394": [
				"Ch 4 EQ Gain",
				"EQ Gain",
				0
			],
			"obj-1::obj-396": [
				"Ch 4 Dist Amount",
				"Dist Amount",
				0
			],
			"obj-1::obj-398": [
				"Ch 4 Dist Type CC",
				"Dist Type CC",
				0
			],
			"obj-1::obj-400": [
				"Ch 4 Delay Amount",
				"Delay Amount",
				0
			],
			"obj-1::obj-402": [
				"Ch 4 Reverb Amount",
				"Reverb Amount",
				0
			],
			"obj-1::obj-404": [
				"Ch 5 EQ Frequency",
				"EQ Frequency",
				0
			],
			"obj-1::obj-406": [
				"Ch 5 EQ Gain",
				"EQ Gain",
				0
			],
			"obj-1::obj-408": [
				"Ch 5 Dist Amount",
				"Dist Amount",
				0
			],
			"obj-1::obj-410": [
				"Ch 5 Dist Type CC",
				"Dist Type CC",
				0
			],
			"obj-1::obj-412": [
				"Ch 5 Delay Amount",
				"Delay Amount",
				0
			],
			"obj-1::obj-414": [
				"Ch 5 Reverb Amount",
				"Reverb Amount",
				0
			],
			"obj-1::obj-416": [
				"Ch 6 EQ Frequency",
				"EQ Frequency",
				0
			],
			"obj-1::obj-418": [
				"Ch 6 EQ Gain",
				"EQ Gain",
				0
			],
			"obj-1::obj-420": [
				"Ch 6 Dist Amount",
				"Dist Amount",
				0
			],
			"obj-1::obj-422": [
				"Ch 6 Dist Type CC",
				"Dist Type CC",
				0
			],
			"obj-1::obj-424": [
				"Ch 6 Delay Amount",
				"Delay Amount",
				0
			],
			"obj-1::obj-426": [
				"Ch 6 Reverb Amount",
				"Reverb Amount",
				0
			],
			"obj-1::obj-428": [
				"Delay Rate CC",
				"Delay Rate CC",
				0
			],
			"obj-1::obj-430": [
				"Reverb Color",
				"Reverb Color",
				0
			],
			"obj-1::obj-432": [
				"Reverb Type CC",
				"Reverb Type CC",
				0
			],
			"obj-1::obj-434": [
				"Editor Channel",
				"Editor Channel",
				0
			],
			"obj-1::obj-435": [
				"Editor Page",
				"Editor Page",
				0
			],
			"obj-1::obj-474": [
				"Saved Nord Kit",
				"Saved Nord Kit",
				0
			]
		}
	}
}
