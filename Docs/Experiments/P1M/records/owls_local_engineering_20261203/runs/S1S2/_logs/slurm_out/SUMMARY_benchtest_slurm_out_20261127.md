# Benchtest Slurm logs — summary (2026-11-27)

Source: NOTS `/scratch/fb31/SMC-BVS/slurm_out/benchtest/` (39 files, 9.4 MB; all dated 2026-11-26 19:51–20:14). Archive: `benchtest_slurm_out_20261127.tar.gz` (396,885 bytes, 39 entries), sha256 in the `.sha256` file alongside. The archive was verified on NOTS and again on Owls before the NOTS copy was deleted.

## Counts per array (job name) and Slurm job IDs

| Array (method) | Files | Slurm job IDs |
|---|---|---|
| asi | 12 | 2943962–2943967, 2943989–2943994 |
| bas_mc3 | 7 | 2943957–2943958, 2944003–2944006, 2944028 |
| lasso_cv | 6 | 2943953–2943954, 2943995–2943998 |
| scad | 6 | 2943955–2943956, 2943999–2944002 |
| susie | 6 | 2943959–2943960, 2944007–2944010 |
| octave build/check | 1 | 2943922 |
| rlib build | 1 | 2943921 |
| **Total** | **39** | |

Each setting has one `.out` per job. A setting whose first job failed has a second job ID that re-ran it (see the failure list below).

## Non-empty .err files

None. The directory holds only `.out` files (0 `.err` files).

## Lines matching error | killed | oom | timeout

- `benchtest_bas_mc3_S1_07_2944005.out` (job 2944005): `Killed` (the Rscript at `run_one.R`, setting S1_07) and `error: Detected 1 oom_kill event in StepId=2944005.batch`. The rerun for the same setting, job 2944028, finished (`success=FALSE`, runtime 25.7 s).
- `benchtest_octave_2943922.out` (octave check): 3 matches, `error: 'version' undefined near line 1, column 6` and 2 × `error: ignoring const execution_exception while preparing to exit`.
- `benchtest_rlib_2943921.out` (rlib build): 12 matches, all inside compiler command lines or warnings (for example `errors.c`, `cholmod_error.c`, `ARMA_DONT_PRINT_ERRORS redefined`). No runtime error.
- No `timeout` matches in any file.

## Start failures outside the pattern (not matched by the regex, reported for the record)

14 first-attempt jobs died at once with `/usr/bin/time: No such file or directory` (line 17 of the batch script), so the run never started. Each setting then has a second job that did run:

- asi: S1_03, S1_07, S1_11, S1_15, S2_016, S2_076 (6)
- bas_mc3: S2_016, S2_076 (2)
- lasso_cv: S2_016, S2_076 (2)
- scad: S2_016, S2_076 (2)
- susie: S2_016, S2_076 (2)

## Results summary (rep 1 lines)

Every `.out` has one `rep 1: ok` line. Those lines report `success`, `|sel|`, TP/FP/FN and runtime. The results are in the run records, not in this summary. The brief asks only for error matches, so the metric values are not tabulated here.

## Disposition

The archive and summary are on Owls (`_logs/slurm_out/`). The 39 `.out` files and the archive were deleted from NOTS only after `sha256sum -c` passed on Owls.
