#!/usr/bin/env bash
# test_submit_stub.sh -- submit_fit.sh against a STUB sbatch / quota / squeue (nothing real): the dependency chain, the held island array %8, merge --exclude, per-profile overrides,
# submissions.jsonl, refusal of a second submission and of a missing CONFIRM, DRY=1.
set -uo pipefail
HERE=$(cd "$(dirname "$0")/.." && pwd); . "$HERE/common.sh"
W=$OPSTMP/submittest_$(date -u +%H%M%S%N | cut -c1-9); mkdir -p "$W/bin" "$W/scr" "$W/scratch/runs"; export TMPDIR=$OPSTMP
python3 -I "$HERE/build_tree.py" --out "$W/scr/p1m_s1" --fits-json "$HERE/tests/fits_tiny.json" --eng "$W/eng" --scratch "$W/scratch" --scripts-root "$W/scr" | tail -1
cd "$W/scr/p1m_s1" && mkdir -p bin && echo fakebin > bin/smcbvs4 && printf 'node001\nnode002\n' > gpu_nodes.txt
S=$(sha256sum bin/smcbvs4 | cut -d' ' -f1); sed -i "s/F2SHA=[0-9a-f]\{64\}/F2SHA=$S/" submit_fit.sh
python3 - <<'PY'
import hashlib, os
lines = []
for dp, dn, fns in os.walk("."):
    for fn in fns:
        p = os.path.join(dp, fn); rel = os.path.relpath(p, ".")
        if rel == "SHA256SUMS" or rel.startswith("bin/") or rel == "gpu_nodes.txt": continue
        lines.append("%s  %s\n" % (hashlib.sha256(open(p, "rb").read()).hexdigest(), rel))
open("SHA256SUMS", "w").write("".join(sorted(lines, key=lambda s: s.split("  ", 1)[1])))
PY
cat > "$W/bin/sbatch" <<SB
#!/usr/bin/env bash
echo "sbatch \$*" >> $W/sbatch.log
if [[ "\$*" == *--test-only* ]]; then d=2026-12-05; [[ "\$*" == *"-p long"* ]] && d=2026-12-02; [[ "\$*" == *"-p scavenge"* ]] && d=2026-12-01; echo "sbatch: Job 1 to start at \${d}T10:00:00 using 4 processors on nodes n1 in partition x"; exit 0; fi
n=\$(cat $W/jobid 2>/dev/null || echo 7000); n=\$((n+1)); echo \$n > $W/jobid
if [[ "\$*" == *--parsable* ]]; then echo \$n; else echo "sbatch: Job \$n (stub)"; fi
SB
printf '#!/usr/bin/env bash\necho "nfs1:/export/nots/home"\necho "                 5000M  10240M  10240M            119k       0       0"\n' > "$W/bin/quota"
printf '#!/usr/bin/env bash\nexit 0\n' > "$W/bin/squeue"; chmod +x "$W/bin"/*; export PATH=$W/bin:$PATH
fail=0; chk() { if [ "$2" = 0 ]; then echo "[PASS] $1"; else echo "[FAIL] $1"; fail=$((fail+1)); fi; }
DRY=1 bash submit_fit.sh T_tiny_n50_p200 > "$W/dry.out" 2>&1; chk "DRY=1 runs (test-only per stage, no job)" $?; grep -c "test-only\|Job " "$W/dry.out" | sed 's/^/   stub test-only lines: /'
[[ ! -e $W/scratch/runs/p1m_s1/submissions.jsonl ]]; chk "DRY=1 wrote no submission" $?
rm -f "$W/sbatch.log" "$W/jobid"; CONFIRM=yes bash submit_fit.sh T_tiny_n50_p200 > "$W/real.out" 2>&1; chk "CONFIRM=yes submits the chain" $?
L=$W/sbatch.log
grep -- --parsable "$L" | grep islands | grep -q -- "--hold .*stage_islands.sbatch T_tiny"; chk "island array submitted --hold BEFORE the script name" $?
grep -- --parsable "$L" | grep islands | grep -q -- "--array=1-4%8"; chk "island array 1-Rp%8 (Rp 4 in the tiny fit)" $?
grep -- --parsable "$L" | grep islands | grep -q -- "--dependency=afterok:7003"; chk "islands afterok calibrate (7003)" $?
grep -- --parsable "$L" | grep merge | grep -q -- "--dependency=afterok:7004 .*--exclude=node001,node002"; chk "merge afterok islands, GPU nodes excluded" $?
grep -- --parsable "$L" | grep eval | grep -q -- "--dependency=afterok:7005"; chk "eval afterok merge" $?
grep -- --parsable "$L" | grep setup | grep -q -- "--dependency=afterok:7001"; chk "setup afterok datagen" $?
grep -- --parsable "$L" | grep datagen | grep -q -- "--cpus-per-task=4 --mem=16G --time=00:30:00"; chk "profile overrides applied (tiny profile)" $?
[[ $(wc -l < $W/scratch/runs/p1m_s1/submissions.jsonl) == 6 ]] && grep -q '"stage":"islands".*"held":true' $W/scratch/runs/p1m_s1/submissions.jsonl; chk "submissions.jsonl: 6 lines, islands held:true" $?
CONFIRM=yes bash submit_fit.sh T_tiny_n50_p200 > "$W/again.out" 2>&1; [[ $? != 0 ]] && grep -q "already submitted" "$W/again.out"; chk "a second submit of the same fit is refused" $?
bash submit_fit.sh T_tiny_perm > "$W/noconfirm.out" 2>&1; [[ $? != 0 ]] && grep -q "CONFIRM=yes" "$W/noconfirm.out"; chk "no CONFIRM: refused" $?
printf '#!/usr/bin/env bash\necho "nfs1:/export/nots/home"\necho "                 9936M  10240M  10240M            119k       0       0"\n' > "$W/bin/quota"
CONFIRM=yes bash submit_fit.sh T_tiny_perm > "$W/home.out" 2>&1; [[ $? != 0 ]] && grep -q "REFUSING: home 9936" "$W/home.out"; chk "home above the guard: refused" $?
printf '#!/usr/bin/env bash\necho "nfs1:/export/nots/home"\necho "                 5000M  10240M  10240M            119k       0       0"\n' > "$W/bin/quota"
rm -f "$W/sbatch.log" "$W/jobid"; ONLY=datagen CONFIRM=yes bash submit_fit.sh T_tiny_perm > "$W/only.out" 2>&1; chk "ONLY=datagen submits the datagen job alone" $?
[[ $(grep -c -- --parsable "$W/sbatch.log") == 1 ]] && grep -- --parsable "$W/sbatch.log" | grep -q "stage_datagen"; chk "ONLY=datagen: exactly one sbatch call" $?
ONLY=datagen CONFIRM=yes bash submit_fit.sh T_tiny_perm > "$W/only2.out" 2>&1; [[ $? != 0 ]]; chk "ONLY=datagen twice is refused" $?
CONFIRM=yes bash submit_fit.sh T_tiny_perm > "$W/full0.out" 2>&1; [[ $? != 0 ]] && grep -q "DATA_OK is missing" "$W/full0.out"; chk "full submit without DATA_OK after a datagen-only submit: refused" $?
mkdir -p "$W/scratch/runs/p1m_s1/T_tiny_perm"; date > "$W/scratch/runs/p1m_s1/T_tiny_perm/DATA_OK"; rm -f "$W/sbatch.log"
CONFIRM=yes bash submit_fit.sh T_tiny_perm > "$W/full1.out" 2>&1; chk "full submit with DATA_OK: datagen skipped, chain submitted" $?
[[ $(grep -c -- --parsable "$W/sbatch.log") == 5 ]] && ! grep -- --parsable "$W/sbatch.log" | grep -q stage_datagen; chk "5 sbatch calls, none for datagen" $?
grep -- --parsable "$L" | grep -q -- "-p long"; chk "group T: earliest estimate (long) is chosen, no scavenge" $?
! grep -- --parsable "$L" | grep -q scavenge; chk "no scavenge for group T" $?
rm -f "$W/sbatch.log" "$W/jobid"; CONFIRM=yes bash submit_fit.sh T_tiny_r1 > "$W/r1.out" 2>&1; chk "R1-group fit submits" $?
grep -- --parsable "$W/sbatch.log" | grep -q -- "-p scavenge --requeue"; chk "R1 group: scavenge (earliest, stage <= 1:00) is chosen with --requeue" $?
grep '"partition"' "$W/scratch/runs/p1m_s1/submissions.jsonl" | tail -1 | grep -q '"partition":"scavenge"'; chk "submissions.jsonl records the partition" $?
cat "$L" | cut -c1-250 | head -8; echo "dir $W; failures: $fail"; exit $((fail>0))
