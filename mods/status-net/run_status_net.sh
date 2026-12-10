#!/system/bin/sh
# Menerapkan state non-permanen ke settings & overlay status-net

SCRIPT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
STATE_FILE="$SCRIPT_DIR/.tmp/hafidz-mod-state.env"

  . "$STATE_FILE"
  echo "State belum ada. Jalankan apply_prefs.sh terlebih dahulu."
  exit 1
fi

  . "$STATE_FILE"

if [ "$MOD_ENABLED" = "on" ]; then
  su -c "settings put system network_traffic_enabled 1; settings put system network_traffic_mode 3; cmd overlay enable id.amangali.statusnet.overlay"
  echo "[ACTIVE] Overlay: ON | 4G/LTE Text: $CUSTOM_4G_TEXT | Netspeed Pos: $NETSPEED_POS"
else
  su -c "settings delete system network_traffic_enabled; settings put system network_traffic_mode 0; cmd overlay disable id.amangali.statusnet.overlay"
  echo "[RESET/OFF] Overlay: OFF dan pengaturan dikembalikan ke default."
fi
