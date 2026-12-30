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
            80,
            80,
            680,
            510
        ],
        "openinpresentation": 1,
        "boxes": [
            {
                "box": {
                    "id": "obj-1",
                    "maxclass": "inlet",
                    "patching_rect": [
                        10,
                        112,
                        30,
                        30
                    ],
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "index": 1,
                    "comment": "Kit commands and raw MIDI input"
                }
            },
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "v8.codebox",
                    "patching_rect": [
                        10,
                        220,
                        540,
                        175
                    ],
                    "fontface": 0,
                    "code": "inlets = 1;\noutlets = 5;\n\nconst header = [0xf0, 0x33, 0x7f, 0x1a, 8, 5, 6, 0, 0, 1];\nconst firstPadOffset = 50;\nconst padBlockSize = 40;\nconst toneDecayOffset = 16;\nlet folder = \"\";\nlet presets = new Map();\nlet ids = [];\nlet frame = null;\nlet pending = null;\nlet captured = null;\n\nfunction init() {\n    if (folder) return;\n    for (let patcher = this.patcher; patcher; patcher = patcher.parentpatcher) {\n        const path = (patcher.filepath || \"\").replace(/\\\\/g, \"/\");\n        if (!path.includes(\"/\")) continue;\n        const base = path.slice(0, path.lastIndexOf(\"/\"));\n        for (const candidate of [base + \"/nord-kits\", base + \"/../../library/nord-kits\"]) {\n            const index = readIndex(candidate);\n            if (index) {\n                folder = candidate;\n                populate(index);\n                return;\n            }\n        }\n    }\n    status(\"Kit library missing · send library <folder>\");\n}\n\nfunction library(...parts) {\n    const candidate = parts.join(\" \").replace(/\\\\/g, \"/\").replace(/\\/$/, \"\");\n    const index = readIndex(candidate);\n    if (!index) {\n        status(\"Could not open nord-kits.json\");\n        return;\n    }\n    folder = candidate;\n    populate(index);\n}\n\nfunction readIndex(path) {\n    const file = new File(path + \"/nord-kits.json\", \"read\");\n    if (!file.isopen) return null;\n    try {\n        const chunks = [];\n        while (file.position < file.eof) {\n            const chunk = file.readstring(Math.min(4096, file.eof - file.position));\n            if (!chunk.length) return null;\n            chunks.push(chunk);\n        }\n        const index = JSON.parse(chunks.join(\"\"));\n        return index && typeof index === \"object\" && !Array.isArray(index) ? index : null;\n    } catch (error) {\n        return null;\n    } finally {\n        file.close();\n    }\n}\nreadIndex.local = 1;\n\nfunction listPresets(index) {\n    const entries = new Map(Object.entries(index));\n    const directory = new Folder(folder);\n    try {\n        while (!directory.end) {\n            const filename = directory.filename;\n            const match = filename && /^([a-z0-9][a-z0-9 _-]{0,63})\\.syx$/i.exec(filename);\n            if (match && !hasName(entries, match[1])) entries.set(match[1], { filename });\n            directory.next();\n        }\n    } finally {\n        directory.close();\n    }\n    return entries;\n}\nlistPresets.local = 1;\n\nfunction populate(index, selected) {\n    presets = listPresets(index);\n    ids = Array.from(presets.keys()).sort((a, b) => a.localeCompare(b));\n    outlet(0, \"clear\");\n    outlet(0, \"append\", \"Select a kit\");\n    for (const id of ids) outlet(0, \"append\", id);\n    outlet(0, \"set\", selected && presets.has(selected) ? ids.indexOf(selected) + 1 : 0);\n    status(ids.length + \" kits\");\n}\npopulate.local = 1;\n\nfunction select(index) {\n    if (index > 0 && index <= ids.length) loadkit(ids[index - 1]);\n}\n\nfunction loadkit(...parts) {\n    const requested = parts.join(\" \");\n    const id = ids.find(candidate => candidate.toLowerCase() === requested.toLowerCase());\n    if (!id) {\n        status(\"Unknown kit · \" + requested);\n        return;\n    }\n    const kit = presets.get(id);\n    const bytes = typeof kit === \"string\" && /^[0-9a-f]{590}$/.test(kit)\n        ? kit.match(/../g).map(pair => parseInt(pair, 16))\n        : kit?.filename ? readDump(folder + \"/\" + kit.filename) : null;\n    if (!validDump(bytes)) {\n        status(\"Invalid kit dump · \" + id);\n        return;\n    }\n    for (const byte of bytes) outlet(2, byte);\n    outlet(0, \"set\", ids.indexOf(id) + 1);\n    const mapped = applyKit(bytes);\n    status(\"Sent \" + id + \" · \" + mapped + \" of 6 Tone Decay values\");\n}\n\nfunction capture(...parts) {\n    const id = parts.join(\" \").trim() || \"Capture \" + new Date().toISOString().replace(/[:.]/g, \"-\");\n    beginCapture(id);\n}\n\nfunction savekit(...parts) {\n    beginCapture(parts.join(\" \").trim());\n}\n\nfunction savekit_dialog(...parts) {\n    // Max's dialog prefixes its text with the symbol message selector.\n    if (parts[0] === \"symbol\") parts.shift();\n    savekit(...parts);\n}\n\nfunction beginCapture(id) {\n    pending = null;\n    frame = null;\n    if (!folder) {\n        status(\"Load a kit library before capturing\");\n        return;\n    }\n    if (!/^[a-z0-9][a-z0-9 _-]{0,63}$/i.test(id)) {\n        status(\"Use letters, numbers, spaces, hyphens or underscores for the kit name\");\n        return;\n    }\n    if (/^(con|prn|aux|nul|com[0-9]|lpt[0-9])$/i.test(id)) {\n        status(\"Choose a different kit name\");\n        return;\n    }\n    if (hasName(presets, id)) {\n        status(\"Kit name already exists · \" + id);\n        return;\n    }\n    pending = { id, folder };\n    outlet(4, 0);\n    status(\"Use Send Dump on the Nord to save \" + id);\n}\nbeginCapture.local = 1;\n\nfunction hasName(entries, name) {\n    const lowercase = name.toLowerCase();\n    for (const id of entries.keys()) {\n        if (id.toLowerCase() === lowercase) return true;\n    }\n    return false;\n}\nhasName.local = 1;\n\nfunction arm() {\n    pending = {};\n    frame = null;\n    outlet(4, 0);\n    status(\"Waiting for Send Dump on the Nord\");\n}\n\nfunction msg_int(byte) {\n    if (byte === 0xf0) {\n        frame = [byte];\n        return;\n    }\n    if (!frame || byte >= 0xf8) return;\n    if (byte === 0xf7) {\n        const bytes = frame.concat(byte);\n        frame = null;\n        if (!validDump(bytes)) return;\n        captured = bytes;\n        outlet(4, bytes.length);\n        const request = pending;\n        pending = null;\n        if (request) {\n            const mapped = applyKit(bytes);\n            if (request.id) {\n                const index = readIndex(request.folder);\n                if (folder !== request.folder || !index) {\n                    status(\"Library changed · use Save Kit Dump to keep this capture\");\n                    return;\n                }\n                if (hasName(listPresets(index), request.id)) {\n                    status(\"Kit name already exists · \" + request.id);\n                    return;\n                }\n                const path = folder + \"/\" + request.id + \".syx\";\n                const existing = new File(path, \"read\");\n                if (existing.isopen) {\n                    existing.close();\n                    status(\"Kit name already exists · \" + request.id);\n                    return;\n                }\n                if (!saveDump(path, bytes)) return;\n                populate(index, request.id);\n                status(\"Saved \" + request.id + \" · added to library\");\n                return;\n            }\n            status(\"Read kit · \" + mapped + \" of 6 Tone Decay values\");\n        } else {\n            status(\"Dump captured · Save Kit Dump to export\");\n        }\n        return;\n    }\n    if (byte >= 0 && byte < 128 && frame.length < 294) frame.push(byte);\n    else frame = null;\n}\n\nfunction validDump(bytes) {\n    if (!bytes || bytes.length !== 295 || bytes[294] !== 0xf7 ||\n        !header.every((byte, index) => byte === bytes[index])) return false;\n    let crc = 0xffff;\n    for (let index = 0; index < 293; index++) {\n        const byte = bytes[index];\n        if (!Number.isInteger(byte) || byte < 0 || (index !== 0 && byte > 127)) return false;\n        crc ^= byte << 8;\n        for (let bit = 0; bit < 8; bit++) {\n            crc = ((crc << 1) ^ ((crc & 0x8000) ? 0x1021 : 0)) & 0xffff;\n        }\n    }\n    return bytes[293] === (crc >> 9);\n}\nvalidDump.local = 1;\n\nfunction applyKit(bytes) {\n    outlet(3, \"kit_read_reset\");\n    let mapped = 0;\n    for (let pad = 1; pad <= 6; pad++) {\n        const padOffset = firstPadOffset + (pad - 1) * padBlockSize;\n        const decay = (bytes[padOffset + toneDecayOffset] >> 1) & 0x3f;\n        if (decay > 50) continue;\n        outlet(3, \"readparam\", pad, \"tone_decay\", Math.ceil(decay * 127 / 50));\n        mapped++;\n    }\n    return mapped;\n}\napplyKit.local = 1;\n\nfunction readDump(path) {\n    const file = new File(path, \"read\");\n    if (!file.isopen) return null;\n    try {\n        return file.eof === 295 ? file.readbytes(295) : null;\n    } finally {\n        file.close();\n    }\n}\nreadDump.local = 1;\n\nfunction open_dump(...parts) {\n    const bytes = readDump(parts.join(\" \"));\n    if (!validDump(bytes)) {\n        status(\"Invalid Nord Drum 3P kit dump\");\n        return;\n    }\n    pending = null;\n    frame = null;\n    captured = bytes;\n    outlet(4, bytes.length);\n    const mapped = applyKit(bytes);\n    status(\"Opened kit dump · \" + mapped + \" of 6 Tone Decay values\");\n}\n\nfunction write_dump(...parts) {\n    if (!captured || pending) {\n        status(\"Capture a kit before saving\");\n        return;\n    }\n    if (saveDump(parts.join(\" \"), captured)) status(\"Saved kit dump\");\n}\n\nfunction saveDump(path, bytes) {\n    const file = new File(path, \"write\");\n    if (!file.isopen) {\n        status(\"Could not write kit dump\");\n        return false;\n    }\n    try {\n        file.position = 0;\n        file.writebytes(bytes);\n        file.eof = file.position;\n    } finally {\n        file.close();\n    }\n    if (!validDump(readDump(path))) {\n        status(\"Could not verify the saved kit dump\");\n        return false;\n    }\n    return true;\n}\nsaveDump.local = 1;\n\nfunction status(message) {\n    outlet(1, \"set\", message);\n}\nstatus.local = 1;\n",
                    "numinlets": 1,
                    "numoutlets": 5,
                    "outlettype": [
                        "",
                        "",
                        "int",
                        "",
                        "int"
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-3",
                    "maxclass": "umenu",
                    "patching_rect": [
                        205,
                        58,
                        244,
                        22
                    ],
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "int",
                        "",
                        ""
                    ],
                    "items": "Select a kit",
                    "parameter_enable": 0,
                    "presentation": 1,
                    "presentation_rect": [
                        14,
                        33,
                        263,
                        22
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "live.text",
                    "patching_rect": [
                        14,
                        58,
                        110,
                        22
                    ],
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "mode": 0,
                    "text": "Capture Kit",
                    "parameter_enable": 0,
                    "presentation": 1,
                    "presentation_rect": [
                        290,
                        33,
                        110,
                        22
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "comment",
                    "patching_rect": [
                        14,
                        8,
                        166,
                        20
                    ],
                    "text": "Nord Kit",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "presentation": 1,
                    "presentation_rect": [
                        14,
                        8,
                        166,
                        20
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "comment",
                    "patching_rect": [
                        205,
                        88,
                        448,
                        22
                    ],
                    "text": "Loading kit library",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "presentation": 1,
                    "presentation_rect": [
                        14,
                        59,
                        650,
                        22
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "newobj",
                    "patching_rect": [
                        384,
                        146,
                        62,
                        22
                    ],
                    "text": "loadbang",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "maxclass": "message",
                    "patching_rect": [
                        384,
                        176,
                        44,
                        22
                    ],
                    "text": "init",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "maxclass": "message",
                    "patching_rect": [
                        74,
                        173,
                        64,
                        22
                    ],
                    "text": "capture",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "newobj",
                    "patching_rect": [
                        205,
                        174,
                        99,
                        22
                    ],
                    "text": "prepend select",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-11",
                    "maxclass": "outlet",
                    "patching_rect": [
                        48,
                        440,
                        30,
                        30
                    ],
                    "numinlets": 1,
                    "numoutlets": 0,
                    "index": 1,
                    "comment": "SysEx bytes to midiout"
                }
            },
            {
                "box": {
                    "id": "obj-12",
                    "maxclass": "outlet",
                    "patching_rect": [
                        180,
                        440,
                        30,
                        30
                    ],
                    "numinlets": 1,
                    "numoutlets": 0,
                    "index": 2,
                    "comment": "Silent readback to nord.remote"
                }
            },
            {
                "box": {
                    "id": "obj-13",
                    "maxclass": "outlet",
                    "patching_rect": [
                        320,
                        440,
                        30,
                        30
                    ],
                    "numinlets": 1,
                    "numoutlets": 0,
                    "index": 3,
                    "comment": "Status set message"
                }
            },
            {
                "box": {
                    "id": "obj-14",
                    "maxclass": "outlet",
                    "patching_rect": [
                        450,
                        440,
                        30,
                        30
                    ],
                    "numinlets": 1,
                    "numoutlets": 0,
                    "index": 4,
                    "comment": "Bytes captured"
                }
            },
            {
                "box": {
                    "id": "obj-15",
                    "maxclass": "live.text",
                    "text": "Save Kit As…",
                    "mode": 0,
                    "parameter_enable": 0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "patching_rect": [
                        455,
                        58,
                        108,
                        22
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        410,
                        33,
                        108,
                        22
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "newobj",
                    "text": "t b",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        455,
                        119,
                        38,
                        22
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-17",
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
                        455,
                        145,
                        143,
                        22
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-18",
                    "maxclass": "newobj",
                    "text": "prepend savekit_dialog",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        455,
                        173,
                        135,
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
                        "obj-2",
                        0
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
                        "obj-2",
                        1
                    ],
                    "destination": [
                        "obj-6",
                        0
                    ],
                    "order": 0
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-2",
                        1
                    ],
                    "destination": [
                        "obj-13",
                        0
                    ],
                    "order": 1
                }
            },
            {
                "patchline": {
                    "source": [
                        "obj-2",
                        2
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
                        "obj-2",
                        3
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
                        "obj-2",
                        4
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
                        "obj-10",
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
                        "obj-2",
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
                        "obj-9",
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
                        "obj-2",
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
                        "obj-2",
                        0
                    ]
                }
            }
        ]
    }
}
