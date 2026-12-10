#!/system/bin/sh
# Cek status pengisian daya baterai secara aman

su -c "dumpsys battery | grep -E 'status|level|temperature|plugged'"
