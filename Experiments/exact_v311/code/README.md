# Scripts of the exact study

They carry out `../PROTOCOL.md`; section numbers below are from that file. The sampler (tag `method-v3.1.1-listpip`) and the two exact programs are used unchanged and checked by hash in every job.

| File | What it does |
|---|---|
| `design.R` | slots, seeds, coefficients, generator, D3 search (3.1, 4) |
| `common.R` | JSON with 17 digits, hashes, data files, state of a fit on disk |
| `make_lists.R` | job lists for the waves `gate`, `main`, `armT`, `armP` |
| `make_data.R` | writes `X.bin`, `y.bin`, `meta.json`; runs and records the D3 search |
| `exact_cpp.R` | exact answer of the C++ program |
| `exact_ref.py` | `enum`: reference answer, comparison, 80-digit scores. `fits`: scores of the sampler's models |
| `fit_one.R` | one fit in one R process |
| `known_answer.R` | data set with an obvious answer, for the column numbers of both programs |
| `gate_check.R` | technical facts of the gate; it never compares the sampler with the exact answer |
| `project_cost.R` | projection after the gate (3.8, 4) |
| `analysis.R` | verdict, intervals, tables and projection rule as pure functions |
| `summarise.R` | reads the output folder, prints the verdict, writes the tables |
| `count_scores.R` | number of scores computed per fit, `tables/scores_computed.csv`; added after the results were read |
| `deploy.sh` | builds the bundle for NOTS, with `SHA256SUMS` |
| `slurm/submit.sh`, `slurm/budget.py` | the only way to submit: applies the cap of 3.8 first |
| `slurm/*.sbatch`, `slurm/env.sh` | the jobs: `build`, `data`, `ref`, `fit`, `score` |
| `tests/run_tests.sh` | all tests |

## Tests (any machine)

```
tests/run_tests.sh WORKDIR PYTHON      # WORKDIR outside git; PYTHON with numpy, scipy, mpmath; about 3 minutes, at most 3 threads
```

`EXACT_V311_MODE` must be `study` or `test`; there is no default. `test` uses other seeds and other names, so the study's seeds cannot be run by accident. The jobs sent by `submit.sh` use `study`.

## On NOTS

1. Build the bundle from a commit, here: `deploy.sh COMMIT bundle`. Copy it to `$ROOT/bundle`.
2. On the login node:

```
export ROOT=/scratch/$USER/SMC-BVS/runs/exact_v311 EXACT_V311_MODE=study
module purge; module load GCC/14.3.0 R/4.5.2 SciPy-bundle/2025.07
C=$ROOT/bundle/code; S=$C/slurm/submit.sh; L=$ROOT/lists
Rscript $C/make_lists.R --root $ROOT --wave gate
$S build - 00:15:00                      # add --dry-run to any line to see the arithmetic only
$S data  $L/gate.data.tsv 00:20:00
$S ref   $L/gate.ref.tsv  00:40:00       # when data has finished; ref and fit may run together
$S fit   $L/gate.fit.tsv  00:30:00
$S score - 00:10:00                      # when ref and fit have finished
Rscript $C/gate_check.R --root $ROOT
$S status                                # spent and reserved core-hours, state of every job
Rscript $C/project_cost.R --root $ROOT --spent H
```

3. Stop there until the main waves are approved (section 5). After any change of the bundle run the `build` job again first: every other job asks for it. `submit.sh` keeps the manifest of each bundle in `manifests/`; the gate ran before it did so, and its manifest (`deploy.sh 46b4d5cd3 DIR`, file `SHA256SUMS`) was added by hand. Send the `fit` job after `data` has finished, or with `--after`. Then the same with `--wave main`, and `armT` and `armP` if the projection keeps them. `--tasks_ref N` and `--tasks_fit N` change the number of array tasks. Take the time limits from the gate: the cap reserves the full limit of every unfinished task.
4. `Rscript $C/summarise.R --root $ROOT --out $ROOT/tables`. Until every main fit has run and every check has passed, it prints `incomplete` with the reasons and writes no table.

The lists are written once; `make_lists.R` does not overwrite them. `--after JOBID` makes a job wait for the success of another one.

Scratch is purged after 14 days. Copy the whole folder except `bundle/` and `cache/` to a safe place after every wave.

## When something fails

- **The cap is refused with "every job of the study is in the ledger".** The ledger was lost or damaged. Put the copy back, or write the missing lines from `sacct`; never start a new one.
- **More than 5% of the finished tasks failed for technical reasons:** stop (3.8). Once the cause is known, `--explained "the cause"` lets the next submission through and writes the text to `stops.log`.
- **Time limit reached.** A fit that takes long was cut by the limit of the task, not by its own limit of 1 h. Give its rerun a limit above 1 h and few fits in the task: write a list with only the unfinished fits.

- **Resubmitting a list is safe.** Finished work is skipped. A fit without a valid `DONE` file gets one rerun with the same seed; after two attempts it counts as technically missing.
- **Exit code 3** (`INVALID` marker): wrong hash, wrong branch or wrong tier. Stop and find the cause. The marker stays until someone moves that attempt away by hand.
- **Exit code 4** (`ref`, `score`): the exact programs disagree, or a score of the sampler is off. Stop (3.2).
- **A fit that fails by itself** (status other than `completed`, an R error inside `v3_fit`, or a crash of the process after the sampler started) is an outcome and is not run again.
- **Before the verdict, compare every record with status `crashed` or `killed_memory` with the log of its task.** If a first attempt was lost to a node failure and the rerun died before it made its own folder, the crash is written to the first attempt. Such a case is technical and is reported by name.
- **Killed for memory:** the fit job writes the outcome itself. If Slurm killed the whole task (`OUT_OF_MEMORY` in `submit.sh status`) and the attempt has no `extract.json`, record it by hand: the `fit_one.R` command of that fit with `--killed 1 --message "..."`.

## Output folder

`data/<id>/`, `data/search_g3_p<p>.json`, `exact/<id>.{cpp,ref,scores}.json`, `fits/<arm>/<id>/s<s>/attempt_<a>/{start.json,fit.rds,extract.json,DONE}`, `lists/`, `logs/`, `ledger.tsv`, `tables/`. Names: `g3_p18_k01` is design D3, p = 18, slot 1. Nothing of it enters the repository except the summary tables.
