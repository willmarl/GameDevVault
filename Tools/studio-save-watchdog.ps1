# Roblox Studio "Save changes?" watchdog
# Kills any RobloxStudioBeta.exe instance whose SavePlaceDialog ("Save changes to X.rbxl?")
# has been open longer than -GraceSeconds. Same effect as clicking "Don't Save".
# Studio draws the dialog's buttons in-engine, so they can't be clicked through UI Automation;
# killing the process is the reliable route.
#
# Install (Startup shortcut + start now): run install-studio-save-watchdog.ps1 next to this file.
# Run hidden:  powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File studio-save-watchdog.ps1
# One pass:    ... -File studio-save-watchdog.ps1 -Once
# Log:         %LOCALAPPDATA%\RobloxStudioSaveWatchdog\watchdog.log (outside the vault repo)

param(
    [int]$GraceSeconds = 10,     # time you get to answer the dialog yourself before it is killed
    [int]$PollSeconds  = 2,
    [string[]]$ExcludePattern = @(),  # e.g. 'MyRealGame' - places whose dialog is never auto-killed
    [switch]$Once
)

$ErrorActionPreference = 'Continue'
$logDir = Join-Path $env:LOCALAPPDATA 'RobloxStudioSaveWatchdog'
New-Item -ItemType Directory -Force $logDir | Out-Null
$log = Join-Path $logDir 'watchdog.log'
function Write-Log($m) { "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')  $m" | Add-Content -Path $log -Encoding utf8 }

# Single instance
$mutex = New-Object System.Threading.Mutex($false, 'Global\RobloxStudioSaveWatchdog')
try { $owned = $mutex.WaitOne(0) } catch [System.Threading.AbandonedMutexException] { $owned = $true }  # previous copy was killed
if (-not $owned -and -not $Once) { exit }

Add-Type -AssemblyName UIAutomationClient, UIAutomationTypes
Add-Type @'
using System; using System.Text; using System.Runtime.InteropServices; using System.Collections.Generic;
public class StudioWin {
  public delegate bool P(IntPtr h, IntPtr l);
  [DllImport("user32.dll")] static extern bool EnumWindows(P p, IntPtr l);
  [DllImport("user32.dll")] static extern int GetWindowThreadProcessId(IntPtr h, out int pid);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
  [DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr h);
  [DllImport("user32.dll")] static extern IntPtr GetWindow(IntPtr h, uint c);
  // Returns "hwnd|pid|ownerTitle" for visible owned windows titled "RobloxStudio" in the given pids
  public static List<string> Dialogs(int[] pids) {
    var r = new List<string>();
    EnumWindows((h,l) => {
      int pid; GetWindowThreadProcessId(h, out pid);
      if (Array.IndexOf(pids,pid) < 0 || !IsWindowVisible(h)) return true;
      IntPtr owner = GetWindow(h, 4); // GW_OWNER
      if (owner == IntPtr.Zero) return true;
      var t = new StringBuilder(512); GetWindowText(h,t,512);
      if (t.ToString() != "RobloxStudio") return true;
      var ot = new StringBuilder(1024); GetWindowText(owner,ot,1024);
      r.Add(h + "|" + pid + "|" + ot);
      return true; }, IntPtr.Zero);
    return r;
  }
}
'@

function Test-SaveDialog([IntPtr]$hwnd) {
    try {
        $e = [System.Windows.Automation.AutomationElement]::FromHandle($hwnd)
        $kids = $e.FindAll([System.Windows.Automation.TreeScope]::Children, [System.Windows.Automation.Condition]::TrueCondition)
        foreach ($k in $kids) { if ($k.Current.AutomationId -like '*SavePlaceDialog*') { return $true } }
    } catch {}
    return $false
}

$firstSeen = @{}   # hwnd -> datetime
if (-not $Once) { Write-Log "watchdog started (grace ${GraceSeconds}s, pid $PID)" }

while ($true) {
    $pids = [int[]]@(Get-Process RobloxStudioBeta -ErrorAction SilentlyContinue | ForEach-Object Id)
    $seenNow = @{}
    if ($pids.Count -gt 0) {
        foreach ($row in [StudioWin]::Dialogs($pids)) {
            $hwnd, $procId, $place = $row -split '\|', 3
            if (-not (Test-SaveDialog ([IntPtr][long]$hwnd))) { continue }
            $seenNow[$hwnd] = $true
            if ($ExcludePattern | Where-Object { $place -like "*$_*" }) { continue }
            if (-not $firstSeen.ContainsKey($hwnd)) { $firstSeen[$hwnd] = Get-Date }
            $age = ((Get-Date) - $firstSeen[$hwnd]).TotalSeconds
            if ($Once -or $age -ge $GraceSeconds) {
                $p = Get-Process -Id $procId -ErrorAction SilentlyContinue
                $mb = if ($p) { [int]($p.WorkingSet64 / 1MB) } else { 0 }
                try {
                    Stop-Process -Id $procId -Force -ErrorAction Stop
                    Write-Log "killed pid $procId (${mb} MB) stuck on save prompt: $place"
                } catch { Write-Log "failed to kill pid ${procId}: $_" }
                $firstSeen.Remove($hwnd)
            }
        }
    }
    foreach ($k in @($firstSeen.Keys)) { if (-not $seenNow.ContainsKey($k)) { $firstSeen.Remove($k) } }
    if ($Once) { break }
    Start-Sleep -Seconds $PollSeconds
}
