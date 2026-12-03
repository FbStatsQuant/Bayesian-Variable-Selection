N="nice -n 19 ionice -c3"
echo "== launcher map"; for f in ~/.t3/ssh-launch/{0b17ae89064cdae0,d0aed50e30bd557a}/run-t3.sh; do echo "$f $(grep -o -E "T3_ARCHIVE_VERSION='[^']*'" $f | head -1)"; done
for d in 0b17ae89064cdae0 d0aed50e30bd557a; do f=~/.t3/ssh-launch/$d/server.log; echo "$d log mtime=$(stat -c %y $f | cut -c1-19) size=$(stat -c %s $f) Listening=$(grep -a -c Listening $f) AlreadyRunning=$(grep -a -c ServerAlreadyRunning $f) versions=$(grep -a -o -E 'versions/0\.1\.[0-9]+-nightly\.[0-9]+\.[0-9]+' $f | sort -u | tr '\n' ' ')"; grep -a -n -E "Listening|Removed unused" $f | tail -3 | cut -c1-120; done
echo "== t3 sizes"; for v in 5413 5465 5479 5492 5209; do d=$(ls -d ~/.t3/runtime/versions/*.$v); echo "$($N du -sm $d | cut -f1) $d"; done
echo "== claude remote (whole-folder du)"; for e in ccd-cli plugins run session-folders srv; do echo "$($N du -sm ~/.claude/remote/$e | cut -f1) remote/$e"; done
ls -la --time-style=+%F_%T ~/.claude/remote/ccd-cli
echo "== claude other whole-folder du"; for e in projects sessions session-env file-history backups cache shell-snapshots ide plugins skills; do echo "$($N du -sm ~/.claude/$e 2>/dev/null | cut -f1) $e"; done
echo "== vscode CachedExtensionVSIXs"; ls -la --time-style=+%F ~/.vscode-server/data/CachedExtensionVSIXs | awk '{print $5, $6, $7}' | head -30
echo "== vscode data/logs L1"; ls -1 ~/.vscode-server/data/logs | head; ls -1 ~/.vscode-server/data/logs | wc -l
echo "== gemini L1 (names, du)"; ls -1A ~/.gemini | while read e; do echo "$($N du -sm ~/.gemini/"$e" | cut -f1) $e"; done | sort -rn | head
echo "== fds/maps of live procs into candidate trees"; for p in $(ps -u fb31 -o pid --no-headers); do for x in /proc/$p/maps; do grep -o -E "/home/fb31/\.(claude/remote|vscode-server|codex/plugins|codex/cache|t3/runtime)[^ ]*" $x 2>/dev/null | awk -v p=$p '{print p, $0}'; done; ls -l /proc/$p/fd 2>/dev/null | grep -o -E "/home/fb31/\.(claude/remote|vscode-server|codex/plugins|codex/cache|t3/runtime)[^ ]*" | awk -v p=$p '{print p, $0}'; done | sort -u | cut -c1-160 | head -20
quota -s | sed -n 4p
