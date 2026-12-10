#!/system/bin/sh
# Menerapkan state non-permanen ke settings system Infinity ROM

SCRIPT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
STATE_FILE="$SCRIPT_DIR/.tmp/hafidz-mod-state.env"

if [ ! -f "$STATE_FILE" ]; then
  echo "State belum ada. Jalankan apply_prefs.sh terlebih dahulu."
  exit 1
fi

. "$STATE_FILE"

if [ "$MOD_ENABLED" = "on" ]; then
  su -c "settings put system network_traffic_enabled 1; settings put system network_traffic_mode 0"
  echo "[ACTIVE] Netspeed ON | Custom 4G/LTE Text (pending SystemUI/overlay): $CUSTOM_4G_TEXT | Netspeed Pos (pending UI hook): $NETSPEED_POS"
else
  su -c "settings delete system network_traffic_enabled; settings put system network_traffic_mode 0"
  echo "[RESET/OFF] Pengaturan netspeed dikembalikan ke default Infinity ROM."
fi
