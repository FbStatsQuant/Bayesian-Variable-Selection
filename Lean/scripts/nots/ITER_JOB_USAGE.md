# Warm iteration job on NOTS (`cor3_iter_job.sh`): usage

Development builds only; CP and FINAL evidence come from the cold stage job. One iter job per pod at a time.

1. **Copy and adapt:** copy `cor3_iter_job.sh`, rename the job (`#SBATCH --job-name=smclean-<pod>-iter`), the queue
   directory (`Q=$SMC_LEAN/<pod>_iter`), the `/tmp` stage name and the overlay path filter (`SmcBvs/Cor3/…`).
2. **Submit (lead only, login node, via the relay `ssh -J owls nots`):** check out the commit in the pod's scratch
   clone first, then `nots_submit.sh /scratch/fb31/smc_lean/<pod>_iter_job.sh <clone> <sha> [idle_seconds]`. It stages
   once (~6 min), builds `SmcBvs` (log `<Q>/out/warm-<job>.log`), then writes `<Q>/READY`.
3. **Request a build:** check out the new commit in the scratch clone on the login node, then write
   `<Q>/req/<name>.req` with the two lines `SHA=<sha>` and `TARGETS=<lake targets>` (empty = `SmcBvs`;
   `CHECK --allow-sorry` runs `check.sh`). Optional `<name>.tar` overlay (written BEFORE the `.req`) for uncommitted
   files. Requests are served in name order, one at a time, incrementally.
4. **Read the result:** `<Q>/out/<name>.log` (ends with error counts per file), exit code in `<Q>/done/<name>.rc`.
5. **Stop:** create `<Q>/STOP`, or let it idle out (default 40 min without a request); walltime 4 h.

Pitfall: write the `.req` from Git Bash (`printf 'SHA=…\nTARGETS=…\n' | ssh -J owls nots 'cat > x.tmp && mv x.tmp x.req'`).
PowerShell pipes add a UTF-8 BOM and CRLF, and its quoting eats `\n` and `$VAR`; a `.req` with a BOM has no `SHA=` line.
