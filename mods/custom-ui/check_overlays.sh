#!/system/bin/sh
# Cek status overlay SystemUI utama secara aman (read-only)

su -c 'cmd overlay list com.android.systemui | grep -E "hide\.smartspace|qsmedia|battery\.|statusnet"'
