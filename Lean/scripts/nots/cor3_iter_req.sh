#!/usr/bin/env bash
# SMC Lean COR3: send ONE compile request to the warm iteration job (cor3_iter_job.sh) and fetch its log.
# Lead only, from Git Bash on the desktop, one call at a time (one ssh connection per call, via the Owls relay).
# It overlays the current working-tree files Lean/SmcBvs/Cor3/*.lean and Lean/SmcBvs.lean of <LeanDir> on the staged
# clone (no commit or push needed), builds <targets> incrementally, waits for the result and saves the log.
#
# Usage:  Lean/scripts/nots/cor3_iter_req.sh <name> <LeanDir> <outfile> [lake targets... | CHECK --allow-sorry]
#   <name>     unique request name, [A-Za-z0-9_-]+ (requests are served in name order)
#   <LeanDir>  path of a checkout's Lean/ directory
#   <outfile>  local file for the build log
set -euo pipefail
NAME="${1:?name}"; LEAN="${2:?LeanDir}"; OUT="${3:?outfile}"; shift 3
TARGETS="${*:-SmcBvs}"
[[ "$NAME" =~ ^[A-Za-z0-9_-]+$ ]] || { echo "bad request name"; exit 2; }
[[ "$TARGETS" =~ ^[A-Za-z0-9_.\ -]+$ ]] || { echo "bad targets"; exit 2; }
Q=/scratch/fb31/smc_lean/cor3_iter
FILES=$(cd "$LEAN" && ls SmcBvs/Cor3/*.lean)
# shellcheck disable=SC2086
tar cf - -C "$LEAN" SmcBvs.lean $FILES | ssh -o ConnectTimeout=30 -o BatchMode=yes -J owls nots "
  [ -e $Q/READY ] || echo 'WARNING: no READY file (iteration job not running or still warming)'
  cat > $Q/req/$NAME.tar && printf 'SHA=\nTARGETS=%s\n' '$TARGETS' > $Q/req/$NAME.tmp && mv $Q/req/$NAME.tmp $Q/req/$NAME.req
  for i in \$(seq 1 240); do [ -e $Q/done/$NAME.rc ] && break; sleep 3; done
  echo \"RC=\$(cat $Q/done/$NAME.rc 2>/dev/null || echo TIMEOUT)\"
  cat $Q/out/$NAME.log 2>/dev/null" > "$OUT"
head -1 "$OUT"
grep -E "^error|^✖|build exit|^ +[0-9]+ error" "$OUT" | cut -c1-200 || true
