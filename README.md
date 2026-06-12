# JHerm Portable Windows

> **Hermes Gateway Autostart — Windows Edition**
> One-click Scheduled Task setup with Telegram notification.

---

## 📌 Tentang Proyek Ini

**JHerm Portable Windows** adalah paket konfigurasi **Windows Autostart** untuk [Hermes Agent](https://hermes-agent.nousresearch.com) Gateway.

Dirancang agar Hermes Gateway otomatis berjalan setiap Windows login dengan:
- ✅ **Scheduled Task** — bersih, proper, tanpa window
- ✅ **Telegram Notification** — dapat notifikasi saat gateway siap
- ✅ **Portable** — auto-detect path, works from any drive/folder
- ✅ **One-click install/uninstall**

Proyek ini merupakan turunan konfigurasi dari [JHermUSB-portable](https://github.com/niumination/JHermUSB-portable) — dioptimasi khusus untuk Windows.

---

## 🚀 Quick Start

### Prasyarat
- [JHermUSB-portable](https://github.com/niumination/JHermUSB-portable) sudah terinstal dan `launch.bat hermes gateway` berfungsi
- Telegram Bot Token sudah diisi di `data\.env`

### Install Autostart
Buka **PowerShell** di folder proyek ini:

```powershell
cd D:\JHerm-portable-windows
powershell -ExecutionPolicy Bypass -File scripts\install-autostart.ps1
```

DONE! 🎉 Gateway akan auto-start saat Windows login berikutnya.

### Atau Integrasi ke Setup
Copy `scripts/setup-windows.ps1` ini ke JHermUSB-portable untuk dapat prompt autostart otomatis di akhir instalasi.

---

## 📁 Struktur Proyek

```
JHerm-portable-windows/
├── launch.bat                              ← Hermes launcher utama
├── launch.sh                               ← Hermes launcher (Unix)
├── start-hermes-gateway.vbs                ← VBS launcher (fallback)
├── COMMANDS.md                             ← Daftar perintah Hermes
│
├── scripts/
│   ├── start-gateway-and-notify.ps1        ← ⭐ Runtime: start gateway + Telegram notif
│   ├── install-autostart.ps1               ← ⭐ Installer: buat Scheduled Task
│   ├── remove-autostart.bat                ← ⭐ Uninstaller: hapus task
│   ├── GATEWAY_AUTOSTART.md                ← Dokumentasi autostart lengkap
│   ├── setup-windows.ps1                   ← Setup Hermes + opsi autostart
│   ├── start_gateway.bat                   ← Legacy gateway starter
│   └── reset-windows.ps1                   ← Reset total
│
├── windows-autostart/
│   ├── README.md                           ← Dokumentasi fitur autostart
│   └── CHANGELOG.md                        ← Riwayat perubahan
│
├── config/
│   ├── .env.example                        ← Template API keys
│   └── config.yaml.example                 ← Template konfigurasi
│
├── docs/
│   ├── GATEWAY.md                          ← Panduan gateway
│   ├── KONFIGURASI.md                      ← Panduan konfigurasi
│   └── SETUP_LENGKAP.md                    ← Setup lengkap
│
├── .gitignore
└── .gitattributes
```

---

## 🔧 Cara Kerja

```
Windows Login
   ↓ (15 detik)
Scheduled Task "Hermes Gateway"
   ↓
start-gateway-and-notify.ps1
   ├─ Gateway sudah jalan? → skip / start via launch.bat
   ├─ Tunggu Telegram connected
   ├─ ⏳ Network wait (60s)
   └─ ✅ Kirim notifikasi ke Telegram
```

---

## 🧹 Uninstall

```cmd
Double-click: scripts\remove-autostart.bat
```

---

## 📜 Perbedaan dengan JHermUSB-portable Asli

| Aspek | JHermUSB-portable | JHerm Portable Windows |
|---|---|---|
| Fokus | macOS/Linux/Windows | **Windows khusus** |
| Autostart | macOS (plist) | **Windows Scheduled Task** |
| Notifikasi | — | ✅ Telegram notif |
| Portable | ✅ Ya | ✅ Ya (auto-detect path) |

---

> **Dibuat oleh Afrizal Munthe** untuk komunitas Hermes Agent Indonesia.
