echo "== agent-host log: commits mentioned, last date"; for c in 8a14f0cc 661626d0; do echo "$c: $(grep -c $c ~/.vscode-server/cli/agent-host-stable.log) lines, last: $(grep $c ~/.vscode-server/cli/agent-host-stable.log | tail -1 | cut -c1-140)"; done
grep -v -E "Resolved (quality|server version)" ~/.vscode-server/cli/agent-host-stable.log | tail -12 | cut -c1-200
echo "== head of log"; head -5 ~/.vscode-server/cli/agent-host-stable.log | cut -c1-200
grep -i -E "start|listen|version|pid" ~/.vscode-server/cli/agent-host-stable.log | grep -v Resolved | tail -6 | cut -c1-200
echo "== ssh-launch dir listings (names/mtimes only)"; for d in ~/.t3/ssh-launch/0b17ae89064cdae0 ~/.t3/ssh-launch/d0aed50e30bd557a; do ls -la --time-style=+%F_%T $d | awk '{print $1,$5,$6,$7}'; done
echo "== codex plugins cache tree"; find ~/.codex/plugins/cache -maxdepth 3 -type d -printf '%TY-%Tm-%Td %p\n' | head -30
echo "== codex cache open fds"; for p in $(ps -u fb31 -o pid --no-headers); do ls -l /proc/$p/fd 2>/dev/null | grep -o -E "/home/fb31/\.codex/(cache|plugins)[^ ]*" | sed "s|^|$p |"; done | head
