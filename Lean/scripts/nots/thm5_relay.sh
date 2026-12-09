#!/usr/bin/env bash
# SMC Lean THM5: desktop <-> NOTS compile relay for the warm iteration job (thm5_iter_job.sh).
# Run by the THM5 LEAD only (Git Bash, one instance). Workers never use ssh: they drop a request in the local
# queue and read the result there; this script is the single ssh client (jump host: `ssh -J owls nots`).
#
# Usage:  Lean/scripts/nots/thm5_relay.sh <local-queue-dir> [remote-queue-dir]
# Local queue layout:
#   BASE_SHA          one line: the commit the request is built on (maintained by the lead)
#   req/<name>.tar    optional overlay, paths relative to Lean/: only SmcBvs/Thm5/<File>.lean and SmcBvs.lean
#   req/<name>.req    written LAST; one line  TARGETS=<lake targets | CHECK [--allow-sorry]>   (empty = SmcBvs)
#   out/<name>.log    build log of the request;  out/<name>.rc  its exit code (written after the log)
#   sent/             shipped requests;  STOP  ends the relay
# <name> matches [A-Za-z0-9_-]+ ; requests are served in the order of their names by ONE warm job.
set -u
QL="${1:?usage: thm5_relay.sh <local-queue-dir> [remote-queue-dir]}"
QR="${2:-/scratch/fb31/smc_lean/thm5_iter}"
SSH=(ssh -o BatchMode=yes -o ConnectTimeout=25 -o ServerAliveInterval=15 -J owls nots)
mkdir -p "$QL/req" "$QL/out" "$QL/sent"
say() { echo "[thm5_relay $(date +%H:%M:%S)] $*"; }
say "local $QL remote $QR"
while :; do
  [[ -e "$QL/STOP" ]] && { say "STOP"; break; }
  for r in "$QL"/req/*.req; do
    [[ -e "$r" ]] || continue
    name=$(basename "$r" .req)
    if ! [[ "$name" =~ ^[A-Za-z0-9_-]+$ ]]; then mv "$r" "$QL/sent/$name.badname"; say "bad name $name"; continue; fi
    sha=$(tr -cd 'a-f0-9' < "$QL/BASE_SHA" 2> /dev/null)
    tg=$(sed -n 's/^TARGETS=//p' "$r" | head -1 | tr -cd 'A-Za-z0-9_. -')
    printf 'SHA=%s\nTARGETS=%s\n' "$sha" "$tg" > "$QL/.ship.req"
    members=()
    if [[ -f "$QL/req/$name.tar" ]]; then cp "$QL/req/$name.tar" "$QL/.ship.tar"; members+=(".ship.tar"); fi
    members+=(".ship.req")
    if tar -C "$QL" -cf - "${members[@]}" | "${SSH[@]}" "mkdir -p $QR/in/$name && cd $QR/in/$name && tar xf - && { [ ! -f .ship.tar ] || mv .ship.tar $QR/req/$name.tar; } && mv .ship.req $QR/req/$name.req && cd .. && rmdir $name"; then
      mv "$QL/req/$name".* "$QL/sent/" 2> /dev/null; say "shipped $name (sha $sha targets '$tg')"
    else say "ship FAILED $name (will retry)"; fi
    rm -f "$QL/.ship.req" "$QL/.ship.tar"
  done
  pend=()
  for s in "$QL"/sent/*.req; do
    [[ -e "$s" ]] || continue; n=$(basename "$s" .req); [[ -e "$QL/out/$n.rc" ]] || pend+=("$n")
  done
  if (( ${#pend[@]} )); then
    list="${pend[*]}"
    if "${SSH[@]}" "cd $QR && for n in $list; do if [ -f done/\$n.rc ]; then echo \"@@@BEGIN \$n \$(cat done/\$n.rc)\"; cat out/\$n.log; echo; echo \"@@@END \$n\"; fi; done; [ -e READY ] || echo @@@NOTREADY" > "$QL/.poll" 2> /dev/null; then
      cur=""; rc=""
      while IFS= read -r line; do
        if [[ "$line" == "@@@BEGIN "* ]]; then read -r _ cur rc <<< "$line"; : > "$QL/out/$cur.log.tmp"
        elif [[ "$line" == "@@@END "* ]]; then
          mv "$QL/out/$cur.log.tmp" "$QL/out/$cur.log"; echo "$rc" > "$QL/out/$cur.rc"; say "done $cur rc=$rc"; cur=""
        elif [[ -n "$cur" ]]; then printf '%s\n' "$line" >> "$QL/out/$cur.log.tmp"; fi
      done < "$QL/.poll"
      grep -q '^@@@NOTREADY' "$QL/.poll" && say "WARNING: warm job not READY (still building, or gone): ${#pend[@]} request(s) waiting"
    else say "poll failed"; fi
    sleep 20
  else sleep 8; fi
done
