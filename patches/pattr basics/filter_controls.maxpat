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
        "rect": [ 59.0, 106.0, 1000.0, 653.0 ],
        "openinpresentation": 1,
        "boxes": [
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 15.0, 15.0, 56.0, 22.0 ],
                    "restore": {
                        "cutoff": [ 0 ]
                    },
                    "restore_extra": {
                        "cutoff": {
                            "id": "obj-1"
                        }
                    },
                    "text": "autopattr",
                    "varname": "u734006330"
                }
            },
            {
                "box": {
                    "id": "obj-1",
                    "maxclass": "dial",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "float" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 15.0, 45.0, 40.0, 40.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 15.0, 15.0, 40.0, 40.0 ],
                    "varname": "cutoff"
                }
            }
        ],
        "lines": [],
        "autosave": 0
    }
}