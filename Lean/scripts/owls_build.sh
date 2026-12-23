#!/usr/bin/env bash
# SMC-BVS Lean: guarded build on Owls (owner order via HQ, 2026-12-08). Owls is fragile (80 CPUs, 92 GB RAM, 3 GB
# swap; a memory crash takes it down), so EVERY SMC Lean build on Owls goes through this wrapper:
#   CPU     one fixed range of 10 logical CPUs (OWLS_CPUSET below) for ALL SMC Lean work on Owls, + nice -n 10;
#           exported as SMC_LEAN_CPUSET, which check.sh / statement_guard.sh honour instead of their 0-7 default.
#   memory  each step runs in `systemd-run --user --scope -p MemoryMax=40G -p MemorySwapMax=0` when available
#           (else the watchdog alone); pre-check MemAvailable >= 30 GB (wait and retry, at most 60 min);
#   queue   one SMC Lean build at a time on Owls, across every team: flock on the fixed $OWLS_LOCK (waits);
#   watch   every 60 s during a step: MemAvailable < 25 GB -> pace down (the current step finishes, nothing new
#           starts); MemAvailable < 15 GB, or swap use above its level at the start -> kill our own build at once
#           (process group + scope), log it, print a "TELL HQ" line;
#   offline no Mathlib rebuild or download: abort if a Mathlib olean is missing or `lake build Mathlib --no-build`
#           fails; then statement_guard.sh, then check.sh (final mode, or --allow-sorry if given).
# Swap: Owls normally carries a few MB of other users' swap, so "any swap in use" is read as any increase over the
# level when the step starts (tolerance OWLS_SWAP_TOL_KB = 16 MB); the start itself waits until swap is not rising.
#
# Usage (on Owls, from a short-branch checkout):  Lean/scripts/owls_build.sh [--guard-only|--check-only] [--allow-sorry]
#                                             or  Lean/scripts/owls_build.sh --file <x.lean>
#   --file  one `lake env lean <x.lean>` instead of the guard and the check, under the same queue, CPUs, memory cap,
#           watchdog and start checks. The file must lie inside this checkout. It is checked against the oleans that
#           exist (nothing is built or written), so build first when an imported module has changed. The option
#           autoImplicit=false of lakefile.toml is passed; a `sorry` is only a warning here, so PASS does not exclude it.
# Log: $OWLS_LEAN/logs/<checkout>-<yyyymmdd-hhmmss>.out (also on stdout). Exit: 0 pass, 1 fail, 3/4 Mathlib not
# usable, 5 no memory headroom (gave up waiting), 6 paced down (rerun later), 7 killed by the memory watchdog.
set -uo pipefail

# HQ order 2026-12-08: Owls is disabled for SMC Lean (a board hold on Owls kills every lake/lean process). The
# wrapper refuses to start unless HQ re-enables Owls and the caller sets SMC_OWLS_ENABLED=1.
if [[ "${SMC_OWLS_ENABLED:-0}" != 1 ]]; then
  echo "owls_build: Owls disabled for SMC (HQ order); not starting. Set SMC_OWLS_ENABLED=1 only after HQ lifts it."
  exit 8
fi

OWLS_LEAN="${OWLS_LEAN:-$HOME/SMC-owls/_local/lean}"   # SMC Lean area on Owls
OWLS_CPUSET="70-79"          # fixed; do not change per run (10 CPUs total for SMC Lean on Owls)
OWLS_LOCK="$HOME/SMC-owls/_local/lean/owls_build.lock"  # fixed: one queue for every team
MEMMAX="40G"; START_GB=30; PACE_GB=25; KILL_GB=15; POLL=60; MAXWAIT_MIN=60
OWLS_SWAP_TOL_KB="${OWLS_SWAP_TOL_KB:-16384}"

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"     # .../<checkout>/Lean
MODE=both; CHECK_ARGS=(); FILE=""
if [[ "${1:-}" == --file ]]; then
  (( $# == 2 )) || { echo "usage: $0 --file <x.lean>   (one file, no other option)"; exit 2; }
  MODE=file; FILE="$(realpath -e -- "$2" 2> /dev/null)" || { echo "owls_build: no such file: $2"; exit 2; }
  if [[ ! -f "$FILE" || "$FILE" != *.lean || "$FILE" != "$(realpath "$ROOT/..")"/* ]]; then
    echo "owls_build: --file needs a .lean file inside this checkout ($(realpath "$ROOT/..")), got $FILE"; exit 2
  fi
  set --
fi
for a in "$@"; do
  case "$a" in
    --guard-only) MODE=guard ;; --check-only) MODE=check ;; --allow-sorry) CHECK_ARGS=(--allow-sorry) ;;
    *) echo "usage: $0 [--guard-only|--check-only] [--allow-sorry] | --file <x.lean>"; exit 2 ;;
  esac
done

CO="$(basename "$(dirname "$ROOT")")"
mkdir -p "$OWLS_LEAN/logs"
LOG="$OWLS_LEAN/logs/${CO}-$(date +%Y%m%d-%H%M%S).out"
exec > >(tee -a "$LOG") 2>&1
cd "$ROOT"
export PATH="$HOME/.elan/bin:$PATH" SMC_LEAN_CPUSET="$OWLS_CPUSET"

say() { echo "[owls_build $(date +%H:%M:%S)] $*"; }
mem_kb() { awk -v k="$1:" '$1==k{print $2}' /proc/meminfo; }
avail_gb() { echo $(( $(mem_kb MemAvailable) / 1048576 )); }
swap_used_kb() { echo $(( $(mem_kb SwapTotal) - $(mem_kb SwapFree) )); }
tell_hq() { say "!!!!!!!! TELL HQ: $* (Owls SMC Lean build, checkout $CO, log $LOG) !!!!!!!!"; }

say "checkout $CO at $(git rev-parse --short HEAD) ($(git rev-parse --abbrev-ref HEAD)); cpus $OWLS_CPUSET; log $LOG"

# ---- serial queue
exec 9>> "$OWLS_LOCK"
if ! flock -n 9; then say "another SMC Lean build holds $OWLS_LOCK; waiting in the queue"; flock 9; fi
say "lock acquired"

# ---- memory pre-check
waited=0
while :; do
  a=$(avail_gb)
  (( a >= START_GB )) && break
  (( waited >= MAXWAIT_MIN )) && { tell_hq "MemAvailable stayed below ${START_GB} GB for ${MAXWAIT_MIN} min; build not started"; exit 5; }
  say "MemAvailable ${a} GB < ${START_GB} GB; waiting (retry in 60 s)"; sleep 60; waited=$((waited + 1))
done
say "MemAvailable $(avail_gb) GB, swap used $(( $(swap_used_kb) / 1024 )) MB: OK to start"

SCOPE=()
if command -v systemd-run > /dev/null 2>&1 && systemd-run --user --scope -q -p MemoryMax=1G true > /dev/null 2>&1; then
  SCOPE=(systemd-run --user --scope -q -p "MemoryMax=$MEMMAX" -p MemorySwapMax=0)
  say "memory cap: systemd scope MemoryMax=$MEMMAX, MemorySwapMax=0"
else
  say "memory cap: systemd-run --user unavailable; watchdog only"
fi

PACED=0
# Run one step under nice + taskset + scope in its own process group, with the watchdog.
step() { # $1 = label, rest = command
  local label="$1"; shift
  if (( PACED )); then say "paced down: not starting '$label'"; return 6; fi
  local swap0; swap0=$(swap_used_kb)
  say "start: $label"
  setsid "${SCOPE[@]}" nice -n 10 taskset -c "$OWLS_CPUSET" "$@" &
  local pid=$! rc
  while kill -0 "$pid" 2> /dev/null; do
    local t=0
    while (( t < POLL )) && kill -0 "$pid" 2> /dev/null; do sleep 5; t=$((t + 5)); done
    kill -0 "$pid" 2> /dev/null || break
    local a s; a=$(avail_gb); s=$(swap_used_kb)
    if (( a < KILL_GB || s - swap0 > OWLS_SWAP_TOL_KB )); then
      kill -TERM -- "-$pid" 2> /dev/null; sleep 5; kill -KILL -- "-$pid" 2> /dev/null
      pkill -KILL -u "$(id -u)" -f "$ROOT/.lake" 2> /dev/null   # stray lean/lake children of this checkout only
      tell_hq "memory watchdog KILLED '$label': MemAvailable ${a} GB, swap +$(( (s - swap0) / 1024 )) MB"
      wait "$pid" 2> /dev/null; return 7
    fi
    if (( a < PACE_GB && ! PACED )); then
      PACED=1; say "PACE DOWN: MemAvailable ${a} GB < ${PACE_GB} GB; '$label' finishes, nothing new starts"
    fi
  done
  wait "$pid"; rc=$?
  say "end: $label (exit $rc)"
  return "$rc"
}

# ---- offline Mathlib check (never builds or downloads Mathlib)
PK="$(readlink -f .lake/packages 2> /dev/null || true)"
N=$(find "$PK/mathlib/.lake/build/lib" -name '*.olean' 2> /dev/null | wc -l)
M=$(find "$PK/mathlib/Mathlib" -name '*.lean' 2> /dev/null | wc -l)
say "packages $PK: mathlib oleans $N (Mathlib .lean files $M)"
if (( M == 0 || N < M )); then say "ABORT: Mathlib cache incomplete; not building Mathlib from source"; exit 3; fi
step "lake build Mathlib --no-build" bash -c 'lake build Mathlib --no-build > "$1" 2>&1' _ "$OWLS_LEAN/logs/${CO}-mathlib-nobuild.log"
rc=$?
case $rc in
  0) say "Mathlib up to date (no rebuild)" ;;
  6|7) exit "$rc" ;;
  *) say "ABORT: lake reports Mathlib not up to date (would rebuild shared packages); see logs/${CO}-mathlib-nobuild.log"; exit 4 ;;
esac

if [[ $MODE == file ]]; then
  step "lake env lean ${FILE#"$(realpath "$ROOT/..")"/}" lake env lean -DautoImplicit=false "$FILE"; F=$?
  (( F == 6 || F == 7 )) && exit "$F"
  say "SUMMARY $CO $(git rev-parse --short HEAD) file=$( (( F == 0 )) && echo "PASS (no error; sorry not excluded)" || echo FAIL) (exit $F)"
  (( F == 0 )); exit
fi

G=0; C=0
if [[ $MODE != check ]]; then step "statement_guard.sh" bash scripts/statement_guard.sh; G=$?; fi
(( G == 6 || G == 7 )) && exit "$G"
if [[ $MODE != guard ]]; then step "check.sh ${CHECK_ARGS[*]:-final}" bash scripts/check.sh "${CHECK_ARGS[@]}"; C=$?; fi
(( C == 6 || C == 7 )) && exit "$C"
say "SUMMARY $CO $(git rev-parse --short HEAD) guard=$([[ $MODE == check ]] && echo skipped || { (( G == 0 )) && echo PASS || echo FAIL; }) check=$([[ $MODE == guard ]] && echo skipped || { (( C == 0 )) && echo PASS || echo FAIL; })"
(( G == 0 && C == 0 ))
