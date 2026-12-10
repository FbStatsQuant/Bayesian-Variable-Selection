#!/usr/bin/env bash
# SMC Lean TRIM pass: send ONE compile request to the WARM NOTS job (trim_iter_job.sh) and wait for the result.
# Usage (Git Bash, anywhere inside the worktree):
#   Lean/scripts/nots/iter_request.sh <name> "<lake targets>" [Lean/SmcBvs/.../File.lean ...]
#     <name>     unique request name, [A-Za-z0-9_-]+, e.g. noise-01 (never reuse a name)
#     <targets>  space-separated lake targets in ONE quoted argument, e.g. "SmcBvs.Frame.Noise"
#     files      the .lean files YOU changed (paths under Lean/SmcBvs/, or Lean/SmcBvs.lean); they are overlaid on the warm tree and STAY
#                there for later requests (yours and other workers'), so send only files you own.
# It prints the result with the trace/warning noise removed (errors with their goals, failed modules, exit code) and
# keeps the full log at Lean/.lake/iter_logs/<name>.log. Exit code = the build's exit code (0 = the targets built).
# Rules: one request at a time per worker; no polling loops around this script (it waits by itself, up to 25 min);
# never write SHA= requests (lead only). Route: ssh -J owls nots (HQ-approved; keep sessions few and short).
set -u
NAME="${1:?usage: iter_request.sh <name> \"<targets>\" [files...]}"; TARGETS="${2:?targets}"; shift 2
[[ "$NAME" =~ ^[A-Za-z0-9_-]+$ ]] || { echo "bad request name"; exit 2; }
[[ "$TARGETS" =~ ^[A-Za-z0-9_.\ ]+$ ]] || { echo "bad targets"; exit 2; }
ROOT="$(git rev-parse --show-toplevel)" || exit 2
Q=/scratch/fb31/smc_lean/trim_iter
SSHO=(-o BatchMode=yes -o ConnectTimeout=30)
OUTD="$ROOT/Lean/.lake/iter_logs"; mkdir -p "$OUTD"
if (( $# )); then
  rel=()
  for f in "$@"; do
    r="${f#Lean/}"
    [[ "$r" =~ ^SmcBvs(/[A-Za-z0-9_]+)*\.lean$ && -f "$ROOT/Lean/$r" ]] || { echo "bad or missing file: $f"; exit 2; }
    if grep -nE '\b(sorry|admit|native_decide)\b|^\s*axiom\b' "$ROOT/Lean/$r" > /dev/null; then echo "WARNING: $r contains sorry/admit/native_decide/axiom"; fi
    rel+=("$r")
  done
  tar --force-local -cf "$OUTD/$NAME.tar" -C "$ROOT/Lean" "${rel[@]}" || exit 2   # --force-local: GNU tar reads C:/... as a remote host
  scp -q "${SSHO[@]}" -o ProxyJump=owls "$OUTD/$NAME.tar" "nots:$Q/req/$NAME.tar" || { echo "scp failed (NOTS/owls unreachable?)"; exit 3; }
fi
ssh "${SSHO[@]}" -J owls nots "cd $Q || exit 7
  [ -f READY ] || { echo 'NO WARM JOB (no READY file): stop and tell the lead'; exit 7; }
  [ ! -e done/$NAME.rc ] && [ ! -e req/$NAME.req ] || { echo 'request name already used: pick a new one'; exit 8; }
  printf 'SHA=\nTARGETS=%s\n' '$TARGETS' > req/$NAME.req.tmp && mv req/$NAME.req.tmp req/$NAME.req
  t=0; while [ ! -f done/$NAME.rc ]; do sleep 5; t=\$((t+5))
    [ \$t -ge 1500 ] && { echo 'TIMEOUT waiting for the warm job (25 min)'; exit 9; }
    [ -f READY ] || { echo 'WARM JOB GONE while waiting: stop and tell the lead'; exit 7; }
  done
  cat out/$NAME.log; echo ITER_RC=\$(cat done/$NAME.rc)" > "$OUTD/$NAME.log" 2>&1
S=$?
RC=$(sed -n 's/^ITER_RC=//p' "$OUTD/$NAME.log" | tail -1)
awk '
  /^(error|✖|✗|Some required|- SmcBvs|request |HEAD |build exit|overlay|OVERLAY|CHECKOUT|ITER_RC|NO WARM|WARM JOB|TIMEOUT|request name)/ { on = ($0 ~ /^error/); print; next }
  /^(warning|trace|info|✔|⚠|ℹ|Note:|Hint:)/ { on = 0; next }
  on { print }
' "$OUTD/$NAME.log" | cut -c1-400 | head -400
echo "[iter_request] full log: $OUTD/$NAME.log   built ok: $(grep -c '^✔\|^⚠' "$OUTD/$NAME.log")   errors: $(grep -c '^error: SmcBvs' "$OUTD/$NAME.log")"
[[ -n "$RC" ]] && exit "$RC"; exit $(( S ? S : 9 ))
