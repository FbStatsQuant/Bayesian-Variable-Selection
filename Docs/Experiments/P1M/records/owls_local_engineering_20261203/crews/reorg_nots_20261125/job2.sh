#!/bin/bash
# REORG NOTS phase 1, job 2: moves (Opus-NOTS, 2026-11-25). Stops at the first failure.
set -u
R=$HOME/SMC-BVS; OS=/scratch/fb31/SMC_Engineering_Department; NS=/scratch/fb31/SMC-BVS
LOG=$NS/tmp/reorg_20261125/job2.log
say(){ echo "$(date -u +%FT%TZ) $*" | tee -a "$LOG" >/dev/null 2>&1 || echo "$*" >> /tmp/x_never; }
die(){ echo "FAIL $*" >> "${LOG2:-$LOG}"; echo 1 > "${RC:-$NS/tmp/reorg_20261125/job2.rc}"; exit 1; }
mvsafe(){ cp -p -- "$1" "$2" && cmp -s -- "$1" "$2" && rm -f -- "$1" || die "mvsafe $1"; }
# preconditions
[ -e "$R" ] && { echo "R exists" > /tmp/reorg_job2_$$.err; exit 3; }
[ -e "$NS" ] && { echo "NS exists" > /tmp/reorg_job2_$$.err; exit 3; }
[ -d "$OS" ] && [ -d "$HOME/SMC_Engineering_Department" ] || exit 4
# M3 first (so the log dir exists under the new name)
mv -T "$OS" "$NS" || exit 5
RC=$NS/tmp/reorg_20261125/job2.rc; LOG2=$LOG
say "M3 $OS -> $NS"
mkdir -p "$R/_local/theory" "$R/_local/writing" "$R/_local/papers" "$R/_local/tmp" "$R/_wt" || die mkdir
# M1
mv -T "$HOME/SMC_Engineering_Department" "$R/_local/engineering" || die M1; say "M1 done"
E=$R/_local/engineering
[ -L "$E/scratch" ] && rm -f -- "$E/scratch" || die "M2 old scratch link"; say "M2 done"
ln -s "$NS" "$R/scratch" || die M4; say "M4 done"
mv -T "$E/INDEX.md" "$E/INDEX_home_legacy.md" || die M14
# M5/M6 _wt
for pr in "vn_minileg/clone_e993ece2:clone_e993ece2" "code_ws/VN_e993ece2_code:VN_e993ece2_code"; do
  src=$NS/${pr%%:*}; dst=$R/_wt/${pr##*:}
  nice -n 19 ionice -c3 rsync -a "$src/" "$dst/" || die "rsync $src"
  n=$(nice -n 19 ionice -c3 rsync -a -c -n -i --delete "$src/" "$dst/" | wc -l)
  [ "$n" = 0 ] || die "verify $src differs ($n)"
  fs=$(find "$src" | wc -l); fd=$(find "$dst" | wc -l); bs=$(du -sb --apparent-size "$src" | cut -f1); bd=$(du -sb --apparent-size "$dst" | cut -f1)
  say "M5/6 $src -> $dst entries $fs/$fd bytes $bs/$bd checksum-identical"
  rm -rf -- "$src" || die "rm $src"
done
rmdir "$NS/vn_minileg" "$NS/code_ws" || die rmdir_wt
cd "$R/_wt/clone_e993ece2" && git worktree repair "$R/_wt/VN_e993ece2_code" >> "$LOG" 2>&1
say "M6 repair: wt HEAD $(git -C "$R/_wt/VN_e993ece2_code" rev-parse HEAD 2>&1) status_lines $(git -C "$R/_wt/VN_e993ece2_code" status --porcelain 2>&1 | wc -l) list: $(git worktree list 2>&1 | tr '\n' ';')"
ln -sfn "$R/_wt/VN_e993ece2_code" "$E/scripts/VN_ID_1/code" || die M7; say "M7 $(readlink $E/scripts/VN_ID_1/code)"
# M8 theory
mv -T "$HOME/SMC_Theory_Department/W3-AUDIT-C" "$R/_local/theory/W3-AUDIT-C" && rmdir "$HOME/SMC_Theory_Department" || die M8; say "M8 done"
# M9-M11 tombstones (home is purge-free)
T=$R/_local/theory/nots_tombstones; mkdir -p $T/SMC_Theory_Department_W3-AUDIT-C $T/theory_w2 $T/theory_w3
mvsafe /scratch/fb31/SMC_Theory_Department/W3-AUDIT-C/OFFLOADED_theory.txt $T/SMC_Theory_Department_W3-AUDIT-C/OFFLOADED_theory.txt
rmdir /scratch/fb31/SMC_Theory_Department/W3-AUDIT-C /scratch/fb31/SMC_Theory_Department || die rmdir_th
mvsafe /scratch/fb31/theory_w2/OFFLOADED_theory.txt $T/theory_w2/OFFLOADED_theory.txt; rmdir /scratch/fb31/theory_w2 || die rmdir_w2
mvsafe /scratch/fb31/theory_w3/OFFLOADED_theory.txt $T/theory_w3/OFFLOADED_theory.txt; rmdir /scratch/fb31/theory_w3 || die rmdir_w3
RN=$E/records_nots; mkdir -p $RN/tombstones/w3scale $RN/tombstones/home_guard_holdings $RN/relocations_202610 $RN/scratch_root
mvsafe /scratch/fb31/w3scale/OFFLOADED_theory.txt $RN/tombstones/w3scale/OFFLOADED_theory.txt
mkdir -p $NS/archive || die mk_archive
mv -T /scratch/fb31/w3scale/code/v32dev_6866f57 $NS/archive/w3scale_v32dev_6866f57 && rmdir /scratch/fb31/w3scale/code /scratch/fb31/w3scale || die w3scale_code
for f in scr_BVS scr_BVS_Paired scr_Exp_Mixture scr_v3prof scr_archive_staging; do mvsafe /scratch/fb31/${f}_MOVED.md $RN/relocations_202610/${f}_MOVED.md; done
say "M9-M11 done"
# M12 copies (originals stay until the runs_meta unit is desktop-verified)
cp -p $NS/INDEX.md $RN/scratch_root/INDEX_scratch_legacy.md && cp -p $NS/gcd_setup_sha.txt $NS/gcd_setup_verify.txt $NS/gct2_inputs_sha.txt $RN/scratch_root/ || die M12
for d in holding_20261111 holding_20261112; do cp -p $NS/archive/home_guard/$d/OFFLOADED_group2.txt $RN/tombstones/home_guard_holdings/${d}_OFFLOADED_group2.txt || die M12b; done
say "M12 done"
# M13 home guard
G=$E/crews/home_guard
mv -t $G "$HOME/bin/home_guard.sh" "$HOME/bin/home_guard_job.sh" || die M13
python3 -I - "$G" <<'PY' >> "$LOG" 2>&1 || die M13_edit
import sys
g=sys.argv[1]
def rep(f, pairs):
    s=open(f).read()
    for a,b,n in pairs:
        c=s.count(a)
        if c!=n: raise SystemExit(f"{f}: {a!r} count {c} != {n}")
        s=s.replace(a,b)
    open(f,'w').write(s); print("edited",f)
rep(g+'/home_guard.sh',[
 ('/scratch/fb31/SMC_Engineering_Department/archive/home_guard','/scratch/fb31/SMC-BVS/archive/home_guard',2),
 ('LOG="$HOME_DIR/SMC_Engineering_Department/crews/home_guard/home_guard.log"','LOG="$HOME_DIR/SMC-BVS/_local/engineering/crews/home_guard/home_guard.log"',1),
 ])
import re
f=g+'/home_guard.sh'; s=open(f).read()
s,n=re.subn(r'^LOCK="/tmp/home_guard\.\$\(id -u\)\.lock".*$', 'LOCK="$HOME_DIR/SMC-BVS/_local/tmp/home_guard.$(id -u).lock"   # spec: _local/tmp is the only tmp area', s, flags=re.M)
if n!=1: raise SystemExit("LOCK count %d"%n)
open(f,'w').write(s); print("edited LOCK")
rep(g+'/home_guard_job.sh',[
 ('/scratch/fb31/SMC_Engineering_Department/slurm_out','/scratch/fb31/SMC-BVS/slurm_out',4),
 ('$HOME/bin/home_guard.sh','$HOME/SMC-BVS/_local/engineering/crews/home_guard/home_guard.sh',1),
 ('sbatch ~/bin/home_guard_job.sh','sbatch ~/SMC-BVS/_local/engineering/crews/home_guard/home_guard_job.sh',1)])
PY
bash -n $G/home_guard.sh && bash -n $G/home_guard_job.sh || die M13_syntax
say "M13 guard dry-run: $(bash $G/home_guard.sh --dry-run 2>&1 | tail -3 | tr '\n' ';')"
say "M13 guard log tail: $(tail -2 $G/home_guard.log | tr '\n' ';')"
# M15 empty dirs
rmdir $NS/data 2>/dev/null; say "M15 data removed"
# leftovers that still name the old paths
say "REFS: $(grep -rlsE 'SMC_Engineering_Department|SMC_Theory_Department' $HOME/.bashrc $HOME/.bash_profile $HOME/.config $HOME/bin 2>/dev/null | tr '\n' ' ')"
say "OLD: $(ls -d $HOME/SMC_Engineering_Department $HOME/SMC_Theory_Department $OS /scratch/fb31/SMC_Theory_Department /scratch/fb31/theory_w2 /scratch/fb31/theory_w3 /scratch/fb31/w3scale 2>&1 | tr '\n' ';')"
echo 0 > $RC
