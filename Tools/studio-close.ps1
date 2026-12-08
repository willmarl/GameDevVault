<#
  Close agent Studios. It only ever closes agent Studios: ones studio-launch.ps1 recorded, or ones opened on a .rbxl
  inside a .claude\worktrees\ folder. The owner's own Studios are never touched, whatever you pass.

    studio-close.ps1 -Owner <you>            # your Studio (the name you gave studio-launch.ps1)
    studio-close.ps1 -Place <text>           # agent Studios whose place path contains the text (e.g. a worktree name)
    studio-close.ps1 -ProcessId <n>          # one agent Studio by pid
    studio-close.ps1 -AllAgents              # every agent Studio (the orchestrator, when a round's builders are done)
    studio-close.ps1 -List                   # show every Studio, marking which are agent Studios
    studio-close.ps1 -FromHook               # SubagentStop hook: reads the hook's JSON on stdin and closes the
                                             # Studios of that subagent's worktree (.claude\worktrees\agent-<id>\)
  Closing doesn't save: agent places are built from source (rojo build), so nothing is lost.
#>
param(
  [string]$Owner = '',
  [string]$Place = '',
  [int]$ProcessId = 0,
  [switch]$AllAgents,
  [switch]$List,
  [switch]$FromHook,
  [switch]$Quiet
)
. (Join-Path $PSScriptRoot 'studio-common.ps1')

if ($FromHook) {
  try {
    $raw = [Console]::In.ReadToEnd()
    $id = ''
    try { $j = $raw | ConvertFrom-Json; if ($j.agent_id) { $id = [string]$j.agent_id } } catch { }
    if (-not $id -and $raw -match 'agent-([0-9a-z]{8,})') { $id = $Matches[1] }
    if (-not $id) { exit 0 }
    $Place = "\worktrees\agent-$id\"
    $Quiet = $true
  } catch { exit 0 }
}

if ($List) {
  $agents = @(Get-AgentStudios)
  foreach ($p in @(Get-Process -Name $script:StudioProcessName -ErrorAction SilentlyContinue)) {
    $a = $agents | Where-Object { $_.Pid -eq $p.Id } | Select-Object -First 1
    $age = [int]((Get-Date) - $p.StartTime).TotalMinutes
    if ($a) { 'agent  pid {0,-6} {1,4} min  {2,4:N1} GB  owner {3}  {4}' -f $p.Id, $age, $a.RamGB, $a.Owner, $a.Place }
    else { 'other  pid {0,-6} {1,4} min  {2,4:N1} GB  (not an agent Studio, left alone) {3}' -f $p.Id, $age, ($p.WorkingSet64 / 1GB), $p.MainWindowTitle }
  }
  exit 0
}

if (-not ($Owner -or $Place -or $ProcessId -or $AllAgents)) {
  'Say which: -Owner <you>, -Place <text>, -ProcessId <n>, -AllAgents, or -List.'
  exit 2
}

$targets = @(Get-AgentStudios | Where-Object {
  $AllAgents -or
  ($Owner -and $_.Owner -eq $Owner) -or
  ($ProcessId -and $_.Pid -eq $ProcessId) -or
  ($Place -and $_.Place -and $_.Place.ToLower().Contains($Place.ToLower()))
})

foreach ($t in $targets) {
  Stop-Process -Id $t.Pid -Force -ErrorAction SilentlyContinue
  if (-not $Quiet) { 'closed Studio pid {0} ({1}, {2:N1} GB): {3}' -f $t.Pid, $t.Owner, $t.RamGB, $t.Place }
}
if ($targets.Count -eq 0 -and -not $Quiet) { 'no matching agent Studio open' }

Use-RegistryLock {
  Start-Sleep -Milliseconds 300
  Write-Registry @(Read-Registry | Where-Object { Get-Process -Id $_.Pid -ErrorAction SilentlyContinue })
}
exit 0
