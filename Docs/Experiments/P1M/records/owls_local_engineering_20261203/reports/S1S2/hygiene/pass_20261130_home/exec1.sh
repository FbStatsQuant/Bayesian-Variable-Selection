set -u
N="nice -n 19 ionice -c3"
echo "== host $(hostname) start $(date -u +%FT%TZ)"
echo "== quota before"; quota -s 2>&1 | sed -n 3p
check() { # $1=path $2=kind(t3|codex) ; returns 0 if OK to delete
  local p=$1 v=$(basename $1) hit=0
  for pid in $(ps -u fb31 -o pid --no-headers); do
    if readlink /proc/$pid/exe /proc/$pid/cwd 2>/dev/null | grep -q -F "$p"; then echo "  BLOCK pid $pid exe/cwd"; hit=1; fi
    if grep -q -F "$p" /proc/$pid/maps 2>/dev/null; then echo "  BLOCK pid $pid maps"; hit=1; fi
    if ls -l /proc/$pid/fd 2>/dev/null | grep -q -F "$p"; then echo "  BLOCK pid $pid fd"; hit=1; fi
    if tr '\0' ' ' < /proc/$pid/cmdline 2>/dev/null | grep -q -F "$v"; then echo "  BLOCK pid $pid cmdline"; hit=1; fi
  done
  if [ "$2" = t3 ]; then
    if grep -l -F "'$v'" ~/.t3/ssh-launch/*/run-t3.sh 2>/dev/null | grep -q .; then echo "  BLOCK launcher ref"; hit=1; fi
    newest=$(ls -1 ~/.t3/runtime/versions | grep -v '^\.' | sort -V | tail -1); [ "$newest" = "$v" ] && { echo "  BLOCK newest"; hit=1; }
  fi
  return $hit
}
for item in t3:/home/fb31/.t3/runtime/versions/0.1.14-nightly.20261127.5345 t3:/home/fb31/.t3/runtime/versions/0.1.14-nightly.20261127.5359 t3:/home/fb31/.t3/runtime/versions/0.1.14-nightly.20261128.5385 t3:/home/fb31/.t3/runtime/versions/0.1.14-nightly.20261128.5399 codex:/home/fb31/.codex/cache/remote_plugin_catalog codex:/home/fb31/.codex/cache/codex_app_directory; do
  k=${item%%:*}; p=${item#*:}
  [ -d "$p" ] || { echo "SKIP absent $p"; continue; }
  sz=$($N du -sm "$p" | cut -f1)
  if check "$p" $k; then
    $N rm -rf -- "$p"; rc=$?; [ -e "$p" ] && st=STILL_PRESENT || st=gone
    echo "DELETED $p ${sz}M rc=$rc $st $(date -u +%T)Z"
  else echo "KEPT (check failed) $p ${sz}M"; fi
done
echo "== remaining t3 versions"; ls -1 ~/.t3/runtime/versions | grep -v '^\.'; echo "== codex cache"; ls -1 ~/.codex/cache
echo "== quota after"; quota -s 2>&1 | sed -n 3p; echo "end $(date -u +%FT%TZ)"
