<#
  The focus guard: keeps agent Studios from taking the foreground from the person at the PC.

  Roblox Studio pulls itself in front when it finishes loading and when Play starts, even when Windows' own
  focus lock is on. While any agent Studio runs, this checks the foreground window every 50 ms; when an agent
  Studio takes it, the guard hands the foreground straight back to the window you were using (a game, a browser)
  and puts Studio behind it, where it keeps rendering. If that fails it minimizes Studio and, 1.5 s later,
  restores it behind everything without activating it.

  You can still use an agent Studio yourself: switching to it with Alt+Tab or a click is left alone until you
  switch away. New agent Studio windows are put behind your windows as they appear.

  studio-launch.ps1 starts it hidden; it exits by itself 10 minutes after the last agent Studio closes. Only one
  runs at a time. To turn it off, create %LOCALAPPDATA%\StudioAgents\guard.off (it exits within a second).
  Everything it does is logged to %LOCALAPPDATA%\StudioAgents\guard.log.
#>
. (Join-Path $PSScriptRoot 'studio-common.ps1')

$mutex = New-Object System.Threading.Mutex($false, "Local\StudioFocusGuard-$($script:StudioProcessName)")
$have = $false
try { $have = $mutex.WaitOne(0) } catch [System.Threading.AbandonedMutexException] { $have = $true }
if (-not $have) { exit 0 }

function Write-GuardLog([string]$Text) {
  Add-Content -Path $script:GuardLog -Value ('{0}  {1}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss.fff'), $Text) -Encoding UTF8
}

Write-GuardLog "guard started (pid $PID)"
$seen = @{}
$minimizedAt = @{}
$lastAgentAt = Get-Date
$nextScan = [datetime]::MinValue
try {
  while ($true) {
    $now = Get-Date
    if ($now -ge $nextScan) {
      $nextScan = $now.AddMilliseconds(500)
      if (Test-Path $script:GuardOff) { Write-GuardLog 'guard.off found: exiting'; break }
      $agents = @(Get-AgentStudios)
      [FocusGuard]::SetAgents([uint32[]]@($agents | ForEach-Object { [uint32]$_.Pid }))
      if ($agents.Count -gt 0) { $lastAgentAt = $now }
      elseif (($now - $lastAgentAt).TotalMinutes -ge 10) { Write-GuardLog 'no agent Studio for 10 minutes: exiting'; break }
      $fg = [AgentWin]::GetForegroundWindow()
      foreach ($a in $agents) {
        $h = (Get-Process -Id $a.Pid -ErrorAction SilentlyContinue).MainWindowHandle
        if (-not $h -or $h -eq [IntPtr]::Zero -or $seen.ContainsKey([int64]$h)) { continue }
        $seen[[int64]$h] = $true
        if ($h -eq $fg) { continue }
        if ([AgentWin]::IsIconic($h)) { [AgentWin]::RestoreBehind($h) } else { [AgentWin]::PushBack($h) }
        Write-GuardLog ("placed a new window behind yours: agent Studio pid {0} ({1}) '{2}'" -f $a.Pid, $a.Owner, $a.Title)
      }
      foreach ($h in @([FocusGuard]::Minimized)) {
        if (-not $minimizedAt.ContainsKey([int64]$h)) { $minimizedAt[[int64]$h] = $now }
        elseif (($now - $minimizedAt[[int64]$h]).TotalSeconds -ge 1.5) {
          if ([AgentWin]::IsWindow($h) -and [AgentWin]::IsIconic($h)) { [AgentWin]::RestoreBehind($h) }
          [void][FocusGuard]::Minimized.Remove($h)
          $minimizedAt.Remove([int64]$h)
        }
      }
    }
    $ev = [FocusGuard]::Tick()
    if ($ev) { Write-GuardLog $ev }
    Start-Sleep -Milliseconds 50
  }
} finally {
  Write-GuardLog 'guard stopped'
  try { $mutex.ReleaseMutex() } catch { }
}
