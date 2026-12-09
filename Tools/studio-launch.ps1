<#
  Open Roblox Studio for an agent without disturbing the person at the PC. Use it instead of the RAM gate plus
  Start-Process.

    powershell -NoProfile -ExecutionPolicy Bypass -File studio-launch.ps1 -Place build\<you>.rbxl -Owner <you>

  What it does:
  - One Studio per owner: closes this owner's previous Studio first.
  - Waits for room (up to -WaitSeconds, default 15 min): at most -Max agent Studios at once (default 0 = no count cap: RAM decides), and the
    RAM in use + 4.5 GB per new Studio (plus what Studios opened in the last 3 minutes will still grow to)
    stays under total RAM - 1 GB. A Studio with a game loaded takes 4.4-4.9 GB, not the 2 GB the old gate assumed.
  - Starts Studio minimized and NOT activated, at below-normal CPU priority, so it never jumps in front of a game.
  - Records it (owner, place, pid) so studio-close.ps1 and the SubagentStop hook can close it.
  - Starts studio-focus-guard.ps1 if it isn't running: if an agent Studio grabs the foreground anyway (Studio does
    this on load and on Play), the guard hands focus straight back to the window you were using and puts Studio
    behind it, where it keeps rendering (screen_capture and Play still work).

  Exit 0: launched, prints "PID <n>". Wait until list_roblox_studios shows your place before using it.
  Exit 1: no room after the wait. Don't open Studio: do Lune checks, or close something of yours and retry.
  When done (the moment you stop needing it): studio-close.ps1 -Owner <you>
#>
param(
  [Parameter(Mandatory = $true)][string]$Place,
  [Parameter(Mandatory = $true)][string]$Owner,
  [int]$Max = 0,
  [double]$PerStudioGB = 4.5,
  [int]$WaitSeconds = 900,
  [switch]$NoGuard
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'studio-common.ps1')

$Place = (Resolve-Path -LiteralPath $Place).Path
$exe = Find-StudioExe
& (Join-Path $PSScriptRoot 'studio-close.ps1') -Owner $Owner -Quiet

$deadline = (Get-Date).AddSeconds($WaitSeconds)
$lastSaid = ''
$lastSaidAt = [datetime]::MinValue
while ($true) {
  $r = Use-RegistryLock {
    $agents = @(Get-AgentStudios)
    $limit = (Get-TotalGB) - 1
    $used = Get-UsedGB
    $growing = 0
    foreach ($a in $agents) {
      if (((Get-Date) - $a.Started).TotalMinutes -lt 3) { $growing += [math]::Max(0, $PerStudioGB - $a.RamGB) }
    }
    $after = $used + $growing + $PerStudioGB
    if ($Max -gt 0 -and $agents.Count -ge $Max) {
      return @{ Why = ('{0} agent Studios already open (max {1}): {2}' -f $agents.Count, $Max, (($agents | ForEach-Object { $_.Owner }) -join ', ')) }
    }
    if ($after -ge $limit) {
      return @{ Why = ('RAM: {0:N1} GB in use + {1:N1} GB still growing + {2} GB = {3:N1} GB, over the {4:N1} GB limit' -f $used, $growing, $PerStudioGB, $after, $limit) }
    }
    $newPid = [AgentWin]::LaunchQuiet($exe, ('"{0}" "{1}"' -f $exe, $Place), [AgentWin]::SW_SHOWMINNOACTIVE)
    $started = (Get-Process -Id $newPid).StartTime.ToString('s')
    $reg = @(Read-Registry | Where-Object { Get-Process -Id $_.Pid -ErrorAction SilentlyContinue })
    $reg += [pscustomobject]@{ Pid = $newPid; Started = $started; Owner = $Owner; Place = $Place; Launched = (Get-Date).ToString('s') }
    Write-Registry $reg
    return @{ Pid = $newPid }
  }
  if ($r.Pid) { break }
  if ((Get-Date) -gt $deadline) {
    "NO ROOM after waiting {0} s: {1}. Don't open Studio: do Lune checks, or close a Studio of yours and retry." -f $WaitSeconds, $r.Why
    exit 1
  }
  if ($r.Why -ne $lastSaid -or ((Get-Date) - $lastSaidAt).TotalSeconds -ge 120) {
    "waiting: $($r.Why)"
    $lastSaid = $r.Why
    $lastSaidAt = Get-Date
  }
  Start-Sleep -Seconds 20
}

$guardNote = ''
if (-not $NoGuard) {
  if (Start-FocusGuard) { $guardNote = ' Started the focus guard.' } else { $guardNote = ' The focus guard is already running.' }
}
"PID {0}: Studio is opening {1} for {2}: minimized, not activated, below-normal priority.{3}" -f $r.Pid, $Place, $Owner, $guardNote
"Close it the moment you're done: powershell -NoProfile -ExecutionPolicy Bypass -File `"$(Join-Path $PSScriptRoot 'studio-close.ps1')`" -Owner $Owner"
exit 0
