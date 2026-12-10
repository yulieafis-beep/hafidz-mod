#!/system/bin/sh
# Mengaktifkan atau menonaktifkan overlay SystemUI pilihan secara non-permanen

MODE="${1:-on}"
USER_ID="0"
BATTERY_OV="com.android.systemui.battery.ios16"
SMARTSPACE_OV="com.android.systemui.hide.smartspace"
QSMEDIA_OV="com.android.systemui.qs.qsmedia"
FAINTUI_OV="com.android.systemui.battery.faintui"

enable_ov() {
  for ov in "$@"; do
    su -c "cmd overlay enable --user $USER_ID $ov" 2>/dev/null || true
  done
}

disable_ov() {
  for ov in "$@"; do
    su -c "cmd overlay disable --user $USER_ID $ov" 2>/dev/null || true
  done
}

if [ "$MODE" = "on" ]; then
  enable_ov "$BATTERY_OV" "$SMARTSPACE_OV"
  echo "[ACTIVE] Battery: ios16 | Hide Smartspace: ON"
elif [ "$MODE" = "off" ]; then
  disable_ov "$QSMEDIA_OV" "$FAINTUI_OV" "$BATTERY_OV" "$SMARTSPACE_OV"
  echo "[OFF] UI overlays disabled"
elif [ "$MODE" = "extra-on" ]; then
  enable_ov "$QSMEDIA_OV" "$FAINTUI_OV"
  echo "[ACTIVE] Extra overlays (qsmedia, faintui): ON"
elif [ "$MODE" = "extra-off" ]; then
  disable_ov "$QSMEDIA_OV" "$FAINTUI_OV"
  echo "[OFF] Extra overlays (qsmedia, faintui): OFF"
else
  echo "Usage: sh mods/custom-ui/toggle_ui.sh [on|off|extra-on|extra-off]"
  exit 1
fi
