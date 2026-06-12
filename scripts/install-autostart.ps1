# ============================================================================
# install-autostart.ps1
# Hermes Gateway — Windows Scheduled Task Installer
# ============================================================================
# Creates a Scheduled Task that starts the Hermes Gateway at user logon
# and sends a Telegram notification when ready.
#
# Portable — detects the JHermUSB-portable root automatically.
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File "scripts\install-autostart.ps1"
# ============================================================================

# ---------- Auto-detect paths ----------
$ScriptDir    = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot     = Split-Path -Parent $ScriptDir
$RuntimeScript = Join-Path $ScriptDir "start-gateway-and-notify.ps1"
$VbsPath      = Join-Path $RepoRoot "start-hermes-gateway.vbs"

# ---------- Configuration ----------
$TaskName        = "Hermes Gateway"
$TaskDescription = "Hermes Agent Gateway — auto-start on Windows login + Telegram notification"

# ---------- Validate ----------
if (-not (Test-Path $RuntimeScript)) {
    Write-Error "Runtime script not found: $RuntimeScript"
    Write-Error "Expected at: <repo>\scripts\start-gateway-and-notify.ps1"
    exit 1
}

if (-not (Test-Path (Join-Path $RepoRoot "launch.bat"))) {
    Write-Error "launch.bat not found at repo root: $RepoRoot"
    exit 1
}

Write-Output ""
Write-Output "============================================="
Write-Output "  Hermes Gateway — Autostart Installer"
Write-Output "============================================="
Write-Output ""
Write-Output "Repo Root: $RepoRoot"
Write-Output "Script:    $RuntimeScript"
Write-Output ""

# ---------- Step 1: Remove old startup folder shortcut ----------
$StartupPath = [Environment]::GetFolderPath('Startup')
$OldLnk      = Join-Path $StartupPath "Hermes Gateway.lnk"

if (Test-Path $OldLnk) {
    Remove-Item $OldLnk -Force
    Write-Output "[OK] Removed old startup shortcut: $OldLnk"
}
if (Test-Path (Join-Path $StartupPath "gateway-launcher.vbs")) {
    Remove-Item (Join-Path $StartupPath "gateway-launcher.vbs") -Force
    Write-Output "[OK] Removed old VBS from startup folder"
}

# ---------- Step 2: Remove any existing SchTask ----------
$existing = Get-ScheduledTask -TaskName $TaskName -ErrorAction SilentlyContinue
if ($existing) {
    Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false
    Write-Output "[OK] Removed existing scheduled task: $TaskName"
}

# ---------- Step 3: Get current user ----------
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
Write-Output "[INFO] Current user: $currentUser"

# ---------- Step 4: Create the Scheduled Task ----------
$Action = New-ScheduledTaskAction `
    -Execute "powershell.exe" `
    -Argument "-ExecutionPolicy Bypass -File `"$RuntimeScript`"" `
    -WorkingDirectory $RepoRoot

$Trigger = New-ScheduledTaskTrigger -AtLogOn -User $currentUser
$Trigger.Delay = "PT15S"

$Settings = New-ScheduledTaskSettingsSet `
    -AllowStartIfOnBatteries `
    -DontStopIfGoingOnBatteries `
    -StartWhenAvailable `
    -Hidden:$true `
    -Compatibility Win8

$Principal = New-ScheduledTaskPrincipal `
    -UserId $currentUser `
    -LogonType Interactive `
    -RunLevel Limited

Register-ScheduledTask `
    -TaskName $TaskName `
    -Action $Action `
    -Trigger $Trigger `
    -Settings $Settings `
    -Principal $Principal `
    -Description $TaskDescription `
    -Force

# ---------- Step 5: Verify ----------
$verify = Get-ScheduledTask -TaskName $TaskName -ErrorAction SilentlyContinue
if ($verify) {
    Write-Output ""
    Write-Output "============================================="
    Write-Output "  ✅  INSTALLATION SUCCESSFUL"
    Write-Output "============================================="
    Write-Output ""
    Write-Output "  Task Name : $($verify.TaskName)"
    Write-Output "  State     : $($verify.State)"
    Write-Output "  Trigger   : At logon (15s delay)"
    Write-Output "  Script    : $RuntimeScript"
    Write-Output ""
    Write-Output "  The gateway will auto-start the next time"
    Write-Output "  you log into Windows."
    Write-Output ""
    
    # ---------- Step 6: Offer to test ----------
    $testNow = Read-Host "  Test now? The script will send a notification [y/N]"
    if ($testNow -eq "y" -or $testNow -eq "Y") {
        Write-Output ""
        Write-Output "Running test..."
        Start-ScheduledTask -TaskName $TaskName
        Write-Output "Task started! Check Telegram in a few seconds."
        Write-Output "Log: $RuntimeScript"
    }
    
} else {
    Write-Error "Task creation failed!"
    exit 1
}

Write-Output ""
Write-Output "============================================="
