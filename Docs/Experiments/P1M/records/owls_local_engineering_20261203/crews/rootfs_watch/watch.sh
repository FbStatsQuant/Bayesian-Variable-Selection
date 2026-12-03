#!/bin/bash
# Owls root-fs spike watcher (read-only). SMC - Engineering crew, 2026-11-15, for HQ.
# df / every 30 s; one-level du of /tmp, /var/tmp, /var every 150 s and immediately when used space jumps by > 3 GB.
# Logs only to this folder; deletes nothing. Stops after DURATION seconds.
OUT=/home/fb31/Bayesian-Variable-Selection/_local/engineering/crews/rootfs_watch
DURATION=${DURATION:-7000}
end=$(( $(date +%s) + DURATION ))
dfused() { df -B1 --output=used / | tail -1 | tr -d ' '; }
snap() {  # $1 = tag
  ts=$(date '+%F %T')
  { echo "## $ts $1  used=$(( $(dfused)/1048576 )) MiB"
    for d in /tmp /var/tmp /var; do
      nice -n 19 ionice -c3 timeout 100 du -x -m --max-depth=1 "$d" 2>/dev/null | sort -n | tail -15 |
      while read -r mb path; do echo "$mb MiB  $(stat -c '%U' "$path" 2>/dev/null)  $path"; done
    done; } >> "$OUT/snapshots.log"
}
base=$(dfused); last_du=0
echo "start $(date '+%F %T') used=$((base/1048576)) MiB" >> "$OUT/df.log"
snap baseline
while [ "$(date +%s)" -lt "$end" ]; do
  u=$(dfused); now=$(date +%s)
  echo "$(date '+%F %T') $((u/1048576))" >> "$OUT/df.log"
  if [ $(( u - base )) -gt 3221225472 ]; then
    echo "$(date '+%F %T') JUMP +$(( (u-base)/1048576 )) MiB over baseline" >> "$OUT/events.log"
    snap "JUMP +$(( (u-base)/1048576 )) MiB"; last_du=$now
  elif [ $(( now - last_du )) -ge 150 ]; then
    snap periodic; last_du=$now
  fi
  # slowly track the baseline downward / upward so a persistent level is not reported forever
  if [ $(( u - base )) -lt 0 ] || [ $(( now % 1800 )) -lt 30 ]; then base=$u; fi
  sleep 30
done
echo "end $(date '+%F %T')" >> "$OUT/df.log"
