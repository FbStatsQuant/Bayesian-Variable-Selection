N="nice -n 19 ionice -c3"
cd ~ || exit
echo "== $(hostname) $(date -u +%FT%TZ)"; quota -s | sed -n 4p
echo "== home top-level non-project entries (MB)"
for e in .cache .claude .claude.json .claude-science-scratch .codex .conda .config .copilot .dotnet .gemini .ipython .local .mozilla .nv .t3 .t3-recovery .vscode .vscode-server bin Python; do [ -e "$e" ] && echo "$($N du -sm "$e" 2>/dev/null | cut -f1) $e"; done | sort -rn
echo "== home files: core / tmp"; find ~ -maxdepth 1 -type f \( -name 'core*' -o -name '*.tmp' -o -name 'tmp*' -o -name '*.core' \) -printf '%s %p\n'
echo "== ~/.cache L1"; $N du -sm ~/.cache/* ~/.cache/.[!.]* 2>/dev/null | sort -rn | head -25
echo "== ~/.claude L1 (names + du -s each; no descent)"; ls -1A ~/.claude | while read e; do echo "$($N du -sm ~/.claude/"$e" 2>/dev/null | cut -f1) $e"; done | sort -rn
echo "== ~/.claude-science-scratch L1"; ls -1A ~/.claude-science-scratch 2>/dev/null | head; 
echo "== ~/.claude/remote L1/L2"; ls -la --time-style=+%F_%T ~/.claude/remote 2>/dev/null; for d in ~/.claude/remote/srv/*; do echo "$($N du -sm $d | cut -f1) $(stat -c %y $d | cut -c1-16) $d"; done 2>/dev/null
echo "== ~/.codex L1"; ls -1A ~/.codex | while read e; do echo "$($N du -sm ~/.codex/"$e" 2>/dev/null | cut -f1) $e"; done | sort -rn | head -40
echo "== ~/.t3 L1"; ls -1A ~/.t3 | while read e; do echo "$($N du -sm ~/.t3/"$e" 2>/dev/null | cut -f1) $e"; done | sort -rn
ls -la --time-style=+%F_%T ~/.t3/runtime/versions | grep -v staging; grep -h -o -E "T3_ARCHIVE_VERSION='[^']*'" ~/.t3/ssh-launch/*/run-t3.sh | sort | uniq -c; ls -la --time-style=+%F_%T ~/.t3/ssh-launch/*/run-t3.sh | awk '{print $6,$7}'
echo "== ~/.t3-recovery"; $N du -sm ~/.t3-recovery; ls -la --time-style=+%F_%T ~/.t3-recovery | head
echo "== ~/.t3/caches"; ls -la ~/.t3/caches
echo "== ~/.vscode-server L1 + data L1"; ls -1A ~/.vscode-server | while read e; do echo "$($N du -sm ~/.vscode-server/"$e" 2>/dev/null | cut -f1) $e"; done | sort -rn | head; ls -1A ~/.vscode-server/data | while read e; do echo "$($N du -sm ~/.vscode-server/data/"$e" 2>/dev/null | cut -f1) data/$e"; done | sort -rn
echo "== ~/.config ~/.local L1"; $N du -sm ~/.config/* ~/.local/* ~/.local/share/* 2>/dev/null | sort -rn | head -15
echo "== ~/.conda L1"; $N du -sm ~/.conda/* 2>/dev/null
echo "== ps"; ps -u fb31 -o pid,lstart,args --no-headers | grep -v -E "ps -u|bash -s|sshd|grep|du -sm|ionice|sort|head|sed" | cut -c1-200
