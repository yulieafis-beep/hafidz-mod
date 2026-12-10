#!/system/bin/sh
# Mengembalikan netspeed dan state status-net ke kondisi default

SCRIPT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
sh "$SCRIPT_DIR/mods/status-net/toggle.sh" off
