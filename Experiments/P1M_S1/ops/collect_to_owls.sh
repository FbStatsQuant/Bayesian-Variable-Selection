#!/usr/bin/env bash
# collect_to_owls.sh <run_id> -- ONE ssh stream: run collect_fit.py on NOTS (cost, blocks, readout, result/), list the SMALL files of the fit (sidecars *.json, jsonl, logs, txt, md; < 20 MB; no *.bin),
# rsync them (nice 19) to Owls records/p1m_s1/<run_id>/ with SHA256SUMS (ONE at the unit root), verify. The big .bin files stay on NOTS scratch (BIGFILES.txt lists size + sidecar content hash).
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd); . "$HERE/common.sh"
RID=${1:?run_id}; SC=/scratch/fb31/SMC-BVS; RUN=$SC/runs/p1m_s1/$RID; DEST=$OWLS_REC/$RID
REL=$(python3 -I -c "import json,sys; f=json.load(open(sys.argv[1]))[\"fits\"].get(sys.argv[2],{}); print(f.get(\"released\") or \"\")" "$OPSTMP/watch/state.json" "$RID" 2>/dev/null || true)   # the T-gate release time (watcher)
[ -n "${REL_OVERRIDE:-}" ] && REL=$REL_OVERRIDE   # a manual release by the lead's ruling (shuffled 1M fit)
ssh $NOTS "nice -n 19 ionice -c3 python3 - $RID ${REL:+--release-utc $REL}" < "$HERE/collect_fit.py" | tee "$OPSTMP/collect_$RID.txt" | tail -25 | cut -c1-400
ssh $NOTS "set -e; cd $RUN; for f in starts ends exits submissions; do grep -h \"$RID\" $SC/runs/p1m_s1/\$f.jsonl > collect/batch_\$f.jsonl || true; done
  { for b in *.bin rescore/*/*.bin; do [ -f \"\$b\" ] && printf '%s\t%s\t%s\n' \"\$(stat -c %s \$b)\" \"\$b\" \"\$(python3 -I -c \"import json,sys;j=json.load(open(sys.argv[1]+'.json'));print(j.get('content_sha256') or (j.get('outputs') or {}) or '-')\" \$b 2>/dev/null | cut -c1-120)\"; done; } > collect/BIGFILES.txt || true
  find . -type f \( -name '*.json' -o -name '*.jsonl' -o -name '*.log' -o -name '*.txt' -o -name '*.md' -o -name DATA_OK -o -name '*.sh' \) -size -20M | sed 's#^\./##' | sort > collect/SMALLFILES.list; wc -l < collect/SMALLFILES.list"
mkdir -p "$DEST"
ssh $NOTS "cat $RUN/collect/SMALLFILES.list" > "$OPSTMP/smallfiles_$RID.list"
rs --files-from="$OPSTMP/smallfiles_$RID.list" $NOTS:$RUN/ "$DEST"/
( cd "$DEST" && find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs -d '\n' sha256sum > SHA256SUMS && sha256sum --quiet -c SHA256SUMS && echo "records: $(wc -l < SHA256SUMS) files verified in $DEST" )
