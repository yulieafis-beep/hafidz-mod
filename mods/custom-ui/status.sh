#!/system/bin/sh
# Cek status overlay SystemUI dan konfigurasi UI aktif secara aman

su -c 'cmd overlay list com.android.systemui | grep -E "id\.amangali\.statusnet\.overlay|signalbar_ar" || true; settings get system network_traffic_enabled; settings get system network_traffic_mode'
