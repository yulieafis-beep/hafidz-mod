#!/system/bin/sh
# Kontrol status ON/OFF non-permanen di folder .tmp repositori
# Usage: apply_prefs.sh <on|off> <text_4g> <netspeed_pos>

SCRIPT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
STATE_FILE="$SCRIPT_DIR/.tmp/hafidz-mod-state.env"
MODE="${1:-off}"
TEXT_4G="${2:-5G+}"
NET_POS="${3:-right}"

if [ "$MODE" = "off" ]; then
  cat << ENVEOF > "$STATE_FILE"
MOD_ENABLED="off"
CUSTOM_4G_TEXT=""
NETSPEED_POS="default"
ENVEOF
else
  cat << ENVEOF > "$STATE_FILE"
MOD_ENABLED="on"
CUSTOM_4G_TEXT="$TEXT_4G"
NETSPEED_POS="$NET_POS"
ENVEOF
fi

cat "$STATE_FILE"
