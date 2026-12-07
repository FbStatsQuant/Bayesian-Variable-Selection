import SmcBvs.ThmS.FD.Frame

/-!
# Theorem FD: Lemma C.2, the scale event by exponential tails (route R2) (W1, skeleton)

`THM2.md` Lemma C.2 proof, *Scale event*. Route R2 (lead): instead of Chebyshev (`E Δ² ≤ (2+6M)/N`, Gaussian
moments not in the repo), use two exponential tails:
* `|‖e_c‖² − N| ≤ N/4` outside probability `2e^{−N/100}` (`tail_N1` at `t = N/100`: `2√(Nt) + 2t = 11N/50 ≤ N/4`);
* `|μᵀε| ≤ N/8` outside probability `2 exp(−N²/(128 ‖μ‖²)) ≤ 2e^{−N/(256(M+1))}` (`μᵀε ∼ N(0, ‖μ‖²)`,
  `stdGaussPi_map_dotProduct`; `‖μ‖² ≤ nM`, `n ≤ 2N`); and `e^{−x} ≤ 1/x`, `N ≥ n/2`.
On the scale-good event `SG`: `(n−1)s_y² = ‖μ‖² + 2μᵀε + ‖e_c‖²` (`μᵀCε = μᵀε`, `μ` centred), so
`s_y² ∈ [1/2, 2(1+M)+1]` (the event `𝓑_n`, `LX.Bev`) and `‖e_c‖² ≤ 2N`.
The constant changes from `(8+24M)/(n−1)` to `C_B(M)/n`, `C_B(M) = 400 + 1024(M+1)` (harmless: `C_T` is an
existence constant).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC Bev)

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- The scale-good event: `|‖e_c‖² − N| ≤ N/4` and `|μᵀε| ≤ N/8`. -/
def SG (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : Prop :=
  |sq (eC ε) - ((n : ℝ) - 1)| ≤ ((n : ℝ) - 1) / 4 ∧ |muVec (DX X) β ⬝ᵥ ε| ≤ ((n : ℝ) - 1) / 8

/-- `C_B(M) = 400 + 1024(M+1)`. -/
def CB (M : ℝ) : ℝ := 400 + 1024 * (M + 1)

/-- On `SG`: the scale event `𝓑_n` holds and `‖e_c‖² ≤ 2N`. -/
theorem SG_imp (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {M : ℝ} (hM : 0 ≤ M)
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M) {ε : Fin n → ℝ} (h : SG X β ε) :
    Bev (noiseData X β ε) M ∧ sq (eC ε) ≤ 2 * ((n : ℝ) - 1) := by
  sorry

/-- **Scale event (R2)**: `P_e(SGᶜ) ≤ C_B(M)/n`. -/
theorem SG_bad_le (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {M : ℝ} (hM : 0 ≤ M)
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M) :
    stdGaussPi n {ε | ¬ SG X β ε} ≤ ENNReal.ofReal (CB M / n) := by
  sorry

end TS
end SmcBvs
