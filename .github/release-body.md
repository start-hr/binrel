## Install BinRel {VERSION}

You need Claude Code version 2.1.292 or later, Codex version 0.167.2 or later, or Cursor agent version 2026.11.22-e9042b2 or later, on macOS or Linux. Run this command in a terminal:

```sh
curl --proto '=https' --tlsv1.2 -LsSf https://github.com/start-hr/binrel/releases/download/v{VERSION}/binrel-installer.sh | BINREL_NO_MODIFY_PATH=1 sh && ~/.binrel/bin/binrel setup
```

The installer puts the binrel program in `~/.binrel/bin` and changes none of your shell files. Then `binrel setup` adds one line to the start file of your shell, so the `binrel` command works in each new terminal. It also connects BinRel to each agent program that it finds: it installs the BinRel plugin in Claude Code, and adds the MCP server binrel to Codex and to Cursor. For any other agent program, it prints the steps. Open a new terminal to use the `binrel` command.

The installer has no update function. To update from an earlier version, run the same command. In Claude Code, then run `claude plugin update binrel@binrel`. In Codex, Cursor and any other agent program, restart the program after the update.

The install guide, `docs/install/README.md` in this repository, says how to check the installer before you run it, what setup changes, and how to remove BinRel.
