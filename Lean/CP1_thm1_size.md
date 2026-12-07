# Checkpoint 1, THM1_SIZE: Theorem 1 at the signed statement (size clause)

Task THM1_SIZE (owner order 2026-12-07; `Lean/tasks/THM1_SIZE/BRIEF.md`). Lead: Opus 5.5 (Claude Personal, high).
Branch `lean/thm1`, baseline `721cbf6f` (tag `lean-thm1-v1-presize`, snapshot `Lean/archive/thm1-v1-presize/`).

Signed source: `Theory_work/Dept/t1/THM1.md` on `main` (SIGNED 2026-12-06 by HQ under owner delegation), §1.2 for the
statement, §1.1 for the setting, §1.5 notes 1–3, Part I for the Lean delta L-Δ1 … L-Δ10. Everything in `CP1.md` and
`CP1_v1.1.md` stands (model, posterior, assumptions A1–A6, `d_H`, `ε_n`, exceptional data, outer measure); this file
covers only what the size clause changes.

## 0. The Lean statements

`SmcBvs/ThmD/Proof.lean`:

```lean
theorem thm_th_dist (s : ℕ) (A cψ κbar : ℝ) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 < κbar) :
    ∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L →
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
        GaussianLinearModel tr P → Sparsity tr s → Dimension tr A → SubGaussian tr L →
        NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
          P n {D | Exceptional D ∨
              (n : ℝ) ^ (-(cH * M)) < postProb D (fun S θ v => epsN M n < dH tr n D S θ v ∨
                ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M)))

theorem thm_th_dist_window (s : ℕ) (A cψ κbar : ℝ) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 < κbar) :
    ∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L →
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧ ∃ N : ℝ → ℕ,
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
        GaussianLinearModel tr P → Sparsity tr s → Dimension tr A →
        (hL2 : ∀ n j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) →
        (hvar : ∀ n j, 0 < tr.var n j) → BoundedSNR tr κbar →
        ∀ M : ℝ, M0 ≤ M → ∀ n : ℕ, N M ≤ n →
          SubGaussianAt tr L (Cq s A * M + 1) n → NoNearCollinearityAt tr cψ (Cq s A * M + 1) n →
          P n {D | Exceptional D ∨
              (n : ℝ) ^ (-(cH * M)) < postProb D (fun S θ v => epsN M n < dH tr n D S θ v ∨
                ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M)))
```

Density-only forms (L-Δ3), with the exact statements of `lean-thm1-v1-presize` (binders `(s) (A L cψ κbar) (hA) (hL)
(hcψ) (hκ)`, event `epsN M n < dH tr n D S θ v`): `thm_th_dist_density`, `thm_th_dist_window_density`. All four are
in `check.sh` `MAINS`.

### Diff against `lean-thm1-v1-presize` (721cbf6f), token for token

| 721cbf6f (`thm_th_dist`, `thm_th_dist_window`) | now |
|---|---|
| `(A L cψ κbar : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκ : 0 < κbar) :` | `(A cψ κbar : ℝ) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 < κbar) :` |
| — | `∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L →` (before `∃ cH`) |
| `fun S θ v => epsN M n < dH tr n D S θ v` | `fun S θ v => epsN M n < dH tr n D S θ v ∨ ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ)` |

Nothing else changes: same hypotheses, same `cH`, `M0` (and `N` in the companion) binders after `L`, same `M`, `n0`/`n`
quantifiers, same exceptional-data rule, same levels `n^{-cH M}`, same outer measure `P n`.

## 1. Fidelity table (signed text → Lean)

Verbatim from `THM1.md` §1.2 unless stated.

| # | Signed text | Lean | Deviation |
|---|---|---|---|
| Z1 | "Assume A1–A6." | `GaussianLinearModel tr P → Sparsity tr s → Dimension tr A → SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar` (companion: A4, A5 at the one window, as before) | none; unchanged from `CP1.md` rows 1–21, `CP1_v1.1.md` row 21′ (L-Δ2 "Hypotheses: unchanged") |
| Z2 | "There are fixed constants $c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on $(s,A,L,c_\psi,\bar\kappa)$ (with $a_0=b_0=0.01$ fixed)" | `∀ s A cψ κbar (hyps), ∃ C1, 0 < C1 ∧ ∀ L, 1 ≤ L → ∃ cH, 0 < cH ∧ ∃ M0, 1 ≤ M0 ∧ ∀ tr P, …` | none. "Fixed … depending only on" is the quantifier order: every witness is chosen after its constants and before the sequence of laws `tr`, `M`, `n` (as `CP1.md` row 23). `M₀ ≥ 1` was already `1 ≤ M0` (L-Δ6). `a₀ = b₀ = 0.01` are fixed in the posterior definition (`CP1.md`) |
| Z3 | "The constant $C_1$ can be taken to depend on $(s,A,c_\psi,\bar\kappa)$ only." | `∃ C1` is bound **before** `∀ L` | none; this is the option "`C1` is bound before `L`" of L-Δ2. The Lean form proves both sentences at once: `C1` does not depend on `L`; `cH`, `M0` may (the text allows it; in the proof they do not either, note 4, not claimed) |
| Z4 | "for every fixed $M\ge M_0$ and all $n\ge n_0(M)$" | `∀ M, M0 ≤ M → ∃ n0, ∀ n, n0 ≤ n →` (companion: `∃ N : ℝ → ℕ` before the laws, `∀ n, N M ≤ n →` plus the window hypotheses) | none; unchanged (note 1, note 2; S1 in `PAPER_DELTA.md`) |
| Z5 | $P^*[\ \cdot\ ]\le n^{-c_HM}$ | `P n {D | …} ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M)))`, outer measure | none; unchanged (`CP1.md`, L-3) |
| Z6 | "$\Pi\{\ \cdot\ \mid D_n\}>n^{-c_HM}$"; "Other data sets … count as failures" | `Exceptional D ∨ (n : ℝ) ^ (-(cH * M)) < postProb D (…)` | none; unchanged |
| Z7 | "$d_H(f,f^*)>\epsilon_n$", $\epsilon_n=\sqrt{M\log n/n}$ | `epsN M n < dH tr n D S θ v` | none; unchanged (`CP1.md`) |
| Z8 | "**or**" (one event, inside the single posterior probability; L-Δ2 "Conclusion") | `… ∨ …` inside the one `postProb D (fun S θ v => …)` | none |
| Z9 | "$\lvert S\rvert>s_0+C_1M$"; §1.1: "$S_0=\operatorname{supp}\beta^*$, $s_0=\lvert S_0\rvert$ ($s_0=0$ is allowed)", "$\lvert S\rvert$ is the number of predictors in the model" | `((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ)`; `tr.S0 n = univ.filter (β* j ≠ 0)` at row `n`; `S` the model of the draw | none. Real comparison (the cast is exact); `s₀` is at the current row `n` (note 5: it may vary with `n`). `s₀ = 0` is covered (`S0` empty). L-Δ2 names exactly this term |
| Z10 | "Here $n_0(M)$ depends only on $M$, on the constants, and on the index $n_{C_qM+1}$ …" | `thm_th_dist_window`: `N M` chosen before the laws, with A4/A5 assumed only at `c = Cq s A * M + 1` | none; unchanged (S1; note 2: "The size clause does not move $n_0(M)$" — the same `N`) |
| Z11 | Note 3: "$\{d_H>\epsilon_n\}$ … is the statement of [LS] v1.1, with the same $c_H$, $M_0$, $n_0(M)$" | `thm_th_dist_density`, `thm_th_dist_window_density` (old statements, old names suffixed `_density`), proved from the new forms with the same `cH`, `M0`, `n0`/`N` | none (L-Δ3) |

## 2. The Lean delta L-Δ1 … L-Δ10 (THM1.md Part I), item by item

| Item | Done in Lean |
|---|---|
| L-Δ1 statement text | §0, rows Z2–Z9 |
| L-Δ2 what moves | hypotheses unchanged; one witness `C1 > 0`, bound before `L` (L-Δ2's first option); conclusion = disjunction in the one posterior probability; kept: `d_H`, `ε_n`, both levels, `M` then `n`, `n₀(M)`, `Exceptional D ∨ …`, the companion's `N M` and window hypotheses |
| L-Δ3 old form is a consequence | `density_failure_subset` (posterior monotone in the event, `D1.postProb_mono`); `thm_th_dist_density`, `thm_th_dist_window_density` keep the 721cbf6f statements verbatim. Names: the signed form keeps `thm_th_dist` / `thm_th_dist_window`; all four in `MAINS` (DECISIONS L-11) |
| L-Δ4 declarations | `ThmD/Statement.lean` (quotation → signed §1.2), `ThmD/Proof.lean` (both mains), `Dist/Dist1.lean` (`dist1_good` predicate `Cs * √(t/n) < dH ∨ ((tr.S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ)`, inclusion step item (a): `S.card ≤ s₀ + ⌈32t/log n⌉ < s₀ + 32t/log n + 1 ≤ s₀ + 33t/log n` since `t/log n ≥ 16`), bridge lemma, docstrings of `Companion`, `Proof`, `Dist1`; DECISIONS L-9 amended. `lemmaX`, `badX`, `Pointwise.lean` (`dH_sq_good`), `NonVacuity.lean` unchanged |
| L-Δ5 Corollary 2(i) | nothing to do: no Corollary 2 declaration exists on `lean/thm1` |
| L-Δ6 wording only | `M0 ≥ 1` already explicit; nothing else formal |
| L-Δ7 witness | `C1 = 33 / Cs ^ 2` in `thm_th_dist_window` (`Cs` from `dist1_good`, which does not take `L`); Step 3 identity `hC1M : 33 / Cs ^ 2 * M = 33 * t / Real.log n` with `t = M log n / Cs²` |
| L-Δ8 population support | `D1.supSize_eq_S0_card : supSize (tr.β n) = (tr.S0 n).card` (`Dist/Dist1.lean`); the size half is `D1.not_size_of_not_badX`; no Lemma C.3 counterpart needed |
| L-Δ9 steps in `Proof.lean` | Step 1 (scale) on the joint predicate: `postProb_affineY` + `dH_affine` + `S0_affine` rewrite the whole predicate pointwise (the size half involves neither `(θ, v)` nor the response), so the intersection/complement route through `postProb_dH_affine` is not needed; Step 3 inclusion: no weakening (the predicate of `dist1_good` is the joint one); Step 5 numerics unchanged |
| L-Δ10 not for Lean now | notes 5, 8, Part D not formalised |

## 3. Deviations, PAPER_DELTA, DECISIONS

No deviation from the signed text. `PAPER_DELTA.md`: no new row (log line only). `DECISIONS.md`: L-11 (names, `C1`
before `L`, density forms in `MAINS`), L-9 amended (the size clause is restored in `dist1_good`).

## 4. Proof plan (status: done 2026-12-07 at CP1; desktop single-file checks of `Dist/Dist1.lean`,
`ThmD/Proof.lean` clean, `#print axioms` of the four mains and `dist1_good` = `propext, Classical.choice, Quot.sound`;
check.sh final on NOTS pending)

Small and local (all steps are the human proof C.4 / [D12] D.4 Step 2, item (a)):
1. `dist1_good`: restore the size disjunct; in the pointwise inclusion, the size half from `¬ badX` (item (a)) plus the
   bridge; the distance half unchanged (`dH_sq_good`).
2. `thm_th_dist_window`: obtain `dist1_good` constants before `L`, set `C1 = 33 / Cs ^ 2`; Step 1 on the joint
   predicate; Step 3 identity `C1 M = 33 t / log n`; the rest unchanged.
3. `thm_th_dist` from the companion, as before. Density forms by monotonicity.
4. check.sh final mode in a NOTS Slurm job; CP3 audit (Sol-1, Neon-1); HQ rerun; freeze.

## 5. Independent fidelity reads (both on 78316648, read only)

| Seat | Verdict | Score | Blocking | File |
|---|---|---|---|---|
| Sol-1 (`gpt-6.2-sol`, high) | MATCH-WITH-LISTED-DEVIATIONS (standing D1 only; THM1_SIZE delta exact) | 9.5 | 0 | `plan/SOL_CP1_SIZE_READ.md` |
| Neon (`gemini-4-neon`, high) | MATCH-WITH-LISTED-DEVIATIONS (standing D1–D3, S1, V1 only; THM1_SIZE delta exact) | 9.8 | 0 | `plan/NEON_CP1_SIZE_READ.md` |

Minor findings (all documentation, fixed after the reads): stale sentence in `ThmD/Proof.lean` module docstring
(Sol-1, Neon M2; `C₁` added to the constants line), `DECISIONS.md` L-9 marked superseded by L-11 (Sol-1), stale
`STATUS.md` rows (Neon M1). Sol-1's other minor is the standing D1 convention (`a:th-dim` for `n ≥ 2`), unchanged.
