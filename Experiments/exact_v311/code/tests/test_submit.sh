#!/bin/bash
# The cap arithmetic of submit.sh, with made-up sacct, squeue and sbatch.   test_submit.sh WORKDIR
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd); W=$1; rm -rf "$W"; mkdir -p "$W/bin" "$W/root/lists" "$W/bundle"
export ROOT=$W/root BUNDLE=$W/bundle PATH="$W/bin:$PATH" USER=${USER:-nobody}
S="$HERE/../slurm/submit.sh"; failed=0
printf '#!/bin/bash\n[ ! -e "%s/sacct_down" ] || { echo "no connection" >&2; exit 1; }\ncat "%s/sacct.txt"\n' "$W" "$W" > "$W/bin/sacct"
printf '#!/bin/bash\ncat "%s/squeue.txt"\n' "$W" > "$W/bin/squeue"
printf '#!/bin/bash\necho "$@" >> "%s/sbatch.log"\ncat "%s/next_id"\n' "$W" "$W" > "$W/bin/sbatch"
printf '#!/bin/bash\necho "cancelled $*" >> "%s/sbatch.log"\n' "$W" > "$W/bin/scancel"
chmod +x "$W/bin/"*; : > "$W/sacct.txt"; : > "$W/squeue.txt"; : > "$W/sbatch.log"
list() { printf 'task\tarm\tid\ts\tseed\n' > "$ROOT/lists/$1.tsv"; for t in $(seq "$2"); do printf '%d\tmain\tx\t%s\t1\n' "$t" "$1$t" >> "$ROOT/lists/$1.tsv"; done; }
t() {   # t NAME WANTED_EXIT WANTED_TEXT command...
  local name=$1 want=$2 text=$3 out code; shift 3; out=$("$@" 2>&1); code=$?
  if [ "$code" = "$want" ] && grep -qF -- "$text" <<< "$out"; then echo "ok      $name"; else echo "FAILED  $name"; echo "$out" | sed 's/^/          /'; failed=$((failed + 1)); fi
}
mkdir -p "$ROOT/data/x"; touch "$ROOT/data/x/meta.json"
echo "x  code/x" > "$W/bundle/SHA256SUMS"
list a 10; list one 1; list big 141; list fifty 50; echo 101 > "$W/next_id"
t "dry run: 10 tasks x 2 threads x 1 h = 20; 0 + 0 + 5 + 20 = 25" 0 "= 20.000 -> 25.000 <= 100" "$S" fit "$ROOT/lists/a.tsv" 01:00:00 --dry-run
t "the dry run submitted nothing" 0 "0 0" bash -c "echo \$(wc -l < $W/sbatch.log) \$(ls $ROOT | grep -c ledger.tsv)"
t "submission" 0 "submitted job 101" "$S" fit "$ROOT/lists/a.tsv" 01:00:00 --max-running 7
t "the manifest of the scripts is kept" 0 "code/x" bash -c "cat $ROOT/manifests/*"
t "sbatch got the array, its limit, 1 CPU and 3 GB" 0 "--array=1-10%7 --cpus-per-task=1 --mem=3G --time=01:00:00" cat "$W/sbatch.log"
t "unknown to sacct yet: all 10 tasks reserved" 0 "spent 0.000 + reserved 20.000" "$S" status
# 4 finished (2 threads x 1800 s = 1 h each), 1 running, 5 pending
{ for i in 1 2 3; do echo "101_$i|2|1800|COMPLETED"; done; echo "101_4|2|1800|COMPLETED"; echo "101_5|2|900|RUNNING"; echo "101_[6-10%7]|2|0|PENDING"; } > "$W/sacct.txt"
t "4 finished: spent 4, reserved 6 x 2 = 12" 0 "spent 4.000 + reserved 12.000" "$S" status
t "4 + 12 + 5 + 79 = 100 is allowed" 0 "-> 100.000 <= 100" "$S" fit "$ROOT/lists/one.tsv" 39:30:00 --dry-run
t "one second more is refused" 1 "NOT SUBMITTED" "$S" fit "$ROOT/lists/one.tsv" 39:30:01
t "refused: nothing reached sbatch" 0 "1" bash -c "wc -l < $W/sbatch.log"
t "the same list while it is unfinished is refused" 1 "REFUSED this list has no unfinished job" "$S" fit "$ROOT/lists/a.tsv" 00:10:00
head -n 2 "$ROOT/lists/a.tsv" > "$ROOT/lists/copy.tsv"
t "the same fit in another list while it is unfinished is refused" 1 "REFUSED no unit of it" "$S" fit "$ROOT/lists/copy.tsv" 00:10:00
t "10 + 141 tasks > 150" 1 "REFUSED tasks in all: 10 + 141 <= 150" "$S" fit "$ROOT/lists/big.tsv" 00:01:00 --max-running 10
t "6 unfinished + 50 at once > 50" 1 "REFUSED at once: 6 + 50 <= 50" "$S" fit "$ROOT/lists/fifty.tsv" 00:01:00
t "with a limit of 44 it is allowed" 0 "ok      at once: 6 + 44 <= 50" "$S" fit "$ROOT/lists/fifty.tsv" 00:01:00 --max-running 44 --dry-run
seq 551 > "$W/squeue.txt"; t "551 + 50 tasks of the account > 600" 1 "REFUSED tasks of the account in the queue: 551 + 50 <= 600" "$S" fit "$ROOT/lists/fifty.tsv" 00:01:00 --max-running 5; : > "$W/squeue.txt"
{ echo "101_1|2|3600|COMPLETED"; echo "101_[2-4,6-10%7]|2|0|CANCELLED by 123"; echo "101_5|2|3600|CANCELLED by 123"; } > "$W/sacct.txt"
t "cancelled before the start: nothing reserved, spent 4" 0 "spent 4.000 + reserved 0.000" "$S" status
t "then the same list may be sent again" 0 "DRY RUN" "$S" fit "$ROOT/lists/a.tsv" 01:00:00 --dry-run
t "the data job is counted with 4 threads" 0 "1 x 4 threads x 3600 s = 4.000" "$S" data "$ROOT/lists/one.tsv" 01:00:00 --dry-run
t "only tasks of the ledger count: 11 lines for 10 tasks, none reserved" 0 "reserved 0.000" bash -c "echo '101_11|2|0|CANCELLED by 1' >> $W/sacct.txt; $S status"
echo "101_[1-10%7]|0|0|CANCELLED by 123" > "$W/sacct.txt"
for bad in "00:00:00" "00:10:00 --max-running 0" "00:10:00 --max-running 51" "00:10:00 --max-running x"; do t "refused: limit $bad" 2 "" "$S" fit "$ROOT/lists/a.tsv" $bad; done
t "61 seconds count as 2 minutes" 0 "x 120 s" "$S" fit "$ROOT/lists/a.tsv" 00:01:01 --dry-run
{ for i in 1 2 3 4 5 6 7 8 9; do echo "101_$i|2|36|COMPLETED"; done; echo "101_10|2|36|NODE_FAIL"; } > "$W/sacct.txt"
t "1 of 10 tasks failed: more than 5%, refused" 1 "REFUSED technical failures" "$S" fit "$ROOT/lists/one.tsv" 00:01:00
t "  allowed once it is explained" 0 "ok      technical failures" "$S" fit "$ROOT/lists/one.tsv" 00:01:00 --explained "node down" --dry-run
sed -i 's/NODE_FAIL/OUT_OF_MEMORY/' "$W/sacct.txt"; t "a fit killed for memory is no technical failure" 0 "failures: 0 of 10" "$S" status
B="$HERE/../slurm/budget.py"; t "idle: nothing is running" 0 "" python3 "$B" idle --root "$ROOT"
echo "102_1|2|5|RUNNING" >> "$W/sacct.txt"; t "a job of ours that the ledger does not have: refused" 1 "REFUSED every job of the study" "$S" fit "$ROOT/lists/one.tsv" 00:01:00
t "  and not idle" 1 "job 102" python3 "$B" idle --root "$ROOT"; sed -i '$d' "$W/sacct.txt"
mv "$ROOT/ledger.tsv" "$W/away"; t "the ledger is lost: refused" 1 "NOT IN THE LEDGER" "$S" fit "$ROOT/lists/one.tsv" 00:01:00; mv "$W/away" "$ROOT/ledger.tsv"
cp "$W/sbatch.log" "$W/before"; chmod a-w "$ROOT/ledger.tsv"; t "the ledger cannot be written: refused before sbatch" 1 "cannot write the ledger" "$S" fit "$ROOT/lists/one.tsv" 00:01:00; chmod u+w "$ROOT/ledger.tsv"
t "  nothing reached sbatch" 0 "" cmp "$W/before" "$W/sbatch.log"
sed 's/\tx\t/\ty\t/' "$ROOT/lists/one.tsv" > "$ROOT/lists/nodata.tsv"; t "a fit without its data set: refused" 1 "no data yet for y" "$S" fit "$ROOT/lists/nodata.tsv" 00:01:00
sed 's/\tx\t/\tg3_p18_k02\t/' "$ROOT/lists/one.tsv" > "$ROOT/lists/d3.tsv"; echo '{ "exhausted": false }' > "$ROOT/data/search_g3_p18.json"
t "a D3 fit without its data set, search not used up: refused" 1 "no data yet for g3_p18_k02" "$S" fit "$ROOT/lists/d3.tsv" 00:01:00
echo '{ "exhausted": true }' > "$ROOT/data/search_g3_p18.json"; t "  used up: the slot does not exist, allowed" 0 "DRY RUN" "$S" fit "$ROOT/lists/d3.tsv" 00:01:00 --dry-run
touch "$W/sacct_down"; t "sacct fails: refused" 1 "NOT SUBMITTED" "$S" fit "$ROOT/lists/one.tsv" 00:01:00; rm "$W/sacct_down"
truncate -s 5000000000 "$ROOT/filler"; t "output above 5 GB" 1 "REFUSED output" "$S" fit "$ROOT/lists/one.tsv" 00:01:00; rm "$ROOT/filler"
[ "$failed" = 0 ] && echo "all checks passed" || echo "$failed checks FAILED"
[ "$failed" = 0 ]
