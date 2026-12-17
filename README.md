# Learn Max

A workspace for building Max 9 patches with Codex and [ersatzben/maxmsp-mcp](https://github.com/ersatzben/maxmsp-mcp).

## Create a patch

Ask Codex **“Create a new Max patch called My Project.”** It will create a folder under `patches/`, copy the [upstream starter](templates/maxmsp/), and link to the project's working file, `patch.maxpat`. Open it in Max and ask Codex for help when you want it.

## Connect a patch to MCP

1. Open the project’s `patch.maxpat` in standalone Max 9. On the **install** tab, click **script npm install** once per project copy.
2. On the **run-agent** tab, click **script start** and leave the patch open.
3. In a Codex chat with `maxmsp` available, ask it to inspect the patch. If you just registered the server, start a fresh chat.

See [AGENTS.md](AGENTS.md#local-mcp-setup) for server registration on a fresh checkout. The upstream bridge accepts patch-editing commands without authentication. Use it on a trusted network and close it when finished.
