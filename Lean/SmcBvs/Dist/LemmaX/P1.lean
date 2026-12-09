import SmcBvs.Dist.LemmaX.ModelMass
import SmcBvs.Dist.LemmaX.P1Aux
import SmcBvs.Dist.LemmaX.NumAux
import SmcBvs.Dist.LemmaX.DenAux

/-!
# Lemma X: the locked [P1] results used (T01 contrast proof, `PROOF_v3.tex`)

* `ell`: `ℓ(S) = ϖ(S) D_S^{−1/2} (2b + Q^c_S)^{−ν}`, `b = b₀ s_y²` (X.md l.14; the model posterior is
  `π(S) = ℓ(S)/Σ_Ω ℓ`): `post_model_eq` = [P1] `thm:T01i` (l.173) + `prop:closed` (l.155) at the level of models.
* `mcB`: the contrast marginal `m^c_b(S)(y_c)` in closed form ([P1] `prop:closed` for the contrast model, `a = 0.51`):
  `m^c_b(S) = (2b)^{0.51} Γ(ν) / (π^{(n−1)/2} Γ(0.51)) · D_S^{−1/2} (2b + Q^c_S)^{−ν}`.
* `Bev` = the event `𝓑_n` ([P1] l.58); `thmTa` = [P1] `thm:Ta` (l.255), model events; `lemNum` = [P1] `lem:num`
  (l.317); `lemDenRho` = the proof of [P1] `lem:den` (l.324) with `R_n` replaced by `ρ′ ≤ B` (X.md l.147–148;
  `W3-POST2/lemmas/B_tail_approx.md` Steps 2–3, `r = 0`) — **X.md §10 item (1)**, to be line-checked.
All are stated for the data `D` of the instance and only for the model events needed here.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

/-- `ℓ(S) = ϖ(S) D_S^{−1/2} (2b + Q^c_S)^{−ν}`, `b = b₀ s_y²` (X.md l.14, with the normalised `ϖ`). -/
def ell (D : Data n p) (S : Finset (Fin p)) : ℝ :=
  modelPrior D S * DS D S ^ (-(1 : ℝ) / 2) *
    (2 * (b0 * sy D ^ 2) + Qc D S) ^ (-(nuPost n))

/-- The contrast marginal constant `(2b)^{0.51} Γ(ν) / (π^{(n−1)/2} Γ(0.51))`. -/
def cmarg (n : ℕ) (b : ℝ) : ℝ :=
  (2 * b) ^ (a0 + 1 / 2) * Real.Gamma (nuPost n) /
    (Real.pi ^ (((n : ℝ) - 1) / 2) * Real.Gamma (a0 + 1 / 2))

/-- `m^c_b(S)(y_c)` ([P1] l.58 and `prop:closed`): closed form of the contrast marginal at rate `b`. -/
def mcB (D : Data n p) (b : ℝ) (S : Finset (Fin p)) : ℝ :=
  cmarg n b * DS D S ^ (-(1 : ℝ) / 2) * (2 * b + Qc D S) ^ (-(nuPost n))

/-- The scale event `𝓑_n = {b₋ ≤ b₀ s_y² ≤ b₊}` ([P1] l.58; X.md l.173). -/
def Bev (D : Data n p) (M : ℝ) : Prop := bminus ≤ b0 * sy D ^ 2 ∧ b0 * sy D ^ 2 ≤ bplus M

open Classical in
/-- **[P1] `thm:T01i` + `prop:closed`, at the level of models**: the posterior probability of a model event is
`Σ_{S∈Ω, 𝒜(S)} ℓ(S) / Σ_Ω ℓ`. (`modelMass D S True = ofReal(ϖ(S) mS D S)` by `joint_lintegral`;
`mS` is `ℓ(S)` up to a factor free of `S`: `(2b₀ + Q_S)^{−ν} = s_y^{2ν}(2b + Q^c_S)^{−ν}`.) -/
theorem post_model_eq (hn : 3 ≤ n) (D : Data n p) (hsy : 0 < sy D) (𝒜 : Finset (Fin p) → Prop) :
    postProb D (fun S _ _ => 𝒜 S) =
      (∑ S ∈ (Omega D).filter 𝒜, ell D S) / ∑ S ∈ Omega D, ell D S := by
  have hn1 : 1 ≤ n := by omega
  -- the constant `c` with `π(S) mS(S) = c ℓ(S)`
  set c : ℝ := (2 * b0) ^ a0 * Real.Gamma (nuPost n) / (Real.pi ^ ((n : ℝ) / 2) * Real.Gamma a0)
    * (sy D ^ 2) ^ (nuPost n) with hc
  have hcpos : 0 < c := by
    have h1 := b0_pos
    have h2 := a0_pos
    have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
    have h4 := Real.Gamma_pos_of_pos h2
    have hs2 : 0 < sy D ^ 2 := by positivity
    rw [hc]; positivity
  have hpm : ∀ S, modelPrior D S * mS D S = c * ell D S := by
    intro S
    unfold mS ell
    rw [rpow_scale hn1 D hsy S, hc]; ring
  have hmm : ∀ S ∈ Omega D, modelMass D S (fun S _ _ => 𝒜 S) =
      if 𝒜 S then ENNReal.ofReal (c * ell D S) else 0 := by
    intro S _
    by_cases h : 𝒜 S
    · have := joint_lintegral hn1 D S
      rw [hpm] at this
      simp only [modelMass, h, ite_true]
      exact this
    · simp [modelMass, h]
  have hnum : postNum D (fun S _ _ => 𝒜 S) =
      ENNReal.ofReal (c * ∑ S ∈ (Omega D).filter 𝒜, ell D S) := by
    rw [postNum_eq_sum, Finset.sum_congr rfl hmm, ← Finset.sum_filter, Finset.mul_sum,
      ENNReal.ofReal_sum_of_nonneg]
    intro S hS
    have := modelPrior_nonneg D S
    have h5 := mS_pos hn1 D S
    rw [← hpm]; positivity
  have hden : postNum D (fun _ _ _ => True) = ENNReal.ofReal (c * ∑ S ∈ Omega D, ell D S) := by
    rw [postNum_univ_eq hn1, Finset.mul_sum, ENNReal.ofReal_sum_of_nonneg]
    · exact Finset.sum_congr rfl fun S _ => by rw [hpm]
    · intro S hS
      have := modelPrior_nonneg D S
      have h5 := mS_pos hn1 D S
      rw [← hpm]; positivity
  have hell : ∀ S, 0 ≤ ell D S := by
    intro S
    have h1 := modelPrior_nonneg D S
    have h2 := b0_pos
    have h3 := QS_nonneg hn1 D S
    have hs2 : 0 < sy D ^ 2 := by positivity
    have h4 : 0 ≤ Qc D S := by unfold Qc; positivity
    have h5 := DS_pos D S
    have h6 : 0 < 2 * (b0 * sy D ^ 2) + Qc D S := by positivity
    unfold ell; positivity
  unfold postProb
  rw [hnum, hden, ENNReal.toReal_div, ENNReal.toReal_ofReal, ENNReal.toReal_ofReal]
  · rw [mul_div_mul_left _ _ hcpos.ne']
  · exact mul_nonneg hcpos.le (Finset.sum_nonneg fun S _ => hell S)
  · exact mul_nonneg hcpos.le (Finset.sum_nonneg fun S _ => hell S)

open Classical in
/-- **[P1] `thm:Ta` (l.255), model events**: on `𝓑_n`, for a model event `𝒜`,
`Π(𝒜 | y) ≤ κ² I_{b₋}(𝒜) / (ϖ(S₀) m^c_{b₊}(S₀))` with `I_b(𝒜) = Σ_{S∈Ω,𝒜} ϖ(S) m^c_b(S)`. -/
theorem thmTa (hn : 3 ≤ n) (D : Data n p) (hsy : 0 < sy D) {M : ℝ} (hB : Bev D M)
    {S0 : Finset (Fin p)} (hS0 : S0 ∈ Omega D) (𝒜 : Finset (Fin p) → Prop) :
    postProb D (fun S _ _ => 𝒜 S) ≤
      kappa M ^ 2 * (∑ S ∈ (Omega D).filter 𝒜, modelPrior D S * mcB D bminus S) /
        (modelPrior D S0 * mcB D (bplus M) S0) := by
  have hn1 : 1 ≤ n := by omega
  rw [post_model_eq hn D hsy 𝒜]
  obtain ⟨hb1, hb2⟩ := hB
  have hb0 := b0_pos
  have hbm : 0 < bminus := by unfold bminus; positivity
  have hbb : 0 < b0 * sy D ^ 2 := by positivity
  have hbp : 0 < bplus M := lt_of_lt_of_le hbm (hb1.trans hb2)
  have hν := nuPost_pos n
  have hQc : ∀ S, 0 ≤ Qc D S := fun S => by
    have := QS_nonneg hn1 D S; unfold Qc; positivity
  have hcpos : ∀ b, 0 < b → 0 < cmarg n b := fun b hb => by
    have h2 := a0_pos
    have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
    have h4 := Real.Gamma_pos_of_pos (show 0 < a0 + 1 / 2 by positivity)
    unfold cmarg; positivity
  have hcm := hcpos _ hbm
  have hcp := hcpos _ hbp
  -- constant ratio
  have hκ : cmarg n (bplus M) / cmarg n bminus = kappa M := by
    unfold cmarg kappa
    have h2 := a0_pos
    have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
    have h4 := Real.Gamma_pos_of_pos (show 0 < a0 + 1 / 2 by positivity)
    have hpi := Real.pi_pos
    rw [Real.mul_rpow (by norm_num) hbp.le, Real.mul_rpow (by norm_num) hbm.le,
      Real.div_rpow hbp.le hbm.le]
    have h5 : 0 < (bplus M) ^ (a0 + 1 / 2) := by positivity
    have h6 : 0 < (bminus) ^ (a0 + 1 / 2) := by positivity
    have h7 : 0 < (2 : ℝ) ^ (a0 + 1 / 2) := by positivity
    have h8 : 0 < Real.pi ^ (((n : ℝ) - 1) / 2) := by positivity
    field_simp
  have hκ1 : 1 ≤ kappa M := by
    unfold kappa
    exact Real.one_le_rpow (by rw [le_div_iff₀ hbm]; linarith) (by positivity)
  -- numerator bound
  have hnum : ∀ S, ell D S ≤ modelPrior D S * mcB D bminus S / cmarg n bminus := by
    intro S
    have e : modelPrior D S * mcB D bminus S / cmarg n bminus =
        modelPrior D S * DS D S ^ (-(1 : ℝ) / 2) * (2 * bminus + Qc D S) ^ (-(nuPost n)) := by
      unfold mcB; field_simp
    rw [e]
    unfold ell
    have h1 : 0 ≤ modelPrior D S * DS D S ^ (-(1 : ℝ) / 2) :=
      mul_nonneg (modelPrior_nonneg D S) (by have := DS_pos D S; positivity)
    refine mul_le_mul_of_nonneg_left ?_ h1
    exact Real.rpow_le_rpow_of_nonpos (by have := hQc S; linarith) (by linarith) (by linarith)
  -- denominator bound
  have hden : modelPrior D S0 * mcB D (bplus M) S0 / cmarg n (bplus M) ≤ ell D S0 := by
    have e : modelPrior D S0 * mcB D (bplus M) S0 / cmarg n (bplus M) =
        modelPrior D S0 * DS D S0 ^ (-(1 : ℝ) / 2) * (2 * bplus M + Qc D S0) ^ (-(nuPost n)) := by
      unfold mcB; field_simp
    rw [e]
    unfold ell
    have h1 : 0 ≤ modelPrior D S0 * DS D S0 ^ (-(1 : ℝ) / 2) :=
      mul_nonneg (modelPrior_nonneg D S0) (by have := DS_pos D S0; positivity)
    refine mul_le_mul_of_nonneg_left ?_ h1
    exact Real.rpow_le_rpow_of_nonpos (by have := hQc S0; linarith) (by linarith) (by linarith)
  have hπ0 := modelPrior_pos_of_mem hS0
  have hDS0 := DS_pos D S0
  have hmc0 : 0 < mcB D (bplus M) S0 := by
    unfold mcB
    have := hcpos _ hbp
    have h6 : 0 < 2 * bplus M + Qc D S0 := by have := hQc S0; linarith
    positivity
  set I := ∑ S ∈ (Omega D).filter 𝒜, modelPrior D S * mcB D bminus S with hI
  have hI0 : 0 ≤ I := Finset.sum_nonneg fun S hS => by
    have hS' := (Finset.mem_filter.1 hS).1
    have := modelPrior_nonneg D S
    have h6 : 0 < 2 * bminus + Qc D S := by have := hQc S; linarith
    have := hcpos _ hbm
    unfold mcB; have := DS_pos D S; positivity
  have hN : ∑ S ∈ (Omega D).filter 𝒜, ell D S ≤ I / cmarg n bminus := by
    rw [hI, Finset.sum_div]
    exact Finset.sum_le_sum fun S _ => hnum S
  have hD : ell D S0 ≤ ∑ S ∈ Omega D, ell D S := by
    refine Finset.single_le_sum (f := ell D) (fun S hS => ?_) hS0
    have h1 := modelPrior_nonneg D S
    have h5 := DS_pos D S
    have h6 : 0 < 2 * (b0 * sy D ^ 2) + Qc D S := by have := hQc S; linarith
    unfold ell; positivity
  set a0' := modelPrior D S0 * mcB D (bplus M) S0 with ha0'
  have ha0pos : 0 < a0' := mul_pos hπ0 hmc0
  have hDpos : 0 < ∑ S ∈ Omega D, ell D S :=
    lt_of_lt_of_le (lt_of_lt_of_le (div_pos ha0pos hcp) hden) hD
  calc (∑ S ∈ (Omega D).filter 𝒜, ell D S) / ∑ S ∈ Omega D, ell D S
      ≤ (I / cmarg n bminus) / (a0' / cmarg n (bplus M)) := by
        exact div_le_div₀ (div_nonneg hI0 hcm.le) hN (div_pos ha0pos hcp) (hden.trans hD)
    _ = kappa M * (I / a0') := by
        rw [← hκ]; field_simp
    _ ≤ kappa M * (kappa M * (I / a0')) :=
        le_mul_of_one_le_left (mul_nonneg (by linarith) (div_nonneg hI0 ha0pos.le)) hκ1
    _ = kappa M ^ 2 * I / a0' := by ring

open Classical in
/-- `N_𝒜 = Σ_{S∈Ω,𝒜} ϖ(S) m^c_{b₋}(S)(y_c) / f₀(y_c)` (X.md l.143; `𝒜 = {|S| > m}`). -/
def Nm (D : Data n p) (ε : Fin n → ℝ) (𝒜 : Finset (Fin p) → Prop) : ℝ :=
  (∑ S ∈ (Omega D).filter 𝒜, modelPrior D S * mcB D bminus S) / f0 n ε

open Classical in
/-- **[P1] `lem:num` (l.317)**: `E[Σ_{S∈𝒜} ϖ(S) m^c_b(S)/f₀(y_c)] = ϖ(𝒜)` for a fixed `b > 0`
(here `b = b₋`; `y_c = μ + e`, `e = Uᵀε ∼ N(0, I_{n−1})`, `m^c_b(S)` is a probability density in `y_c`,
Tonelli). The model sets `Ω`, `ϖ` do not depend on `ε` (non-constant columns). -/
theorem lemNum (hn : 3 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (𝒜 : Finset (Fin p) → Prop) :
    ∫⁻ ε, ENNReal.ofReal (Nm (noiseData X β ε) ε 𝒜) ∂(stdGaussPi n) =
      ENNReal.ofReal (∑ S ∈ (Omega (noiseData X β 0)).filter 𝒜, modelPrior (noiseData X β 0) S) := by
  have hn1 : 1 ≤ n := by omega
  have hΩ : ∀ ε, Omega (noiseData X β ε) = Omega (noiseData X β 0) := fun ε => rfl
  have hπ : ∀ ε S, modelPrior (noiseData X β ε) S = modelPrior (noiseData X β 0) S :=
    fun ε S => rfl
  have hb0 := b0_pos
  have hbm : 0 < bminus := by unfold bminus; positivity
  have hmodel : ∀ S : Finset (Fin p),
      Measurable (fun ε => ENNReal.ofReal (mcB (noiseData X β ε) bminus S / f0 n ε)) ∧
      ∫⁻ ε, ENNReal.ofReal (mcB (noiseData X β ε) bminus S / f0 n ε) ∂(stdGaussPi n) = 1 := by
    intro S
    refine lintegral_num_model hn X β S hbm (fun ε => mcB (noiseData X β ε) bminus S) ?_
    intro ε
    unfold mcB cmarg DS
    rw [Qc_eq_Qscore hn1]
    rfl
  have hmc0 : ∀ ε S, 0 ≤ mcB (noiseData X β ε) bminus S := by
    intro ε S
    have h2 := a0_pos
    have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
    have h4 := Real.Gamma_pos_of_pos (show 0 < a0 + 1 / 2 by positivity)
    have h5 := DS_pos (noiseData X β ε) S
    have hQ : 0 ≤ Qc (noiseData X β ε) S := by
      have := QS_nonneg hn1 (noiseData X β ε) S; unfold Qc; positivity
    unfold mcB cmarg
    have : 0 < 2 * bminus + Qc (noiseData X β ε) S := by linarith
    positivity
  have hf0 : ∀ ε, 0 < f0 n ε := fun ε => by unfold f0; positivity
  have hterm : ∀ ε, ENNReal.ofReal (Nm (noiseData X β ε) ε 𝒜) =
      ∑ S ∈ (Omega (noiseData X β 0)).filter 𝒜, ENNReal.ofReal (modelPrior (noiseData X β 0) S) *
        ENNReal.ofReal (mcB (noiseData X β ε) bminus S / f0 n ε) := by
    intro ε
    unfold Nm
    rw [hΩ ε, Finset.sum_div, ENNReal.ofReal_sum_of_nonneg]
    · refine Finset.sum_congr rfl fun S _ => ?_
      rw [hπ ε S, mul_div_assoc, ENNReal.ofReal_mul (modelPrior_nonneg _ S)]
    · intro S _
      exact div_nonneg (mul_nonneg (modelPrior_nonneg _ S) (hmc0 ε S)) (hf0 ε).le
  simp_rw [hterm]
  rw [lintegral_finsetSum _ (fun S _ => (hmodel S).1.const_mul _)]
  simp_rw [lintegral_const_mul _ (hmodel _).1, (hmodel _).2, mul_one]
  rw [ENNReal.ofReal_sum_of_nonneg (fun S _ => modelPrior_nonneg _ S)]

open Classical in
/-- Measurability of `ε ↦ ofReal N_𝒜(ε)` (each term is a measurable function of `Uᵀε`; used for Markov in `F1_prob`). -/
theorem Nm_measurable (hn : 3 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ)
    (𝒜 : Finset (Fin p) → Prop) :
    Measurable (fun ε => ENNReal.ofReal (Nm (noiseData X β ε) ε 𝒜)) := by
  have hn1 : 1 ≤ n := by omega
  have hΩ : ∀ ε, Omega (noiseData X β ε) = Omega (noiseData X β 0) := fun ε => rfl
  have hπ : ∀ ε S, modelPrior (noiseData X β ε) S = modelPrior (noiseData X β 0) S :=
    fun ε S => rfl
  have hb0 := b0_pos
  have hbm : 0 < bminus := by unfold bminus; positivity
  have hmodel : ∀ S : Finset (Fin p),
      Measurable (fun ε => ENNReal.ofReal (mcB (noiseData X β ε) bminus S / f0 n ε)) := by
    intro S
    refine (lintegral_num_model hn X β S hbm (fun ε => mcB (noiseData X β ε) bminus S) ?_).1
    intro ε
    unfold mcB cmarg DS
    rw [Qc_eq_Qscore hn1]
    rfl
  have hmc0 : ∀ ε S, 0 ≤ mcB (noiseData X β ε) bminus S := by
    intro ε S
    have h2 := a0_pos
    have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
    have h4 := Real.Gamma_pos_of_pos (show 0 < a0 + 1 / 2 by positivity)
    have h5 := DS_pos (noiseData X β ε) S
    have hQ : 0 ≤ Qc (noiseData X β ε) S := by
      have := QS_nonneg hn1 (noiseData X β ε) S; unfold Qc; positivity
    unfold mcB cmarg
    have : 0 < 2 * bminus + Qc (noiseData X β ε) S := by linarith
    positivity
  have hf0 : ∀ ε, 0 < f0 n ε := fun ε => by unfold f0; positivity
  have hterm : ∀ ε, ENNReal.ofReal (Nm (noiseData X β ε) ε 𝒜) =
      ∑ S ∈ (Omega (noiseData X β 0)).filter 𝒜, ENNReal.ofReal (modelPrior (noiseData X β 0) S) *
        ENNReal.ofReal (mcB (noiseData X β ε) bminus S / f0 n ε) := by
    intro ε
    unfold Nm
    rw [hΩ ε, Finset.sum_div, ENNReal.ofReal_sum_of_nonneg]
    · refine Finset.sum_congr rfl fun S _ => ?_
      rw [hπ ε S, mul_div_assoc, ENNReal.ofReal_mul (modelPrior_nonneg _ S)]
    · intro S _
      exact div_nonneg (mul_nonneg (modelPrior_nonneg _ S) (hmc0 ε S)) (hf0 ε).le
  simp_rw [hterm]
  exact Finset.measurable_sum _ fun S _ => (hmodel S).const_mul _

/-- **[P1] `lem:den` with `R_n` replaced by `ρ′ ≤ B`** (X.md l.147–148): with `E′ = ‖e‖²`, `N = n − 1`,
`m^c_{b₊}(S₀)/f₀(y_c) ≥ D_{S₀}^{−1/2} c_IG n^{−1/2} exp(−Λ″)`,
`Λ″ = |E′ − N|/(2√n) + E′/(2n) + B/2` (`σ = 1`). Deterministic in `ε` (uses `Q^c_{S₀} ≤ ‖e‖² + ρ′`,
`lem:slab`, and `ρ′ = (‖μ‖² + ‖θ*‖²)/n ≤ B`). -/
theorem lemDenRho (hn : 3 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) {M M' : ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M) (hth : ∑ j, thetaVec (DX X) β j ^ 2 ≤ n * M')
    (ε : Fin n → ℝ) (hsy : 0 < sy (noiseData X β ε)) :
    DS (noiseData X β ε) (suppF β) ^ (-(1 : ℝ) / 2) * cIG M * (n : ℝ) ^ (-(1 : ℝ) / 2) *
        Real.exp (-(|(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + (eC ε ⬝ᵥ eC ε) / (2 * n)
          + (M + M') / 2)) ≤
      mcB (noiseData X β ε) (bplus M) (suppF β) / f0 n ε := by
  have hn1 : 1 ≤ n := by omega
  have hn2 : 2 ≤ n := by omega
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn1
  have hM : 0 ≤ M := by
    have : 0 ≤ ∑ i, muVec (DX X) β i ^ 2 := Finset.sum_nonneg fun i _ => sq_nonneg _
    nlinarith
  have hM' : 0 ≤ M' := by
    have : 0 ≤ ∑ j, thetaVec (DX X) β j ^ 2 := Finset.sum_nonneg fun i _ => sq_nonneg _
    nlinarith
  have hQ0 : 0 ≤ Qc (noiseData X β ε) (suppF β) := by
    have := QS_nonneg hn1 (noiseData X β ε) (suppF β); unfold Qc; positivity
  have hE0 : 0 ≤ eC ε ⬝ᵥ eC ε := dotProduct_self_nonneg' _
  have hQE := Qc_le_den hn2 X β hnc hmu hth ε
  have key := den_analytic hn2 hM (B := M + M') (E := eC ε ⬝ᵥ eC ε)
    (Q := Qc (noiseData X β ε) (suppF β)) (by linarith) hE0 hQ0 hQE
  have hD := DS_pos (noiseData X β ε) (suppF β)
  have hDp : 0 < DS (noiseData X β ε) (suppF β) ^ (-(1 : ℝ) / 2) := by positivity
  have e : mcB (noiseData X β ε) (bplus M) (suppF β) / f0 n ε =
      DS (noiseData X β ε) (suppF β) ^ (-(1 : ℝ) / 2) *
      (((2 * bplus M) ^ (a0 + 1 / 2) * Real.Gamma (nuPost n) /
          (Real.pi ^ (((n : ℝ) - 1) / 2) * Real.Gamma (a0 + 1 / 2))
          * (2 * bplus M + Qc (noiseData X β ε) (suppF β)) ^ (-(nuPost n))) /
        ((2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-(eC ε ⬝ᵥ eC ε) / 2))) := by
    unfold mcB cmarg f0
    ring
  rw [e]
  have := mul_le_mul_of_nonneg_left key hDp.le
  calc _ = DS (noiseData X β ε) (suppF β) ^ (-(1 : ℝ) / 2) *
        (cIG M * (n : ℝ) ^ (-(1 : ℝ) / 2) *
          Real.exp (-(|(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + (eC ε ⬝ᵥ eC ε) / (2 * n)
            + (M + M') / 2))) := by
        ring_nf
    _ ≤ _ := this

end SmcBvs.LX
