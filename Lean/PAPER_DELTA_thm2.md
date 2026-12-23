# PAPER_DELTA (Theorem 2) — where the Lean proof differs from `THM2.md`

Same conventions as `PAPER_DELTA.md` (Theorem 1); kept separate so the branches merge without conflicts.
Source: **T2** = `Theory_work/Dept/t2/THM2.md` (§1–§2 signed text, §3–§4 proof). Lean paths relative to `Lean/`.
None of the entries changes a signed constant, index, quantifier order or hypothesis (HQ's condition at CP1).

| # | Kind | T2 | Lean | What changed | Why | Proposed paper action |
|---|---|---|---|---|---|---|
| D-S1 | definition | §1, `P*`, `E*` under the truth | `ThmS/Statement.lean`, `OuterExpLE`; `P n` outer measure | `P*` = outer probability, `E*` = outer expectation (a measurable majorant with the bound) | Failure events and the loss need not be measurable a priori; matches D-S1 at CP1 | None (the `*` already signals outer) |
| D-S2 | definition | §1, "HPM (any tie rule)" | `cor_fixed_effects`, `thm_th_select` item 4 | The HPM bound holds for **every** tie rule `hpm` | Makes "any" a universal quantifier | None |
| R1 | constant | Lemma B.4 energy bound `M_E = 2s²κ̄/φ²` | `ThmS/Design.lean` (Thm 1 event `E₀`, `BR_E`) | `M_E = 2κ̄` from Theorem 1's existing design event | Reuse; sharper constant | Optional: cite Theorem 1's event |
| R2 | gap | Lemma C.2 scale event by Chebyshev | `ThmS/FD/SizeScale.lean` | Exponential tails: thresholds `t = N/100` for ‖e_c‖², `x₀ = N/(256(M+1))` for μᵀε, then `e^{−x} ≤ 1/x` | Route choice R2 approved at CP1 (DECISIONS T2-3) | Optional: either route |
| R3 | gap | Cauchy interlacing (C.5, C.8(a)) | `ThmS/FD/Super.lean`, `Under.lean` | Rank-one determinant updates; C.8(a) by the Rayleigh bound on `S₀ ∪ J′(S)` | Avoids interlacing (not in Mathlib) | None |
| R4 | constant | Lemma A.5(d) cutoff `m♯` | `ThmS/FD/Frame.lean`, `msharp` | Theorem 1's cutoff `mcut` (t = 0); δ_n by its p-free bound | Reuse | None |
| G-C1 | gap | Lemma C.1(a) via Laurent–Massart | `ThmS/FD/Chi.lean`, `chi_upper` | One Chernoff bound at u = 1/3 (covers rank 0); `2d + 3x` via log 3 ≤ 4/3 | No exact-rank argument needed | None |
| G-C2 | gap | Lemma C.2 (C.4) window by Taylor | `ThmS/FD/SizeDen.lean` | Elementary bounds `log v ≤ v − 1`: F ≥ −1 on [1, 1+n^{−1/2}], F ≥ −2 on [1−n^{−1/2}, 1] (T2's F ≥ −3 kept) | Simpler, explicit | None |
| K-C9 | constant | Lemma C.9 counting, `2^{s₀} − 1` models per fibre | `ThmS/FD/UnderMass.lean`, `u_fibre_card` | Bound `2^{s₀}` used | Simpler count; the stated bound still holds | None |
| K-FD | constant | Theorem FD constants | `ThmS/FD/Main.lean`, `Threshold.lean` | `C = |C_T| + 5 + KH(·)`; log tail via `log n ≤ j n^{1/j}` (constant `j₀^{j₀/2}`); n₀ conditions eventually via `(log n)^k/(n−1) → 0` | Existence constants only | None |

## Log of additions
- 2026-12-22 — File pointers: `ThmS/FD/SizeScale.lean` and `SizeDen.lean` (rows R2, G-C2) were deleted in the shortening of 2026-12-09;
  the rows are kept as history. `msharp` (row R4) is now in `ThmS/FD/Defs.lean`. `chi_upper` (row G-C1) is now
  a private lemma of `Frame/Noise.lean`.
- 2026-12-07 — File started at CP3 (all rows from `DECISIONS.md` T2-1 … T2-10).
