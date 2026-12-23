#!/usr/bin/env bash
# deploy.sh [--dry-run] [--fits all|R1|L|id,id] -- Owls -> NOTS deploy of the p1m_s1 batch tree. NEVER submits, NEVER builds.
#   1. build_tree.py (frozen driver from tag p1m-freeze-F2 + OPS transforms + the data code of ONE commit) into $OPSTMP/tree_<utc>; local SHA256SUMS check
#   2. ONE read-only ssh: home quota, the F2 master binary (sha256 == F2SHA, `version`: git e993ece2, island_isa sapphirerapids, libm pass), the S1S2 core + cache, the GPU node list, batch state
#   3. (not --dry-run) home guard (REFUSES above HOME_LIMIT_MB=7900 unless HOME_GUARD_OVERRIDE=<current MB> on the lead's word) -> rsync the tree (no bin/core) -> sha256sum -c ON NOTS
#      -> COPYBIN: master bin/smcbvs4 -> $SCR/bin (cp -p), sha256 recomputed == F2SHA, sidecar binary.sha256, COPIED_FROM -> `version` check (env.sh sourced) -> core copy + check vs the S1S2 MANIFEST
#      -> gpu_nodes.txt -> SHA256SUMS.deploy -> one line in $OWLS_LOG/deploy.log.  Refuses to overwrite a deployed batch that has submissions (ALLOW_REDEPLOY=1 to add fits / refresh scripts).
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd); . "$HERE/common.sh"
DRY=0; FITS=all
while (($#)); do case $1 in --dry-run) DRY=1; shift;; --fits) FITS=$2; shift 2;; *) echo "unknown arg $1" >&2; exit 64;; esac; done
mkdir -p "$OPSTMP"; export TMPDIR=$OPSTMP
T=$OPSTMP/tree_$(date -u +%Y%m%dT%H%M%SZ)
nice -n 19 python3 -I "$HERE/build_tree.py" --out "$T" --fits "$FITS" --scripts-root "$(dirname "$NOTS_SCR")"
( cd "$T" && sha256sum --quiet -c SHA256SUMS ) && echo "local tree SHA256SUMS ok: $T"
for f in "$T"/stage_*.sbatch "$T"/submit_fit.sh "$T"/fit_ctl.sh "$T"/env.sh "$T"/env_r.sh; do bash -n "$f" || { echo "bash -n FAILED: $f" >&2; exit 66; }; done
echo "== NOTS read-only pre-checks (one ssh)"
ssh $NOTS "set -u; echo UTC \$(date -u +%FT%TZ) host \$(hostname -s)
hm=\$(quota -s 2>/dev/null | grep -A1 export/nots/home | tail -1 | awk '{v=\$1; if (v ~ /G\$/) {sub(/G/,\"\",v); v*=1024} else sub(/M/,\"\",v); printf \"%d\", v}'); echo HOME_MB \$hm guard $HOME_LIMIT_MB
sh=\$(sha256sum $MASTER/bin/smcbvs4 | cut -d' ' -f1); echo MASTER_SHA \$sh; [[ \$sh == $F2SHA ]] && echo MASTER_SHA_OK || echo MASTER_SHA_BAD
v=\$( ( set +u; source $MASTER/env.sh >/dev/null 2>&1; $MASTER/bin/smcbvs4 version 2>&1 ) )
echo VERSION git=\$(echo \"\$v\" | grep -o '\"git_commit\": *\"[^\"]*\"' | head -1 | grep -o '[0-9a-f]\{40\}') isa=\$(echo \"\$v\" | grep -o '\"island_isa\": *\"[^\"]*\"' | head -1 | grep -o '\"[^\"]*\"\$' | tr -d '\"') libm_pass=\$(echo \"\$v\" | grep -c '\"pass\": *true')
echo CORE \$(ls $CORE_SRC/v3.R 2>/dev/null | wc -l) files_manifest=\$(grep -c ' smcbvs_core@7100bb3b/' $S1S2_MANIFEST) cache_READY=\$(ls $CORE_SRC/.cpp_cache/*/READY 2>/dev/null | wc -l)
echo GPU_NODES \$(sinfo -N -h -p commons -o '%N %G' | awk '\$2 ~ /gpu/ {print \$1}' | sort -u | wc -l)
echo BATCH_DIR \$([[ -d $NOTS_SCR ]] && echo EXISTS || echo FRESH) SUBMISSIONS \$([[ -s $RUNS/submissions.jsonl ]] && wc -l < $RUNS/submissions.jsonl || echo 0) SCRATCH_RUNS_DIR \$([[ -d $RUNS ]] && echo EXISTS || echo none)
echo QUEUE \$(squeue -u fb31 -h | wc -l) jobs" | tee "$OPSTMP/precheck.txt"
grep -q MASTER_SHA_OK "$OPSTMP/precheck.txt" || { echo "REFUSING: the master binary is not the recorded F2 build" >&2; exit 67; }
grep -q "VERSION git=$F2 isa=sapphirerapids libm_pass=[1-9]" "$OPSTMP/precheck.txt" || { echo "REFUSING: version check (git/isa/libm) failed" >&2; exit 67; }
HM=$(awk '/^HOME_MB/{print $2}' "$OPSTMP/precheck.txt")
if [[ $DRY == 1 ]]; then
  echo "== DRY RUN: would rsync $T/ -> $NOTS:$NOTS_SCR/, COPYBIN $MASTER/bin -> $NOTS_SCR/bin, copy the core to $NOTS_SCR/core, write gpu_nodes.txt, SHA256SUMS.deploy. NOTS home now ${HM} MB (guard $HOME_LIMIT_MB)."
  [[ $HM -le $HOME_LIMIT_MB ]] || echo "!! a real deploy would be REFUSED: home $HM MB > $HOME_LIMIT_MB (HQ / lead decision needed)"
  exit 0
fi
case $NOTS_SCR in /home/*) HOMEWRITE=1;; *) HOMEWRITE=0;; esac     # scripts on scratch (lead's ruling 11-30): NOTHING is written to NOTS home, so the home guard does not apply
[[ $HOMEWRITE == 0 || $HM -le $HOME_LIMIT_MB || ${HOME_GUARD_OVERRIDE:-} == "$HM" ]] || { echo "REFUSING: NOTS home $HM MB > $HOME_LIMIT_MB (set HOME_GUARD_OVERRIDE=$HM only on the lead's word)" >&2; exit 65; }
if grep -q "SUBMISSIONS [1-9]" "$OPSTMP/precheck.txt" && [[ ${ALLOW_REDEPLOY:-} != 1 ]]; then echo "REFUSING: $BATCH already has submissions (ALLOW_REDEPLOY=1 to refresh scripts)" >&2; exit 65; fi
ssh $NOTS "mkdir -p $NOTS_SCR $RUNS $NOTS_SCRATCH/slurm_out $NOTS_SCRATCH/tmp"
rs --exclude bin --exclude core --exclude gpu_nodes.txt --exclude SHA256SUMS.deploy "$T"/ $NOTS:$NOTS_SCR/
ssh $NOTS "cd $NOTS_SCR && sha256sum --quiet -c SHA256SUMS && echo 'NOTS: tree SHA256SUMS verified'"
ssh $NOTS "set -e; M=$MASTER/bin; [[ \$(sha256sum \$M/smcbvs4 | cut -d' ' -f1) == $F2SHA ]] || { echo 'FATAL: master != F2' >&2; exit 67; }
  mkdir -p $NOTS_SCR/bin; cp -p \$M/smcbvs4 $NOTS_SCR/bin/smcbvs4; cp -p \$M/version.json $NOTS_SCR/bin/version.json; echo VN_ID_1 > $NOTS_SCR/bin/COPIED_FROM
  sha256sum $NOTS_SCR/bin/smcbvs4 > $NOTS_SCR/bin/smcbvs4.sha256; [[ \$(sha256sum $NOTS_SCR/bin/smcbvs4 | cut -d' ' -f1) == $F2SHA ]] && echo 'COPYBIN: bin/smcbvs4 sha256 == F2'
  v=\$( ( set +u; source $NOTS_SCR/env.sh >/dev/null 2>&1; $NOTS_SCR/bin/smcbvs4 version 2>&1 ) ); echo \"\$v\" | grep -q '\"git_commit\": *\"$F2\"' && echo \"\$v\" | grep -q '\"island_isa\": *\"sapphirerapids\"' && echo \"\$v\" | grep -q '\"pass\": *true' && echo 'version: git e993ece2, sapphirerapids, libm pass'
  mkdir -p $NOTS_SCR/core; [[ -d $NOTS_SCR/core/smcbvs_core@7100bb3b ]] || cp -a $CORE_SRC $NOTS_SCR/core/
  grep ' smcbvs_core@7100bb3b/' $S1S2_MANIFEST | sed 's#  smcbvs_core@7100bb3b/#  #' | ( cd $NOTS_SCR/core/smcbvs_core@7100bb3b && sha256sum --quiet -c - ) && echo 'core copy == S1S2 MANIFEST (frozen core files)'
  sinfo -N -h -p commons -o '%N %G' | awk '\$2 ~ /gpu/ {print \$1}' | sort -u > $NOTS_SCR/gpu_nodes.txt; echo \"gpu nodes listed: \$(wc -l < $NOTS_SCR/gpu_nodes.txt)\"
  ( cd $NOTS_SCR && sha256sum bin/smcbvs4 bin/version.json gpu_nodes.txt > SHA256SUMS.deploy && sha256sum --quiet -c SHA256SUMS.deploy && echo 'SHA256SUMS.deploy ok' )
  echo \"home MB after: \$(quota -s 2>/dev/null | grep -A1 export/nots/home | tail -1 | awk '{print \$1}')\""
log_deploy "$BATCH" "tree=$(grep -o '"tree_id": *"[^"]*"' "$T/TREE.json" | cut -d'"' -f4) s1code=$(grep -o '"s1code_commit": *"[^"]*"' "$T/TREE.json" | cut -d'"' -f4) sums=$(sha256sum "$T/SHA256SUMS" | cut -c1-16) bin=$F2SHA home_mb_before=$HM"
echo "deploy done (nothing submitted). Next: DRY=1 bash $NOTS_SCR/submit_fit.sh <run_id> on NOTS; submit only on the lead's GO."
