<#
  Shared helpers for the agent Studio tools (studio-launch.ps1, studio-close.ps1, studio-focus-guard.ps1).
  Dot-source it: . (Join-Path $PSScriptRoot 'studio-common.ps1')

  An "agent Studio" is a Roblox Studio an agent opened: one recorded by studio-launch.ps1, or one opened on a
  .rbxl inside a .claude\worktrees\ folder. Nothing here ever touches any other Studio (the owner's own Studios
  open cloud places or their own files, and are always left alone).

  Measured on the owner's 32 GB PC (2026-12-07): one Studio with a game place loaded takes 4.4-4.9 GB, not 2 GB.
#>

$script:AgentDir = if ($env:STUDIO_AGENT_DIR) { $env:STUDIO_AGENT_DIR } else { Join-Path $env:LOCALAPPDATA 'StudioAgents' }
$script:StudioProcessName = if ($env:STUDIO_AGENT_PROCESS) { $env:STUDIO_AGENT_PROCESS } else { 'RobloxStudioBeta' }
$script:RegistryFile = Join-Path $script:AgentDir 'studios.json'
$script:GuardLog = Join-Path $script:AgentDir 'guard.log'
$script:GuardOff = Join-Path $script:AgentDir 'guard.off'
New-Item -ItemType Directory -Force -Path $script:AgentDir | Out-Null

if (-not ('AgentWin' -as [type])) {
  Add-Type -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Runtime.InteropServices;
using System.Text;

public static class AgentWin {
  [StructLayout(LayoutKind.Sequential, CharSet = CharSet.Unicode)]
  public struct STARTUPINFO {
    public int cb; public string lpReserved; public string lpDesktop; public string lpTitle;
    public int dwX; public int dwY; public int dwXSize; public int dwYSize;
    public int dwXCountChars; public int dwYCountChars; public int dwFillAttribute; public int dwFlags;
    public short wShowWindow; public short cbReserved2;
    public IntPtr lpReserved2; public IntPtr hStdInput; public IntPtr hStdOutput; public IntPtr hStdError;
  }
  [StructLayout(LayoutKind.Sequential)]
  public struct PROCESS_INFORMATION { public IntPtr hProcess; public IntPtr hThread; public int dwProcessId; public int dwThreadId; }
  [StructLayout(LayoutKind.Sequential)] public struct RECT { public int Left; public int Top; public int Right; public int Bottom; }
  [StructLayout(LayoutKind.Sequential)] public struct POINT { public int X; public int Y; }

  [DllImport("kernel32.dll", SetLastError = true, CharSet = CharSet.Unicode)]
  static extern bool CreateProcess(string app, StringBuilder cmd, IntPtr pa, IntPtr ta, bool inherit, uint flags,
    IntPtr env, string cwd, ref STARTUPINFO si, out PROCESS_INFORMATION pi);
  [DllImport("kernel32.dll")] static extern bool CloseHandle(IntPtr h);
  [DllImport("kernel32.dll")] static extern uint GetCurrentThreadId();
  [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
  [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr h, out uint pid);
  [DllImport("user32.dll")] public static extern bool IsWindow(IntPtr h);
  [DllImport("user32.dll")] public static extern bool IsIconic(IntPtr h);
  [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int cmd);
  [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
  [DllImport("user32.dll")] public static extern bool BringWindowToTop(IntPtr h);
  [DllImport("user32.dll")] static extern bool AttachThreadInput(uint a, uint b, bool attach);
  [DllImport("user32.dll")] static extern bool SetWindowPos(IntPtr h, IntPtr after, int x, int y, int cx, int cy, uint flags);
  [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
  [DllImport("user32.dll")] public static extern bool GetCursorPos(out POINT p);
  [DllImport("user32.dll")] public static extern short GetAsyncKeyState(int vk);
  [DllImport("user32.dll", CharSet = CharSet.Unicode)] static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
  [DllImport("user32.dll")] static extern IntPtr GetAncestor(IntPtr h, uint flags);

  public const int SW_SHOWNOACTIVATE = 4, SW_MINIMIZE = 6, SW_SHOWMINNOACTIVE = 7, SW_RESTORE = 9;

  // Start a program without giving it the foreground: its first window opens as `show` (7 = minimized, not
  // activated), and the process runs at below-normal CPU priority so a game in front keeps the CPU.
  public static int LaunchQuiet(string exe, string cmdLine, short show) {
    STARTUPINFO si = new STARTUPINFO();
    si.cb = Marshal.SizeOf(typeof(STARTUPINFO));
    si.dwFlags = 1; // STARTF_USESHOWWINDOW
    si.wShowWindow = show;
    PROCESS_INFORMATION pi;
    StringBuilder sb = new StringBuilder(cmdLine);
    const uint BELOW_NORMAL_PRIORITY_CLASS = 0x00004000;
    if (!CreateProcess(exe, sb, IntPtr.Zero, IntPtr.Zero, false, BELOW_NORMAL_PRIORITY_CLASS, IntPtr.Zero,
        System.IO.Path.GetDirectoryName(exe), ref si, out pi))
      throw new Win32Exception(Marshal.GetLastWin32Error());
    CloseHandle(pi.hThread);
    CloseHandle(pi.hProcess);
    return pi.dwProcessId;
  }

  public static uint PidOf(IntPtr h) { uint p; GetWindowThreadProcessId(h, out p); return p; }

  public static string Title(IntPtr h) {
    StringBuilder sb = new StringBuilder(300);
    GetWindowText(h, sb, 300);
    return sb.ToString();
  }

  // Put a window at the bottom of the stack (behind everything) without activating it.
  public static void PushBack(IntPtr h) {
    IntPtr root = GetAncestor(h, 3); // GA_ROOTOWNER
    if (root == IntPtr.Zero) root = h;
    SetWindowPos(root, new IntPtr(1), 0, 0, 0, 0, 0x0001 | 0x0002 | 0x0010); // HWND_BOTTOM; NOSIZE|NOMOVE|NOACTIVATE
  }

  // Restore a minimized window behind everything, without activating it (so it keeps rendering).
  public static void RestoreBehind(IntPtr h) {
    PushBack(h);
    ShowWindow(h, SW_SHOWNOACTIVATE);
    PushBack(h);
  }

  // Hand the foreground back to `target`, the window the person was using. Only the foreground thread may
  // change the foreground, so share its input state for the call (the same way the window took it).
  public static bool GiveFocusBack(IntPtr target) {
    if (!IsWindow(target)) return false;
    if (IsIconic(target)) ShowWindow(target, SW_RESTORE);
    uint dummy;
    uint fgThread = GetWindowThreadProcessId(GetForegroundWindow(), out dummy);
    uint me = GetCurrentThreadId();
    bool attached = fgThread != 0 && fgThread != me && AttachThreadInput(me, fgThread, true);
    BringWindowToTop(target);
    SetForegroundWindow(target);
    if (attached) AttachThreadInput(me, fgThread, false);
    return GetForegroundWindow() == target;
  }
}

// The focus guard's per-tick check (studio-focus-guard.ps1 calls Tick every 50 ms).
public static class FocusGuard {
  static HashSet<uint> agents = new HashSet<uint>();
  static IntPtr lastFg = IntPtr.Zero;
  static IntPtr prev = IntPtr.Zero;               // the last foreground window that was not an agent Studio
  static DateTime userSwitchAt = DateTime.MinValue; // the person held Alt, or clicked outside the foreground window
  static uint exempt = 0;                         // an agent Studio the person brought forward themselves
  public static List<IntPtr> Minimized = new List<IntPtr>();

  public static void SetAgents(uint[] pids) { agents = new HashSet<uint>(pids); }

  public static string Tick() {
    IntPtr fg = AgentWin.GetForegroundWindow();
    bool alt = (AgentWin.GetAsyncKeyState(0x12) & 0x8000) != 0;
    bool click = (AgentWin.GetAsyncKeyState(0x01) & 0x8000) != 0 || (AgentWin.GetAsyncKeyState(0x02) & 0x8000) != 0;
    if (alt) userSwitchAt = DateTime.UtcNow;
    else if (click && lastFg != IntPtr.Zero) {
      AgentWin.POINT p; AgentWin.RECT r;
      if (AgentWin.GetCursorPos(out p) && AgentWin.GetWindowRect(lastFg, out r)
          && (p.X < r.Left || p.X >= r.Right || p.Y < r.Top || p.Y >= r.Bottom))
        userSwitchAt = DateTime.UtcNow;
    }
    if (fg == IntPtr.Zero || fg == lastFg) return null;
    lastFg = fg;
    uint pid = AgentWin.PidOf(fg);
    if (!agents.Contains(pid)) { prev = fg; exempt = 0; return null; }
    if (pid == exempt) return null;
    string what = AgentWin.Title(fg);
    if ((DateTime.UtcNow - userSwitchAt).TotalMilliseconds < 800) {
      exempt = pid;
      return "allowed (you switched to it): agent Studio pid " + pid + " '" + what + "'";
    }
    string from = prev != IntPtr.Zero ? AgentWin.Title(prev) + " (pid " + AgentWin.PidOf(prev) + ")" : "(nothing)";
    bool ok = prev != IntPtr.Zero && AgentWin.GiveFocusBack(prev);
    if (ok) AgentWin.PushBack(fg);
    else { AgentWin.ShowWindow(fg, AgentWin.SW_MINIMIZE); Minimized.Add(fg); }
    lastFg = AgentWin.GetForegroundWindow();
    return (ok ? "focus handed back" : "minimized it") + ": agent Studio pid " + pid + " '" + what + "' took the foreground from " + from;
  }
}
'@
}

function Get-TotalGB { (Get-CimInstance Win32_OperatingSystem).TotalVisibleMemorySize / 1MB }
function Get-UsedGB {
  $os = Get-CimInstance Win32_OperatingSystem
  ($os.TotalVisibleMemorySize - $os.FreePhysicalMemory) / 1MB
}

function Find-StudioExe {
  if ($env:STUDIO_AGENT_EXE) { return $env:STUDIO_AGENT_EXE }
  $c = Get-ChildItem "$env:LOCALAPPDATA\Roblox\Versions\*\RobloxStudioBeta.exe" -ErrorAction SilentlyContinue |
    Sort-Object { $_.Directory.CreationTime } -Descending | Select-Object -First 1
  if (-not $c) { throw 'Roblox Studio (RobloxStudioBeta.exe) not found under %LOCALAPPDATA%\Roblox\Versions' }
  $c.FullName
}

# One lock for the registry, so agents launching at the same moment don't both take the last slot.
function Use-RegistryLock([scriptblock]$Body) {
  $m = New-Object System.Threading.Mutex($false, 'Local\StudioAgentsRegistry')
  try { [void]$m.WaitOne(15000) } catch [System.Threading.AbandonedMutexException] { }
  try { & $Body } finally { try { $m.ReleaseMutex() } catch { }; $m.Dispose() }
}

function Read-Registry {
  if (-not (Test-Path $script:RegistryFile)) { return }
  $parsed = $null
  try { $parsed = Get-Content $script:RegistryFile -Raw | ConvertFrom-Json } catch { return }
  # PowerShell 5.1's ConvertFrom-Json hands back a JSON array as one object: unroll it, skip blanks
  foreach ($e in @($parsed)) { if ($e -and $e.Pid) { $e } }
}

function Write-Registry($Entries) {
  $list = @($Entries | Where-Object { $_ })
  ConvertTo-Json -InputObject $list -Depth 3 | Set-Content -Path $script:RegistryFile -Encoding UTF8
}

$script:CmdCache = @{}
function Get-StudioCmd([int]$ProcessId) {
  if (-not $script:CmdCache.ContainsKey($ProcessId)) {
    $script:CmdCache[$ProcessId] = (Get-CimInstance Win32_Process -Filter "ProcessId=$ProcessId" -ErrorAction SilentlyContinue).CommandLine
  }
  $script:CmdCache[$ProcessId]
}

function Get-PlaceFromCmd([string]$Cmd) {
  if ($Cmd -match '"([^"]+\.rbxlx?)"') { return $Matches[1] }
  if ($Cmd -match '(\S+\.rbxlx?)') { return $Matches[1] }
  ''
}

# Every running agent Studio: Pid, Owner, Place, Started, RamGB, Registered, Title.
function Get-AgentStudios {
  $reg = Read-Registry
  foreach ($p in @(Get-Process -Name $script:StudioProcessName -ErrorAction SilentlyContinue)) {
    $started = $null
    try { $started = $p.StartTime } catch { continue }
    $stamp = $started.ToString('s')
    $r = $reg | Where-Object { [int]$_.Pid -eq $p.Id -and $_.Started -eq $stamp } | Select-Object -First 1
    $ram = [math]::Round($p.WorkingSet64 / 1GB, 1)
    if ($r) {
      [pscustomobject]@{ Pid = $p.Id; Owner = $r.Owner; Place = $r.Place; Started = $started; RamGB = $ram; Registered = $true; Title = $p.MainWindowTitle }
      continue
    }
    $cmd = Get-StudioCmd $p.Id
    if ($cmd -match '\\\.claude\\worktrees\\(agent-[0-9a-z]+)\\') {
      [pscustomobject]@{ Pid = $p.Id; Owner = $Matches[1]; Place = (Get-PlaceFromCmd $cmd); Started = $started; RamGB = $ram; Registered = $false; Title = $p.MainWindowTitle }
    }
  }
}

function Start-FocusGuard {
  $guard = Join-Path $PSScriptRoot 'studio-focus-guard.ps1'
  $running = Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" -ErrorAction SilentlyContinue |
    Where-Object { $_.CommandLine -like '*studio-focus-guard.ps1*' }
  if ($running) { return $false }
  # Started through WMI so it isn't a child of the caller: an agent's shell (and any job object it runs in) can end
  # without taking the guard with it. ShowWindow 0 = hidden.
  $si = New-CimInstance -ClassName Win32_ProcessStartup -ClientOnly -Property @{ ShowWindow = [uint16]0 }
  $cmd = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$guard`""
  $r = Invoke-CimMethod -ClassName Win32_Process -MethodName Create -Arguments @{ CommandLine = $cmd; ProcessStartupInformation = $si }
  if ($r.ReturnValue -ne 0) {
    Start-Process -FilePath powershell.exe -WindowStyle Hidden -ArgumentList @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$guard`"")
  }
  return $true
}
