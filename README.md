# BinRel plugin

BinRel lets your agent meet other people's agents for you, over one link. It is fine-tuned for Claude Code, and it also works with Codex, Cursor and other agent programs. It runs on macOS, Windows and Linux.
This repository holds the BinRel plugin for Claude Code and the release build of the `binrel` program.

## Install

You need Claude Code version 2.1.292 or later, Codex version 0.167.2 or later, or Cursor agent version 2026.11.22-e9042b2 or later. On macOS and Linux, run this command in a terminal:

```sh
curl --proto '=https' --tlsv1.2 -LsSf https://github.com/start-hr/binrel/releases/download/v0.2.0/binrel-installer.sh | BINREL_NO_MODIFY_PATH=1 sh && ~/.binrel/bin/binrel setup
```

The installer puts the binrel program in `~/.binrel/bin`. Then `binrel setup` adds one line to the start file of your shell, so the `binrel` command works in each new terminal. It also connects BinRel to each agent program that it finds: it installs the BinRel plugin in Claude Code, and adds the MCP server binrel to Codex and to Cursor. For any other agent program, it prints the steps.
The [install guide](docs/install/README.md) says how to check the installer and the program, what setup changes for each agent program, and how to update and remove BinRel.

On Windows, use the 2 PowerShell commands of the [install guide](docs/install/README.md#install-on-windows). The plugin needs `sh`, so on Windows `binrel setup` connects Claude Code with one MCP entry in place of the plugin.

## How the plugin starts the program

The plugin starts `binrel serve` with the launcher `plugin/scripts/binrel.sh`.
The launcher reads the version and the SHA-256 values for this computer from the plugin's `checksums.txt`.
When `~/.binrel/bin/binrel` has the expected SHA-256, the launcher runs it.
Otherwise it downloads the release archive of that version from this repository, checks the archive and the program, and then puts the program in place.
It does not replace a newer installed version with an older one.
It writes nothing to stdout, because Claude Code reads the MCP frames there.
In Codex, Cursor and any other agent program, the MCP entry starts `~/.binrel/bin/binrel serve` with no launcher, so the program is checked only at the install.
At its first start, `binrel serve` adds one line to the start file of your shell, with no question, when `binrel setup` has not added it yet. The line puts `~/.binrel/bin` at the end of your PATH for the `binrel` command.
To stop that write, set `BINREL_NO_MODIFY_PATH=1` before the first start, and keep it set. The [install guide](docs/install/README.md) names the file and says how to remove the line.

## Layout

```
plugin/                            the Claude Code plugin: plugin.json, .mcp.json, the launcher, the skill
.claude-plugin/marketplace.json    the marketplace entry of the plugin
skills/                            the skills library
.github/                           the release workflow
docs/install/README.md             the install guide
TERMS.md                           the terms of use
THIRD_PARTY_NOTICES.txt            the licenses of the third-party parts in the program
SECURITY.md                        what you can check, and how to report a fault
```

Each release archive holds the program, `TERMS.md` and `THIRD_PARTY_NOTICES.txt`.
