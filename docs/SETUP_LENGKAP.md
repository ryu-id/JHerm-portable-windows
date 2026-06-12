# Setup Lengkap Hermes USB — Niumination

Dokumentasi lengkap konfigurasi dan struktur Hermes Agent Portable yang digunakan oleh **Niumination** (Afrizal Munthe, Aceh Tengah).

> **Base path**: `/Volumes/HermesAgent/HermesAgentUSB/`  
> **Data path**: `/Volumes/HermesAgent/HermesAgentUSB/data/`  
> **Config version**: 25  
> **Model**: `deepseek-v4-flash-free` via `opencode-zen` (GRATIS)  
> **Gateway**: Telegram (connected)  
> **OS**: macOS (26.5 Tahoe)

---

## 1. Arsitektur Sistem

```
┌─────────────────────────────────────────────────────────┐
│                    Hermes USB Drive                      │
│  /Volumes/HermesAgent/                                   │
│  ├── HermesAgentUSB/          ← Root Hermes Portable     │
│  │   ├── data/                ← Semua data & config      │
│  │   │   ├── config.yaml      ← Konfigurasi utama (v25)  │
│  │   │   ├── .env             ← API keys (terenkripsi)   │
│  │   │   ├── SOUL.md          ← System prompt awal       │
│  │   │   ├── skills/          ← 25+ kategori skill       │
│  │   │   ├── cron/            ← Jadwal tugas otomatis    │
│  │   │   ├── memories/        ← Memori jangka panjang    │
│  │   │   ├── sessions/        ← Riwayat percakapan       │
│  │   │   ├── scripts/         ← Script cron & tools      │
│  │   │   ├── state.db         ← Database sesi (SQLite)   │
│  │   │   ├── logs/            ← Log sistem & gateway     │
│  │   │   ├── gateway-service/ ← Service gateway          │
│  │   │   ├── bin/             ← Binary tambahan (tirith) │
│  │   │   ├── image_cache/     ← Cache gambar             │
│  │   │   └── audio_cache/     ← Cache audio TTS          │
│  │   ├── src/hermes-agent/    ← Source code Hermes       │
│  │   ├── scripts/             ← Launcher scripts         │
│  │   └── launch.sh            ← Entry point              │
│  │
│  └── .cache/unix-home/        ← Home virtual untuk sandbox│
│                                                           │
│  Integration Eksternal:                                   │
│  ├── ~/Desktop/Niumination/   ← Semua proyek & data      │
│  │   ├── BACKLOG.md           ← Prioritas master          │
│  │   ├── PI/                  ← Personal Inventory (API) │
│  │   ├── brain/               ← Obsidian vault            │
│  │   ├── Niu-Flow/            ← Multi-agent pipeline      │
│  │   ├── niu-vermilion/       ← Second Brain (Next.js 16)  │
│  │   └── JHermUSB-portable/   ← Repo GitHub ini           │
│  ├── Telegram                 ← Gateway utama             │
│  ├── GitHub (Niumination)     ← 66 repositori publik    │
│  └── OpenRouter               ← Fallback provider         │
└─────────────────────────────────────────────────────────┘
```

---

## 2. Provider & Model

| Komponen | Provider | Model | Biaya |
|----------|----------|-------|-------|
| **AI Utama** | opencode-zen | deepseek-v4-flash-free | **GRATIS** |
| **Vision** | Gemini (Google) | gemini-2.5-flash | Gratis (limit) |
| **Web Search** | Tavily | — | 1000 req/bln gratis |
| **Image Gen** | OpenAI Codex | gpt-image-2-medium | BYOK |
| **Fallback** | OpenRouter | anthropic/claude-sonnet-4 (config) | BYOK |
| **TTS** | Edge (Microsoft) | en-US-AriaNeural | Gratis |
| **STT** | Local (whisper) | base | Gratis |

### Cara Kerja Provider Chain

```
User Input → opencode-zen (utama)
               ↓ gagal (429/503/529)
             OpenRouter (fallback)
               ↓ gagal
             Error → user notified
```

---

## 3. Skills Tree (25+ Kategori)

Semua skills ada di `/Volumes/HermesAgent/HermesAgentUSB/data/skills/`.

| Kategori | Skills |
|----------|--------|
| **apple** | apple-services, macos-computer-use |
| **autonomous-ai-agents** | claude-code, codex, hermes-agent, jcode, niu-flow, opencode |
| **creative** | architecture-diagram, ascii-art, ascii-video, claude-design, comfyui, excalidraw, humanizer, ideation, manim-video, p5js, pixel-art, popular-web-designs, pretext, songwriting-and-ai-music, touchdesigner-mcp |
| **data-science** | jupyter-live-kernel |
| **devops** | kanban-orchestrator, kanban-worker, webhook-subscriptions |
| **dogfood** | dogfood |
| **email** | himalaya |
| **gaming** | minecraft-modpack-server, pokemon-player |
| **github** | codebase-inspection, git-commit-surgery, github-auth, github-code-review, github-pr-workflow, github-repo-management |
| **mcp** | native-mcp |
| **media** | gif-search, songsee, spotify, youtube-content |
| **mlops** | huggingface-hub, evaluating-llms-harness, weights-and-biases, llama-cpp, obliteratus, serving-llms-vllm, audiocraft-audio-generation, segment-anything-model, dspy |
| **note-taking** | obsidian, second-brain |
| **productivity** | airtable, google-workspace, linear, maps, nano-pdf, notion, ocr-and-documents, powerpoint, project-backlog, teams-meeting-pipeline |
| **red-teaming** | godmode |
| **research** | arxiv, blogwatcher, information-integrity, llm-wiki, polymarket |
| **smart-home** | openhue |
| **social-media** | xurl |
| **software-development** | filesystem-audit-cleanup, government-portal, hermes-agent-skill-authoring, node-inspect-debugger, project-context-engineering, project-inventory-dashboard, python-debugpy, systematic-debugging, update-niu-dash, web-dashboard-ux, writing-plans |
| **yuanbao** | yuanbao |

---

## 4. Cron Jobs

### 4.1 Brain Daily Capture
- **ID**: `2e98df211aaa`
- **Jadwal**: Setiap hari jam **21:00 WIB** (`0 21 * * *`)
- **Script**: `data/scripts/brain-capture.py`
- **Fungsi**: Membuat daily note di Obsidian vault (`brain/inbox/YYYY-MM-DD-daily.md`)
- **Mode**: `no_agent=true` (script-only, tanpa LLM)
- **Deliver**: Telegram DM ke Afrizal

### 4.2 Memory Checkpoint
- **ID**: `663b902a9ce5`
- **Jadwal**: Setiap **6 jam** (`0 */6 * * *`)
- **Script**: `data/scripts/checkpoint.py`
- **Fungsi**: Backup `BACKLOG.md` ke direktori checkpoint dengan timestamp
- **Mode**: `no_agent=true` (script-only)

---

## 5. Gateway Telegram

### Status Saat Ini
```json
{
  "state": "connected",
  "platforms": {
    "telegram": {
      "state": "connected",
      "updated_at": "2026-06-10T03:40:43+00:00"
    }
  }
}
```

### Channel Terdaftar
- **DM**: Afrizal Munthe (ID: 2077300493)
- **Reactions**: Nonaktif
- **Streaming**: Aktif di Telegram

### Cara Kerja
```
Telegram DM → Hermes Gateway → Session Hermes → Response → Telegram
```

---

## 6. Memory System

Hermes memiliki dua jenis memori persisten:

### 6.1 MEMORY.md (Catatan Teknis)
- **Lokasi**: `data/memories/MEMORY.md`
- **Isi**: 
  - Konfigurasi Hermes USB dan OpenCode
  - Setup Niu-Flow
  - GitHub auth (SSH keys)
  - Lokasi API keys (PI/)
  - Prioritas BACKLOG.md
  - Obsidian vault config
  - Computer Use / cua-driver

### 6.2 USER.md (Profil User)
- **Lokasi**: `data/memories/USER.md`
- **Isi**:
  - Preferensi Bahasa Indonesia
  - Gaya jawaban terstruktur
  - Data user (Afrizal, Aceh Tengah)
  - GitHub org Niumination
  - Preferensi UI (dual context)
  - Protocol YOLO mode

---

## 7. Computer Use (cua-driver)

| Komponen | Detail |
|----------|--------|
| **Driver** | cua-driver v0.5.1 |
| **Aksesibilitas** | ✅ Granted |
| **Screen Recording** | ✅ Granted |
| **Workaround** | `HOME=/Users/zaryu` saat serve (socket Unix tidak bisa di Hermes USB) |
| **Mode** | Background (tidak steal cursor/focus) |

---

## 8. Integrasi Eksternal

### 8.1 Obsidian Vault
- **Path**: `~/Desktop/Niumination/brain/`
- **Plugins**: 9 (surfing, terminal, net-clip, read-it-later, opencode, app-launcher, media-extended, workspaces-plus, style-settings)
- **Themes**: 5
- **Terintegrasi**: Cron brain-daily-capture jam 21:00 WIB

### 8.2 Niu-Flow (Multi-Agent Pipeline)
- **Path**: `~/Desktop/Niumination/Niu-Flow/`
- **Pipeline**: Parallel (ThreadPoolExecutor, max 3 workers)
- **Auto-sync**: GitHub (github.com/niumination/niu-flow)
- **Provider**: opencode → openrouter
- **Model**: deepseek-v4-flash-free

### 8.3 GitHub
- **Account**: Niumination (ID: 123625275)
- **Auth**: SSH keys only (`git@github.com:`)
- **Total Repos**: 66 (per Juni 2026)
- **Key Repos**: lihat [README.md](../README.md)

### 8.4 OpenCode CLI
- **Config**: `~/.config/opencode/`
- **Data**: `~/.local/share/opencode/`
- **Auth**: `~/.local/share/opencode/auth.json`

---

## 9. Struktur Data Hermes USB

```
data/
├── config.yaml            ← Konfigurasi utama (732 baris, v25)
├── .env                   ← API keys (dilindungi)
├── SOUL.md                ← System prompt awal
├── auth.json              ← Autentikasi
├── channel_directory.json ← Daftar channel/platform
├── state.db               ← Database sesi (SQLite, ~110 MB)
├── gateway_state.json     ← Status gateway
├── processes.json         ← Proses background
├── models_dev_cache.json  ← Cache model catalog
│
├── skills/                ← 25+ kategori skills
├── cron/                  ← Jadwal cron + output
├── memories/              ← MEMORY.md + USER.md
├── sessions/              ← Riwayat percakapan
├── scripts/               ← Script pendukung
├── logs/                  ← Log sistem
├── gateway-service/       ← Service gateway
├── hooks/                 ← Event hooks
├── pairing/               ← Pairing data
│
├── bin/tirith             ← Security scanner
├── image_cache/           ← Gambar dari image_gen
├── audio_cache/           ← Audio dari TTS
├── cache/                 ← Cache umum
├── sandboxes/             ← Sandbox environments
└── lsp/                   ← LSP servers
```

---

## 10. Parameter Penting di config.yaml

| Section | Key Parameter | Value | Keterangan |
|---------|--------------|-------|------------|
| `model` | `provider` | `opencode-zen` | AI utama gratis |
| `model` | `default` | `deepseek-v4-flash-free` | Model default |
| `auxiliary.vision` | `provider` | `gemini` | Vision/analisis gambar |
| `auxiliary.vision` | `model` | `gemini-2.5-flash` | Model vision |
| `web` | `backend` | `tavily` | Web search |
| `image_gen` | `provider` | `openai-codex` | Generate gambar |
| `delegation` | `max_concurrent_children` | `3` | Max 3 sub-agent paralel |
| `delegation` | `max_spawn_depth` | `1` | Sub-agent tidak bisa spawn lagi |
| `memory` | `memory_char_limit` | `2200` | Max chars MEMORY.md |
| `memory` | `user_char_limit` | `1375` | Max chars USER.md |
| `display` | `personality` | `kawaii` | Gaya interaksi |
| `display` | `language` | `en` | Bahasa default |
| `display.platforms.telegram` | `streaming` | `true` | Streaming di Telegram |
| `compression` | `enabled` | `true` | Kompresi konteks aktif |
| `compression` | `target_ratio` | `0.2` | Target kompresi 20% |
| `curator` | `enabled` | `true` | Manajemen skill otomatis |
| `security` | `tirith_enabled` | `true` | Security scanner |
| `tool_loop_guardrails` | `warnings_enabled` | `true` | Proteksi loop |
| `platform_toolsets.telegram` | — | 17 tools | Fitur penuh di Telegram |

---

## 11. Keamanan

- **API keys**: Disimpan di `PI/` (Personal Inventory) — TIDAK di GitHub
- **.env**: Dilindungi — tidak bisa dibaca langsung oleh tools
- **Secrets redaction**: Aktif (`redact_secrets: true`)
- **Tirith**: Security scanner untuk command execution
- **Command allowlist**: Proteksi dari command destruktif
- **GitHub**: SSH keys only, tidak ada token di repo publik
- **Session DB**: ~110 MB, menyimpan semua riwayat chat (raw)

> ⚠️ **Peringatan**: Hermes USB berisi **semua sesi percakapan** dan **kredensial**. Jika USB hilang, semua data bisa dibaca siapa saja yang punya akses fisik.

---

## 12. Referensi

| Dokumentasi | Path |
|-------------|------|
| Panduan Instalasi | [INSTALL.md](../INSTALL.md) |
| Daftar Perintah | [COMMANDS.md](../COMMANDS.md) |
| Panduan Konfigurasi | [KONFIGURASI.md](KONFIGURASI.md) |
| Panduan Gateway | [GATEWAY.md](GATEWAY.md) |
| Hermes Official Docs | [hermes-agent.nousresearch.com](https://hermes-agent.nousresearch.com/docs) |
| Hermes GitHub | [github.com/NousResearch/hermes-agent](https://github.com/NousResearch/hermes-agent) |

---

> **Dibuat**: 10 Juni 2026  
> **Oleh**: Niumination (Afrizal Munthe) — Aceh Tengah  
> **Hermes Config Version**: 25
