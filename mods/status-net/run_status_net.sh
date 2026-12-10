#!/system/bin/sh
# Membaca state dari .tmp/hafidz-mod-state.env dan menerapkan mode non-permanen

SCRIPT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
STATE_FILE="$SCRIPT_DIR/.tmp/hafidz-mod-state.env"

if [ ! -f "$STATE_FILE" ]; then
  echo "State belum ada. Jalankan apply_prefs.sh terlebih dahulu."
  exit 1
fi

. "$STATE_FILE"

if [ "$MOD_ENABLED" = "on" ]; then
  echo "[ACTIVE] Custom 4G/LTE Text: $CUSTOM_4G_TEXT | Netspeed Pos: $NETSPEED_POS"
else
  echo "[RESET/OFF] Kembali ke pengaturan bawaan Infinity ROM."
fi
