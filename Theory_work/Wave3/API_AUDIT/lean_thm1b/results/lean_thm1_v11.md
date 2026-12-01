stop_reason: end_turn
usage: Usage(cache_creation=CacheCreation(ephemeral_1h_input_tokens=0, ephemeral_5m_input_tokens=0), cache_creation_input_tokens=0, cache_read_input_tokens=0, inference_geo='global', input_tokens=71537, output_tokens=20615, output_tokens_details=OutputTokensDetails(thinking_tokens=17155), server_tool_use=None, service_tier='batch', speed='standard')

# Fidelity report: `thm_th_dist` / `thm_th_dist_window` vs LOCK v1.1, Thm D (A1–A6)

**Result.** `thm_th_dist` formalizes the displayed Thm D of LOCK v1.1 with A1–A6; I found no unrecorded mismatch. Two things could not be checked from the packet: the definition of `Cq` (used in the companion statement only), and the paper §2 text behind the prior and likelihood. Only statements and definitions were read, not proofs.

## 1. Assumptions

| Lock | Lean | Reading | Sev. |
|---|---|---|---|
| A1 | `GaussianLinearModel`, `Assumptions/Basic.lean` l.24–26; `rowLaw`, `iidLaw`, `Model/Truth.lean` l.70–74 | Rows are an n-fold product of the law of (x, α*+xᵀβ*+ε), with ε ~ N(0, σ*²) independent of x, and `P n = iidLaw n`. `0 < σ n` is the lock's σ*² > 0 with σ* read as a standard deviation. All of α, β, σ, Px, p depend on n. | OK |
| A2 | `Sparsity`, l.29–30; `S0`, `Truth.lean` l.41 | `card(supp β*) ≤ s`, with `s : ℕ` bound before the sequence. | OK |
| A3 | `Dimension`, l.34–35; `hA : 1 ≤ A` | `2 ≤ p ≤ n^A` is required only for n ≥ 2. This is weaker than the literal lock text, which is unsatisfiable at n = 1. Already recorded as PAPER_DELTA D1; the lock's A3 text itself still has no "n ≥ 2". The Lean theorem is not weaker for it. | OK (recorded) |
| A4 | `SubGaussian`, l.41–47; `zeta`, `wz`, `Truth.lean` l.53–56; `hL : 1 ≤ L` | `memLp_two` and `var_pos` give "positive finite variance". The mgf bound has the lock's order: L fixed, then ∀c>0 ∃n_c ∀n≥n_c ∀t ∀w with support card ≤ c log n. E exp is a lower integral, which is ∞ when not integrable. The real `variance` of wᵀζ is correct because wᵀζ is in L² under `memLp_two`. | OK |
| A5 | `NoNearCollinearity`, l.56–58; `corrMat`, l.50–51; `corr`, `Truth.lean` l.59–60; `lambdaMin`, `LinAlg/LambdaMin.lean` l.18–19 | Same order as A4, T nonempty, card ≤ c log n, `cψ ≤ n·λ_min`. The Rayleigh infimum equals the smallest eigenvalue for the symmetric `corrMat`: the index set is nonempty because T is, and the quotient is bounded, so the real `⨅` does not collapse to 0. Recorded as D2. | OK |
| A6 (v1.1) | `BoundedSNR`, l.66–67; `signal`, l.61; `hκ : 0 < κbar` | See §2. | OK |

## 2. A6 in detail

`evariance (fun x => ∑ j, x j * β j) (Px n) ≤ ENNReal.ofReal (κbar * σ n ^ 2)` for every n.

- **Variable and law.** The signal is xᵀβ* under Pₓ; α* is correctly absent.
- **Scale.** The right-hand side is κ̄·σ*², with `σ` the standard deviation squared once. This is consistent with `rowLaw` (variance `σ^2`) and `dH` (`σ n ^ 2`).
- **Extended variance.** `evariance` is ∞ exactly when the signal is not in L², so the field fails there. The real `variance` would be 0 and make A6 trivially true on such laws. Under `SubGaussian.memLp_two` the signal is in L², so the Lean field is neither stronger nor weaker than the lock on any law the theorem covers. Recorded as V1.
- **Constant.** `κbar` is bound before `tr`, with κ̄ > 0 as a theorem hypothesis. `ofReal` does no clipping because κ̄σ² > 0.
- **Not vacuous.** With Pₓ = N(0, I) and β* = (b, 0), the left side is b², so the field holds for b² ≤ κ̄σ² and fails otherwise. This is by reading the definition; it is not machine-checked (see §5).

## 3. Definitions the conclusion depends on

- **Exceptional event** (`Model/Data.lean` l.52): `pret D < 2 ∨ y constant`. It is unioned into the failure set at `Proof.lean` l.250, which is the lock §0 convention.
- **Posterior** (`Posterior/Basic.lean` l.44–50, `Prior/*.lean`): Bayes ratio pointwise in D, over Ω = {S ⊆ retained, |S| ≤ min(p_ret, ⌊n/2⌋)}, v > 0, θ ∈ ℝ^S.
  - Model prior: 1/(2·C(2p−1, k)) is the Beta-Binomial(1, p) mass of one model of size k, renormalised over Ω, so it is the truncated BB(1, p).
  - Slab: the density is that of N(0, n·v·(G_S+I)⁻¹), i.e. g = n.
  - Variance prior: IG(0.01, 0.01).
  - These agree with the lock's engine line. The version choice is recorded as D3.
- **Original units and d_H** (`Posterior/Basic.lean` l.53–61, `Hellinger/Basic.lean` l.22–29): β_j = s_y·θ_j/d_j, σ² = s_y²·v, fitted mean ȳ + (x − x̄)ᵀβ; d_H = √(1 − ∬√(f f*) Pₓ(dx)dy) against φ(y; α*+xᵀβ*, σ*²). This matches lock §0.
- **Rate** (`Hellinger/Basic.lean` l.32): ε_n = √(M log n / n).

## 4. Statements

**`thm_th_dist`** (`ThmD/Proof.lean` l.243–252).
- Quantifier order: ∀ (s, A, L, c_ψ, κ̄) ∃ c_H > 0 ∃ M₀ ∀ sequence, A1–A6 → ∀ M ≥ M₀ ∃ n₀ ∀ n ≥ n₀. This is "depending only on s, A, L, c_ψ, κ̄" and "for every fixed M ≥ M₀ and all n ≥ n₀(M)".
- `1 ≤ M0` is an equivalent strengthening (replace M₀ by max(M₀, 1)).
- Event and bound: P*[exceptional ∨ Π{d_H > ε_n | D} > n^(−c_H·M)] ≤ n^(−c_H·M), with both inequalities strict as in the lock, in outer measure.
- The existential n₀ may depend on the whole sequence. The lock's sharper dependence (Note 2 and the §0 threshold convention) is not in this statement; it is recorded as S1 and carried by the companion.

**`thm_th_dist_window`** (`ThmD/Proof.lean` l.37–48; predicates in `ThmD/Companion.lean` l.32–40).
- N(M) is chosen from the constants and M before the sequence.
- A4 and A5 are required only at the given n on the window c = C_q·M + 1, with the first sentence of A4 kept as `hL2` and `hvar`.
- The predicates are literally the bodies of `mgf_le` and `lmin_ge`.
- It implies Note 2 and is otherwise the same event and bound.
- **Open item:** `Cq` is defined in `Design/B2.lean`, which is not in the packet. I could not confirm it equals 2(s(A+2)+4)/log 2. The companion is faithful conditional on that; `thm_th_dist` does not depend on it.

**Location.** `ThmD/Statement.lean` contains only a docstring; both statements live in `ThmD/Proof.lean`.

## 5. Non-vacuity

**Do the hypotheses hold together?** Yes. `nonvacuous_general` (`ThmD/NonVacuity.lean` l.206–211) states that for every admissible (s, A ≥ 1, L ≥ 1, c_ψ > 0, κ̄ > 0) the instance p = 2, Pₓ = N(0, I₂), α* = β* = 0, σ* = 1 with `P n = iidLaw n` satisfies all six structures. So the theorem's hypotheses are not contradictory for any constant tuple.

**Does it show A6 has content?** No. With β* = 0 the field reads 0 ≤ κ̄σ². `nv_boundedSNR` (l.198–199) holds for every real `κbar`, including negative ones. The witness would pass unchanged if A6 were mis-scaled (σ instead of σ²) or stated on the wrong variable. CP1_v1.1 §2 says this itself.

**Is a β* ≠ 0 instance needed?**
- Not for non-vacuity of Theorem 1, and not for this verdict, since A6 can be checked by reading its definition (§2).
- It is needed if the project wants a machine-checked guard that A6 has content. A suitable guard, for s ≥ 1, is the same design with β* = (b, 0) and some σ ≠ 1, with two lemmas: `BoundedSNR` holds when b² ≤ κ̄σ², and fails when b² > κ̄σ² while A1–A5 still hold.
- For s = 0, A2 forces β* = 0, so the null witness is the only possible one there. The β* ≠ 0 guard supplements `nonvacuous_general`; it cannot replace it.

FIDELITY VERDICT=OK FINDINGS=0