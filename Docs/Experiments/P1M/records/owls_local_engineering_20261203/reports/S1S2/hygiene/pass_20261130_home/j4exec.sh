set -u
N="nice -n 19 ionice -c3"
echo "== $(hostname) start $(date -u +%FT%TZ)"; echo "quota before: $(quota -s | sed -n 4p | awk '{print $1"/"$2}')"
procref() { # $1 = string; returns 0 if any fb31 process references it
  local s=$1 hit=1
  for pid in $(ps -u fb31 -o pid --no-headers); do
    [ "$pid" = "$$" ] && continue
    { readlink /proc/$pid/exe /proc/$pid/cwd 2>/dev/null; cat /proc/$pid/maps 2>/dev/null; ls -l /proc/$pid/fd 2>/dev/null; tr '\0' ' ' < /proc/$pid/cmdline 2>/dev/null; } | grep -q -F -- "$s" && { echo "  procref: pid $pid -> $s"; hit=0; }
  done; return $hit
}
del() { # $1 = path, $2 = label
  local p=$1; [ -e "$p" ] || { echo "SKIP absent $p"; return; }
  local sz=$($N du -sm "$p" | cut -f1)
  if procref "$p"; then echo "SKIPPED (in use) $p ${sz}M"; return; fi
  $N rm -rf -- "$p"; [ -e "$p" ] && st=STILL_PRESENT || st=gone
  echo "DELETED [$2] $p ${sz}M $st $(date -u +%T)Z"
}
# T3 runtimes
LIVE_LISTEN=$(grep -a -c Listening ~/.t3/ssh-launch/d0aed50e30bd557a/server.log)
echo "live-server Listening count=$LIVE_LISTEN (1 = unchanged 11-24 server)"
for v in 0.1.14-nightly.20261128.5413 0.1.14-nightly.20261130.5465; do
  if grep -l -F "'$v'" ~/.t3/ssh-launch/*/run-t3.sh 2>/dev/null | grep -q .; then echo "SKIPPED (launcher names it) $v"; continue; fi
  if [ "$LIVE_LISTEN" != 1 ]; then echo "SKIPPED (live server restarted; version unknown) $v"; continue; fi
  if procref "$v"; then echo "SKIPPED (process) $v"; continue; fi
  del ~/.t3/runtime/versions/$v t3-runtime
done
echo "launchers now:"; grep -h -o -E "T3_ARCHIVE_VERSION='0\.1\.1[0-9][^']*'" ~/.t3/ssh-launch/*/run-t3.sh | sort | uniq -c
# VS Code old build
if procref 8a14f0cc; then echo "SKIPPED items 3-4: a loginx3 process references 8a14f0cc"; else
  del ~/.vscode-server/cli/servers/Stable-8a14f0cc1b08d531eb83255ea3764ae22aa932b5 vscode-old-build
  del ~/.vscode-server/code-8a14f0cc1b08d531eb83255ea3764ae22aa932b5 vscode-old-cli
fi
for f in ~/.vscode-server/data/CachedExtensionVSIXs/*; do del "$f" vscode-vsix-cache; done
newest=$(ls -1 ~/.vscode-server/data/logs | sort | tail -1); echo "keeping newest vscode log dir $newest"
for d in $(ls -1 ~/.vscode-server/data/logs | sort | head -n -1); do del ~/.vscode-server/data/logs/$d vscode-logs; done
# Codex
del ~/.codex/plugins/cache codex-plugin-cache
for f in ~/.codex/cache/codex_apps_*; do del "$f" codex-cache; done
# Claude old server build
if procref 87375cc7c944eb9d45c8d9267edc70a4b4827961; then echo "SKIPPED claude srv old (process)"; else del ~/.claude/remote/srv/87375cc7c944eb9d45c8d9267edc70a4b4827961 claude-old-build; fi
# ~/.cache/lmod
del ~/.cache/lmod pkg-cache
echo "quota after: $(quota -s | sed -n 4p | awk '{print $1"/"$2}')  end $(date -u +%FT%TZ)"
echo "== remaining biggest"; for d in ~/.vscode-server/extensions/* ~/.t3/runtime/versions/0* ~/.vscode-server/cli/servers/Stable-* ~/.codex/packages ~/.claude/remote/ccd-cli ~/.gemini/bin ~/SMC-BVS; do [ -d "$d" ] && echo "$($N du -sm "$d" | cut -f1) $d"; done | sort -rn | head -8
