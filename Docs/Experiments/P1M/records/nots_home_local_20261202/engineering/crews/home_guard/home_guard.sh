#!/bin/bash
# home_guard.sh - keep /home/fb31 under its 10,240 MB hard quota.
# Prints usage vs quota. When usage > THRESH_MB (default 8192 = 8.0 GB) it runs
# ONLY the safe, idempotent deletions below. Every action is logged to
# ~/home_guard.log (rotated at 200 KB, one backup => at most ~400 KB total).
#
# Usage: home_guard.sh [--force] [--dry-run]
#   --force    run the cleanup even if usage <= threshold
#   --dry-run  log/print what would be done, delete nothing
#
# NEVER touched: ~/.ssh, auth/config/credentials, ~/projects, ~/R, run output,
# anything a running process of this user uses, the live VS Code / T3 / Codex /
# Claude builds. The guard only removes re-downloadable app builds, caches and
# old rotated logs. Moves (not deletes) go to /scratch/fb31/SMC-BVS/archive/home_guard/holding_*. Owner: SMC - Engineering (HQ, 11-15).

export LC_ALL=C
HOME_DIR="${HOME:-/home/fb31}"
LOG="$HOME_DIR/SMC-BVS/_local/engineering/crews/home_guard/home_guard.log"
LOCK="$HOME_DIR/SMC-BVS/_local/tmp/home_guard.$(id -u).lock"   # spec: _local/tmp is the only tmp area
THRESH_MB="${THRESH_MB:-8192}"
HARD_MB=10240
HOLD="/scratch/fb31/SMC-BVS/archive/home_guard/holding_$(date +%Y%m%d)"
FORCE=0; DRY=0
for a in "$@"; do
  case "$a" in --force) FORCE=1;; --dry-run) DRY=1;; esac
done

# --- log (cannot fill home: rotated at 200 KB; write errors are ignored) ---
rotate_log() {
  local sz
  sz=$(stat -c %s "$LOG" 2>/dev/null || echo 0)
  if [ "$sz" -gt 204800 ]; then
    mv -f "$LOG" "$LOG.1" 2>/dev/null || : > "$LOG" 2>/dev/null
  fi
}
log() { rotate_log; printf '%s %s\n' "$(date '+%F %T')" "$*" >> "$LOG" 2>/dev/null || true; }

# --- single instance ---
exec 9>"$LOCK" 2>/dev/null && { flock -n 9 || exit 0; }

usage_mb() {
  # quota -s -w row for the home filesystem: "nfs1:/export/nots/home  7734M  10240M ..."
  local v
  v=$(quota -s -w 2>/dev/null | awk '/nfs1:\/export\/nots\/home/ {print $2}')
  case "$v" in
    *G) awk -v x="${v%G}" 'BEGIN{printf "%d", x*1024}';;
    *M) echo "${v%M}";;
    *K) echo $(( ${v%K} / 1024 ));;
    '') echo $(( $(du -sk "$HOME_DIR" 2>/dev/null | cut -f1) / 1024 ));;  # fallback
    *)  echo "$v";;
  esac
}

report() {
  local u=$1
  printf 'home usage: %s MB of %s MB hard quota (%s%%); guard threshold %s MB\n' \
    "$u" "$HARD_MB" "$(( u * 100 / HARD_MB ))" "$THRESH_MB"
}

BEFORE=$(usage_mb)
report "$BEFORE"
if [ "$BEFORE" -le "$THRESH_MB" ] && [ "$FORCE" -eq 0 ]; then
  exit 0
fi
log "START usage=${BEFORE}MB thresh=${THRESH_MB}MB force=$FORCE dry=$DRY"

# ---------- helpers ----------
# Everything a running process of this user references (cmdline + exe + cwd).
RUNNING_REFS=$( { pgrep -u "$(id -u)" -a . 2>/dev/null | cut -d' ' -f2-;
                  for p in $(pgrep -u "$(id -u)" .); do
                    readlink "/proc/$p/exe" 2>/dev/null; readlink "/proc/$p/cwd" 2>/dev/null
                  done; } )
in_use() { printf '%s\n' "$RUNNING_REFS" | grep -qF -- "$1"; }

rm_path() {  # rm_path <path> <reason>
  local p=$1 why=$2 sz
  [ -e "$p" ] || [ -L "$p" ] || return 0
  sz=$(du -sm "$p" 2>/dev/null | cut -f1)
  if [ "$DRY" -eq 1 ]; then log "DRY would delete $p (${sz}MB) [$why]"; return 0; fi
  rm -rf -- "$p" 2>/dev/null && log "DELETED $p (${sz}MB) [$why]" || log "FAILED delete $p"
}

mv_path() {  # mv_path <path> <reason>  -> holding folder on /scratch (copy, then remove)
  local p=$1 why=$2 sz dest
  [ -e "$p" ] || return 0
  sz=$(du -sm "$p" 2>/dev/null | cut -f1)
  dest="$HOLD/$(echo "${p#$HOME_DIR/}" | tr '/' '_')"
  if [ "$DRY" -eq 1 ]; then log "DRY would move $p (${sz}MB) -> $dest [$why]"; return 0; fi
  mkdir -p "$HOLD" 2>/dev/null || { log "FAILED mkdir $HOLD (skip move of $p)"; return 0; }
  if cp -r --no-preserve=all -- "$p" "$dest" 2>/dev/null; then
    rm -rf -- "$p" && log "MOVED $p (${sz}MB) -> $dest [$why]"
  else
    log "FAILED copy $p (kept in place)"
  fi
}

# list directories in $1 matching glob $2, newest first (by mtime)
newest_first() { ls -1dt $1/$2 2>/dev/null; }

# ---------- 1. generic caches (older than 2 days) ----------
if [ -d "$HOME_DIR/.cache" ]; then
  n=$(find "$HOME_DIR/.cache" -type f -mtime +2 2>/dev/null | wc -l)
  if [ "$n" -gt 0 ]; then
    if [ "$DRY" -eq 1 ]; then log "DRY would delete $n files >2d in ~/.cache"
    else find "$HOME_DIR/.cache" -type f -mtime +2 -delete 2>/dev/null; log "DELETED $n files >2d in ~/.cache"; fi
  fi
fi
for d in "$HOME_DIR/.npm/_logs" "$HOME_DIR/.npm/_cacache" "$HOME_DIR/.cache/pip"; do
  [ -d "$d" ] && rm_path "$d" "cache"
done

# ---------- 2. VS Code server ----------
VS="$HOME_DIR/.vscode-server"
rm_path "$VS/data/CachedExtensionVSIXs" "VSIX download cache"
for d in CachedData; do [ -d "$VS/data/$d" ] && find "$VS/data/$d" -mindepth 1 -maxdepth 1 -mtime +2 2>/dev/null | while read -r x; do in_use "$x" || rm_path "$x" "VS Code $d >2d"; done; done
if [ -d "$VS/data/logs" ]; then
  find "$VS/data/logs" -mindepth 1 -maxdepth 1 -mtime +2 2>/dev/null | while read -r x; do rm_path "$x" "VS Code logs >2d"; done
fi
# old server builds: keep newest 2 and any build referenced by a running process
i=0
newest_first "$VS/cli/servers" 'Stable-*' | while read -r s; do
  i=$((i+1)); h=$(basename "$s"); h=${h#Stable-}
  if [ $i -le 2 ] || in_use "$h"; then continue; fi
  rm_path "$s" "old VS Code server build"
done
# stale code-<hash> CLIs: keep newest 1 and any in use
i=0
ls -1dt "$VS"/code-* 2>/dev/null | while read -r c; do
  i=$((i+1)); h=$(basename "$c")
  if [ $i -le 1 ] || in_use "$h"; then continue; fi
  rm_path "$c" "stale VS Code CLI"
done

# ---------- 3. T3 runtime (keep newest 2 + any running) ----------
T3="$HOME_DIR/.t3/runtime/versions"
find "$T3" -mindepth 1 -maxdepth 1 -name '.staging-*' -mtime +1 2>/dev/null | while read -r x; do rm_path "$x" "T3 stale staging dir"; done
i=0
ls -1dt "$T3"/[0-9]* 2>/dev/null | while read -r v; do
  i=$((i+1))
  if [ $i -le 2 ] || in_use "$v"; then continue; fi
  rm_path "$v" "old T3 runtime build"
done
# rotated T3 trace logs older than 2 days (the live server.trace.ndjson is untouched)
find "$HOME_DIR/.t3/userdata/logs" -maxdepth 1 -name '*.ndjson.[0-9]*' -mtime +2 2>/dev/null | while read -r x; do rm_path "$x" "rotated T3 trace >2d"; done

# ---------- 4. Codex (keep 'current' target + any running release) ----------
CX="$HOME_DIR/.codex/packages/standalone"
cur=$(readlink -f "$CX/current" 2>/dev/null)
for r in "$CX"/releases/*; do
  [ -d "$r" ] || continue
  [ "$(readlink -f "$r")" = "$cur" ] && continue
  in_use "$r" && continue
  rm_path "$r" "old Codex release"
done
# sqlite db-backups older than 7 days (keep newest 3): MOVE as one archive, logged once
OLDB=$(ls -1dt "$HOME_DIR/.codex/db-backups"/sqlite-* 2>/dev/null | tail -n +4 | while read -r b; do
  [ -n "$(find "$b" -maxdepth 0 -mtime +7 2>/dev/null)" ] && echo "$b"; done)
if [ -n "$OLDB" ]; then
  nb=$(printf '%s
' "$OLDB" | wc -l)
  sz=$(printf '%s
' "$OLDB" | xargs du -scm 2>/dev/null | tail -1 | cut -f1)
  if [ "$DRY" -eq 1 ]; then log "DRY would archive $nb Codex DB backups >7d (${sz}MB) -> $HOLD"
  elif mkdir -p "$HOLD" 2>/dev/null && printf '%s
' "$OLDB" | tar -czf "$HOLD/codex_db-backups_$(date +%H%M%S).tgz" -T - 2>/dev/null; then
    printf '%s
' "$OLDB" | xargs rm -rf --; log "MOVED $nb Codex DB backups >7d (${sz}MB) -> $HOLD (tgz)"
  else log "FAILED to archive Codex DB backups (kept in place)"; fi
fi

# ---------- 5. Claude remote (keep newest 1 ccd-cli / newest 2 srv + any running) ----------
CL="$HOME_DIR/.claude/remote"
i=0
ls -1t "$CL"/ccd-cli/* 2>/dev/null | while read -r b; do
  i=$((i+1)); if [ $i -le 1 ] || in_use "$b"; then continue; fi
  mv_path "$b" "old Claude ccd-cli build"
done
i=0
ls -1dt "$CL"/srv/*/ 2>/dev/null | while read -r b; do
  b=${b%/}; i=$((i+1)); if [ $i -le 2 ] || in_use "$b"; then continue; fi
  [ -n "$(find "$b" -maxdepth 0 -mtime +7 2>/dev/null)" ] && rm_path "$b" "old Claude srv build >7d"
done

AFTER=$(usage_mb)
log "END usage=${AFTER}MB (freed ~$((BEFORE-AFTER))MB; NFS quota may lag a few seconds)"
report "$AFTER"
# loud warning if still high (picked up by whoever reads the log / output)
if [ "$AFTER" -gt "$THRESH_MB" ]; then
  log "WARN still above threshold: needs a quiet-window cleanup (see Theory_work/INFRA/NOTS_STORAGE.md)"
  echo "WARNING: still above ${THRESH_MB} MB after safe cleanup"
fi
exit 0
