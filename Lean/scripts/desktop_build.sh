#!/usr/bin/env bash
# SMC-BVS Lean: guarded build on the owner's desktop (DESKTOP-955G53S; 8 logical CPUs, 32 GB) — owner order via HQ,
# 2026-12-08. The desktop runs T3 and every agent thread: a crash stops the company. So every SMC Lean build or
# single-file check on the desktop goes through this wrapper (Git Bash):
#   queue    one build at a time for every SMC agent on this desktop: the lock directory $LOCK (mkdir is atomic;
#            the department's existing desktop lock); waits; a lock whose owner process is gone is removed;
#   cores    CPUs 0-5 only (affinity mask 0x3F) at Idle (Low) priority, inherited at process creation via
#            PowerShell Start-Process so every lake/lean child inherits both (replaces hanging cmd start);
#   timeout  kill our process tree and release $LOCK if runtime exceeds $SMC_DESKTOP_TIMEOUT (default 600 s = 10 min);
#   memory   start only with >= 8 GB free physical memory (wait and retry, at most 60 min); watchdog every 30 s:
#            < 4 GB free -> kill our process tree at once (taskkill /T) + our lean.exe processes of this checkout,
#            log it loudly ("TELL HQ");
#   offline  never builds or downloads Mathlib: aborts if a Mathlib olean is missing (no `cache get`, no update).
# Scope: the Lean/ tree of this checkout (a SMC lean/* branch); `.lake/packages` may be a junction to another
# checkout's Mathlib cache (read-only).
#
# Usage (Git Bash, from anywhere):
#   Lean/scripts/desktop_build.sh build <target...>      e.g. build SmcBvs.Model.Data   (lake build <targets>)
#   Lean/scripts/desktop_build.sh lean <file.lean>       single file: lake env lean <file>
#   Lean/scripts/desktop_build.sh check [--allow-sorry]  full check.sh (only when the manager allows a full build)
#   Lean/scripts/desktop_build.sh guard                  statement_guard.sh (builds SmcBvs first)
# Log: Lean/.lake/desktop_build-<time>.log (+ stdout). Exit: command's exit; 3 Mathlib unusable; 5 no memory
# headroom (gave up waiting); 7 killed by the watchdog; 124 killed after timeout.
set -uo pipefail

LOCK="C:/Users/felip/BVS-wt/.lean-desktop-lock"      # shared by every SMC agent on this desktop (COMMON §7)
AFFINITY=3F; START_MB=8192; KILL_MB=4096; POLL=30; MAXWAIT_MIN=60; MAX_RUN_SEC="${SMC_DESKTOP_TIMEOUT:-600}"

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
export PATH="$HOME/.elan/bin:$PATH" LC_ALL=C.UTF-8
mkdir -p .lake
LOG=".lake/desktop_build-$(date +%Y%m%d-%H%M%S).log"
exec > >(tee -a "$LOG") 2>&1
say() { echo "[desktop_build $(date +%H:%M:%S)] $*"; }
tell_hq() { say "!!!!!!!! TELL HQ: $* (desktop SMC Lean build, $ROOT, log Lean/$LOG) !!!!!!!!"; }
free_mb() { powershell.exe -NoProfile -Command '[int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1024)' | tr -d '\r'; }

MODE="${1:-}"; shift || true
LAKE_BIN="$(command -v lake || true)"
BASH_BIN="${BASH:-$(command -v bash || true)}"
case "$MODE" in
  build)
    [[ $# -ge 1 ]] || { echo "usage: $0 build <target...>"; exit 2; }
    [[ -n "$LAKE_BIN" ]] || { echo "ABORT: lake not found on PATH"; exit 2; }
    EXE="$(cygpath -w "$LAKE_BIN")"; ARGS=("build" "$@"); CMD="lake build $*" ;;
  lean)
    [[ $# -eq 1 ]] || { echo "usage: $0 lean <file.lean>"; exit 2; }
    [[ -n "$LAKE_BIN" ]] || { echo "ABORT: lake not found on PATH"; exit 2; }
    EXE="$(cygpath -w "$LAKE_BIN")"; ARGS=("env" "lean" "$1"); CMD="lake env lean $1" ;;
  check)
    [[ -n "$BASH_BIN" ]] || { echo "ABORT: bash not found on PATH"; exit 2; }
    EXE="$(cygpath -w "$BASH_BIN")"; ARGS=("scripts/check.sh" "$@"); CMD="bash scripts/check.sh $*" ;;
  guard)
    [[ -n "$BASH_BIN" ]] || { echo "ABORT: bash not found on PATH"; exit 2; }
    EXE="$(cygpath -w "$BASH_BIN")"; ARGS=("scripts/statement_guard.sh"); CMD="bash scripts/statement_guard.sh" ;;
  *) sed -n '2,27p' "$0"; exit 2 ;;
esac
[[ "$CMD" =~ [\&\|\<\>\^\"] ]] && { echo "refusing special characters in the command"; exit 2; }
say "checkout $ROOT at $(git rev-parse --short HEAD) ($(git rev-parse --abbrev-ref HEAD)); command: $CMD"

# ---- offline Mathlib check
N=$(find .lake/packages/mathlib/.lake/build/lib -name '*.olean' 2> /dev/null | wc -l)
M=$(find .lake/packages/mathlib/Mathlib -name '*.lean' 2> /dev/null | wc -l)
say "mathlib oleans $N (Mathlib .lean files $M)"
if (( M == 0 || N < M )); then say "ABORT: Mathlib cache incomplete or missing; not building Mathlib"; exit 3; fi

# ---- queue
waited=0
until mkdir "$LOCK" 2> /dev/null; do
  # A lock must be a DIRECTORY made by this script. A stray regular file (someone created it by hand)
  # can never be recognised as stale and would block every waiter forever: remove it, but only while
  # no lean.exe / lake.exe is running on this desktop (2026-12-09, HQ request).
  if [[ -f "$LOCK" ]]; then
    if powershell.exe -NoProfile -Command "if (Get-Process -Name lean,lake -ErrorAction SilentlyContinue) {exit 0} else {exit 1}" > /dev/null 2>&1; then
      say "lock is a stray regular file and lean/lake is running: waiting (never create the lock by hand)"
    else
      say "lock is a stray regular file and no lean/lake is running: removing it"; rm -f "$LOCK"; continue
    fi
  fi
  owner=$(cat "$LOCK/owner" 2> /dev/null || true); opid=${owner%% *}
  if [[ -n "$opid" ]] && ! powershell.exe -NoProfile -Command "if (Get-Process -Id $opid -ErrorAction SilentlyContinue) {exit 0} else {exit 1}" > /dev/null 2>&1; then
    say "stale lock (owner '$owner' gone): removing"; rm -rf "$LOCK"; continue
  fi
  (( waited % 5 == 0 )) && say "lock held by: ${owner:-unknown}; waiting"
  sleep 60; waited=$((waited + 1))
done
OUT_REL=".lake/desktop_build-$$.out"
ERR_REL=".lake/desktop_build-$$.err"
echo "$(cat /proc/$$/winpid) desktop_build $ROOT $(date -Is)" > "$LOCK/owner"
trap 'rm -f "$OUT_REL" "$ERR_REL"; rm -rf "$LOCK"' EXIT INT TERM
say "lock acquired ($LOCK)"

# ---- memory pre-check
waited=0
while :; do
  f=$(free_mb); (( f >= START_MB )) && break
  (( waited >= MAXWAIT_MIN )) && { tell_hq "free RAM stayed below ${START_MB} MB for ${MAXWAIT_MIN} min; build not started"; exit 5; }
  (( waited % 5 == 0 )) && say "free RAM ${f} MB < ${START_MB} MB; waiting (retry every 60 s)"
  sleep 60; waited=$((waited + 1))
done
say "free RAM $(free_mb) MB: OK to start"

# ---- run: Idle priority + affinity 0x3F from creation via PowerShell Start-Process; watchdog + timeout
export DB_EXE="$EXE"
export DB_WD="$(cygpath -w "$ROOT")"
export DB_OUT="$(cygpath -w "$ROOT/$OUT_REL")"
export DB_ERR="$(cygpath -w "$ROOT/$ERR_REL")"
export DB_AFFINITY="0x$AFFINITY"
export DB_KILL_MB="$KILL_MB"
export DB_POLL_SEC="$POLL"
export DB_MAX_RUN_SEC="$MAX_RUN_SEC"
export DB_TAG="$(basename "$(dirname "$ROOT")")"
export DB_ARGS_NL
DB_ARGS_NL="$(printf '%s\n' "${ARGS[@]}")"

PS_SCRIPT=$(cat <<'EOF'
$ErrorActionPreference = 'Stop'
$exe     = $env:DB_EXE
$wd      = $env:DB_WD
$outFile = $env:DB_OUT
$errFile = $env:DB_ERR
$aff     = [IntPtr]([Convert]::ToInt64($env:DB_AFFINITY, 16))
$killMb  = [int]$env:DB_KILL_MB
$pollMs  = [int]$env:DB_POLL_SEC * 1000
$maxSec  = [int]$env:DB_MAX_RUN_SEC
$tag     = $env:DB_TAG
$argList = @($env:DB_ARGS_NL -split "`r?`n" | Where-Object { $_ -ne '' })

$self     = [System.Diagnostics.Process]::GetCurrentProcess()
$origPrio = $self.PriorityClass
$origAff  = $self.ProcessorAffinity
$p = $null
try {
  try { $self.PriorityClass = 'Idle'; $self.ProcessorAffinity = $aff } catch {}
  if ($argList.Count -gt 0) {
    $p = Start-Process -FilePath $exe -ArgumentList $argList -WorkingDirectory $wd -NoNewWindow -PassThru -RedirectStandardOutput $outFile -RedirectStandardError $errFile
  } else {
    $p = Start-Process -FilePath $exe -WorkingDirectory $wd -NoNewWindow -PassThru -RedirectStandardOutput $outFile -RedirectStandardError $errFile
  }
  $null = $p.Handle
  try { $p.PriorityClass = 'Idle'; $p.ProcessorAffinity = $aff } catch {}
} finally {
  try { $self.PriorityClass = $origPrio; $self.ProcessorAffinity = $origAff } catch {}
}

function Kill-Tree([int]$targetPid) {
  & taskkill.exe /T /F /PID $targetPid > $null 2>&1
  if ($tag) {
    Get-CimInstance Win32_Process -Filter "Name='lean.exe' OR Name='lake.exe'" -ErrorAction SilentlyContinue |
      Where-Object { $_.CommandLine -like "*$tag*" } |
      ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
  }
}

Write-Output ("[desktop_build {0}] started (child winpid {1}, affinity {2}, priority Idle, timeout {3}s)" -f (Get-Date -Format 'HH:mm:ss'), $p.Id, $env:DB_AFFINITY, $maxSec)
$sw = [System.Diagnostics.Stopwatch]::StartNew()
while ($true) {
  $remMs = ($maxSec * 1000) - [int]$sw.ElapsedMilliseconds
  if ($remMs -le 0) {
    Kill-Tree $p.Id
    Write-Output ("[desktop_build {0}] TIMEOUT killed child after {1}s; releasing lock" -f (Get-Date -Format 'HH:mm:ss'), $maxSec)
    exit 124
  }
  $waitMs = [Math]::Min($pollMs, $remMs)
  if ($p.WaitForExit($waitMs)) { break }
  $f = [int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1024)
  if ($f -lt $killMb) {
    Kill-Tree $p.Id
    Write-Output ("[desktop_build {0}] MEMORY WATCHDOG KILLED child: free RAM {1} MB < {2} MB" -f (Get-Date -Format 'HH:mm:ss'), $f, $killMb)
    exit 7
  }
}
$p.WaitForExit()
exit $p.ExitCode
EOF
)

powershell.exe -NoProfile -Command "$PS_SCRIPT"
RC=$?
[ -s "$OUT_REL" ] && cat "$OUT_REL"
[ -s "$ERR_REL" ] && cat "$ERR_REL"
if (( RC == 7 )); then
  tell_hq "memory watchdog KILLED '$CMD' (< ${KILL_MB} MB free)"
elif (( RC == 124 )); then
  say "TIMEOUT KILLED '$CMD' after ${MAX_RUN_SEC}s"
fi
say "end: exit $RC  (free RAM $(free_mb) MB)"
exit "$RC"
