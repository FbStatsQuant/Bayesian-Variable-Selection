import SmcBvs.Assumptions.Basic
import SmcBvs.Hellinger.Basic

/-!
# Theorem 1 (`thm:th-dist`): consistency of the fitted density, with the model size

Signed statement `Theory_work/Dept/t1/THM1.md` §1.2 (SIGNED 2026-12-06 by HQ under owner delegation; [LS] v1.2/v1.3):

> Assume A1–A6. There are fixed constants `c_H > 0`, `M₀ ≥ 1` and `C₁ > 0`, depending only on
> `(s, A, L, c_ψ, κ̄)` (with `a₀ = b₀ = 0.01` fixed), such that, for every fixed `M ≥ M₀` and all `n ≥ n₀(M)`,
> `P*[ Π{d_H(f, f*) > εₙ or |S| > s₀ + C₁M | Dₙ} > n^{-c_H M} ] ≤ n^{-c_H M}`, `εₙ = √(M log n / n)`.
> The constant `C₁` can be taken to depend on `(s, A, c_ψ, κ̄)` only.
> Here `n₀(M)` depends only on `M`, on the constants, and on the index `n_{C_q M+1}` from which A4 and A5 hold on
> sets of at most `(C_q M+1) log n` predictors.

Reading. "Depending only on …" is the quantifier order: the witnesses are chosen after the constants and before the
sequence of laws. `C₁` is bound before `L` (so it does not depend on `L`); `c_H`, `M₀` are bound after `L`, as the
text allows. `|S|` is `S.card` for the model `S` of the draw; `s₀ = |supp β*|` is `(tr.S0 n).card` at row `n`.
Exceptional data sets (`Exceptional`) count as failures (§1.1 "Other data sets"). `P n` of a set is its outer measure,
so no measurability side condition is needed. Line-by-line map: `Lean/CP1_thm1_size.md`.

The theorem `SmcBvs.thm_th_dist` lives in `ThmD/Proof.lean`, next to its proof (a Lean theorem is stated and proved
in one file), with the `n₀(M)` companion `thm_th_dist_window` and the density-only forms `thm_th_dist_density`,
`thm_th_dist_window_density` (the statements of tag `lean-thm1-v1-presize`; THM1.md note 3, L-Δ3).
-/
