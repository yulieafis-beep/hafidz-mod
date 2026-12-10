#!/system/bin/sh
# Mengaktifkan atau menonaktifkan overlay SystemUI pilihan secara non-permanen

MODE="${1:-on}"
BATTERY_OV="com.android.systemui.battery.ios16"
SMARTSPACE_OV="com.android.systemui.hide.smartspace"

if [ "$MODE" = "on" ]; then
  su -c "cmd overlay enable $BATTERY_OV; cmd overlay enable $SMARTSPACE_OV"
  echo "[ACTIVE] Battery: ios16 | Hide Smartspace: ON"
else
  su -c "cmd overlay disable $BATTERY_OV; cmd overlay disable $SMARTSPACE_OV"
  echo "[OFF] Battery: default | Hide Smartspace: OFF"
fi
