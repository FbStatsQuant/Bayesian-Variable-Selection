LEDGER CHECK: 1 FAIL

Checked files: theorem `phase2/round2/MERGED.md`; ledger `git show b30c0bd4:Theory_work/LEDGER.md`; approved `phase1/round2/MERGED.md`.
Script: scratchpad `ledger_check.py` (normalisation: outer pipes stripped, `\|` read as `|`, leading/trailing spaces stripped). `k` = number of failing items among 1–6.

| Item | Check | Result |
|---|---|---|
| 1 | Every assumption tag used exists in the Rows table | PASS |
| 2 | Each assumption text is identical to the ledger's Exact statement | PASS |
| 3 | Every non-removed row naming Theorem 4 is used | PASS |
| 4 | Every such row's status is 'passed' | PASS |
| 5 | No removed row is cited | PASS |
| 6 | Theorem statement section identical to approved phase-1 statement | FAIL |

## Details

### Item 1: PASS
- all 12 tags used (L-11, L-12, L-13, L-14, L-15, L-17, L-22, L-23, L-24, L-25, L-26, L-27) are in the Rows table

### Item 2: PASS
- all 12 texts identical after normalisation

### Item 3: PASS
- rows naming Theorem 4 (not removed): L-11, L-12, L-13, L-14, L-15, L-17, L-22, L-23, L-24, L-25, L-26, L-27
- all used by the theorem file

### Item 4: PASS
- all 12 status cells read 'passed'

### Item 5: PASS
- removed rows L-16, L-18, L-19, L-20, L-21 are not cited

### Item 6: FAIL
- replace: phase-1 lines 3-3 / phase-2 lines 3-3
-   phase-1: Fix a finite data matrix and response with $n\ge3$, a non-constant response and $p\ge1$ retained non-constant predictors. Let $K=\min(p,\lfloor n/2\rfloor)$ and $\Omega=\{S\subseteq[p]:\lvert S\rvert\le K\}$. On $\Omega$ let $m(S)>0$ be the method's marginal likelihood and $\varpi(S)>0$ its normalised size prior (formulas: THM4.md §1.1, unchanged). The exact quantities are
-   phase-2: Fix a finite data matrix and response with $n\ge3$, a non-constant response and $p\ge1$ retained non-constant predictors. Let $K=\min(p,\lfloor n/2\rfloor)$ and $\Omega=\{S\subseteq[p]:\lvert S\rvert\le K\}$. On $\Omega$ let $m(S)>0$ be the method's marginal likelihood and $\varpi(S)>0$ its normalised size prior (formulas: §1.3). The exact quantities are
- replace: phase-1 lines 10-10 / phase-2 lines 10-10
-   phase-1: $M_n$ is the largest factor by which the start law under-weights a model. $\mu(f)$ is the mean of $f$ under $\mu$. Exact draws from $\pi_0$ are made by the backward sampler of Lemma 0 (THM4.md §1.1; the label is kept).
-   phase-2: $M_n$ is the largest factor by which the start law under-weights a model. $\mu(f)$ is the mean of $f$ under $\mu$. Exact draws from $\pi_0$ are made by the backward sampler of Lemma 0 (§1.3).

## Manager note
Item 6 FAIL = exactly the two §1.1 pointer replacements ("THM4.md §1.1" → "§1.3") that Judge4 ruled editorial (phase2/round1/JUDGE_RULINGS.md; confirmed phase2/round2/JUDGE_RULINGS.md). The theorem (§1.2) and all twelve ledger texts are identical. Items 1–5 (ledger) PASS.
