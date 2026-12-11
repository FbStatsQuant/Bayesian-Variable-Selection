import SmcBvs.ThmM.Statement
import SmcBvs.ThmM.PopM0
import SmcBvs.ThmM.ScoreF1
import SmcBvs.ThmM.LimitsF2
import SmcBvs.ThmS.Summaries

/-!
# Theorem 3 (`thm:mis`), part (ii): inclusion `Π(S ⊇ S₀^𝒞 ∣ Dₙ^𝒞) → 1` on `Ω₀`

Manuscript: `appendix/A3_thm3.tex` §`A3:sec-ii` (l.297–320).

## Contents
* `eventually_not_exceptional_of_mem_Omega0` — on `Ω₀`, eventually no data set is exceptional
  (Lemma `A3:F2`(a) + `isRegular_not_exceptional`).
* `scoreW_pos`, `log_scoreW` — the unnormalised model score is positive and its logarithm splits as in eq. `A3:post`.
* `log_postModel_le` — eq. `A3:logodds`, comparing a model with any reference model.
* `tendsto_postModel_zero_of_not_superset` — for every `S ⊉ S₀^𝒞`, `Π(S ∣ Dₙ^𝒞) → 0` on `Ω₀` (eq. `A3:ex`).
* `postProb_model_eq_sum`, `postProb_univ_eq_one` — `Π(B ∣ D) = ∑_{S ∈ B} Π(S ∣ D)` when `Ω = 2^{[k]}`.
* `thm_mis_partII` — **Theorem `thm:mis`(ii)**: on `Ω₀`, `Π(S ⊇ S₀^𝒞 ∣ Dₙ^𝒞) → 1`.

All hypotheses are explicit binders; no `variable` blocks, no `Fact`/`IsProbabilityMeasure` instances (the only
instance arguments are `DecidablePred` for a finite `filter`).  Only the standard axioms.
-/

noncomputable section
open scoped BigOperators ENNReal Topology
open MeasureTheory Filter

namespace SmcBvs.ThmM

/-! ## Eventually not exceptional -/

/-- On `Ω₀`, from some index on every data set `Dₙ^𝒞` is regular, hence not exceptional. -/
theorem eventually_not_exceptional_of_mem_Omega0 {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) {ω : Ω} (hω : ω ∈ Omega0 Q P Z hA8a) :
    ∀ᶠ n : ℕ in atTop, ¬ Exceptional (prefixData Z n ω) := by
  obtain ⟨N0, hN0⟩ := lemma_F2_a Q P Z hA8a hω
  filter_upwards [eventually_ge_atTop N0] with n hn
  exact isRegular_not_exceptional (hN0 n hn).1 hA8a.k_ge_two

/-! ## The model score -/

theorem wPrior_card_pos (k : ℕ) (S : Finset (Fin k)) : 0 < wPrior k S.card := by
  refine wPrior_pos k S.card ?_
  have h : S.card ≤ k := by simpa using Finset.card_le_univ S
  omega

/-- The unnormalised model score `w(|S|) D_S^{-1/2} (2b₀ + Q_S)^{-ν}` is positive (`n ≥ 1`). -/
theorem scoreW_pos {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) (S : Finset (Fin k)) : 0 < scoreW D S := by
  have h1 := wPrior_card_pos k S
  have h2 : 0 < DS D S ^ (-(1 : ℝ) / 2) := Real.rpow_pos_of_pos (DS_pos D S) _
  have h3 : 0 < 2 * b0 + QS D S := by
    have := QS_nonneg hn D S
    have := b0_pos
    linarith
  have h4 : 0 < (2 * b0 + QS D S) ^ (-(nuPost n)) := Real.rpow_pos_of_pos h3 _
  unfold scoreW
  exact mul_pos (mul_pos h1 h2) h4

/-- `log` of the model score, split as in the display of l.301–303. -/
theorem log_scoreW {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) (S : Finset (Fin k)) :
    Real.log (scoreW D S) = Real.log (wPrior k S.card) - (1 / 2 : ℝ) * Real.log (DS D S)
      - nuPost n * Real.log (2 * b0 + QS D S) := by
  have h1 := wPrior_card_pos k S
  have h2 : 0 < DS D S ^ (-(1 : ℝ) / 2) := Real.rpow_pos_of_pos (DS_pos D S) _
  have h3 : 0 < 2 * b0 + QS D S := by
    have := QS_nonneg hn D S
    have := b0_pos
    linarith
  have h4 : 0 < (2 * b0 + QS D S) ^ (-(nuPost n)) := Real.rpow_pos_of_pos h3 _
  unfold scoreW
  rw [Real.log_mul (mul_pos h1 h2).ne' h4.ne', Real.log_mul h1.ne' h2.ne',
    Real.log_rpow (DS_pos D S), Real.log_rpow h3]
  ring

/-! ## Log-odds against a reference model -/

/-- **Eq. `A3:logodds`.** Compare the posterior mass of `S` with its score ratio against `U`. -/
theorem log_postModel_le {n k : ℕ} {D : Data n k} (hreg : IsRegular D) (hk : 2 ≤ k)
    (S U : Finset (Fin k)) :
    postModel D S ≤ Real.exp (Real.log (Nat.choose (2 * k - 1) k : ℝ)
      - (1 / 2 : ℝ) * Real.log (DS D S / DS D U)
      - nuPost n * Real.log ((2 * b0 + QS D S) / (2 * b0 + QS D U))) := by
  have hn : 1 ≤ n := by
    have := hreg.1
    omega
  have hSp := scoreW_pos hn D S
  have hUp := scoreW_pos hn D U
  have hsum : scoreW D U ≤ ∑ T : Finset (Fin k), scoreW D T :=
    Finset.single_le_sum (f := fun T => scoreW D T) (fun T _ => (scoreW_pos hn D T).le)
      (Finset.mem_univ U)
  obtain ⟨hpost, hprior⟩ := lemma_F1_o hreg hk
  rw [hpost S]
  refine (div_le_div_of_nonneg_left hSp.le hUp hsum).trans ?_
  refine (Real.log_le_iff_le_exp (div_pos hSp hUp)).mp ?_
  have hq (T : Finset (Fin k)) : 0 < 2 * b0 + QS D T := by
    linarith [b0_pos, QS_nonneg hn D T]
  have hwS := wPrior_card_pos k S
  have hwU := wPrior_card_pos k U
  have hw := Real.log_le_log (div_pos hwS hwU) (hprior S U)
  rw [Real.log_div hwS.ne' hwU.ne'] at hw
  rw [Real.log_div hSp.ne' hUp.ne', log_scoreW hn D S, log_scoreW hn D U,
    Real.log_div (DS_pos D S).ne' (DS_pos D U).ne', Real.log_div (hq S).ne' (hq U).ne']
  linarith only [hw]

/-! ## `Π(S ∣ Dₙ) → 0` for `S ⊉ S₀^𝒞` -/

/-- **Eq. `A3:ex`.** On `Ω₀`, for every `S ⊉ S₀^𝒞`: `Π(S ∣ Dₙ^𝒞) → 0`. -/
theorem tendsto_postModel_zero_of_not_superset {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) {ω : Ω} (hω : ω ∈ Omega0 Q P Z hA8a)
    (S : Finset (Fin k)) (hS : ¬ S0C Q ⊆ S) :
    Tendsto (fun n : ℕ => postModel (prefixData Z n ω) S) atTop (𝓝 0) := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  have hk := hA8a.k_ge_two
  obtain ⟨N0, hN0⟩ := lemma_F2_a Q P Z hA8a hω
  have hτ := popVarY_pos Q hQ
  have hσC := sigma2C_pos Q hQ
  -- `(2b₀ + Q_T)/(n-1) → 1 - ρ_T²`
  have h2b : Tendsto (fun n : ℕ => 2 * b0 / ((n : ℝ) - 1)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_sub_one_atTop
  have hlim : ∀ T : Finset (Fin k), Tendsto
      (fun n : ℕ => (2 * b0 + QS (prefixData Z n ω) T) / ((n : ℝ) - 1)) atTop (𝓝 (1 - rho2S Q T)) := by
    intro T
    have h := h2b.add (lemma_F2_b Q P Z hA8a hω T).2.2
    rw [zero_add] at h
    exact h.congr fun n => (add_div _ _ _).symm
  have hu : 1 - rho2S Q Finset.univ = sigma2C Q / popVarY Q := by
    rw [one_sub_rho2S, (lemma_M0_c Q hQ Finset.univ (Finset.subset_univ _)).2.2.1]
  have ha : 1 - rho2S Q S = sigma2S Q S / popVarY Q := one_sub_rho2S Q S
  have hupos : 0 < sigma2C Q / popVarY Q := div_pos hσC hτ
  have hlt : sigma2C Q / popVarY Q < sigma2S Q S / popVarY Q :=
    div_lt_div_of_pos_right (lemma_M0_d Q hQ S hS) hτ
  -- the ratio `(2b₀ + Q_S)/(2b₀ + Q_𝒞) → σ_S²/σ_𝒞² > 1`
  have hratio : Tendsto (fun n : ℕ => (2 * b0 + QS (prefixData Z n ω) S) /
      (2 * b0 + QS (prefixData Z n ω) Finset.univ)) atTop
      (𝓝 ((1 - rho2S Q S) / (1 - rho2S Q Finset.univ))) := by
    have h := (hlim S).div (hlim Finset.univ) (by rw [hu]; exact hupos.ne')
    refine h.congr' ?_
    filter_upwards [eventually_ge_atTop 2] with n hn
    have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
    have hn1 : ((n : ℝ) - 1) ≠ 0 := by
      intro h0
      linarith
    exact div_div_div_cancel_right₀ hn1 _ _
  have hL : 1 < (1 - rho2S Q S) / (1 - rho2S Q Finset.univ) := by
    rw [ha, hu]
    exact (one_lt_div hupos).mpr hlt
  let q (n : ℕ) (T : Finset (Fin k)) := 2 * b0 + QS (prefixData Z n ω) T
  let K := Real.log (Nat.choose (2 * k - 1) k : ℝ)
  let E (n : ℕ) := K + (k : ℝ) / 2 * Real.log ((n : ℝ) + 1)
    - nuPost n * Real.log (q n S / q n Finset.univ)
  have hNat : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop := tendsto_natCast_atTop_atTop
  have hlog : Tendsto (fun n : ℕ => Real.log ((n : ℝ) + 1) / n) atTop (𝓝 0) := by
    have h := (Real.tendsto_log_nat_add_one_sub_log.div_atTop hNat).add
      (Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero.comp hNat)
    rw [zero_add] at h
    refine h.congr fun n => ?_
    change (Real.log ((n : ℝ) + 1) - Real.log n) / n + Real.log n / n = _
    ring
  have hν : Tendsto (fun n : ℕ => nuPost n / n) atTop (𝓝 (1 / 2 : ℝ)) := by
    have h := (hNat.const_div_atTop a0).add (tendsto_const_nhds (x := (1 / 2 : ℝ)))
    rw [zero_add] at h
    refine h.congr' ?_
    filter_upwards [hNat.eventually_gt_atTop 0] with n hn
    change a0 / (n : ℝ) + 1 / 2 = nuPost n / n
    field_simp [nuPost, ne_of_gt hn] <;> ring
  let R := (1 - rho2S Q S) / (1 - rho2S Q Finset.univ)
  have hnorm : Tendsto (fun n : ℕ => E n / n) atTop (𝓝 (0 - 1 / 2 * Real.log R)) := by
    have h := ((hNat.const_div_atTop K).add (hlog.const_mul ((k : ℝ) / 2))).sub
      (hν.mul (hratio.log (zero_lt_one.trans hL).ne'))
    rw [mul_zero, zero_add] at h
    exact h.congr fun n => by dsimp only [E, q]; ring
  have hneg : 0 - 1 / 2 * Real.log R < 0 := by linarith [Real.log_pos hL]
  have hE : Tendsto E atTop atBot := by
    refine (hNat.atTop_mul_neg hneg hnorm).congr' ?_
    filter_upwards [hNat.eventually_gt_atTop 0] with n hn
    exact mul_div_cancel₀ _ (ne_of_gt hn)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
    (Real.tendsto_exp_atBot.comp hE) ?_ ?_
  · filter_upwards [eventually_ge_atTop 1] with n hn
    exact (postProb_mem_Icc hn (prefixData Z n ω) _).1
  · filter_upwards [eventually_ge_atTop N0] with n hn
    let D := prefixData Z n ω
    refine (log_postModel_le (hN0 n hn).1 hk S Finset.univ).trans (Real.exp_le_exp.mpr ?_)
    have hpow : DS D Finset.univ / DS D S ≤ ((n : ℝ) + 1) ^ k := by
      refine (DS_ratio_le_of_subset D (Finset.subset_univ S)).trans (pow_le_pow_right₀ ?_ ?_)
      · linarith [Nat.cast_nonneg (α := ℝ) n]
      · simpa only [Finset.card_univ, Fintype.card_fin] using Nat.sub_le k S.card
    have hDS := DS_pos D S
    have hDU := DS_pos D Finset.univ
    have hdet := Real.log_le_log (div_pos hDU hDS) hpow
    rw [Real.log_div hDU.ne' hDS.ne', Real.log_pow] at hdet
    change K - 1 / 2 * Real.log (DS D S / DS D Finset.univ)
      - nuPost n * Real.log (q n S / q n Finset.univ) ≤ E n
    rw [Real.log_div hDS.ne' hDU.ne']
    dsimp only [E]
    linarith only [hdet]

/-! ## From models to events -/

/-- `Π(B ∣ D) = ∑_{S ∈ B} Π(S ∣ D)` for a model event `B` when `Ω = 2^{[k]}`. -/
theorem postProb_model_eq_sum {n k : ℕ} (hn : 1 ≤ n) (D : Data n k)
    (hΩ : Omega D = (Finset.univ : Finset (Finset (Fin k)))) (B : Finset (Fin k) → Prop)
    [DecidablePred B] :
    postProb D (fun S _ _ => B S) = ∑ S ∈ (Finset.univ : Finset (Finset (Fin k))).filter B, postModel D S := by
  classical
  obtain ⟨hpos, hlt⟩ := postNum_univ_pos_lt_top hn D
  have hmem : ∀ S : Finset (Fin k), S ∈ Omega D := fun S => by
    rw [hΩ]
    exact Finset.mem_univ S
  have hnum : ∀ S : Finset (Fin k), postNum D (fun S' _ _ => S' = S)
      = ENNReal.ofReal (modelPrior D S * mS D S) :=
    fun S => postNum_model_eq hn D S (hmem S)
  have hB : postNum D (fun S _ _ => B S)
      = ∑ S ∈ (Finset.univ : Finset (Finset (Fin k))).filter B, ENNReal.ofReal (modelPrior D S * mS D S) := by
    rw [TS.postNum_model hn D B, hΩ, Finset.sum_filter]
    refine Finset.sum_congr rfl fun S _ => ?_
    by_cases h : B S <;> simp [h]
  have hterm : ∀ S : Finset (Fin k), postModel D S
      = (ENNReal.ofReal (modelPrior D S * mS D S) / postNum D (fun _ _ _ => True)).toReal := by
    intro S
    unfold postModel postProb
    rw [hnum S]
  have hfin : ∀ S : Finset (Fin k),
      ENNReal.ofReal (modelPrior D S * mS D S) / postNum D (fun _ _ _ => True) ≠ ⊤ := by
    intro S
    rw [div_eq_mul_inv]
    exact ENNReal.mul_ne_top ENNReal.ofReal_ne_top (ENNReal.inv_ne_top.mpr hpos.ne')
  unfold postProb
  rw [hB, Finset.sum_congr rfl (fun S _ => hterm S), ← ENNReal.toReal_sum (fun S _ => hfin S)]
  congr 1
  simp only [div_eq_mul_inv, Finset.sum_mul]

/-- `Π(Θ ∣ D) = 1`. -/
theorem postProb_univ_eq_one {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) :
    postProb D (fun _ _ _ => True) = 1 := by
  obtain ⟨hpos, hlt⟩ := postNum_univ_pos_lt_top hn D
  unfold postProb
  rw [ENNReal.div_self hpos.ne' hlt.ne]
  simp

/-! ## Theorem `thm:mis`(ii) -/

/-- **Theorem `thm:mis`(ii) (inclusion).** On `Ω₀`: `Π(S ⊇ S₀^𝒞 ∣ Dₙ^𝒞) → 1`. -/
theorem thm_mis_partII {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) {ω : Ω} (hω : ω ∈ Omega0 Q P Z hA8a) :
    Tendsto (fun n : ℕ => postProb (prefixData Z n ω) (fun S _ _ => S0C Q ⊆ S)) atTop (𝓝 1) := by
  classical
  obtain ⟨N0, hN0⟩ := lemma_F2_a Q P Z hA8a hω
  have hsum : Tendsto (fun n : ℕ => ∑ S ∈ (Finset.univ : Finset (Finset (Fin k))).filter
      (fun S => ¬ S0C Q ⊆ S), postModel (prefixData Z n ω) S) atTop (𝓝 0) := by
    have h := tendsto_finsetSum
      ((Finset.univ : Finset (Finset (Fin k))).filter (fun S => ¬ S0C Q ⊆ S))
      (fun S hS => tendsto_postModel_zero_of_not_superset Q P Z hA8a hω S (Finset.mem_filter.mp hS).2)
    simpa using h
  have h1 := (tendsto_const_nhds (x := (1 : ℝ))).sub hsum
  rw [sub_zero] at h1
  refine h1.congr' ?_
  filter_upwards [eventually_ge_atTop N0] with n hn
  obtain ⟨hreg, -⟩ := hN0 n hn
  have hn1 : 1 ≤ n := by
    have := le_trans (le_max_left 4 (2 * k)) hreg.1
    omega
  have hΩ : Omega (prefixData Z n ω) = (Finset.univ : Finset (Finset (Fin k))) := by
    rw [isRegular_Omega hreg, Finset.powerset_univ]
  have e1 := postProb_model_eq_sum hn1 (prefixData Z n ω) hΩ (fun S => S0C Q ⊆ S)
  have e2 : ∑ S ∈ (Finset.univ : Finset (Finset (Fin k))).filter (fun _ => True),
      postModel (prefixData Z n ω) S = 1 := by
    rw [← postProb_model_eq_sum hn1 (prefixData Z n ω) hΩ (fun _ => True)]
    exact postProb_univ_eq_one hn1 _
  have e3 := Finset.sum_filter_add_sum_filter_not (Finset.univ : Finset (Finset (Fin k)))
    (fun S => S0C Q ⊆ S) (fun S => postModel (prefixData Z n ω) S)
  simp only [Finset.filter_true] at e2
  show 1 - _ = _
  linarith

end SmcBvs.ThmM
