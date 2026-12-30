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
            650,
            520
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
                    ]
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
                        116,
                        17,
                        100,
                        54
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Tone Decay",
                            "parameter_shortname": "Tone Decay",
                            "parameter_mmin": 0,
                            "parameter_mmax": 127,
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
                        222,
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
                        222,
                        17,
                        100,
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
                        328,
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
                        328,
                        17,
                        100,
                        54
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "Noise Filter Freq",
                            "parameter_shortname": "Noise Filter Freq",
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
                    "comment": "pad <1–6>, param <pad> <name> <0–127>, port <device>",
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
                    "numinlets": 0,
                    "numoutlets": 1,
                    "patching_rect": [
                        490,
                        170,
                        64,
                        22
                    ],
                    "text": "loadbang",
                    "outlettype": [
                        "bang"
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-13",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        490,
                        206,
                        42,
                        22
                    ],
                    "text": "init",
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
                    "numoutlets": 7,
                    "patching_rect": [
                        116,
                        244,
                        330,
                        172
                    ],
                    "outlettype": [
                        "",
                        "",
                        "",
                        "",
                        "",
                        "",
                        ""
                    ],
                    "code": "inlets = 1;\noutlets = 7;\n\nconst defaultPort = \"Steinberg UR44-1\";\nconst padChannels = [5, 6, 7, 8, 9, 10];\nconst parameters = new Map([\n    [\"tone_decay\", { cc: 50, displayOutlet: 4, initialValue: 64 }],\n    [\"noise_level\", { cc: 18, displayOutlet: 5, initialValue: 0 }],\n    [\"noise_filter_freq\", { cc: 14, displayOutlet: 6, initialValue: 64 }]\n]);\nconst padValues = padChannels.map(() => new Map(\n    Array.from(parameters, ([name, parameter]) => [name, parameter.initialValue])\n));\nlet selectedPad = 1;\nlet portConfigured = false;\n\nfunction init() {\n    if (!portConfigured) port(defaultPort);\n    pad(selectedPad);\n}\n\nfunction port(...nameParts) {\n    const name = nameParts.join(\" \").trim();\n    if (!name) {\n        error(\"nord.remote: send port followed by a MIDI output name.\\n\");\n        return;\n    }\n    portConfigured = true;\n    outlet(0, \"port\", name);\n}\n\nfunction pad(number) {\n    if (!validPad(number)) return;\n\n    selectedPad = number;\n    outlet(3, \"set\", number - 1);\n    for (const [name, parameter] of parameters) {\n        outlet(parameter.displayOutlet, \"set\", padValues[number - 1].get(name));\n    }\n}\n\nfunction dial(name, value) {\n    param(selectedPad, name, value);\n}\n\nfunction param(number, name, value) {\n    if (!validPad(number)) return;\n\n    const parameter = parameters.get(name);\n    if (!parameter || !Number.isInteger(value) || value < 0 || value > 127) {\n        error(\"nord.remote: use tone_decay, noise_level, or noise_filter_freq and an integer from 0 to 127.\\n\");\n        return;\n    }\n\n    padValues[number - 1].set(name, value);\n    if (number === selectedPad) outlet(parameter.displayOutlet, \"set\", value);\n\n    // Set ctlout's channel and controller before the value triggers the send.\n    outlet(2, padChannels[number - 1]);\n    outlet(1, parameter.cc);\n    outlet(0, value);\n}\n\nfunction validPad(number) {\n    if (Number.isInteger(number) && number >= 1 && number <= padChannels.length) return true;\n\n    error(\"nord.remote: pad number must be an integer from 1 to 6.\\n\");\n    return false;\n}\nvalidPad.local = 1;\n",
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
                        453,
                        113,
                        22
                    ],
                    "text": "ctlout",
                    "outlettype": []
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
                        "obj-14",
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
                        "obj-14",
                        4
                    ],
                    "destination": [
                        "obj-3",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-14",
                        5
                    ],
                    "destination": [
                        "obj-4",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-14",
                        6
                    ],
                    "destination": [
                        "obj-5",
                        0
                    ]
                }
            }
        ],
        "autosave": 0
    }
}
