#!/usr/bin/env bash
# watch.sh start|stop|status|restart|log -- run the p1m_s1 watcher (watch.py) on OWLS. Never cron. One copy only (flock on watch.pid).
#   start  : systemd-run --user --unit=p1m-s1-watch (nice 19, Restart=on-failure: a crash is restarted after 60 s; a reboot of Owls is NOT survived: restart by hand).
#            Falls back to `nohup setsid` if systemd-run --user is unavailable.
#   stop   : systemctl --user stop (SIGTERM: finishes the cycle, exits 0), else kills the pid in watch.pid.
# Env: P1M_S1_WDIR (default <ROOT>/_local/tmp/20261130-p1m-s1-ops/watch), INTERVAL (300).
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
W=${P1M_S1_WDIR:-/home/fb31/Bayesian-Variable-Selection/_local/tmp/20261130-p1m-s1-ops/watch}
UNIT=p1m-s1-watch; INTERVAL=${INTERVAL:-300}
mkdir -p "$W"
cmd=${1:-status}
case $cmd in
  start)
    if systemctl --user is-active --quiet $UNIT 2>/dev/null; then echo "already running ($UNIT)"; exit 0; fi
    if systemd-run --user --unit=$UNIT --collect --description="p1m_s1 watcher" -p Nice=19 -p Restart=on-failure -p RestartSec=60 \
         -p StandardOutput=append:"$W/unit.out" -p StandardError=append:"$W/unit.err" \
         python3 -I "$HERE/watch.py" --interval "$INTERVAL" --wdir "$W" 2>/dev/null; then echo "started under systemd --user: $UNIT (log $W/watch.log)"
    else
      nohup setsid nice -n 19 python3 -I "$HERE/watch.py" --interval "$INTERVAL" --wdir "$W" >> "$W/unit.out" 2>> "$W/unit.err" < /dev/null &
      echo "started with nohup, pid $! (pid file $W/watch.pid)"
    fi;;
  stop)
    if systemctl --user is-active --quiet $UNIT 2>/dev/null; then systemctl --user stop $UNIT && echo "stopped $UNIT"
    elif [[ -s $W/watch.pid ]] && kill -0 "$(cat "$W/watch.pid")" 2>/dev/null; then kill "$(cat "$W/watch.pid")" && echo "sent SIGTERM to $(cat "$W/watch.pid")"
    else echo "not running"; fi;;
  status)
    systemctl --user is-active $UNIT 2>/dev/null || true
    [[ -s $W/watch.pid ]] && echo "pid file: $(cat "$W/watch.pid") ($(kill -0 "$(cat "$W/watch.pid")" 2>/dev/null && echo alive || echo dead))"
    tail -3 "$W/watch.log" 2>/dev/null || true; [[ -s $W/ALERT ]] && { echo "--- ALERT file:"; tail -5 "$W/ALERT"; } || true;;
  restart) "$0" stop || true; sleep 3; "$0" start;;
  log) tail -${2:-30} "$W/watch.log";;
  *) echo "usage: watch.sh start|stop|status|restart|log" >&2; exit 64;;
esac
