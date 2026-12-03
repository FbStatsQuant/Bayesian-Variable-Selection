#!/bin/bash
# REORG NOTS phase 1, job 1 (Opus-NOTS, 2026-11-25). Detached. Old paths (before the rename).
set -u
S=/scratch/fb31/SMC_Engineering_Department
W=$S/tmp/reorg_20261125
cd "$S" || { echo 9 > $W/job1.rc; exit 9; }
SAFE='^(runs|archive/home_guard|slurm_out)/[A-Za-z0-9._/+-]+$'
now(){ date -u +%FT%TZ; }
rmf(){ rm -f -- "$1" 2>/dev/null || { chmod u+w -- "$(dirname -- "$1")" && rm -f -- "$1"; }; }
# --- DA+DB: fresh sha == unit sha, then rm
while IFS=$'\t' read -r rel sz sha unit; do
  [[ "$rel" =~ $SAFE && "$rel" != *..* ]] || { printf 'FENCE\t%s\n' "$rel"; continue; }
  p="$S/$rel"
  if [ -L "$p" ] || [ ! -f "$p" ]; then printf 'MISSING\t%s\t%s\n' "$rel" "$sz"; continue; fi
  a=$(stat -c %s -- "$p"); [ "$a" = "$sz" ] || { printf 'SIZE_MISMATCH\t%s\t%s\t%s\n' "$rel" "$sz" "$a"; printf '%s\t%s\n' "$rel" "$a" >> $W/meta_extra.tsv; continue; }
  h=$(nice -n 19 ionice -c3 sha256sum -- "$p" | cut -c1-64)
  [ "$h" = "$sha" ] || { printf 'SHA_MISMATCH\t%s\t%s\t%s\t%s\n' "$rel" "$sz" "$h" "$sha"; printf '%s\t%s\n' "$rel" "$sz" >> $W/meta_extra.tsv; continue; }
  if rmf "$p"; then printf 'DELETED\t%s\t%s\t%s\t%s\t%s\n' "$(now)" "$rel" "$sz" "$h" "$unit"; else printf 'RM_FAIL\t%s\n' "$rel"; fi
done < $W/verify_del.tsv > $W/res_DAB.tsv
echo "DAB done $(now)" >> $W/job1.progress
# --- D1 islands (HQ exception; size check only), D2 CLI builds
for L in islands d2; do
  while IFS=$'\t' read -r rel sz; do
    [[ "$rel" =~ $SAFE && "$rel" != *..* ]] || { printf 'FENCE\t%s\n' "$rel"; continue; }
    b=${rel##*/}
    if [ $L = islands ]; then [[ "$rel" == runs/* && "$b" =~ ^island(_[0-9]+)?(_freeze)?\.bin$ ]] || { printf 'FENCE\t%s\n' "$rel"; continue; }
    else [[ "$rel" == archive/home_guard/holding_* && "$b" == *ccd-cli_* ]] || { printf 'FENCE\t%s\n' "$rel"; continue; }; fi
    p="$S/$rel"
    if [ -L "$p" ] || [ ! -f "$p" ]; then printf 'MISSING\t%s\t%s\n' "$rel" "$sz"; continue; fi
    a=$(stat -c %s -- "$p"); [ "$a" = "$sz" ] || { printf 'SIZE_MISMATCH\t%s\t%s\t%s\n' "$rel" "$sz" "$a"; continue; }
    if rmf "$p"; then printf 'DELETED\t%s\t%s\t%s\t-\t%s\n' "$(now)" "$rel" "$sz" "$L"; else printf 'RM_FAIL\t%s\n' "$rel"; fi
  done < $W/$L.tsv > $W/res_$L.tsv
  echo "$L done $(now)" >> $W/job1.progress
done
# --- runs_meta unit: member sha manifest + tar (relative to $S)
cat $W/meta.tsv $W/meta_extra.tsv 2>/dev/null | cut -f1 | sort -u > $W/meta.list
nice -n 19 ionice -c3 xargs -a $W/meta.list -d '\n' sha256sum -- > $W/MANIFEST.sha256 2> $W/manifest.err
nice -n 19 ionice -c3 tar -cf $W/runs_meta.tar -T $W/meta.list 2> $W/tar.err
( cd /scratch/fb31/w3scale/code && find v32dev_6866f57 -type f | sort | xargs -d '\n' sha256sum -- ) > $W/w3scale_SHA256SUMS
( cd $W && sha256sum runs_meta.tar MANIFEST.sha256 > runs_meta_SHA256SUMS )
echo "meta done $(now)" >> $W/job1.progress
echo 0 > $W/job1.rc
