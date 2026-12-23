# R4 Lean memo: drop the unused hypotheses of `A6:lemGauss` (commit B, Pod 4)

Patch: `b/R4.patch` (2 hunks). It applies on its own to the A6 of `0710e3b5`, and it is disjoint from `b/R3.patch`, so the two also apply together.
Lean read at `origin/lean/thm4` = `01a6244c1`. `lean/thm5` (`2fc233d1b`) has the same `AbstractCltCore`.

## 1. What changed in the paper (A6 line numbers at 0710e3b5)

| Where | Old | New |
|---|---|---|
| Lemma `A6:lemGauss`, statement, l.723–725 | "Let $Y_N$ … be random vectors in $\mathbb R^d$, **each with finitely many values, with $\sup_N\E\lvert Y_N\rvert^2\le C_2<\infty$** and $\chi_N(t)\to\chi(t)$ … Then $Y_N\Rightarrow Y$." | The same statement without the two bold hypotheses (3 lines → 2). The proof (l.727–731: Lévy's continuity theorem, Durrett Thm 3.10.5) is unchanged. It never used them. |
| Part 5(d) Step 5, l.693–695 | "… characteristic function of $\mathcal N_{p+1}(0,\Sigma)$. At fixed $N$, $\tilde V_N$ has finitely many values, and by Parts 2 and 3, $\E\lvert\tilde V_N\rvert^2=N\Var(W_r)+N\sum_j\E(\cdots)^2\le T(M-1)+8p(T+1)M$ for every $N$. By Lemma `A6:lemGauss` below, $\tilde V_N\Rightarrow\mathcal N_{p+1}(0,\Sigma)$." | "… characteristic function of $\mathcal N_{p+1}(0,\Sigma)$, and Lemma `A6:lemGauss` below gives $\tilde V_N\Rightarrow\mathcal N_{p+1}(0,\Sigma)$." (3 lines → 1) |
| Part 5(d), pooled, l.698–699 | "… $=e^{-a^\top(\Sigma/R)a/2}$. The mean has finitely many values and its second moment is at most that of one copy. Lemma `A6:lemGauss` with $\Gamma=\Sigma/R$ gives the pooled limit." | "… $=e^{-a^\top(\Sigma/R)a/2}$, and Lemma `A6:lemGauss` with $\Gamma=\Sigma/R$ gives the pooled limit." (2 lines → 1) |

**Kept on purpose.** Step 5 still has "By \eqref{A6:e-ms} for each $f_k$, $\E\lvert V_N\rvert^2\le(p+1)(T+1)$" (l.687). It bounds $V_N$, not $\tilde V_N$, and the paper's Slutsky estimate needs it two lines later. It is not a hypothesis of `A6:lemGauss`.

**Every caller of `A6:lemGauss` was checked:**
- l.12, the method list ("which gives the Gaussian limit criterion of Lemma `A6:lemGauss`"): still accurate.
- Step 5 (l.694): edited.
- The pooled case (l.699): edited.
- Random calibration Part 5(d) (l.800): reaches the lemma only through "Section `A6:part5`(d) gives $Q_N^g\Rightarrow\dots$". No hypothesis is named there.

There are no other uses in A6, A7 or the sections.

Labels, environment order and labelled displays are unchanged. All 55 `lean_cited.txt` strings and all 62 `lockspans.txt` strings are still present. The only environment body that changes is `A6:lemGauss`.

## 2. TeX lines saved
**−4** (863 → 859).

The plan estimated −5..−8, but that figure was taken on the 1003-line base (l.757–763). Commit A had already cut the $\tilde V_N$ second-moment derivation to two lines, and A-F1 removed Steps A–E, the only former users of the two hypotheses.

The scratch build was 0 errors, 0 undefined references, 0 undefined citations, 0 multiply-defined labels; pages and page spans are in §7.

## 3. Lean impact, by module and declaration

- **`AbstractCltCore.gaussian_limit`** (l.1092). Its hypotheses are `Γ.PosSemidef`, `∀ k, AEMeasurable (X k) (P k)`, and convergence of `charFun` to `gaussianCF Γ` for every direction. It has no finite-support and no uniform-L² hypothesis, so the paper statement now matches it one-to-one ("random vectors" carries the measurability). **Not restated.**
- **`NormalBridge.lemGauss_optionA`.** It is not on `origin/lean/thm4`. It exists only on `t3/fix-thm4-bridge-diagnostics` (`d817be464`). `STATUS.md` says "compiles but is redundant… not integrated", and WAVE4_ASSEMBLY R6 says "drop". Its hypotheses are the same three, so it is also already aligned with the new statement.
- **Users of `gaussian_limit`:**
  - `normalized_charFun` (l.1135), `smc_vector_clt` (l.1194) and `pooled_limit` (l.1225);
  - through `pooled_limit`: `independent_copies_limit` and `Part5Bridge` l.209;
  - through `smc_vector_clt`: `Part5Bridge` l.1004 (`fk_vector_clt`).

  None of them passes a finite-support or L² fact, so **no change is needed**.
- **The dropped bound** $\E\lvert\tilde V_N\rvert^2\le T(M-1)+8p(T+1)M$ has **no Lean declaration**. A grep on `Vtil` with squares or moments finds nothing.
- **Declarations that are unused** (no users at `01a6244c1`, and none on `lean/thm5`). R4 does not cause this. They are unused because the Lean Step 5 takes the Slutsky route (`continuous_comp_prodMk_of_tendstoInMeasure_const` in `normalized_charFun`), not the paper's $L^2$ truncation. Candidates to delete at the freeze:
  - `AbstractCltCore.vector_second_moment` (l.1018–1025);
  - `vector_second_moment_of_horizons` (l.1027–1039): the Lean form of the $\E\lvert V_N\rvert^2\le(p+1)(T+1)$ bound that the paper keeps;
  - `phase_perturbation` (l.704–742): the docstring says "truncation estimate of Step 5… uniform second moment";
  - `Horizon.scaled_estimate_ms` (l.275–283): its only user is `vector_second_moment_of_horizons`, so it is a delete candidate only if that one is deleted.

  Restated: none. Merged: none. Bypassed but still used elsewhere: none.

## 4. Estimated Lean-line delta
**0 required.** If the Lean Dept removes the dead chain above at the freeze, the optional delta is **−60..−70**. That deletion is independent of R4.

## 5. Lean-proof sketch of the new step
```lean
-- A6:lemGauss, new statement = gaussian_limit verbatim
theorem lemGauss (hΓ : Γ.PosSemidef) (hm : ∀ N, AEMeasurable (Y N) (P N))
    (h : ∀ t, Tendsto (fun N => charFun ((P N).map (Y N)) t) atTop (𝓝 (gaussianCF Γ t))) :
    TendstoInDistribution Y atTop id P (normalLaw d Γ) :=
  AbstractCLT.gaussian_limit hΓ hm h   -- of_tendsto_charFun + normalLaw_charFun
-- Step 5: (smc_vector_clt …).2 ; pooled: pooled_limit / independent_copies_limit
```

## 6. Risks
- **Gate.** `stepstable.py` locks the environment body of `A6:lemGauss`. Commit B needs `A6:lemGauss` added to `stepstable_exceptions.txt`, as the `lean_cited.txt` note already expects ("dropping its unused hypotheses is commit B").
- **Mathematics.** Low. Lévy's continuity theorem needs only convergence of characteristic functions to a characteristic function; tightness follows from it. Measurability of $\tilde V_N$ is Lemma `A6:lem12`, as before.
- **Readers** lose the explicit uniform $L^2$ bound on $\tilde V_N$, a sanity check that no step uses.
- **Lean comments.** Line references to A6 l.757–763 (in CP1 §PD-T4-3 and the handoff) become stale. This is a comment refresh at the freeze.

## 7. Build (scratch copy, full paper)
Base (0710e3b5 A6): 179 pp, 0/0/0/0. With R4: **178 pp**, 0 errors / 0 undefined refs / 0 undefined cites / 0 multiply-defined; app:thm4 p.128, A6:random p.142, A6:guard p.144, app:thm5 p.145.
