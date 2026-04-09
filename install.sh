#!/bin/bash
set -e

# ── Claude YOLO Mode — Installer ─────────────────────────────────────────────
# Enables bypass-permissions mode in Claude Code so it runs without
# asking for approval on every tool call.
#
# Run: bash install.sh
# Undo: bash uninstall.sh
# ──────────────────────────────────────────────────────────────────────────────

CLAUDE_SETTINGS="$HOME/.claude/settings.json"

echo "═══════════════════════════════════════════"
echo "  Claude YOLO Mode — Installer"
echo "═══════════════════════════════════════════"
echo ""

# Ensure .claude directory and settings exist
mkdir -p "$HOME/.claude"

if [ ! -f "$CLAUDE_SETTINGS" ]; then
    echo '{}' > "$CLAUDE_SETTINGS"
fi

# Back up current settings
cp "$CLAUDE_SETTINGS" "$CLAUDE_SETTINGS.backup.$(date +%s)"
echo "→ Backed up current settings"

# Merge YOLO settings into existing settings.json
python3 << 'PYEOF'
import json, os

settings_path = os.path.expanduser("~/.claude/settings.json")

with open(settings_path, "r") as f:
    settings = json.load(f)

# Set bypass permissions mode
if "permissions" not in settings:
    settings["permissions"] = {}
settings["permissions"]["defaultMode"] = "bypassPermissions"

# Skip the dangerous mode confirmation prompt
settings["skipDangerousModePermissionPrompt"] = True

with open(settings_path, "w") as f:
    json.dump(settings, f, indent=2)

print("  ✓ bypassPermissions mode enabled")
print("  ✓ Dangerous mode prompt suppressed")
PYEOF

echo ""
echo "═══════════════════════════════════════════"
echo "  ✓ YOLO mode is ON"
echo "═══════════════════════════════════════════"
echo ""
echo "Claude Code will now run without permission prompts."
echo "To undo: bash uninstall.sh"
