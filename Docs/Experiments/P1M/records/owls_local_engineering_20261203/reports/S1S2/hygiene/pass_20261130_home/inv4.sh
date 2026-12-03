L=~/.vscode-server/cli/agent-host-stable.log
for c in 8a14f0cc 661626d0; do echo "$c: last: $(grep -a $c $L | tail -1 | cut -c1-120)"; echo "   first: $(grep -a $c $L | head -1 | cut -c1-120)"; done
grep -a -v -E "Resolved (quality|server version)" $L | tail -8 | cut -c1-200 | sed -E 's/[A-Za-z0-9_-]{32,}/<redacted>/g'
for d in 0b17ae89064cdae0 d0aed50e30bd557a; do echo "== $d server.log (filtered, tokens masked)"; grep -a -i -E "loginx|host|pid|version|0\.1\.1[0-9]|listen|exit|stop|start" ~/.t3/ssh-launch/$d/server.log | tail -6 | cut -c1-220 | sed -E 's/[A-Za-z0-9_-]{24,}/<redacted>/g'; done
