N="nice -n 19 ionice -c3"
echo "== versions all entries"; ls -1A ~/.t3/runtime/versions | awk '{print}' | head -60; echo "count: $(ls -1A ~/.t3/runtime/versions | wc -l)"
$N du -sm ~/.t3/runtime/versions/.[!.]* 2>/dev/null | sort -n | tail -5
echo "== launchers"; for d in ~/.t3/ssh-launch/*/; do for f in $d*; do v=$(grep -h -o -E "T3_ARCHIVE_VERSION='[^']*'" "$f" 2>/dev/null | head -1); [ -n "$v" ] && echo "$(stat -c %y "$f" | cut -c1-16) $f $v"; done; done
echo "== fds into tooling (all fb31 procs, this node)"; for p in $(ps -u fb31 -o pid --no-headers); do ls -l /proc/$p/fd 2>/dev/null | grep -o -E "/home/fb31/\.(t3|vscode-server)/[^ ]*" | sed "s|^|$p |"; done | head
echo "== extensions.json refs"; grep -o -E "pull-request-github-[0-9.]+" ~/.vscode-server/extensions/extensions.json | sort | uniq -c
echo "== PR180 ages"; $N find ~/.vscode-server/extensions/github.vscode-pull-request-github-0.180.0 -printf '%TY-%Tm-%Td %AY-%Am-%Ad\n' | sort | tail -1
echo "== vscode servers ages"; for d in ~/.vscode-server/cli/servers/Stable-*; do echo "$d mt=$($N find $d -printf '%TY-%Tm-%Td_%TH:%TM\n'|sort|tail -1)"; done; ls -la --time-style=+%F_%T ~/.vscode-server/cli/servers/ ~/.vscode-server/cli/servers/.locks 2>&1
tail -c 1500 ~/.vscode-server/cli/agent-host-stable.log | tr -d '\r' | tail -8 | cut -c1-200
echo "== .cli logs mtimes"; ls -la --time-style=+%F_%T ~/.vscode-server/.cli.*.log | awk '{print $6, $7}'
echo "== code-* bins"; ls -la --time-style=+%F_%T ~/.vscode-server/ | grep code-
echo "== codex plugins level1"; $N du -sm ~/.codex/plugins/* 2>/dev/null | sort -n | tail; 
