# common.sh -- p1m_s1 ops, runs ON OWLS. Paths follow the REORG layout of 2026-11-25 (LAYOUT.md): the old ~/SMC_Engineering_Department paths no longer exist.
ROOT=/home/fb31/Bayesian-Variable-Selection                 # Owls ROOT; NOTS ROOT = /home/fb31/SMC-BVS
OWLS_ENG=$ROOT/_local/engineering
OPSTMP=${P1M_S1_OPSTMP:-$ROOT/_local/tmp/20261130-p1m-s1-ops}       # TMPDIR of this ops layer (LAYOUT: the only tmp area); watcher files in $OPSTMP/watch
OWLS_LOG=$OWLS_ENG/logs/p1m_s1                                       # deploy.log (tab-separated)
OWLS_REC=$OWLS_ENG/records/p1m_s1                                    # records/p1m_s1/<fit>/ with SHA256SUMS (the lead's / collect's)
NOTS=nots
NOTS_ENG=/home/fb31/SMC-BVS/_local/engineering
NOTS_SCRATCH=/scratch/fb31/SMC-BVS
BATCH=p1m_s1
NOTS_SCR=${P1M_S1_SCRIPTS_ROOT:-$NOTS_ENG/scripts}/$BATCH            # the batch folder on NOTS
RUNS=$NOTS_SCRATCH/runs/$BATCH
F2=e993ece226b355058e26400f05f9faad6daf16ca                          # tag p1m-freeze-F2
F2SHA=da0cf85b5fe014973d15674f0da8e8c12dfdaf465a5e06aa0216b294601f231a
MASTER=$NOTS_ENG/scripts/VN_ID_1                                     # the batch whose bin/ IS the recorded F2 build (COPYBIN source, as gc1m common.sh)
CORE_SRC=$NOTS_ENG/S1S2/deploy/smcbvs_core@7100bb3b                  # frozen v3.1.1 core (+ its compiled cache) of the S1S2 deploy: READ-ONLY source of our copy
S1S2_MANIFEST=$NOTS_ENG/S1S2/deploy/MANIFEST.sha256
HOME_LIMIT_MB=${HOME_LIMIT_MB:-7900}
rs() { nice -n 19 rsync -a --partial --rsync-path="nice -n 19 rsync" -e ssh "$@"; }
home_mb() { ssh $NOTS "quota -s 2>/dev/null | grep -A1 export/nots/home | tail -1 | awk '{v=\$1; if (v ~ /G\$/) {sub(/G/,\"\",v); v*=1024} else sub(/M/,\"\",v); printf \"%d\", v}'"; }
log_deploy() { mkdir -p "$OWLS_LOG"; printf '%s\t%s\t%s\n' "$(date -u +%FT%TZ)" "$1" "$2" >> "$OWLS_LOG/deploy.log"; }
