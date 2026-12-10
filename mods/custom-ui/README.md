# Custom UI Module

Penyesuaian dan inspeksi UI/status bar berbasis `cmd overlay` dan `settings`.

## Skrip & Catatan
- `sh mods/custom-ui/status.sh` — cek status overlay `SystemUI` dan pengaturan traffic aktif secara aman (read-only).
- `sh mods/custom-ui/check_overlays.sh` — cek status overlay `SystemUI` utama (`hide.smartspace`, `qsmedia`, `battery.*`, `statusnet`) secara aman (read-only).
- `sh mods/custom-ui/toggle_ui.sh [on|off|extra-on|extra-off]` — kontrol overlay `battery.ios16`, `hide.smartspace`, serta overlay tambahan `qsmedia` dan `faintui`.
- Overlay terdeteksi di `com.android.systemui`: `com.android.systemui.hide.smartspace`, `com.android.systemui.qs.qsmedia`, `com.android.systemui.battery.faintui`, `com.android.systemui.battery.oneui7`, `com.android.systemui.battery.ios16`[span_3](start_span)[span_3](end_span).
