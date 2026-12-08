import SmcBvs.Dist.LemmaX.Moment
import SmcBvs.Dist.LemmaX.SizeAux

/-!
# Lemma X §4 (X4(a)): sizes above `m_n(t)`

Source: `X.md` §4 (l.138–152): the event `𝓕₁ = {N_m ≤ e^t ϖ(|S| > m)}` (`lem:num` + Markov); on `𝓔_t ∩ 𝓕₁`,
`thm:Ta` + the denominator bound `lem:den` (`ρ′` version) + the prior ratio `R_m` give `π(|S| > m) ≤ e^{−1.5t}`
(uses `(E1)`/(N1) for `Λ″ ≤ t/2 + 1 + B/2`, `(E2)` for `𝓑_n`, `lem:prior`(c) proof line `Σ_{k>m} q_k ≤ 2^{−m}`,
`D_{S₀} ≤ (n+1)^{s₀}`, `t ≥ 16`, `n ≥ 16`, and condition (g)).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

open Classical in
/-- The event `𝓕₁ = {N_m ≤ e^t ϖ(|S| > m)}`, `m = m_n(t)` (X.md l.143). -/
def F1ev (n p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (t : ℝ) (ε : Fin n → ℝ) : Prop :=
  Nm (noiseData X β ε) ε (fun S => mn n p β t < S.card) ≤
    Real.exp t * ∑ S ∈ (Omega (noiseData X β ε)).filter (fun S => mn n p β t < S.card),
      modelPrior (noiseData X β ε) S

/-- **`P(𝓕₁ᶜ) ≤ e^{−t}`** (X.md l.143): Markov from `lemNum` (`E N_m = ϖ(|S| > m)`). (Measurability of
`ε ↦ N_m` is elementary: a continuous function of `ε` on the model sets.) -/
theorem F1_prob {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) :
    stdGaussPi n {ε | ¬ F1ev n p X β t ε} ≤ ENNReal.ofReal (Real.exp (-t)) := by
  classical
  have hn : 3 ≤ n := by have := h.nine_le; omega
  set 𝒜 : Finset (Fin p) → Prop := fun S => mn n p β t < S.card with h𝒜
  set c : ℝ := ∑ S ∈ (Omega (noiseData X β 0)).filter 𝒜, modelPrior (noiseData X β 0) S with hc
  have hc0 : 0 ≤ c := Finset.sum_nonneg fun S _ => modelPrior_nonneg _ S
  have hnum : ∫⁻ ε, ENNReal.ofReal (Nm (noiseData X β ε) ε 𝒜) ∂(stdGaussPi n) = ENNReal.ofReal c := by
    rw [hc]; convert lemNum hn X β 𝒜
  have hmeas := Nm_measurable hn X β 𝒜
  have hset : {ε | ¬ F1ev n p X β t ε} ⊆
      {ε | Real.exp t * c < Nm (noiseData X β ε) ε 𝒜} := by
    intro ε hε
    exact not_le.1 hε
  rcases hc0.eq_or_lt with hc00 | hcpos
  · -- `c = 0`
    rw [← hc00, ENNReal.ofReal_zero] at hnum
    have hae := (lintegral_eq_zero_iff hmeas).1 hnum
    refine le_trans (measure_mono hset) ?_
    have : stdGaussPi n {ε | Real.exp t * c < Nm (noiseData X β ε) ε 𝒜} = 0 := by
      refine measure_mono_null (fun ε hε => ?_) (ae_iff.1 hae)
      simp only [Set.mem_setOf_eq, Pi.zero_apply] at hε ⊢
      rw [← hc00, mul_zero] at hε
      exact (ENNReal.ofReal_pos.2 hε).ne'
    rw [this]; exact bot_le
  · -- Markov
    have hmark := mul_meas_ge_le_lintegral₀ (hmeas.aemeasurable (μ := stdGaussPi n)) (ENNReal.ofReal (Real.exp t * c))
    rw [hnum] at hmark
    have hsub : {ε | Real.exp t * c < Nm (noiseData X β ε) ε 𝒜} ⊆
        {ε | ENNReal.ofReal (Real.exp t * c) ≤ ENNReal.ofReal (Nm (noiseData X β ε) ε 𝒜)} := by
      intro ε hε
      exact ENNReal.ofReal_le_ofReal (le_of_lt hε)
    have hpos : 0 < ENNReal.ofReal (Real.exp t * c) := ENNReal.ofReal_pos.2 (by positivity)
    have h1 : ENNReal.ofReal c = ENNReal.ofReal (Real.exp t * c) * ENNReal.ofReal (Real.exp (-t)) := by
      rw [← ENNReal.ofReal_mul (by positivity)]
      congr 1
      rw [mul_comm, ← mul_assoc, ← Real.exp_add]; simp
    rw [h1] at hmark
    have := (ENNReal.mul_le_mul_iff_right hpos.ne' ENNReal.ofReal_ne_top).1
      (le_trans (by gcongr) hmark)
    exact le_trans (measure_mono hset) (le_trans (measure_mono hsub) this)

/-- **X.md §4 Assembly**: on `𝓔_t ∩ 𝓕₁`, `Π(|S| > m_n(t) | y) ≤ e^{−1.5t}`, from `thmTa` (with `Bev` from
`(E2)`), `lemDenRho`, `F1ev`, the prior ratio `R_m ≤ 2(2p)^{s₀}2^{−m}` and `(g)`. -/
theorem sizeTail_det {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hE : NoiseEv P n p X β t ε)
    (hC : NoiseCons P n p X β t ε) (hF : F1ev n p X β t ε) :
    postProb (noiseData X β ε) (fun S _ _ => mn n p β t < S.card) ≤ Real.exp (-(3 / 2) * t) := by
  classical
  have hn9 := h.nine_le
  have hn : 3 ≤ n := by omega
  have hp : 1 ≤ p := by have := h.two_le_p; omega
  have hn' : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have ht128 := h.t_ge
  have ht0 : 0 < t := by linarith
  have hS0 := h.suppF_mem_Omega ε
  -- scale event
  obtain ⟨hE21, hE22⟩ := hC.E2
  have hsy0 : 0 ≤ sy (noiseData X β ε) := Real.sqrt_nonneg _
  have hsy : 0 < sy (noiseData X β ε) := by
    by_contra hc
    have h0 : sy (noiseData X β ε) = 0 := le_antisymm (not_lt.1 hc) hsy0
    rw [h0] at hE21; norm_num at hE21
  have hb0 := b0_pos
  have hBev : Bev (noiseData X β ε) P.M := by
    refine ⟨?_, ?_⟩
    · unfold bminus; nlinarith
    · unfold bplus; nlinarith [P.hM]
  have hth := thmTa hn (noiseData X β ε) hsy hBev hS0 (fun S => mn n p β t < S.card)
  have hexp : 0 < Real.exp (-(3 / 2) * t) := Real.exp_pos _
  -- case `m = K`: no model above the cap
  have hmem := fun S => @Finset.mem_filter (Finset (Fin p)) (fun S => mn n p β t < S.card)
    (fun a => Classical.propDecidable _) (Omega (noiseData X β ε)) S
  by_cases hK : mn n p β t < capK n p
  swap
  · refine le_trans hth ?_
    rw [Finset.sum_eq_zero (fun S hS => ?_)]
    · simp only [mul_zero, zero_div]; exact hexp.le
    · exfalso
      obtain ⟨hS1, hS2⟩ := (hmem S).1 hS
      have := card_le_capK_of_mem ε h.nonconst hS1
      omega
  -- main case: `m = s₀ + ⌈x / log 2⌉ < K`
  have hF' := hF
  unfold F1ev at hF'
  set s0 : ℕ := (suppF β).card with hs0
  have hmn : mn n p β t = s0 + ⌈((s0 : ℝ) * Real.log (2 * p) + (((s0 : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1)
      + 3 * t) / Real.log 2⌉₊ := by
    unfold mn mcut at hK ⊢
    have hs : supSize β = s0 := rfl
    rw [hs] at hK ⊢
    have h1 : s0 + ⌈((s0 : ℝ) * Real.log (2 * p) + (((s0 : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1)
      + 3 * t) / Real.log 2⌉₊ < capK n p := by
      by_contra hc
      rw [min_eq_left (not_lt.1 hc)] at hK
      exact lt_irrefl _ hK
    exact min_eq_right h1.le
  -- bridge the `Decidable` instances (classical in `thmTa`/`Nm`, `Nat.decLt` here)
  have hth' : postProb (noiseData X β ε) (fun S _ _ => mn n p β t < S.card) ≤
      kappa P.M ^ 2 * (∑ S ∈ (Omega (noiseData X β ε)).filter (fun S => mn n p β t < S.card),
        modelPrior (noiseData X β ε) S * mcB (noiseData X β ε) bminus S) /
      (modelPrior (noiseData X β ε) (suppF β) * mcB (noiseData X β ε) (bplus P.M) (suppF β)) := by
    convert hth using 5
  have hF'' : (∑ S ∈ (Omega (noiseData X β ε)).filter (fun S => mn n p β t < S.card),
        modelPrior (noiseData X β ε) S * mcB (noiseData X β ε) bminus S) / f0 n ε ≤
      Real.exp t * ∑ S ∈ (Omega (noiseData X β ε)).filter (fun S => mn n p β t < S.card),
        modelPrior (noiseData X β ε) S := by
    unfold Nm at hF'
    convert hF' using 3
    ext S; simp
  have hn1 : 1 ≤ n := by omega
  have hf0 : 0 < f0 n ε := by unfold f0; positivity
  have hπ0 : 0 < modelPrior (noiseData X β ε) (suppF β) := modelPrior_pos_of_mem hS0
  have hκ : 0 < kappa P.M ^ 2 := by
    have hbm : 0 < bminus := by unfold bminus; positivity
    have hbp : 0 < bplus P.M := bplus_pos P.hM
    have : 0 < kappa P.M := Real.rpow_pos_of_pos (div_pos hbp hbm) _
    positivity
  have hcI : 0 < cIG P.M := cIG_pos P.hM
  -- the numerator bound from `𝓕₁`
  have hI : (∑ S ∈ (Omega (noiseData X β ε)).filter (fun S => mn n p β t < S.card),
        modelPrior (noiseData X β ε) S * mcB (noiseData X β ε) bminus S) ≤
      Real.exp t * (∑ S ∈ (Omega (noiseData X β ε)).filter (fun S => mn n p β t < S.card),
        modelPrior (noiseData X β ε) S) * f0 n ε := by
    have := (div_le_iff₀ hf0).1 hF''
    linarith
  -- the prior ratio
  have hPm := prior_tail_le h ε (mn n p β t)
  -- the denominator
  have hden := lemDenRho hn X β h.nonconst h.mu_le h.theta_le ε hsy
  have hden' := (le_div_iff₀ hf0).1 hden
  -- `Λ″`
  have hN1 := hE.N1
  have hE1 := hC.E1
  have hnb := (Setting.nbounds h).1
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by
    have : (9 : ℝ) ≤ n := by exact_mod_cast hn9
    linarith
  have hE2n : eC ε ⬝ᵥ eC ε ≤ 2 * n := by
    have h12 : 0 ≤ 12 * t / ((n : ℝ) - 1) := by positivity
    have heps : eps1 n t ≤ 1 / 2 := by linarith
    have := (abs_le.1 (hE1.trans heps)).2
    have h2 : (eC ε ⬝ᵥ eC ε) / ((n : ℝ) - 1) ≤ 3 / 2 := by linarith
    rw [div_le_iff₀ hN] at h2
    linarith
  have htn := h.t_hi
  have hlam := lam_bound (E := eC ε ⬝ᵥ eC ε) hn1 (by linarith) htn hE2n hN1
  -- `D_{S₀}`
  have hDpow := DS_le_pow (noiseData X β ε) (suppF β)
  have hDpos := DS_pos (noiseData X β ε) (suppF β)
  have hDm : Real.exp (-((s0 : ℝ) / 2 * Real.log ((n : ℝ) + 1))) ≤
      DS (noiseData X β ε) (suppF β) ^ (-(1 : ℝ) / 2) := by
    rw [Real.rpow_def_of_pos hDpos]
    apply Real.exp_le_exp.2
    have h1 : Real.log (DS (noiseData X β ε) (suppF β)) ≤ (s0 : ℝ) * Real.log ((n : ℝ) + 1) := by
      have := Real.log_le_log hDpos hDpow
      rwa [Real.log_pow] at this
    linarith
  -- the size cut
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hm : (s0 : ℝ) * Real.log 2 + ((s0 : ℝ) * Real.log (2 * p) + (((s0 : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1)
      + 3 * t) ≤ (mn n p β t : ℝ) * Real.log 2 := by
    have hc := Nat.le_ceil (((s0 : ℝ) * Real.log (2 * p) + (((s0 : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1)
      + 3 * t) / Real.log 2)
    have := (div_le_iff₀ hl2).1 hc
    rw [hmn]; push_cast; nlinarith
  have hg : 2 * (kappa P.M ^ 2 / cIG P.M) * Real.exp (1 + P.B / 2) ≤ Real.sqrt n :=
    (P.n0_spec h.n0_le).2.2.2.2
  have hta := tail_arith (n := n) (p := p) (s0 := s0) (m := mn n p β t) (t := t) (B := P.B)
    (Λ := |(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + (eC ε ⬝ᵥ eC ε) / (2 * n)
      + (P.M + P.M') / 2)
    (Dm := DS (noiseData X β ε) (suppF β) ^ (-(1 : ℝ) / 2)) hn1 hp hκ hcI hm hDm
    (by unfold Par.B; linarith) hg
  -- assemble
  set Pm := (∑ S ∈ (Omega (noiseData X β ε)).filter (fun S => mn n p β t < S.card),
        modelPrior (noiseData X β ε) S) with hPmdef
  set I := (∑ S ∈ (Omega (noiseData X β ε)).filter (fun S => mn n p β t < S.card),
        modelPrior (noiseData X β ε) S * mcB (noiseData X β ε) bminus S) with hIdef
  set L0 := DS (noiseData X β ε) (suppF β) ^ (-(1 : ℝ) / 2) * cIG P.M * (n : ℝ) ^ (-(1 : ℝ) / 2) *
    Real.exp (-(|(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + (eC ε ⬝ᵥ eC ε) / (2 * n)
      + (P.M + P.M') / 2)) with hL0
  set R : ℝ := 2 * (2 * (p : ℝ)) ^ s0 * (2⁻¹ : ℝ) ^ (mn n p β t) with hR
  have hmcpos : 0 < mcB (noiseData X β ε) (bplus P.M) (suppF β) := by
    have hnr : 0 < (n : ℝ) ^ (-(1 : ℝ) / 2) := Real.rpow_pos_of_pos (by linarith) _
    have : 0 < L0 * f0 n ε := by
      rw [hL0]; positivity
    linarith
  have hR0 : 0 ≤ R := by rw [hR]; positivity
  refine hth'.trans ?_
  rw [div_le_iff₀ (mul_pos hπ0 hmcpos)]
  have hexpt := Real.exp_pos t
  calc kappa P.M ^ 2 * I ≤ kappa P.M ^ 2 * (Real.exp t * Pm * f0 n ε) :=
        mul_le_mul_of_nonneg_left hI hκ.le
    _ ≤ kappa P.M ^ 2 * (Real.exp t * (modelPrior (noiseData X β ε) (suppF β) * R) * f0 n ε) := by
        gcongr
    _ = modelPrior (noiseData X β ε) (suppF β) * f0 n ε * (kappa P.M ^ 2 * Real.exp t * R) := by ring
    _ ≤ modelPrior (noiseData X β ε) (suppF β) * f0 n ε * (Real.exp (-(3 / 2) * t) * L0) := by
        gcongr
    _ = Real.exp (-(3 / 2) * t) * (modelPrior (noiseData X β ε) (suppF β) * (L0 * f0 n ε)) := by ring
    _ ≤ Real.exp (-(3 / 2) * t) * (modelPrior (noiseData X β ε) (suppF β) *
          mcB (noiseData X β ε) (bplus P.M) (suppF β)) := by
        gcongr

end SmcBvs.LX
