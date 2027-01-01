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
        "openinpresentation": 1,
        "boxes": [
            {
                "box": {
                    "comment": "Kit commands and raw MIDI input",
                    "id": "obj-1",
                    "index": 0,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 10.0, 112.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "code": "inlets = 1;\noutlets = 5;\n\nconst header = [0xf0, 0x33, 0x7f, 0x1a, 8, 5, 6, 0, 0, 1];\nconst firstPadOffset = 50;\nconst padBlockSize = 40;\n// Offsets count from the most significant bit of the first packed 7-bit byte.\nconst voiceFields = [\n    // Name, bit offset within a pad block, bit width, maximum encoded value, optional display offset.\n    [\"noise_filter_type\",       3, 3,  6],\n    [\"noise_filter_resonance\",  6, 5, 20],\n    [\"noise_filter_freq\",      11, 6, 50],\n    [\"noise_dyn_filter\",       19, 5, 18, -9],\n    [\"noise_decay\",            36, 6, 50],\n    [\"tone_freq\",              73, 6, 50],\n    [\"tone_dyn_filter\",        81, 4,  9],\n    [\"tone_pitch\",             91, 8, 255],\n    [\"tone_bend_amount\",      100, 6, 59, -9],\n    [\"tone_bend_time\",        106, 6, 50],\n    [\"tone_decay\",            112, 6, 50],\n    [\"click_level\",           127, 6, 50],\n    [\"noise_level\",           139, 6, 50],\n    [\"tone_level\",            145, 6, 50],\n    [\"eq_gain\",               152, 5, 18, -9],\n    [\"eq_freq\",               157, 6, 50],\n    [\"level\",                 163, 6, 50],\n    [\"pan\",                   170, 5, 18, -9],\n    [\"dist_amount\",           175, 6, 50],\n    [\"delay_amount\",          186, 6, 50],\n    [\"reverb_amount\",         192, 6, 50]\n];\nconst sharedFieldCount = 3;\nlet folder = \"\";\nlet presets = new Map();\nlet ids = [];\nlet selectedKit = null;\nlet frame = null;\nlet pending = null;\nlet captured = null;\n\nfunction init() {\n    if (folder) return;\n    for (let patcher = this.patcher; patcher; patcher = patcher.parentpatcher) {\n        const path = (patcher.filepath || \"\").replace(/\\\\/g, \"/\");\n        if (!path.includes(\"/\")) continue;\n        const base = path.slice(0, path.lastIndexOf(\"/\"));\n        for (const candidate of [base + \"/nord-drum-3p-kits\", base + \"/../../library/nord-drum-3p-kits\"]) {\n            const index = readIndex(candidate);\n            if (index) {\n                folder = candidate;\n                populate(index);\n                return;\n            }\n        }\n    }\n    status(\"Kit library missing · send library <folder>\");\n}\n\nfunction library(...parts) {\n    const candidate = parts.join(\" \").replace(/\\\\/g, \"/\").replace(/\\/$/, \"\");\n    const index = readIndex(candidate);\n    if (!index) {\n        status(\"Could not open nord-drum-3p-kits.json\");\n        return;\n    }\n    folder = candidate;\n    populate(index);\n}\n\nfunction readIndex(path) {\n    const file = new File(path + \"/nord-drum-3p-kits.json\", \"read\");\n    if (!file.isopen) return null;\n    try {\n        const chunks = [];\n        while (file.position < file.eof) {\n            const chunk = file.readstring(Math.min(4096, file.eof - file.position));\n            if (!chunk.length) return null;\n            chunks.push(chunk);\n        }\n        const index = JSON.parse(chunks.join(\"\"));\n        return index && typeof index === \"object\" && !Array.isArray(index) ? index : null;\n    } catch (error) {\n        return null;\n    } finally {\n        file.close();\n    }\n}\nreadIndex.local = 1;\n\nfunction listPresets(index) {\n    const entries = new Map(Object.entries(index));\n    const directory = new Folder(folder);\n    try {\n        while (!directory.end) {\n            const filename = directory.filename;\n            const match = filename && /^([a-z0-9][a-z0-9 _-]{0,63})\\.syx$/i.exec(filename);\n            if (match && !hasName(entries, match[1])) entries.set(match[1], { filename });\n            directory.next();\n        }\n    } finally {\n        directory.close();\n    }\n    return entries;\n}\nlistPresets.local = 1;\n\nfunction populate(index, selected) {\n    presets = listPresets(index);\n    ids = Array.from(presets.keys()).sort((a, b) => a.localeCompare(b));\n    outlet(0, \"clear\");\n    outlet(0, \"append\", \"Select a kit\");\n    for (const id of ids) outlet(0, \"append\", id);\n    selectedKit = selected && presets.has(selected) ? selected : null;\n    outlet(0, \"set\", ids.indexOf(selectedKit) + 1);\n    status(ids.length + \" kits\");\n}\npopulate.local = 1;\n\nfunction select(index) {\n    if (index > 0 && index <= ids.length) loadkit(ids[index - 1]);\n}\n\nfunction previous_kit() {\n    stepKit(-1);\n}\n\nfunction next_kit() {\n    stepKit(1);\n}\n\nfunction stepKit(direction) {\n    if (!ids.length) {\n        status(\"No kits available\");\n        return;\n    }\n    const current = ids.indexOf(selectedKit);\n    const next = current === -1\n        ? (direction > 0 ? 0 : ids.length - 1)\n        : (current + direction + ids.length) % ids.length;\n    loadkit(ids[next]);\n}\nstepKit.local = 1;\n\nfunction loadkit(...parts) {\n    const requested = parts.join(\" \");\n    const id = ids.find(candidate => candidate.toLowerCase() === requested.toLowerCase());\n    if (!id) {\n        status(\"Unknown kit · \" + requested);\n        return;\n    }\n    const kit = presets.get(id);\n    const bytes = typeof kit === \"string\" && /^[0-9a-f]{590}$/.test(kit)\n        ? kit.match(/../g).map(pair => parseInt(pair, 16))\n        : kit?.filename ? readDump(folder + \"/\" + kit.filename) : null;\n    if (!validDump(bytes)) {\n        status(\"Invalid kit dump · \" + id);\n        return;\n    }\n    selectedKit = id;\n    for (const byte of bytes) outlet(2, byte);\n    outlet(0, \"set\", ids.indexOf(id) + 1);\n    const mapped = applyKit(bytes);\n    status(\"Sent \" + id + incompleteRead(mapped));\n}\n\nfunction capture(...parts) {\n    const id = parts.join(\" \").trim() || \"Capture \" + new Date().toISOString().replace(/[:.]/g, \"-\");\n    beginCapture(id);\n}\n\nfunction savekit(...parts) {\n    beginCapture(parts.join(\" \").trim());\n}\n\nfunction savekit_dialog(...parts) {\n    // Max's dialog prefixes its text with the symbol message selector.\n    if (parts[0] === \"symbol\") parts.shift();\n    savekit(...parts);\n}\n\nfunction beginCapture(id) {\n    pending = null;\n    frame = null;\n    if (!folder) {\n        status(\"Load a kit library before capturing\");\n        return;\n    }\n    if (!/^[a-z0-9][a-z0-9 _-]{0,63}$/i.test(id)) {\n        status(\"Use letters, numbers, spaces, hyphens or underscores for the kit name\");\n        return;\n    }\n    if (/^(con|prn|aux|nul|com[0-9]|lpt[0-9])$/i.test(id)) {\n        status(\"Choose a different kit name\");\n        return;\n    }\n    if (hasName(presets, id)) {\n        status(\"Kit name already exists · \" + id);\n        return;\n    }\n    pending = { id, folder };\n    outlet(4, 0);\n    status(\"Use Send Dump on the Nord to save \" + id);\n}\nbeginCapture.local = 1;\n\nfunction hasName(entries, name) {\n    const lowercase = name.toLowerCase();\n    for (const id of entries.keys()) {\n        if (id.toLowerCase() === lowercase) return true;\n    }\n    return false;\n}\nhasName.local = 1;\n\nfunction arm() {\n    pending = {};\n    frame = null;\n    outlet(4, 0);\n    status(\"Waiting for Send Dump on the Nord\");\n}\n\nfunction msg_int(byte) {\n    if (byte === 0xf0) {\n        frame = [byte];\n        return;\n    }\n    if (!frame || byte >= 0xf8) return;\n    if (byte === 0xf7) {\n        const bytes = frame.concat(byte);\n        frame = null;\n        if (!validDump(bytes)) return;\n        captured = bytes;\n        outlet(4, bytes.length);\n        const request = pending;\n        pending = null;\n        if (request) {\n            const mapped = applyKit(bytes);\n            if (request.id) {\n                const index = readIndex(request.folder);\n                if (folder !== request.folder || !index) {\n                    status(\"Library changed · use Save Kit Dump to keep this capture\");\n                    return;\n                }\n                if (hasName(listPresets(index), request.id)) {\n                    status(\"Kit name already exists · \" + request.id);\n                    return;\n                }\n                const path = folder + \"/\" + request.id + \".syx\";\n                const existing = new File(path, \"read\");\n                if (existing.isopen) {\n                    existing.close();\n                    status(\"Kit name already exists · \" + request.id);\n                    return;\n                }\n                if (!saveDump(path, bytes)) return;\n                populate(index, request.id);\n                status(\"Saved \" + request.id + \" · added to library\" + incompleteRead(mapped));\n                return;\n            }\n            status(\"Read kit\" + incompleteRead(mapped));\n        } else {\n            status(\"Dump captured · Save Kit Dump to export\");\n        }\n        return;\n    }\n    if (byte >= 0 && byte < 128 && frame.length < 294) frame.push(byte);\n    else frame = null;\n}\n\nfunction validDump(bytes) {\n    if (!bytes || bytes.length !== 295 || bytes[294] !== 0xf7 ||\n        !header.every((byte, index) => byte === bytes[index])) return false;\n    let crc = 0xffff;\n    for (let index = 0; index < 293; index++) {\n        const byte = bytes[index];\n        if (!Number.isInteger(byte) || byte < 0 || (index !== 0 && byte > 127)) return false;\n        crc ^= byte << 8;\n        for (let bit = 0; bit < 8; bit++) {\n            crc = ((crc << 1) ^ ((crc & 0x8000) ? 0x1021 : 0)) & 0xffff;\n        }\n    }\n    return bytes[293] === (crc >> 9);\n}\nvalidDump.local = 1;\n\nfunction applyKit(bytes) {\n    outlet(3, \"kit_read_reset\");\n    let mapped = 0;\n    for (let pad = 1; pad <= 6; pad++) {\n        const firstBit = (firstPadOffset + (pad - 1) * padBlockSize) * 7;\n        for (const [name, offset, width, max, displayOffset = 0] of voiceFields) {\n            const raw = readBits(bytes, firstBit + offset, width);\n            if (raw > max) continue;\n            const value = name === \"tone_pitch\" ? raw / 2 : raw + displayOffset;\n            outlet(3, \"read_voice\", pad, name, value);\n            mapped++;\n        }\n    }\n\n    // Delay time is a 16-bit fixed-point word in seconds with 15 fractional bits.\n    const ms = readBits(bytes, 136, 16) * 1000 / 32768;\n    outlet(3, \"read_kit\", \"delay_rate\", ms);\n    mapped++;\n    const feedback = readBits(bytes, 153, 5);\n    // A few archived kits encode minimum feedback as 0 instead of 1.\n    if (feedback <= 21) {\n        outlet(3, \"read_kit\", \"delay_feedback\", Math.max(0, feedback - 1));\n        mapped++;\n    }\n    const color = readBits(bytes, 171, 5);\n    if (color <= 18) {\n        outlet(3, \"read_kit\", \"reverb_color\", color - 9);\n        mapped++;\n    }\n    return mapped;\n}\nfunction readBits(bytes, offset, width) {\n    let value = 0;\n    for (let bit = offset; bit < offset + width; bit++) {\n        value = (value << 1) | ((bytes[Math.floor(bit / 7)] >> (6 - bit % 7)) & 1);\n    }\n    return value;\n}\nreadBits.local = 1;\napplyKit.local = 1;\n\nfunction readDump(path) {\n    const file = new File(path, \"read\");\n    if (!file.isopen) return null;\n    try {\n        return file.eof === 295 ? file.readbytes(295) : null;\n    } finally {\n        file.close();\n    }\n}\nreadDump.local = 1;\n\nfunction open_dump(...parts) {\n    const bytes = readDump(parts.join(\" \"));\n    if (!validDump(bytes)) {\n        status(\"Invalid Nord Drum 3P kit dump\");\n        return;\n    }\n    pending = null;\n    frame = null;\n    captured = bytes;\n    outlet(4, bytes.length);\n    const mapped = applyKit(bytes);\n    status(\"Opened kit dump\" + incompleteRead(mapped));\n}\n\nfunction write_dump(...parts) {\n    if (!captured || pending) {\n        status(\"Capture a kit before saving\");\n        return;\n    }\n    if (saveDump(parts.join(\" \"), captured)) status(\"Saved kit dump\");\n}\n\nfunction saveDump(path, bytes) {\n    const file = new File(path, \"write\");\n    if (!file.isopen) {\n        status(\"Could not write kit dump\");\n        return false;\n    }\n    try {\n        file.position = 0;\n        file.writebytes(bytes);\n        file.eof = file.position;\n    } finally {\n        file.close();\n    }\n    if (!validDump(readDump(path))) {\n        status(\"Could not verify the saved kit dump\");\n        return false;\n    }\n    return true;\n}\nsaveDump.local = 1;\n\nfunction incompleteRead(mapped) {\n    const total = 6 * voiceFields.length + sharedFieldCount;\n    return mapped < total ? \" · Incomplete read: \" + mapped + \"/\" + total + \" settings\" : \"\";\n}\nincompleteRead.local = 1;\n\nfunction status(message) {\n    outlet(1, \"set\", message);\n}\nstatus.local = 1;\n",
                    "filename": "none",
                    "fontface": 0,
                    "fontname": "<Monospaced>",
                    "fontsize": 12.0,
                    "id": "obj-2",
                    "maxclass": "v8.codebox",
                    "numinlets": 1,
                    "numoutlets": 5,
                    "outlettype": [ "", "", "", "", "" ],
                    "patching_rect": [ 10.0, 220.0, 540.0, 175.0 ],
                    "saved_object_attributes": {
                        "parameter_enable": 0
                    }
                }
            },
            {
                "box": {
                    "applycolors": 1,
                    "bgcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1 ],
                    "bgfillcolor_color": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1 ],
                    "bgfillcolor_type": "color",
                    "fontsize": 10.0,
                    "id": "obj-3",
                    "items": [ "Select a kit", ",", "A01", ",", "A02", ",", "A03", ",", "A04", ",", "A05", ",", "A06", ",", "A07", ",", "A08", ",", "A09", ",", "A10", ",", "A11", ",", "A12", ",", "A13", ",", "A14", ",", "A15", ",", "A16", ",", "A17", ",", "A18", ",", "A19", ",", "A20", ",", "A21", ",", "A22", ",", "A23", ",", "A24", ",", "A25", ",", "A26", ",", "A27", ",", "A28", ",", "A29", ",", "A30", ",", "A31", ",", "A32", ",", "A33", ",", "A34", ",", "A35", ",", "A36", ",", "A37", ",", "A38", ",", "A39", ",", "A40", ",", "A41", ",", "A42", ",", "A43", ",", "A44", ",", "A45", ",", "A46", ",", "A47", ",", "A48", ",", "A49", ",", "A50", ",", "B01", ",", "B02", ",", "B03", ",", "B04", ",", "B05", ",", "B06", ",", "B07", ",", "B08", ",", "B09", ",", "B10", ",", "B11", ",", "B12", ",", "B13", ",", "B14", ",", "B15", ",", "B16", ",", "B17", ",", "B18", ",", "B19", ",", "B20", ",", "B21", ",", "B22", ",", "B23", ",", "B24", ",", "B25", ",", "B26", ",", "B27", ",", "B28", ",", "B29", ",", "B30", ",", "B31", ",", "B32", ",", "B33", ",", "B34", ",", "B35", ",", "B36", ",", "B37", ",", "B38", ",", "B39", ",", "B40", ",", "B41", ",", "B42", ",", "B43", ",", "B44", ",", "B45", ",", "B46", ",", "B47", ",", "B48", ",", "B49", ",", "B50", ",", "C01", ",", "C02", ",", "C03", ",", "C04", ",", "C05", ",", "C06", ",", "C07", ",", "C08", ",", "C09", ",", "C10", ",", "C11", ",", "C12", ",", "C13", ",", "C14", ",", "C15", ",", "C16", ",", "C17", ",", "C18", ",", "C19", ",", "C20", ",", "C21", ",", "C22", ",", "C23", ",", "C24", ",", "C25", ",", "C26", ",", "C27", ",", "C28", ",", "C29", ",", "C30", ",", "C31", ",", "C32", ",", "C33", ",", "C34", ",", "C35", ",", "C36", ",", "C37", ",", "C38", ",", "C39", ",", "C40", ",", "C41", ",", "C42", ",", "C43", ",", "C44", ",", "C45", ",", "C46", ",", "C47", ",", "C48", ",", "C49", ",", "C50", ",", "D01", ",", "D02", ",", "D03", ",", "D04", ",", "D05", ",", "D06", ",", "D07", ",", "D08", ",", "D09", ",", "D10", ",", "D11", ",", "D12", ",", "D13", ",", "D14", ",", "D15", ",", "D16", ",", "D17", ",", "D18", ",", "D19", ",", "D20", ",", "D21", ",", "D22", ",", "D23", ",", "D24", ",", "D25", ",", "D26", ",", "D27", ",", "D28", ",", "D29", ",", "D30", ",", "D31", ",", "D32", ",", "D33", ",", "D34", ",", "D35", ",", "D36", ",", "D37", ",", "D38", ",", "D39", ",", "D40", ",", "D41", ",", "D42", ",", "D43", ",", "D44", ",", "D45", ",", "D46", ",", "D47", ",", "D48", ",", "D49", ",", "D50", ",", "E01", ",", "E02", ",", "E03", ",", "E04", ",", "E05", ",", "E06", ",", "E07", ",", "E08", ",", "E09", ",", "E10", ",", "E11", ",", "E12", ",", "E13", ",", "E14", ",", "E15", ",", "E16", ",", "E17", ",", "E18", ",", "E19", ",", "E20", ",", "E21", ",", "E22", ",", "E23", ",", "F01", ",", "F02", ",", "F03", ",", "F04", ",", "F05", ",", "F06", ",", "F07", ",", "F08", ",", "F09", ",", "F10", ",", "F11", ",", "F12", ",", "F13", ",", "F14", ",", "F15", ",", "F16", ",", "F17", ",", "F18", ",", "F19", ",", "F20", ",", "F21", ",", "F22", ",", "F23", ",", "F24", ",", "F25", ",", "F26", ",", "F27", ",", "F28", ",", "F29", ",", "F30", ",", "F31", ",", "F32", ",", "F33", ",", "F34", ",", "F35", ",", "F36", ",", "F37", ",", "F38", ",", "F39", ",", "F40", ",", "F41", ",", "F42", ",", "F43", ",", "F44", ",", "F45", ",", "F46", ",", "F47", ",", "F48", ",", "F49", ",", "F50", ",", "Foobar", ",", "G01", ",", "G02", ",", "G03", ",", "G04", ",", "G05", ",", "G06", ",", "G07", ",", "G08", ",", "G09", ",", "G10", ",", "G11", ",", "G12", ",", "G13", ",", "G14", ",", "G15", ",", "G16", ",", "G17", ",", "G18", ",", "G19", ",", "G20", ",", "G21", ",", "G22", ",", "H01" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 205.0, 58.0, 244.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 6.8259385665529, 19.453924914675767, 160.0, 20.0 ],
                    "textcolor": [ 0.09803921568627451, 0.09803921568627451, 0.09803921568627451, 1.0 ]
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
                    "id": "obj-4",
                    "maxclass": "live.text",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 14.0, 58.0, 110.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 268.9419795221843, 19.453924914675767, 78.15699658703072, 19.99999999999999 ],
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
                    "text": "Capture Kit",
                    "varname": "live.text"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 10.0,
                    "id": "obj-5",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 14.0, 8.0, 166.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 2.73037542662116, 0.68259385665529, 80.0, 18.0 ],
                    "text": "Kit",
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 10.0,
                    "id": "obj-6",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 205.0, 88.0, 471.0, 18.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 92.83276450511944, 0.68259385665529, 77.99999999999999, 18.0 ],
                    "text": "297 kits",
                    "textcolor": [ 0.5607843137254902, 0.5607843137254902, 0.5607843137254902, 1.0 ],
                    "textjustification": 2
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "patching_rect": [ 384.0, 146.0, 62.0, 22.0 ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 384.0, 176.0, 44.0, 22.0 ],
                    "text": "init"
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 74.0, 173.0, 64.0, 22.0 ],
                    "text": "capture"
                }
            },
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 205.0, 174.0, 99.0, 22.0 ],
                    "text": "prepend select"
                }
            },
            {
                "box": {
                    "comment": "SysEx bytes to midiout",
                    "id": "obj-11",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 48.0, 440.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "comment": "Silent readback to nord-drum-3p-remote",
                    "id": "obj-12",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 180.0, 440.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "comment": "Status set message",
                    "id": "obj-13",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 320.0, 440.0, 30.0, 30.0 ]
                }
            },
            {
                "box": {
                    "comment": "Bytes captured",
                    "id": "obj-14",
                    "index": 0,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 450.0, 440.0, 30.0, 30.0 ]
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
                    "id": "obj-15",
                    "maxclass": "live.text",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 455.0, 58.0, 108.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 349.1467576791809, 19.453924914675767, 81.0, 19.99999999999999 ],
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
                    "text": "Save Kit As…",
                    "varname": "live.text[1]"
                }
            },
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "patching_rect": [ 455.0, 119.0, 38.0, 22.0 ],
                    "text": "t b"
                }
            },
            {
                "box": {
                    "id": "obj-17",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 3,
                    "outlettype": [ "", "bang", "bang" ],
                    "patching_rect": [ 455.0, 145.0, 145.0, 22.0 ],
                    "text": "dialog \"Name the new kit\""
                }
            },
            {
                "box": {
                    "id": "obj-18",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 455.0, 173.0, 135.0, 22.0 ],
                    "text": "prepend savekit_dialog"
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
                    "fontsize": 9.0,
                    "hint": "Load the previous kit",
                    "id": "obj-19",
                    "maxclass": "live.text",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 559.0, 92.0, 24.0, 17.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 190.10238907849828, 19.453924914675767, 27.3037542662116, 20.0 ],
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
                    "text": "◀",
                    "varname": "live.text[2]"
                }
            },
            {
                "box": {
                    "id": "obj-20",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 559.0, 196.0, 90.0, 22.0 ],
                    "text": "previous_kit"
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
                    "fontsize": 9.0,
                    "hint": "Load the next kit",
                    "id": "obj-21",
                    "maxclass": "live.text",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 590.0, 92.0, 24.0, 17.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 219.45392491467575, 19.453924914675767, 27.3037542662116, 19.999999999999996 ],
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
                    "text": "▶",
                    "varname": "live.text[3]"
                }
            },
            {
                "box": {
                    "id": "obj-22",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 590.0, 196.0, 90.0, 22.0 ],
                    "text": "next_kit"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-1", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-16", 0 ],
                    "source": [ "obj-15", 0 ]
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
                    "destination": [ "obj-18", 0 ],
                    "source": [ "obj-17", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-18", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-20", 0 ],
                    "source": [ "obj-19", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-11", 0 ],
                    "source": [ "obj-2", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 0 ],
                    "source": [ "obj-2", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-13", 0 ],
                    "order": 0,
                    "source": [ "obj-2", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-14", 0 ],
                    "source": [ "obj-2", 4 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-3", 0 ],
                    "source": [ "obj-2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "order": 1,
                    "source": [ "obj-2", 1 ]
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
                    "destination": [ "obj-22", 0 ],
                    "source": [ "obj-21", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-22", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 0 ],
                    "source": [ "obj-3", 0 ]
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
                    "destination": [ "obj-8", 0 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-2", 0 ],
                    "source": [ "obj-9", 0 ]
                }
            }
        ],
        "autosave": 0
    }
}