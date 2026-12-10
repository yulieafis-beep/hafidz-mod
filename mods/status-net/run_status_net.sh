#!/system/bin/sh
# Menerapkan state non-permanen ke settings & overlay status-net

REPO_DIR="$HOME/hafidz-mod"
STATE_FILE="$REPO_DIR/.tmp/hafidz-mod-state.env"
mkdir -p "$REPO_DIR/.tmp"

if [ ! -f "$STATE_FILE" ]; then
  echo "State belum ada di $STATE_FILE. Jalankan apply_prefs.sh terlebih dahulu."
  exit 1
fi

. "$STATE_FILE"

if [ "$MOD_ENABLED" = "on" ]; then
  su -c "settings put system network_traffic_enabled 1; settings put system network_traffic_mode 1; settings put system network_traffic_show_units 1; settings put system network_traffic_position 1; settings put system network_traffic_autohide 0; settings put system network_traffic_hidearrow 0; cmd overlay enable id.amangali.statusnet.overlay"
  echo "[ACTIVE] Overlay: ON | 4G/LTE Text: $CUSTOM_4G_TEXT | Netspeed Pos: $NETSPEED_POS"
else
  su -c "settings delete system network_traffic_enabled; settings put system network_traffic_mode 0; cmd overlay disable id.amangali.statusnet.overlay"
  echo "[RESET/OFF] Overlay: OFF dan pengaturan dikembalikan ke default."
fi
