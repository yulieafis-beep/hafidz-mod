#!/system/bin/sh
# Skrip kontrol fitur status-net (toggle non-permanen)
# Usage: apply_prefs.sh <on|off> <text_4g> <netspeed_pos>

MODE="${1:-off}"
TEXT_4G="${2:-5G+}"
NET_POS="${3:-right}"

echo "Mode: $MODE | 4G Text: $TEXT_4G | Netspeed Pos: $NET_POS"
