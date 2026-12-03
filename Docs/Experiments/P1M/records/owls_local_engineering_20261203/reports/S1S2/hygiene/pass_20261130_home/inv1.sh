N="nice -n 19 ionice -c3"
echo "== host $(hostname) $(date -u +%FT%TZ)"
echo "== ps"; ps -u fb31 -o pid,ppid,lstart,args --no-headers | grep -v -E "ps -u|grep" | cut -c1-260
echo "== exe/cwd"; for p in $(ps -u fb31 -o pid --no-headers); do e=$(readlink /proc/$p/exe 2>/dev/null); c=$(readlink /proc/$p/cwd 2>/dev/null); case "$e$c" in *.t3*|*.vscode-server*|*.codex*) echo "$p exe=$e cwd=$c";; esac; done
echo "== maps"; for p in $(ps -u fb31 -o pid --no-headers); do grep -h -o -E "/home/fb31/\.(t3|vscode-server|codex)/[^ ]*" /proc/$p/maps 2>/dev/null | sed "s|^|$p |" ; done | awk '{split($2,a,"/"); print $1, a[4]"/"a[5]"/"a[6]"/"a[7]"/"a[8]}' | sort -u | head -40
echo "== t3 top"; $N du -sm ~/.t3/* ~/.t3/.[!.]* 2>/dev/null
echo "== t3 versions"; for v in ~/.t3/runtime/versions/*; do echo "$($N du -sm "$v" | cut -f1)M $(stat -c '%y' "$v" | cut -c1-16) $(basename $v) newest_mtime=$($N find "$v" -maxdepth 3 -printf '%TY-%Tm-%Td_%TH:%TM\n' 2>/dev/null | sort | tail -1)"; done
ls -la ~/.t3/runtime/ 2>&1
echo "== t3 refs"; grep -h -o -E "T3_ARCHIVE_VERSION[^ ;]*|versions/[A-Za-z0-9._-]+" ~/.t3/ssh-launch/*/*.sh 2>/dev/null | sort | uniq -c; ls -la --time-style=+%F_%T ~/.t3/ssh-launch/ 2>&1 | head -20
echo "== vscode top"; $N du -sm ~/.vscode-server/* ~/.vscode-server/.[!.]* ~/.vscode-server/cli/* ~/.vscode-server/cli/servers/* 2>/dev/null
cat ~/.vscode-server/cli/servers/lru.json 2>&1; echo
ls -la --time-style=+%F_%T ~/.vscode-server/cli/ ~/.vscode-server/bin 2>&1 | head -30
echo "== ext"; ls -1 ~/.vscode-server/extensions/; cat ~/.vscode-server/extensions/.obsolete 2>/dev/null; echo
echo "== codex top"; $N du -sm ~/.codex/packages ~/.codex/cache ~/.codex/plugins ~/.codex/db-backups ~/.codex/tmp ~/.codex/.tmp 2>/dev/null
ls -la --time-style=+%F_%T ~/.codex/packages/standalone/ ~/.codex/packages/standalone/releases/ 2>&1; cat ~/.codex/packages/standalone/auto-update-version 2>/dev/null; echo
for d in ~/.codex/packages/standalone/releases/*; do echo "$($N du -sm $d|cut -f1)M $d"; done
ls -1A ~/.codex/packages
echo "== cache"; for d in ~/.codex/cache/*; do echo "$($N du -sm $d|cut -f1)M $(basename $d) mt=$($N find $d -printf '%TY-%Tm-%Td_%TH:%TM\n'|sort|tail -1) at=$($N find $d -printf '%AY-%Am-%Ad_%AH:%AM\n'|sort|tail -1)"; done
