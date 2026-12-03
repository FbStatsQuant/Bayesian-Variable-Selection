#!/bin/bash
# REORG NOTS job 3 (DC): fresh re-hash of the runs_meta + w3scale_code members, delete the OK ones, prune empty dirs.
set -u
S=/scratch/fb31/SMC-BVS; W=$S/tmp/reorg_20261125; O=$HOME/SMC-BVS/_local/tmp/reorg_dc; mkdir -p $O
cd $S || exit 9
nice -n 19 ionice -c2 -n7 sha256sum -c $W/MANIFEST.sha256 > $O/dc_check.txt 2>&1
( cd $S/archive && sed 's#  v32dev_6866f57/#  w3scale_v32dev_6866f57/#' $W/w3scale_SHA256SUMS | nice -n 19 sha256sum -c ) > $O/w3_check.txt 2>&1
FENCE='^(runs/|slurm_out/|archive/home_guard/holding_2026111[12]/OFFLOADED_group2\.txt$|INDEX\.md$|gcd_setup_sha\.txt$|gcd_setup_verify\.txt$|gct2_inputs_sha\.txt$)'
grep ': OK$' $O/dc_check.txt | sed 's/: OK$//' | grep -E "$FENCE" | grep -v '\.\.' > $O/dc_ok.list
grep -v ': OK$' $O/dc_check.txt > $O/dc_notok.txt
n_ok=$(wc -l < $O/dc_ok.list); n_all=$(wc -l < $W/MANIFEST.sha256)
xargs -a $O/dc_ok.list -d '\n' rm -f -- 2> $O/dc_rm.err
n_left=0; while IFS= read -r f; do [ -e "$S/$f" ] && n_left=$((n_left+1)); done < $O/dc_ok.list
w3ok=$(grep -c ': OK$' $O/w3_check.txt); w3all=$(wc -l < $W/w3scale_SHA256SUMS)
[ "$w3ok" = "$w3all" ] && rm -rf -- $S/archive/w3scale_v32dev_6866f57
find $S/runs $S/archive $S/slurm_out -depth -mindepth 1 -type d -empty -delete
echo "DC manifest=$n_all ok=$n_ok notok=$(wc -l < $O/dc_notok.txt) left_after_rm=$n_left w3=$w3ok/$w3all" > $O/dc_summary.txt
echo 0 > $O/job3.rc
