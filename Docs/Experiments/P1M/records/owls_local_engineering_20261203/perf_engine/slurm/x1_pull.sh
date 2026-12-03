#!/usr/bin/env bash
# x1_pull.sh -- run on OWLS. Pull one SMC-PERF arm from NOTS scratch with sha256 verification (one ssh stream, nice 19).
#   x1_pull.sh --arm X1|ASI_fresh|X4 [--go]     (default: list only)
# 1) ssh nots: writes <root>/MANIFEST_<stamp>.sha256 (records/ + logs/) and prints it; 2) rsync records/ logs/ and the manifest to
# _local/engineering/perf_runs/<arm>/; 3) sha256sum -c on Owls. NOTS scratch is never deleted.
set -euo pipefail
arm=""; go=0
while (($#)); do case "$1" in --arm) arm="$2"; shift 2;; --go) go=1; shift;; *) echo "unknown arg $1" >&2; exit 64;; esac; done
[[ "$arm" =~ ^(X1|ASI_fresh|X4)$ ]] || { echo "usage: --arm X1|ASI_fresh|X4 [--go]" >&2; exit 64; }
R=/scratch/fb31/SMC-BVS/perf/$arm; L=/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_runs/$arm; stamp=$(date -u +%Y%m%dT%H%M%SZ)
ssh nots "find $R/records -type f | wc -l; ls $R/records"
(( go )) || { echo "(list only; --go pulls)"; exit 0; }
mkdir -p "$L"
ssh nots "cd $R && find records logs -type f -print0 | sort -z | xargs -0 nice -n 19 sha256sum > MANIFEST_$stamp.sha256; wc -l MANIFEST_$stamp.sha256"
nice -n 19 rsync -a --exclude 'MANIFEST_*' nots:$R/records nots:$R/logs "$L/"
nice -n 19 rsync -a nots:$R/MANIFEST_$stamp.sha256 "$L/"
( cd "$L" && sha256sum --quiet -c MANIFEST_$stamp.sha256 && echo "sha256 verified on Owls: $(wc -l < MANIFEST_$stamp.sha256) files ($L/MANIFEST_$stamp.sha256)" )
