#!/system/bin/sh
# Ringkasan singkat status baterai dan daya

su -c "dumpsys battery | awk '/^[[:space:]]*(status|level|temperature|plugged):/ {print \$1, \$2}'"
