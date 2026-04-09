# Claude YOLO Mode

One-command installer to enable **bypass-permissions mode** in Claude Code. Claude will run tools (file edits, shell commands, web fetches, etc.) without asking for approval each time.

## What it does

Sets two flags in `~/.claude/settings.json`:

| Setting | What it does |
|---------|-------------|
| `defaultMode: "bypassPermissions"` | Claude runs all tools without permission prompts |
| `skipDangerousModePermissionPrompt: true` | Skips the safety warning when Claude Code starts |

Your existing settings (hooks, plugins, allow lists) are preserved — the installer only adds these two fields.

## Installation

```bash
git clone https://github.com/hayden-cloud/claude-yolo.git
cd claude-yolo
bash install.sh
```

A backup of your current `settings.json` is saved automatically before any changes.

## Uninstall

```bash
cd claude-yolo
bash uninstall.sh
```

This removes the two YOLO settings and returns Claude Code to its default permission behavior.

## What "YOLO mode" means in practice

- Claude **will not pause** to ask before running shell commands, editing files, making web requests, etc.
- You still see everything Claude does in the output — nothing is hidden
- Claude's own safety guidelines still apply (it won't do destructive things without good reason)
- You can always override by typing "stop" or pressing Ctrl+C

## Requirements

- **Claude Code** CLI or desktop app
- **Python 3** (for the JSON merge in the installer)
