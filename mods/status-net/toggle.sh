#!/system/bin/sh
# Wrapper cepat: apply_prefs.sh lalu run_status_net.sh
# Usage: toggle.sh <on|off> [text_4g] [netspeed_pos]

DIR="$(cd "$(dirname "$0")" && pwd)"
sh "$DIR/apply_prefs.sh" "$1" "$2" "$3" && sh "$DIR/run_status_net.sh"
