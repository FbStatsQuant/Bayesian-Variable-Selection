import SmcBvs.Dist.LemmaX.SizeTail
import SmcBvs.Dist.LemmaX.FarAux

/-!
# Lemma X §5 (X3): small far models

Source: `X.md` §5 (l.154–163). `Far = {S ∈ Ω : |S| ≤ d_t, L_S > Λ t}` (`σ = 1`). On `𝓔_t`: by (N3), (E4) and
`M_S ⪯ P_S`, `Q_S ≥ L_S − 2√(2C_x t L_S) + ‖e‖² − C_P t`; `Q_{S₀} ≤ ‖e‖² + B`; hence `Q_S − Q_{S₀} ≥ Λ t/4`,
`ν log(1 + Δ/(2b + Q_{S₀})) ≥ 3t` (conditions (e), `Λ ≥ 48/log 2`), and with `D_S ≥ 1`, `D_{S₀} ≤ (n+1)^{s₀}`,
`Σ_Ω w(|S|)/w(s₀) ≤ 2(2p)^{s₀}`: `π(Far) ≤ 2(2p)^{s₀}(n+1)^{s₀/2}e^{−3t} ≤ e^{−t}`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

/-- **`π(Far) ≤ e^{−t}` on `𝓔_t`, `n ≥ n₀`** (X.md l.163). -/
theorem far_det {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hE : NoiseEv P n p X β t ε)
    (hC : NoiseCons P n p X β t ε) :
    postProb (noiseData X β ε)
        (fun S _ _ => S.card ≤ dt n (supSize β) t ∧ P.Lam * t < Lpop X β S) ≤ Real.exp (-t) := by
  classical
  have hn9 := h.nine_le
  have hn : 3 ≤ n := by omega
  have hn1 : 1 ≤ n := by omega
  have hn2 : 2 ≤ n := by omega
  have hp : 1 ≤ p := by have := h.two_le_p; omega
  have ht128 := h.t_ge
  have ht0 : 0 < t := by linarith
  have hS0 := h.suppF_mem_Omega ε
  obtain ⟨hE21, hE22⟩ := hC.E2
  have hsy0 : 0 ≤ sy (noiseData X β ε) := Real.sqrt_nonneg _
  have hsy : 0 < sy (noiseData X β ε) := by
    by_contra hc
    have h0 : sy (noiseData X β ε) = 0 := le_antisymm (not_lt.1 hc) hsy0
    rw [h0] at hE21; norm_num at hE21
  have hb0 := b0_pos
  set D := noiseData X β ε with hD
  set 𝒜 : Finset (Fin p) → Prop := fun S => S.card ≤ dt n (supSize β) t ∧ P.Lam * t < Lpop X β S with h𝒜
  refine le_trans (le_of_eq (post_model_eq hn D hsy 𝒜)) ?_
  -- positivity of the scale `2b`
  have h2b : 0 < 2 * (b0 * sy D ^ 2) := by positivity
  have hQc0 : ∀ S, 0 ≤ Qc D S := fun S => by
    have := QS_nonneg hn1 D S; unfold Qc; positivity
  have hW : ∀ S, 0 < 2 * (b0 * sy D ^ 2) + Qc D S := fun S => by linarith [hQc0 S]
  have hell0 : ∀ S, 0 ≤ ell D S := fun S => by
    unfold ell
    have h1 := modelPrior_nonneg D S
    have h2 := DS_pos D S
    have h3 := hW S
    positivity
  set S0 := suppF β with hS0def
  set W0 := 2 * (b0 * sy D ^ 2) + Qc D S0 with hW0def
  have hW0 : 0 < W0 := hW S0
  have hπ0 : 0 < modelPrior D S0 := modelPrior_pos_of_mem hS0
  have hDpos := DS_pos D S0
  have hell0S0 : 0 < ell D S0 := by
    unfold ell
    have h3 := hW S0
    positivity
  -- the bound `W₀ ≤ 2N`
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by
    have : (9 : ℝ) ≤ n := by exact_mod_cast hn9
    linarith
  have hE1 := hC.E1
  have hnb := Setting.nbounds h
  have hEhi : eC ε ⬝ᵥ eC ε ≤ ((n : ℝ) - 1) * (1 + eps1 n t) := by
    have := (abs_le.1 hE1).2
    have h2 : (eC ε ⬝ᵥ eC ε) / ((n : ℝ) - 1) ≤ 1 + eps1 n t := by linarith
    rw [div_le_iff₀ hN] at h2; linarith
  have hQ0 := Qc_le_den hn2 X β h.nonconst h.mu_le h.theta_le ε
  have h2bb : 2 * (b0 * sy D ^ 2) ≤ P.bbar := by
    unfold Par.bbar b0; nlinarith
  have hW0le : W0 ≤ 2 * ((n : ℝ) - 1) := by
    have := hnb.2.2.2.1
    unfold Par.B at this
    rw [hW0def]
    linarith
  have hLam : 0 < P.Lam := P.Lam_pos
  have hΛn : P.Lam * t ≤ 8 * n := by
    have := hnb.2.2.2.2
    rw [le_div_iff₀ hLam] at this
    linarith
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hΛlog : 48 ≤ P.Lam * Real.log 2 := by
    have h1 : 48 / Real.log 2 ≤ P.Lam := by
      unfold Par.Lam; exact le_trans (le_max_right _ _) (le_max_right _ _)
    rw [div_le_iff₀ hl2] at h1; exact h1
  have hν : (n : ℝ) / 2 ≤ nuPost n := by unfold nuPost a0; linarith
  have hCx : 0 ≤ P.Cx := by unfold Par.Cx Cd; have := P.hA; nlinarith
  -- `D_{S₀}`
  have hDpow := DS_le_pow D S0
  have hDm : Real.exp (-((S0.card : ℝ) / 2 * Real.log ((n : ℝ) + 1))) ≤ DS D S0 ^ (-(1 : ℝ) / 2) := by
    rw [Real.rpow_def_of_pos hDpos]
    apply Real.exp_le_exp.2
    have h1 : Real.log (DS D S0) ≤ (S0.card : ℝ) * Real.log ((n : ℝ) + 1) := by
      have := Real.log_le_log hDpos hDpow
      rwa [Real.log_pow] at this
    linarith
  -- prior at `S₀`
  have hs0 : S0.card ≤ capK n p := h.omega_card ε hS0
  have hK : capK n p ≤ p := min_le_left _ _
  have hϖ0 : 1 / (2 * (2 * (p : ℝ)) ^ S0.card) ≤ modelPrior D S0 := by
    have := lem_prior_d (n := n) hp hs0
    unfold modelPrior; rw [h.pret_eq ε]; exact this
  -- the final numerical bound
  have hfar := far_arith (n := n) (p := p) (s0 := S0.card) (t := t) (A := P.A) hn2 hp P.hA h.log_p_le
    h.far_cond1 h.far_cond2
  -- pointwise bound on the far models
  set c' : ℝ := Real.exp (-3 * t) * W0 ^ (-(nuPost n)) with hc'
  have hc'0 : 0 ≤ c' := by
    have := Real.exp_pos (-3 * t); rw [hc']; positivity
  have hpt : ∀ S ∈ Omega D, 𝒜 S → ell D S ≤ modelPrior D S * c' := by
    intro S hS hA
    · 
      obtain ⟨hd, hLS⟩ := hA
      have hKS := h.omega_card ε hS
      have hle : S.card ≤ mn n p β t := le_mn h hKS hd
      have hN3 := hE.N3 S hle
      obtain ⟨hE4a, hE4b⟩ := hC.E4 S hS hd
      have hlow := Qc_ge_far hn2 X β S ε
      have hΛ1 : 32 * P.Cx ≤ P.Lam := by
        unfold Par.Lam; exact le_trans (le_max_left _ _) (le_trans (le_max_left _ _) (le_refl _))
      have hΛ2 : 8 * P.CP ≤ P.Lam := by
        unfold Par.Lam
        exact le_trans (le_max_right _ _) (le_trans (le_max_left _ _) (le_refl _))
      have hΛ3 : 8 * (P.M + P.M') ≤ P.Lam := by
        have : 8 * P.B ≤ P.Lam := by
          unfold Par.Lam
          exact le_trans (le_max_left _ _) (le_max_right _ _)
        unfold Par.B at this; exact this
      have hgap := far_gap (L := Lpop X β S) (E := eC ε ⬝ᵥ eC ε) (Pj := projSq (Aof (DX X) S) ε)
        (c := ε ⬝ᵥ ((1 - Msmooth n (Aof (DX X) S)) *ᵥ muVec (DX X) β)) (QS := Qc D S) (Q0 := Qc D S0)
        (B := P.M + P.M') (t := t) (Λ := P.Lam) (CPv := P.CP) (Cx := P.Cx) (x := xk p t S.card)
        hlow hN3 hE4b hE4a hLS hQ0 hΛ1 hΛ2 hΛ3 (by linarith) hCx hLam
      have hgain := gain_arith (W0 := W0) (Δ := Qc D S - Qc D S0) (ν := nuPost n) (N := (n : ℝ) - 1)
        (n := n) (t := t) (Λ := P.Lam) hW0 hN hW0le (by linarith) hν (by linarith) hΛn hΛlog ht0.le hLam
      have hWS : 2 * (b0 * sy D ^ 2) + Qc D S = W0 + (Qc D S - Qc D S0) := by rw [hW0def]; ring
      have hD1 : 1 ≤ DS D S := one_le_Dfac n (Aof D S)
      have hD1' : DS D S ^ (-(1 : ℝ) / 2) ≤ 1 :=
        Real.rpow_le_one_of_one_le_of_nonpos hD1 (by norm_num)
      have hπS := modelPrior_nonneg D S
      unfold ell
      rw [hWS]
      have h1 : modelPrior D S * DS D S ^ (-(1 : ℝ) / 2) ≤ modelPrior D S * 1 :=
        mul_le_mul_of_nonneg_left hD1' hπS
      have h2 : 0 ≤ (W0 + (Qc D S - Qc D S0)) ^ (-(nuPost n)) :=
        Real.rpow_nonneg (by rw [← hWS]; exact (hW S).le) _
      calc modelPrior D S * DS D S ^ (-(1 : ℝ) / 2) * (W0 + (Qc D S - Qc D S0)) ^ (-(nuPost n))
          ≤ modelPrior D S * 1 * (Real.exp (-3 * t) * W0 ^ (-(nuPost n))) :=
            mul_le_mul h1 hgain h2 (by positivity)
        _ = modelPrior D S * c' := by rw [hc']; ring
  have hsum : ∀ (inst : DecidablePred 𝒜), ∑ S ∈ @Finset.filter _ 𝒜 inst (Omega D), ell D S ≤ c' := by
    intro inst
    rw [Finset.sum_filter]
    calc ∑ S ∈ Omega D, (if 𝒜 S then ell D S else 0) ≤ ∑ S ∈ Omega D, modelPrior D S * c' := by
          refine Finset.sum_le_sum fun S hS => ?_
          by_cases hA : 𝒜 S
          · rw [if_pos hA]; exact hpt S hS hA
          · rw [if_neg hA]; exact mul_nonneg (modelPrior_nonneg D S) hc'0
      _ = c' := by rw [← Finset.sum_mul, sum_modelPrior_Omega h ε, one_mul]
  have hden : ell D S0 ≤ ∑ S ∈ Omega D, ell D S :=
    Finset.single_le_sum (f := ell D) (fun S _ => hell0 S) hS0
  -- compare `c'` with `e^{-t} ℓ(S₀)`
  have hc'le : c' ≤ Real.exp (-t) * ell D S0 := by
    have hell_eq : ell D S0 = modelPrior D S0 * DS D S0 ^ (-(1 : ℝ) / 2) * W0 ^ (-(nuPost n)) := rfl
    have hWp : 0 < W0 ^ (-(nuPost n)) := Real.rpow_pos_of_pos hW0 _
    have hED : 0 < Real.exp (-((S0.card : ℝ) / 2 * Real.log ((n : ℝ) + 1))) := Real.exp_pos _
    have hpow : 0 < (2 * (p : ℝ)) ^ S0.card := by
      have : (0 : ℝ) < p := by exact_mod_cast hp
      positivity
    -- `e^{-3t} ≤ e^{-t} ϖ₀ E_D`
    have key : Real.exp (-3 * t) ≤ Real.exp (-t) * (modelPrior D S0 *
        Real.exp (-((S0.card : ℝ) / 2 * Real.log ((n : ℝ) + 1)))) := by
      have h1 : Real.exp (-t) * (1 / (2 * (2 * (p : ℝ)) ^ S0.card) *
          Real.exp (-((S0.card : ℝ) / 2 * Real.log ((n : ℝ) + 1)))) ≤
          Real.exp (-t) * (modelPrior D S0 * Real.exp (-((S0.card : ℝ) / 2 * Real.log ((n : ℝ) + 1)))) := by
        gcongr
      refine le_trans ?_ h1
      -- `e^{-3t} ≤ e^{-t} E_D / (2 (2p)^{s₀})` ⟺ the far arithmetic
      have hexpn : Real.exp (-((S0.card : ℝ) / 2 * Real.log ((n : ℝ) + 1))) =
          (Real.exp ((S0.card : ℝ) / 2 * Real.log ((n : ℝ) + 1)))⁻¹ := by
        rw [Real.exp_neg]
      have hE0 : 0 < Real.exp ((S0.card : ℝ) / 2 * Real.log ((n : ℝ) + 1)) := Real.exp_pos _
      have hexp3 : Real.exp (-3 * t) = Real.exp (-t) * Real.exp (-2 * t) := by
        rw [← Real.exp_add]; congr 1; ring
      rw [hexp3, hexpn]
      have : Real.exp (-2 * t) ≤ 1 / (2 * (2 * (p : ℝ)) ^ S0.card) *
          (Real.exp ((S0.card : ℝ) / 2 * Real.log ((n : ℝ) + 1)))⁻¹ := by
        have e1 : 1 / (2 * (2 * (p : ℝ)) ^ S0.card) *
            (Real.exp ((S0.card : ℝ) / 2 * Real.log ((n : ℝ) + 1)))⁻¹ =
            1 / (2 * (2 * (p : ℝ)) ^ S0.card * Real.exp ((S0.card : ℝ) / 2 * Real.log ((n : ℝ) + 1))) := by
          rw [one_div, one_div, ← mul_inv]
        rw [e1, le_div_iff₀ (by positivity)]
        calc Real.exp (-2 * t) * (2 * (2 * (p : ℝ)) ^ S0.card *
              Real.exp ((S0.card : ℝ) / 2 * Real.log ((n : ℝ) + 1)))
            = 2 * (2 * (p : ℝ)) ^ S0.card * Real.exp ((S0.card : ℝ) / 2 * Real.log ((n : ℝ) + 1)) *
              Real.exp (-2 * t) := by ring
          _ ≤ 1 := hfar
      exact mul_le_mul_of_nonneg_left this (Real.exp_pos _).le
    calc c' = Real.exp (-3 * t) * W0 ^ (-(nuPost n)) := rfl
      _ ≤ Real.exp (-t) * (modelPrior D S0 * Real.exp (-((S0.card : ℝ) / 2 * Real.log ((n : ℝ) + 1)))) *
          W0 ^ (-(nuPost n)) := mul_le_mul_of_nonneg_right key hWp.le
      _ ≤ Real.exp (-t) * (modelPrior D S0 * DS D S0 ^ (-(1 : ℝ) / 2)) * W0 ^ (-(nuPost n)) := by
          gcongr
      _ = Real.exp (-t) * ell D S0 := by rw [hell_eq]; ring
  rw [div_le_iff₀ (lt_of_lt_of_le hell0S0 hden)]
  calc _ ≤ c' := hsum _
    _ ≤ Real.exp (-t) * ell D S0 := hc'le
    _ ≤ Real.exp (-t) * ∑ S ∈ Omega D, ell D S :=
        mul_le_mul_of_nonneg_left hden (Real.exp_pos _).le

end SmcBvs.LX
