#!/usr/bin/env bash
# x4_poll.sh -- OWLS. Foreground poll for SMC-PERF events; run it as a background command (run_in_background) so that its exit re-invokes the agent.
#   x4_poll.sh [--interval SEC (default 1500)] [--once]
# One ssh per cycle to NOTS (nice 19): lists record jsons (+ which are status ok), squeue counts and sacct billing since 2026-11-27.
# Events (poll/targets.tsv: name <tab> records root under /scratch/fb31/SMC-BVS/perf <tab> tasks tsv (setting_id, rep)): fires when every (setting, rep) of the task list has a json.
# Fired events are remembered in poll/fired.txt; the script prints "EVENT <name>" lines and exits 0 as soon as one or more NEW events fire,
# or prints "COSTGUARD <arm> billed=<h> stop=<h>" (exit 3) when an arm exceeds its stop line (poll/guards.tsv: arm, jobname regex, stop CPU-h).
# Quiet cycles append one line to poll/poll.log.
E=/home/fb31/Bayesian-Variable-Selection/_local/engineering/perf_engine/slurm; P=$E/poll; interval=1500; once=0
while (($#)); do case "$1" in --interval) interval=$2; shift 2;; --once) once=1; shift;; *) echo "unknown $1" >&2; exit 64;; esac; done
touch $P/fired.txt
while :; do
  ts=$(date -u +%FT%TZ)
  nice -n 19 ssh -o ConnectTimeout=30 nots 'cd /scratch/fb31/SMC-BVS/perf && { echo "#FILES"; find X1/records ASI_fresh/records X4/records -name "rep_*.json" -printf "%p\n" 2>/dev/null | sort; echo "#OK"; find X1/records ASI_fresh/records X4/records -name "rep_*.json" 2>/dev/null | xargs -r grep -l -E "^ {2}\"status\": \"ok\"" ; echo "#SQUEUE"; squeue -u fb31 -h -r -o "%j %T" | grep -E "^(x1|asifresh|x4)" | sort | uniq -c; echo "#SACCT"; sacct -X -n -P -u fb31 -S 2026-11-27 --format=JobName,CPUTimeRAW,State | grep -E "^(x1|asifresh|x4)"; }' > $P/listing.raw 2> $P/ssh.err || { echo "$ts ssh failed: $(head -c 200 $P/ssh.err)" >> $P/poll.log; sleep 120; continue; }
  awk '/^#/{sec=$0; next} sec=="#FILES"{print > "'$P'/files.txt"} sec=="#OK"{print > "'$P'/ok.txt"} sec=="#SQUEUE"{print > "'$P'/squeue.txt"} sec=="#SACCT"{print > "'$P'/sacct.txt"}' $P/listing.raw
  new=0
  while IFS=$'\t' read -r name root tasks method; do method=${method:-smcbvs}
    [[ -z "$name" || "$name" == \#* ]] && continue; grep -qx "$name" $P/fired.txt && continue
    r=$(awk -F'\t' -v root="$root" -v m="$method" 'FNR==NR{have[$0]=1; next} FNR>1{ f=sprintf("%s/%s/%s/rep_%03d.json", root, m, $2, $3); n++; if (f in have) h++ } END{print (n>0 && h==n) ? "DONE " n : "NO " h+0 "/" n}' $P/files.txt $E/$tasks)
    if [[ "$r" == DONE* ]]; then echo "$name" >> $P/fired.txt; echo "EVENT $name complete ($r)"; new=1; fi
  done < $P/targets.tsv
  # cost guard: billed CPU-h (sacct CPUTimeRAW) per arm
  while IFS=$'\t' read -r arm rx stop; do [[ -z "$arm" || "$arm" == \#* ]] && continue
    b=$(awk -F'|' -v rx="$rx" '$1 ~ rx { s += $2 } END { printf "%.1f", s/3600 }' $P/sacct.txt)
    echo "$ts $arm billed=$b stop=$stop" >> $P/poll.log
    if awk -v b="$b" -v s="$stop" 'BEGIN{exit !(b+0 > s+0)}'; then echo "COSTGUARD $arm billed=$b stop=$stop"; exit 3; fi
  done < $P/guards.tsv
  (( new )) && exit 0
  echo "$ts quiet: $(tr '\n' ';' < $P/squeue.txt | sed 's/  */ /g')" >> $P/poll.log
  (( once )) && exit 0
  sleep $interval
done
