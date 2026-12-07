import SmcBvs.Assumptions.Basic
import SmcBvs.Hellinger.Basic

/-!
# Theorem 1 (`thm:th-dist`): consistency of the fitted density

Paper `03_theory.tex` (954a81f1) l.229–237, with the LOCK v1.1 constant list (`b̄ → κ̄`; `dept/theory` 5fdaaad4,
`LOCKED_STATEMENTS.md` l.241, and the paper package's token edit at l.229):

> Assume `a:th-gl`–`a:th-bs`. There are fixed constants `c_H > 0` and `M₀`, depending only on
> `s, A, L, c_ψ, κ̄` (with `a₀ = b₀ = 0.01` fixed), such that, for every fixed `M ≥ M₀` and all `n ≥ n₀(M)`,
> `P*[ Π{d_H(f, f*) > εₙ | Dₙ} > n^{-c_H M} ] ≤ n^{-c_H M}`, `εₙ = √(M log n / n)`.

"Depending only on `s, A, L, c_ψ, κ̄`" is the quantifier order: `c_H` and `M₀` are chosen after the constants
and before the sequence of laws. Exceptional data sets (`Exceptional`) count as failures (paper §3). `P n` of a
set is its outer measure, so no measurability side condition is needed.

The theorem `SmcBvs.thm_th_dist` itself (statement unchanged, names and namespace unchanged) lives in
`ThmD/Proof.lean`, next to its proof: a Lean theorem is stated and proved in one file.
-/
