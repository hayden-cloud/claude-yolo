#!/bin/bash
set -e

# ── Claude YOLO Mode — Uninstaller ───────────────────────────────────────────
# Reverts Claude Code back to normal permission mode.
# ──────────────────────────────────────────────────────────────────────────────

CLAUDE_SETTINGS="$HOME/.claude/settings.json"

echo "═══════════════════════════════════════════"
echo "  Claude YOLO Mode — Uninstaller"
echo "═══════════════════════════════════════════"
echo ""

if [ ! -f "$CLAUDE_SETTINGS" ]; then
    echo "No settings file found. Nothing to undo."
    exit 0
fi

python3 << 'PYEOF'
import json, os

settings_path = os.path.expanduser("~/.claude/settings.json")

with open(settings_path, "r") as f:
    settings = json.load(f)

# Remove bypass mode — revert to default
if "permissions" in settings and "defaultMode" in settings["permissions"]:
    del settings["permissions"]["defaultMode"]
    print("  ✓ bypassPermissions mode removed")

# Remove the prompt skip
if "skipDangerousModePermissionPrompt" in settings:
    del settings["skipDangerousModePermissionPrompt"]
    print("  ✓ Dangerous mode prompt re-enabled")

with open(settings_path, "w") as f:
    json.dump(settings, f, indent=2)
PYEOF

echo ""
echo "═══════════════════════════════════════════"
echo "  ✓ YOLO mode is OFF"
echo "═══════════════════════════════════════════"
echo ""
echo "Claude Code will ask for permission again."
