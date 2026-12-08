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

/-- `(n − 1) s_y² = ‖μ‖² + 2μᵀε + ‖e_c‖²` (`y_c = μ + e_c`, `1ᵀμ = 0`). -/
theorem sy_sq_eq (hn : 2 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) :
    ((n : ℝ) - 1) * sy (noiseData X β ε) ^ 2 =
      ∑ i, muVec (DX X) β i ^ 2 + 2 * (muVec (DX X) β ⬝ᵥ ε) + sq (eC ε) := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have h1 : ((n : ℝ) - 1) * sy (noiseData X β ε) ^ 2 =
      ∑ i, LX.ycen (noiseData X β ε) i ^ 2 := by
    unfold sy ssd
    rw [Real.sq_sqrt (div_nonneg (Finset.sum_nonneg fun i _ => sq_nonneg _) hN.le), mul_div_assoc',
      mul_div_cancel_left₀ _ hN.ne']
    rfl
  rw [h1]
  simp only [LX.ycen_noise]
  have hs := LX.muVec_sum (by omega) X β
  have hcross : ∑ i, muVec (DX X) β i * eC ε i = muVec (DX X) β ⬝ᵥ ε := by
    simp only [eC, mul_sub, Finset.sum_sub_distrib, dotProduct]
    rw [← Finset.sum_mul, hs, zero_mul, sub_zero]
  have he : sq (eC ε) = ∑ i, eC ε i ^ 2 := by simp [TS.sq, dotProduct, pow_two]
  rw [he, ← hcross, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by ring

/-- On `SG`: the scale event `𝓑_n` holds and `‖e_c‖² ≤ 2N`. -/
theorem SG_imp (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {M : ℝ} (hM : 0 ≤ M)
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M) {ε : Fin n → ℝ} (h : SG X β ε) :
    Bev (noiseData X β ε) M ∧ sq (eC ε) ≤ 2 * ((n : ℝ) - 1) := by
  obtain ⟨h1, h2⟩ := h
  have hn' : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hsy := sy_sq_eq (by omega) X β ε
  have hm0 : 0 ≤ ∑ i, muVec (DX X) β i ^ 2 := Finset.sum_nonneg fun i _ => sq_nonneg _
  obtain ⟨h1l, h1u⟩ := abs_le.1 h1
  obtain ⟨h2l, h2u⟩ := abs_le.1 h2
  have hnM : (n : ℝ) * M ≤ 2 * ((n : ℝ) - 1) * M := mul_le_mul_of_nonneg_right (by linarith) hM
  have hlo : ((n : ℝ) - 1) * (1 / 2) ≤ ((n : ℝ) - 1) * sy (noiseData X β ε) ^ 2 := by
    rw [hsy]; linarith
  have hhi : ((n : ℝ) - 1) * sy (noiseData X β ε) ^ 2 ≤ ((n : ℝ) - 1) * (2 * (1 + M) + 1) := by
    rw [hsy]; nlinarith
  have hb0 := b0_pos
  refine ⟨⟨?_, ?_⟩, by linarith⟩
  · unfold LX.bminus
    have := le_of_mul_le_mul_left hlo hN
    nlinarith
  · unfold LX.bplus
    have := le_of_mul_le_mul_left hhi hN
    exact mul_le_mul_of_nonneg_left this hb0.le

/-- **Scale event (R2)**: `P_e(SGᶜ) ≤ C_B(M)/n`. -/
theorem SG_bad_le (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {M : ℝ} (hM : 0 ≤ M)
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M) :
    stdGaussPi n {ε | ¬ SG X β ε} ≤ ENNReal.ofReal (CB M / n) := by
  have hn2 : 2 ≤ n := by omega
  have hn' : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hM1 : (0 : ℝ) < M + 1 := by linarith
  -- first tail: `‖e_c‖²` at `t = N/100`
  have ht1 : (0 : ℝ) < ((n : ℝ) - 1) / 100 := by positivity
  have hT1 := LX.tail_N1 hn2 ht1
  -- second tail: `μᵀε ∼ N(0, ‖μ‖²)` at `x₀ = N/(256(M+1))`
  have hμ0 : 0 ≤ muVec (DX X) β ⬝ᵥ muVec (DX X) β := dot_self_nonneg' _
  have hs2 : Real.sqrt (muVec (DX X) β ⬝ᵥ muVec (DX X) β) ^ 2 = muVec (DX X) β ⬝ᵥ muVec (DX X) β :=
    Real.sq_sqrt hμ0
  have hx00 : (0 : ℝ) ≤ ((n : ℝ) - 1) / (256 * (M + 1)) := by positivity
  have hT2 : stdGaussPi n {ε | Real.sqrt (muVec (DX X) β ⬝ᵥ muVec (DX X) β) *
        Real.sqrt (2 * (((n : ℝ) - 1) / (256 * (M + 1)))) < |muVec (DX X) β ⬝ᵥ ε|} ≤
      ENNReal.ofReal (2 * Real.exp (-(((n : ℝ) - 1) / (256 * (M + 1))))) := by
    have hmeas : Measurable (fun z : Fin n → ℝ => muVec (DX X) β ⬝ᵥ z) := by
      unfold dotProduct; fun_prop
    have hnn : NNReal.mk (muVec (DX X) β ⬝ᵥ muVec (DX X) β) (dotProduct_self_nonneg' _) =
        NNReal.mk (Real.sqrt (muVec (DX X) β ⬝ᵥ muVec (DX X) β) ^ 2) (sq_nonneg _) := by
      ext; simp [hs2]
    calc stdGaussPi n {ε | Real.sqrt (muVec (DX X) β ⬝ᵥ muVec (DX X) β) *
          Real.sqrt (2 * (((n : ℝ) - 1) / (256 * (M + 1)))) < |muVec (DX X) β ⬝ᵥ ε|}
        = stdGaussPi n ((fun z => muVec (DX X) β ⬝ᵥ z) ⁻¹' {x | Real.sqrt (muVec (DX X) β ⬝ᵥ muVec (DX X) β) *
          Real.sqrt (2 * (((n : ℝ) - 1) / (256 * (M + 1)))) < |x|}) := rfl
      _ ≤ (stdGaussPi n).map (fun z => muVec (DX X) β ⬝ᵥ z) {x | Real.sqrt (muVec (DX X) β ⬝ᵥ muVec (DX X) β) *
          Real.sqrt (2 * (((n : ℝ) - 1) / (256 * (M + 1)))) < |x|} :=
          Measure.le_map_apply hmeas.aemeasurable _
      _ = gaussianReal 0 (NNReal.mk (Real.sqrt (muVec (DX X) β ⬝ᵥ muVec (DX X) β) ^ 2) (sq_nonneg _))
          {x | Real.sqrt (muVec (DX X) β ⬝ᵥ muVec (DX X) β) *
            Real.sqrt (2 * (((n : ℝ) - 1) / (256 * (M + 1)))) < |x|} := by
          rw [stdGaussPi_map_dotProduct, hnn]
      _ ≤ _ := gaussianReal_abs_gt_le_sigma_of_nonneg (Real.sqrt_nonneg _) hx00
  -- `‖μ‖ √(2x₀) ≤ N/8` (`‖μ‖² ≤ nM ≤ 2N(M+1)`)
  have hsig : Real.sqrt (muVec (DX X) β ⬝ᵥ muVec (DX X) β) *
      Real.sqrt (2 * (((n : ℝ) - 1) / (256 * (M + 1)))) ≤ ((n : ℝ) - 1) / 8 := by
    rw [← Real.sqrt_mul hμ0]
    rw [show ((n : ℝ) - 1) / 8 = Real.sqrt ((((n : ℝ) - 1) / 8) ^ 2) by
      rw [Real.sqrt_sq (by positivity)]]
    apply Real.sqrt_le_sqrt
    have hmu2 : muVec (DX X) β ⬝ᵥ muVec (DX X) β = ∑ i, muVec (DX X) β i ^ 2 := by
      simp [dotProduct, pow_two]
    have hle : muVec (DX X) β ⬝ᵥ muVec (DX X) β ≤ 2 * ((n : ℝ) - 1) * (M + 1) := by
      rw [hmu2]; nlinarith
    rw [show 2 * (((n : ℝ) - 1) / (256 * (M + 1))) = ((n : ℝ) - 1) / (128 * (M + 1)) by
        rw [mul_div_assoc', show (256 : ℝ) * (M + 1) = 2 * (128 * (M + 1)) by ring,
          mul_div_mul_left _ _ two_ne_zero],
      mul_div_assoc', div_le_iff₀ (by positivity)]
    nlinarith [mul_le_mul_of_nonneg_right hle hN.le]
  -- `11N/50 ≤ N/4`
  have hsq1 : Real.sqrt (((n : ℝ) - 1) * (((n : ℝ) - 1) / 100)) = ((n : ℝ) - 1) / 10 := by
    rw [show ((n : ℝ) - 1) * (((n : ℝ) - 1) / 100) = (((n : ℝ) - 1) / 10) ^ 2 by ring,
      Real.sqrt_sq (by positivity)]
  have hsub : {ε | ¬ SG X β ε} ⊆
      {ε | ¬ (|(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)| ≤
          2 * Real.sqrt (((n : ℝ) - 1) * (((n : ℝ) - 1) / 100)) + 2 * (((n : ℝ) - 1) / 100))} ∪
        {ε | Real.sqrt (muVec (DX X) β ⬝ᵥ muVec (DX X) β) *
          Real.sqrt (2 * (((n : ℝ) - 1) / (256 * (M + 1)))) < |muVec (DX X) β ⬝ᵥ ε|} := by
    intro ε hε
    simp only [Set.mem_setOf_eq, Set.mem_union]
    by_contra hcon
    push_neg at hcon
    obtain ⟨h1, h2⟩ := hcon
    apply hε
    rw [hsq1] at h1
    exact ⟨by show |(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)| ≤ ((n : ℝ) - 1) / 4; linarith,
      le_trans h2 hsig⟩
  -- `e^{−x} ≤ 1/x`
  have hexp : ∀ x : ℝ, 0 < x → Real.exp (-x) ≤ 1 / x := fun x hx => by
    rw [Real.exp_neg, ← one_div]
    exact one_div_le_one_div_of_le hx (by linarith [Real.add_one_le_exp x])
  have e1 : 2 * Real.exp (-(((n : ℝ) - 1) / 100)) ≤ 200 / ((n : ℝ) - 1) := by
    have := hexp _ ht1
    rw [one_div_div] at this
    have e : 200 / ((n : ℝ) - 1) = 2 * (100 / ((n : ℝ) - 1)) := by ring
    rw [e]; linarith
  have e2 : 2 * Real.exp (-(((n : ℝ) - 1) / (256 * (M + 1)))) ≤ 512 * (M + 1) / ((n : ℝ) - 1) := by
    have := hexp (((n : ℝ) - 1) / (256 * (M + 1))) (by positivity)
    rw [one_div_div] at this
    have e : 512 * (M + 1) / ((n : ℝ) - 1) = 2 * (256 * (M + 1) / ((n : ℝ) - 1)) := by ring
    rw [e]; linarith
  have e3 : 200 / ((n : ℝ) - 1) + 512 * (M + 1) / ((n : ℝ) - 1) ≤ CB M / n := by
    unfold CB
    rw [← add_div, div_le_div_iff₀ hN (by linarith)]
    nlinarith
  calc stdGaussPi n {ε | ¬ SG X β ε}
      ≤ stdGaussPi n (_ ∪ _) := measure_mono hsub
    _ ≤ _ := measure_union_le _ _
    _ ≤ ENNReal.ofReal (2 * Real.exp (-(((n : ℝ) - 1) / 100))) +
        ENNReal.ofReal (2 * Real.exp (-(((n : ℝ) - 1) / (256 * (M + 1))))) := add_le_add hT1 hT2
    _ = ENNReal.ofReal (2 * Real.exp (-(((n : ℝ) - 1) / 100)) +
        2 * Real.exp (-(((n : ℝ) - 1) / (256 * (M + 1))))) :=
        (ENNReal.ofReal_add (by positivity) (by positivity)).symm
    _ ≤ ENNReal.ofReal (CB M / n) := ENNReal.ofReal_le_ofReal (by linarith)

end TS
end SmcBvs
