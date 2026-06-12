' Hermes Gateway - Telegram Startup Notification
' Runs silently at Windows startup, sends Telegram notification when gateway is ready.
' Calls the PowerShell script with network wait + retry logic.

Set WshShell = CreateObject("WScript.Shell")

' Path to the improved PowerShell notification script (with network check + retries)
strScript = "D:\DATA C\Vermilion\mount-path\JHermUSB-portable\scripts\start-hermes-and-notify.ps1"

' Run hidden (0 = hide, False = async)
strCmd = "powershell -ExecutionPolicy Bypass -File """ & strScript & """"
WshShell.Run strCmd, 0, False
