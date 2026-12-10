#!/system/bin/sh
# Mengaktifkan atau menonaktifkan overlay SystemUI pilihan secara non-permanen

MODE="${1:-on}"
BATTERY_OV="com.android.systemui.battery.ios16"
SMARTSPACE_OV="com.android.systemui.hide.smartspace"
QSMEDIA_OV="com.android.systemui.qs.qsmedia"
FAINTUI_OV="com.android.systemui.battery.faintui"

if [ "$MODE" = "on" ]; then
  su -c "cmd overlay enable $BATTERY_OV; cmd overlay enable $SMARTSPACE_OV"
  echo "[ACTIVE] Battery: ios16 | Hide Smartspace: ON"
elif [ "$MODE" = "off" ]; then
  su -c "cmd overlay disable $BATTERY_OV; cmd overlay disable $SMARTSPACE_OV; cmd overlay disable $QSMEDIA_OV; cmd overlay disable $FAINTUI_OV"
  echo "[OFF] UI overlays disabled"
elif [ "$MODE" = "extra-on" ]; then
  su -c "cmd overlay enable $QSMEDIA_OV; cmd overlay enable $FAINTUI_OV"
  echo "[ACTIVE] Extra overlays (qsmedia, faintui): ON"
elif [ "$MODE" = "extra-off" ]; then
  su -c "cmd overlay disable $QSMEDIA_OV; cmd overlay disable $FAINTUI_OV"
  echo "[OFF] Extra overlays (qsmedia, faintui): OFF"
else
  echo "Usage: sh mods/custom-ui/toggle_ui.sh [on|off|extra-on|extra-off]"
  exit 1
fi
