# Learn Max

A workspace for building Max 9 patches with Codex and [ersatzben/maxmsp-mcp](https://github.com/ersatzben/maxmsp-mcp).

## Create a patch

Ask Codex **“Create a new Max patch called My Project.”** It will create a folder under `patches/`, copy the [upstream starter](templates/maxmsp/), and link to the project's working file, `patch.maxpat`. Open it in Max and ask Codex for help when you want it.

## Shared Max patches

The [Max patch library](library/) contains reusable patchers. In Max, open **Options → File Preferences** and add the `library` folder from your local checkout once per machine. This lets Max find shared patchers by name, including when it saves a `bpatcher` reference without its relative path.

[Nord Drum 3P Editor](library/nord-drum-3p-editor.maxpat) combines the six voices, kit library, and shared FX in one reusable panel. Try it in the [standalone remote demo](patches/nord-drum-3p-remote/patch.maxpat). The [Nord Drum 3P sequencer](patches/nord-drum-3p/patch.maxpat) uses the [compact Nord Drum 3P Remote](library/nord-drum-3p-remote.maxpat). The [Nord Drum 3P Remote README](patches/nord-drum-3p-remote/README.md) covers setup, automation, and the parameter table. For Ableton Live, use [Nord Drum 3P Remote.amxd](patches/nord-drum-3p-remote-m4l/Nord%20Drum%203P%20Remote.amxd).

## Connect a patch to MCP

1. Open the project’s `patch.maxpat` in standalone Max 9. On the **install** tab, click **script npm install** once per project copy.
2. On the **run-agent** tab, click **script start** and leave the patch open.
3. After the Max Console reports that the bridge is listening on port `5002`, ask Codex to inspect the **Synth** tab or another named subpatcher using `maxmsp`. If this chat started while the bridge was down or its MCP tools are missing, start a fresh chat with the bridge running.

The Codex registration and the bridge inside Max are separate. The registered Python server connects to the Max bridge when its MCP session starts. Confirm the connection with a read-only query that returns objects from the intended patch. A listening port alone only confirms that something is running on that port.

See [AGENTS.md](AGENTS.md#local-mcp-setup) for server registration on a fresh checkout. The upstream bridge accepts patch-editing commands without authentication. Use it on a trusted network and close it when finished.
