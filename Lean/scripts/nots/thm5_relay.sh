#!/usr/bin/env bash
# SMC Lean THM5: desktop <-> NOTS compile relay for the warm iteration jobs (thm5_iter_job.sh).
# Run by the THM5 LEAD only (Git Bash, one instance). Workers never use ssh: they drop a request in the local
# queue and read the result there; this script is the single ssh client (jump host: `ssh -J owls nots`).
#
# Usage:  Lean/scripts/nots/thm5_relay.sh <local-queue-dir>
# Local queue layout:
#   BASE_SHA          one line: the commit the request is built on (maintained by the lead)
#   ROUTES            optional, lines "<worker-prefix> <remote-queue-name>" (lead only); the prefix of a request is
#                     the part of <name> before the first '-'; default remote queue: thm5_iter
#   req/<name>.tar    optional overlay, paths relative to Lean/: only SmcBvs/Thm5/<File>.lean and SmcBvs.lean
#   req/<name>.req    written LAST; one line  TARGETS=<lake targets | CHECK [--allow-sorry]>   (empty = SmcBvs)
#   out/<name>.log    build log of the request;  out/<name>.rc  its exit code (written after the log)
#   sent/             shipped requests (+ <name>.queue: where it went);  STOP  ends the relay
# <name> matches [A-Za-z0-9_-]+ ; each warm job serves its queue in the order of the request names.
set -u
QL="${1:?usage: thm5_relay.sh <local-queue-dir>}"
BASE=/scratch/fb31/smc_lean
SSH=(ssh -o BatchMode=yes -o ConnectTimeout=25 -o ServerAliveInterval=15 -J owls nots)
mkdir -p "$QL/req" "$QL/out" "$QL/sent"
say() { echo "[thm5_relay $(date +%H:%M:%S)] $*"; }
route() { local q=""; [[ -f "$QL/ROUTES" ]] && q=$(awk -v p="$1" '$1==p{print $2}' "$QL/ROUTES" | tail -1 | tr -cd 'A-Za-z0-9_'); echo "${q:-thm5_iter}"; }
say "local $QL remote $BASE/<queue>"
warned=0
while :; do
  [[ -e "$QL/STOP" ]] && { say "STOP"; break; }
  for r in "$QL"/req/*.req; do
    [[ -e "$r" ]] || continue
    name=$(basename "$r" .req)
    if ! [[ "$name" =~ ^[A-Za-z0-9_-]+$ ]]; then mv "$r" "$QL/sent/$name.badname"; say "bad name $name"; continue; fi
    sha=$(tr -cd 'a-f0-9' < "$QL/BASE_SHA" 2> /dev/null)
    tg=$(sed -n 's/^TARGETS=//p' "$r" | head -1 | tr -cd 'A-Za-z0-9_. -')
    qn=$(route "${name%%-*}"); QR="$BASE/$qn"
    printf 'SHA=%s\nTARGETS=%s\n' "$sha" "$tg" > "$QL/.ship.req"
    members=()
    if [[ -f "$QL/req/$name.tar" ]]; then cp "$QL/req/$name.tar" "$QL/.ship.tar"; members+=(".ship.tar"); fi
    members+=(".ship.req")
    if tar -C "$QL" -cf - "${members[@]}" | "${SSH[@]}" "mkdir -p $QR/in/$name $QR/req && cd $QR/in/$name && tar xf - && { [ ! -f .ship.tar ] || mv .ship.tar $QR/req/$name.tar; } && mv .ship.req $QR/req/$name.req && cd .. && rmdir $name"; then
      mv "$QL/req/$name".* "$QL/sent/" 2> /dev/null; echo "$qn" > "$QL/sent/$name.queue"
      say "shipped $name -> $qn (sha $sha targets '$tg')"
    else say "ship FAILED $name (will retry)"; fi
    rm -f "$QL/.ship.req" "$QL/.ship.tar"
  done
  pend=()
  for s in "$QL"/sent/*.req; do
    [[ -e "$s" ]] || continue; n=$(basename "$s" .req)
    [[ -e "$QL/out/$n.rc" ]] || pend+=("$n:$(cat "$QL/sent/$n.queue" 2> /dev/null || echo thm5_iter)")
  done
  if (( ${#pend[@]} )); then
    list="${pend[*]}"
    if "${SSH[@]}" "cd $BASE && for e in $list; do n=\${e%%:*}; q=\${e##*:}; if [ -f \$q/done/\$n.rc ]; then echo \"@@@BEGIN \$n \$(cat \$q/done/\$n.rc)\"; cat \$q/out/\$n.log; echo; echo \"@@@END \$n\"; elif [ ! -e \$q/READY ]; then echo \"@@@NOTREADY \$q\"; fi; done" > "$QL/.poll" 2> /dev/null; then
      cur=""; rc=""
      while IFS= read -r line; do
        if [[ "$line" == "@@@BEGIN "* ]]; then read -r _ cur rc <<< "$line"; : > "$QL/out/$cur.log.tmp"
        elif [[ "$line" == "@@@END "* ]]; then
          mv "$QL/out/$cur.log.tmp" "$QL/out/$cur.log"; echo "$rc" > "$QL/out/$cur.rc"; say "done $cur rc=$rc"; cur=""
        elif [[ -n "$cur" ]]; then printf '%s\n' "$line" >> "$QL/out/$cur.log.tmp"; fi
      done < "$QL/.poll"
      nr=$(grep '^@@@NOTREADY' "$QL/.poll" | sort -u | tr '\n' ' ')
      if [[ -n "$nr" ]]; then (( warned % 15 == 0 )) && say "WARNING: warm job not READY: $nr(${#pend[@]} request(s) waiting)"; warned=$((warned + 1)); else warned=0; fi
    else say "poll failed"; fi
    sleep 20
  else sleep 8; fi
done
