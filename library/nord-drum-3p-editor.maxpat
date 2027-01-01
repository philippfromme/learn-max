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
        "rect": [ 34.0, 77.0, 1852.0, 921.0 ],
        "openinpresentation": 1,
        "boxes": [
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 10.0,
                    "id": "obj-30",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 14.0, 8.0, 166.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 2.242152466367713, 1.7937219730941705, 80.0, 18.0 ],
                    "text": "Nord Drum 3P",
                    "textcolor": [ 0.0, 0.0, 0.0, 1.0 ]
                }
            },
            {
                "box": {
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-1",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "nord-drum-3p-kit.maxpat",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "offset": [ 0.0, 0.0 ],
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 4.0, 4.0, 680.0, 42.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 5.2427267854097295, 19.730941704035875, 656.6039631100606, 45.644599303135884 ],
                    "varname": "kit",
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "args": [ "editor" ],
                    "bgmode": 0,
                    "border": 0,
                    "clickthrough": 0,
                    "enablehscroll": 0,
                    "enablevscroll": 0,
                    "id": "obj-2",
                    "lockeddragscroll": 0,
                    "lockedsize": 0,
                    "maxclass": "bpatcher",
                    "name": "nord-drum-3p-remote.maxpat",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "offset": [ 0.0, 0.0 ],
                    "patching_rect": [ 4.0, 50.0, 680.0, 216.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 4.0, 68.60986547085201, 681.5875831485588, 237.47228381374725 ],
                    "varname": "voice",
                    "viewvisibility": 1
                }
            },
            {
                "box": {
                    "comment": "Nord commands including param, kit, loadkit, port and inputport",
                    "id": "obj-3",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 19.0, 495.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "comment": "MIDI note number for audition or sequencing",
                    "id": "obj-4",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 591.0, 495.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "newobj",
                    "numinlets": 6,
                    "numoutlets": 6,
                    "outlettype": [ "", "", "", "", "", "" ],
                    "patching_rect": [ 19.0, 534.0, 204.0, 22.0 ],
                    "text": "route note port inputport arm capture"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 181.0, 570.0, 88.0, 22.0 ],
                    "text": "prepend port"
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 282.0, 570.0, 88.0, 22.0 ],
                    "text": "prepend port"
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "maxclass": "newobj",
                    "numinlets": 6,
                    "numoutlets": 6,
                    "outlettype": [ "", "", "", "", "", "" ],
                    "patching_rect": [ 19.0, 606.0, 411.0, 22.0 ],
                    "text": "routepass loadkit savekit library open_dump write_dump"
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 19.0, 667.0, 182.0, 22.0 ],
                    "text": "midiout \"Steinberg UR44-1\""
                }
            },
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 217.0, 667.0, 182.0, 22.0 ],
                    "text": "midiin \"Steinberg UR44-1\""
                }
            },
            {
                "box": {
                    "id": "obj-11",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "int", "int" ],
                    "patching_rect": [ 418.0, 667.0, 176.0, 22.0 ],
                    "text": "ctlin \"Steinberg UR44-1\""
                }
            },
            {
                "box": {
                    "id": "obj-12",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "" ],
                    "patching_rect": [ 418.0, 705.0, 72.0, 22.0 ],
                    "text": "buddy 3"
                }
            },
            {
                "box": {
                    "id": "obj-13",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 418.0, 740.0, 77.0, 22.0 ],
                    "text": "pack i i i"
                }
            },
            {
                "box": {
                    "id": "obj-14",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 418.0, 777.0, 110.0, 22.0 ],
                    "text": "midi $3 $2 $1"
                }
            },
            {
                "box": {
                    "id": "obj-15",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 8,
                    "outlettype": [ "", "", "", "int", "int", "", "int", "" ],
                    "patching_rect": [ 217.0, 705.0, 75.0, 22.0 ],
                    "text": "midiparse"
                }
            },
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 2,
                    "outlettype": [ "float", "float" ],
                    "patching_rect": [ 591.0, 534.0, 108.0, 22.0 ],
                    "text": "makenote 100 50"
                }
            },
            {
                "box": {
                    "id": "obj-17",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 0,
                    "patching_rect": [ 593.0, 667.0, 192.0, 22.0 ],
                    "text": "noteout \"Steinberg UR44-1\""
                }
            },
            {
                "box": {
                    "id": "obj-18",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 590.0, 570.0, 106.0, 22.0 ],
                    "text": "patcherargs 11"
                }
            },
            {
                "box": {
                    "id": "obj-19",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 590.0, 606.0, 72.0, 22.0 ],
                    "text": "unpack i"
                }
            },
            {
                "box": {
                    "id": "obj-20",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 609.0, 705.0, 152.0, 22.0 ],
                    "text": "prepend global_channel"
                }
            },
            {
                "box": {
                    "comment": "Incoming CC list: value, CC, channel",
                    "id": "obj-21",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 25.0, 817.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "comment": "Incoming Program Change",
                    "id": "obj-22",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 169.0, 817.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "comment": "Kit status",
                    "id": "obj-23",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 318.0, 817.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "comment": "SysEx byte count",
                    "id": "obj-24",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 449.0, 817.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-25",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 375.0, 534.0, 48.0, 22.0 ],
                    "text": "arm"
                }
            },
            {
                "box": {
                    "id": "obj-26",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 437.0, 534.0, 75.0, 22.0 ],
                    "text": "route bang"
                }
            },
            {
                "box": {
                    "id": "obj-27",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 437.0, 570.0, 63.0, 22.0 ],
                    "text": "capture"
                }
            },
            {
                "box": {
                    "id": "obj-28",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 437.0, 606.0, 106.0, 22.0 ],
                    "text": "prepend capture"
                }
            },
            {
                "box": {
                    "background": 1,
                    "bgcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1 ],
                    "id": "obj-29",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 6.0, 6.0, 676.0, 38.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 5.2427267854097295, 20.62780269058296, 675.245078092639, 44.84304932735426 ],
                    "rounded": 6,
                    "varname": "kit_surface"
                }
            },
            {
                "box": {
                    "background": 1,
                    "bgcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1 ],
                    "id": "obj-31",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 0.0, 0.0, 688.0, 270.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 0.0, 0.0, 685.5875831485588, 310.42128603104214 ],
                    "rounded": 10,
                    "varname": "editor_chassis"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-1", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-23", 0 ],
                    "source": [ "obj-1", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-24", 0 ],
                    "source": [ "obj-1", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "order": 1,
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-15", 0 ],
                    "order": 0,
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 2 ],
                    "source": [ "obj-11", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 1 ],
                    "source": [ "obj-11", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 0 ],
                    "source": [ "obj-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-13", 2 ],
                    "source": [ "obj-12", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-13", 1 ],
                    "source": [ "obj-12", 1 ]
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
                    "order": 0,
                    "source": [ "obj-13", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-21", 0 ],
                    "order": 1,
                    "source": [ "obj-13", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-14", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-22", 0 ],
                    "source": [ "obj-15", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-17", 1 ],
                    "source": [ "obj-16", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-17", 0 ],
                    "source": [ "obj-16", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-19", 0 ],
                    "source": [ "obj-18", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-17", 2 ],
                    "order": 0,
                    "source": [ "obj-19", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "order": 1,
                    "source": [ "obj-19", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-20", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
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
                    "destination": [ "obj-28", 0 ],
                    "source": [ "obj-26", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-27", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-28", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "source": [ "obj-3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-16", 0 ],
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-16", 0 ],
                    "source": [ "obj-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-25", 0 ],
                    "source": [ "obj-5", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-26", 0 ],
                    "source": [ "obj-5", 4 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-5", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "source": [ "obj-5", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-8", 0 ],
                    "source": [ "obj-5", 5 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-17", 0 ],
                    "order": 0,
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "order": 2,
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "order": 1,
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 0 ],
                    "order": 1,
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "order": 0,
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-8", 4 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-8", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-8", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-8", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-1", 0 ],
                    "source": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-8", 5 ]
                }
            }
        ],
        "parameters": {
            "obj-2::obj-105": [ "Editor Delay Time Readback", "Delay Time", 0 ],
            "obj-2::obj-16": [ "Tone Pitch", "Tone Pitch", 0 ],
            "obj-2::obj-18": [ "Noise Filter Type", "Noise Filter Type", 0 ],
            "obj-2::obj-2": [ "Pad", "Pad", 0 ],
            "obj-2::obj-21": [ "Section", "Section", 0 ],
            "obj-2::obj-24": [ "Tone Level", "Tone Level", 0 ],
            "obj-2::obj-26": [ "Tone Freq", "Tone Freq", 0 ],
            "obj-2::obj-28": [ "Tone Dyn Filter", "Tone Dyn Filter", 0 ],
            "obj-2::obj-3": [ "Tone Decay", "Tone Decay", 0 ],
            "obj-2::obj-30": [ "Bend Amount", "Bend Amount", 0 ],
            "obj-2::obj-32": [ "Bend Time", "Bend Time", 0 ],
            "obj-2::obj-34": [ "Noise Dyn Filter", "Noise Dyn Filter", 0 ],
            "obj-2::obj-36": [ "Resonance", "Resonance", 0 ],
            "obj-2::obj-38": [ "Noise Decay", "Noise Decay", 0 ],
            "obj-2::obj-4": [ "Noise Level", "Noise Level", 0 ],
            "obj-2::obj-40": [ "Click Level", "Click Level", 0 ],
            "obj-2::obj-42": [ "Pad Level", "Pad Level", 0 ],
            "obj-2::obj-44": [ "Pan", "Pan", 0 ],
            "obj-2::obj-46": [ "EQ Freq", "EQ Freq", 0 ],
            "obj-2::obj-48": [ "EQ Gain", "EQ Gain", 0 ],
            "obj-2::obj-5": [ "Noise Filter Freq", "Filter Freq", 0 ],
            "obj-2::obj-50": [ "Dist Amount", "Dist Amount", 0 ],
            "obj-2::obj-52": [ "Delay Amount", "Delay Amount", 0 ],
            "obj-2::obj-54": [ "Reverb Amount", "Reverb Amount", 0 ],
            "obj-2::obj-56": [ "Delay Rate", "Delay Rate", 0 ],
            "obj-2::obj-58": [ "Delay Feedback", "Delay Feedback", 0 ],
            "obj-2::obj-60": [ "Reverb Color", "Reverb Color", 0 ],
            "obj-2::obj-63": [ "Randomize Voice", "Randomize Voice", 0 ],
            "obj-2::obj-65": [ "Remote Commands", "Commands", 0 ],
            "obj-2::obj-68": [ "Editor Noise Filter Freq", "Filter Freq", 0 ],
            "obj-2::obj-69": [ "Editor Resonance", "Resonance", 0 ],
            "obj-2::obj-70": [ "Editor Noise Dyn Filter", "Dynamics", 0 ],
            "obj-2::obj-71": [ "Editor Noise Decay", "Decay", 0 ],
            "obj-2::obj-72": [ "Editor Noise Level", "Level", 0 ],
            "obj-2::obj-74": [ "Editor Click Level", "Level", 0 ],
            "obj-2::obj-76": [ "Editor Delay Amount", "Delay", 0 ],
            "obj-2::obj-77": [ "Editor Reverb Amount", "Reverb", 0 ],
            "obj-2::obj-79": [ "Editor Tone Freq", "Freq", 0 ],
            "obj-2::obj-80": [ "Editor Tone Pitch", "Pitch", 0 ],
            "obj-2::obj-81": [ "Editor Tone Decay", "Decay", 0 ],
            "obj-2::obj-82": [ "Editor Tone Dyn Filter", "Dynamics", 0 ],
            "obj-2::obj-83": [ "Editor Bend Amount", "Bend", 0 ],
            "obj-2::obj-84": [ "Editor Bend Time", "Bend Time", 0 ],
            "obj-2::obj-86": [ "Editor Tone Level", "Tone", 0 ],
            "obj-2::obj-87": [ "Editor Pad Level", "Level", 0 ],
            "obj-2::obj-88": [ "Editor Pan", "Pan", 0 ],
            "obj-2::obj-90": [ "Editor EQ Freq", "Freq", 0 ],
            "obj-2::obj-91": [ "Editor EQ Gain", "Gain", 0 ],
            "obj-2::obj-92": [ "Editor Dist Amount", "Distortion", 0 ],
            "obj-2::obj-94": [ "Editor Delay Rate", "Delay Rate", 0 ],
            "obj-2::obj-95": [ "Editor Delay Feedback", "Feedback", 0 ],
            "obj-2::obj-96": [ "Editor Reverb Color", "Rev Color", 0 ],
            "obj-2::obj-97": [ "Editor Voice", "Voice", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "parameter_overrides": {
                "obj-2::obj-94": {
                    "parameter_shortname": "Delay Rate"
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}