# 🪟 Hermes Gateway — Windows Autostart

> One-click autostart setup for Hermes Gateway on Windows with Telegram notification.

## ✨ Fitur

| Fitur | Keterangan |
|---|---|
| 🔄 **Auto-start** | Gateway otomatis jalan setiap Windows login |
| 🔔 **Telegram Notif** | Kirim pesan ✅ *Hermes Gateway Aktif* ke Telegram saat siap |
| 🪟 **No Window** | Berjalan di background — tidak ada console/konsol muncul |
| 📦 **Portable** | Auto-detect path — works from any drive/folder |
| 🔧 **One-Click Install** | `install-autostart.ps1` — buat Scheduled Task + cleanup |
| 🧹 **One-Click Remove** | `remove-autostart.bat` — hapus task + bersihkan |
| 🔄 **Integrated** | Muncul sebagai opsi di akhir `setup-windows.ps1` |

## 📁 File

```
JHermUSB-portable/
├── scripts/
│   ├── start-gateway-and-notify.ps1   ← Runtime: start gateway + kirim notif
│   ├── install-autostart.ps1          ← Installer: buat Scheduled Task
│   ├── remove-autostart.bat           ← Uninstaller: hapus task
│   └── GATEWAY_AUTOSTART.md           ← Dokumentasi lengkap
├── setup-windows.ps1                  ← [UPDATED] Opsi autostart di akhir setup
```

## 🔄 Cara Kerja

```
Windows Login
   ↓ (15 detik delay)
Scheduled Task "Hermes Gateway"
   ↓
start-gateway-and-notify.ps1
   ├─ Gateway udah jalan?
   │  ✅ Ya → lewati
   │  ❌ Tidak → launch.bat hermes gateway (hidden)
   ├─ Tunggu Telegram connected (45s timeout)
   ├─ ⏳ Pastikan network siap (60s timeout)
   └─ ✅ Kirim notifikasi ke Telegram
```

## 🚀 Cara Install

### Opsi A — Dari Setup (Rekomendasi)
Jalankan `setup-windows.ps1` seperti biasa. Di akhir, akan ada prompt:
```
Install autostart now? [y/N]
```
Ketik `y` → selesai.

### Opsi B — Manual
```powershell
cd D:\JHermUSB-portable
powershell -ExecutionPolicy Bypass -File scripts\install-autostart.ps1
```

### Uninstall
```cmd
Double-click: scripts\remove-autostart.bat
```

## ⚙️ Prasyarat

- Hermes Agent sudah selesai setup (`launch.bat hermes gateway` bisa jalan)
- `.env` punya `TELEGRAM_BOT_TOKEN` (untuk notifikasi — optional)
- Sudah pernah `launch.bat hermes setup` minimal sekali

## 🧪 Test

Install dulu, lalu:
```powershell
Start-ScheduledTask "Hermes Gateway"
Start-Sleep 10
Get-ScheduledTaskInfo "Hermes Gateway"
```
Cek Telegram — notifikasi ✅ harus masuk.

## 🔧 Troubleshooting

| Masalah | Solusi |
|---|---|
| Notif gak masuk | Cek TELEGRAM_BOT_TOKEN di `.env` |
| Task gagal | Buka Task Scheduler → History |
| Gateway gak connect | `launch.bat hermes doctor` |
| Mau ganti metode | `remove-autostart.bat` dulu |

---

> **Dikontribusikan oleh Afrizal Munthe**
> Untuk JHermUSB-portable — Hermes Agent Windows Portable
