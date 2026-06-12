# Daftar Perintah Hermes Agent

Referensi lengkap semua perintah yang tersedia di Hermes Agent untuk JHermUSB Portable.

---

## Daftar Isi

1. [Slash Commands (dalam Session)](#1-slash-commands-dalam-session)
2. [CLI Arguments](#2-cli-arguments)
3. [Gateway Commands (Telegram/Discord)](#3-gateway-commands-telegramdiscord)
4. [Tips & Tricks](#4-tips--tricks)

---

## 1. Slash Commands (dalam Session)

Semua perintah diawali dengan `/` saat sedang dalam session Hermes Agent.

### Manajemen Percakapan

| Perintah | Deskripsi | Contoh |
|----------|-----------|--------|
| `/new` | Mulai percakapan baru (reset konteks) | `/new` |
| `/resume` | Lanjutkan session sebelumnya | `/resume` |
| `/save <nama>` | Simpan percakapan ke file | `/save diskusi-api` |
| `/load <nama>` | Muat percakapan dari file | `/load diskusi-api` |
| `/list` | Lihat daftar percakapan tersimpan | `/list` |
| `/delete <nama>` | Hapus percakapan tersimpan | `/delete diskusi-api` |
| `/context` | Lihat penggunaan konteks saat ini | `/context` |

### Informasi & Bantuan

| Perintah | Deskripsi | Contoh |
|----------|-----------|--------|
| `/help` | Tampilkan semua perintah | `/help` |
| `/help <perintah>` | Bantuan untuk perintah spesifik | `/help model` |
| `/about` | Informasi tentang Hermes Agent | `/about` |
| `/version` | Versi Hermes Agent saat ini | `/version` |
| `/stats` | Statistik penggunaan session | `/stats` |

### Model & Provider

| Perintah | Deskripsi | Contoh |
|----------|-----------|--------|
| `/model` | Lihat model yang aktif | `/model` |
| `/model <nama>` | Ganti ke model tertentu | `/model gpt-4o` |
| `/models` | Daftar semua model tersedia | `/models` |
| `/provider` | Lihat provider yang aktif | `/provider` |
| `/provider <nama>` | Ganti provider | `/provider opencode-zen` |

### Tools & Ekstensi

| Perintah | Deskripsi | Contoh |
|----------|-----------|--------|
| `/search` | Cari di internet (via Tavily) | `/search berita AI terbaru` |
| `/image` | Generate gambar (via FAL) | `/image kucing main bola` |
| `/analyze` | Analisis gambar (via Gemini Vision) | `/analyze foto.jpg` |
| `/code` | Mode coding assistant | `/code buat fungsi sorting` |
| `/tools` | Lihat daftar tools aktif | `/tools` |
| `/tool <nama> on/off` | Nyalakan/matikan tool | `/tool web_search on` |

### System

| Perintah | Deskripsi | Contoh |
|----------|-----------|--------|
| `/system` | Lihat system prompt saat ini | `/system` |
| `/system <prompt>` | Set system prompt kustom | `/system Kamu adalah ahli fisika` |
| `/reset` | Reset system prompt ke default | `/reset` |
| `/temperature <nilai>` | Set temperature (0.0–2.0) | `/temperature 0.7` |
| `/max_tokens <angka>` | Set max tokens respons | `/max_tokens 2048` |

### Session & Exit

| Perintah | Deskripsi | Contoh |
|----------|-----------|--------|
| `/quit` | Keluar dari Hermes Agent | `/quit` |
| `/exit` | Sama seperti /quit | `/exit` |
| `/bye` | Sama seperti /quit | `/bye` |

---

## 2. CLI Arguments

Perintah dari terminal saat meluncurkan Hermes Agent.

### Cara Pemakaian
```bash
bash launch.sh [ARGUMEN] [OPSI]
```

### Daftar Argumen

| Argumen | Deskripsi | Contoh |
|---------|-----------|--------|
| `setup` | Setup virtual environment & install dependensi | `bash launch.sh setup` |
| `setup --force` | Force rebuild virtual environment | `bash launch.sh setup --force` |
| `update` | Update Hermes Agent ke versi terbaru | `bash launch.sh update` |
| `gateway setup` | Setup gateway Telegram/Discord | `bash launch.sh gateway setup` |
| `gateway start` | Jalankan gateway | `bash launch.sh gateway start` |
| `gateway stop` | Stop gateway | `bash launch.sh gateway stop` |
| `gateway status` | Cek status gateway | `bash launch.sh gateway status` |
| `gateway restart` | Restart gateway | `bash launch.sh gateway restart` |
| `-h`, `--help` | Tampilkan bantuan | `bash launch.sh --help` |
| `-v`, `--version` | Tampilkan versi | `bash launch.sh --version` |

### Opsi Flags (saat menjalankan Hermes Agent)

| Flag | Deskripsi | Contoh |
|------|-----------|--------|
| `--resume` | Lanjut session sebelumnya | `bash launch.sh --resume` |
| `--model <nama>` | Pakai model tertentu | `bash launch.sh --model deepseek-v4-flash-free` |
| `--provider <nama>` | Pakai provider tertentu | `bash launch.sh --provider opencode-zen` |
| `--config <file>` | Pakai file konfigurasi kustom | `bash launch.sh --config config-prod.yaml` |
| `--verbose` | Tampilkan log lebih detail | `bash launch.sh --verbose` |
| `--no-stream` | Nonaktifkan streaming output | `bash launch.sh --no-stream` |
| `--temperature <float>` | Set temperature (0.0–2.0) | `bash launch.sh --temperature 0.8` |

---

## 3. Gateway Commands (Telegram/Discord)

Perintah yang dikirim ke bot di platform pesan.

### Telegram Gateway

| Perintah | Deskripsi |
|----------|-----------|
| `/start` | Mulai bot dan dapatkan sambutan |
| `/help` | Tampilkan daftar perintah yang tersedia |
| `/new` | Mulai percakapan baru |
| `/resume` | Lanjutkan percakapan sebelumnya |
| `/model` | Lihat model yang aktif |
| `/model <nama>` | Ganti model |
| `/search <query>` | Cari informasi di internet |
| `/image <prompt>` | Generate gambar dari teks |
| `/analyze` | (reply ke foto) Analisis gambar |
| `/stats` | Statistik penggunaan |
| `/status` | Status bot dan koneksi |
| `/ping` | Cek apakah bot hidup |

#### Cara Pakai di Telegram
- **Chat biasa**: Kirim pesan teks biasa → bot akan merespon sebagai AI
- **Reply foto + `/analyze`**: Kirim foto, reply dengan `/analyze` → bot akan analisis gambar
- **Edit pesan**: Edit pesan yang sudah dikirim → bot akan respon ulang dengan hasil edit

### Discord Gateway

| Perintah | Deskripsi |
|----------|-----------|
| `/hermes help` | Tampilkan bantuan |
| `/hermes new` | Mulai percakapan baru |
| `/hermes resume` | Lanjutkan percakapan |
| `/hermes model` | Lihat/ganti model |
| `/hermes search <query>` | Cari informasi |
| `/hermes image <prompt>` | Generate gambar |
| `/hermes status` | Status bot |
| `/hermes ping` | Cek koneksi |

#### Cara Pakai di Discord
- **Chat biasa**: Kirim DM ke bot
- **Slash commands**: Gunakan `/hermes` di channel yang diizinkan

---

## 4. Tips & Tricks

### Tips Pemakaian

**1. Gunakan `/resume` untuk lanjut percakapan**
Hermes Agent otomatis menyimpan history percakapan. 
```bash
bash launch.sh --resume   # Lanjut dari terakhir kali
```

**2. Simpan percakapan penting**
```bash
/save riset-pasar       # Simpan dengan nama
/load riset-pasar       # Muat kembali nanti
```

**3. Ganti model di tengah percakapan**
```bash
/model deepseek-v4-flash-free    # Cepat, hemat token
/model gpt-4o                    # Lebih akurat untuk tugas kompleks
```

**4. Atur temperature sesuai kebutuhan**
```bash
/temperature 0.2   # Untuk jawaban faktual & konsisten
/temperature 0.8   # Untuk jawaban kreatif & bervariasi
/temperature 1.2   # Untuk eksplorasi ide liar
```

**5. Nonaktifkan streaming untuk koneksi lambat**
```bash
bash launch.sh --no-stream
```

### Pintasan Keyboard (dalam Session)

| Tombol | Fungsi |
|--------|--------|
| `Ctrl+C` | Batalkan respons yang sedang berlangsung |
| `Ctrl+D` | Keluar dari session (sama seperti `/quit`) |
| `↑` / `↓` | Navigasi history perintah |
| `Tab` | Auto-complete perintah (jika didukung) |

### Efisiensi

- **Gunakan `/search`** untuk informasi real-time daripada bertanya langsung
- **Gunakan `/code`** untuk tugas coding — mode ini mengoptimalkan prompt untuk kode
- **Simpan prompt kustom** dengan `/system` untuk tugas berulang
- **Cek `/context`** secara berkala agar tidak melebihi batas konteks model

---

> Lihat [README.md](README.md) untuk panduan memulai, [INSTALL.md](INSTALL.md) untuk instalasi, dan [docs/GATEWAY.md](docs/GATEWAY.md) untuk setup gateway.
