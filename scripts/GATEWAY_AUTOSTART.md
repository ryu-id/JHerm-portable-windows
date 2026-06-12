# Hermes Gateway — Auto-Start Setup

> Panduan mengatur Hermes Gateway agar otomatis berjalan saat komputer dinyalakan.

---

## 📋 Daftar Isi

- [Windows (Scheduled Task)](#windows-scheduled-task-recommended)
- [macOS (LaunchAgent)](#macos-launchagent)
- [Startup Folder (Alternatif Windows)](#startup-folder-alternatif-windows)
- [Cara Test](#cara-test)
- [Troubleshooting](#troubleshooting)

---

## Windows (Scheduled Task) ✅ **Recommended**

Metode paling bersih — gateway jalan di background tanpa window, dengan notifikasi Telegram.

### Prasyarat
- Hermes sudah selesai `setup` dan `launch.bat` bisa dijalankan
- Telegram gateway sudah dikonfigurasi (`.env` punya `TELEGRAM_BOT_TOKEN`)
- Sudah pernah `launch.bat hermes setup` minimal sekali

### Install

Buka **PowerShell sebagai user biasa** (tidak perlu Admin):

```powershell
cd D:\JHermUSB-portable
powershell -ExecutionPolicy Bypass -File "scripts\install-autostart.ps1"
```

Ikuti petunjuk di layar — script akan:
1. ✅ Hapus shortcut lama di Startup folder (jika ada)
2. ✅ Hapus task lama yang bentrok
3. ✅ Buat Scheduled Task baru: `Hermes Gateway`
4. ✅ Tawarkan test kirim notifikasi

### Cara Kerja

```
Windows Login (15 detik delay)
    ↓
Scheduled Task → start-gateway-and-notify.ps1
    ├─ Cek: Gateway sudah jalan?
    │  ✅ Ya → skip
    │  ❌ Tidak → launch.bat hermes gateway (hidden)
    ├─ Tunggu Telegram connected (45 detik timeout)
    ├─ ⏳ Wait for network (60 detik)
    └─ ✅ Kirim notifikasi Telegram
```

### Manage Task

| Aksi | Perintah PowerShell |
|---|---|
| Cek status | `Get-ScheduledTaskInfo "Hermes Gateway"` |
| Jalanin manual | `Start-ScheduledTask "Hermes Gateway"` |
| Nonaktifkan | `Disable-ScheduledTask "Hermes Gateway"` |
| Aktifkan lagi | `Enable-ScheduledTask "Hermes Gateway"` |
| **Uninstall** | **Double-click `scripts\remove-autostart.bat`** |

### Files

| File | Fungsi |
|---|---|
| `scripts\install-autostart.ps1` | Installer — buat Scheduled Task |
| `scripts\remove-autostart.bat` | Uninstaller — hapus task & cleanup |
| `scripts\start-gateway-and-notify.ps1` | Runtime — start gateway + kirim notif |

---

## macOS (LaunchAgent)

Gateway otomatis jalan setiap login via `launchd`.

### Install

```bash
# 1. Copy plist ke LaunchAgents
cp "scripts/com.hermes-agent.gateway.plist" ~/Library/LaunchAgents/

# 2. Load service
launchctl load ~/Library/LaunchAgents/com.hermes-agent.gateway.plist
```

### Catatan
- Plist menggunakan path absolut — edit `ProgramArguments` jika repo tidak di `~/Desktop/Niumination/JHermUSB-portable`
- Gateway akan restart otomatis jika crash (`KeepAlive`)
- Log: `/tmp/hermes-gateway.stdout.log` dan `/tmp/hermes-gateway.stderr.log`

### Uninstall

```bash
launchctl unload ~/Library/LaunchAgents/com.hermes-agent.gateway.plist
rm ~/Library/LaunchAgents/com.hermes-agent.gateway.plist
```

---

## Startup Folder (Alternatif Windows)

Alternatif sederhana tanpa Scheduled Task — taruh shortcut di `shell:startup`.

### Manual

1. Tekan **Win + R**, ketik `shell:startup`, Enter
2. Buat shortcut baru ke:
   ```
   Target: wscript.exe "D:\path\ke\JHermUSB-portable\start-hermes-gateway.vbs"
   ```
3. Beri nama `Hermes Gateway`

### Cara kerja
- `wscript.exe` → `start-hermes-gateway.vbs` → PowerShell script runtime
- Window tersembunyi (VBS menjalankan dengan `0` = hide)

---

## Cara Test

Setelah install, restart notification bisa dicek langsung:

### Test #1 — Jalankan script langsung
```powershell
powershell -ExecutionPolicy Bypass -File "scripts\start-gateway-and-notify.ps1"
```
Cek output — harusnya kirim notifikasi ✅ ke Telegram.

### Test #2 — Jalankan Scheduled Task
```powershell
Start-ScheduledTask "Hermes Gateway"
Start-Sleep 10
Get-ScheduledTaskInfo "Hermes Gateway"
```
`LastTaskResult = 0` berarti sukses.

### Test #3 — Restart Windows
Restart PC, login, tunggu 30-60 detik — cek Telegram untuk notifikasi ✅.

---

## Troubleshooting

### ❌ Notifikasi tidak terkirim
1. Cek `.env` — pastikan `TELEGRAM_BOT_TOKEN` terisi dengan benar
2. Jalankan manual: `powershell -ExecutionPolicy Bypass -File "scripts\start-gateway-and-notify.ps1"`
3. Cek log: `type data\logs\startup.log`

### ❌ Task gagal jalan (LastTaskResult != 0)
- Buka **Task Scheduler** → cari `Hermes Gateway` → lihat **History**
- Pastikan user bisa login (trigger `AtLogon` butuh user login session)
- Coba jalankan manual dari Task Scheduler (klik kanan → Run)

### ❌ Gateway tidak connect Telegram
- Pastikan `TELEGRAM_BOT_TOKEN` valid (test dengan `launch.bat hermes gateway`)
- Cek apakah bot sudah di-start: cari @BotFather di Telegram
- `launch.bat hermes doctor` untuk diagnosa

### ❌ Mau ganti ke metode lain?
Jalankan uninstaller dulu:
```
scripts\remove-autostart.bat
```
Baru install dengan metode baru.
