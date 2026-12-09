#!/usr/bin/env bash
# SMC-BVS Lean: guarded build on the owner's desktop (DESKTOP-955G53S; 8 logical CPUs, 32 GB) — owner order via HQ,
# 2026-12-08. The desktop runs T3 and every agent thread: a crash stops the company. So every SMC Lean build or
# single-file check on the desktop goes through this wrapper (Git Bash):
#   queue    one build at a time for every SMC agent on this desktop: the lock directory $LOCK (mkdir is atomic;
#            the department's existing desktop lock); waits; a lock whose owner process is gone is removed;
#   cores    CPUs 0-5 only (affinity mask 0x3F) at Idle ("Low") priority, set on a holding subshell before it execs
#            the command, so every lake/lean child inherits both;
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
# headroom (gave up waiting); 7 killed by the watchdog.
set -uo pipefail

# HQ order 2026-12-08: desktop Lean builds suspended. Refuses unless HQ re-enables them and SMC_DESKTOP_ENABLED=1.
if [[ "${SMC_DESKTOP_ENABLED:-0}" != 1 ]]; then
  echo "desktop_build: desktop disabled for SMC (HQ order); not starting. Set SMC_DESKTOP_ENABLED=1 only when HQ allows it."
  exit 8
fi

LOCK="C:/Users/felip/BVS-wt/.lean-desktop-lock"      # shared by every SMC agent on this desktop (COMMON §7)
AFFINITY=3F; START_MB=8192; KILL_MB=4096; POLL=30; MAXWAIT_MIN=60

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
case "$MODE" in
  build) [[ $# -ge 1 ]] || { echo "usage: $0 build <target...>"; exit 2; }; CMD="lake build $*" ;;
  lean)  [[ $# -eq 1 ]] || { echo "usage: $0 lean <file.lean>"; exit 2; }; CMD="lake env lean $1" ;;
  check) CMD="bash scripts/check.sh $*" ;;
  guard) CMD="bash scripts/statement_guard.sh" ;;
  *) sed -n '2,25p' "$0"; exit 2 ;;
esac
[[ "$CMD" =~ [\&\|\<\>\^\"\;\$\`] ]] && { echo "refusing special characters in the command"; exit 2; }
say "checkout $ROOT at $(git rev-parse --short HEAD) ($(git rev-parse --abbrev-ref HEAD)); command: $CMD"

# ---- offline Mathlib check
N=$(find .lake/packages/mathlib/.lake/build/lib -name '*.olean' 2> /dev/null | wc -l)
M=$(find .lake/packages/mathlib/Mathlib -name '*.lean' 2> /dev/null | wc -l)
say "mathlib oleans $N (Mathlib .lean files $M)"
if (( M == 0 || N < M )); then say "ABORT: Mathlib cache incomplete or missing; not building Mathlib"; exit 3; fi

# ---- queue
waited=0
until mkdir "$LOCK" 2> /dev/null; do
  owner=$(cat "$LOCK/owner" 2> /dev/null || true); opid=${owner%% *}
  if [[ -n "$opid" ]] && ! powershell.exe -NoProfile -Command "if (Get-Process -Id $opid -ErrorAction SilentlyContinue) {exit 0} else {exit 1}" > /dev/null 2>&1; then
    say "stale lock (owner '$owner' gone): removing"; rm -rf "$LOCK"; continue
  fi
  (( waited % 5 == 0 )) && say "lock held by: ${owner:-unknown}; waiting"
  sleep 60; waited=$((waited + 1))
done
echo "$(cat /proc/$$/winpid) desktop_build $ROOT $(date -Is)" > "$LOCK/owner"
trap 'rm -rf "$LOCK"' EXIT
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

# ---- run: a holding subshell gets Idle ("Low") priority + affinity 0x3F first, then execs the command, so every
# lake/lean child inherits both (Windows children inherit the affinity mask and the Idle/BelowNormal class).
GO=".lake/desktop_build.go.$$"; rm -f "$GO"
( while [[ ! -f "$GO" ]]; do sleep 0.2; done; exec $CMD ) &
PID=$!; sleep 1; WPID=$(cat /proc/$PID/winpid 2> /dev/null || echo "")
SET=$(powershell.exe -NoProfile -Command "\$p = Get-Process -Id $WPID; \$p.PriorityClass = 'Idle'; \$p.ProcessorAffinity = [IntPtr]0x$AFFINITY; \$p.Refresh(); '{0} {1:X}' -f \$p.PriorityClass, [int64]\$p.ProcessorAffinity" 2>&1 | tr -d '\r')
if [[ "$SET" != "Idle $AFFINITY" ]]; then
  say "ABORT: could not set priority/affinity on the launcher (winpid ${WPID:-?}): $SET"; taskkill.exe //T //F //PID "$WPID" > /dev/null 2>&1; kill "$PID" 2> /dev/null; exit 2
fi
touch "$GO"
say "started (launcher winpid $WPID: priority Idle, affinity 0x$AFFINITY, inherited by lake/lean)"
kill_ours() {
  [[ -n "$WPID" ]] && taskkill.exe //T //F //PID "$WPID" > /dev/null 2>&1
  powershell.exe -NoProfile -Command "Get-CimInstance Win32_Process -Filter \"Name='lean.exe' OR Name='lake.exe'\" | Where-Object { \$_.CommandLine -like '*$(basename "$(dirname "$ROOT")")*' } | ForEach-Object { Stop-Process -Id \$_.ProcessId -Force }" > /dev/null 2>&1
  kill "$PID" 2> /dev/null
}
while kill -0 "$PID" 2> /dev/null; do
  t=0; while (( t < POLL )) && kill -0 "$PID" 2> /dev/null; do sleep 5; t=$((t + 5)); done
  kill -0 "$PID" 2> /dev/null || break
  f=$(free_mb)
  if [[ "$f" =~ ^[0-9]+$ ]] && (( f < KILL_MB )); then
    kill_ours; tell_hq "memory watchdog KILLED '$CMD': free RAM ${f} MB < ${KILL_MB} MB"; wait "$PID" 2> /dev/null; exit 7
  fi
done
wait "$PID"; RC=$?; rm -f "$GO"
say "end: exit $RC  (free RAM $(free_mb) MB)"
exit "$RC"
