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
        "rect": [ 34.0, 77.0, 1300.0, 921.0 ],
        "openinpresentation": 1,
        "boxes": [
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 10.0,
                    "id": "obj-1",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 16.0, 16.0, 68.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 4.390243902439025, 3.9024390243902443, 34.104046242774565, 18.0 ],
                    "text": "Voice",
                    "textcolor": [ 0.5568627450980392, 0.5568627450980392, 0.5568627450980392, 1.0 ],
                    "varname": "pad_label"
                }
            },
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "live.menu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 16.0, 39.0, 88.0, 15.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_enum": [ "Pad 1", "Pad 2", "Pad 3", "Pad 4", "Pad 5", "Pad 6" ],
                            "parameter_longname": "Pad",
                            "parameter_mmax": 5,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Pad",
                            "parameter_type": 2
                        }
                    },
                    "varname": "pad_selector"
                }
            },
            {
                "box": {
                    "id": "obj-3",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 116.0, 17.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Tone Decay",
                            "parameter_mmax": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Tone Decay",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "tone_decay"
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 328.0, 17.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Noise Level",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Noise Level",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "noise_level"
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 434.0, 17.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Noise Filter Freq",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Filter Freq",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "noise_filter_freq"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 16.0, 91.0, 40.0, 22.0 ],
                    "text": "+ 1"
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 16.0, 125.0, 92.0, 22.0 ],
                    "text": "prepend pad"
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 116.0, 125.0, 145.0, 22.0 ],
                    "text": "prepend dial tone_decay"
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 269.0, 125.0, 146.0, 22.0 ],
                    "text": "prepend dial noise_level"
                }
            },
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 424.0, 125.0, 182.0, 22.0 ],
                    "text": "prepend dial noise_filter_freq"
                }
            },
            {
                "box": {
                    "comment": "Send commands for help. Accepts param, kit, pad, randomize, port and midi.",
                    "id": "obj-11",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 15.0, 170.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-12",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 490.0, 170.0, 94.0, 22.0 ],
                    "text": "patcherargs 0"
                }
            },
            {
                "box": {
                    "id": "obj-13",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 490.0, 206.0, 84.0, 22.0 ],
                    "text": "prepend init"
                }
            },
            {
                "box": {
                    "code": "inlets = 1;\noutlets = 3;\n\nconst panel = this.patcher;\nconst defaultPort = \"Steinberg UR44-1\";\nconst padChannels = [5, 6, 7, 8, 9, 10];\nconst sections = [\n  [\n    \"tone_decay\",\n    \"tone_pitch\",\n    \"noise_level\",\n    \"noise_filter_freq\",\n    \"noise_filter_type\"\n  ],\n  [\n    \"tone_level\",\n    \"tone_pitch\",\n    \"tone_freq\",\n    \"tone_decay\"\n  ],\n  [\n    \"tone_dyn_filter\",\n    \"tone_bend_amount\",\n    \"tone_bend_time\"\n  ],\n  [\n    \"noise_level\",\n    \"noise_filter_freq\",\n    \"noise_filter_resonance\",\n    \"noise_dyn_filter\",\n    \"noise_decay\",\n    \"noise_filter_type\"\n  ],\n  [\n    \"click_level\",\n    \"level\",\n    \"pan\"\n  ],\n  [\n    \"eq_freq\",\n    \"eq_gain\",\n    \"dist_amount\",\n    \"delay_amount\",\n    \"reverb_amount\"\n  ]\n];\nconst padParameters = new Map([\n    [\"tone_decay\", { cc: 50, initial: 64 }],\n    [\"noise_level\", { cc: 18, initial: 0 }],\n    [\"noise_filter_freq\", { cc: 14, initial: 64 }],\n    [\"tone_pitch\", { cc: 31, fineCC: 63, maximum: 127.5, initial: 60 }],\n    [\"noise_filter_type\", { cc: 15, ccValues: [0, 1, 2, 3, 4, 5, 6], initial: 0 }],\n    [\"tone_level\", { cc: 19, initial: 64 }],\n    [\"tone_freq\", { cc: 52, initial: 64 }],\n    [\"tone_dyn_filter\", { cc: 53, initial: 64 }],\n    [\"tone_bend_amount\", { cc: 54, initial: 64 }],\n    [\"tone_bend_time\", { cc: 55, initial: 0 }],\n    [\"noise_dyn_filter\", { cc: 16, initial: 64 }],\n    [\"noise_filter_resonance\", { cc: 17, initial: 0 }],\n    [\"noise_decay\", { cc: 21, initial: 64 }],\n    [\"click_level\", { cc: 56, initial: 0 }],\n    [\"level\", { cc: 7, initial: 64 }],\n    [\"pan\", { cc: 10, initial: 64 }],\n    [\"eq_freq\", { cc: 25, initial: 64 }],\n    [\"eq_gain\", { cc: 26, initial: 64 }],\n    [\"dist_amount\", { cc: 23, initial: 0 }],\n    [\"delay_amount\", { cc: 47, initial: 0 }],\n    [\"reverb_amount\", { cc: 48, initial: 0 }],\n]);\nconst kitParameters = new Map([\n    [\"delay_rate\", { cc: 44, initial: 64 }],\n    [\"delay_feedback\", { cc: 45, initial: 0 }],\n    [\"reverb_color\", { cc: 13, initial: 64 }],\n]);\n// Full editor dials use the Nord's display units. The public param and kit messages still use MIDI values.\nconst displayRanges = {\n    tone_decay: [0,50],\n    noise_level: [0,50],\n    noise_filter_freq: [0,50],\n    tone_level: [0,50],\n    tone_freq: [0,50],\n    tone_dyn_filter: [0,9],\n    tone_bend_amount: [-9,50],\n    tone_bend_time: [0,50],\n    noise_dyn_filter: [-9,9],\n    noise_filter_resonance: [0,20],\n    noise_decay: [0,50],\n    click_level: [0,50],\n    level: [0,50],\n    pan: [-9,9],\n    eq_freq: [0,50],\n    eq_gain: [-9,9],\n    dist_amount: [0,50],\n    delay_amount: [0,50],\n    reverb_amount: [0,50],\n    delay_feedback: [0,20],\n    reverb_color: [-9,9]\n};\nconst padValues = padChannels.map(() => initialValues(padParameters));\nconst kitValues = initialValues(kitParameters);\nconst readPads = padChannels.map(() => new Set());\nconst knownPads = padChannels.map(() => new Set());\nconst readKit = new Set();\nconst pitchBytes = padChannels.map(() => ({ coarse: null, fine: null }));\nconst padCCs = new Map(Array.from(padParameters, ([name, parameter]) => [parameter.cc, name]));\nconst kitCCs = new Map(Array.from(kitParameters, ([name, parameter]) => [parameter.cc, name]));\nlet hardwarePad = 0;\nlet selectedPad = 1;\nlet boundPad = 0;\nlet kitOnly = false;\nlet editorMode = false;\nlet kitChannel = 11;\nlet initialized = false;\nlet portConfigured = false;\nlet delayTimeMs = null;\n\nfunction loadbang() {\n    if (!panel.parentpatcher) init(\"editor\");\n}\n\nfunction init(target = 0, globalChannel = kitChannel) {\n    if (initialized) return;\n    if (!Number.isInteger(globalChannel) || globalChannel < 1 || globalChannel > 16) {\n        error(\"nord-drum-3p-remote: global MIDI channel must be an integer from 1 to 16.\\n\");\n        return;\n    }\n    kitChannel = globalChannel;\n    if (target === \"editor\" || (target === 0 && !panel.parentpatcher)) {\n        editorMode = true;\n    } else if (target === \"kit\") {\n        kitOnly = true;\n    } else {\n        if (target !== 0 && !validPad(target)) return;\n        boundPad = target;\n    }\n    initialized = true;\n    if (!portConfigured) port(defaultPort);\n    if (editorMode) {\n        initializeEditor();\n        return;\n    }\n    panel.apply(object => {\n        if (object.varname?.startsWith(\"editor_\")) object.setattr(\"presentation\", 0);\n    });\n    show(\"randomize_all\", null);\n    show(\"mutate_voice\", null);\n    show(\"mutate_all\", null);\n    panel.getnamed(\"pad_label\").message(\"set\", \"Pad\");\n    show(\"kit_label\", kitOnly ? [14, 6, 175, 20] : null);\n    show(\"read_status\", kitOnly ? [88, 6, 84, 20] : [126, 72, 210, 18]);\n    show(\"command_help\", kitOnly ? [177, 5, 76, 20] : [479, 72, 85, 20]);\n    show(\"pad_label\", kitOnly ? null : [16, 16, 76, 20]);\n    show(\"pad_selector\", kitOnly ? null : [16, 39, 88, 22]);\n    show(\"page_selector\", kitOnly ? null : [16, 66, 94, 20]);\n    show(\"randomize_voice\", kitOnly ? null : [572, 72, 94, 20]);\n    if (kitOnly) {\n        hideParameters(padParameters);\n        show(\"noise_filter_type_label\", null);\n        let index = 0;\n        for (const [name, value] of kitValues) {\n            show(name, [12 + index * 84, 29, 82, 54]);\n            panel.getnamed(name).message(\"set\", value);\n            index++;\n        }\n        refreshReadStatus();\n        refreshCommandHints();\n    } else {\n        hideParameters(kitParameters);\n        panel.getnamed(\"pad_selector\").setattr(\"ignoreclick\", boundPad ? 1 : 0);\n        panel.getnamed(\"page_selector\").message(\"set\", 0);\n        page(0);\n        pad(boundPad || selectedPad);\n    }\n}\n\nfunction initializeEditor() {\n    panel.getnamed(\"pad_label\").message(\"set\", \"Voice\");\n\n    const colors = {\n        \"pad_label\": {\"fontsize\":10,\"fontface\":1,\"textcolor\":[0.5607843137254902,0.5607843137254902,0.5607843137254902,1]},\n        \"noise_filter_type\": {\"fontsize\":9,\"activebgcolor\":[0.5607843137254902,0.5607843137254902,0.5607843137254902,1],\"textcolor\":[0.09803921568627451,0.09803921568627451,0.09803921568627451,1],\"tricolor\":[0.09803921568627451,0.09803921568627451,0.09803921568627451,1],\"hltcolor\":[1,0.6941176470588235,0.011764705882352941,1],\"hlttextcolor\":[0.09803921568627451,0.09803921568627451,0.09803921568627451,1],\"bordercolor\":[0.09803921568627451,0.09803921568627451,0.09803921568627451,0.42],\"focusbordercolor\":[1,0.6941176470588235,0.011764705882352941,1]}\n    };\n    for (const [name, attributes] of Object.entries(colors)) {\n        const widget = panel.getnamed(name);\n        for (const [key, value] of Object.entries(attributes)) widget.setattr(key, value);\n    }\n    for (const [name, value] of kitValues) setDial(name, value);\n    displayDelayTime();\n    pad(selectedPad);\n}\ninitializeEditor.local = 1;\n\nfunction global_channel(number) {\n    if (Number.isInteger(number) && number >= 1 && number <= 16) kitChannel = number;\n}\n\nfunction port(...nameParts) {\n    const name = nameParts.join(\" \").trim();\n    if (!name) {\n        error(\"nord-drum-3p-remote: send port followed by a MIDI output name.\\n\");\n        return;\n    }\n    portConfigured = true;\n    outlet(0, \"port\", name);\n}\n\nfunction page(index) {\n    if (!initialized || kitOnly || editorMode || !Number.isInteger(index) || !sections[index]) return;\n\n    const visible = sections[index];\n    for (const name of padParameters.keys()) {\n        const slot = visible.indexOf(name);\n        const x = 126 + slot * 90;\n        if (name === \"noise_filter_type\") {\n            show(\"noise_filter_type_label\", slot < 0 ? null : [x, 16, 100, 20]);\n            show(name, slot < 0 ? null : [x, 39, 100, 22]);\n        } else {\n            show(name, slot < 0 ? null : [x, 17, 88, 54]);\n        }\n    }\n}\n\nfunction pad(number) {\n    if (!initialized || kitOnly || !validPad(number)) return;\n    if (boundPad && number !== boundPad) {\n        panel.getnamed(\"pad_selector\").message(\"set\", boundPad - 1);\n        return;\n    }\n\n    selectedPad = number;\n    panel.getnamed(editorMode ? \"editor_voice\" : \"pad_selector\").message(\"set\", number - 1);\n    for (const [name, value] of padValues[number - 1]) setDial(name, value);\n    refreshReadStatus();\n    refreshCommandHints();\n}\n\nfunction dial(name, value) {\n    const range = editorMode || name === \"tone_decay\" ? displayRanges[name] : undefined;\n    if (range) {\n        if (!Number.isInteger(value) || value < range[0] || value > range[1]) return;\n        value = displayToCC(value, range);\n    }\n    if (kitOnly || (editorMode && kitParameters.has(name))) kit(name, value);\n    else param(selectedPad, name, value);\n}\n\nfunction displayToCC(value, [min, max]) {\n    return Math.ceil((value - min) * 127 / (max - min));\n}\ndisplayToCC.local = 1;\n\nfunction randomize() {\n    if (!initialized || kitOnly) return;\n    randomizeVoice(selectedPad);\n    editorStatus(\"Randomized voice \" + selectedPad);\n}\n\nfunction randomize_all() {\n    if (!initialized || kitOnly || boundPad) return;\n    for (let number = 1; number <= padChannels.length; number++) randomizeVoice(number);\n    editorStatus(\"Randomized all six voices\");\n}\n\nfunction randomizeVoice(number) {\n    for (const [name, parameter] of padParameters) {\n        const step = parameter.fineCC === undefined ? 1 : 0.5;\n        const choices = parameterMaximum(parameter) / step + 1;\n        const value = Math.floor(Math.random() * choices) * step;\n        param(number, name, value);\n    }\n}\nrandomizeVoice.local = 1;\n\nfunction mutate() {\n    if (!initialized || kitOnly) return;\n    mutateVoices([selectedPad]);\n}\n\nfunction mutate_all() {\n    if (!initialized || kitOnly || boundPad) return;\n    mutateVoices(padChannels.map((_, index) => index + 1));\n}\n\nfunction mutateVoices(numbers) {\n    let count = 0;\n    let unread = 0;\n    for (const number of numbers) {\n        const index = number - 1;\n        for (const [name, parameter] of padParameters) {\n            // Menus select different algorithms. Keep them stable during small changes.\n            if (parameter.ccValues) continue;\n            if (!knownPads[index].has(name)) {\n                unread++;\n                continue;\n            }\n\n            const pitch = parameter.fineCC !== undefined;\n            const step = pitch ? 0.5 : 1;\n            const radius = pitch ? 2 : 8;\n            const current = Math.round(padValues[index].get(name) / step);\n            const low = Math.max(0, current - radius);\n            const high = Math.min(parameterMaximum(parameter) / step, current + radius);\n            // Draw uniformly from the in-range steps other than the current one.\n            const choice = low + Math.floor(Math.random() * (high - low));\n            const next = choice < current ? choice : choice + 1;\n            param(number, name, next * step);\n            count++;\n        }\n    }\n\n    if (!count) {\n        editorStatus(\"No known values to mutate. Edit a control or read values from the Nord.\");\n        return;\n    }\n    const target = numbers.length === 1 ? \"Voice \" + numbers[0] : \"All voices\";\n    editorStatus(target + \" · changed \" + count + (unread ? \" · skipped \" + unread + \" unread\" : \"\"));\n}\nmutateVoices.local = 1;\n\nfunction editorStatus(text) {\n    if (editorMode) panel.getnamed(\"editor_action_status\").message(\"set\", text);\n}\neditorStatus.local = 1;\n\nfunction param(number, name, value) {\n    if (!initialized || kitOnly || !validPad(number) || (boundPad && number !== boundPad)) return;\n    applyParameter(padParameters, padValues[number - 1], readPads[number - 1], name, value, padChannels[number - 1], number);\n}\n\nfunction kit(name, value) {\n    if (!initialized || (!kitOnly && !editorMode)) return;\n    if (name === \"delay_rate\" && Number.isInteger(value) && value >= 0 && value <= 127) clearDelayTime();\n    applyParameter(kitParameters, kitValues, readKit, name, value, kitChannel, 0);\n}\n\nfunction applyParameter(parameters, state, readback, name, value, channel, padNumber) {\n    const parameter = parameters.get(name);\n    if (!parameter) {\n        error(\"nord-drum-3p-remote: unknown parameter \" + name + \".\\n\");\n        return;\n    }\n\n    const maximum = parameterMaximum(parameter);\n    const isPitch = parameter.fineCC !== undefined;\n    if (!Number.isFinite(value) || value < 0 || value > maximum || (!isPitch && !Number.isInteger(value))) {\n        const units = isPitch ? \"a pitch\" : \"an integer\";\n        error(\"nord-drum-3p-remote: \" + name + \" expects \" + units + \" from 0 to \" + maximum + \".\\n\");\n        return;\n    }\n\n    const storedValue = isPitch ? Math.round(value * 2) / 2 : value;\n    if (state.get(name) !== storedValue) {\n        readback.delete(name);\n        if (isPitch) pitchBytes[padNumber - 1] = { coarse: null, fine: null };\n    }\n    state.set(name, storedValue);\n    if (padNumber !== 0) knownPads[padNumber - 1].add(name);\n    if (padNumber === 0 || padNumber === selectedPad) {\n        setDial(name, storedValue);\n        refreshReadStatus();\n    }\n\n    const coarse = Math.floor(storedValue);\n    outlet(2, channel);\n    outlet(1, parameter.cc);\n    outlet(0, parameter.ccValues ? parameter.ccValues[storedValue] : coarse);\n    if (isPitch) {\n        outlet(1, parameter.fineCC);\n        outlet(0, (storedValue - coarse) * 128);\n    }\n}\napplyParameter.local = 1;\n\nfunction kit_read_reset() {\n    if (!initialized) return;\n    readKit.clear();\n    clearDelayTime();\n    for (const fields of readPads) fields.clear();\n    for (const fields of knownPads) fields.clear();\n    editorStatus(\"\");\n    for (const pitch of pitchBytes) {\n        pitch.coarse = null;\n        pitch.fine = null;\n    }\n    refreshReadStatus();\n}\n\nfunction readparam(number, name, value) {\n    if (!initialized || kitOnly || !validPad(number) || (boundPad && number !== boundPad)) return;\n    const parameter = padParameters.get(name);\n    if (!parameter || !Number.isFinite(value) || value < 0 || value > parameterMaximum(parameter)) return;\n    observePad(number, name, value);\n}\n\nfunction read_voice(number, name, value) {\n    const range = displayRanges[name];\n    if (range) {\n        if (!Number.isInteger(value) || value < range[0] || value > range[1]) return;\n        value = displayToCC(value, range);\n    }\n    readparam(number, name, value);\n}\n\nfunction read_kit(name, value) {\n    if (!initialized || (!kitOnly && !editorMode)) return;\n    if (name === \"delay_rate\") {\n        if (!Number.isFinite(value) || value < 0 || value >= 2000) return;\n        delayTimeMs = value;\n        readKit.add(name);\n        displayDelayTime();\n        refreshReadStatus();\n        return;\n    }\n    const range = displayRanges[name];\n    if (!kitParameters.has(name) || !range || !Number.isInteger(value) || value < range[0] || value > range[1]) return;\n    observe(kitValues, readKit, name, displayToCC(value, range), true);\n}\n\nfunction clearDelayTime() {\n    delayTimeMs = null;\n    readKit.delete(\"delay_rate\");\n    displayDelayTime();\n}\nclearDelayTime.local = 1;\n\nfunction displayDelayTime() {\n    if (!editorMode) return;\n    panel.getnamed(\"editor_delay_time\").message(\"set\", delayTimeMs ?? 0);\n    panel.getnamed(\"editor_delay_ms\").message(\"set\", delayTimeMs === null ? \"— ms\" : delayTimeMs.toFixed(1) + \" ms\");\n}\ndisplayDelayTime.local = 1;\n\nfunction midi(channel, cc, value) {\n    if (!initialized || !Number.isInteger(channel) || channel < 1 || channel > 16 ||\n        !Number.isInteger(cc) || cc < 0 || cc > 127 || !Number.isInteger(value) || value < 0 || value > 127) return;\n\n    if (channel === kitChannel && cc === 70) {\n        hardwarePad = value >= 68 && value <= 73 ? value - 67 : 0;\n        return;\n    }\n\n    const kitName = channel === kitChannel ? kitCCs.get(cc) : undefined;\n    if (kitName && (kitOnly || editorMode)) {\n        if (kitName === \"delay_rate\") clearDelayTime();\n        observe(kitValues, readKit, kitName, value, true);\n        return;\n    }\n    if (kitOnly) return;\n\n    const padNumber = channel === kitChannel ? hardwarePad : padChannels.indexOf(channel) + 1;\n    if (!padNumber || (boundPad && padNumber !== boundPad)) return;\n    const index = padNumber - 1;\n    const pitch = padParameters.get(\"tone_pitch\");\n    const name = cc === pitch.fineCC ? \"tone_pitch\" : padCCs.get(cc);\n    if (!name) return;\n\n    let updated = value;\n    if (name === \"tone_pitch\") {\n        const pair = pitchBytes[index];\n        if (cc === pitch.cc) pair.coarse = value;\n        else if (value === 0 || value === 64) pair.fine = value;\n        else return;\n        if (pair.coarse === null || pair.fine === null) return;\n        updated = pair.coarse + pair.fine / 128;\n    } else {\n        const options = padParameters.get(name).ccValues;\n        if (options) {\n            updated = options.indexOf(value);\n            if (updated === -1) return;\n        }\n    }\n    observePad(padNumber, name, updated);\n}\n\nfunction observePad(number, name, value) {\n    const index = number - 1;\n    knownPads[index].add(name);\n    observe(padValues[index], readPads[index], name, value, number === selectedPad);\n}\nobservePad.local = 1;\n\nfunction observe(values, readback, name, value, updatePanel) {\n    values.set(name, value);\n    readback.add(name);\n    if (updatePanel) {\n        setDial(name, value);\n        refreshReadStatus();\n    }\n}\nobserve.local = 1;\n\nfunction setDial(name, value) {\n    const range = editorMode || name === \"tone_decay\" ? displayRanges[name] : undefined;\n    const displayed = range ? range[0] + Math.floor(value * (range[1] - range[0]) / 127) : value;\n    control(name).message(\"set\", displayed);\n}\nsetDial.local = 1;\n\nfunction control(name) {\n    return panel.getnamed(editorMode && name !== \"noise_filter_type\" ? \"editor_\" + name : name);\n}\ncontrol.local = 1;\n\nfunction refreshReadStatus() {\n    if (editorMode) return;\n    const received = kitOnly ? readKit.size : readPads[selectedPad - 1].size;\n    const total = kitOnly ? kitParameters.size : padParameters.size;\n    panel.getnamed(\"read_status\").message(\"set\", \"Nord read \" + received + \"/\" + total);\n}\nrefreshReadStatus.local = 1;\n\nfunction parameterMaximum(parameter) {\n    return parameter.ccValues ? parameter.ccValues.length - 1 : (parameter.maximum ?? 127);\n}\nparameterMaximum.local = 1;\n\nfunction commands() {\n    if (!initialized) return;\n\n    const target = kitOnly ? \"Kit FX · MIDI channel \" + kitChannel :\n        \"Pad \" + selectedPad + \" · MIDI channel \" + padChannels[selectedPad - 1];\n    const parameters = kitOnly ? kitParameters : padParameters;\n    const values = kitOnly ? kitValues : padValues[selectedPad - 1];\n    const prefix = commandPrefix();\n    const syntax = kitOnly ? \"kit <parameter> <value>\" : \"param <pad> <parameter> <value>\";\n    const lines = [\"Nord Remote · \" + target, \"Send these messages to the left inlet.\", syntax];\n\n    for (const [name, parameter] of parameters) {\n        lines.push(prefix + name + \" \" + values.get(name) + \"   (\" + commandRange(parameter) + \")\");\n    }\n    if (!kitOnly) {\n        lines.push(\"randomize   (all implemented parameters for this voice)\");\n        lines.push(\"mutate   (make small changes to known settings for this voice)\");\n        if (!boundPad) {\n            lines.push(\"pad <1–6>   (select the voice shown)\");\n            lines.push(\"randomize_all   (randomize all six voices)\");\n            lines.push(\"mutate_all   (make small changes to known settings across all six voices)\");\n        }\n    }\n    if (editorMode) {\n        for (const [name, parameter] of kitParameters) {\n            lines.push(\"kit \" + name + \" \" + kitValues.get(name) + \"   (\" + commandRange(parameter) + \")\");\n        }\n    }\n    lines.push(\"port <MIDI output name>   (choose the MIDI output)\");\n    messnamed(\"max\", \"maxwindow\");\n    post(lines.join(\"\\n\") + \"\\n\");\n}\n\nfunction commandPrefix() {\n    return kitOnly ? \"kit \" : \"param \" + selectedPad + \" \";\n}\ncommandPrefix.local = 1;\n\nfunction commandRange(parameter) {\n    const range = \"0–\" + parameterMaximum(parameter);\n    if (parameter.fineCC !== undefined) return range + \" in 0.5 steps, CC \" + parameter.cc + \" and \" + parameter.fineCC;\n    if (parameter.ccValues) return range + \" menu index, CC \" + parameter.cc;\n    return range + \" integer, CC \" + parameter.cc;\n}\ncommandRange.local = 1;\n\nfunction refreshCommandHints() {\n    const parameters = kitOnly ? kitParameters : padParameters;\n    const prefix = commandPrefix();\n    for (const [name, parameter] of parameters) {\n        control(name).setattr(\"hint\", prefix + name + \" <value> · \" + commandRange(parameter));\n    }\n    if (editorMode) {\n        for (const [name, parameter] of kitParameters) {\n            control(name).setattr(\"hint\", \"kit \" + name + \" <value> · \" + commandRange(parameter));\n        }\n    }\n}\nrefreshCommandHints.local = 1;\n\nfunction validPad(number) {\n    if (Number.isInteger(number) && number >= 1 && number <= padChannels.length) return true;\n    error(\"nord-drum-3p-remote: pad number must be an integer from 1 to 6.\\n\");\n    return false;\n}\nvalidPad.local = 1;\n\nfunction initialValues(parameters) {\n    return new Map(Array.from(parameters, ([name, parameter]) => [name, parameter.initial]));\n}\ninitialValues.local = 1;\n\nfunction show(name, rect) {\n    const object = panel.getnamed(name);\n    object.setattr(\"presentation\", rect ? 1 : 0);\n    if (rect) object.setattr(\"presentation_rect\", rect);\n}\nshow.local = 1;\n\nfunction hideParameters(parameters) {\n    for (const name of parameters.keys()) show(name, null);\n}\nhideParameters.local = 1;\n",
                    "filename": "none",
                    "fontface": 0,
                    "fontname": "<Monospaced>",
                    "fontsize": 12.0,
                    "id": "obj-14",
                    "maxclass": "v8.codebox",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 116.0, 705.0, 550.0, 170.0 ],
                    "saved_object_attributes": {
                        "parameter_enable": 0
                    }
                }
            },
            {
                "box": {
                    "id": "obj-15",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 0,
                    "patching_rect": [ 116.0, 912.0, 142.0, 22.0 ],
                    "text": "ctlout"
                }
            },
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 222.0, 17.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Tone Pitch",
                            "parameter_mmax": 127.5,
                            "parameter_modmode": 3,
                            "parameter_shortname": "Tone Pitch",
                            "parameter_steps": 256,
                            "parameter_type": 0,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "tone_pitch"
                }
            },
            {
                "box": {
                    "fontsize": 9.0,
                    "id": "obj-17",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 540.0, 16.0, 124.0, 17.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 100.58479532163742, 115.78947368421053, 98.0, 17.0 ],
                    "text": "Noise Filter Type",
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "noise_filter_type_label"
                }
            },
            {
                "box": {
                    "id": "obj-18",
                    "maxclass": "live.menu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 540.0, 39.0, 124.0, 15.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 100.58479532163742, 132.16374269005848, 78.0, 15.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_enum": [ "L1 · LP 12 dB", "L2 · LP 24 dB", "b1 · BP 6 dB", "b2 · BP 12 dB", "H1 · HP 12 dB", "H2 · HP 24 dB", "H3 · High Cut" ],
                            "parameter_longname": "Noise Filter Type",
                            "parameter_mmax": 6,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Noise Filter Type",
                            "parameter_type": 2
                        }
                    },
                    "varname": "noise_filter_type"
                }
            },
            {
                "box": {
                    "id": "obj-19",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 214.0, 162.0, 141.0, 22.0 ],
                    "text": "prepend dial tone_pitch"
                }
            },
            {
                "box": {
                    "id": "obj-20",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 624.0, 125.0, 179.0, 22.0 ],
                    "text": "prepend dial noise_filter_type"
                }
            },
            {
                "box": {
                    "id": "obj-21",
                    "maxclass": "live.menu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 820.0, 17.0, 95.0, 15.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_enum": [ "Quick", "Tone", "Tone Mod", "Noise", "Click / Mix", "Pad FX" ],
                            "parameter_longname": "Section",
                            "parameter_mmax": 5,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Section",
                            "parameter_type": 2
                        }
                    },
                    "varname": "page_selector"
                }
            },
            {
                "box": {
                    "id": "obj-22",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 820.0, 55.0, 95.0, 22.0 ],
                    "text": "prepend page"
                }
            },
            {
                "box": {
                    "id": "obj-23",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 820.0, 89.0, 85.0, 20.0 ],
                    "text": "Kit FX",
                    "varname": "kit_label"
                }
            },
            {
                "box": {
                    "id": "obj-24",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 20.0, 257.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Tone Level",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Tone Level",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "tone_level"
                }
            },
            {
                "box": {
                    "id": "obj-25",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 20.0, 321.0, 190.0, 22.0 ],
                    "text": "prepend dial tone_level"
                }
            },
            {
                "box": {
                    "id": "obj-26",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 215.0, 257.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Tone Freq",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Tone Freq",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "tone_freq"
                }
            },
            {
                "box": {
                    "id": "obj-27",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 215.0, 321.0, 190.0, 22.0 ],
                    "text": "prepend dial tone_freq"
                }
            },
            {
                "box": {
                    "id": "obj-28",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 410.0, 257.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Tone Dyn Filter",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Tone Dyn Filter",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "tone_dyn_filter"
                }
            },
            {
                "box": {
                    "id": "obj-29",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 321.0, 190.0, 22.0 ],
                    "text": "prepend dial tone_dyn_filter"
                }
            },
            {
                "box": {
                    "id": "obj-30",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 605.0, 257.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Bend Amount",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Bend Amount",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "tone_bend_amount"
                }
            },
            {
                "box": {
                    "id": "obj-31",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 605.0, 321.0, 190.0, 22.0 ],
                    "text": "prepend dial tone_bend_amount"
                }
            },
            {
                "box": {
                    "id": "obj-32",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 800.0, 257.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Bend Time",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Bend Time",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "tone_bend_time"
                }
            },
            {
                "box": {
                    "id": "obj-33",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 800.0, 321.0, 190.0, 22.0 ],
                    "text": "prepend dial tone_bend_time"
                }
            },
            {
                "box": {
                    "id": "obj-34",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 20.0, 362.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Noise Dyn Filter",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Noise Dyn Filter",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "noise_dyn_filter"
                }
            },
            {
                "box": {
                    "id": "obj-35",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 20.0, 426.0, 190.0, 22.0 ],
                    "text": "prepend dial noise_dyn_filter"
                }
            },
            {
                "box": {
                    "id": "obj-36",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 215.0, 362.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Resonance",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Resonance",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "noise_filter_resonance"
                }
            },
            {
                "box": {
                    "id": "obj-37",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 215.0, 426.0, 199.0, 22.0 ],
                    "text": "prepend dial noise_filter_resonance"
                }
            },
            {
                "box": {
                    "id": "obj-38",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 410.0, 362.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Noise Decay",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Noise Decay",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "noise_decay"
                }
            },
            {
                "box": {
                    "id": "obj-39",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 426.0, 190.0, 22.0 ],
                    "text": "prepend dial noise_decay"
                }
            },
            {
                "box": {
                    "id": "obj-40",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 605.0, 362.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Click Level",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Click Level",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "click_level"
                }
            },
            {
                "box": {
                    "id": "obj-41",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 605.0, 426.0, 190.0, 22.0 ],
                    "text": "prepend dial click_level"
                }
            },
            {
                "box": {
                    "id": "obj-42",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 800.0, 362.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Pad Level",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Pad Level",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "level"
                }
            },
            {
                "box": {
                    "id": "obj-43",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 800.0, 426.0, 190.0, 22.0 ],
                    "text": "prepend dial level"
                }
            },
            {
                "box": {
                    "id": "obj-44",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 20.0, 467.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Pan",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Pan",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "pan"
                }
            },
            {
                "box": {
                    "id": "obj-45",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 20.0, 531.0, 190.0, 22.0 ],
                    "text": "prepend dial pan"
                }
            },
            {
                "box": {
                    "id": "obj-46",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 215.0, 467.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "EQ Freq",
                            "parameter_modmode": 0,
                            "parameter_shortname": "EQ Freq",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "eq_freq"
                }
            },
            {
                "box": {
                    "id": "obj-47",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 215.0, 531.0, 190.0, 22.0 ],
                    "text": "prepend dial eq_freq"
                }
            },
            {
                "box": {
                    "id": "obj-48",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 410.0, 467.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "EQ Gain",
                            "parameter_modmode": 0,
                            "parameter_shortname": "EQ Gain",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "eq_gain"
                }
            },
            {
                "box": {
                    "id": "obj-49",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 531.0, 190.0, 22.0 ],
                    "text": "prepend dial eq_gain"
                }
            },
            {
                "box": {
                    "id": "obj-50",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 605.0, 467.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Dist Amount",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Dist Amount",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "dist_amount"
                }
            },
            {
                "box": {
                    "id": "obj-51",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 605.0, 531.0, 190.0, 22.0 ],
                    "text": "prepend dial dist_amount"
                }
            },
            {
                "box": {
                    "id": "obj-52",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 800.0, 467.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Delay Amount",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Delay Amount",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "delay_amount"
                }
            },
            {
                "box": {
                    "id": "obj-53",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 800.0, 531.0, 190.0, 22.0 ],
                    "text": "prepend dial delay_amount"
                }
            },
            {
                "box": {
                    "id": "obj-54",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 20.0, 572.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Reverb Amount",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Reverb Amount",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "reverb_amount"
                }
            },
            {
                "box": {
                    "id": "obj-55",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 20.0, 636.0, 190.0, 22.0 ],
                    "text": "prepend dial reverb_amount"
                }
            },
            {
                "box": {
                    "id": "obj-56",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 215.0, 572.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Delay Rate",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Delay Rate",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "delay_rate"
                }
            },
            {
                "box": {
                    "id": "obj-57",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 215.0, 636.0, 190.0, 22.0 ],
                    "text": "prepend dial delay_rate"
                }
            },
            {
                "box": {
                    "id": "obj-58",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 410.0, 572.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Delay Feedback",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Delay Feedback",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "delay_feedback"
                }
            },
            {
                "box": {
                    "id": "obj-59",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 410.0, 636.0, 190.0, 22.0 ],
                    "text": "prepend dial delay_feedback"
                }
            },
            {
                "box": {
                    "id": "obj-60",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 605.0, 572.0, 100.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Reverb Color",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Reverb Color",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "varname": "reverb_color"
                }
            },
            {
                "box": {
                    "id": "obj-61",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 605.0, 636.0, 190.0, 22.0 ],
                    "text": "prepend dial reverb_color"
                }
            },
            {
                "box": {
                    "id": "obj-62",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 820.0, 120.0, 171.0, 20.0 ],
                    "text": "Nord read 0/21",
                    "varname": "read_status"
                }
            },
            {
                "box": {
                    "activebgcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "activebgoncolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activetextcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1.0 ],
                    "activetextoncolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1.0 ],
                    "bordercolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 0.42 ],
                    "focusbordercolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "fontsize": 10.0,
                    "id": "obj-63",
                    "maxclass": "live.text",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 820.0, 153.0, 94.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 198.21711546595236, 4.402439024390244, 69.0, 17.0 ],
                    "rounded": 2.0,
                    "saved_attribute_attributes": {
                        "activebgcolor": {
                            "expression": ""
                        },
                        "activebgoncolor": {
                            "expression": ""
                        },
                        "activetextcolor": {
                            "expression": ""
                        },
                        "activetextoncolor": {
                            "expression": ""
                        },
                        "bordercolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_enum": [ "val1", "val2" ],
                            "parameter_invisible": 2,
                            "parameter_longname": "Randomize Voice",
                            "parameter_mmax": 1,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Randomize Voice",
                            "parameter_type": 2
                        }
                    },
                    "text": "Randomize",
                    "varname": "randomize_voice"
                }
            },
            {
                "box": {
                    "id": "obj-64",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 820.0, 188.0, 78.0, 22.0 ],
                    "text": "randomize"
                }
            },
            {
                "box": {
                    "hint": "Show parameter names, ranges, and example messages in the Max Console.",
                    "id": "obj-65",
                    "maxclass": "live.text",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 820.0, 223.0, 85.0, 22.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_enum": [ "val1", "val2" ],
                            "parameter_invisible": 2,
                            "parameter_longname": "Remote Commands",
                            "parameter_mmax": 1,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Commands",
                            "parameter_type": 2
                        }
                    },
                    "text": "Commands",
                    "varname": "command_help"
                }
            },
            {
                "box": {
                    "id": "obj-66",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 921.0, 223.0, 78.0, 22.0 ],
                    "text": "commands"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 10.0,
                    "id": "obj-67",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 14.0, 1024.0, 128.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 0.9756097560975832, 98.24561403508773, 37.51868038911601, 18.0 ],
                    "text": "Noise",
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_section_noise"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-68",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 14.0, 1046.0, 124.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 18.713450292397653, 115.2046783625731, 76.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Noise Filter Freq",
                            "parameter_mmax": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Filter Freq",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_noise_filter_freq"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-69",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 282.0, 1046.0, 124.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 185.96491228070175, 115.2046783625731, 76.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Resonance",
                            "parameter_mmax": 20.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Resonance",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_noise_filter_resonance"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-70",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 14.0, 1095.0, 124.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 272.52636402086574, 115.2046783625731, 76.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Noise Dyn Filter",
                            "parameter_mmax": 9.0,
                            "parameter_mmin": -9.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Dynamics",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_noise_dyn_filter"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-71",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 148.0, 1095.0, 124.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 355.9020160721839, 115.2046783625731, 76.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Noise Decay",
                            "parameter_mmax": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Decay",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_noise_decay"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-72",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 282.0, 1095.0, 124.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 438.59649122807014, 115.2046783625731, 76.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Noise Level",
                            "parameter_mmax": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Level",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_noise_level"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 10.0,
                    "id": "obj-73",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 418.0, 1024.0, 128.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 535.850716260367, 28.070175438596493, 100.0, 18.0 ],
                    "text": "Click",
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_section_click"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-74",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 418.0, 1046.0, 117.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 563.9966071877358, 42.69005847953216, 85.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Click Level",
                            "parameter_mmax": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Level",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_click_level"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 10.0,
                    "id": "obj-75",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 547.0, 1024.0, 128.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 535.8381502890173, 98.24561403508773, 67.2514619883041, 18.0 ],
                    "text": "Voice Sends",
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_section_voice_sends"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-76",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 547.0, 1046.0, 117.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 529.2397660818714, 115.2046783625731, 74.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Delay Amount",
                            "parameter_mmax": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Delay",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_delay_amount"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-77",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 547.0, 1095.0, 117.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 608.187134502924, 115.2046783625731, 75.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Reverb Amount",
                            "parameter_mmax": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Reverb",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_reverb_amount"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 10.0,
                    "id": "obj-78",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 14.0, 1148.0, 128.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 0.9756097560975832, 28.070175438596493, 140.0, 18.0 ],
                    "text": "Tone",
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_section_tone"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-79",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 14.0, 1170.0, 124.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 18.71345029239766, 42.69005847953216, 76.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Tone Freq",
                            "parameter_mmax": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Freq",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_tone_freq"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-80",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 148.0, 1170.0, 124.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 102.3391812865497, 42.69005847953216, 76.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Tone Pitch",
                            "parameter_mmax": 127.5,
                            "parameter_modmode": 3,
                            "parameter_shortname": "Pitch",
                            "parameter_steps": 256,
                            "parameter_type": 0,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_tone_pitch"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-81",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 282.0, 1170.0, 124.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 185.96491228070175, 42.69005847953216, 76.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Tone Decay",
                            "parameter_mmax": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Decay",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_tone_decay"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-82",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 14.0, 1219.0, 124.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 270.17543859649123, 42.69005847953216, 76.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Tone Dyn Filter",
                            "parameter_mmax": 9.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Dynamics",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_tone_dyn_filter"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-83",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 148.0, 1219.0, 124.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 353.80116959064327, 42.69005847953216, 76.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Bend Amount",
                            "parameter_mmax": 50.0,
                            "parameter_mmin": -9.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Bend",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_tone_bend_amount"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-84",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 282.0, 1219.0, 124.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 438.5964912280702, 42.69005847953216, 76.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Bend Time",
                            "parameter_mmax": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Bend Time",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_tone_bend_time"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 10.0,
                    "id": "obj-85",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 418.0, 1148.0, 128.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 0.9756097560975832, 169.59064327485382, 25.730994152046783, 18.0 ],
                    "text": "Mix",
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_section_mix"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-86",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 418.0, 1170.0, 117.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 2.3391812865497075, 185.96491228070175, 68.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Tone Level",
                            "parameter_mmax": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Tone",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_tone_level"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-87",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 547.0, 1170.0, 117.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 73.6842105263158, 185.96491228070175, 68.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Pad Level",
                            "parameter_mmax": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Level",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_level"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-88",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 418.0, 1219.0, 117.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 146.19883040935673, 185.96491228070175, 68.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Pan",
                            "parameter_mmax": 9.0,
                            "parameter_mmin": -9.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Pan",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_pan"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 10.0,
                    "id": "obj-89",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 14.0, 1272.0, 128.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 218.71345029239765, 169.59064327485382, 93.5672514619883, 18.0 ],
                    "text": "EQ and Distortion",
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_section_eq_and_distortion"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-90",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 14.0, 1294.0, 100.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 221.05263157894737, 185.96491228070175, 68.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor EQ Freq",
                            "parameter_mmax": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Freq",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_eq_freq"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-91",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 124.0, 1294.0, 100.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 292.9824561403509, 185.96491228070175, 68.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor EQ Gain",
                            "parameter_mmax": 9.0,
                            "parameter_mmin": -9.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Gain",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_eq_gain"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-92",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 234.0, 1294.0, 100.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 365.4970760233918, 185.96491228070175, 68.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Dist Amount",
                            "parameter_mmax": 50.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Distortion",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_dist_amount"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 10.0,
                    "id": "obj-93",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 348.0, 1272.0, 128.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 436.8421052631579, 169.59064327485382, 37.42690058479532, 18.0 ],
                    "text": "Kit FX",
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_section_kit_fx"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "hint": "Manual CC 44 control. Load or read a kit to refresh the measured delay time.",
                    "id": "obj-94",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 348.0, 1294.0, 99.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 509.94152046783626, 185.96491228070175, 49.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Delay Rate",
                            "parameter_modmode": 0,
                            "parameter_shortname": "Rate CC",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_delay_rate"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-95",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 456.0, 1294.0, 99.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 561.9883040935673, 185.96491228070175, 52.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Delay Feedback",
                            "parameter_mmax": 20.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Feedback",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_delay_feedback"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "id": "obj-96",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 564.0, 1294.0, 100.0, 48.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 617.5438596491229, 185.96491228070175, 45.0, 48.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_longname": "Editor Reverb Color",
                            "parameter_mmax": 9.0,
                            "parameter_mmin": -9.0,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Rev Color",
                            "parameter_type": 1,
                            "parameter_unitstyle": 0
                        }
                    },
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_reverb_color"
                }
            },
            {
                "box": {
                    "activebgcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "activebgoncolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "bgcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "bgoncolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "bordercolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 0.42 ],
                    "focusbordercolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "fontsize": 10.0,
                    "id": "obj-97",
                    "maxclass": "live.tab",
                    "multiline": 0,
                    "num_lines_patching": 1,
                    "num_lines_presentation": 1,
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 87.0, 982.0, 229.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 42.34146341463415, 4.402439024390244, 142.0, 17.0 ],
                    "rounded": 2.0,
                    "saved_attribute_attributes": {
                        "activebgcolor": {
                            "expression": ""
                        },
                        "activebgoncolor": {
                            "expression": ""
                        },
                        "bgcolor": {
                            "expression": ""
                        },
                        "bgoncolor": {
                            "expression": ""
                        },
                        "bordercolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "textoncolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_enum": [ "1", "2", "3", "4", "5", "6" ],
                            "parameter_longname": "Editor Voice",
                            "parameter_mmax": 5,
                            "parameter_modmode": 0,
                            "parameter_shortname": "Voice",
                            "parameter_type": 2,
                            "parameter_unitstyle": 9
                        }
                    },
                    "spacing_x": 3.0,
                    "textcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1.0 ],
                    "textoncolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1.0 ],
                    "varname": "editor_voice"
                }
            },
            {
                "box": {
                    "activebgcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "activebgoncolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activetextcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1.0 ],
                    "activetextoncolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1.0 ],
                    "bordercolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 0.42 ],
                    "focusbordercolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "fontsize": 10.0,
                    "hint": "Randomize all implemented voice parameters across six voices.",
                    "id": "obj-98",
                    "maxclass": "live.text",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 14.0, 1360.0, 112.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 269.0263640208657, 4.402439024390244, 83.0, 17.0 ],
                    "rounded": 2.0,
                    "saved_attribute_attributes": {
                        "activebgcolor": {
                            "expression": ""
                        },
                        "activebgoncolor": {
                            "expression": ""
                        },
                        "activetextcolor": {
                            "expression": ""
                        },
                        "activetextoncolor": {
                            "expression": ""
                        },
                        "bordercolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        }
                    },
                    "text": "Randomize All",
                    "varname": "randomize_all"
                }
            },
            {
                "box": {
                    "id": "obj-99",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 14.0, 1394.0, 108.0, 22.0 ],
                    "text": "randomize_all"
                }
            },
            {
                "box": {
                    "activebgcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "activebgoncolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activetextcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1.0 ],
                    "activetextoncolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1.0 ],
                    "bordercolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 0.42 ],
                    "focusbordercolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "fontsize": 10.0,
                    "hint": "Make small changes to known settings for the selected voice.",
                    "id": "obj-100",
                    "maxclass": "live.text",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 165.0, 1360.0, 112.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 365.90201607218387, 4.402439024390244, 56.0, 17.0 ],
                    "rounded": 2.0,
                    "saved_attribute_attributes": {
                        "activebgcolor": {
                            "expression": ""
                        },
                        "activebgoncolor": {
                            "expression": ""
                        },
                        "activetextcolor": {
                            "expression": ""
                        },
                        "activetextoncolor": {
                            "expression": ""
                        },
                        "bordercolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        }
                    },
                    "text": "Mutate",
                    "varname": "mutate_voice"
                }
            },
            {
                "box": {
                    "id": "obj-101",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 165.0, 1394.0, 108.0, 22.0 ],
                    "text": "mutate"
                }
            },
            {
                "box": {
                    "activebgcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "activebgoncolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activetextcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1.0 ],
                    "activetextoncolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1.0 ],
                    "bordercolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 0.42 ],
                    "focusbordercolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "fontsize": 10.0,
                    "hint": "Make small changes to known settings across six voices.",
                    "id": "obj-102",
                    "maxclass": "live.text",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 316.0, 1360.0, 112.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 423.7054842802763, 4.402439024390244, 67.0, 17.0 ],
                    "rounded": 2.0,
                    "saved_attribute_attributes": {
                        "activebgcolor": {
                            "expression": ""
                        },
                        "activebgoncolor": {
                            "expression": ""
                        },
                        "activetextcolor": {
                            "expression": ""
                        },
                        "activetextoncolor": {
                            "expression": ""
                        },
                        "bordercolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        }
                    },
                    "text": "Mutate All",
                    "varname": "mutate_all"
                }
            },
            {
                "box": {
                    "id": "obj-103",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 316.0, 1394.0, 108.0, 22.0 ],
                    "text": "mutate_all"
                }
            },
            {
                "box": {
                    "fontsize": 9.5,
                    "id": "obj-104",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 14.0, 1428.0, 481.0, 17.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 494.4131097560977, 4.158536585365857, 179.6940331010451, 17.0 ],
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "textjustification": 2,
                    "varname": "editor_action_status"
                }
            },
            {
                "box": {
                    "activedialcolor": [ 0.40784313725490196, 0.40784313725490196, 0.40784313725490196, 1.0 ],
                    "activefgdialcolor": [ 1.0, 0.6941176470588235, 0.011764705882352941, 1.0 ],
                    "activeneedlecolor": [ 0.8705882352941177, 0.8705882352941177, 0.8705882352941177, 1.0 ],
                    "focusbordercolor": [ 0.0, 0.0, 0.0, 0.0 ],
                    "hint": "Delay time stored in the preset, in milliseconds.",
                    "id": "obj-105",
                    "ignoreclick": 1,
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 506.0, 1428.0, 68.0, 39.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 438.01169590643275, 185.96491228070175, 68.0, 39.0 ],
                    "saved_attribute_attributes": {
                        "activedialcolor": {
                            "expression": ""
                        },
                        "activefgdialcolor": {
                            "expression": ""
                        },
                        "activeneedlecolor": {
                            "expression": ""
                        },
                        "focusbordercolor": {
                            "expression": ""
                        },
                        "textcolor": {
                            "expression": ""
                        },
                        "valueof": {
                            "parameter_invisible": 2,
                            "parameter_longname": "Editor Delay Time Readback",
                            "parameter_mmax": 2000.0,
                            "parameter_modmode": 3,
                            "parameter_shortname": "Delay Time",
                            "parameter_type": 0,
                            "parameter_unitstyle": 0
                        }
                    },
                    "shownumber": 0,
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "varname": "editor_delay_time"
                }
            },
            {
                "box": {
                    "fontsize": 9.5,
                    "hint": "Exact time from the last kit dump. Editing Rate CC clears this readout.",
                    "id": "obj-106",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 506.0, 1465.0, 68.0, 17.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 438.01169590643275, 221.05263157894737, 68.0, 17.0 ],
                    "text": "— ms",
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "textjustification": 1,
                    "varname": "editor_delay_ms"
                }
            },
            {
                "box": {
                    "background": 1,
                    "bgcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1 ],
                    "id": "obj-116",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 96.0, 96.0, 676.0, 38.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 436.8421052631579, 169.59064327485382, 240.3255247946455, 68.30357142857142 ],
                    "rounded": 6,
                    "varname": "kit_surface[8]"
                }
            },
            {
                "box": {
                    "background": 1,
                    "bgcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1 ],
                    "id": "obj-115",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 81.0, 81.0, 676.0, 38.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 218.71345029239765, 169.59064327485382, 215.16463414634143, 68.30357142857142 ],
                    "rounded": 6,
                    "varname": "kit_surface[7]"
                }
            },
            {
                "box": {
                    "background": 1,
                    "bgcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1 ],
                    "id": "obj-114",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 66.0, 66.0, 676.0, 38.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 0.9756097560975834, 169.59064327485382, 215.16463414634143, 68.30357142857142 ],
                    "rounded": 6,
                    "varname": "kit_surface[6]"
                }
            },
            {
                "box": {
                    "background": 1,
                    "bgcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1 ],
                    "id": "obj-113",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 51.0, 51.0, 676.0, 38.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 0.9756097560975832, 98.24561403508773, 532.1219512195122, 68.30357142857142 ],
                    "rounded": 6,
                    "varname": "kit_surface[5]"
                }
            },
            {
                "box": {
                    "background": 1,
                    "bgcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1 ],
                    "id": "obj-112",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 576.0, 62.34146341463415, 676.0, 38.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 535.8381502890173, 98.24561403508773, 141.32947976878611, 68.30357142857142 ],
                    "rounded": 6,
                    "varname": "kit_surface[4]"
                }
            },
            {
                "box": {
                    "background": 1,
                    "bgcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1 ],
                    "id": "obj-111",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 36.00000000000002, 62.34146341463415, 676.0, 38.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 535.850716260367, 28.070175438596493, 141.29178185473728, 68.30357142857142 ],
                    "rounded": 6,
                    "varname": "kit_surface[3]"
                }
            },
            {
                "box": {
                    "background": 1,
                    "bgcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1 ],
                    "id": "obj-110",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 36.0, 36.0, 676.0, 38.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 0.9756097560975832, 28.070175438596493, 532.1219512195122, 68.30357142857142 ],
                    "rounded": 6,
                    "varname": "kit_surface[2]"
                }
            },
            {
                "box": {
                    "background": 1,
                    "bgcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1 ],
                    "id": "obj-107",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 21.0, 21.0, 676.0, 38.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 0.9756097560975832, 0.48780487804878053, 675.8877442811695, 24.34146341463415 ],
                    "rounded": 6,
                    "varname": "kit_surface[1]"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-101", 0 ],
                    "source": [ "obj-100", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-101", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-103", 0 ],
                    "source": [ "obj-102", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-103", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-13", 0 ],
                    "source": [ "obj-12", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-13", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-15", 2 ],
                    "source": [ "obj-14", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-15", 1 ],
                    "source": [ "obj-14", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-15", 0 ],
                    "source": [ "obj-14", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-19", 0 ],
                    "source": [ "obj-16", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "source": [ "obj-18", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-19", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-20", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-22", 0 ],
                    "source": [ "obj-21", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-22", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-25", 0 ],
                    "source": [ "obj-24", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-25", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-27", 0 ],
                    "source": [ "obj-26", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-27", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-29", 0 ],
                    "source": [ "obj-28", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-29", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-8", 0 ],
                    "source": [ "obj-3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-31", 0 ],
                    "source": [ "obj-30", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-31", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-33", 0 ],
                    "source": [ "obj-32", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-33", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-35", 0 ],
                    "source": [ "obj-34", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-35", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-37", 0 ],
                    "source": [ "obj-36", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-37", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-39", 0 ],
                    "source": [ "obj-38", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-39", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-41", 0 ],
                    "source": [ "obj-40", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-41", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-43", 0 ],
                    "source": [ "obj-42", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-43", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-45", 0 ],
                    "source": [ "obj-44", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-45", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-47", 0 ],
                    "source": [ "obj-46", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-47", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-49", 0 ],
                    "source": [ "obj-48", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-49", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 0 ],
                    "source": [ "obj-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-51", 0 ],
                    "source": [ "obj-50", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-51", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-53", 0 ],
                    "source": [ "obj-52", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-53", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-55", 0 ],
                    "source": [ "obj-54", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-55", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-57", 0 ],
                    "source": [ "obj-56", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-57", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 0 ],
                    "source": [ "obj-58", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-59", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-61", 0 ],
                    "source": [ "obj-60", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-61", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-64", 0 ],
                    "source": [ "obj-63", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-64", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-66", 0 ],
                    "source": [ "obj-65", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-66", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 0 ],
                    "source": [ "obj-68", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-37", 0 ],
                    "source": [ "obj-69", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-35", 0 ],
                    "source": [ "obj-70", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-39", 0 ],
                    "source": [ "obj-71", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "source": [ "obj-72", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-41", 0 ],
                    "source": [ "obj-74", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-53", 0 ],
                    "source": [ "obj-76", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-55", 0 ],
                    "source": [ "obj-77", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-27", 0 ],
                    "source": [ "obj-79", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-19", 0 ],
                    "source": [ "obj-80", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-8", 0 ],
                    "source": [ "obj-81", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-29", 0 ],
                    "source": [ "obj-82", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-31", 0 ],
                    "source": [ "obj-83", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-33", 0 ],
                    "source": [ "obj-84", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-25", 0 ],
                    "source": [ "obj-86", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-43", 0 ],
                    "source": [ "obj-87", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-45", 0 ],
                    "source": [ "obj-88", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-9", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-47", 0 ],
                    "source": [ "obj-90", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-49", 0 ],
                    "source": [ "obj-91", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-51", 0 ],
                    "source": [ "obj-92", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-57", 0 ],
                    "source": [ "obj-94", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-59", 0 ],
                    "source": [ "obj-95", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-61", 0 ],
                    "source": [ "obj-96", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-97", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-99", 0 ],
                    "source": [ "obj-98", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-99", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-105": [ "Editor Delay Time Readback", "Delay Time", 0 ],
            "obj-16": [ "Tone Pitch", "Tone Pitch", 0 ],
            "obj-18": [ "Noise Filter Type", "Noise Filter Type", 0 ],
            "obj-2": [ "Pad", "Pad", 0 ],
            "obj-21": [ "Section", "Section", 0 ],
            "obj-24": [ "Tone Level", "Tone Level", 0 ],
            "obj-26": [ "Tone Freq", "Tone Freq", 0 ],
            "obj-28": [ "Tone Dyn Filter", "Tone Dyn Filter", 0 ],
            "obj-3": [ "Tone Decay", "Tone Decay", 0 ],
            "obj-30": [ "Bend Amount", "Bend Amount", 0 ],
            "obj-32": [ "Bend Time", "Bend Time", 0 ],
            "obj-34": [ "Noise Dyn Filter", "Noise Dyn Filter", 0 ],
            "obj-36": [ "Resonance", "Resonance", 0 ],
            "obj-38": [ "Noise Decay", "Noise Decay", 0 ],
            "obj-4": [ "Noise Level", "Noise Level", 0 ],
            "obj-40": [ "Click Level", "Click Level", 0 ],
            "obj-42": [ "Pad Level", "Pad Level", 0 ],
            "obj-44": [ "Pan", "Pan", 0 ],
            "obj-46": [ "EQ Freq", "EQ Freq", 0 ],
            "obj-48": [ "EQ Gain", "EQ Gain", 0 ],
            "obj-5": [ "Noise Filter Freq", "Filter Freq", 0 ],
            "obj-50": [ "Dist Amount", "Dist Amount", 0 ],
            "obj-52": [ "Delay Amount", "Delay Amount", 0 ],
            "obj-54": [ "Reverb Amount", "Reverb Amount", 0 ],
            "obj-56": [ "Delay Rate", "Delay Rate", 0 ],
            "obj-58": [ "Delay Feedback", "Delay Feedback", 0 ],
            "obj-60": [ "Reverb Color", "Reverb Color", 0 ],
            "obj-63": [ "Randomize Voice", "Randomize Voice", 0 ],
            "obj-65": [ "Remote Commands", "Commands", 0 ],
            "obj-68": [ "Editor Noise Filter Freq", "Filter Freq", 0 ],
            "obj-69": [ "Editor Resonance", "Resonance", 0 ],
            "obj-70": [ "Editor Noise Dyn Filter", "Dynamics", 0 ],
            "obj-71": [ "Editor Noise Decay", "Decay", 0 ],
            "obj-72": [ "Editor Noise Level", "Level", 0 ],
            "obj-74": [ "Editor Click Level", "Level", 0 ],
            "obj-76": [ "Editor Delay Amount", "Delay", 0 ],
            "obj-77": [ "Editor Reverb Amount", "Reverb", 0 ],
            "obj-79": [ "Editor Tone Freq", "Freq", 0 ],
            "obj-80": [ "Editor Tone Pitch", "Pitch", 0 ],
            "obj-81": [ "Editor Tone Decay", "Decay", 0 ],
            "obj-82": [ "Editor Tone Dyn Filter", "Dynamics", 0 ],
            "obj-83": [ "Editor Bend Amount", "Bend", 0 ],
            "obj-84": [ "Editor Bend Time", "Bend Time", 0 ],
            "obj-86": [ "Editor Tone Level", "Tone", 0 ],
            "obj-87": [ "Editor Pad Level", "Level", 0 ],
            "obj-88": [ "Editor Pan", "Pan", 0 ],
            "obj-90": [ "Editor EQ Freq", "Freq", 0 ],
            "obj-91": [ "Editor EQ Gain", "Gain", 0 ],
            "obj-92": [ "Editor Dist Amount", "Distortion", 0 ],
            "obj-94": [ "Editor Delay Rate", "Rate CC", 0 ],
            "obj-95": [ "Editor Delay Feedback", "Feedback", 0 ],
            "obj-96": [ "Editor Reverb Color", "Rev Color", 0 ],
            "obj-97": [ "Editor Voice", "Voice", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}