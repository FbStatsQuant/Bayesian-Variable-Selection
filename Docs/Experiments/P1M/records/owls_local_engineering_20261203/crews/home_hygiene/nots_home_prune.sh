#!/usr/bin/env bash
# nots_home_prune.sh -- standing NOTS home hygiene job (HQ 2026-11-18; refined by HQ 11-18 afternoon). Run from OWLS.
# Default is a DRY RUN; --apply deletes. Every removal is logged to removals.tsv next to this script (UTC, kind, path, bytes).
# Rule (HQ 0d4af23d, 11-18 evening): keep the NEWEST 2 T3 versions (version sort) PLUS ANY version a live fb31 process uses on ANY login node; delete only versions
# with no live process AND older than the newest. Same for VS Code servers: keep lru.json's first entry + any server in use anywhere.
# Liveness: one gentle, sequential, read-only login per NOTS login node (the A records of nots.rice.edu), reading /proc/<pid>/{exe,cwd,
# cmdline} of fb31's own processes only. If ANY node cannot be read, NOTHING is deleted (fail closed).
# PROTECT.txt (next to this script): names HQ protects; always kept (treated as live).
# It touches ONLY ~/.t3/runtime/versions/<v> (empty .staging-* kept; non-empty reported) and ~/.vscode-server/cli/servers/<name>.
set -euo pipefail
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
APPLY=0; [[ "${1:-}" == "--apply" ]] && APPLY=1
SSHO=(-o BatchMode=yes -o ConnectTimeout=10 -o HostKeyAlias=notsx.crc.rice.edu -o ControlMaster=no -o ControlPath=none -i "$HOME/.ssh/id_ed25519_nots" -o IdentitiesOnly=yes)
LIVE=""; ok_nodes=0; bad_nodes=0
for ip in $(getent ahostsv4 nots.rice.edu | awk '{print $1}' | sort -u); do
  out=$(timeout 60 ssh "${SSHO[@]}" "fb31@$ip" 'h=$(hostname -s); for p in $(pgrep -u "$(id -un)"); do for f in exe cwd; do readlink /proc/$p/$f 2>/dev/null; done; tr "\0" " " < /proc/$p/cmdline 2>/dev/null; echo; done | grep -oE "\.t3/runtime/versions/[A-Za-z0-9._-]+|\.vscode-server/cli/servers/[A-Za-z0-9._-]+" | sort -u | sed "s|^|$h |"; echo "NODE_OK $h"' 2>/dev/null) || true
  if grep -q '^NODE_OK' <<<"$out"; then ok_nodes=$((ok_nodes+1)); LIVE+=$(grep -v '^NODE_OK' <<<"$out" || true)$'\n'; else bad_nodes=$((bad_nodes+1)); echo "WARN cannot read login node $ip"; fi
  sleep 3
done
echo "LIVENESS nodes_ok=$ok_nodes nodes_unreadable=$bad_nodes"; printf '%s' "$LIVE" | sed '/^$/d' | sed 's/^/LIVE /'
[[ $bad_nodes -eq 0 && $ok_nodes -ge 1 ]] || { echo "FAIL-CLOSED: a login node could not be read; nothing deleted"; APPLY=0; FAILCLOSED=1; }
live_t3=$(printf '%s' "$LIVE" | { grep -oE '\.t3/runtime/versions/[A-Za-z0-9._-]+' || true; } | sed 's|.*/||' | sort -u | tr '\n' ' ')
PROTECT=$(grep -v '^#' "$HERE/PROTECT.txt" 2>/dev/null | tr '\n' ' ' || true)   # HQ-protected names, always kept
live_vs=$(printf '%s' "$LIVE" | { grep -oE '\.vscode-server/cli/servers/[A-Za-z0-9._-]+' || true; } | sed 's|.*/||' | sort -u | tr '\n' ' ')
out=$(ssh nots "APPLY=$APPLY LIVE_T3='$live_t3 $PROTECT' LIVE_VS='$live_vs $PROTECT' FAILCLOSED=${FAILCLOSED:-0} bash -s" <<'REMOTE'
set -u
echo "HOST $(hostname) QUOTA_BEFORE $(quota -s 2>/dev/null | grep -A1 export/nots/home | tail -1 | awk '{print $1}')"
inlist(){ case " $2 " in *" $1 "*) return 0;; esac; return 1; }
d="$HOME/.t3/runtime/versions"
if [ -d "$d" ]; then
  mapfile -t vs < <(find "$d" -mindepth 1 -maxdepth 1 -type d ! -name '.staging-*' -printf '%f\n')
  if [ "${#vs[@]}" -ge 1 ]; then
    newest2=$(printf '%s\n' "${vs[@]}" | sort -V | tail -2 | tr '\n' ' ')   # HQ 0d4af23d: newest 2 always kept
    for v in "${vs[@]}"; do
      if inlist "$v" "$newest2"; then echo "KEEP t3 $d/$v newest2"; continue; fi
      if inlist "$v" "$LIVE_T3"; then echo "KEEP t3 $d/$v live_process"; continue; fi
      sz=$(du -sb -- "$d/$v" | cut -f1); echo "RM t3 $d/$v $sz"
      [ "$APPLY" = 1 ] && rm -rf -- "${d:?}/${v:?}"
    done
  fi
  for s in "$d"/.staging-*; do [ -d "$s" ] || continue
    if [ -z "$(ls -A -- "$s")" ]; then echo "KEEP t3 $s empty_staging"; else echo "REPORT t3 nonempty_staging $s $(du -sb -- "$s" | cut -f1)"; fi; done
fi
sd="$HOME/.vscode-server/cli/servers"
if [ -d "$sd" ] && [ -f "$sd/lru.json" ]; then
  first=$(python3 -c 'import json,sys; l=json.load(open(sys.argv[1])); print(l[0] if l else "")' "$sd/lru.json" 2>/dev/null || true)
  if [ -z "$first" ]; then echo "REPORT vscode lru.json unreadable or empty (nothing deleted)"
  else
    for p in "$sd"/*/; do n=$(basename "$p")
      [ "$n" = "$first" ] && { echo "KEEP vscode $sd/$n lru_first"; continue; }
      if inlist "$n" "$LIVE_VS"; then echo "KEEP vscode $sd/$n live_process"; continue; fi
      sz=$(du -sb -- "$sd/$n" | cut -f1); echo "RM vscode $sd/$n $sz"
      [ "$APPLY" = 1 ] && rm -rf -- "${sd:?}/${n:?}"
    done
  fi
fi
echo "QUOTA_AFTER $(quota -s 2>/dev/null | grep -A1 export/nots/home | tail -1 | awk '{print $1}')"
REMOTE
)
echo "$out"
ts=$(date -u +%FT%TZ); [ -f "$HERE/removals.tsv" ] || printf 'utc\tapplied\tkind\tpath\tbytes\n' > "$HERE/removals.tsv"
echo "$out" | awk -v ts="$ts" -v ap="$APPLY" '$1=="RM"{printf "%s\t%s\t%s\t%s\t%s\n", ts, ap, $2, $3, $4}' >> "$HERE/removals.tsv"
{ echo "LIVE t3: $live_t3 | vs: $live_vs"; echo "$out"; } | sed "s/^/$ts apply=$APPLY /" >> "$HERE/runs.log"
