@echo off
REM ===========================================================================
REM remove-autostart.bat
REM Hermes Gateway — Windows Scheduled Task Uninstaller
REM ===========================================================================
REM Removes the Hermes Gateway Scheduled Task and cleans up startup folder.
REM
REM Usage:
REM   Double-click or run: scripts\remove-autostart.bat
REM ===========================================================================

setlocal enabledelayedexpansion
cd /d "%~dp0"

echo.
echo =============================================
echo   Hermes Gateway — Autostart Uninstaller
echo =============================================
echo.

REM --- Step 1: Remove Scheduled Task ---
echo [1/3] Removing Scheduled Task "Hermes Gateway"...
schtasks /Delete /F /TN "Hermes Gateway" >nul 2>&1
if %ERRORLEVEL% equ 0 (
    echo   [OK] Task removed.
) else (
    echo   [..] Task not found (already clean).
)

REM --- Step 2: Remove startup folder shortcut ---
echo [2/3] Cleaning startup folder...
set STARTUP_DIR=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup
if exist "%STARTUP_DIR%\Hermes Gateway.lnk" (
    del "%STARTUP_DIR%\Hermes Gateway.lnk" /Q
    echo   [OK] Removed startup shortcut.
) else (
    echo   [..] No shortcut found.
)
if exist "%STARTUP_DIR%\gateway-launcher.vbs" (
    del "%STARTUP_DIR%\gateway-launcher.vbs" /Q
    echo   [OK] Removed startup VBS.
) else (
    echo   [..] No VBS found.
)

REM --- Step 3: Cleanup ---
echo [3/3] Verifying...
schtasks /Query /TN "Hermes Gateway" >nul 2>&1
if %ERRORLEVEL% equ 0 (
    echo   [WARN] Task still exists — try running as Administrator.
) else (
    echo   [OK] Task fully removed.
)

echo.
echo =============================================
echo   ✅  Hermes Gateway autostart removed.
echo =============================================
echo.
echo You can reinstall anytime by running:
echo   scripts\install-autostart.ps1
echo.
pause
