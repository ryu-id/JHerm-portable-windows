# Panduan Gateway JHermUSB Portable

Panduan lengkap untuk mengatur dan menjalankan gateway Telegram dan Discord agar bisa mengakses Hermes Agent dari mana saja.

---

## Daftar Isi

1. [Apa Itu Gateway?](#1-apa-itu-gateway)
2. [Telegram Gateway](#2-telegram-gateway)
3. [Discord Gateway](#3-discord-gateway)
4. [Auto-Start Configuration](#4-auto-start-configuration)
5. [Troubleshooting Gateway](#5-troubleshooting-gateway)

---

## 1. Apa Itu Gateway?

Gateway adalah jembatan yang memungkinkan kamu berinteraksi dengan Hermes Agent melalui platform pesan seperti **Telegram** atau **Discord**, tanpa perlu membuka terminal.

### Cara Kerja
```
Kamu (Telegram) → [Bot Telegram] → Gateway → Hermes Agent → [Response] → Kamu (Telegram)
```

### Keuntungan Menggunakan Gateway
- ✅ Akses dari smartphone kapan saja
- ✅ Tidak perlu buka terminal / SSH
- ✅ Bisa kirim foto untuk dianalisis (Telegram)
- ✅ Multi-user support (bisa dipakai tim)
- ✅ Auto-start (berjalan di background)

---

## 2. Telegram Gateway

### 2.1 Prasyarat
- Akun Telegram
- Smartphone atau desktop dengan Telegram terinstall
- Token bot dari BotFather

### 2.2 Membuat Bot Telegram

**Langkah 1 — Buka BotFather**
1. Buka Telegram
2. Cari [@BotFather](https://t.me/BotFather) (centang biru, official)
3. Kirim `/start`

**Langkah 2 — Buat Bot Baru**
```
/newbot
```

**Langkah 3 — Beri Nama Bot**
```
JHermUSB Bot
```
Nama bebas, bisa diubah nanti.

**Langkah 4 — Beri Username**
```
JHermUSB_Bot
```
Username harus unik dan diakhiri `_bot` atau `Bot`.

**Langkah 5 — Simpan Token**
BotFather akan merespon seperti ini:
```
Done! Congratulations on your new bot. You will find it at t.me/JHermUSB_Bot.
You can now add a description, about section and profile picture for your bot.

Use this token to access the HTTP API:
1234567890:ABCdefGHIjklMNOpqrsTUVwxyz

Keep your token secure and store it safely.
```
**Simpan token ini!** Token hanya muncul sekali.

### 2.3 Konfigurasi Gateway Telegram

Edit `config.yaml` di folder JHermUSB-portable:

```yaml
auxiliary:
  gateway:
    provider: telegram
    token: "1234567890:ABCdefGHIjklMNOpqrsTUVwxyz"   # Ganti dengan token kamu
    allowed_users:
      - 123456789                                      # ID Telegram kamu
      - 987654321                                      # (opsional) ID user lain
```

### 2.4 Mendapatkan ID Telegram

**Metode 1 — Via @userinfobot**
1. Cari [@userinfobot](https://t.me/userinfobot)
2. Kirim `/start`
3. Bot akan membalas dengan ID kamu:
   ```
   Your ID: 123456789
   Name: ...
   Username: ...
   ```

**Metode 2 — Via @getidsbot**
1. Cari [@getidsbot](https://t.me/getidsbot)
2. Kirim pesan apa saja
3. Bot akan membalas dengan ID kamu

### 2.5 Menjalankan Gateway

```bash
# Setup gateway (install dependensi tambahan)
bash launch.sh gateway setup

# Jalankan gateway
bash launch.sh gateway start

# Cek status
bash launch.sh gateway status

# Jika perlu restart
bash launch.sh gateway restart

# Jika perlu stop
bash launch.sh gateway stop
```

### 2.6 Verifikasi

1. Buka Telegram, cari bot kamu (contoh: `@JHermUSB_Bot`)
2. Kirim `/start`
3. Bot akan menyapa dan memberi daftar perintah
4. Kirim pesan biasa untuk chat dengan Hermes Agent

### 2.7 Fitur Khusus Telegram

| Fitur | Cara Pakai | Contoh |
|-------|------------|--------|
| Chat AI | Kirim teks biasa | `Apa itu machine learning?` |
| Search internet | `/search <query>` | `/search harga Bitcoin sekarang` |
| Generate gambar | `/image <prompt>` | `/image sunset di pantai` |
| Analisis foto | Kirim foto + `/analyze` | Kirim foto, reply `/analyze` |
| Ganti model | `/model <nama>` | `/model deepseek-v4-flash-free` |
| Cek status | `/status` atau `/ping` | `/ping` |

### 2.8 Mengamankan Bot

**Batasi akses hanya untuk user tertentu:**
```yaml
auxiliary:
  gateway:
    allowed_users:
      - 123456789    # Hanya user ini yang bisa pakai bot
```

Jika `allowed_users` dikosongkan (`[]`), bot bisa diakses siapa saja yang tahu username bot. **Sangat tidak disarankan** untuk bot publik.

---

## 3. Discord Gateway

### 3.1 Prasyarat
- Akun Discord
- Server Discord (untuk invite bot)

### 3.2 Membuat Discord Bot

**Langkah 1 — Buka Discord Developer Portal**
1. Buka [discord.com/developers/applications](https://discord.com/developers/applications)
2. Klik **New Application**
3. Beri nama (contoh: `JHermUSB`)
4. Klik **Create**

**Langkah 2 — Buat Bot**
1. Di menu kiri, klik **Bot**
2. Klik **Add Bot** → **Yes, do it!**
3. Di bawah **Token**, klik **Reset Token** → **Copy**
4. **Simpan token ini!**

**Langkah 3 — Atur Bot Permissions**
Di halaman yang sama, di bagian **Privileged Gateway Intents**, aktifkan:
- ☑ PRESENCE INTENT
- ☑ SERVER MEMBERS INTENT
- ☑ MESSAGE CONTENT INTENT

**Langkah 4 — Invite Bot ke Server**
1. Di menu kiri, klik **OAuth2** → **URL Generator**
2. Di **Scopes**, centang:
   - ☑ `bot`
   - ☑ `applications.commands`
3. Di **Bot Permissions**, centang:
   - ☑ `Send Messages`
   - ☑ `Read Messages/View Channels`
   - ☑ `Use Slash Commands`
   - ☑ `Attach Files`
   - ☑ `Read Message History`
4. Copy URL yang dihasilkan, buka di browser
5. Pilih server tujuan, klik **Authorize**

### 3.3 Konfigurasi Gateway Discord

```yaml
auxiliary:
  gateway:
    provider: discord
    token: "DISCORD_BOT_TOKEN"       # Ganti dengan token Discord bot
    allowed_users:
      - 123456789                    # ID Discord kamu
```

### 3.4 Mendapatkan ID Discord

1. Buka **Settings** (gear icon) di Discord
2. Pilih **Advanced**
3. Aktifkan **Developer Mode**
4. Klik kanan nama kamu → **Copy ID**

### 3.5 Menjalankan Gateway Discord

```bash
bash launch.sh gateway setup
bash launch.sh gateway start
```

### 3.6 Perintah di Discord

| Perintah | Deskripsi |
|----------|-----------|
| `/hermes help` | Tampilkan bantuan |
| `/hermes new` | Mulai percakapan baru |
| `/hermes resume` | Lanjutkan percakapan sebelumnya |
| `/hermes model` | Lihat model aktif |
| `/hermes model <nama>` | Ganti model |
| `/hermes search <query>` | Cari informasi di internet |
| `/hermes image <prompt>` | Generate gambar |
| `/hermes status` | Status bot |
| `/hermes ping` | Cek koneksi |

---

## 4. Auto-Start Configuration

Agar gateway berjalan otomatis di background saat sistem dinyalakan.

### 4.1 macOS — LaunchAgent (Startup Gateway)

`JHermUSB-portable` sudah termasuk file plist siap pakai di `scripts/com.hermes-agent.gateway.plist`.

**Cara pasang:**

```bash
# 1. Symlink plist ke LaunchAgents folder user
ln -sf /ABSOLUTE/PATH/TO/JHermUSB-portable/scripts/com.hermes-agent.gateway.plist \
      ~/Library/LaunchAgents/com.hermes-agent.gateway.plist

# 2. Load dan start
launchctl load ~/Library/LaunchAgents/com.hermes-agent.gateway.plist

# 3. Verifikasi
launchctl list | grep hermes-agent
```

**Cara kerja plist:**
- **RunAtLoad**: Start otomatis saat login
- **KeepAlive**: Restart otomatis jika gateway crash (dengan `SuccessfulExitOnly=false`)
- **ThrottleInterval**: 60 detik antar restart (mencegah crash-loop)
- Panggil `scripts/start_gateway.sh` yang sudah handle:
  - USB mount check (45s timeout)
  - Internet + DNS verification
  - Venv rebuild otomatis
  - Telegram startup notification

**Log location:**
```
/tmp/hermes-gateway-stdout.log
/tmp/hermes-gateway-stderr.log
```

**Stop auto-start:**
```bash
launchctl unload ~/Library/LaunchAgents/com.hermes-agent.gateway.plist
```

### 4.2 Linux — systemd Service

Buat file service:

**File**: `/etc/systemd/system/jhermusb-gateway.service`

```ini
[Unit]
Description=JHermUSB Gateway Service
After=network.target

[Service]
Type=simple
User=USERNAME
WorkingDirectory=/ABSOLUTE/PATH/TO/JHermUSB-portable
ExecStart=/bin/bash -c 'cd /ABSOLUTE/PATH/TO/JHermUSB-portable && bash launch.sh gateway start'
Restart=always
RestartSec=5
StandardOutput=append:/ABSOLUTE/PATH/TO/JHermUSB-portable/logs/gateway-stdout.log
StandardError=append:/ABSOLUTE/PATH/TO/JHermUSB-portable/logs/gateway-stderr.log
Environment="PATH=/usr/local/bin:/usr/bin:/bin"

[Install]
WantedBy=multi-user.target
```

> Ganti `USERNAME` dan path dengan milik kamu.

**Aktifkan:**
```bash
sudo systemctl daemon-reload
sudo systemctl enable jhermusb-gateway.service
sudo systemctl start jhermusb-gateway.service
sudo systemctl status jhermusb-gateway.service
```

### 4.3 Windows — Task Scheduler

1. Buka **Task Scheduler** (cari di Start Menu)
2. Klik **Create Basic Task**
3. Nama: `JHermUSB Gateway`
4. Trigger: **When the computer starts**
5. Action: **Start a program**
   - Program: `C:\Path\To\JHermUSB-portable\launch.bat`
   - Arguments: `gateway start`
6. Selesai

Atau buat **Startup script**:
1. Tekan `Win + R`, ketik `shell:startup`
2. Buat file `gateway-start.bat`:
   ```cmd
   cd /d "C:\JHermUSB"
   launch.bat gateway start
   ```

---

## 5. Troubleshooting Gateway

### 5.1 Gateway Tidak Mau Start

**Gejala**: `bash launch.sh gateway start` error atau langsung exit.

**Langkah排查:**

1. **Cek dependensi terinstall:**
   ```bash
   bash launch.sh gateway setup
   ```

2. **Cek token sudah benar:**
   ```bash
   # Di config.yaml, pastikan tidak ada spasi ekstra
   token: "1234567890:ABCdefGHIjklMNOpqrsTUVwxyz"   # ✅ benar
   token: " 1234567890:ABC... "                       # ❌ ada spasi
   ```

3. **Cek log:**
   ```bash
   cat logs/gateway.log | tail -50
   ```

4. **Cek port tidak bentrok:**
   Telegram gateway menggunakan koneksi keluar (outbound), biasanya tidak ada masalah port. Tapi pastikan firewall tidak memblokir Python.

### 5.2 Bot Telegram Tidak Merespon

**Gejala**: Bot online (centang hijau) tapi tidak balas pesan.

**Penyebab & Solusi:**

| Penyebab | Solusi |
|----------|--------|
| Gateway belum jalan | `bash launch.sh gateway start` |
| Token salah | Cek token di config.yaml, bandingkan dengan dari BotFather |
| Bot diblokir user | Bot tidak bisa kirim pesan ke user yang pernah block bot. Minta user unblock dulu |
| Webhook bentrok | Jika sebelumnya pakai webhook, nonaktifkan dulu: `curl https://api.telegram.org/bot<TOKEN>/deleteWebhook` |
| Rate limited | Telegram batasi 30 pesan/detik. Jika terlalu cepat, bot akan delay otomatis |

**Cek apakah bot bisa menerima update:**
```bash
curl https://api.telegram.org/bot<TOKEN>/getUpdates
# Jika response {"ok":true,"result":[]} — bot hidup tapi tidak ada pesan masuk
# Jika error — ada masalah dengan token
```

### 5.3 Bot Telegram Tiba-tiba Berhenti

**Gejala**: Bot pernah jalan, tapi sekarang tidak merespon.

**Langkah排查:**

1. **Cek apakah proses masih berjalan:**
   ```bash
   bash launch.sh gateway status
   ```

2. **Cek log untuk error:**
   ```bash
   cat logs/gateway.log | tail -30
   ```

3. **Restart gateway:**
   ```bash
   bash launch.sh gateway restart
   ```

4. **Cek koneksi internet:**
   ```bash
   ping -c 4 api.telegram.org
   ```

5. **Cek memory usage:**
   ```bash
   ps aux | grep hermes | grep gateway
   # Jika tidak ada output, gateway sudah mati
   ```

### 5.4 Discord Gateway Error

**Gejala**: Discord bot online tapi tidak merespon slash command.

**Penyebab & Solusi:**

| Penyebab | Solusi |
|----------|--------|
| Intents tidak diaktifkan | Cek di Discord Developer Portal → Bot → Privileged Gateway Intents |
| Bot tidak punya permission | Invite ulang bot dengan permission yang benar |
| Slash command tidak terdaftar | Restart gateway: `bash launch.sh gateway restart` |
| Rate limited | Discord batasi request. Tunggu beberapa saat |

### 5.5 Logging & Debugging

**Lihat log real-time:**
```bash
tail -f logs/gateway.log
```

**Set log level lebih detail (jika didukung):**
```bash
bash launch.sh gateway start --verbose
```

**Log file location:**
```
JHermUSB-portable/logs/
├── gateway.log          # Log utama gateway
├── gateway-stdout.log   # stdout (auto-start)
├── gateway-stderr.log   # stderr (auto-start)
└── hermes.log           # Log Hermes Agent utama
```

### 5.6 Reset Gateway

Jika semua cara gagal, reset total:

```bash
# 1. Stop gateway
bash launch.sh gateway stop

# 2. Hapus cache gateway (jika ada)
rm -rf ~/.hermes/gateway/

# 3. Setup ulang
bash launch.sh gateway setup

# 4. Start ulang
bash launch.sh gateway start
```

---

## Referensi Cepat

```bash
# Setup dependensi gateway
bash launch.sh gateway setup

# Menjalankan gateway
bash launch.sh gateway start          # foreground / background
bash launch.sh gateway start --daemon # background mode

# Manajemen
bash launch.sh gateway stop
bash launch.sh gateway restart
bash launch.sh gateway status

# Debug
bash launch.sh gateway start --verbose
tail -f logs/gateway.log
```

---

> **Butuh bantuan lebih lanjut?** Lihat [README.md](../README.md) untuk info umum, [INSTALL.md](../INSTALL.md) untuk instalasi, atau [KONFIGURASI.md](KONFIGURASI.md) untuk detail konfigurasi.
