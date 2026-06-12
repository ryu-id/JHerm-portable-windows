# Panduan Konfigurasi JHermUSB Portable

Penjelasan detail setiap opsi konfigurasi di file `config.yaml`.

---

## Daftar Isi

1. [Struktur config.yaml](#1-struktur-configyaml)
2. [Section `model`](#2-section-model)
3. [Section `agent`](#3-section-agent)
4. [Section `web`](#4-section-web)
5. [Section `auxiliary`](#5-section-auxiliary)
6. [Section `display`](#6-section-display)
7. [Setting Provider opencode-zen](#7-setting-provider-opencode-zen)
8. [Setting Vision Gemini](#8-setting-vision-gemini)
9. [Setting Web Search Tavily](#9-setting-web-search-tavily)
10. [Custom Theme / Skin](#10-custom-theme--skin)

---

|## 1. Struktur config.yaml

File `config.yaml` adalah pusat konfigurasi Hermes Agent. Formatnya YAML.

### Letak File
```
JHermUSB-portable/data/config.yaml
```

### Template Default
Template terkini (config v25, 732 baris) ada di `config/config.yaml.example`.
Berikut section utama yang ada di konfigurasi real:

```yaml
model:
  default: deepseek-v4-flash-free
  provider: opencode-zen
  base_url: https://opencode.ai/zen/v1
  api_mode: chat_completions
```

> **Catatan**: Konfigurasi real yang digunakan oleh Niumination sudah didokumentasikan lengkap di [SETUP_LENGKAP.md](SETUP_LENGKAP.md) dan template di `config/config.yaml.example`. Dokumentasi di bawah ini adalah panduan umum.

---

## 2. Section `model`

Mengontrol model AI dan parameter inference.

```yaml
model:
  provider: opencode-zen        # Penyedia model utama
  name: deepseek-v4-flash-free  # Nama model spesifik
  temperature: 0.7              # Kreativitas respons (0.0–2.0)
  max_tokens: 4096              # Maksimal token per respons
```

### Opsi Lengkap

| Parameter | Tipe | Default | Deskripsi |
|-----------|------|---------|-----------|
| `provider` | string | `opencode-zen` | Penyedia model: `opencode-zen`, `openai`, `anthropic`, `google`, `groq`, `together`, `ollama`, dll |
| `name` | string | `deepseek-v4-flash-free` | Nama model, tergantung provider |
| `temperature` | float | `0.7` | Semakin tinggi, semakin kreatif. 0.0 = deterministik |
| `max_tokens` | int | `4096` | Maks token dalam satu respons |
| `top_p` | float | `1.0` | Nucleus sampling (0.0–1.0) |
| `top_k` | int | `40` | Top-k sampling (1–100) |
| `presence_penalty` | float | `0.0` | Penalty untuk topik baru (-2.0–2.0) |
| `frequency_penalty` | float | `0.0` | Penalty untuk pengulangan (-2.0–2.0) |

### Penjelasan Parameter

**Temperature**: Mengontrol tingkat keacakan output.
- `0.0–0.3`: Jawaban faktual, konsisten (cocok untuk koding, analisis data)
- `0.4–0.7`: Seimbang (cocok untuk chat umum)
- `0.8–1.0`: Kreatif (cocok untuk menulis cerita, brainstorming)
- `1.1–2.0`: Eksploratif, kadang tidak koheren

**Max Tokens**: Batasi panjang respons.
- Nilai kecil (`512–1024`): Respons cepat dan singkat
- Nilai besar (`4096–8192`): Respons panjang dan detail

---

## 3. Section `agent`

Mengontrol perilaku dan identitas agent.

```yaml
agent:
  name: Hermas                     # Nama agent
  system_prompt: "Anda adalah..."  # Instruksi sistem
  auto_save: true                  # Auto-simpan percakapan
  stream: true                     # Streaming output token-by-token
  memory:
    enabled: true                  # Aktifkan memori percakapan
    max_messages: 50               # Maksimal pesan yang diingat
```

### Opsi Lengkap

| Parameter | Tipe | Default | Deskripsi |
|-----------|------|---------|-----------|
| `name` | string | `Hermes` | Nama panggilan agent |
| `system_prompt` | string | — | Instruksi sistem untuk agent |
| `auto_save` | bool | `true` | Simpan otomatis history percakapan |
| `stream` | bool | `true` | Tampilkan token satu per satu |
| `memory.enabled` | bool | `true` | Ingat percakapan sebelumnya |
| `memory.max_messages` | int | `50` | Jumlah pesan maksimal dalam memori |

### Tips System Prompt

System prompt adalah instruksi dasar yang membentuk kepribadian agent. Contoh:

```
# Asisten teknis
system_prompt: "Anda adalah asisten teknis yang ahli dalam pemrograman Python, JavaScript, dan DevOps. Berikan jawaban yang detail dengan contoh kode."

# Kreatif & santai
system_prompt: "Anda adalah teman ngobrol yang santai, humoris, dan kreatif. Gunakan bahasa sehari-hari yang akrab."

# Formal & profesional
system_prompt: "Anda adalah konsultan bisnis profesional. Berikan analisis yang mendalam, terstruktur, dan berbasis data."
```

Jika dikosongkan, Hermes Agent akan menggunakan system prompt default.

---

## 4. Section `web`

Mengontrol web interface (jika diaktifkan).

```yaml
web:
  enabled: false        # Aktifkan web UI (true/false)
  port: 8080            # Port untuk web server
  host: "127.0.0.1"    # Host (0.0.0.0 untuk akses dari perangkat lain)
```

| Parameter | Tipe | Default | Deskripsi |
|-----------|------|---------|-----------|
| `enabled` | bool | `false` | Set `true` untuk mengaktifkan web interface |
| `port` | int | `8080` | Port web server |
| `host` | string | `127.0.0.1` | Bind address. `0.0.0.0` untuk akses publik (via LAN) |

> **Catatan**: Web interface bersifat opsional. Sebagian besar pengguna cukup menggunakan CLI atau Telegram gateway.

---

## 5. Section `auxiliary`

Konfigurasi untuk gateway dan fitur tambahan.

```yaml
auxiliary:
  gateway:
    provider: telegram       # Platform gateway: telegram / discord
    token: ""                # Token bot dari BotFather
    allowed_users: []        # Daftar ID user yang diizinkan
```

### Telegram Gateway

| Parameter | Tipe | Deskripsi |
|-----------|------|-----------|
| `provider` | `telegram` | Gunakan Telegram sebagai platform gateway |
| `token` | string | Token bot dari [@BotFather](https://t.me/BotFather) |
| `allowed_users` | list[int] | Daftar ID Telegram yang bisa mengakses bot. Kosongkan untuk open access |

### Discord Gateway

```yaml
auxiliary:
  gateway:
    provider: discord
    token: "DISCORD_BOT_TOKEN"
    allowed_users: []
```

| Parameter | Tipe | Deskripsi |
|-----------|------|-----------|
| `provider` | `discord` | Gunakan Discord sebagai platform gateway |
| `token` | string | Token bot dari [Discord Developer Portal](https://discord.com/developers/applications) |
| `allowed_users` | list[int] | Daftar ID Discord yang bisa mengakses bot |

---

## 6. Section `display`

Mengontrol tampilan terminal.

```yaml
display:
  theme: default              # Tema tampilan
  skin: default               # Skin/stylesheet tambahan
  colors:
    primary: cyan             # Warna utama
    secondary: white          # Warna sekunder
    error: red                # Warna pesan error
    success: green            # Warna pesan sukses
    warning: yellow           # Warna pesan peringatan
```

### Opsi Lengkap

| Parameter | Tipe | Default | Deskripsi |
|-----------|------|---------|-----------|
| `theme` | string | `default` | Tema bawaan: `default`, `minimal`, `dark`, `light`, `retro`, `ocean` |
| `skin` | string | `default` | Skin kustom (CSS-like) |
| `colors.primary` | string | `cyan` | Warna utama UI |
| `colors.secondary` | string | `white` | Warna sekunder |
| `colors.error` | string | `red` | Warna untuk pesan error |
| `colors.success` | string | `green` | Warna untuk pesan sukses |
| `colors.warning` | string | `yellow` | Warna untuk peringatan |

### Daftar Warna yang Tersedia

- `black`, `red`, `green`, `yellow`, `blue`, `magenta`, `cyan`, `white`
- `bright_black`, `bright_red`, `bright_green`, `bright_yellow`
- `bright_blue`, `bright_magenta`, `bright_cyan`, `bright_white`
- Kode hex: `#FF5733`

---

## 7. Setting Provider opencode-zen

**opencode-zen** adalah penyedia default yang gratis dan langsung bisa dipakai.

### Konfigurasi Minimal
```yaml
model:
  provider: opencode-zen
  name: deepseek-v4-flash-free
```

### Konfigurasi Lengkap
```yaml
model:
  provider: opencode-zen
  name: deepseek-v4-flash-free
  temperature: 0.7
  max_tokens: 4096
  top_p: 1.0
  top_k: 40
  presence_penalty: 0.0
  frequency_penalty: 0.0
```

### Keunggulan opencode-zen
- ✅ **Gratis** — tanpa biaya, tanpa perlu kartu kredit
- ✅ **Tanpa API key** — langsung jalan
- ✅ **Kualitas tinggi** — model deepseek-v4-flash-free
- ✅ **Cepat** — response time rendah

---

## 8. Setting Vision Gemini

Aktifkan fitur analisis gambar menggunakan Google Gemini.

### Dapatkan API Key
1. Buka [Google AI Studio](https://aistudio.google.com/)
2. Klik **Get API Key** → **Create API Key**
3. Copy API key yang dihasilkan

### Konfigurasi
```yaml
vision:
  provider: gemini
  api_key: "AIzaSy..."           # Ganti dengan API key kamu
  model: gemini-2.5-flash        # Opsional, model default sudah sesuai
  
# Untuk model section, pastikan vision juga aktif
model:
  provider: opencode-zen
  name: deepseek-v4-flash-free
  vision_support: true           # Aktifkan dukungan vision
```

### Model Gemini yang Tersedia
| Model | Deskripsi |
|-------|-----------|
| `gemini-2.5-flash` | Cepat, efisien, untuk penggunaan umum |
| `gemini-2.5-pro` | Lebih akurat, untuk tugas kompleks |
| `gemini-2.0-flash` | Versi sebelumnya, tetap didukung |

### Cara Pakai Vision
1. Pastikan vision sudah dikonfigurasi
2. Dalam session, kirim path gambar:
   ```
   /analyze ~/gambar/foto.jpg
   ```
   atau cukup kirim:
   ```
   Analisis gambar ini: ~/gambar/foto.jpg
   ```
3. Agent akan otomatis mendeteksi dan menganalisis gambar

---

## 9. Setting Web Search Tavily

Aktifkan fitur pencarian internet real-time menggunakan Tavily.

### Daftar & Dapatkan API Key
1. Buka [tavily.com](https://tavily.com/)
2. Klik **Sign Up** (ada tier gratis — 1000 request/bulan)
3. Verifikasi email
4. Dapatkan API key dari dashboard

### Konfigurasi
```yaml
web_search:
  provider: tavily
  api_key: "tvly-..."            # Ganti dengan API key kamu
  search_depth: basic            # Opsional: basic / advanced
  max_results: 5                 # Jumlah hasil maksimal per pencarian
  include_domains: []            # Batasi domain tertentu
  exclude_domains: []            # Kecualikan domain tertentu
```

### Parameter Opsional

| Parameter | Tipe | Default | Deskripsi |
|-----------|------|---------|-----------|
| `search_depth` | string | `basic` | `basic` (cepat) atau `advanced` (lebih lengkap) |
| `max_results` | int | `5` | Jumlah hasil pencarian (1–20) |
| `include_domains` | list | `[]` | Hanya cari dari domain ini |
| `exclude_domains` | list | `[]` | Hindari domain ini dalam hasil |

### Cara Pakai Search
```bash
# Dalam session Hermes Agent
/search perkembangan AI tahun 2025
# atau
Cari berita terbaru tentang startup Indonesia
```

Agent akan:
1. Mencari di internet via Tavily
2. Merangkum hasil pencarian
3. Memberikan jawaban berdasarkan data real-time

---

## 10. Custom Theme / Skin

Hermes Agent mendukung kustomisasi tampilan terminal.

### Tema Bawaan
```yaml
display:
  theme: ocean       # Ganti tema sesuai selera
```

Tema tersedia:
| Tema | Deskripsi |
|------|-----------|
| `default` | Tema standar dengan warna cyan |
| `minimal` | Tampilan minimalis tanpa border |
| `dark` | Latar gelap total |
| `light` | Latar terang |
| `retro` | Tema vintage hijau monitor CRT |
| `ocean` | Nuansa biru laut |
| `forest` | Nuansa hijau alam |
| `sunset` | Nuansa jingga senja |

### Kustom Warna Manual
Jika tidak puas dengan tema bawaan, atur manual:

```yaml
display:
  theme: custom
  colors:
    primary: "#00FF88"        # Hijau neon
    secondary: "#CCCCCC"       # Abu-abu terang
    error: "#FF4444"           # Merah
    success: "#44FF44"         # Hijau
    warning: "#FFAA00"         # Jingga
    info: "#4488FF"            # Biru
    background: "#1A1A2E"      # Latar belakang
    text: "#E0E0E0"            # Warna teks utama
```

### Skin Kustom (Advanced)
```yaml
display:
  skin: my_custom_skin
  skin_path: "~/.hermes/skins/my_skin.yaml"  # Path ke file skin
```

File skin adalah file YAML yang mendefinisikan stylesheet lengkap untuk UI. Format ini memungkinkan kontrol penuh atas setiap elemen tampilan.

---

## Referensi Cepat Parameter

| Section | Parameter Wajib | Parameter Opsional |
|---------|----------------|-------------------|
| `model` | `provider` | `name`, `temperature`, `max_tokens`, `top_p`, `top_k`, `presence_penalty`, `frequency_penalty` |
| `agent` | — | `name`, `system_prompt`, `auto_save`, `stream`, `memory.enabled`, `memory.max_messages` |
| `vision` | `api_key` (jika pakai Gemini) | `provider`, `model` |
| `web_search` | `api_key` (jika pakai Tavily) | `provider`, `search_depth`, `max_results`, `include_domains`, `exclude_domains` |
| `image_gen` | `api_key` (jika pakai FAL) | `provider`, `model` |
| `auxiliary` | `token` (jika pakai gateway) | `provider`, `allowed_users` |
| `web` | — | `enabled`, `port`, `host` |
| `display` | — | `theme`, `skin`, `colors.*` |

---

> **Catatan**: Semua perubahan di `config.yaml` akan langsung terbaca saat Hermes Agent dijalankan ulang atau session baru dimulai. Tidak perlu rebuild.
>
> Lihat [README.md](../README.md) untuk memulai, [GATEWAY.md](GATEWAY.md) untuk setup gateway, atau [COMMANDS.md](../COMMANDS.md) untuk daftar perintah.

---

## 11. Migrasi Konfigurasi dari Mac Hermes USB ke Windows

Jika kamu sudah punya Hermes USB di Mac dan ingin semua konfigurasi, memories, skills, session history pindah ke Windows:

### Metode 1: Script Otomatis (Rekomendasi)

```powershell
# 1. Colok Mac Hermes USB ke Windows
# 2. Catat drive letter USB (misal D:)
# 3. Jalankan dari direktori JHermUSB:
powershell -ExecutionPolicy Bypass -File scripts\copy-config-from-usb.ps1 -UsbDrive D
```

Script ini akan menyalin:
- `data/config.yaml` — semua pengaturan agent
- `data/.env` — API keys
- `data/memories/` — catatan memori
- `data/skills/` — skill & workflow
- `data/sessions/` — history percakapan
- `data/hooks/`, `data/scripts/`, `data/cron/`, `data/gateway/`

### Metode 2: Manual

1. Colok Mac Hermes USB ke Windows
2. Buka File Explorer, temukan drive USB (misal `D:`)
3. Navigasi ke `D:\HermesAgent\HermesAgentUSB\data`
4. Copy **semua isi folder** (Ctrl+A → Ctrl+C)
5. Tempel ke `JHermUSB-portable\data\` (Ctrl+V — pilih "Replace All")

### Apa yang Akan Pindah?

| Item | Ada di Mac USB? | Fungsi |
|------|----------------|--------|
| `config.yaml` ✅ | Ya | Semua pengaturan agent (sama di Windows & Mac) |
| `.env` ✅ | Ya (terproteksi) | API keys untuk Telegram, Tavily, Gemini, dll |
| `memories/` ✅ | Ya | Memori jangka panjang & user profile |
| `skills/` ✅ | Ya | Workflow & prosedur tersimpan |
| `sessions/` ✅ | Ya | History percakapan sebelumnya |
| `state.db` ✅ | Ya | Database sesi aktif |

### Perhatian

- ⚠️ **Jangan** copy folder `.cache/`, `src/`, atau `venv/` — itu spesifik per OS
- ⚠️ Jika `.env` tidak tercopy (karena permission), isi manual dari template di `config/.env.example`
- ⚠️ Path absolut di `config.yaml` (seperti `cwd`, `workdir`) mungkin perlu disesuaikan untuk Windows
- ✅ `data/.env` harus tetap terjaga kerahasiaannya — jangan commit ke GitHub
- ✅ Semua path akan otomatis menyesuaikan karena Hermes pakai `HERMES_HOME` environment variable
