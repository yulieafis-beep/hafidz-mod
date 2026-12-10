#!/system/bin/sh
# Tampilkan informasi power supply secara aman (read-only)

su -c "for d in /sys/class/power_supply/*; do [ -d \"\$d\" ] && echo \"=== \$(basename \"\$d\") ===\" && head -n 5 \"\$d/type\" \"\$d/status\" \"\$d/online\" \"\$d/temp\" \"\$d/current_now\" \"\$d/voltage_now\" 2>/dev/null; done"
