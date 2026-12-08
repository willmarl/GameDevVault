<#
  Studio RAM gate. Agents open Studio with studio-launch.ps1 now (it includes this check, a cap of 2 agent
  Studios, a quiet launch and the focus guard); this script stays for a plain RAM check.
  Each Studio is counted as 4.5 GB (measured 2026-12-07: 4.4-4.9 GB with a game place loaded). A launch is allowed only while the RAM in use plus 4.5 GB per
  launch stays under the limit. The limit defaults to 1 GB under this machine's total RAM, so
  it works on any PC without editing.

    powershell -File studio-ram-gate.ps1            # one Studio; waits up to 10 min for room
    powershell -File studio-ram-gate.ps1 -Count 2   # room for two
    powershell -File studio-ram-gate.ps1 -NoWait    # just check: exit 0 = go, 1 = no room

  Exit 0: go ahead. Exit 1: no room (with -NoWait, or after the wait ran out). Don't open
  Studio then: finish with Lune checks, or close your own Studio first (Stop-Process).
#>
param(
  [int]$Count = 1,
  [double]$PerStudioGB = 4.5,
  [double]$LimitGB = 0,          # 0 = total RAM minus 1 GB
  [int]$WaitSeconds = 600,
  [switch]$NoWait
)

$os = Get-CimInstance Win32_OperatingSystem
$totalGB = $os.TotalVisibleMemorySize / 1MB
if ($LimitGB -le 0) { $LimitGB = [math]::Round($totalGB - 1, 1) }

function Get-UsedGB {
  $os = Get-CimInstance Win32_OperatingSystem
  return ($os.TotalVisibleMemorySize - $os.FreePhysicalMemory) / 1MB
}

$deadline = (Get-Date).AddSeconds($WaitSeconds)
while ($true) {
  $used = Get-UsedGB
  $after = $used + $Count * $PerStudioGB
  $studios = @(Get-Process RobloxStudioBeta -ErrorAction SilentlyContinue).Count
  if ($after -lt $LimitGB) {
    "OK: {0:N1} GB in use + {1} x {2} GB = {3:N1} GB < {4} GB limit of {5:N1} GB ({6} Studios open)" -f $used, $Count, $PerStudioGB, $after, $LimitGB, $totalGB, $studios
    exit 0
  }
  if ($NoWait -or (Get-Date) -gt $deadline) {
    "NO ROOM: {0:N1} GB in use + {1} x {2} GB = {3:N1} GB >= {4} GB limit of {5:N1} GB ({6} Studios open). Don't open Studio." -f $used, $Count, $PerStudioGB, $after, $LimitGB, $totalGB, $studios
    exit 1
  }
  Start-Sleep -Seconds 20
}
