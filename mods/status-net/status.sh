#!/system/bin/sh
# Menampilkan status state dan netspeed aktif saat ini

SCRIPT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
STATE_FILE="$HOME/hafidz-mod/.tmp/hafidz-mod-state.env"

if [ -f "$STATE_FILE" ]; then
  cat "$STATE_FILE"
else
  echo "MOD_ENABLED=\"off\""
fi

echo "NET_TRAFFIC_ENABLED=$(su -c 'settings get system network_traffic_enabled')"
