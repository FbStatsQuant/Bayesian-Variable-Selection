# Sol-1 CP1 fidelity review — THM1_SIZE

**Verdict — MATCH-WITH-LISTED-DEVIATIONS**  
**Statement fidelity — 9.5/10. Blocking findings — 0.**

Reviewed `78316648` against `origin/main:Theory_work/Dept/t1/THM1.md` at `967fd4e8` and the density-only Lean baseline
`721cbf6f`. Here, `THM1.md` refers to the signed file on `origin/main`. This was a source review without compilation.

## Findings

- **Minor — inherited A3 convention (D1).** Lean requires `2 ≤ p ≤ n^A` for `n ≥ 2`. The signed A3 ledger row leaves
  this lower cutoff implicit, and a literal all-row reading would make A3 unsatisfiable at `n = 1`. The convention
  weakens the hypothesis and preserves the entire range of the theorem, whose proof requires `n ≥ 3`. A1–A6 and their
  definitions are unchanged from the baseline, including A6 with `BoundedSNR`.
  (`THM1.md:156–161`, `Lean/SmcBvs/Assumptions/Basic.lean:24–67`, `Lean/PAPER_DELTA.md:15`,
  `Lean/CP1_v1.1.md:60`.)

- **Minor — stale documentation (L-Δ4).** The module comment still says both statements moved with their text
  unchanged. That describes the historical move and needs a date or qualifier alongside the current signed
  statements. The historical L-9 row still describes the dropped size clause. L-11 explicitly supersedes that part
  of L-9. The signed quotation and the companion and DIST-1 docstrings describe the current statements correctly.
  (`Lean/SmcBvs/ThmD/Proof.lean:11–19`, `Lean/DECISIONS.md:15–17`,
  `Lean/SmcBvs/ThmD/Statement.lean:7–24`, `Lean/SmcBvs/ThmD/Companion.lean:13–23`,
  `Lean/SmcBvs/Dist/Dist1.lean:17–27`.)

- **Note — joint event and signed setting (L-Δ1, L-Δ2, L-Δ6).** Each signed form puts the strict Hellinger and
  size inequalities inside one `postProb`. `S.card` counts the draw's retained model set, and `(tr.S0 n).card`
  counts all nonzero population coefficients at row `n`, including empty support. Exact real casts preserve the
  strict comparison with the real slack `C1 * M`. The Bayes-formula posterior sums over the signed model space
  with the signed priors and fixed `a0 = b0 = 0.01`. The original-unit fitted law and true law share `Px`, so
  `Px.prod volume` is a common dominating measure even for discrete predictors. `epsN`, both
  `n^(-(cH * M))` levels, the strict posterior cutoff and the weak outer bound all agree with display (1).
  The `Exceptional D` disjunct counts constant responses and fewer than two retained predictors as failures.
  The signed proof explicitly permits the outer-probability reading. The established D2 and D3 choices are
  the equivalent Rayleigh-quotient minimum and the pointwise Bayes-formula version.
  (`THM1.md:33–59,69–74,186–193`, `Lean/SmcBvs/ThmD/Proof.lean:44–56,265–275`,
  `Lean/SmcBvs/Model/Truth.lean:40–41`, `Lean/SmcBvs/Model/Data.lean:45–52`,
  `Lean/SmcBvs/Prior/ModelPrior.lean:20–38`, `Lean/SmcBvs/Prior/Slab.lean:23–40`,
  `Lean/SmcBvs/Posterior/Basic.lean:36–61`, `Lean/SmcBvs/Hellinger/Basic.lean:22–32`,
  `Lean/PAPER_DELTA.md:16–17`.)

- **Note — witnesses (L-Δ2, L-Δ7).** Both forms choose `C1 > 0` before `∀ L ≥ 1` and then choose
  `cH > 0` and `M0 ≥ 1` before the truth/data-law sequence, `M` and `n`. This expresses both signed
  existence clauses together. One size witness works for every admissible `L`, with the other witnesses
  free to depend on `L` as the signed theorem allows. The proof obtains `Cs ≥ 1` before introducing `L`
  and uses `C1 = 33 / Cs² = 132 cH` from the same instance as `cH` and `M0`. The proof's actual choice
  of `cH` and `M0` is also independent of `L`, as described in commentary note 4.
  (`THM1.md:69–74,123–128,938,985–986`, `Lean/SmcBvs/ThmD/Proof.lean:44–74,265–280`,
  `Lean/SmcBvs/Dist/Dist1.lean:77–80`, `Lean/DECISIONS.md:17`.)

- **Note — fixed level and threshold (L-Δ2, notes 1–2).** The main declaration has `∀ M ≥ M0, ∃ n0,
  ∀ n ≥ n0`. The companion chooses `N : ℝ → ℕ` before the law sequence and assumes A4 and A5 locally
  at the current row and window `c = Cq s A * M + 1`, with the existing positive finite variance hypotheses.
  The main proof takes `n0 = max (N M) (max nc1 nc2)`. Only the two window onsets depend on the sequence
  of laws. The construction of `N` is identical to the baseline and still enforces `M * log n ≤ √n`.
  (`THM1.md:73–74,114–119`, `Lean/SmcBvs/ThmD/Proof.lean:46–52,68–89,271–292`,
  `Lean/SmcBvs/ThmD/Companion.lean:32–42`, `Lean/SmcBvs/Design/B2.lean:25`.)

- **Note — density-only forms (L-Δ3, note 3).** A byte comparison against `git show 721cbf6f:Lean/SmcBvs/ThmD/Proof.lean`
  confirmed both legacy statements are verbatim after the `_density` rename and line-ending normalization.
  Their proofs reuse the signed witnesses and onsets and use monotonicity of posterior mass and of outer
  measure. The size-only consequence in note 3 follows by the inclusion of the other disjunct in the same
  joint event. All four declarations appear in `MAINS`.
  (`THM1.md:120–122,942–946`, `Lean/SmcBvs/ThmD/Proof.lean:294–340`, `Lean/scripts/check.sh:21`.)

- **Note — DIST-1 support bridge, scaling and bound (L-Δ4, L-Δ8, L-Δ9).** `dist1_good` carries the signed
  size disjunct with `33 * t / log n`. The bridge identifies `supSize (tr.β n)` with the population
  support cardinality. The size inclusion uses the complement of `badX` and absorbs the ceiling from
  `32 * t / log n` using `t / log n ≥ 16`. The distance inclusion still uses `dH_sq_good`.
  The scale step rewrites the entire draw predicate pointwise using `postProb_affineY`, `dH_affine` and
  `S0_affine`. This has the same effect as the proposed intersection and complement. At
  `t = M * log n / Cs²` the two draw predicates agree, and the remaining failure-set inclusion uses
  the existing comparison of probability cutoffs. Step 5 numerics, `lemmaX`, `badX`, `dH_sq_good` and
  `NonVacuity.lean` are unchanged from the baseline.
  (`THM1.md:948–972,987–993`, `Lean/SmcBvs/Dist/Dist1.lean:48–91,231–246`,
  `Lean/SmcBvs/ThmD/Proof.lean:125,175–221,243–259`.)

- **Note — scope (L-Δ5, L-Δ10).** Corollary 2(i) has no Lean declaration in this project, as the signed
  delta anticipates. The theorem uses the rowwise population support from note 5. Its uniqueness claim,
  the optional almost-sure result in note 8, and the Part D propositions are paper-side under L-Δ10.
  (`THM1.md:129–132,974–979,994–995`, `Lean/CP1_thm1_size.md:84–89`.)

- **Note — non-vacuity.** The existing Lean witnesses cover every admissible constant tuple, including
  a nonzero signal when `s ≥ 1`. To see that the size disjunct has content beyond the two-predictor
  examples, take `p = max(2, n)`, independent standard normal predictors, and independent standard normal
  noise with zero signal. At every fixed admissible `M), all predictors are retained almost surely for
  `n ≥ 3`, and eventually `K = ⌊n/2⌋ > C1 * M`. Models satisfying the size disjunct then have positive
  posterior mass. When the cap leaves the disjunct empty at a particular row, the signed event does the
  same. The right-hand side `n^(-cH M)` tends to zero for each fixed admissible `M`.
  (`Lean/SmcBvs/ThmD/NonVacuity.lean:208–220,291–301`, `Lean/SmcBvs/Prior/ModelPrior.lean:20–38`,
  `Lean/SmcBvs/Posterior/Basic.lean:32–50`, `THM1.md:784–799`.)

## Summary

Both signed Lean declarations express display (1) with the population support at the current row, an
`L`-independent positive size witness, and the original fixed-level threshold structure. Both legacy
statements match the baseline verbatim after renaming. The signed delta is accounted for, including the
equivalent pointwise scale reduction and the paper-side items. The inherited A3 cutoff and stale
documentation account for the listed deviations. The size clause introduces no weakening or vacuity.
