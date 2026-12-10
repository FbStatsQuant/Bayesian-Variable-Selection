# Theorem 5 evidence grid: results report (for sign-off)

Branch `dept/theory-t5-exp`. Analysis run 2026-12-09, locally, with the frozen analyser `code/t5_analyze.R`
(sha256 `b81f150d…`, unmodified since commit 1907b147: the equicorrelated arm is excluded per the owner decision) on
`results/rows` (A + B, sha-verified copies from NOTS) and `results/external_failures.tsv`. Rules are those of
`Theory_work/Dept/t5/phase1/round1/MERGED.md` §5 (origin/dept/theory-t5 d529b1a8). No new runs; no re-analysis
beyond the frozen script. Output tables are in this folder (sha256 at the end).

## 1. Headline (HQ ruling 2026-12-09: the frozen §5.3 rule is primary)

**E1 (main arm): NOT PASSED.** Five of the six main cells pass. **Cell `main_n0200_p10000_snr2` fails, with x = 4 > 1**
(Clopper–Pearson $U_{50}(4) = 0.174 > 0.10$).

- **(a) Where x = 4 comes from.** Under §5.3, a non-delivered attempt is charged $b := 1$ and $\pi_{ub} := 1$, so it
  is an occurrence of every gated event. Three attempts were charged that way: reps **9, 45 and 47**, all killed by
  Slurm at the 72 h wall time, the maximum for our account. The fourth occurrence, **rep 12**, is **one genuine
  miss** among delivered fits: $b = 0.99986$, $\pi_{ub} = 0.291$, 15.9 h.
- **(b) Sensitivity, delivered only: PASS.** This is not the headline. If the timeouts are treated as censored
  instead of charged, then $x = 1$ out of 47, and 33 delivered attempts have $\pi_{ub} \ge 1/4$ (at least 30 needed).
- **(c) Run time in this cell** (wall hours, 47 delivered fits): min 8.7, Q1 17.4, median 35.6, mean 33.3, Q3 43.8,
  max 71.0. Three more fits ran past 72 h and are right-censored.
- **(d) Reading, which is an inference.** We read the failure as a **compute-budget failure** at n = 200, p = 1e4:
  three fits could not finish within 72 h. On top of that is **one genuine miss**, which the gate allows on its own
  ($x \le 1$). The data cannot establish this reading. The true x lies between 1 and 4, and the cell would pass only
  if none of the 3 unfinished fits were an occurrence; their b is unknown. Supporting evidence, not proof: among the
  47 delivered fits, run time and b are unrelated (correlation $r = -0.02$; mean b is 0.095 for the faster half and
  0.100 for the slower half). The unfinished fits cannot be rerun to completion: the engine has no checkpoint/resume,
  a rerun with the same seed repeats the same computation, and 3 d is the maximum wall time on our account. So no
  reruns were made (manager ruling 12-08).

**Disclosure.** On 12-08, at about 08:00, before the timeouts were known (they came at 19:37), two run-log entries
recorded a different primary treatment for the timed-out fits. RUNLOG l.41 reads "Primary analysis = run as it
happened", and RUNLOG l.42 reads "primary analysis stays censored (D11)". A run-log ruling cannot amend the
pre-registered §5.3. §5 was never amended, and the frozen analyser has charged non-delivered attempts since 12-05
(commit 4a1e7e3d, before batch B was submitted). The verdict above follows §5.3 (HQ ruling 2026-12-09).

**Note on D11** (`Docs/HQ/DECISIONS.md`; D11's text is unchanged). D11 was adopted for the New Campaign's
`resource_limit` reruns and sets no T5 pass rule. T5 cited it only as a precedent: on 12-07 for the task-161 OOM
rerun, and on 12-08 for reporting the 3 timed-out fits of `main_n0200_p10000_snr2` as completed/50 with run time
right-censored at > 72 h. T5 gate verdicts follow MERGED.md §5.3, under which those 3 attempts are non-delivered and
charged.

**Dispositions:**
- **N1: NOT PASSED.** One E1 cell fails, and the 3 equi cells were not run.
- **N2: NOT ESTABLISHED.** E2a was not run. E2b (4 PASS, 2 not assessable) is supporting evidence only. The 2
  not-assessable E2b cells are the two n = 200 cells, where fewer than 10 attempts have $\pi_{ub} \ge 1/2$.

## 2. Every pass condition, per cell (primary, §5.3)

E1: $X = 1\{\pi_{ub} \ge 1/4,\ b > 0.45\}$; pass iff $x \le 1$ (i.e. $U_{50}(x) \le 0.10$) **and** at least 30
attempts have $\pi_{ub} \ge 1/4$. E2b: $Y' = 1\{\pi_{ub} \ge 1/2,\ b > 0.05\}$, assessable iff at least 10 attempts
have $\pi_{ub} \ge 1/2$. C0: among attempts with $g \ge \log 1000$, occurrence $1\{b < 0.9\}$; assessable iff at least
10 such delivered attempts. The denominator is 50 for every cell.

| cell | delivered | reruns | #{π_ub ≥ 1/4} (≥ 30?) | E1 x | E1 U50 | E1 | #{π_ub ≥ 1/2} (≥ 10?) | E2b x | E2b | C0 assess n | C0 x | C0 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| main_n0200_p01000_snr2 | 50 | 0 | 36 (yes) | 0 | 0.058 | PASS | 1 (no) | 0 | not assessable | – | – | – |
| main_n0500_p01000_snr2 | 50 | 0 | 46 (yes) | 0 | 0.058 | PASS | 23 (yes) | 0 | PASS | – | – | – |
| main_n1000_p01000_snr2 | 50 | 0 | 50 (yes) | 0 | 0.058 | PASS | 45 (yes) | 0 | PASS | – | – | – |
| **main_n0200_p10000_snr2** | **47** | 1 (OOM) | 36* (yes) | **4*** | **0.174** | **FAIL** | 3* (no) | 3* | not assessable | – | – | – |
| main_n0500_p10000_snr2 | 50 | 0 | 46 (yes) | 0 | 0.058 | PASS | 11 (yes) | 0 | PASS | – | – | – |
| main_n1000_p10000_snr2 | 50 | 0 | 48 (yes) | 0 | 0.058 | PASS | 42 (yes) | 0 | PASS | – | – | – |
| snr1_n0500_p01000_snr1 (control) | 50 | 0 | – | – | – | – | – | – | – | 50 (yes) | 0 | PASS |
| snr1_n0500_p10000_snr1 (control) | 50 | 0 | – | – | – | – | – | – | – | 50 (yes) | 0 | PASS |

\* Includes the 3 charged timeouts. Delivered only: #{π_ub ≥ 1/4} = 33, E1 x = 1, #{π_ub ≥ 1/2} = 0, E2b x = 0.

**Summary by gate:**

| gate | result |
|---|---|
| E1, main arm | NOT PASSED: 5 PASS, 1 FAIL (`main_n0200_p10000_snr2`) |
| E1, equi arm | not run (owner decision 2026-12-06) |
| E2a, equi arm | not run (owner decision 2026-12-06) |
| E2b, main arm | no failure: 4 PASS, 2 not assessable |
| C0, controls | no failure: 2 PASS |

The equicorrelated arm was dropped by the owner, verbatim: "equi arm not run: infeasible under the shipped start law
(probe 3120679: n=200 ≈20 h/fit, n=500 >100 h, n=1000 weeks); method limitation on strongly correlated designs, for
the paper".

Mean b per cell (charged / delivered): `main_n0200_p01000` 0.059 / 0.059; `main_n0500_p01000` 0.0046 / 0.0046;
`main_n1000_p01000` 0.00018 / 0.00018; **`main_n0200_p10000` 0.152 / 0.097**; `main_n0500_p10000` 0.013 / 0.013;
`main_n1000_p10000` 0.014 / 0.014. Full summaries (quantiles, $\{b > t\}$ counts, the first-visit curve, $Q_\beta$)
are in `gates.tsv`.

## 3. Attempts, failures and reruns

- **Grid:** 400 planned attempts in 8 cells: batch A (p = 1e3, 200 attempts) and batch B (p = 1e4, 200 attempts).
  The equi arm's 150 attempts were not run.
- **Delivered:** 397. **Non-delivered:** 3 timeouts, reps 9, 45 and 47 of `main_n0200_p10000_snr2`, charged under
  §5.3.
- **OOM count: 1.** Task 161 (rep 11 of the same cell) was killed by Slurm OUT_OF_MEMORY at 38.7 h under a 12 GB
  Slurm request, with no engine status. It was rerun once with identical inputs and seeds, under the §5.3
  external-failure exception (MERGED.md l.329–331), with a larger Slurm request of 32 GB. The rerun completed in
  58.0 h with checks 0, and it is the delivered fit. Both attempts are listed in `attempts.tsv` and
  `results/external_failures.tsv`. Charging rep 11's original attempt instead gives x = 5 ($U_{50} = 0.199$), still
  FAIL. The rerun is not an occurrence ($b = 0.294$, $\pi_{ub} = 0.168$), so the sensitivity result is unchanged.
- **Timeouts: 3**, reps 9, 45 and 47: 72.0 h each, 2 CPUs, 12G, MaxRSS 3.4–3.5 GB, no engine stage logged. Not rerun,
  because a same-seed rerun repeats the computation and 3 d is the account maximum.
- **Memory settings (`alloc_mem_gb` in `fits.tsv`).** There are two separate memory settings per fit:
  - **The engine's allocation guard input** (`T5_ALLOC_MEM_GB`, passed to `v3_fit(allocation = …)`; operational, not
    statistical). It was 8 GB for every batch-A fit and 16 GB for every batch-B fit, the task-161 rerun included.
    `fits.tsv` records it correctly as `alloc_mem_gb`.
  - **The Slurm memory request.** Batch A asked for 4G. Batch B tasks 151–235 asked for 12G, which covers the whole
    cell `main_n0200_p10000_snr2` (tasks 151–200). Batch B tasks 236–300 and 351–400 asked for 8G: their requests
    were lowered while pending on 12-05 with `scontrol update`, resources only, and tasks 399–400 were submitted at
    8G. The task-161 rerun asked for 32G.

  The guard (16 GB) exceeded the Slurm grant (8 or 12 GB) in batch B, so the guard could not anticipate a Slurm memory
  kill such as task 161's. The tables are unchanged; the analyser reads the field correctly.
- **Engine statuses:** every delivered fit has status `completed`, SMC branch, and a complete visit log. No rescoring
  disagreed with the job-script values. Batch A: 198 agree, and 2 empty-HPM fits had no stored values (rescore
  supplies them). Batch B: 197/197 agree, on 7/7 quantities each.

## 4. Validation of the instrumentation (output neutrality)

| check | result |
|---|---|
| Fixture | PASS on NOTS and on Windows (`logging_validation/fixture_report_*.md`) |
| Neutrality, `main_n200_p1e3` (NOTS) | PASS |
| Neutrality, `snr1_n500_p1e3` (NOTS) | PASS |
| Neutrality, non-SMC branches (Windows) | PASS |
| **Neutrality, p = 1e4, case `main_n200_p1e4_r42` (job 3157634)** | **PASS** |

In the p = 1e4 case, all four pairs (ref vs ref2, ref vs off, ref vs on, off vs on) differ in exactly 2,438 clock
leaves and in no other leaf, out of 2,893,965. The visit log is present and its checks are clean. This case's
logging-on output also reproduces the delivered grid fit for task 192 ($b = 0.0138$).

That case is a **protocol deviation**: it uses the grid seeds of rep 42 (task 192) instead of a development seed
(rep > 50). HQ and BQTF approved it as a hedge. The planned rep-61 case gave no verdict twice:
- job 3111968_3 hit the 24 h commons limit;
- job 3122874 was killed for running out of memory at 61.9 h. The lead had lowered its request from 24 GB to 12 GB,
  which was too little for four concurrent fits.

The three rep-61 outputs that did finish are kept on scratch.

## 5. Engine memory notes (report items; no correctness meaning)

1. **Task 161:** killed for running out of memory under 12 GB, while the sampled MaxRSS was only 3.2 GB. The engine's
   true peak therefore went above 12 GB at least once, in a short spike that accounting sampling missed. The rerun
   sampled 3.44 GB under 32 GB.
2. **Neutrality job 3122874:** four concurrent p = 1e4 fits under 12 GB, killed at MaxRSS 12.58 GB. The cause was the
   lead's 24 → 12 GB reduction on 12-06.
3. **Hedge 3157634:** four concurrent fits under 24 GB, MaxRSS 12.6 GB, completed.
4. **Batch-B rescoring 3171720:** one process, MaxRSS 8.0 GiB on an 8G request. It completed, but with no margin.
   **Any future rescoring requests 12G.**

## 6. Provenance

- **Rows:** the batch-B rows and rescores (993 files) were sha256-verified against the NOTS manifest
  (`results/t5B_nots_manifest.sha256`). Before cleanup, the small non-RDS scratch files were archived as
  `results/nots_scratch_small_nonrds.tgz`, with its manifest.
- **Kept on NOTS until sign-off:** `/scratch/fb31/t5_exp` (12 GB): the fit.rds and visit.rds of all 397 delivered
  fits, and the three rep-61 outputs.
- **Run log:** `RUNLOG.md` has the full chronology, rulings and deviations.

### Output tables

| file | sha256 |
|---|---|
| `attempts.tsv` | `abd50ff8b938e10502049e32d91735c5687c2834f7365f1bc4476e68cca76bdf` |
| `dispositions.tsv` | `9a58fc179be22834e26e05a3e0a60f31c3ad8f42eb6c918d540f1173d03673b3` |
| `fits.tsv` | `d02eedb24d1cd3cac27b546aa25ab26b0ba314dc83543313d67adccdc7de2b2b` |
| `gates.tsv` | `b2eb3849a370483340a2a422325b752362cd1807a4672bc9e777eefbf6e49b56` |
| `../results/external_failures.tsv` | `dacb1bb06749ff6698b78498a5851fb47a3eca1f9940eb3a22302ce736215129` |
