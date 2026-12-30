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
        "rect": [ 34.0, 77.0, 1306.0, 921.0 ],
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
                        "rect": [ 34.0, 103.0, 1306.0, 895.0 ],
                        "openinpresentation": 1,
                        "showontab": 2,
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-109",
                                    "maxclass": "bpatcher",
                                    "patching_rect": [
                                        20,
                                        191,
                                        688,
                                        476
                                    ],
                                    "args": [],
                                    "bgmode": 0,
                                    "border": 1,
                                    "clickthrough": 0,
                                    "enablehscroll": 0,
                                    "enablevscroll": 0,
                                    "lockeddragscroll": 0,
                                    "lockedsize": 0,
                                    "name": "Patcher:/../../library/nord.editor.maxpat",
                                    "numinlets": 2,
                                    "numoutlets": 4,
                                    "offset": [
                                        0,
                                        0
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        20,
                                        191,
                                        688,
                                        476
                                    ],
                                    "varname": "nord_editor",
                                    "viewvisibility": 1,
                                    "outlettype": [
                                        "",
                                        "int",
                                        "",
                                        "int"
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-111",
                                    "maxclass": "message",
                                    "patching_rect": [
                                        180,
                                        157,
                                        94,
                                        22
                                    ],
                                    "text": "loadkit A01",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        180,
                                        157,
                                        94,
                                        22
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-112",
                                    "maxclass": "message",
                                    "patching_rect": [
                                        282,
                                        157,
                                        94,
                                        22
                                    ],
                                    "text": "loadkit A02",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        282,
                                        157,
                                        94,
                                        22
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-113",
                                    "maxclass": "message",
                                    "patching_rect": [
                                        384,
                                        157,
                                        120,
                                        22
                                    ],
                                    "text": "capture \"My Kit\"",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        384,
                                        157,
                                        120,
                                        22
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-107",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "ignoreclick": 1,
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        1320,
                                        655,
                                        52,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        772,
                                        180,
                                        52,
                                        22
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-108",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        1378,
                                        656,
                                        149,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        830,
                                        181,
                                        149,
                                        20
                                    ],
                                    "text": "Program Change"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-103",
                                    "maxclass": "live.text",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        1110,
                                        856,
                                        124,
                                        22
                                    ],
                                    "mode": 0,
                                    "text": "Open Kit Dump",
                                    "varname": "open_nord_kit_dump",
                                    "parameter_enable": 1,
                                    "presentation": 1,
                                    "presentation_rect": [
                                        772,
                                        698,
                                        124,
                                        22
                                    ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_enum": [
                                                "off",
                                                "on"
                                            ],
                                            "parameter_invisible": 2,
                                            "parameter_mmax": 1,
                                            "parameter_longname": "Open Kit Dump",
                                            "parameter_shortname": "Open Kit Dump",
                                            "parameter_type": 2
                                        }
                                    }
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-104",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        1244,
                                        856,
                                        79,
                                        22
                                    ],
                                    "text": "opendialog"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-105",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1334,
                                        856,
                                        120,
                                        22
                                    ],
                                    "text": "prepend open_dump"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-100",
                                    "maxclass": "live.text",
                                    "mode": 0,
                                    "text": "Read from Nord",
                                    "varname": "arm_nord_kit_read",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "parameter_enable": 1,
                                    "patching_rect": [
                                        1110,
                                        599,
                                        127,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        897,
                                        641,
                                        127,
                                        22
                                    ],
                                    "hint": "Prepare Max to receive the next kit dump from the Nord.",
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_enum": [
                                                "off",
                                                "on"
                                            ],
                                            "parameter_invisible": 2,
                                            "parameter_mmax": 1,
                                            "parameter_longname": "Read from Nord",
                                            "parameter_shortname": "Read from Nord",
                                            "parameter_type": 2
                                        }
                                    }
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-101",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "text": "arm",
                                    "patching_rect": [
                                        1250,
                                        599,
                                        43,
                                        22
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-102",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "text": "Ready to capture a Nord kit dump",
                                    "patching_rect": [
                                        1110,
                                        827,
                                        270,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        772,
                                        671,
                                        270,
                                        20
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-96",
                                    "maxclass": "live.text",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        20,
                                        157,
                                        145,
                                        22
                                    ],
                                    "varname": "open_remote_automation_examples",
                                    "parameter_enable": 1,
                                    "presentation": 1,
                                    "presentation_rect": [
                                        20,
                                        157,
                                        145,
                                        22
                                    ],
                                    "mode": 0,
                                    "text": "Automation Examples",
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_longname": "Automation Examples",
                                            "parameter_shortname": "Automation Examples",
                                            "parameter_enum": [
                                                "off",
                                                "on"
                                            ],
                                            "parameter_invisible": 2,
                                            "parameter_mmax": 1,
                                            "parameter_type": 2
                                        }
                                    }
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-97",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        552,
                                        152,
                                        49,
                                        22
                                    ],
                                    "text": "open"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-98",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        612,
                                        152,
                                        62,
                                        22
                                    ],
                                    "text": "pcontrol"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-99",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1060,
                                        37,
                                        143,
                                        22
                                    ],
                                    "text": "p automation-examples",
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
                                            108,
                                            145,
                                            741,
                                            713
                                        ],
                                        "openinpresentation": 1,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "outlettype": [],
                                                    "patching_rect": [
                                                        20,
                                                        14,
                                                        240,
                                                        20
                                                    ],
                                                    "text": "Build a parameter message",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        20,
                                                        14,
                                                        240,
                                                        20
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-2",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "outlettype": [],
                                                    "patching_rect": [
                                                        20,
                                                        46,
                                                        63,
                                                        20
                                                    ],
                                                    "text": "Pad",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        20,
                                                        46,
                                                        63,
                                                        20
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "outlettype": [],
                                                    "patching_rect": [
                                                        105,
                                                        46,
                                                        270,
                                                        20
                                                    ],
                                                    "text": "Parameter",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        105,
                                                        46,
                                                        270,
                                                        20
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "outlettype": [],
                                                    "patching_rect": [
                                                        390,
                                                        46,
                                                        72,
                                                        20
                                                    ],
                                                    "text": "Value",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        390,
                                                        46,
                                                        72,
                                                        20
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "live.numbox",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "",
                                                        "float"
                                                    ],
                                                    "patching_rect": [
                                                        20,
                                                        69,
                                                        65,
                                                        17
                                                    ],
                                                    "varname": "example_pad",
                                                    "parameter_enable": 1,
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        20,
                                                        69,
                                                        65,
                                                        17
                                                    ],
                                                    "saved_attribute_attributes": {
                                                        "valueof": {
                                                            "parameter_longname": "Example Pad",
                                                            "parameter_shortname": "Example Pad",
                                                            "parameter_mmin": 1,
                                                            "parameter_mmax": 6,
                                                            "parameter_type": 1
                                                        }
                                                    }
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-6",
                                                    "maxclass": "live.menu",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [
                                                        "",
                                                        "",
                                                        "float"
                                                    ],
                                                    "patching_rect": [
                                                        105,
                                                        67,
                                                        270,
                                                        22
                                                    ],
                                                    "varname": "example_parameter",
                                                    "parameter_enable": 1,
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        105,
                                                        67,
                                                        270,
                                                        22
                                                    ],
                                                    "saved_attribute_attributes": {
                                                        "valueof": {
                                                            "parameter_longname": "Example Parameter",
                                                            "parameter_shortname": "Example Parameter",
                                                            "parameter_mmin": 0,
                                                            "parameter_mmax": 23,
                                                            "parameter_type": 2,
                                                            "parameter_enum": [
                                                                "tone_decay",
                                                                "noise_level",
                                                                "noise_filter_freq",
                                                                "tone_pitch",
                                                                "noise_filter_type",
                                                                "tone_level",
                                                                "tone_freq",
                                                                "tone_dyn_filter",
                                                                "tone_bend_amount",
                                                                "tone_bend_time",
                                                                "noise_dyn_filter",
                                                                "noise_filter_resonance",
                                                                "noise_decay",
                                                                "click_level",
                                                                "level",
                                                                "pan",
                                                                "eq_freq",
                                                                "eq_gain",
                                                                "dist_amount",
                                                                "delay_amount",
                                                                "reverb_amount",
                                                                "Kit / delay_rate",
                                                                "Kit / delay_feedback",
                                                                "Kit / reverb_color"
                                                            ]
                                                        }
                                                    }
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "live.numbox",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "",
                                                        "float"
                                                    ],
                                                    "patching_rect": [
                                                        390,
                                                        69,
                                                        72,
                                                        17
                                                    ],
                                                    "varname": "example_value",
                                                    "parameter_enable": 1,
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        390,
                                                        69,
                                                        72,
                                                        17
                                                    ],
                                                    "saved_attribute_attributes": {
                                                        "valueof": {
                                                            "parameter_longname": "Example Value",
                                                            "parameter_shortname": "Example Value",
                                                            "parameter_mmin": 0,
                                                            "parameter_mmax": 127.5,
                                                            "parameter_type": 0
                                                        }
                                                    }
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-8",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "outlettype": [],
                                                    "patching_rect": [
                                                        20,
                                                        141,
                                                        604,
                                                        20
                                                    ],
                                                    "text": "Click the message to send it to the demo’s pad or Kit FX panel.",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        20,
                                                        106,
                                                        604,
                                                        20
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-9",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        20,
                                                        169,
                                                        264,
                                                        22
                                                    ],
                                                    "text": "param 2 tone_decay 64",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        20,
                                                        133,
                                                        264,
                                                        22
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-10",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        300,
                                                        169,
                                                        172,
                                                        22
                                                    ],
                                                    "text": "kit delay_feedback 32",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        300,
                                                        133,
                                                        172,
                                                        22
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-11",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "outlettype": [],
                                                    "patching_rect": [
                                                        20,
                                                        213,
                                                        180,
                                                        20
                                                    ],
                                                    "text": "Voice commands",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        20,
                                                        182,
                                                        180,
                                                        20
                                                    ]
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
                                                        20,
                                                        238,
                                                        54,
                                                        22
                                                    ],
                                                    "text": "pad 2",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        20,
                                                        210,
                                                        54,
                                                        22
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-13",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        84,
                                                        238,
                                                        54,
                                                        22
                                                    ],
                                                    "text": "pad 5",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        84,
                                                        210,
                                                        54,
                                                        22
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-14",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        148,
                                                        238,
                                                        82,
                                                        22
                                                    ],
                                                    "text": "randomize",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        148,
                                                        210,
                                                        82,
                                                        22
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-15",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        240,
                                                        238,
                                                        83,
                                                        22
                                                    ],
                                                    "text": "commands",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        240,
                                                        210,
                                                        83,
                                                        22
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-16",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        334,
                                                        238,
                                                        99,
                                                        22
                                                    ],
                                                    "text": "midi 6 50 80",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        334,
                                                        210,
                                                        99,
                                                        22
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-17",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        444,
                                                        238,
                                                        176,
                                                        22
                                                    ],
                                                    "text": "port \"Steinberg UR44-1\"",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        444,
                                                        210,
                                                        176,
                                                        22
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-18",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "outlettype": [],
                                                    "patching_rect": [
                                                        20,
                                                        268,
                                                        625,
                                                        20
                                                    ],
                                                    "text": "Use pad 2, then midi 6 50 80 to test silent readback in the editor.",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        20,
                                                        237,
                                                        625,
                                                        20
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-24",
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        650,
                                                        214,
                                                        30,
                                                        30
                                                    ],
                                                    "index": 1,
                                                    "comment": "Host port and MIDI readback"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-25",
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "outlettype": [],
                                                    "patching_rect": [
                                                        20,
                                                        603,
                                                        30,
                                                        30
                                                    ],
                                                    "index": 1,
                                                    "comment": "Explicit automation messages"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-26",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        20,
                                                        409,
                                                        96,
                                                        20
                                                    ],
                                                    "text": "Filter LFO",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        20,
                                                        272,
                                                        96,
                                                        20
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-27",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        118,
                                                        409,
                                                        281,
                                                        20
                                                    ],
                                                    "text": "Pad 2 · Noise Filter Frequency",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        118,
                                                        272,
                                                        281,
                                                        20
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-28",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        48,
                                                        435,
                                                        54,
                                                        20
                                                    ],
                                                    "text": "Run",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        48,
                                                        302,
                                                        54,
                                                        20
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-29",
                                                    "maxclass": "live.toggle",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "patching_rect": [
                                                        20,
                                                        434,
                                                        21,
                                                        21
                                                    ],
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "varname": "filter_lfo_run",
                                                    "parameter_enable": 1,
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        20,
                                                        301,
                                                        21,
                                                        21
                                                    ],
                                                    "saved_attribute_attributes": {
                                                        "valueof": {
                                                            "parameter_longname": "Filter LFO Run",
                                                            "parameter_shortname": "Run",
                                                            "parameter_mmin": 0,
                                                            "parameter_mmax": 1,
                                                            "parameter_enum": [
                                                                "off",
                                                                "on"
                                                            ],
                                                            "parameter_type": 2,
                                                            "parameter_initial_enable": 1,
                                                            "parameter_initial": [
                                                                0
                                                            ]
                                                        }
                                                    }
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-30",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        115,
                                                        434,
                                                        73,
                                                        20
                                                    ],
                                                    "text": "Rate (Hz)",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        20,
                                                        329,
                                                        73,
                                                        20
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-31",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        207,
                                                        434,
                                                        70,
                                                        20
                                                    ],
                                                    "text": "Center",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        112,
                                                        329,
                                                        70,
                                                        20
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-32",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        298,
                                                        434,
                                                        70,
                                                        20
                                                    ],
                                                    "text": "Depth",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        203,
                                                        329,
                                                        70,
                                                        20
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-33",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        389,
                                                        434,
                                                        129,
                                                        20
                                                    ],
                                                    "text": "Shape",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        294,
                                                        329,
                                                        129,
                                                        20
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-34",
                                                    "maxclass": "live.numbox",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "patching_rect": [
                                                        115,
                                                        459,
                                                        74,
                                                        17
                                                    ],
                                                    "outlettype": [
                                                        "",
                                                        "float"
                                                    ],
                                                    "varname": "filter_lfo_rate",
                                                    "parameter_enable": 1,
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        20,
                                                        354,
                                                        74,
                                                        17
                                                    ],
                                                    "saved_attribute_attributes": {
                                                        "valueof": {
                                                            "parameter_longname": "Filter LFO Rate",
                                                            "parameter_shortname": "Rate",
                                                            "parameter_mmin": 0.05,
                                                            "parameter_mmax": 10,
                                                            "parameter_type": 0,
                                                            "parameter_initial_enable": 1,
                                                            "parameter_initial": [
                                                                0.5
                                                            ]
                                                        }
                                                    }
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-35",
                                                    "maxclass": "live.numbox",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "patching_rect": [
                                                        207,
                                                        459,
                                                        74,
                                                        17
                                                    ],
                                                    "outlettype": [
                                                        "",
                                                        "float"
                                                    ],
                                                    "varname": "filter_lfo_center",
                                                    "parameter_enable": 1,
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        112,
                                                        354,
                                                        74,
                                                        17
                                                    ],
                                                    "saved_attribute_attributes": {
                                                        "valueof": {
                                                            "parameter_longname": "Filter LFO Center",
                                                            "parameter_shortname": "Center",
                                                            "parameter_mmin": 0,
                                                            "parameter_mmax": 127,
                                                            "parameter_type": 1,
                                                            "parameter_initial_enable": 1,
                                                            "parameter_initial": [
                                                                64
                                                            ]
                                                        }
                                                    }
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-36",
                                                    "maxclass": "live.numbox",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "patching_rect": [
                                                        298,
                                                        459,
                                                        74,
                                                        17
                                                    ],
                                                    "outlettype": [
                                                        "",
                                                        "float"
                                                    ],
                                                    "varname": "filter_lfo_depth",
                                                    "parameter_enable": 1,
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        203,
                                                        354,
                                                        74,
                                                        17
                                                    ],
                                                    "saved_attribute_attributes": {
                                                        "valueof": {
                                                            "parameter_longname": "Filter LFO Depth",
                                                            "parameter_shortname": "Depth",
                                                            "parameter_mmin": 0,
                                                            "parameter_mmax": 127,
                                                            "parameter_type": 1,
                                                            "parameter_initial_enable": 1,
                                                            "parameter_initial": [
                                                                35
                                                            ]
                                                        }
                                                    }
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-37",
                                                    "maxclass": "live.menu",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "patching_rect": [
                                                        389,
                                                        457,
                                                        147,
                                                        22
                                                    ],
                                                    "outlettype": [
                                                        "",
                                                        "",
                                                        "float"
                                                    ],
                                                    "varname": "filter_lfo_shape",
                                                    "parameter_enable": 1,
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        294,
                                                        352,
                                                        147,
                                                        22
                                                    ],
                                                    "saved_attribute_attributes": {
                                                        "valueof": {
                                                            "parameter_longname": "Filter LFO Shape",
                                                            "parameter_shortname": "Shape",
                                                            "parameter_mmin": 0,
                                                            "parameter_mmax": 1,
                                                            "parameter_enum": [
                                                                "Sine",
                                                                "Stepped Random"
                                                            ],
                                                            "parameter_type": 2,
                                                            "parameter_initial_enable": 1,
                                                            "parameter_initial": [
                                                                0
                                                            ]
                                                        }
                                                    }
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-38",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        333,
                                                        539,
                                                        164,
                                                        22
                                                    ],
                                                    "text": "param 2 noise_filter_freq",
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        20,
                                                        385,
                                                        164,
                                                        22
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-39",
                                                    "maxclass": "number",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "patching_rect": [
                                                        505,
                                                        539,
                                                        59,
                                                        22
                                                    ],
                                                    "outlettype": [
                                                        "",
                                                        "bang"
                                                    ],
                                                    "ignoreclick": 1,
                                                    "parameter_enable": 0,
                                                    "presentation": 1,
                                                    "presentation_rect": [
                                                        195,
                                                        384,
                                                        59,
                                                        22
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-48",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "patching_rect": [
                                                        20,
                                                        539,
                                                        185,
                                                        22
                                                    ],
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "text": "param 2 noise_filter_freq $1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-23",
                                                    "maxclass": "newobj",
                                                    "patching_rect": [
                                                        20,
                                                        105,
                                                        143,
                                                        22
                                                    ],
                                                    "numinlets": 3,
                                                    "numoutlets": 2,
                                                    "outlettype": [
                                                        "",
                                                        ""
                                                    ],
                                                    "text": "p parameter-message",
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
                                                            110,
                                                            145,
                                                            725,
                                                            495
                                                        ],
                                                        "boxes": [
                                                            {
                                                                "box": {
                                                                    "id": "obj-1",
                                                                    "maxclass": "inlet",
                                                                    "patching_rect": [
                                                                        22,
                                                                        32,
                                                                        30,
                                                                        30
                                                                    ],
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "index": 1,
                                                                    "comment": "Pad"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-2",
                                                                    "maxclass": "inlet",
                                                                    "patching_rect": [
                                                                        194,
                                                                        32,
                                                                        30,
                                                                        30
                                                                    ],
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "index": 2,
                                                                    "comment": "Parameter menu index"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-3",
                                                                    "maxclass": "inlet",
                                                                    "patching_rect": [
                                                                        470,
                                                                        32,
                                                                        30,
                                                                        30
                                                                    ],
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "index": 3,
                                                                    "comment": "Parameter value"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-4",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        194,
                                                                        83,
                                                                        100,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 4,
                                                                    "outlettype": [
                                                                        "",
                                                                        "",
                                                                        "",
                                                                        ""
                                                                    ],
                                                                    "text": "coll @embed 1",
                                                                    "saved_object_attributes": {
                                                                        "embed": 1
                                                                    },
                                                                    "coll_data": {
                                                                        "count": 24,
                                                                        "data": [
                                                                            {
                                                                                "key": 0,
                                                                                "value": [
                                                                                    1,
                                                                                    "tone_decay",
                                                                                    64,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 1,
                                                                                "value": [
                                                                                    1,
                                                                                    "noise_level",
                                                                                    0,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 2,
                                                                                "value": [
                                                                                    1,
                                                                                    "noise_filter_freq",
                                                                                    64,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 3,
                                                                                "value": [
                                                                                    1,
                                                                                    "tone_pitch",
                                                                                    60,
                                                                                    127.5,
                                                                                    0.5
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 4,
                                                                                "value": [
                                                                                    1,
                                                                                    "noise_filter_type",
                                                                                    0,
                                                                                    6,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 5,
                                                                                "value": [
                                                                                    1,
                                                                                    "tone_level",
                                                                                    64,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 6,
                                                                                "value": [
                                                                                    1,
                                                                                    "tone_freq",
                                                                                    64,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 7,
                                                                                "value": [
                                                                                    1,
                                                                                    "tone_dyn_filter",
                                                                                    64,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 8,
                                                                                "value": [
                                                                                    1,
                                                                                    "tone_bend_amount",
                                                                                    64,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 9,
                                                                                "value": [
                                                                                    1,
                                                                                    "tone_bend_time",
                                                                                    0,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 10,
                                                                                "value": [
                                                                                    1,
                                                                                    "noise_dyn_filter",
                                                                                    64,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 11,
                                                                                "value": [
                                                                                    1,
                                                                                    "noise_filter_resonance",
                                                                                    0,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 12,
                                                                                "value": [
                                                                                    1,
                                                                                    "noise_decay",
                                                                                    64,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 13,
                                                                                "value": [
                                                                                    1,
                                                                                    "click_level",
                                                                                    0,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 14,
                                                                                "value": [
                                                                                    1,
                                                                                    "level",
                                                                                    64,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 15,
                                                                                "value": [
                                                                                    1,
                                                                                    "pan",
                                                                                    64,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 16,
                                                                                "value": [
                                                                                    1,
                                                                                    "eq_freq",
                                                                                    64,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 17,
                                                                                "value": [
                                                                                    1,
                                                                                    "eq_gain",
                                                                                    64,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 18,
                                                                                "value": [
                                                                                    1,
                                                                                    "dist_amount",
                                                                                    0,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 19,
                                                                                "value": [
                                                                                    1,
                                                                                    "delay_amount",
                                                                                    0,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 20,
                                                                                "value": [
                                                                                    1,
                                                                                    "reverb_amount",
                                                                                    0,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 21,
                                                                                "value": [
                                                                                    2,
                                                                                    "delay_rate",
                                                                                    64,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 22,
                                                                                "value": [
                                                                                    2,
                                                                                    "delay_feedback",
                                                                                    0,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            },
                                                                            {
                                                                                "key": 23,
                                                                                "value": [
                                                                                    2,
                                                                                    "reverb_color",
                                                                                    64,
                                                                                    127,
                                                                                    1
                                                                                ]
                                                                            }
                                                                        ]
                                                                    }
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-5",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        194,
                                                                        121,
                                                                        45,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [
                                                                        "bang",
                                                                        "list"
                                                                    ],
                                                                    "text": "t b l"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-6",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        254,
                                                                        160,
                                                                        119,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 5,
                                                                    "outlettype": [
                                                                        "int",
                                                                        "",
                                                                        "float",
                                                                        "float",
                                                                        "float"
                                                                    ],
                                                                    "text": "unpack i s f f f"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-7",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        194,
                                                                        200,
                                                                        53,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "float"
                                                                    ],
                                                                    "text": "f 64."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-8",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        451,
                                                                        246,
                                                                        86,
                                                                        22
                                                                    ],
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "float"
                                                                    ],
                                                                    "text": "clip 0. 127."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-9",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        451,
                                                                        288,
                                                                        236,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "float"
                                                                    ],
                                                                    "text": "expr floor($f1 / $f2 + 0.5) * $f2"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-10",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        23,
                                                                        288,
                                                                        154,
                                                                        22
                                                                    ],
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "text": "pak 2 tone_decay 64."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-11",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        97,
                                                                        330,
                                                                        66,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [
                                                                        "",
                                                                        ""
                                                                    ],
                                                                    "text": "gate 2 1"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-12",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        22,
                                                                        371,
                                                                        106,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "text": "prepend param"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-13",
                                                                    "maxclass": "message",
                                                                    "patching_rect": [
                                                                        153,
                                                                        371,
                                                                        77,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "text": "kit $2 $3"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-14",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        23,
                                                                        411,
                                                                        86,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "text": "prepend set"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-15",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        475,
                                                                        371,
                                                                        86,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "text": "prepend set"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-16",
                                                                    "maxclass": "outlet",
                                                                    "patching_rect": [
                                                                        23,
                                                                        449,
                                                                        30,
                                                                        30
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "index": 1,
                                                                    "comment": "Set the message preview"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-17",
                                                                    "maxclass": "outlet",
                                                                    "patching_rect": [
                                                                        475,
                                                                        449,
                                                                        30,
                                                                        30
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "index": 2,
                                                                    "comment": "Set the normalized value display"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-18",
                                                                    "maxclass": "comment",
                                                                    "patching_rect": [
                                                                        302,
                                                                        84,
                                                                        223,
                                                                        20
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "text": "Parameter defaults, limits and steps"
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
                                                                        "obj-10",
                                                                        0
                                                                    ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [
                                                                        "obj-2",
                                                                        0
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
                                                                        "obj-4",
                                                                        0
                                                                    ],
                                                                    "destination": [
                                                                        "obj-5",
                                                                        0
                                                                    ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [
                                                                        "obj-5",
                                                                        1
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
                                                                        "obj-5",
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
                                                                        "obj-6",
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
                                                                        "obj-6",
                                                                        1
                                                                    ],
                                                                    "destination": [
                                                                        "obj-10",
                                                                        1
                                                                    ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [
                                                                        "obj-6",
                                                                        2
                                                                    ],
                                                                    "destination": [
                                                                        "obj-7",
                                                                        1
                                                                    ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [
                                                                        "obj-6",
                                                                        3
                                                                    ],
                                                                    "destination": [
                                                                        "obj-8",
                                                                        2
                                                                    ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [
                                                                        "obj-6",
                                                                        4
                                                                    ],
                                                                    "destination": [
                                                                        "obj-9",
                                                                        1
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
                                                                        "obj-7",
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
                                                                        "obj-8",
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
                                                                        "obj-9",
                                                                        0
                                                                    ],
                                                                    "destination": [
                                                                        "obj-10",
                                                                        2
                                                                    ],
                                                                    "order": 0
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [
                                                                        "obj-9",
                                                                        0
                                                                    ],
                                                                    "destination": [
                                                                        "obj-15",
                                                                        0
                                                                    ],
                                                                    "order": 1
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
                                                                        1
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
                                                                        "obj-12",
                                                                        0
                                                                    ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [
                                                                        "obj-11",
                                                                        1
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
                                                                        "obj-12",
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
                                                                        "obj-16",
                                                                        0
                                                                    ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [
                                                                        "obj-15",
                                                                        0
                                                                    ],
                                                                    "destination": [
                                                                        "obj-17",
                                                                        0
                                                                    ]
                                                                }
                                                            }
                                                        ]
                                                    }
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-47",
                                                    "maxclass": "newobj",
                                                    "patching_rect": [
                                                        20,
                                                        497,
                                                        78,
                                                        22
                                                    ],
                                                    "numinlets": 5,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "int"
                                                    ],
                                                    "text": "p filter-lfo",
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
                                                            110,
                                                            145,
                                                            730,
                                                            599
                                                        ],
                                                        "boxes": [
                                                            {
                                                                "box": {
                                                                    "id": "obj-1",
                                                                    "maxclass": "inlet",
                                                                    "patching_rect": [
                                                                        20,
                                                                        14,
                                                                        30,
                                                                        30
                                                                    ],
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "index": 1,
                                                                    "comment": "Run"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-2",
                                                                    "maxclass": "inlet",
                                                                    "patching_rect": [
                                                                        142,
                                                                        14,
                                                                        30,
                                                                        30
                                                                    ],
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "index": 2,
                                                                    "comment": "Rate in Hz"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-3",
                                                                    "maxclass": "inlet",
                                                                    "patching_rect": [
                                                                        270,
                                                                        14,
                                                                        30,
                                                                        30
                                                                    ],
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "index": 3,
                                                                    "comment": "Center"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-4",
                                                                    "maxclass": "inlet",
                                                                    "patching_rect": [
                                                                        387,
                                                                        14,
                                                                        30,
                                                                        30
                                                                    ],
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "index": 4,
                                                                    "comment": "Depth"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-5",
                                                                    "maxclass": "inlet",
                                                                    "patching_rect": [
                                                                        527,
                                                                        14,
                                                                        30,
                                                                        30
                                                                    ],
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "index": 5,
                                                                    "comment": "Shape index"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-6",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        20,
                                                                        53,
                                                                        44,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [
                                                                        "int",
                                                                        "int"
                                                                    ],
                                                                    "text": "t i i"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-7",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        20,
                                                                        124,
                                                                        70,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "bang"
                                                                    ],
                                                                    "text": "metro 20"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-8",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        84,
                                                                        87,
                                                                        46,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [
                                                                        "bang",
                                                                        ""
                                                                    ],
                                                                    "text": "sel 1"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-9",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        155,
                                                                        87,
                                                                        62,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 3,
                                                                    "outlettype": [
                                                                        "bang",
                                                                        "bang",
                                                                        "bang"
                                                                    ],
                                                                    "text": "t b b b"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-10",
                                                                    "maxclass": "message",
                                                                    "patching_rect": [
                                                                        155,
                                                                        124,
                                                                        33,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "text": "0."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-11",
                                                                    "maxclass": "message",
                                                                    "patching_rect": [
                                                                        232,
                                                                        124,
                                                                        56,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "text": "set -1"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-12",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        20,
                                                                        165,
                                                                        52,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "float"
                                                                    ],
                                                                    "text": "f 0."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-13",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        20,
                                                                        201,
                                                                        43,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [
                                                                        "float",
                                                                        "float"
                                                                    ],
                                                                    "text": "t f f"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-14",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        103,
                                                                        165,
                                                                        61,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "float"
                                                                    ],
                                                                    "text": "* 0.02"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-15",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        103,
                                                                        247,
                                                                        63,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "float"
                                                                    ],
                                                                    "text": "+ 0.01"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-16",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        103,
                                                                        285,
                                                                        45,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [
                                                                        "float",
                                                                        "float"
                                                                    ],
                                                                    "text": "t f f"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-17",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        21,
                                                                        330,
                                                                        139,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "float"
                                                                    ],
                                                                    "text": "expr $f1 - floor($f1)"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-18",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        201,
                                                                        285,
                                                                        53,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "int"
                                                                    ],
                                                                    "text": ">= 1."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-19",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        201,
                                                                        330,
                                                                        47,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [
                                                                        "bang",
                                                                        ""
                                                                    ],
                                                                    "text": "sel 1"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-20",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        330,
                                                                        247,
                                                                        93,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "int"
                                                                    ],
                                                                    "text": "random 2001"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-21",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        330,
                                                                        285,
                                                                        125,
                                                                        22
                                                                    ],
                                                                    "numinlets": 6,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "float"
                                                                    ],
                                                                    "text": "scale 0 2000 -1. 1."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-22",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        452,
                                                                        330,
                                                                        49,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "float"
                                                                    ],
                                                                    "text": "f 0."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-23",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        409,
                                                                        165,
                                                                        46,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [
                                                                        "bang",
                                                                        "float"
                                                                    ],
                                                                    "text": "t b f"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-24",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        485,
                                                                        206,
                                                                        201,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "float"
                                                                    ],
                                                                    "text": "expr sin($f1 * 6.28318530718)"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-25",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        590,
                                                                        330,
                                                                        41,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "int"
                                                                    ],
                                                                    "text": "+ 1"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-26",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        489,
                                                                        370,
                                                                        74,
                                                                        22
                                                                    ],
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        ""
                                                                    ],
                                                                    "text": "switch 2 1"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-27",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        489,
                                                                        404,
                                                                        58,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "float"
                                                                    ],
                                                                    "text": "* 35."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-28",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        489,
                                                                        438,
                                                                        58,
                                                                        22
                                                                    ],
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "float"
                                                                    ],
                                                                    "text": "+ 64."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-29",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        489,
                                                                        472,
                                                                        84,
                                                                        22
                                                                    ],
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "float"
                                                                    ],
                                                                    "text": "clip 0. 127."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-30",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        489,
                                                                        506,
                                                                        123,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [
                                                                        "int"
                                                                    ],
                                                                    "text": "expr int($f1 + 0.5)"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-31",
                                                                    "maxclass": "newobj",
                                                                    "patching_rect": [
                                                                        489,
                                                                        540,
                                                                        59,
                                                                        22
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 3,
                                                                    "outlettype": [
                                                                        "int",
                                                                        "int",
                                                                        "bang"
                                                                    ],
                                                                    "text": "change"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-32",
                                                                    "maxclass": "outlet",
                                                                    "patching_rect": [
                                                                        489,
                                                                        573,
                                                                        30,
                                                                        30
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "index": 1,
                                                                    "comment": "Changed integer values 0–127"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-33",
                                                                    "maxclass": "comment",
                                                                    "patching_rect": [
                                                                        20,
                                                                        373,
                                                                        263,
                                                                        20
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "text": "Advance phase by rate × 0.02 each tick"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-34",
                                                                    "maxclass": "comment",
                                                                    "patching_rect": [
                                                                        201,
                                                                        398,
                                                                        267,
                                                                        20
                                                                    ],
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "text": "Pick a random value when the phase wraps"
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
                                                                        "obj-6",
                                                                        0
                                                                    ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [
                                                                        "obj-6",
                                                                        1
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
                                                                        "obj-8",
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
                                                                        "obj-9",
                                                                        2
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
                                                                        "obj-9",
                                                                        1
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
                                                                        "obj-9",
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
                                                                        "obj-10",
                                                                        0
                                                                    ],
                                                                    "destination": [
                                                                        "obj-12",
                                                                        1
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
                                                                        "obj-31",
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
                                                                        "obj-12",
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
                                                                        "obj-2",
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
                                                                        1
                                                                    ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [
                                                                        "obj-13",
                                                                        1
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
                                                                        "obj-13",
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
                                                                        "obj-15",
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
                                                                        "obj-16",
                                                                        1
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
                                                                        "obj-16",
                                                                        0
                                                                    ],
                                                                    "destination": [
                                                                        "obj-17",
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
                                                                        "obj-12",
                                                                        1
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
                                                                        "obj-19",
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
                                                                        "obj-21",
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
                                                                        1
                                                                    ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [
                                                                        "obj-23",
                                                                        1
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
                                                                        "obj-23",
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
                                                                        "obj-24",
                                                                        0
                                                                    ],
                                                                    "destination": [
                                                                        "obj-26",
                                                                        1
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
                                                                        "obj-26",
                                                                        2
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
                                                                        "obj-27",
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
                                                                        "obj-27",
                                                                        1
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
                                                                        "obj-28",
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
                                                                        "obj-28",
                                                                        1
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
                                                                        "obj-30",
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
                                                                        "obj-32",
                                                                        0
                                                                    ]
                                                                }
                                                            }
                                                        ]
                                                    }
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-49",
                                                    "maxclass": "newobj",
                                                    "patching_rect": [
                                                        494,
                                                        47,
                                                        84,
                                                        22
                                                    ],
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "text": "loadmess 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-50",
                                                    "maxclass": "newobj",
                                                    "patching_rect": [
                                                        594,
                                                        47,
                                                        84,
                                                        22
                                                    ],
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "text": "loadmess 0"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "source": [
                                                        "obj-9",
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
                                                        "obj-10",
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
                                                        "obj-12",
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
                                                        "obj-13",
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
                                                        "obj-14",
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
                                                        "obj-15",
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
                                                        "obj-16",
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
                                                        "obj-17",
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
                                                        "obj-48",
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
                                                        "obj-49",
                                                        0
                                                    ],
                                                    "destination": [
                                                        "obj-5",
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
                                                        "obj-6",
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
                                                        "obj-23",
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
                                                        "obj-23",
                                                        1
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
                                                        "obj-23",
                                                        2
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
                                                        "obj-9",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [
                                                        "obj-23",
                                                        1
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
                                                        "obj-29",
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
                                                        "obj-34",
                                                        0
                                                    ],
                                                    "destination": [
                                                        "obj-47",
                                                        1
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
                                                        "obj-47",
                                                        2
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
                                                        "obj-47",
                                                        3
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
                                                        "obj-47",
                                                        4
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
                                                        "obj-39",
                                                        0
                                                    ],
                                                    "order": 0
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [
                                                        "obj-47",
                                                        0
                                                    ],
                                                    "destination": [
                                                        "obj-48",
                                                        0
                                                    ],
                                                    "order": 1
                                                }
                                            }
                                        ],
                                        "autosave": 0
                                    }
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-82",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1110,
                                        160,
                                        72,
                                        22
                                    ],
                                    "text": "$2 $1 $3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-83",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        1110,
                                        190,
                                        65,
                                        22
                                    ],
                                    "text": "route 15"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-84",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "int",
                                        "int"
                                    ],
                                    "patching_rect": [
                                        1110,
                                        220,
                                        74,
                                        22
                                    ],
                                    "text": "unpack i i"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-85",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        772,
                                        638,
                                        230,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        772,
                                        544,
                                        230,
                                        20
                                    ],
                                    "text": "Nord MIDI Return"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-86",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        772,
                                        666,
                                        180,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        772,
                                        572,
                                        180,
                                        22
                                    ],
                                    "text": "inputport \"Steinberg UR44-1\""
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-87",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        974,
                                        666,
                                        60,
                                        22
                                    ],
                                    "text": "loadbang"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-90",
                                    "ignoreclick": 1,
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        772,
                                        704,
                                        53,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        772,
                                        610,
                                        53,
                                        22
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-91",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        831,
                                        705,
                                        170,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        831,
                                        611,
                                        170,
                                        20
                                    ],
                                    "text": "SysEx bytes captured"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-92",
                                    "maxclass": "live.text",
                                    "mode": 0,
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "parameter_enable": 1,
                                    "patching_rect": [
                                        772,
                                        735,
                                        114,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        772,
                                        641,
                                        114,
                                        22
                                    ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_enum": [
                                                "val1",
                                                "val2"
                                            ],
                                            "parameter_invisible": 2,
                                            "parameter_longname": "Save Kit Dump",
                                            "parameter_mmax": 1,
                                            "parameter_modmode": 0,
                                            "parameter_shortname": "Save Kit Dump",
                                            "parameter_type": 2
                                        }
                                    },
                                    "text": "Save Kit Dump",
                                    "varname": "save_nord_kit_dump"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-93",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        919,
                                        735,
                                        158,
                                        22
                                    ],
                                    "text": "name nord-kit.syx, bang"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-94",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [
                                        "",
                                        "",
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        919,
                                        768,
                                        73,
                                        22
                                    ],
                                    "text": "savedialog"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-95",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        919,
                                        799,
                                        138,
                                        22
                                    ],
                                    "text": "prepend write_dump"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-75",
                                    "maxclass": "live.text",
                                    "mode": 0,
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "parameter_enable": 1,
                                    "patching_rect": [
                                        1180,
                                        490,
                                        109,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        778,
                                        492,
                                        109,
                                        22
                                    ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_enum": [
                                                "val1",
                                                "val2"
                                            ],
                                            "parameter_invisible": 2,
                                            "parameter_longname": "Export Patterns",
                                            "parameter_mmax": 1,
                                            "parameter_modmode": 0,
                                            "parameter_shortname": "Export Patterns",
                                            "parameter_type": 2
                                        }
                                    },
                                    "text": "Export Patterns",
                                    "varname": "demo_export_patterns"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-76",
                                    "maxclass": "live.text",
                                    "mode": 0,
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "parameter_enable": 1,
                                    "patching_rect": [
                                        1300,
                                        490,
                                        109,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        895,
                                        492,
                                        109,
                                        22
                                    ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_enum": [
                                                "val1",
                                                "val2"
                                            ],
                                            "parameter_invisible": 2,
                                            "parameter_longname": "Import Patterns",
                                            "parameter_mmax": 1,
                                            "parameter_modmode": 0,
                                            "parameter_shortname": "Import Patterns",
                                            "parameter_type": 2
                                        }
                                    },
                                    "text": "Import Patterns",
                                    "varname": "demo_import_patterns"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-77",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1180,
                                        524,
                                        52,
                                        22
                                    ],
                                    "text": "write 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-78",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1300,
                                        524,
                                        52,
                                        22
                                    ],
                                    "text": "read 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-73",
                                    "maxclass": "live.text",
                                    "mode": 0,
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "parameter_enable": 1,
                                    "patching_rect": [
                                        1082,
                                        519,
                                        72,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        978,
                                        460,
                                        66,
                                        22
                                    ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_enum": [
                                                "val1",
                                                "val2"
                                            ],
                                            "parameter_invisible": 2,
                                            "parameter_longname": "Clear Grid",
                                            "parameter_mmax": 1,
                                            "parameter_modmode": 0,
                                            "parameter_shortname": "Clear Grid",
                                            "parameter_type": 2
                                        }
                                    },
                                    "text": "Clear Grid",
                                    "varname": "demo_clear_grid"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-74",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1082,
                                        554,
                                        45,
                                        22
                                    ],
                                    "text": "clear"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-70",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        1082,
                                        420,
                                        115,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        778,
                                        434,
                                        115,
                                        20
                                    ],
                                    "text": "Patterns"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-71",
                                    "maxclass": "preset",
                                    "numinlets": 1,
                                    "numoutlets": 5,
                                    "outlettype": [
                                        "preset",
                                        "int",
                                        "preset",
                                        "int",
                                        ""
                                    ],
                                    "patching_rect": [
                                        1082,
                                        445,
                                        192,
                                        26
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        778,
                                        459,
                                        192,
                                        26
                                    ],
                                    "preset_data": [
                                        {
                                            "number": 1,
                                            "data": [
                                                292,
                                                "obj-42",
                                                "matrixctrl",
                                                "list",
                                                0,
                                                0,
                                                1,
                                                0,
                                                1,
                                                0,
                                                0,
                                                2,
                                                1,
                                                0,
                                                3,
                                                0,
                                                0,
                                                4,
                                                0,
                                                0,
                                                5,
                                                0,
                                                1,
                                                0,
                                                0,
                                                1,
                                                1,
                                                0,
                                                1,
                                                2,
                                                0,
                                                1,
                                                3,
                                                0,
                                                1,
                                                4,
                                                0,
                                                1,
                                                5,
                                                1,
                                                2,
                                                0,
                                                0,
                                                2,
                                                1,
                                                0,
                                                2,
                                                2,
                                                0,
                                                2,
                                                3,
                                                0,
                                                2,
                                                4,
                                                0,
                                                2,
                                                5,
                                                0,
                                                3,
                                                0,
                                                1,
                                                3,
                                                1,
                                                0,
                                                3,
                                                2,
                                                1,
                                                3,
                                                3,
                                                0,
                                                3,
                                                4,
                                                0,
                                                3,
                                                5,
                                                0,
                                                4,
                                                0,
                                                0,
                                                4,
                                                1,
                                                0,
                                                4,
                                                2,
                                                0,
                                                4,
                                                3,
                                                0,
                                                4,
                                                4,
                                                0,
                                                4,
                                                5,
                                                0,
                                                5,
                                                0,
                                                0,
                                                5,
                                                1,
                                                0,
                                                5,
                                                2,
                                                0,
                                                5,
                                                3,
                                                0,
                                                5,
                                                4,
                                                0,
                                                5,
                                                5,
                                                0,
                                                6,
                                                0,
                                                0,
                                                6,
                                                1,
                                                0,
                                                6,
                                                2,
                                                1,
                                                6,
                                                3,
                                                0,
                                                6,
                                                4,
                                                0,
                                                6,
                                                5,
                                                0,
                                                7,
                                                0,
                                                0,
                                                7,
                                                1,
                                                0,
                                                7,
                                                2,
                                                0,
                                                7,
                                                3,
                                                0,
                                                7,
                                                4,
                                                0,
                                                7,
                                                5,
                                                0,
                                                8,
                                                0,
                                                1,
                                                8,
                                                1,
                                                1,
                                                8,
                                                2,
                                                1,
                                                8,
                                                3,
                                                0,
                                                8,
                                                4,
                                                0,
                                                8,
                                                5,
                                                0,
                                                9,
                                                0,
                                                0,
                                                9,
                                                1,
                                                0,
                                                9,
                                                2,
                                                1,
                                                9,
                                                3,
                                                1,
                                                9,
                                                4,
                                                0,
                                                9,
                                                5,
                                                0,
                                                10,
                                                0,
                                                0,
                                                10,
                                                1,
                                                0,
                                                10,
                                                2,
                                                0,
                                                10,
                                                3,
                                                0,
                                                10,
                                                4,
                                                0,
                                                10,
                                                5,
                                                0,
                                                11,
                                                0,
                                                1,
                                                11,
                                                1,
                                                0,
                                                11,
                                                2,
                                                0,
                                                11,
                                                3,
                                                0,
                                                11,
                                                4,
                                                0,
                                                11,
                                                5,
                                                0,
                                                12,
                                                0,
                                                0,
                                                12,
                                                1,
                                                0,
                                                12,
                                                2,
                                                1,
                                                12,
                                                3,
                                                0,
                                                12,
                                                4,
                                                0,
                                                12,
                                                5,
                                                0,
                                                13,
                                                0,
                                                0,
                                                13,
                                                1,
                                                0,
                                                13,
                                                2,
                                                0,
                                                13,
                                                3,
                                                0,
                                                13,
                                                4,
                                                1,
                                                13,
                                                5,
                                                0,
                                                14,
                                                0,
                                                0,
                                                14,
                                                1,
                                                0,
                                                14,
                                                2,
                                                0,
                                                14,
                                                3,
                                                0,
                                                14,
                                                4,
                                                0,
                                                14,
                                                5,
                                                0,
                                                15,
                                                0,
                                                0,
                                                15,
                                                1,
                                                0,
                                                15,
                                                2,
                                                1,
                                                15,
                                                3,
                                                0,
                                                15,
                                                4,
                                                0,
                                                15,
                                                5,
                                                0
                                            ]
                                        }
                                    ],
                                    "varname": "demo_sequencer_presets"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-36",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        772,
                                        205,
                                        206,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        772,
                                        205,
                                        206,
                                        20
                                    ],
                                    "text": "Step Sequencer"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-37",
                                    "maxclass": "live.toggle",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "parameter_enable": 1,
                                    "patching_rect": [
                                        772,
                                        232,
                                        21,
                                        21
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        772,
                                        232,
                                        21,
                                        21
                                    ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_enum": [
                                                "off",
                                                "on"
                                            ],
                                            "parameter_longname": "Sequencer Run",
                                            "parameter_mmax": 1,
                                            "parameter_modmode": 0,
                                            "parameter_shortname": "Sequencer Run",
                                            "parameter_type": 2
                                        }
                                    },
                                    "varname": "demo_sequencer_run"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-38",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        802,
                                        232,
                                        56,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        802,
                                        232,
                                        56,
                                        20
                                    ],
                                    "text": "Run"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-39",
                                    "maxclass": "live.numbox",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "float"
                                    ],
                                    "parameter_enable": 1,
                                    "patching_rect": [
                                        886,
                                        235,
                                        52,
                                        15
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        886,
                                        235,
                                        52,
                                        15
                                    ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_longname": "Sequencer BPM",
                                            "parameter_mmax": 240,
                                            "parameter_mmin": 40,
                                            "parameter_modmode": 0,
                                            "parameter_shortname": "Sequencer BPM",
                                            "parameter_type": 1,
                                            "parameter_unitstyle": 0
                                        }
                                    },
                                    "varname": "demo_sequencer_bpm"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-40",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        946,
                                        232,
                                        55,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        946,
                                        232,
                                        55,
                                        20
                                    ],
                                    "text": "BPM"
                                }
                            },
                            {
                                "box": {
                                    "columns": 16,
                                    "id": "obj-41",
                                    "ignoreclick": 1,
                                    "maxclass": "matrixctrl",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "list",
                                        "list"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        778,
                                        292,
                                        256,
                                        18
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        778,
                                        292,
                                        256,
                                        18
                                    ],
                                    "rows": 1,
                                    "varname": "demo_sequencer_playhead"
                                }
                            },
                            {
                                "box": {
                                    "columns": 16,
                                    "id": "obj-42",
                                    "maxclass": "matrixctrl",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "list",
                                        "list"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        778,
                                        313,
                                        256,
                                        108
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        778,
                                        313,
                                        256,
                                        108
                                    ],
                                    "rows": 6,
                                    "varname": "demo_sequencer_steps"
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
                                        1082,
                                        205,
                                        92,
                                        22
                                    ],
                                    "text": "loadmess 120"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-44",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1082,
                                        239,
                                        124,
                                        22
                                    ],
                                    "text": "expr 15000. / $f1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-45",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "int",
                                        "int"
                                    ],
                                    "patching_rect": [
                                        1215,
                                        205,
                                        48,
                                        22
                                    ],
                                    "text": "t i i"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-46",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 3,
                                    "outlettype": [
                                        "bang",
                                        "bang",
                                        ""
                                    ],
                                    "patching_rect": [
                                        1286,
                                        239,
                                        70,
                                        22
                                    ],
                                    "text": "sel 1 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-47",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1286,
                                        275,
                                        48,
                                        22
                                    ],
                                    "text": "set 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-48",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1350,
                                        275,
                                        48,
                                        22
                                    ],
                                    "text": "clear"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-49",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        1082,
                                        275,
                                        69,
                                        22
                                    ],
                                    "text": "metro 125"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-50",
                                    "maxclass": "newobj",
                                    "numinlets": 5,
                                    "numoutlets": 4,
                                    "outlettype": [
                                        "int",
                                        "",
                                        "",
                                        "int"
                                    ],
                                    "patching_rect": [
                                        1082,
                                        312,
                                        96,
                                        22
                                    ],
                                    "text": "counter 0 15"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-51",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1082,
                                        350,
                                        91,
                                        22
                                    ],
                                    "text": "clear, $1 0 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-52",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1191,
                                        350,
                                        133,
                                        22
                                    ],
                                    "text": "prepend getcolumn"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-53",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 6,
                                    "outlettype": [
                                        "int",
                                        "int",
                                        "int",
                                        "int",
                                        "int",
                                        "int"
                                    ],
                                    "patching_rect": [
                                        778,
                                        447,
                                        256,
                                        22
                                    ],
                                    "text": "unpack i i i i i i"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-54",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "bang",
                                        ""
                                    ],
                                    "patching_rect": [
                                        778,
                                        484,
                                        41,
                                        22
                                    ],
                                    "text": "sel 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-60",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        758,
                                        313,
                                        19,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        758,
                                        313,
                                        19,
                                        20
                                    ],
                                    "text": "1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-55",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "bang",
                                        ""
                                    ],
                                    "patching_rect": [
                                        822,
                                        484,
                                        41,
                                        22
                                    ],
                                    "text": "sel 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-61",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        758,
                                        331,
                                        19,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        758,
                                        331,
                                        19,
                                        20
                                    ],
                                    "text": "2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-56",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "bang",
                                        ""
                                    ],
                                    "patching_rect": [
                                        866,
                                        484,
                                        41,
                                        22
                                    ],
                                    "text": "sel 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-62",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        758,
                                        349,
                                        19,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        758,
                                        349,
                                        19,
                                        20
                                    ],
                                    "text": "3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-57",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "bang",
                                        ""
                                    ],
                                    "patching_rect": [
                                        910,
                                        484,
                                        41,
                                        22
                                    ],
                                    "text": "sel 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-63",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        758,
                                        367,
                                        19,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        758,
                                        367,
                                        19,
                                        20
                                    ],
                                    "text": "4"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-58",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "bang",
                                        ""
                                    ],
                                    "patching_rect": [
                                        954,
                                        484,
                                        41,
                                        22
                                    ],
                                    "text": "sel 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-64",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        758,
                                        385,
                                        19,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        758,
                                        385,
                                        19,
                                        20
                                    ],
                                    "text": "5"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-59",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "bang",
                                        ""
                                    ],
                                    "patching_rect": [
                                        998,
                                        484,
                                        41,
                                        22
                                    ],
                                    "text": "sel 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-65",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        758,
                                        403,
                                        19,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        758,
                                        403,
                                        19,
                                        20
                                    ],
                                    "text": "6"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-66",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        778,
                                        272,
                                        25,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        778,
                                        272,
                                        25,
                                        20
                                    ],
                                    "text": "1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-67",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        842,
                                        272,
                                        25,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        842,
                                        272,
                                        25,
                                        20
                                    ],
                                    "text": "5"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-68",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        906,
                                        272,
                                        25,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        906,
                                        272,
                                        25,
                                        20
                                    ],
                                    "text": "9"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-69",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        970,
                                        272,
                                        25,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        970,
                                        272,
                                        25,
                                        20
                                    ],
                                    "text": "13"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        20,
                                        12,
                                        271,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        20,
                                        12,
                                        271,
                                        20
                                    ],
                                    "text": "Pad 2 · Tone Pitch"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        20,
                                        38,
                                        156,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        20,
                                        38,
                                        156,
                                        22
                                    ],
                                    "text": "param 2 tone_pitch 60"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        184,
                                        38,
                                        162,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        184,
                                        38,
                                        162,
                                        22
                                    ],
                                    "text": "param 2 tone_pitch 60.5"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        354,
                                        38,
                                        156,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        354,
                                        38,
                                        156,
                                        22
                                    ],
                                    "text": "param 2 tone_pitch 61"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        20,
                                        71,
                                        273,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        20,
                                        71,
                                        273,
                                        20
                                    ],
                                    "text": "Pad 2 · Noise Filter Type"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        20,
                                        97,
                                        181,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        20,
                                        97,
                                        181,
                                        22
                                    ],
                                    "text": "param 2 noise_filter_type 0"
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
                                        209,
                                        97,
                                        181,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        209,
                                        97,
                                        181,
                                        22
                                    ],
                                    "text": "param 2 noise_filter_type 2"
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
                                        398,
                                        97,
                                        181,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        398,
                                        97,
                                        181,
                                        22
                                    ],
                                    "text": "param 2 noise_filter_type 6"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        20,
                                        126,
                                        430,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        20,
                                        126,
                                        430,
                                        20
                                    ],
                                    "text": "Expected filter modes   0 = L1     2 = b1     6 = H3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-10",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        772,
                                        12,
                                        212,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        772,
                                        12,
                                        212,
                                        20
                                    ],
                                    "text": "MIDI output port"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-11",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        772,
                                        38,
                                        179,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        772,
                                        38,
                                        179,
                                        22
                                    ],
                                    "text": "port \"Steinberg UR44-1\""
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-12",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        974,
                                        38,
                                        60,
                                        22
                                    ],
                                    "text": "loadbang"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-13",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        772,
                                        74,
                                        240,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        772,
                                        74,
                                        240,
                                        20
                                    ],
                                    "text": "Filter CC returned by the Nord"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-14",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        772,
                                        97,
                                        326,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        772,
                                        97,
                                        326,
                                        20
                                    ],
                                    "text": "Turn the Nord dial with CC Send on."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-16",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        772,
                                        154,
                                        52,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        772,
                                        154,
                                        52,
                                        22
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-17",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        830,
                                        155,
                                        58,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        830,
                                        155,
                                        58,
                                        20
                                    ],
                                    "text": "CC 15"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-18",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        904,
                                        154,
                                        52,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        904,
                                        154,
                                        52,
                                        22
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-19",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        962,
                                        155,
                                        70,
                                        20
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        962,
                                        155,
                                        70,
                                        20
                                    ],
                                    "text": "Channel"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-20",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        20,
                                        680,
                                        68,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        20,
                                        680,
                                        68,
                                        22
                                    ],
                                    "text": "Audition"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-25",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        95,
                                        680,
                                        36,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        95,
                                        680,
                                        36,
                                        22
                                    ],
                                    "text": "60"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-27",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        142,
                                        680,
                                        36,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        142,
                                        680,
                                        36,
                                        22
                                    ],
                                    "text": "62"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-29",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        189,
                                        680,
                                        36,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        189,
                                        680,
                                        36,
                                        22
                                    ],
                                    "text": "64"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-31",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        236,
                                        680,
                                        36,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        236,
                                        680,
                                        36,
                                        22
                                    ],
                                    "text": "65"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-33",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        283,
                                        680,
                                        36,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        283,
                                        680,
                                        36,
                                        22
                                    ],
                                    "text": "67"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-35",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        330,
                                        680,
                                        36,
                                        22
                                    ],
                                    "presentation": 1,
                                    "presentation_rect": [
                                        330,
                                        680,
                                        36,
                                        22
                                    ],
                                    "text": "69"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [
                                        "obj-111",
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
                                        "obj-112",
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
                                        "obj-113",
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
                                        "obj-103",
                                        0
                                    ],
                                    "destination": [
                                        "obj-104",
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
                                        "obj-109",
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
                                        "obj-109",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-109",
                                        2
                                    ],
                                    "destination": [
                                        "obj-102",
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
                                        "obj-97",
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
                                        "obj-98",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-98",
                                        0
                                    ],
                                    "destination": [
                                        "obj-99",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-11",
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
                                        "obj-45",
                                        0
                                    ],
                                    "source": [
                                        "obj-37",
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
                                        "obj-39",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-53",
                                        0
                                    ],
                                    "source": [
                                        "obj-42",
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
                                    "source": [
                                        "obj-43",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-49",
                                        1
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
                                        "obj-46",
                                        0
                                    ],
                                    "source": [
                                        "obj-45",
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
                                        "obj-45",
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
                                        "obj-46",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-50",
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
                                        "obj-41",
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
                                        "obj-50",
                                        0
                                    ],
                                    "source": [
                                        "obj-49",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-51",
                                        0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-50",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-52",
                                        0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-50",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-41",
                                        0
                                    ],
                                    "source": [
                                        "obj-51",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-42",
                                        0
                                    ],
                                    "source": [
                                        "obj-52",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-54",
                                        0
                                    ],
                                    "source": [
                                        "obj-53",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-55",
                                        0
                                    ],
                                    "source": [
                                        "obj-53",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-56",
                                        0
                                    ],
                                    "source": [
                                        "obj-53",
                                        2
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-57",
                                        0
                                    ],
                                    "source": [
                                        "obj-53",
                                        3
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-58",
                                        0
                                    ],
                                    "source": [
                                        "obj-53",
                                        4
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-59",
                                        0
                                    ],
                                    "source": [
                                        "obj-53",
                                        5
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
                                        "obj-54",
                                        0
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
                                        "obj-55",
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
                                        "obj-56",
                                        0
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
                                        "obj-57",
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
                                        "obj-58",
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
                                        "obj-59",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-42",
                                        0
                                    ],
                                    "source": [
                                        "obj-71",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-74",
                                        0
                                    ],
                                    "source": [
                                        "obj-73",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-42",
                                        0
                                    ],
                                    "source": [
                                        "obj-74",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-77",
                                        0
                                    ],
                                    "source": [
                                        "obj-75",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-78",
                                        0
                                    ],
                                    "source": [
                                        "obj-76",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-71",
                                        0
                                    ],
                                    "source": [
                                        "obj-77",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-71",
                                        0
                                    ],
                                    "source": [
                                        "obj-78",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-83",
                                        0
                                    ],
                                    "source": [
                                        "obj-82",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-84",
                                        0
                                    ],
                                    "source": [
                                        "obj-83",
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
                                        "obj-84",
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
                                        "obj-84",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-86",
                                        0
                                    ],
                                    "source": [
                                        "obj-87",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-90",
                                        0
                                    ],
                                    "source": [
                                        "obj-109",
                                        3
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-93",
                                        0
                                    ],
                                    "source": [
                                        "obj-92",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-94",
                                        0
                                    ],
                                    "source": [
                                        "obj-93",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-95",
                                        0
                                    ],
                                    "source": [
                                        "obj-94",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-109",
                                        0
                                    ],
                                    "source": [
                                        "obj-95",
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
                                        "obj-109",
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
                                        "obj-109",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-99",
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
                                        "obj-82",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "obj-109",
                                        1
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
                                        "obj-25",
                                        0
                                    ],
                                    "destination": [
                                        "obj-109",
                                        1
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
                                        "obj-109",
                                        1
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
                                        "obj-109",
                                        1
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
                                        "obj-109",
                                        1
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
                                        "obj-109",
                                        1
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
                                        "obj-109",
                                        1
                                    ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 15.0, 75.0, 45.0, 22.0 ],
                    "text": "p main"
                }
            },
            {
                "box": {
                    "id": "obj-21",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 135.0, 15.0, 102.0, 22.0 ],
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
                    "outlettype": [ "" ],
                    "patching_rect": [ 255.0, 15.0, 205.0, 22.0 ],
                    "text": "assign_mcp_identifier_to_all_objects",
                    "varname": "maxmcpid-302"
                }
            },
            {
                "box": {
                    "color": [ 0.865085244178772, 0.586760640144348, 0.054060600697994, 1.0 ],
                    "id": "obj-7",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 135.0, 75.0, 85.0, 22.0 ],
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
                        "rect": [ 0.0, 26.0, 1306.0, 895.0 ],
                        "showontab": 2,
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 15.0, 15.0, 58.0, 22.0 ],
                                    "text": "loadbang"
                                }
                            },
                            {
                                "box": {
                                    "color": [ 0.869177997112274, 0.548376858234406, 0.0, 1.0 ],
                                    "id": "obj-8",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "", "" ],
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
                                        "rect": [ 478.0, 168.0, 1000.0, 780.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-15",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 424.0, 238.0, 122.0, 22.0 ],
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
                                                    "outlettype": [ "" ],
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
                                                        "rect": [ 300.0, 126.0, 1094.0, 543.0 ],
                                                        "boxes": [
                                                            {
                                                                "box": {
                                                                    "id": "obj-39",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 10,
                                                                    "numoutlets": 9,
                                                                    "outlettype": [ "", "", "", "", "", "", "", "", "" ],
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
                                                                        "rect": [ 84.0, 129.0, 833.0, 824.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-5",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 50.0, 428.0, 37.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 50.0, 496.0, 79.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 50.0, 465.0, 47.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "", "", "", "", "", "", "" ],
                                                                                    "patching_rect": [ 50.0, 529.0, 103.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 50.0, 142.0, 29.5, 22.0 ],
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
                                                                                    "outlettype": [ "list" ],
                                                                                    "patching_rect": [ 50.0, 100.0, 103.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 50.0, 394.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "int", "bang", "int" ],
                                                                                    "patching_rect": [ 50.0, 184.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 78.0, 272.0, 63.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 50.0, 318.0, 39.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 78.0, 234.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 50.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "bang" ],
                                                                                    "patching_rect": [ 423.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 99.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 134.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 169.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 204.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 239.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 274.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 309.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 344.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 86.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 121.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 156.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 191.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 226.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 261.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 296.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 331.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 50.0, 606.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-270"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 0 ],
                                                                                    "source": [ "obj-14", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-36", 0 ],
                                                                                    "source": [ "obj-16", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 1 ],
                                                                                    "source": [ "obj-17", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 2 ],
                                                                                    "source": [ "obj-18", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 3 ],
                                                                                    "source": [ "obj-19", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 4 ],
                                                                                    "source": [ "obj-20", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 5 ],
                                                                                    "source": [ "obj-21", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 6 ],
                                                                                    "source": [ "obj-22", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 7 ],
                                                                                    "source": [ "obj-23", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 8 ],
                                                                                    "source": [ "obj-24", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-34", 0 ],
                                                                                    "source": [ "obj-29", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-29", 1 ],
                                                                                    "midpoints": [ 59.5, 350.0, 187.0, 350.0, 187.0, 223.0, 106.5, 223.0 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-30", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-36", 1 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-30", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-30", 1 ],
                                                                                    "source": [ "obj-34", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-29", 0 ],
                                                                                    "source": [ "obj-35", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-30", 0 ],
                                                                                    "source": [ "obj-35", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-34", 1 ],
                                                                                    "source": [ "obj-35", 2 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-36", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-44", 0 ],
                                                                                    "source": [ "obj-42", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-35", 0 ],
                                                                                    "source": [ "obj-44", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-25", 0 ],
                                                                                    "source": [ "obj-46", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-26", 0 ],
                                                                                    "source": [ "obj-46", 2 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-27", 0 ],
                                                                                    "source": [ "obj-46", 3 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-28", 0 ],
                                                                                    "source": [ "obj-46", 4 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-31", 0 ],
                                                                                    "source": [ "obj-46", 5 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-32", 0 ],
                                                                                    "source": [ "obj-46", 6 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-33", 0 ],
                                                                                    "source": [ "obj-46", 7 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-37", 0 ],
                                                                                    "source": [ "obj-46", 8 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-38", 0 ],
                                                                                    "source": [ "obj-46", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-48", 0 ],
                                                                                    "source": [ "obj-47", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-46", 0 ],
                                                                                    "source": [ "obj-48", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-47", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 783.25, 219.0, 113.5, 22.0 ],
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
                                                                    "patching_rect": [ 110.5, 418.0, 30.0, 30.0 ],
                                                                    "varname": "maxmcpid-268"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-45",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "bang" ],
                                                                    "patching_rect": [ 1016.0, 144.0, 22.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 1016.0, 21.0, 30.0, 30.0 ],
                                                                    "varname": "maxmcpid-266"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-7",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-263"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-257"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 727.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-253"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-247"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 648.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-243"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-237"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 568.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-233"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-227"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 489.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-223"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-217"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 412.5, 359.0, 71.0, 22.0 ],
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
                                                                    "patching_rect": [ 149.0, 21.0, 151.0, 47.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-212"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-206"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 335.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-202"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-196"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 260.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-192"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-186"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 185.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-182"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-176"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 110.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 100.0, 21.0, 30.0, 30.0 ],
                                                                    "varname": "maxmcpid-174"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-1",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 10,
                                                                    "numoutlets": 10,
                                                                    "outlettype": [ "", "", "", "", "", "", "", "", "", "" ],
                                                                    "patching_rect": [ 110.5, 144.0, 490.0, 22.0 ],
                                                                    "text": "routepass restarted start stop terminated processStatus npm status manager debug_break",
                                                                    "varname": "maxmcpid-173"
                                                                }
                                                            }
                                                        ],
                                                        "lines": [
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-10", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 2 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-11", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 3 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-3", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 4 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 8 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 8 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 7 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 7 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 6 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 6 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 5 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 5 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 4 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 4 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 3 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 3 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 2 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 2 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 1 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 1 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 0 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-4", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 5 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-5", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 6 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-6", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 7 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-7", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 8 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-8", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-9", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 1 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-10", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-11", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-45", 0 ],
                                                                    "source": [ "obj-12", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-1", 0 ],
                                                                    "source": [ "obj-2", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-3", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-10", 1 ],
                                                                    "source": [ "obj-39", 2 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-11", 1 ],
                                                                    "source": [ "obj-39", 3 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-3", 1 ],
                                                                    "source": [ "obj-39", 4 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-4", 1 ],
                                                                    "source": [ "obj-39", 5 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-5", 1 ],
                                                                    "source": [ "obj-39", 6 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-6", 1 ],
                                                                    "source": [ "obj-39", 7 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-7", 1 ],
                                                                    "source": [ "obj-39", 8 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-8", 1 ],
                                                                    "source": [ "obj-39", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-9", 1 ],
                                                                    "source": [ "obj-39", 1 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-4", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 9 ],
                                                                    "source": [ "obj-45", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-5", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-6", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-7", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-8", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-9", 0 ]
                                                                }
                                                            }
                                                        ]
                                                    },
                                                    "patching_rect": [ 330.0, 275.0, 113.0, 22.0 ],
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
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 584.0, 321.0, 71.0, 22.0 ],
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
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 302.0, 238.0, 29.5, 22.0 ],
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
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 376.0, 321.0, 198.0, 22.0 ],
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
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 298.0, 183.0, 79.0, 22.0 ],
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
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 50.0, 211.0, 60.0, 22.0 ],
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
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 189.0, 183.0, 92.0, 22.0 ],
                                                    "text": "route command",
                                                    "varname": "maxmcpid-166"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "color": [ 0.993703722953796, 0.693519413471222, 0.151275768876076, 1.0 ],
                                                    "id": "obj-37",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 115.0, 100.0, 168.0, 22.0 ],
                                                    "saved_object_attributes": {
                                                        "autostart": 0,
                                                        "defer": 0,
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
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 93.0, 183.0, 79.0, 22.0 ],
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
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 115.0, 40.0, 30.0, 30.0 ],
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
                                                    "patching_rect": [ 243.0, 435.0, 30.0, 30.0 ],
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
                                                    "patching_rect": [ 322.5, 423.0, 30.0, 30.0 ],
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
                                                    "patching_rect": [ 102.0, 423.0, 30.0, 30.0 ],
                                                    "varname": "maxmcpid-160"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-37", 0 ],
                                                    "source": [ "obj-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-8", 1 ],
                                                    "source": [ "obj-15", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-6", 0 ],
                                                    "source": [ "obj-16", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-8", 0 ],
                                                    "source": [ "obj-16", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-6", 0 ],
                                                    "source": [ "obj-22", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-6", 0 ],
                                                    "source": [ "obj-31", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-16", 0 ],
                                                    "source": [ "obj-35", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-4", 0 ],
                                                    "source": [ "obj-36", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-35", 0 ],
                                                    "source": [ "obj-37", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-36", 0 ],
                                                    "order": 0,
                                                    "source": [ "obj-37", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-38", 0 ],
                                                    "order": 1,
                                                    "source": [ "obj-37", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-45", 0 ],
                                                    "order": 2,
                                                    "source": [ "obj-37", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-4", 0 ],
                                                    "source": [ "obj-38", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-2", 0 ],
                                                    "source": [ "obj-45", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-6", 0 ],
                                                    "source": [ "obj-8", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 15.0, 119.6875, 103.0, 22.0 ],
                                    "text": "p MaxMSP-Agent",
                                    "varname": "maxmcpid-159"
                                }
                            },
                            {
                                "box": {
                                    "color": [ 0.988235294117647, 0.745098039215686, 0.388235294117647, 1.0 ],
                                    "filename": "max_mcp_v8_add_on.js",
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 165.0, 208.75, 155.0, 22.0 ],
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
                                        "rect": [ 59.0, 119.0, 1000.0, 780.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 400.0, 176.5, 124.0, 22.0 ],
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
                                                    "outlettype": [ "bang", "bang" ],
                                                    "patching_rect": [ 351.0, 141.5, 62.0, 22.0 ],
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
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 164.0, 165.0, 134.0, 35.0 ],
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
                                                    "outlettype": [ "", "", "", "" ],
                                                    "patching_rect": [ 50.0, 100.0, 161.0, 22.0 ],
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
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 50.0, 165.0, 84.0, 35.0 ],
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
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 50.0, 40.0, 30.0, 30.0 ],
                                                    "varname": "maxmcpid-152"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-4", 0 ],
                                                    "source": [ "obj-25", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-18", 0 ],
                                                    "source": [ "obj-34", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-2", 0 ],
                                                    "source": [ "obj-34", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-25", 0 ],
                                                    "source": [ "obj-34", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-34", 0 ],
                                                    "source": [ "obj-46", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 15.0, 540.0, 46.0, 22.0 ],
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
                                    "patching_rect": [ 57.1875, 254.0625, 159.0, 22.0 ],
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
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 165.0, 58.75, 59.0, 22.0 ],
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
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 90.0, 58.75, 65.0, 22.0 ],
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
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 15.0, 58.75, 66.0, 22.0 ],
                                    "text": "script start",
                                    "varname": "maxmcpid-145"
                                }
                            },
                            {
                                "box": {
                                    "color": [ 0.905882352941176, 0.709803921568627, 0.341176470588235, 1.0 ],
                                    "id": "obj-7",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "", "" ],
                                    "patching_rect": [ 99.375, 165.0, 85.0, 22.0 ],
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
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 15.0, 299.375, 277.0, 220.0 ],
                                    "rendermode": 0,
                                    "url": "file://n4m.monitor.html",
                                    "varname": "maxmcpid-143"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-12", 0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "source": [ "obj-12", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "midpoints": [ 99.5, 105.0, 24.5, 105.0 ],
                                    "source": [ "obj-28", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "midpoints": [ 310.5, 244.3030303030303, 330.0, 244.3030303030303, 330.0, 105.0, 24.5, 105.0 ],
                                    "source": [ "obj-3", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-47", 0 ],
                                    "source": [ "obj-33", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "midpoints": [ 174.5, 105.0, 24.5, 105.0 ],
                                    "source": [ "obj-44", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "obj-7", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "midpoints": [ 141.875, 198.0, 329.87878787878753, 198.0, 329.87878787878753, 105.4848484848485, 24.5, 105.4848484848485 ],
                                    "source": [ "obj-7", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-33", 0 ],
                                    "source": [ "obj-8", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-48", 0 ],
                                    "source": [ "obj-8", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-7", 0 ],
                                    "source": [ "obj-8", 2 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 15.0, 45.0, 101.0, 22.0 ],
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
                        "rect": [ 0.0, 26.0, 1306.0, 895.0 ],
                        "showontab": 2,
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 159.0, 75.0, 58.0, 22.0 ],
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
                                    "patching_rect": [ 15.0, 15.0, 372.0, 48.0 ],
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
                                    "outlettype": [ "" ],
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
                                        "rect": [ 0.0, 0.0, 1000.0, 780.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-15",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 172.0, 100.0, 122.0, 22.0 ],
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
                                                    "outlettype": [ "" ],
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
                                                        "rect": [ 300.0, 126.0, 1094.0, 543.0 ],
                                                        "boxes": [
                                                            {
                                                                "box": {
                                                                    "id": "obj-39",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 10,
                                                                    "numoutlets": 9,
                                                                    "outlettype": [ "", "", "", "", "", "", "", "", "" ],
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
                                                                        "rect": [ 84.0, 129.0, 833.0, 824.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-5",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 50.0, 428.0, 37.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 50.0, 496.0, 79.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 50.0, 465.0, 47.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "", "", "", "", "", "", "" ],
                                                                                    "patching_rect": [ 50.0, 529.0, 103.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 50.0, 142.0, 29.5, 22.0 ],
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
                                                                                    "outlettype": [ "list" ],
                                                                                    "patching_rect": [ 50.0, 100.0, 103.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 50.0, 394.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "int", "bang", "int" ],
                                                                                    "patching_rect": [ 50.0, 184.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 78.0, 272.0, 63.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 50.0, 318.0, 39.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 78.0, 234.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 50.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "bang" ],
                                                                                    "patching_rect": [ 423.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 99.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 134.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 169.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 204.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 239.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 274.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 309.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 344.0, 40.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 86.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 121.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 156.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 191.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 226.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 261.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 296.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 331.0, 606.0, 30.0, 30.0 ],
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
                                                                                    "patching_rect": [ 50.0, 606.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-111"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 0 ],
                                                                                    "source": [ "obj-14", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-36", 0 ],
                                                                                    "source": [ "obj-16", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 1 ],
                                                                                    "source": [ "obj-17", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 2 ],
                                                                                    "source": [ "obj-18", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 3 ],
                                                                                    "source": [ "obj-19", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 4 ],
                                                                                    "source": [ "obj-20", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 5 ],
                                                                                    "source": [ "obj-21", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 6 ],
                                                                                    "source": [ "obj-22", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 7 ],
                                                                                    "source": [ "obj-23", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-42", 8 ],
                                                                                    "source": [ "obj-24", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-34", 0 ],
                                                                                    "source": [ "obj-29", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-29", 1 ],
                                                                                    "midpoints": [ 59.5, 350.0, 187.0, 350.0, 187.0, 223.0, 106.5, 223.0 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-30", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-36", 1 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-30", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-30", 1 ],
                                                                                    "source": [ "obj-34", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-29", 0 ],
                                                                                    "source": [ "obj-35", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-30", 0 ],
                                                                                    "source": [ "obj-35", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-34", 1 ],
                                                                                    "source": [ "obj-35", 2 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-36", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-44", 0 ],
                                                                                    "source": [ "obj-42", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-35", 0 ],
                                                                                    "source": [ "obj-44", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-25", 0 ],
                                                                                    "source": [ "obj-46", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-26", 0 ],
                                                                                    "source": [ "obj-46", 2 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-27", 0 ],
                                                                                    "source": [ "obj-46", 3 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-28", 0 ],
                                                                                    "source": [ "obj-46", 4 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-31", 0 ],
                                                                                    "source": [ "obj-46", 5 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-32", 0 ],
                                                                                    "source": [ "obj-46", 6 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-33", 0 ],
                                                                                    "source": [ "obj-46", 7 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-37", 0 ],
                                                                                    "source": [ "obj-46", 8 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-38", 0 ],
                                                                                    "source": [ "obj-46", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-48", 0 ],
                                                                                    "source": [ "obj-47", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-46", 0 ],
                                                                                    "source": [ "obj-48", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-47", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 783.25, 219.0, 113.5, 22.0 ],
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
                                                                    "patching_rect": [ 110.5, 418.0, 30.0, 30.0 ],
                                                                    "varname": "maxmcpid-109"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-45",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "bang" ],
                                                                    "patching_rect": [ 1016.0, 144.0, 22.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 1016.0, 21.0, 30.0, 30.0 ],
                                                                    "varname": "maxmcpid-107"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-7",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-104"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-98"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 727.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-94"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-88"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 648.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-84"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-78"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 568.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-74"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-68"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 489.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-64"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-58"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 412.5, 359.0, 71.0, 22.0 ],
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
                                                                    "patching_rect": [ 149.0, 21.0, 151.0, 47.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-53"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-47"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 335.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-43"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-37"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 260.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-33"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-27"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 185.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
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
                                                                        "rect": [ 963.0, 462.0, 640.0, 480.0 ],
                                                                        "boxes": [
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-9",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 122.0, 55.0, 22.0 ],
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
                                                                                    "patching_rect": [ 243.0, 335.0, 30.0, 30.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 243.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-23"
                                                                                }
                                                                            },
                                                                            {
                                                                                "box": {
                                                                                    "id": "obj-1",
                                                                                    "maxclass": "newobj",
                                                                                    "numinlets": 2,
                                                                                    "numoutlets": 2,
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 243.0, 162.0, 38.0, 22.0 ],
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
                                                                                    "outlettype": [ "dictionary", "", "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 273.0, 50.5, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 234.0, 86.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "" ],
                                                                                    "patching_rect": [ 98.0, 200.0, 91.0, 22.0 ],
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
                                                                                    "outlettype": [ "", "", "" ],
                                                                                    "patching_rect": [ 98.0, 162.0, 111.0, 22.0 ],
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
                                                                                    "outlettype": [ "" ],
                                                                                    "patching_rect": [ 98.0, 48.0, 30.0, 30.0 ],
                                                                                    "varname": "maxmcpid-17"
                                                                                }
                                                                            }
                                                                        ],
                                                                        "lines": [
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-8", 0 ],
                                                                                    "source": [ "obj-1", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 0 ],
                                                                                    "source": [ "obj-2", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 1 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-4", 0 ],
                                                                                    "source": [ "obj-3", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-5", 0 ],
                                                                                    "source": [ "obj-4", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-6", 0 ],
                                                                                    "source": [ "obj-5", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-1", 1 ],
                                                                                    "order": 0,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-9", 0 ],
                                                                                    "order": 1,
                                                                                    "source": [ "obj-7", 0 ]
                                                                                }
                                                                            },
                                                                            {
                                                                                "patchline": {
                                                                                    "destination": [ "obj-3", 0 ],
                                                                                    "source": [ "obj-9", 1 ]
                                                                                }
                                                                            }
                                                                        ]
                                                                    },
                                                                    "patching_rect": [ 110.5, 359.0, 71.0, 22.0 ],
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
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 100.0, 21.0, 30.0, 30.0 ],
                                                                    "varname": "maxmcpid-15"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "obj-1",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 10,
                                                                    "numoutlets": 10,
                                                                    "outlettype": [ "", "", "", "", "", "", "", "", "", "" ],
                                                                    "patching_rect": [ 110.5, 144.0, 490.0, 22.0 ],
                                                                    "text": "routepass restarted start stop terminated processStatus npm status manager debug_break",
                                                                    "varname": "maxmcpid-14"
                                                                }
                                                            }
                                                        ],
                                                        "lines": [
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-10", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 2 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-11", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 3 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-3", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 4 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 8 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 8 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 7 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 7 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 6 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 6 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 5 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 5 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 4 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 4 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 3 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 3 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 2 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 2 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 1 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 1 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 0 ],
                                                                    "order": 0,
                                                                    "source": [ "obj-1", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-4", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 5 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-5", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 6 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-6", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 7 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-7", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 8 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-8", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-9", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "obj-1", 1 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-10", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-11", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-45", 0 ],
                                                                    "source": [ "obj-12", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-1", 0 ],
                                                                    "source": [ "obj-2", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-3", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-10", 1 ],
                                                                    "source": [ "obj-39", 2 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-11", 1 ],
                                                                    "source": [ "obj-39", 3 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-3", 1 ],
                                                                    "source": [ "obj-39", 4 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-4", 1 ],
                                                                    "source": [ "obj-39", 5 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-5", 1 ],
                                                                    "source": [ "obj-39", 6 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-6", 1 ],
                                                                    "source": [ "obj-39", 7 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-7", 1 ],
                                                                    "source": [ "obj-39", 8 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-8", 1 ],
                                                                    "source": [ "obj-39", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-9", 1 ],
                                                                    "source": [ "obj-39", 1 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-4", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-39", 9 ],
                                                                    "source": [ "obj-45", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-5", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-6", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-7", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-8", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "obj-49", 0 ],
                                                                    "source": [ "obj-9", 0 ]
                                                                }
                                                            }
                                                        ]
                                                    },
                                                    "patching_rect": [ 78.0, 137.0, 113.0, 22.0 ],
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
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 332.0, 183.0, 71.0, 22.0 ],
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
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 50.0, 100.0, 29.5, 22.0 ],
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
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 124.0, 183.0, 198.0, 22.0 ],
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
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 50.0, 40.0, 30.0, 30.0 ],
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
                                                    "patching_rect": [ 140.0, 265.0, 30.0, 30.0 ],
                                                    "varname": "maxmcpid-8"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-2", 1 ],
                                                    "source": [ "obj-15", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-2", 0 ],
                                                    "source": [ "obj-16", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "source": [ "obj-16", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "source": [ "obj-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "source": [ "obj-22", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-16", 0 ],
                                                    "source": [ "obj-3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "source": [ "obj-31", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 164.0, 270.0, 75.0, 22.0 ],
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
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 164.0, 315.0, 400.0, 220.0 ],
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
                                    "patching_rect": [ 15.0, 120.0, 86.0, 34.0 ],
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
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 15.0, 165.0, 106.0, 22.0 ],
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
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 159.0, 165.0, 98.0, 22.0 ],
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
                                    "patching_rect": [ 159.0, 120.0, 222.0, 34.0 ],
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
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 15.0, 225.0, 168.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "autostart": 0,
                                        "defer": 0,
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
                                    "destination": [ "obj-6", 0 ],
                                    "source": [ "obj-1", 1 ]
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
                                    "destination": [ "obj-33", 0 ],
                                    "source": [ "obj-6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "source": [ "obj-7", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-1", 0 ],
                                    "midpoints": [ 168.5, 210.0, 24.5, 210.0 ],
                                    "source": [ "obj-8", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 15.0, 15.0, 49.0, 22.0 ],
                    "text": "p install",
                    "varname": "maxmcpid-0"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "midpoints": [ 264.5, 54.0, 144.5, 54.0 ],
                    "source": [ "obj-19", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "source": [ "obj-21", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-1::obj-37": [
                "Sequencer Run",
                "Sequencer Run",
                0
            ],
            "obj-1::obj-39": [
                "Sequencer BPM",
                "Sequencer BPM",
                0
            ],
            "obj-1::obj-73": [
                "Clear Grid",
                "Clear Grid",
                0
            ],
            "obj-1::obj-75": [
                "Export Patterns",
                "Export Patterns",
                0
            ],
            "obj-1::obj-76": [
                "Import Patterns",
                "Import Patterns",
                0
            ],
            "obj-1::obj-92": [
                "Save Kit Dump",
                "Save Kit Dump",
                0
            ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [
                        "-",
                        "-",
                        "-",
                        "-",
                        "-",
                        "-",
                        "-",
                        "-"
                    ],
                    "buttons": [
                        "-",
                        "-",
                        "-",
                        "-",
                        "-",
                        "-",
                        "-",
                        "-"
                    ]
                }
            },
            "parameter_overrides": {},
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}