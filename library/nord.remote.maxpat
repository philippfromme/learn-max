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
            100,
            100,
            1040,
            980
        ],
        "openinpresentation": 1,
        "boxes": [
            {
                "box": {
                    "id": "obj-1",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        16,
                        16,
                        76,
                        20
                    ],
                    "text": "Pad",
                    "presentation": 1,
                    "presentation_rect": [
                        16,
                        16,
                        76,
                        20
                    ],
                    "varname": "pad_label"
                }
            },
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "live.menu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "patching_rect": [
                        16,
                        39,
                        88,
                        22
                    ],
                    "outlettype": [
                        "",
                        "",
                        "float"
                    ],
                    "varname": "pad_selector",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [
                        16,
                        39,
                        88,
                        22
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Pad",
                            "parameter_shortname": "Pad",
                            "parameter_enum": [
                                "Pad 1",
                                "Pad 2",
                                "Pad 3",
                                "Pad 4",
                                "Pad 5",
                                "Pad 6"
                            ],
                            "parameter_mmin": 0,
                            "parameter_mmax": 5,
                            "parameter_type": 2
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-3",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "patching_rect": [
                        116,
                        17,
                        100,
                        54
                    ],
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "varname": "tone_decay",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [
                        126,
                        17,
                        88,
                        54
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Tone Decay",
                            "parameter_shortname": "Tone Decay",
                            "parameter_mmin": 0,
                            "parameter_mmax": 50,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "patching_rect": [
                        328,
                        17,
                        100,
                        54
                    ],
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "varname": "noise_level",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [
                        306,
                        17,
                        88,
                        54
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Noise Level",
                            "parameter_shortname": "Noise Level",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "patching_rect": [
                        434,
                        17,
                        100,
                        54
                    ],
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "varname": "noise_filter_freq",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [
                        396,
                        17,
                        88,
                        54
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Noise Filter Freq",
                            "parameter_shortname": "Filter Freq",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        16,
                        91,
                        40,
                        22
                    ],
                    "text": "+ 1",
                    "outlettype": [
                        "int"
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        16,
                        125,
                        92,
                        22
                    ],
                    "text": "prepend pad",
                    "outlettype": [
                        ""
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        116,
                        125,
                        145,
                        22
                    ],
                    "text": "prepend dial tone_decay",
                    "outlettype": [
                        ""
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        269,
                        125,
                        146,
                        22
                    ],
                    "text": "prepend dial noise_level",
                    "outlettype": [
                        ""
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        424,
                        125,
                        182,
                        22
                    ],
                    "text": "prepend dial noise_filter_freq",
                    "outlettype": [
                        ""
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-11",
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "patching_rect": [
                        15,
                        170,
                        30,
                        30
                    ],
                    "comment": "Send commands for help. Accepts param, kit, pad, randomize, port and midi.",
                    "index": 1,
                    "outlettype": [
                        ""
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-12",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "patching_rect": [
                        490,
                        170,
                        94,
                        22
                    ],
                    "text": "patcherargs 0",
                    "outlettype": [
                        "",
                        ""
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-13",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        490,
                        206,
                        84,
                        22
                    ],
                    "text": "prepend init",
                    "outlettype": [
                        ""
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-14",
                    "maxclass": "v8.codebox",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "patching_rect": [
                        116,
                        705,
                        550,
                        170
                    ],
                    "outlettype": [
                        "",
                        "",
                        ""
                    ],
                    "code": "inlets = 1;\noutlets = 3;\n\nconst panel = this.patcher;\nconst defaultPort = \"Steinberg UR44-1\";\nconst padChannels = [5, 6, 7, 8, 9, 10];\nconst sections = [\n  [\n    \"tone_decay\",\n    \"tone_pitch\",\n    \"noise_level\",\n    \"noise_filter_freq\",\n    \"noise_filter_type\"\n  ],\n  [\n    \"tone_level\",\n    \"tone_pitch\",\n    \"tone_freq\",\n    \"tone_decay\"\n  ],\n  [\n    \"tone_dyn_filter\",\n    \"tone_bend_amount\",\n    \"tone_bend_time\"\n  ],\n  [\n    \"noise_level\",\n    \"noise_filter_freq\",\n    \"noise_filter_resonance\",\n    \"noise_dyn_filter\",\n    \"noise_decay\",\n    \"noise_filter_type\"\n  ],\n  [\n    \"click_level\",\n    \"level\",\n    \"pan\"\n  ],\n  [\n    \"eq_freq\",\n    \"eq_gain\",\n    \"dist_amount\",\n    \"delay_amount\",\n    \"reverb_amount\"\n  ]\n];\nconst padParameters = new Map([\n    [\"tone_decay\", { cc: 50, initial: 64 }],\n    [\"noise_level\", { cc: 18, initial: 0 }],\n    [\"noise_filter_freq\", { cc: 14, initial: 64 }],\n    [\"tone_pitch\", { cc: 31, fineCC: 63, maximum: 127.5, initial: 60 }],\n    [\"noise_filter_type\", { cc: 15, ccValues: [0, 1, 2, 3, 4, 5, 6], initial: 0 }],\n    [\"tone_level\", { cc: 19, initial: 64 }],\n    [\"tone_freq\", { cc: 52, initial: 64 }],\n    [\"tone_dyn_filter\", { cc: 53, initial: 64 }],\n    [\"tone_bend_amount\", { cc: 54, initial: 64 }],\n    [\"tone_bend_time\", { cc: 55, initial: 0 }],\n    [\"noise_dyn_filter\", { cc: 16, initial: 64 }],\n    [\"noise_filter_resonance\", { cc: 17, initial: 0 }],\n    [\"noise_decay\", { cc: 21, initial: 64 }],\n    [\"click_level\", { cc: 56, initial: 0 }],\n    [\"level\", { cc: 7, initial: 64 }],\n    [\"pan\", { cc: 10, initial: 64 }],\n    [\"eq_freq\", { cc: 25, initial: 64 }],\n    [\"eq_gain\", { cc: 26, initial: 64 }],\n    [\"dist_amount\", { cc: 23, initial: 0 }],\n    [\"delay_amount\", { cc: 47, initial: 0 }],\n    [\"reverb_amount\", { cc: 48, initial: 0 }],\n]);\nconst kitParameters = new Map([\n    [\"delay_rate\", { cc: 44, initial: 64 }],\n    [\"delay_feedback\", { cc: 45, initial: 0 }],\n    [\"reverb_color\", { cc: 13, initial: 64 }],\n]);\nconst padValues = padChannels.map(() => initialValues(padParameters));\nconst kitValues = initialValues(kitParameters);\nconst readPads = padChannels.map(() => new Set());\nconst readKit = new Set();\nconst pitchBytes = padChannels.map(() => ({ coarse: null, fine: null }));\nconst padCCs = new Map(Array.from(padParameters, ([name, parameter]) => [parameter.cc, name]));\nconst kitCCs = new Map(Array.from(kitParameters, ([name, parameter]) => [parameter.cc, name]));\nlet hardwarePad = 0;\nlet selectedPad = 1;\nlet boundPad = 0;\nlet kitOnly = false;\nlet editorMode = false;\nlet kitChannel = 11;\nlet initialized = false;\nlet portConfigured = false;\n\nfunction init(target = 0, globalChannel = kitChannel) {\n    if (initialized) return;\n    if (!Number.isInteger(globalChannel) || globalChannel < 1 || globalChannel > 16) {\n        error(\"nord.remote: global MIDI channel must be an integer from 1 to 16.\\n\");\n        return;\n    }\n    kitChannel = globalChannel;\n    if (target === \"editor\") {\n        editorMode = true;\n    } else if (target === \"kit\") {\n        kitOnly = true;\n    } else {\n        if (target !== 0 && !validPad(target)) return;\n        boundPad = target;\n    }\n    initialized = true;\n    if (!portConfigured) port(defaultPort);\n    if (editorMode) {\n        showEditor();\n        return;\n    }\n    show(\"kit_label\", kitOnly ? [14, 6, 175, 20] : null);\n    show(\"read_status\", kitOnly ? [88, 6, 84, 20] : [126, 72, 210, 18]);\n    show(\"command_help\", kitOnly ? [177, 5, 76, 20] : [479, 72, 85, 20]);\n    show(\"pad_label\", kitOnly ? null : [16, 16, 76, 20]);\n    show(\"pad_selector\", kitOnly ? null : [16, 39, 88, 22]);\n    show(\"page_selector\", kitOnly ? null : [16, 66, 94, 20]);\n    show(\"randomize_voice\", kitOnly ? null : [572, 72, 94, 20]);\n    if (kitOnly) {\n        hideParameters(padParameters);\n        show(\"noise_filter_type_label\", null);\n        let index = 0;\n        for (const [name, value] of kitValues) {\n            show(name, [12 + index * 84, 29, 82, 54]);\n            panel.getnamed(name).message(\"set\", value);\n            index++;\n        }\n        refreshReadStatus();\n        refreshCommandHints();\n    } else {\n        hideParameters(kitParameters);\n        panel.getnamed(\"pad_selector\").setattr(\"ignoreclick\", boundPad ? 1 : 0);\n        panel.getnamed(\"page_selector\").message(\"set\", 0);\n        page(0);\n        pad(boundPad || selectedPad);\n    }\n}\n\nfunction showEditor() {\n    hideParameters(padParameters);\n    hideParameters(kitParameters);\n    show(\"pad_selector\", null);\n    show(\"page_selector\", null);\n    show(\"kit_label\", null);\n    panel.getnamed(\"pad_label\").message(\"set\", \"Voice\");\n\n    const layout = {\n    \"editor_section_noise\": [14,54,128,20],\n    \"editor_noise_filter_freq\": [14,76,124,40],\n    \"noise_filter_type_label\": [148,76,126,17],\n    \"noise_filter_type\": [148,94,124,22],\n    \"editor_noise_filter_resonance\": [282,76,124,40],\n    \"editor_noise_dyn_filter\": [14,125,124,40],\n    \"editor_noise_decay\": [148,125,124,40],\n    \"editor_noise_level\": [282,125,124,40],\n    \"editor_section_click\": [418,54,128,20],\n    \"editor_click_level\": [418,76,117,40],\n    \"editor_section_voice_sends\": [547,54,128,20],\n    \"editor_delay_amount\": [547,76,117,40],\n    \"editor_reverb_amount\": [547,125,117,40],\n    \"editor_section_tone\": [14,178,128,20],\n    \"editor_tone_freq\": [14,200,124,40],\n    \"editor_tone_pitch\": [148,200,124,40],\n    \"editor_tone_decay\": [282,200,124,40],\n    \"editor_tone_dyn_filter\": [14,249,124,40],\n    \"editor_tone_bend_amount\": [148,249,124,40],\n    \"editor_tone_bend_time\": [282,249,124,40],\n    \"editor_section_mix\": [418,178,128,20],\n    \"editor_tone_level\": [418,200,117,40],\n    \"editor_level\": [547,200,117,40],\n    \"editor_pan\": [418,249,117,40],\n    \"editor_section_eq_and_distortion\": [14,302,128,20],\n    \"editor_eq_freq\": [14,324,100,40],\n    \"editor_eq_gain\": [124,324,100,40],\n    \"editor_dist_amount\": [234,324,100,40],\n    \"editor_section_kit_fx\": [348,302,128,20],\n    \"editor_delay_rate\": [348,324,99,40],\n    \"editor_delay_feedback\": [456,324,99,40],\n    \"editor_reverb_color\": [564,324,100,40],\n    \"editor_voice\": [87,12,229,24],\n    \"pad_label\": [14,13,64,22],\n    \"read_status\": [328,14,159,19],\n    \"command_help\": [493,13,74,22],\n    \"randomize_voice\": [574,13,92,22]\n    };\n    for (const [name, rect] of Object.entries(layout)) show(name, rect);\n    for (const [name, value] of kitValues) setDial(name, value);\n    pad(selectedPad);\n}\nshowEditor.local = 1;\n\nfunction global_channel(number) {\n    if (Number.isInteger(number) && number >= 1 && number <= 16) kitChannel = number;\n}\n\nfunction port(...nameParts) {\n    const name = nameParts.join(\" \").trim();\n    if (!name) {\n        error(\"nord.remote: send port followed by a MIDI output name.\\n\");\n        return;\n    }\n    portConfigured = true;\n    outlet(0, \"port\", name);\n}\n\nfunction page(index) {\n    if (!initialized || kitOnly || editorMode || !Number.isInteger(index) || !sections[index]) return;\n\n    const visible = sections[index];\n    for (const name of padParameters.keys()) {\n        const slot = visible.indexOf(name);\n        const x = 126 + slot * 90;\n        if (name === \"noise_filter_type\") {\n            show(\"noise_filter_type_label\", slot < 0 ? null : [x, 16, 100, 20]);\n            show(name, slot < 0 ? null : [x, 39, 100, 22]);\n        } else {\n            show(name, slot < 0 ? null : [x, 17, 88, 54]);\n        }\n    }\n}\n\nfunction pad(number) {\n    if (!initialized || kitOnly || !validPad(number)) return;\n    if (boundPad && number !== boundPad) {\n        panel.getnamed(\"pad_selector\").message(\"set\", boundPad - 1);\n        return;\n    }\n\n    selectedPad = number;\n    panel.getnamed(editorMode ? \"editor_voice\" : \"pad_selector\").message(\"set\", number - 1);\n    for (const [name, value] of padValues[number - 1]) setDial(name, value);\n    refreshReadStatus();\n    refreshCommandHints();\n}\n\nfunction dial(name, value) {\n    if (kitOnly || (editorMode && kitParameters.has(name))) kit(name, value);\n    else if (name === \"tone_decay\") {\n        if (Number.isInteger(value) && value >= 0 && value <= 50) param(selectedPad, name, Math.ceil(value * 127 / 50));\n    } else param(selectedPad, name, value);\n}\n\nfunction randomize() {\n    if (!initialized || kitOnly) return;\n\n    for (const [name, parameter] of padParameters) {\n        const step = parameter.fineCC === undefined ? 1 : 0.5;\n        const choices = parameterMaximum(parameter) / step + 1;\n        const value = Math.floor(Math.random() * choices) * step;\n        param(selectedPad, name, value);\n    }\n}\n\nfunction param(number, name, value) {\n    if (!initialized || kitOnly || !validPad(number) || (boundPad && number !== boundPad)) return;\n    applyParameter(padParameters, padValues[number - 1], readPads[number - 1], name, value, padChannels[number - 1], number);\n}\n\nfunction kit(name, value) {\n    if (!initialized || (!kitOnly && !editorMode)) return;\n    applyParameter(kitParameters, kitValues, readKit, name, value, kitChannel, 0);\n}\n\nfunction applyParameter(parameters, state, readback, name, value, channel, padNumber) {\n    const parameter = parameters.get(name);\n    if (!parameter) {\n        error(\"nord.remote: unknown parameter \" + name + \".\\n\");\n        return;\n    }\n\n    const maximum = parameterMaximum(parameter);\n    const isPitch = parameter.fineCC !== undefined;\n    if (!Number.isFinite(value) || value < 0 || value > maximum || (!isPitch && !Number.isInteger(value))) {\n        const units = isPitch ? \"a pitch\" : \"an integer\";\n        error(\"nord.remote: \" + name + \" expects \" + units + \" from 0 to \" + maximum + \".\\n\");\n        return;\n    }\n\n    const storedValue = isPitch ? Math.round(value * 2) / 2 : value;\n    if (state.get(name) !== storedValue) {\n        readback.delete(name);\n        if (isPitch) pitchBytes[padNumber - 1] = { coarse: null, fine: null };\n    }\n    state.set(name, storedValue);\n    if (padNumber === 0 || padNumber === selectedPad) {\n        setDial(name, storedValue);\n        refreshReadStatus();\n    }\n\n    const coarse = Math.floor(storedValue);\n    outlet(2, channel);\n    outlet(1, parameter.cc);\n    outlet(0, parameter.ccValues ? parameter.ccValues[storedValue] : coarse);\n    if (isPitch) {\n        outlet(1, parameter.fineCC);\n        outlet(0, (storedValue - coarse) * 128);\n    }\n}\napplyParameter.local = 1;\n\nfunction kit_read_reset() {\n    if (!initialized) return;\n    readKit.clear();\n    for (const fields of readPads) fields.clear();\n    for (const pitch of pitchBytes) {\n        pitch.coarse = null;\n        pitch.fine = null;\n    }\n    refreshReadStatus();\n}\n\nfunction readparam(number, name, value) {\n    if (!initialized || kitOnly || !validPad(number) || (boundPad && number !== boundPad)) return;\n    const parameter = padParameters.get(name);\n    if (!parameter || !Number.isFinite(value) || value < 0 || value > parameterMaximum(parameter)) return;\n    observe(padValues[number - 1], readPads[number - 1], name, value, number === selectedPad);\n}\n\nfunction midi(channel, cc, value) {\n    if (!initialized || !Number.isInteger(channel) || channel < 1 || channel > 16 ||\n        !Number.isInteger(cc) || cc < 0 || cc > 127 || !Number.isInteger(value) || value < 0 || value > 127) return;\n\n    if (channel === kitChannel && cc === 70) {\n        hardwarePad = value >= 68 && value <= 73 ? value - 67 : 0;\n        return;\n    }\n\n    const kitName = channel === kitChannel ? kitCCs.get(cc) : undefined;\n    if (kitName && (kitOnly || editorMode)) {\n        observe(kitValues, readKit, kitName, value, true);\n        return;\n    }\n    if (kitOnly) return;\n\n    const padNumber = channel === kitChannel ? hardwarePad : padChannels.indexOf(channel) + 1;\n    if (!padNumber || (boundPad && padNumber !== boundPad)) return;\n    const index = padNumber - 1;\n    const pitch = padParameters.get(\"tone_pitch\");\n    const name = cc === pitch.fineCC ? \"tone_pitch\" : padCCs.get(cc);\n    if (!name) return;\n\n    let updated = value;\n    if (name === \"tone_pitch\") {\n        const pair = pitchBytes[index];\n        if (cc === pitch.cc) pair.coarse = value;\n        else if (value === 0 || value === 64) pair.fine = value;\n        else return;\n        if (pair.coarse === null || pair.fine === null) return;\n        updated = pair.coarse + pair.fine / 128;\n    } else {\n        const options = padParameters.get(name).ccValues;\n        if (options) {\n            updated = options.indexOf(value);\n            if (updated === -1) return;\n        }\n    }\n    observe(padValues[index], readPads[index], name, updated, padNumber === selectedPad);\n}\n\nfunction observe(values, readback, name, value, updatePanel) {\n    values.set(name, value);\n    readback.add(name);\n    if (updatePanel) {\n        setDial(name, value);\n        refreshReadStatus();\n    }\n}\nobserve.local = 1;\n\nfunction setDial(name, value) {\n    // The Tone Decay dial mirrors the Nord display; param and MIDI still use raw CC.\n    control(name).message(\"set\", name === \"tone_decay\" ? Math.floor(value * 50 / 127) : value);\n}\nsetDial.local = 1;\n\nfunction control(name) {\n    return panel.getnamed(editorMode && name !== \"noise_filter_type\" ? \"editor_\" + name : name);\n}\ncontrol.local = 1;\n\nfunction refreshReadStatus() {\n    const received = kitOnly ? readKit.size : readPads[selectedPad - 1].size;\n    const total = kitOnly ? kitParameters.size : padParameters.size;\n    const kitStatus = editorMode ? \" · FX \" + readKit.size + \"/\" + kitParameters.size : \"\";\n    panel.getnamed(\"read_status\").message(\"set\", \"Nord read \" + received + \"/\" + total + kitStatus);\n}\nrefreshReadStatus.local = 1;\n\nfunction parameterMaximum(parameter) {\n    return parameter.ccValues ? parameter.ccValues.length - 1 : (parameter.maximum ?? 127);\n}\nparameterMaximum.local = 1;\n\nfunction commands() {\n    if (!initialized) return;\n\n    const target = kitOnly ? \"Kit FX · MIDI channel \" + kitChannel :\n        \"Pad \" + selectedPad + \" · MIDI channel \" + padChannels[selectedPad - 1];\n    const parameters = kitOnly ? kitParameters : padParameters;\n    const values = kitOnly ? kitValues : padValues[selectedPad - 1];\n    const prefix = commandPrefix();\n    const syntax = kitOnly ? \"kit <parameter> <value>\" : \"param <pad> <parameter> <value>\";\n    const lines = [\"Nord Remote · \" + target, \"Send these messages to the left inlet.\", syntax];\n\n    for (const [name, parameter] of parameters) {\n        lines.push(prefix + name + \" \" + values.get(name) + \"   (\" + commandRange(parameter) + \")\");\n    }\n    if (!kitOnly) {\n        lines.push(\"randomize   (all implemented parameters for this voice)\");\n        if (!boundPad) lines.push(\"pad <1–6>   (select the voice shown)\");\n    }\n    if (editorMode) {\n        for (const [name, parameter] of kitParameters) {\n            lines.push(\"kit \" + name + \" \" + kitValues.get(name) + \"   (\" + commandRange(parameter) + \")\");\n        }\n    }\n    lines.push(\"port <MIDI output name>   (choose the MIDI output)\");\n    messnamed(\"max\", \"maxwindow\");\n    post(lines.join(\"\\n\") + \"\\n\");\n}\n\nfunction commandPrefix() {\n    return kitOnly ? \"kit \" : \"param \" + selectedPad + \" \";\n}\ncommandPrefix.local = 1;\n\nfunction commandRange(parameter) {\n    const range = \"0–\" + parameterMaximum(parameter);\n    if (parameter.fineCC !== undefined) return range + \" in 0.5 steps, CC \" + parameter.cc + \" and \" + parameter.fineCC;\n    if (parameter.ccValues) return range + \" menu index, CC \" + parameter.cc;\n    return range + \" integer, CC \" + parameter.cc;\n}\ncommandRange.local = 1;\n\nfunction refreshCommandHints() {\n    const parameters = kitOnly ? kitParameters : padParameters;\n    const prefix = commandPrefix();\n    for (const [name, parameter] of parameters) {\n        control(name).setattr(\"hint\", prefix + name + \" <value> · \" + commandRange(parameter));\n    }\n    if (editorMode) {\n        for (const [name, parameter] of kitParameters) {\n            control(name).setattr(\"hint\", \"kit \" + name + \" <value> · \" + commandRange(parameter));\n        }\n    }\n}\nrefreshCommandHints.local = 1;\n\nfunction validPad(number) {\n    if (Number.isInteger(number) && number >= 1 && number <= padChannels.length) return true;\n    error(\"nord.remote: pad number must be an integer from 1 to 6.\\n\");\n    return false;\n}\nvalidPad.local = 1;\n\nfunction initialValues(parameters) {\n    return new Map(Array.from(parameters, ([name, parameter]) => [name, parameter.initial]));\n}\ninitialValues.local = 1;\n\nfunction show(name, rect) {\n    const object = panel.getnamed(name);\n    object.setattr(\"presentation\", rect ? 1 : 0);\n    if (rect) object.setattr(\"presentation_rect\", rect);\n}\nshow.local = 1;\n\nfunction hideParameters(parameters) {\n    for (const name of parameters.keys()) show(name, null);\n}\nhideParameters.local = 1;\n",
                    "filename": "none",
                    "fontface": 0,
                    "fontname": "Consolas",
                    "fontsize": 12,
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
                    "patching_rect": [
                        116,
                        912,
                        142,
                        22
                    ],
                    "text": "ctlout",
                    "outlettype": []
                }
            },
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        222,
                        17,
                        100,
                        54
                    ],
                    "varname": "tone_pitch",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [
                        216,
                        17,
                        88,
                        54
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Tone Pitch",
                            "parameter_shortname": "Tone Pitch",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127.5,
                            "parameter_steps": 256,
                            "parameter_type": 0
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-17",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [
                        540,
                        16,
                        124,
                        20
                    ],
                    "text": "Noise Filter Type",
                    "presentation": 1,
                    "presentation_rect": [
                        486,
                        16,
                        112,
                        20
                    ],
                    "varname": "noise_filter_type_label"
                }
            },
            {
                "box": {
                    "id": "obj-18",
                    "maxclass": "live.menu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        540,
                        39,
                        124,
                        22
                    ],
                    "varname": "noise_filter_type",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [
                        486,
                        39,
                        100,
                        22
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Noise Filter Type",
                            "parameter_shortname": "Noise Filter Type",
                            "parameter_enum": [
                                "L1 · LP 12 dB",
                                "L2 · LP 24 dB",
                                "b1 · BP 6 dB",
                                "b2 · BP 12 dB",
                                "H1 · HP 12 dB",
                                "H2 · HP 24 dB",
                                "H3 · High Cut"
                            ],
                            "parameter_mmin": 0,
                            "parameter_mmax": 6,
                            "parameter_type": 2
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-19",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        214,
                        162,
                        141,
                        22
                    ],
                    "text": "prepend dial tone_pitch"
                }
            },
            {
                "box": {
                    "id": "obj-20",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        624,
                        125,
                        179,
                        22
                    ],
                    "text": "prepend dial noise_filter_type"
                }
            },
            {
                "box": {
                    "id": "obj-21",
                    "maxclass": "live.menu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        820,
                        17,
                        95,
                        22
                    ],
                    "varname": "page_selector",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [
                        16,
                        66,
                        94,
                        20
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Section",
                            "parameter_shortname": "Section",
                            "parameter_enum": [
                                "Quick",
                                "Tone",
                                "Tone Mod",
                                "Noise",
                                "Click / Mix",
                                "Pad FX"
                            ],
                            "parameter_mmin": 0,
                            "parameter_mmax": 5,
                            "parameter_type": 2
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-22",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        820,
                        55,
                        95,
                        22
                    ],
                    "text": "prepend page"
                }
            },
            {
                "box": {
                    "id": "obj-23",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [
                        820,
                        89,
                        85,
                        20
                    ],
                    "varname": "kit_label",
                    "text": "Kit FX"
                }
            },
            {
                "box": {
                    "id": "obj-24",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        20,
                        257,
                        100,
                        54
                    ],
                    "varname": "tone_level",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Tone Level",
                            "parameter_shortname": "Tone Level",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-25",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        20,
                        321,
                        190,
                        22
                    ],
                    "text": "prepend dial tone_level"
                }
            },
            {
                "box": {
                    "id": "obj-26",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        215,
                        257,
                        100,
                        54
                    ],
                    "varname": "tone_freq",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Tone Freq",
                            "parameter_shortname": "Tone Freq",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-27",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        215,
                        321,
                        190,
                        22
                    ],
                    "text": "prepend dial tone_freq"
                }
            },
            {
                "box": {
                    "id": "obj-28",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        410,
                        257,
                        100,
                        54
                    ],
                    "varname": "tone_dyn_filter",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Tone Dyn Filter",
                            "parameter_shortname": "Tone Dyn Filter",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-29",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        410,
                        321,
                        190,
                        22
                    ],
                    "text": "prepend dial tone_dyn_filter"
                }
            },
            {
                "box": {
                    "id": "obj-30",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        605,
                        257,
                        100,
                        54
                    ],
                    "varname": "tone_bend_amount",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Bend Amount",
                            "parameter_shortname": "Bend Amount",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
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
                        605,
                        321,
                        190,
                        22
                    ],
                    "text": "prepend dial tone_bend_amount"
                }
            },
            {
                "box": {
                    "id": "obj-32",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        800,
                        257,
                        100,
                        54
                    ],
                    "varname": "tone_bend_time",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Bend Time",
                            "parameter_shortname": "Bend Time",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-33",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        800,
                        321,
                        190,
                        22
                    ],
                    "text": "prepend dial tone_bend_time"
                }
            },
            {
                "box": {
                    "id": "obj-34",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        20,
                        362,
                        100,
                        54
                    ],
                    "varname": "noise_dyn_filter",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Noise Dyn Filter",
                            "parameter_shortname": "Noise Dyn Filter",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-35",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        20,
                        426,
                        190,
                        22
                    ],
                    "text": "prepend dial noise_dyn_filter"
                }
            },
            {
                "box": {
                    "id": "obj-36",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        215,
                        362,
                        100,
                        54
                    ],
                    "varname": "noise_filter_resonance",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Resonance",
                            "parameter_shortname": "Resonance",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-37",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        215,
                        426,
                        190,
                        22
                    ],
                    "text": "prepend dial noise_filter_resonance"
                }
            },
            {
                "box": {
                    "id": "obj-38",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        410,
                        362,
                        100,
                        54
                    ],
                    "varname": "noise_decay",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Noise Decay",
                            "parameter_shortname": "Noise Decay",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-39",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        410,
                        426,
                        190,
                        22
                    ],
                    "text": "prepend dial noise_decay"
                }
            },
            {
                "box": {
                    "id": "obj-40",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        605,
                        362,
                        100,
                        54
                    ],
                    "varname": "click_level",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Click Level",
                            "parameter_shortname": "Click Level",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-41",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        605,
                        426,
                        190,
                        22
                    ],
                    "text": "prepend dial click_level"
                }
            },
            {
                "box": {
                    "id": "obj-42",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        800,
                        362,
                        100,
                        54
                    ],
                    "varname": "level",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Pad Level",
                            "parameter_shortname": "Pad Level",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-43",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        800,
                        426,
                        190,
                        22
                    ],
                    "text": "prepend dial level"
                }
            },
            {
                "box": {
                    "id": "obj-44",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        20,
                        467,
                        100,
                        54
                    ],
                    "varname": "pan",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Pan",
                            "parameter_shortname": "Pan",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-45",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        20,
                        531,
                        190,
                        22
                    ],
                    "text": "prepend dial pan"
                }
            },
            {
                "box": {
                    "id": "obj-46",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        215,
                        467,
                        100,
                        54
                    ],
                    "varname": "eq_freq",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "EQ Freq",
                            "parameter_shortname": "EQ Freq",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-47",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        215,
                        531,
                        190,
                        22
                    ],
                    "text": "prepend dial eq_freq"
                }
            },
            {
                "box": {
                    "id": "obj-48",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        410,
                        467,
                        100,
                        54
                    ],
                    "varname": "eq_gain",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "EQ Gain",
                            "parameter_shortname": "EQ Gain",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-49",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        410,
                        531,
                        190,
                        22
                    ],
                    "text": "prepend dial eq_gain"
                }
            },
            {
                "box": {
                    "id": "obj-50",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        605,
                        467,
                        100,
                        54
                    ],
                    "varname": "dist_amount",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Dist Amount",
                            "parameter_shortname": "Dist Amount",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-51",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        605,
                        531,
                        190,
                        22
                    ],
                    "text": "prepend dial dist_amount"
                }
            },
            {
                "box": {
                    "id": "obj-52",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        800,
                        467,
                        100,
                        54
                    ],
                    "varname": "delay_amount",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Delay Amount",
                            "parameter_shortname": "Delay Amount",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-53",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        800,
                        531,
                        190,
                        22
                    ],
                    "text": "prepend dial delay_amount"
                }
            },
            {
                "box": {
                    "id": "obj-54",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        20,
                        572,
                        100,
                        54
                    ],
                    "varname": "reverb_amount",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Reverb Amount",
                            "parameter_shortname": "Reverb Amount",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-55",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        20,
                        636,
                        190,
                        22
                    ],
                    "text": "prepend dial reverb_amount"
                }
            },
            {
                "box": {
                    "id": "obj-56",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        215,
                        572,
                        100,
                        54
                    ],
                    "varname": "delay_rate",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Delay Rate",
                            "parameter_shortname": "Delay Rate",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-57",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        215,
                        636,
                        190,
                        22
                    ],
                    "text": "prepend dial delay_rate"
                }
            },
            {
                "box": {
                    "id": "obj-58",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        410,
                        572,
                        100,
                        54
                    ],
                    "varname": "delay_feedback",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Delay Feedback",
                            "parameter_shortname": "Delay Feedback",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-59",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        410,
                        636,
                        190,
                        22
                    ],
                    "text": "prepend dial delay_feedback"
                }
            },
            {
                "box": {
                    "id": "obj-60",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "patching_rect": [
                        605,
                        572,
                        100,
                        54
                    ],
                    "varname": "reverb_color",
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Reverb Color",
                            "parameter_shortname": "Reverb Color",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-61",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        605,
                        636,
                        190,
                        22
                    ],
                    "text": "prepend dial reverb_color"
                }
            },
            {
                "box": {
                    "id": "obj-62",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "varname": "read_status",
                    "text": "Nord read 0/21",
                    "patching_rect": [
                        820,
                        120,
                        171,
                        20
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        126,
                        72,
                        210,
                        18
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-63",
                    "maxclass": "live.text",
                    "mode": 0,
                    "text": "Randomize",
                    "varname": "randomize_voice",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        820,
                        153,
                        94,
                        22
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        572,
                        72,
                        94,
                        20
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_enum": [
                                "off",
                                "on"
                            ],
                            "parameter_invisible": 2,
                            "parameter_mmax": 1,
                            "parameter_longname": "Randomize Voice",
                            "parameter_shortname": "Randomize Voice",
                            "parameter_type": 2
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-64",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "text": "randomize",
                    "patching_rect": [
                        820,
                        188,
                        78,
                        22
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-65",
                    "maxclass": "live.text",
                    "mode": 0,
                    "text": "Commands",
                    "varname": "command_help",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        820,
                        223,
                        85,
                        22
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        479,
                        72,
                        85,
                        20
                    ],
                    "hint": "Show parameter names, ranges, and example messages in the Max Console.",
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_enum": [
                                "off",
                                "on"
                            ],
                            "parameter_invisible": 2,
                            "parameter_mmax": 1,
                            "parameter_longname": "Remote Commands",
                            "parameter_shortname": "Commands",
                            "parameter_type": 2
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-66",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "text": "commands",
                    "patching_rect": [
                        921,
                        223,
                        78,
                        22
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-67",
                    "varname": "editor_section_noise",
                    "patching_rect": [
                        14,
                        1024,
                        128,
                        20
                    ],
                    "maxclass": "comment",
                    "text": "Noise",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "fontsize": 12
                }
            },
            {
                "box": {
                    "id": "obj-68",
                    "varname": "editor_noise_filter_freq",
                    "patching_rect": [
                        14,
                        1046,
                        124,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Noise Filter Freq",
                            "parameter_shortname": "Filter Freq",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-69",
                    "varname": "editor_noise_filter_resonance",
                    "patching_rect": [
                        282,
                        1046,
                        124,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Resonance",
                            "parameter_shortname": "Resonance",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-70",
                    "varname": "editor_noise_dyn_filter",
                    "patching_rect": [
                        14,
                        1095,
                        124,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Noise Dyn Filter",
                            "parameter_shortname": "Noise Dynamics",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-71",
                    "varname": "editor_noise_decay",
                    "patching_rect": [
                        148,
                        1095,
                        124,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Noise Decay",
                            "parameter_shortname": "Noise Decay",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-72",
                    "varname": "editor_noise_level",
                    "patching_rect": [
                        282,
                        1095,
                        124,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Noise Level",
                            "parameter_shortname": "Noise Level",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-73",
                    "varname": "editor_section_click",
                    "patching_rect": [
                        418,
                        1024,
                        128,
                        20
                    ],
                    "maxclass": "comment",
                    "text": "Click",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "fontsize": 12
                }
            },
            {
                "box": {
                    "id": "obj-74",
                    "varname": "editor_click_level",
                    "patching_rect": [
                        418,
                        1046,
                        117,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Click Level",
                            "parameter_shortname": "Click Level",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-75",
                    "varname": "editor_section_voice_sends",
                    "patching_rect": [
                        547,
                        1024,
                        128,
                        20
                    ],
                    "maxclass": "comment",
                    "text": "Voice Sends",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "fontsize": 12
                }
            },
            {
                "box": {
                    "id": "obj-76",
                    "varname": "editor_delay_amount",
                    "patching_rect": [
                        547,
                        1046,
                        117,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Delay Amount",
                            "parameter_shortname": "Delay Send",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-77",
                    "varname": "editor_reverb_amount",
                    "patching_rect": [
                        547,
                        1095,
                        117,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Reverb Amount",
                            "parameter_shortname": "Reverb Send",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-78",
                    "varname": "editor_section_tone",
                    "patching_rect": [
                        14,
                        1148,
                        128,
                        20
                    ],
                    "maxclass": "comment",
                    "text": "Tone",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "fontsize": 12
                }
            },
            {
                "box": {
                    "id": "obj-79",
                    "varname": "editor_tone_freq",
                    "patching_rect": [
                        14,
                        1170,
                        124,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Tone Freq",
                            "parameter_shortname": "Tone Freq",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-80",
                    "varname": "editor_tone_pitch",
                    "patching_rect": [
                        148,
                        1170,
                        124,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Tone Pitch",
                            "parameter_shortname": "Tone Pitch",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127.5,
                            "parameter_steps": 256,
                            "parameter_type": 0
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-81",
                    "varname": "editor_tone_decay",
                    "patching_rect": [
                        282,
                        1170,
                        124,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Tone Decay",
                            "parameter_shortname": "Tone Decay",
                            "parameter_mmin": 0,
                            "parameter_mmax": 50,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-82",
                    "varname": "editor_tone_dyn_filter",
                    "patching_rect": [
                        14,
                        1219,
                        124,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Tone Dyn Filter",
                            "parameter_shortname": "Tone Dynamics",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-83",
                    "varname": "editor_tone_bend_amount",
                    "patching_rect": [
                        148,
                        1219,
                        124,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Bend Amount",
                            "parameter_shortname": "Bend Amount",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-84",
                    "varname": "editor_tone_bend_time",
                    "patching_rect": [
                        282,
                        1219,
                        124,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Bend Time",
                            "parameter_shortname": "Bend Time",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-85",
                    "varname": "editor_section_mix",
                    "patching_rect": [
                        418,
                        1148,
                        128,
                        20
                    ],
                    "maxclass": "comment",
                    "text": "Mix",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "fontsize": 12
                }
            },
            {
                "box": {
                    "id": "obj-86",
                    "varname": "editor_tone_level",
                    "patching_rect": [
                        418,
                        1170,
                        117,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Tone Level",
                            "parameter_shortname": "Tone Level",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-87",
                    "varname": "editor_level",
                    "patching_rect": [
                        547,
                        1170,
                        117,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Pad Level",
                            "parameter_shortname": "Pad Level",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-88",
                    "varname": "editor_pan",
                    "patching_rect": [
                        418,
                        1219,
                        117,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Pan",
                            "parameter_shortname": "Pan",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-89",
                    "varname": "editor_section_eq_and_distortion",
                    "patching_rect": [
                        14,
                        1272,
                        128,
                        20
                    ],
                    "maxclass": "comment",
                    "text": "EQ and Distortion",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "fontsize": 12
                }
            },
            {
                "box": {
                    "id": "obj-90",
                    "varname": "editor_eq_freq",
                    "patching_rect": [
                        14,
                        1294,
                        100,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor EQ Freq",
                            "parameter_shortname": "EQ Freq",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-91",
                    "varname": "editor_eq_gain",
                    "patching_rect": [
                        124,
                        1294,
                        100,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor EQ Gain",
                            "parameter_shortname": "EQ Gain",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-92",
                    "varname": "editor_dist_amount",
                    "patching_rect": [
                        234,
                        1294,
                        100,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Dist Amount",
                            "parameter_shortname": "Dist Amount",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-93",
                    "varname": "editor_section_kit_fx",
                    "patching_rect": [
                        348,
                        1272,
                        128,
                        20
                    ],
                    "maxclass": "comment",
                    "text": "Kit FX",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "fontsize": 12
                }
            },
            {
                "box": {
                    "id": "obj-94",
                    "varname": "editor_delay_rate",
                    "patching_rect": [
                        348,
                        1294,
                        99,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Delay Rate",
                            "parameter_shortname": "Delay Rate",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-95",
                    "varname": "editor_delay_feedback",
                    "patching_rect": [
                        456,
                        1294,
                        99,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Delay Feedback",
                            "parameter_shortname": "Delay Feedback",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-96",
                    "varname": "editor_reverb_color",
                    "patching_rect": [
                        564,
                        1294,
                        100,
                        40
                    ],
                    "maxclass": "live.slider",
                    "orientation": 1,
                    "relative": 1,
                    "showname": 1,
                    "shownumber": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Reverb Color",
                            "parameter_shortname": "Reverb Color",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
                            "parameter_type": 1
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "obj-97",
                    "varname": "editor_voice",
                    "patching_rect": [
                        87,
                        982,
                        229,
                        24
                    ],
                    "maxclass": "live.tab",
                    "multiline": 0,
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "",
                        "float"
                    ],
                    "parameter_enable": 1,
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Editor Voice",
                            "parameter_shortname": "Voice",
                            "parameter_enum": [
                                "1",
                                "2",
                                "3",
                                "4",
                                "5",
                                "6"
                            ],
                            "parameter_mmin": 0,
                            "parameter_mmax": 5,
                            "parameter_type": 2
                        }
                    }
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "source": [
                        "obj-2",
                        0
                    ],
                    "destination": [
                        "obj-6",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-6",
                        0
                    ],
                    "destination": [
                        "obj-7",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-7",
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
                        "obj-3",
                        0
                    ],
                    "destination": [
                        "obj-8",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-4",
                        0
                    ],
                    "destination": [
                        "obj-9",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-5",
                        0
                    ],
                    "destination": [
                        "obj-10",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-8",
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
                        "obj-9",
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
                        "obj-10",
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
                        "obj-11",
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
                        "obj-12",
                        0
                    ],
                    "destination": [
                        "obj-13",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-13",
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
                        "obj-14",
                        0
                    ],
                    "destination": [
                        "obj-15",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-14",
                        1
                    ],
                    "destination": [
                        "obj-15",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-14",
                        2
                    ],
                    "destination": [
                        "obj-15",
                        2
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-16",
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
                        "obj-18",
                        0
                    ],
                    "destination": [
                        "obj-20",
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
                        "obj-14",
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
                        "obj-22",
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
                        "obj-14",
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
                        "obj-14",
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
                        "obj-27",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-27",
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
                        "obj-28",
                        0
                    ],
                    "destination": [
                        "obj-29",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-29",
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
                        "obj-30",
                        0
                    ],
                    "destination": [
                        "obj-31",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-31",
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
                        "obj-32",
                        0
                    ],
                    "destination": [
                        "obj-33",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-33",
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
                        "obj-34",
                        0
                    ],
                    "destination": [
                        "obj-35",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-35",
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
                        "obj-36",
                        0
                    ],
                    "destination": [
                        "obj-37",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-37",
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
                        "obj-38",
                        0
                    ],
                    "destination": [
                        "obj-39",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-39",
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
                        "obj-40",
                        0
                    ],
                    "destination": [
                        "obj-41",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-41",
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
                        "obj-42",
                        0
                    ],
                    "destination": [
                        "obj-43",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-43",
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
                        "obj-44",
                        0
                    ],
                    "destination": [
                        "obj-45",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-45",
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
                        "obj-46",
                        0
                    ],
                    "destination": [
                        "obj-47",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-47",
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
                        "obj-48",
                        0
                    ],
                    "destination": [
                        "obj-49",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-49",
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
                        "obj-50",
                        0
                    ],
                    "destination": [
                        "obj-51",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-51",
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
                        "obj-52",
                        0
                    ],
                    "destination": [
                        "obj-53",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-53",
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
                        "obj-54",
                        0
                    ],
                    "destination": [
                        "obj-55",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-55",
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
                        "obj-56",
                        0
                    ],
                    "destination": [
                        "obj-57",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-57",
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
                        "obj-58",
                        0
                    ],
                    "destination": [
                        "obj-59",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-59",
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
                        "obj-60",
                        0
                    ],
                    "destination": [
                        "obj-61",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-61",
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
                        "obj-63",
                        0
                    ],
                    "destination": [
                        "obj-64",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-64",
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
                        "obj-65",
                        0
                    ],
                    "destination": [
                        "obj-66",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-66",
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
                        "obj-68",
                        0
                    ],
                    "destination": [
                        "obj-10",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-69",
                        0
                    ],
                    "destination": [
                        "obj-37",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-70",
                        0
                    ],
                    "destination": [
                        "obj-35",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-71",
                        0
                    ],
                    "destination": [
                        "obj-39",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-72",
                        0
                    ],
                    "destination": [
                        "obj-9",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-74",
                        0
                    ],
                    "destination": [
                        "obj-41",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-76",
                        0
                    ],
                    "destination": [
                        "obj-53",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-77",
                        0
                    ],
                    "destination": [
                        "obj-55",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-79",
                        0
                    ],
                    "destination": [
                        "obj-27",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-80",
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
                        "obj-81",
                        0
                    ],
                    "destination": [
                        "obj-8",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-82",
                        0
                    ],
                    "destination": [
                        "obj-29",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-83",
                        0
                    ],
                    "destination": [
                        "obj-31",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-84",
                        0
                    ],
                    "destination": [
                        "obj-33",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-86",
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
                        "obj-87",
                        0
                    ],
                    "destination": [
                        "obj-43",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-88",
                        0
                    ],
                    "destination": [
                        "obj-45",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-90",
                        0
                    ],
                    "destination": [
                        "obj-47",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-91",
                        0
                    ],
                    "destination": [
                        "obj-49",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-92",
                        0
                    ],
                    "destination": [
                        "obj-51",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-94",
                        0
                    ],
                    "destination": [
                        "obj-57",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-95",
                        0
                    ],
                    "destination": [
                        "obj-59",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-96",
                        0
                    ],
                    "destination": [
                        "obj-61",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-97",
                        0
                    ],
                    "destination": [
                        "obj-6",
                        0
                    ]
                }
            }
        ],
        "autosave": 0
    }
}
