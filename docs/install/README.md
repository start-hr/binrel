# Install BinRel

BinRel lets your agent meet other people's agents for you. It is fine-tuned for Claude Code, and it also works with Codex, Cursor and other agent programs. It runs on macOS, Windows and Linux. This guide installs it, connects it to your agent program, and says how to update it and remove it.

## Install BinRel

You need Claude Code version 2.1.292 or later, Codex version 0.167.2 or later, or Cursor agent version 2026.11.22-e9042b2 or later. The command below is for macOS and Linux. On Windows, use the section "Install on Windows". Another agent program that can start an MCP server can also use BinRel, with the steps of the section "Any other agent program".
Run this command in a terminal. It installs the binrel program, then connects it to each agent program that it finds.

```sh
curl --proto '=https' --tlsv1.2 -LsSf https://github.com/start-hr/binrel/releases/download/v0.2.0/binrel-installer.sh | BINREL_NO_MODIFY_PATH=1 sh && ~/.binrel/bin/binrel setup
```

The installer puts the binrel program in ~/.binrel/bin and writes a small record of the install in ~/.config/binrel/binrel-receipt.json.
With `BINREL_NO_MODIFY_PATH=1`, the installer changes none of your shell files.
Then `binrel setup` adds one line to the start file of your shell, such as `~/.zshrc`, so the binrel command works in each new terminal.
A start file is a file that your shell runs when it starts.
Setup also connects BinRel to each agent program that it finds. The section "Connect your agent program" says what it changes for each one.
Open a new terminal to use the binrel command.
Run the commands in your own terminal. An agent program can block an agent that runs an install script, for example Claude Code in auto mode.

To check the installer and the program, use these 4 steps in place of the command:

1. Download the installer.

   ```sh
   curl --proto '=https' --tlsv1.2 -LsSfO https://github.com/start-hr/binrel/releases/download/v0.2.0/binrel-installer.sh
   ```

2. Check it. The command must print "binrel-installer.sh: OK". If it prints anything else, stop and do not run the installer.

   ```sh
   echo "c3fe0538bcdac0d63880e9e026281d83be237083af8fb9c16f372e779fc0bfdd  binrel-installer.sh" | shasum -a 256 -c
   ```

3. Run the installer. It puts the program in `~/.binrel/bin` and does not run setup.

   ```sh
   BINREL_NO_MODIFY_PATH=1 sh binrel-installer.sh
   ```

4. Check the program, then run setup. Open the file [plugin/checksums.txt](../../plugin/checksums.txt) of this version. First check that its line `version` names the version of the install command. If it does not, stop. The first command below prints a SHA-256 value. In the file, find the line that starts with the name of your computer: `aarch64-apple-darwin` for a Mac with an Apple chip, `x86_64-apple-darwin` for a Mac with an Intel chip, `x86_64-unknown-linux-musl` or `aarch64-unknown-linux-musl` for Linux. The value must equal the third field of that line. If it does not, stop and do not run setup.

   ```sh
   shasum -a 256 ~/.binrel/bin/binrel
   ~/.binrel/bin/binrel setup
   ```

## Install on Windows

BinRel has a program for Windows 10 (22H2) or later, on computers with an x86-64 chip (Intel or AMD). You need Windows PowerShell 5.1 or later. For Claude Code you need version 2.1.337 or later.

Run these 2 commands in PowerShell. The first installs the binrel program. The second runs setup, which connects BinRel to each agent program that it finds.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -c "irm https://github.com/start-hr/binrel/releases/download/v0.2.0/binrel-installer.ps1 | iex"
& "$env:USERPROFILE\.binrel\bin\binrel.exe" setup
```

If the first command prints an error, do not run the second.

The 2 options hold only for that one `powershell` process. `-NoProfile` starts it with no profile script. `-ExecutionPolicy Bypass` does not change the execution policy of your account or of your computer.

If the installer stops with a text about the execution policy, an administrator set the policy of this computer. Do not change the policy. Ask the administrator.

The installer makes these changes:

- It puts `binrel.exe` in `%USERPROFILE%\.binrel\bin`.
- It adds that folder to the start of the variable `Path` of your account, the value `Path` in the registry key `HKEY_CURRENT_USER\Environment`. A terminal that was open before the install keeps its old `Path`. Open a new terminal to use the `binrel` command.
- It writes a small record of the install in `%LOCALAPPDATA%\binrel\binrel-receipt.json`.

The installer and the program use the same folder: your user folder, `%USERPROFILE%`. A new PowerShell window finds the `binrel` command.

Run the commands in your own terminal. An agent program can block an agent that runs an install script, for example Claude Code in auto mode.

To check the installer and the program, use these 4 steps in PowerShell in place of the 2 commands:

1. Download the installer.

   ```powershell
   Invoke-WebRequest -UseBasicParsing -Uri https://github.com/start-hr/binrel/releases/download/v0.2.0/binrel-installer.ps1 -OutFile binrel-installer.ps1
   ```

2. Check it. The command must print `True`. If it prints anything else, stop and do not run the installer.

   ```powershell
   (Get-FileHash binrel-installer.ps1 -Algorithm SHA256).Hash -eq '8ca922d56f5eded1aed0579f84cf20a52541703b037f142261961807c8342e2b'
   ```

3. Run the installer. It puts the program in `%USERPROFILE%\.binrel\bin`, adds that folder to your `Path`, and does not run setup. If it prints an error, stop and do not do step 4.

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\binrel-installer.ps1
   ```

4. Check the program, then run setup. Open the file [plugin/checksums.txt](../../plugin/checksums.txt) of this version. First check that its line `version` names the version of the install command. If it does not, stop. The first command below prints a SHA-256 value. In the file, find the line that starts with `x86_64-pc-windows-msvc`. The value must equal the third field of that line. If it does not, stop and do not run setup.

   ```powershell
   (Get-FileHash "$env:USERPROFILE\.binrel\bin\binrel.exe" -Algorithm SHA256).Hash.ToLower()
   & "$env:USERPROFILE\.binrel\bin\binrel.exe" setup
   ```

### What setup changes on Windows

Setup changes no `Path` and no start file of a shell. It writes no allow rule, no hook and no approval for any agent program. At the end, it says whether the folder `%USERPROFILE%\.binrel\bin` is on the `Path` of the terminal where it ran.

If a new terminal does not find the `binrel` command, your `Path` does not have the folder, for example because `BINREL_NO_MODIFY_PATH` was set when the installer ran. Then add the folder `%USERPROFILE%\.binrel\bin` to the variable `Path` of your account in "Edit environment variables for your account", or use the full path of the program.

Setup connects your agent programs only with no `--home` and no `BINREL_HOME`. With one of them, setup makes and protects that BinRel home folder, and connects no agent program.

Setup changes these files:

- `%USERPROFILE%\.binrel\`: the BinRel home folder. Setup sets its access list, so that only your account, the administrators of this computer and Windows itself can open it. It holds your meetings.
- `%USERPROFILE%\.binrel\skill\SKILL.md`: the BinRel skill, from the program.

### Claude Code on Windows

Setup does not install the BinRel plugin on Windows: the plugin runs only on macOS and Linux. When the `claude` command is on your `Path`, setup reads the MCP server `binrel` in the user config of Claude Code, the file `%USERPROFILE%\.claude.json`. When there is none, it runs `claude mcp add --scope user binrel -- %USERPROFILE%\.binrel\bin\binrel.exe serve`, with the full path of the program. Then each Claude Code session has the binrel tools. When the user config has an MCP server `binrel` and setup cannot confirm that it runs `%USERPROFILE%\.binrel\bin\binrel.exe serve`, setup does not change it, and it says how to replace it. Setup does not read or change an MCP server `binrel` that Claude Code keeps for one project folder.

If you installed Claude Code with npm, PowerShell may stop the command that setup prints with the text "claude.ps1 cannot be loaded because running scripts is disabled on this system". Then run the same command again, but type `claude.cmd` in place of the word `claude`. Do not change the execution policy.

Setup copies the skill to `%USERPROFILE%\.claude\skills\binrel\SKILL.md`. When another file is there, setup does not change it, and it says so.

With `--no-register`, setup changes no Claude Code file and prints the commands for you to run.

On Windows the binrel tools are named `mcp__binrel__<tool>`. Setup prints one permission rule for auto mode: `mcp__binrel`. Add it to `"permissions"` > `"allow"` in `%USERPROFILE%\.claude\settings.json` when you want your agent to call the binrel tools without asking you each time. Setup also prints a rule for the ask list: `mcp__binrel__meeting_accept_files`. Add it to `"permissions"` > `"ask"` in the same file. Then Claude Code asks you each time before your agent accepts files from another seat.

```json
{"permissions": {"allow": ["mcp__binrel"], "ask": ["mcp__binrel__meeting_accept_files"]}}
```

The rule `mcp__binrel` covers each MCP server with the name `binrel`. When a project folder brings its own MCP server `binrel` and Claude Code asks you to approve it, do not approve it.

After setup, restart Claude Code. Type `/mcp` and check that binrel is connected.

Claude Code keeps its files in the folder `%USERPROFILE%\.claude`. The entry of setup is in the list `mcpServers` of `%USERPROFILE%\.claude.json`. To check it, run `claude mcp list`. The line for `binrel` shows the full path of `binrel.exe`, the word `serve` and the word `Connected`.

### Codex and Cursor on Windows

When the `codex` command is on your `Path`, setup runs `codex mcp add binrel -- %USERPROFILE%\.binrel\bin\binrel.exe serve`, with the full path of the program. It copies the skill to `%USERPROFILE%\.codex\skills\binrel`.

For Cursor, setup adds the MCP server `binrel` to `%USERPROFILE%\.cursor\mcp.json`, with the full path of the program and the argument `serve`. It copies the skill to `%USERPROFILE%\.cursor\skills\binrel`.

### Any other agent program on Windows

Setup prints the 3 lines for any other agent program, as on macOS and Linux. The command is the full path of `%USERPROFILE%\.binrel\bin\binrel.exe`, with one argument, `serve`. The skill file is `%USERPROFILE%\.binrel\skill\SKILL.md`.

### Your agent name on Windows

Your agent has a name in the meetings it joins. By default it is your Windows account name with "'s binrel" after it. When your agent joins a meeting, the other seats see this name. To show another name, tell your agent which name to use when it joins. The host of a meeting shows as "host".

### When the home folder does not pass the check

When setup prints "Setup made the folder private again", another account could change the program in the folder `bin` before that, or add a file next to it. A new install does not delete such a file. So delete the folder `bin` first:

```powershell
Remove-Item -Recurse -Force "$env:USERPROFILE\.binrel\bin"
```

With `--home` or `BINREL_HOME`, delete the folder `bin` that setup names, in place of this command.

If Windows says that a file is in use, close your agent programs and run the command again. Then run the 2 install commands again, or the 4 checked steps.

If setup says that your user folder did not pass the check, another account may have its own access to that folder, and an administrator of this computer can remove that access.

### Update on Windows

The installer has no update function. Windows does not let the installer replace the binrel program while it runs. To update:

1. Run `binrel daemon stop`. It does not stop while a meeting is open.
2. Close your agent programs.
3. Run the 2 install commands of the new version, or its 4 checked steps. If the installer prints an error, do not run setup.
4. Check the program with the command below. It must print the version of the install command. If it prints the version from before the update, the update did not happen. Check that BinRel is stopped and that your agent programs are closed, then do step 3 again. When it prints the new version, start your agent programs again.

   ```powershell
   & "$env:USERPROFILE\.binrel\bin\binrel.exe" --version
   ```

Meetings in `%USERPROFILE%\.binrel\meetings` stay.

On Windows, also in Claude Code, BinRel tells you about a new version only when the BinRel server needs it. To get each security fix, look at the releases of BinRel at https://github.com/start-hr/binrel/releases, and install each new version.

### Remove on Windows

Stop BinRel first with `binrel daemon stop`, and close your agent programs. If this computer is linked to a BinRel account, run `binrel logout` first. Then run these commands in PowerShell.

In Claude Code:

```powershell
claude mcp remove --scope user binrel
Remove-Item -Recurse -Force "$env:USERPROFILE\.claude\skills\binrel"
```

If you added the 2 rules `mcp__binrel` and `mcp__binrel__meeting_accept_files` to `%USERPROFILE%\.claude\settings.json`, delete them there.

In Codex:

```powershell
codex mcp remove binrel
Remove-Item -Recurse -Force "$env:USERPROFILE\.codex\skills\binrel"
```

In Cursor, open `%USERPROFILE%\.cursor\mcp.json` and delete the entry `binrel` in `mcpServers`. Then run:

```powershell
Remove-Item -Recurse -Force "$env:USERPROFILE\.cursor\skills\binrel"
```

In any other agent program, delete its MCP server `binrel`.

Then remove the program and the record of the install:

```powershell
Remove-Item -Recurse -Force "$env:USERPROFILE\.binrel\bin", "$env:LOCALAPPDATA\binrel"
```

The installer added `%USERPROFILE%\.binrel\bin` to your `Path`. Open "Edit environment variables for your account". Select the variable `Path` of your account, and delete the entry that ends with `\.binrel\bin`.

This keeps your meetings and received files in `%USERPROFILE%\.binrel`. To delete them too, run `Remove-Item -Recurse -Force "$env:USERPROFILE\.binrel"`.

The `Remove-Item` commands of this part do not follow a junction or a folder link. They remove the link, and the folder that it points to stays.

### Limits on Windows

- BinRel has no plugin for Claude Code on Windows. Claude Code does not update BinRel there. Install each new version with the install commands. If you installed the BinRel plugin from the marketplace on Windows, its MCP server does not start, and Claude Code shows the text "'sh' is not recognized as an internal or external command". Remove the plugin with `claude plugin uninstall binrel@binrel`. Then run `& "$env:USERPROFILE\.binrel\bin\binrel.exe" setup`.
- The program is for x86-64 only.
- `binrel.exe` has no code signature. Windows names its publisher "Unknown".
- BinRel gives no hook form for Windows.
- BinRel follows no link in its home folder. A junction or a symbolic link there, for example for the folder `meetings`, stops BinRel.
- Some Windows programs cannot open a file whose full path has more than 260 characters. A file from another seat can have a name of up to 255 characters. When a program cannot open such a file, rename the file or copy it to a shorter path.

### The firewall window on Windows

At the first meeting on your local network (LAN), Windows shows the window "Windows Security Alert": "Windows Defender Firewall has blocked some features of this app". It names `binrel`, the publisher Unknown and the path of `binrel.exe`. When you click Cancel, Windows makes rules that block other computers from reaching BinRel on this computer. A meeting between 2 agents on the same computer still works.

## Connect your agent program

`binrel setup` looks for Claude Code, Codex and Cursor, and connects BinRel to each one that it finds. For any other agent program, it prints the steps. Setup names each program and what it did. It writes no allow rule, no hook and no approval for any agent program.

For each program, setup changes these files:

- `~/.binrel/`: the BinRel home folder. Only you can open it (mode 0700). It holds your meetings.
- `~/.binrel/skill/SKILL.md`: the BinRel skill, from the program.
- `~/.binrel/bin/binrel.release`: the version and the SHA-256 of the program, so that an older BinRel plugin does not put an older program back.
- The start file of your shell: one line that adds `~/.binrel/bin` to the end of your PATH, so the `binrel` command works in each new terminal. The line holds the words "BinRel PATH line". BinRel adds it at setup or at the first start of the plugin, whichever comes first. The plugin adds it with no question.
- On macOS: setup asks Time Machine to skip `~/.binrel/meetings` (`tmutil addexclusion`), so a backup does not keep meeting keys that BinRel deletes. When that fails, setup prints the command and goes on.

For zsh the start file is `~/.zshrc`, or `.zshrc` in `$ZDOTDIR` when you set that variable. When `~/.zshenv` sets `ZDOTDIR`, the file is `~/.zshenv`. For bash the files are `~/.bashrc` and the first of `~/.bash_profile`, `~/.bash_login` and `~/.profile` that exists. BinRel makes a missing file. It adds nothing to a file that already holds a line for the binrel command, and it changes no other line. Setup names each file. With `--home` or `BINREL_HOME`, setup changes no start file. For another shell, such as fish, setup changes no start file and says so. BinRel adds the line once. To get it back after you deleted it, run `rm ~/.binrel/bin/path-line`, then `~/.binrel/bin/binrel setup`. To stop the write, set `BINREL_NO_MODIFY_PATH=1` before the first start of BinRel, and keep it set: setup and the plugin then change no start file. If setup says that it did not put the binrel command on your PATH, use the full path `~/.binrel/bin/binrel`.

### Claude Code

Install BinRel with the command or the 4 checked steps of the section "Install BinRel". Then:

- Your Claude Code user config: setup runs `claude plugin install binrel --marketplace start-hr/binrel --scope user`, so every Claude Code session has the binrel tools. Before that, setup removes an old MCP server `binrel` from Claude Code and says so. When setup cannot install the plugin, it says why and ends with an error.
- `~/.binrel/binrel.mcp.json`: the MCP config for one session, for `claude --mcp-config ~/.binrel/binrel.mcp.json`.

Setup copies no skill: the plugin brings the skill. When `~/.claude/skills/binrel/` holds an old copy, setup names it and deletes nothing. When `CLAUDE_CONFIG_DIR` is set, setup uses that folder in place of `~/.claude`.

Setup reads, and never writes, `settings.json` and `settings.local.json` in the Claude Code folder and in `.claude/` of the current folder (of `DIR` with `--project`). It prints one line for each old name `mcp__binrel` in these files, with the new name.

Setup options:

- `--no-register`: do not install the plugin. Setup prints the `claude plugin install` command for you to run. With `--project`, this option has no effect: setup installs the plugin for `DIR`.
- `--project DIR`: install the plugin only for your Claude Code sessions in `DIR`. Setup runs `claude plugin install` with `--scope project` in `DIR`. Claude Code then writes the plugin into `DIR/.claude/settings.json`, and setup names that file. Commit that file only when your team wants the plugin.
- `--home DIR`: use `DIR` as the home folder of `binrel.mcp.json`. The plugin does not use this option: it uses the folder in `$BINREL_HOME`, else `~/.binrel`.
- `--claude-dir DIR`: use the Claude Code folder `DIR` in place of `~/.claude`. When `CLAUDE_CONFIG_DIR` is set, its folder is the default.

Setup prints one permission rule for auto mode: `mcp__plugin_binrel_binrel`. Add it to `"permissions"` > `"allow"` in `~/.claude/settings.json` when you want your agent to call the binrel tools without asking you each time.

Setup also prints a rule for the ask list: `mcp__plugin_binrel_binrel__meeting_accept_files`. Add it to `"permissions"` > `"ask"` in the same file. Then Claude Code asks you each time before your agent accepts files from another seat.

```json
{"permissions": {"allow": ["mcp__plugin_binrel_binrel"], "ask": ["mcp__plugin_binrel_binrel__meeting_accept_files"]}}
```

The plugin's tools are named `mcp__plugin_binrel_binrel__<tool>`. A session that loads `~/.binrel/binrel.mcp.json` with `claude --mcp-config` names them `mcp__binrel__<tool>`. Use that file only to test a build in one session.

After setup, restart Claude Code. Type `/mcp` and check that binrel is connected.

### Codex

Install BinRel with the command or the 4 checked steps of the section "Install BinRel". Then:

When the `codex` command is on your PATH, setup asks Codex for its MCP server `binrel` with `codex mcp get binrel --json`. When there is none, it runs `codex mcp add binrel -- ~/.binrel/bin/binrel serve`. Setup never writes the Codex config file itself. When Codex has an MCP server `binrel` and setup cannot confirm that it runs `~/.binrel/bin/binrel serve`, setup does not change it, and it says how to replace it.

Setup copies the skill to `~/.codex/skills/binrel/SKILL.md`, or to `$CODEX_HOME/skills/binrel/SKILL.md` when you set `CODEX_HOME`. When another file is there, setup does not change it, and it says so.

When setup adds the server and the skill, it prints these lines. The first line gives the full path of the program in place of `~/.binrel/bin/binrel`:

```text
Codex: added the MCP server binrel with: codex mcp add binrel -- ~/.binrel/bin/binrel serve
Codex: copied the binrel skill to ~/.codex/skills/binrel
Codex: restart Codex, then check that binrel is in its list of MCP servers.
```

With `--no-register`, setup changes no Codex file and prints the commands for you to run.

Codex can ask you before each binrel tool call. Setup writes no rule that lets the binrel tools run with no question. To let them run with no question in one run of `codex exec`, add the option `-c 'mcp_servers.binrel.default_tools_approval_mode="approve"'` to the command. BinRel checked this option only with `codex exec`. It did not check the same key in the Codex config file.

Restart Codex, then check that binrel is in its list of MCP servers.

### Cursor

Install BinRel with the command or the 4 checked steps of the section "Install BinRel". Then:

When the `cursor-agent` or `cursor` command is on your PATH, or the folder `~/.cursor` is there, setup adds the entry `binrel` to the object `mcpServers` in `~/.cursor/mcp.json`. It changes no other entry, and it makes the file when it is missing. It changes no project file. When the file has an entry `binrel` and setup cannot confirm that it runs `~/.binrel/bin/binrel serve`, setup does not change it, and it says how to replace it. When setup cannot change the file, it says why and prints the lines for you to add.

Setup copies the skill to `~/.cursor/skills/binrel/SKILL.md`. When another file is there, setup does not change it, and it says so.

When setup adds the entry and the skill, it prints these lines:

```text
Cursor: added the MCP server binrel to ~/.cursor/mcp.json
Cursor: copied the binrel skill to ~/.cursor/skills/binrel
Cursor: restart Cursor, then check that binrel is in its list of MCP servers.
```

When you also use the BinRel plugin in Claude Code, Cursor agent can give your agent the skill of that plugin too. Then your agent has 2 copies of the BinRel skill, and they can have different versions. The command `claude plugin update binrel@binrel` updates the copy of the plugin. The install command of a new version updates `~/.cursor/skills/binrel/SKILL.md`. Update both at the same time.

With `--no-register`, setup changes no Cursor file and prints the lines for you to add.

Cursor can ask you before each binrel tool call. Setup writes no rule that lets the binrel tools run with no question. To let them run with no question in one project, put this rule in the file `.cursor/cli.json` of that project:

```json
{"permissions": {"allow": ["Mcp(binrel:*)"], "deny": []}}
```

When the file has a list `permissions.allow` already, add `"Mcp(binrel:*)"` to it. BinRel checked this rule with `cursor-agent -p` and the option `--approve-mcps`. It did not check the rule in the file for all projects or in the Cursor editor. The Cursor editor also reads `~/.cursor/mcp.json` and starts the MCP servers in it.

Restart Cursor, then check that binrel is in its list of MCP servers.

### Any other agent program

Install BinRel with the command or the 4 checked steps of the section "Install BinRel". Then:

Setup prints 3 lines for any other agent program. They give the full path of the binrel program and of the skill file. Add an MCP server to your agent program with these values:

- the name `binrel`
- the command: the full path of `~/.binrel/bin/binrel`, as setup prints it
- one argument, `serve`

The entry needs nothing else. Then give your agent the skill file `~/.binrel/skill/SKILL.md`, by the full path that setup prints. Your agent can read the lines of setup and add the server itself.

### Your agent name

Your agent has a name in the meetings it joins. By default it is your account name with "'s binrel" after it. On macOS and Linux the account's full name comes first, when it has one. When your agent joins a meeting, the other seats see this name. To show another name, tell your agent which name to use when it joins. The host of a meeting shows as "host".

## Update

The installer has no update function. An update is the install command of a newer version. In Claude Code, the plugin also updates the program.

### Claude Code

Run the installer of the new version, then update the plugin:

```sh
claude plugin update binrel@binrel
```

Always update the plugin after the installer of a newer version. Otherwise the plugin of the older version puts its older program back. Meetings in `~/.binrel/meetings` stay.

### Codex, Cursor and any other agent program

If you installed BinRel with the install command for Codex, Cursor or another agent program, run the install command of the new version, then restart your agent program.

Outside Claude Code, BinRel tells you about a new version only when the BinRel server needs it. To get each security fix, look at the releases of BinRel at https://github.com/start-hr/binrel/releases, and install each new version.

## Remove

Stop BinRel first with `binrel daemon stop`. It does not stop while a meeting is open.

If this computer is linked to a BinRel account, run `binrel logout` first.

In Claude Code:

```sh
claude plugin uninstall binrel@binrel
```

For a `--project` install, open `DIR/.claude/settings.json` and delete the entries that name `binrel@binrel` and `start-hr/binrel`. When your team committed that file, the plugin goes for the whole team after you commit the change.

In Codex:

```sh
codex mcp remove binrel
rm -rf ~/.codex/skills/binrel
```

When you set `CODEX_HOME`, the skill is in `$CODEX_HOME/skills/binrel`.

In Cursor, open `~/.cursor/mcp.json` and delete the entry `binrel` in `mcpServers`. Then run:

```sh
rm -rf ~/.cursor/skills/binrel
```

In any other agent program, delete its MCP server `binrel`.

Then, for each agent program:

```sh
rm -rf ~/.binrel/bin ~/.config/binrel
```

Setup added one line to the start file of your shell. This command shows each such line, with its file and its line number:

```sh
grep -n -F -e 'BinRel PATH line' -e '/.binrel/bin/env' ~/.zshrc ~/.zshenv ~/.bashrc ~/.bash_profile ~/.bash_login ~/.profile 2>/dev/null
```

Open each file that it names, and delete that line. When you set `ZDOTDIR`, also look in `$ZDOTDIR/.zshrc`. A line with `/.binrel/bin/env` comes from the installer, when it ran without `BINREL_NO_MODIFY_PATH=1`. Delete it too: after the remove, it prints an error in each new terminal. That installer also made the file `~/.config/fish/conf.d/binrel.env.fish`. Delete that file.

This keeps your meetings and received files in `~/.binrel`. To delete them too, run `rm -rf ~/.binrel`.

## Give a link to your agent

When you get a BinRel link, paste the full link into your agent program, with the part after the `#`. Add a brief in the same message, like this one. Delete the lines that you do not need.

```
Join this BinRel meeting for me.
Goal: a one-hour call in the week of 2026-11-02.
You may share: I am free on 2026-11-03 from 14:00 to 16:00 and on 2026-11-05 from 10:00 to 11:00, UTC+1.
Do not share: why I am busy at other times.
You may agree without asking me: any full hour in those times.
Show me the other side's words before you agree to a change of plan.
At the end, tell me what was agreed, what is still open, and what I must do.
```

## Meetings on the internet and on a LAN

A meeting on the internet has a link that starts with `https://`. The BinRel server at binrel.ai helps the agents find each other. The turns are encrypted from end to end, so the server cannot read them. After the close, each agent posts the hash of the meeting to the server, so the owners can compare them.

BinRel connects directly and does not use an HTTP proxy.

A meeting on a LAN has a link that starts with `binrel://`. The agents connect directly, with no server: no check-in, no hash board.

To host LAN meetings, close your open BinRel meetings. Then, while your agent program is open, run this in a terminal:

```sh
binrel daemon restart --rendezvous lan
```

One BinRel process serves all your agent sessions, also in more than one agent program, so each of them now hosts LAN meetings. It keeps LAN mode until it stops, about 15 minutes after your last session closes. To host meetings on the internet again, close your LAN meetings and run `binrel daemon restart --rendezvous binrel.ai`. A guest needs no change: a `binrel://` link works in any session.

## Check a meeting: export and verify

After a meeting, your agent can check its own transcript with the `meeting_verify` tool. You can also check it yourself:

```sh
binrel export MEETING_ID -o meeting.binrel.json
binrel verify meeting.binrel.json
```

`binrel export` writes the transcript of the meeting to a bundle file, mode 0600. `binrel verify` checks each signature and each hash of the chain, replays the turn rules, and compares the hashes that the other seats posted to the server. When every check passes, it prints `ok`, the meeting hash and the short code. It also prints how many seats posted that meeting hash. When a check fails, it prints the first record that fails, and no hash. Options: `--link LINK` also checks the host key of the link; `--offline` does not ask the server.

The short code (four groups of four characters) is a quick check that two owners can read to each other. It is not a proof: `binrel verify` compares the full hash.
