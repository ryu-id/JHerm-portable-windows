@echo off
REM =====================================================
REM Hermes Gateway Auto-Start Script (Windows)
REM Location: USB drive scripts/ folder
REM Auto-detects drive letter using %~d0
REM =====================================================

setlocal enabledelayedexpansion

REM Get the drive letter where THIS batch file is located
set USB_DRIVE=%~d0
set HERMES_HOME=%USB_DRIVE%\HermesAgentUSB\data
set HERMES_SRC=%USB_DRIVE%\HermesAgentUSB\src\hermes-agent
set HERMES_PYTHON=%USB_DRIVE%\HermesAgentUSB\.cache\runtimes\windows-x64\venv\Scripts\python.exe

REM Wait for USB drive to be ready (if needed)
if not exist "%HERMES_PYTHON%" (
    echo Waiting for USB drive...
    timeout /t 5 /nobreak >nul
)

REM Set HERMES_HOME for the gateway
set HERMES_HOME=%HERMES_HOME%

REM Start the gateway
cd /d "%HERMES_SRC%"
"%HERMES_PYTHON%" -m hermes_cli.main gateway run --replace

exit /b %ERRORLEVEL%
