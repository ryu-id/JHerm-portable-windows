# ============================================================================
# start-gateway-and-notify.ps1
# Hermes Gateway Auto-Start with Telegram Notification (Windows)
# ============================================================================
# Portable script — auto-detects the JHermUSB-portable root directory.
# Designed to run from Windows Scheduled Task or Startup folder.
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File "scripts\start-gateway-and-notify.ps1"
# ============================================================================

# ---------- Auto-detect paths ----------
# This script lives at: <REPO_ROOT>\scripts\start-gateway-and-notify.ps1
$ScriptPath   = if ($MyInvocation.MyCommand.Path) { $MyInvocation.MyCommand.Path } else { "$PSScriptRoot\start-gateway-and-notify.ps1" }
$ScriptDir    = Split-Path -Parent $ScriptPath
$RepoRoot     = Split-Path -Parent $ScriptDir   # parent of scripts/ = repo root
$DataPath     = Join-Path $RepoRoot "data"
$EnvFile      = Join-Path $DataPath ".env"
$GatewayState = Join-Path $DataPath "gateway_state.json"
$LogDir       = Join-Path $DataPath "logs"
$Launcher     = Join-Path $RepoRoot "launch.bat"

# ---------- Helpers ----------
function Write-Log($msg) {
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Write-Output "[$timestamp] $msg"
}

function Get-EnvValue {
    param([string]$FilePath, [string]$Key)
    if (-not (Test-Path $FilePath)) { return $null }
    $lines = Get-Content $FilePath -ErrorAction SilentlyContinue
    foreach ($line in $lines) {
        if ($line -match "^$Key=(.+)$") {
            return $matches[1].Trim()
        }
    }
    return $null
}

function Wait-ForNetwork {
    <#
    .SYNOPSIS
        Wait until internet connectivity is available (up to $TimeoutSeconds).
    #>
    param([int]$TimeoutSeconds = 60)
    
    $elapsed = 0
    while ($elapsed -lt $TimeoutSeconds) {
        try {
            $req = [System.Net.WebRequest]::Create("https://api.telegram.org")
            $req.Timeout = 3000
            $resp = $req.GetResponse()
            $resp.Close()
            return $true
        } catch {
            # Network not ready yet
        }
        Start-Sleep -Seconds 3
        $elapsed += 3
    }
    return $false
}

# ---------- Ensure log directory ----------
if (-not (Test-Path $LogDir)) { New-Item -ItemType Directory -Path $LogDir -Force | Out-Null }

Write-Log "=== Hermes Gateway Startup Script ==="
Write-Log "Repo Root: $RepoRoot"
Write-Log "Launcher:  $Launcher"

# ---------- Validate launcher ----------
if (-not (Test-Path $Launcher)) {
    Write-Log "ERROR: launch.bat not found at $Launcher"
    exit 1
}

# ---------- Read Telegram config ----------
$BotToken     = Get-EnvValue -FilePath $EnvFile -Key "TELEGRAM_BOT_TOKEN"
$HomeChannel  = Get-EnvValue -FilePath $EnvFile -Key "TELEGRAM_HOME_CHANNEL"
if (-not $HomeChannel) { $HomeChannel = "" }

if ($BotToken) {
    Write-Log "TELEGRAM_BOT_TOKEN: found ($($BotToken.Length) chars)"
} else {
    Write-Log "TELEGRAM_BOT_TOKEN: NOT FOUND — notification will be skipped"
}
Write-Log "TELEGRAM_HOME_CHANNEL: $HomeChannel"

# ---------- Gateway state detection ----------
function Is-GatewayReady {
    if (-not (Test-Path $GatewayState)) { return $false }
    try {
        $state = Get-Content $GatewayState -Raw -ErrorAction Stop | ConvertFrom-Json
        return ($state.gateway_state -eq "running" -and 
                $state.platforms.telegram.state -eq "connected")
    } catch {
        return $false
    }
}

# ---------- Start or skip gateway ----------
if (Is-GatewayReady) {
    Write-Log "Gateway already running, Telegram connected. Skipping gateway start."
} else {
    Write-Log "Starting Hermes Gateway via launch.bat..."
    
    # Launch gateway in a hidden window via launch.bat
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = "cmd.exe"
    $psi.Arguments = "/c `"$Launcher`" hermes gateway"
    $psi.WindowStyle = [System.Diagnostics.ProcessWindowStyle]::Hidden
    $psi.CreateNoWindow = $true
    $psi.UseShellExecute = $false
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    
    $proc = [System.Diagnostics.Process]::Start($psi)
    Write-Log "Gateway process started (PID: $($proc.Id))"
}

# ---------- Wait for gateway readiness ----------
$ready = $false
$timeout = 45
$elapsed = 0

Write-Log "Waiting for gateway to connect Telegram (timeout: ${timeout}s)..."
while ($elapsed -lt $timeout) {
    Start-Sleep -Seconds 2
    $elapsed += 2
    
    if (Is-GatewayReady) {
        $ready = $true
        Write-Log "Gateway is ready! Telegram connected after ~${elapsed}s."
        break
    }
}

# ---------- Send Telegram notification ----------
if ($ready -and $BotToken) {
    Write-Log "Waiting for network connectivity..."
    $networkReady = Wait-ForNetwork -TimeoutSeconds 60
    if (-not $networkReady) {
        Write-Log "WARNING: Network not available after 60s — will still try to send."
    } else {
        Write-Log "Network is available."
    }
    
    $computerName = $env:COMPUTERNAME
    $timestamp = (Get-Date).ToString("dd/MM/yyyy HH:mm:ss")
    
    $message = @"
$([char]0x2705) *Hermes Gateway Aktif*
_Server:_ $computerName
_Waktu:_ $timestamp

Hermes Agent sudah siap menerima perintah!
"@
    
    $body = @{
        chat_id = $HomeChannel
        text = $message
        parse_mode = "Markdown"
    } | ConvertTo-Json
    
    $url = "https://api.telegram.org/bot$BotToken/sendMessage"
    $sent = $false
    
    # Retry up to 3 times
    for ($attempt = 1; $attempt -le 3; $attempt++) {
        Write-Log "Sending Telegram notification (attempt $attempt/3)..."
        try {
            $response = Invoke-RestMethod -Uri $url -Method Post -Body $body -ContentType "application/json" -ErrorAction Stop
            Write-Log "Telegram notification sent successfully!"
            $sent = $true
            break
        } catch {
            $errMsg = $_.Exception.Message
            Write-Log "Attempt $attempt failed: $errMsg"
            if ($attempt -lt 3) {
                $waitSec = $attempt * 5
                Write-Log "Retrying in ${waitSec}s..."
                Start-Sleep -Seconds $waitSec
            }
        }
    }
    
    if (-not $sent) {
        Write-Log "All attempts to send Telegram notification failed."
    }
    
    Write-Log "Notification result: sent=$sent"
    
} elseif ($ready) {
    Write-Log "Gateway is ready but TELEGRAM_BOT_TOKEN not found. Notification skipped."
} else {
    Write-Log "Gateway did not become ready within ${timeout}s. Check manually."
    Write-Log "Try running: launch.bat hermes doctor"
}

Write-Log "=== Hermes Gateway Startup Script Complete ==="
