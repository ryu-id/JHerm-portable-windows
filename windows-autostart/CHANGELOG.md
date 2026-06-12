# Hermes Gateway Windows Autostart — Summary of Changes

## 🔄 Files Changed

### 🆕 New Files

| File | Description | Lines |
|---|---|---|
| `scripts/start-gateway-and-notify.ps1` | Portable runtime — auto-detects repo root, launches gateway via `launch.bat`, waits for Telegram connection, sends notification | 201 |
| `scripts/install-autostart.ps1` | One-click installer — creates Scheduled Task "Hermes Gateway" at logon (15s delay) | 132 |
| `scripts/remove-autostart.bat` | One-click uninstaller — removes task + cleans startup folder | 63 |
| `windows-autostart/README.md` | Standalone project documentation for the autostart feature | 93 |

### 📝 Modified Files

| File | Change | Lines |
|---|---|---|
| `scripts/GATEWAY_AUTOSTART.md` | **Rewritten** — updated with new Scheduled Task approach, portable paths, install/uninstall instructions, troubleshooting | 167 |
| `scripts/setup-windows.ps1` | **Added** optional autostart prompt at end of setup (section 12), renumbered Mark ready to section 13 | 474 (+42) |

### 🗑️ Files Removed (from earlier setup)

| File | Reason |
|---|---|
| `scripts/hermes-notify.vbs` | Replaced by unified `start-gateway-and-notify.ps1` |
| `scripts/hermes-notify-startup.ps1` | Replaced by unified `start-gateway-and-notify.ps1` |
| `scripts/read-env.ps1` | Inline env reading in runtime script |

## 🏗️ Architecture

```
                  ┌──────────────────────────────┐
                  │    setup-windows.ps1           │
                  │  (optional prompt at end)      │
                  └──────────────┬───────────────┘
                                 │ user says "y"
                                 ▼
                  ┌──────────────────────────────┐
                  │  install-autostart.ps1         │
                  │  → Creates Scheduled Task     │
                  │  → Cleans old startup folder  │
                  └──────────────┬───────────────┘
                                 │
                         ╔══════╧══════╗
                         ║ Windows Login ║
                         ╚══════╤══════╝
                                │
                  ┌──────────────▼───────────────┐
                  │ Scheduled Task "Hermes Gateway"  │
                  │ (AtLogon, 15s delay, hidden)     │
                  └──────────────┬───────────────┘
                                 │
                  ┌──────────────▼───────────────┐
                  │ start-gateway-and-notify.ps1   │
                  │  • Auto-detect repo root       │
                  │  • Check if gateway running    │
                  │  • If not: launch.bat gateway  │
                  │  • Wait for Telegram connect   │
                  │  • Wait for network (60s)      │
                  │  • Send Telegram notification  │
                  └──────────────┬───────────────┘
                                 │
                         ╔══════╧══════╗
                         ║ Telegram Bot ║
                         ╚═════════════╝
                    "✅ Hermes Gateway Aktif"
```

## 🧪 Verification

After install, test with:
```powershell
Start-ScheduledTask "Hermes Gateway"
Start-Sleep 10
Get-ScheduledTaskInfo "Hermes Gateway"
```
Expected: `LastTaskResult = 0` + Telegram notification arrives.

## 💡 Design Decisions

1. **Scheduled Task over Startup Folder** — More reliable (survives reboots, no VBS file vanishing), proper execution logging in Task Scheduler.
2. **Portable path detection** — All scripts derive repo root from `$PSScriptRoot` (parent of `scripts/`), no hardcoded paths.
3. **Network wait** — Up to 60s waiting for `api.telegram.org` before sending notification, prevents silent failure when network isn't ready.
4. **Gateway state detection** — Polls `data/gateway_state.json` instead of relying on process PID (which may be stale).
5. **Integration into setup-windows.ps1** — Autostart is optional but offered at the right moment (after setup completes), so the user doesn't have to run a second step.
