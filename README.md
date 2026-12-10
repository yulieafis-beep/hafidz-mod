# Hafidz Mod

Kumpulan utilitas dan modul kontrol non-permanen di Termux untuk memantau dan mengatur status bar serta daya perangkat:

- `mods/status-net/` — kontrol state dan indikator netspeed (`status.sh`, `toggle.sh`, `reset.sh`, `README.md`).
- `mods/charging/` — pemantauan read-only status baterai dan power supply (`status.sh`, `info.sh`, `summary.sh`, `README.md`).
- `mods/custom-ui/` — penyesuaian dan toggle overlay SystemUI (`status.sh`, `toggle_ui.sh`, `README.md`).
- `.github/workflows/status-net-check.yml` — validasi otomatis sintaks skrip shell, konfigurasi JSON, dan XML overlay.
