# Installs the Roblox Studio save-prompt watchdog on this PC:
#   - Startup shortcut that runs studio-save-watchdog.ps1 (from this folder) hidden at every login
#   - starts it now (restarting any copy already running, so it uses this script)
# Usage:     powershell -ExecutionPolicy Bypass -File install-studio-save-watchdog.ps1
# Uninstall: powershell -ExecutionPolicy Bypass -File install-studio-save-watchdog.ps1 -Uninstall

param([switch]$Uninstall)

$script = Join-Path $PSScriptRoot 'studio-save-watchdog.ps1'
$lnk    = Join-Path ([Environment]::GetFolderPath('Startup')) 'Roblox Studio Save Watchdog.lnk'
$ps     = "$env:WINDIR\System32\WindowsPowerShell\v1.0\powershell.exe"

# Stop any running copy
Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" |
    Where-Object { $_.CommandLine -like '*studio-save-watchdog.ps1*' -and $_.ProcessId -ne $PID } |
    ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }

if ($Uninstall) {
    Remove-Item $lnk -ErrorAction SilentlyContinue
    Write-Host "Watchdog stopped and removed from Startup."
    return
}

$s = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk)
$s.TargetPath       = $ps
$s.Arguments        = "-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File `"$script`""
$s.WorkingDirectory = $PSScriptRoot
$s.WindowStyle      = 7   # minimized
$s.Save()

Start-Sleep -Milliseconds 500
Start-Process $ps -WindowStyle Hidden -ArgumentList '-NoProfile','-WindowStyle','Hidden','-ExecutionPolicy','Bypass','-File',"`"$script`""
Write-Host "Installed: $lnk"
Write-Host "Running now. Log: $env:LOCALAPPDATA\RobloxStudioSaveWatchdog\watchdog.log"
