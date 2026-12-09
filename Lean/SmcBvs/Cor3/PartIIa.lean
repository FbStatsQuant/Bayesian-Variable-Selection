import SmcBvs.Cor3.Hellinger
import SmcBvs.Cor3.Norms
import SmcBvs.Cor2.Proof
import SmcBvs.Dist.Dist1.Numeric
import SmcBvs.Dist.LemmaX.Asymp
import SmcBvs.ThmS.Consts

/-! # Corollary 3 (II-a)

The transfer uses the Corollary 2(i) display at a single sample size. The
window and global forms supply its hypotheses at the onsets in Appendix A5.
-/

noncomputable section
open scoped BigOperators ENNReal Topology
open MeasureTheory ProbabilityTheory Finset Filter

namespace SmcBvs.Cor3

/-- On a draw in the Corollary 2(i) good event, A5:HL controls the prediction
error and variance, and A5:N controls the standardised error on the same support. -/
private theorem coef_good_draw (tr : TruthSeq) (n : ℕ) (sC : ℕ) (A L C1 M : ℝ)
    (hSp : Sparsity tr sC) (hn : 2 ≤ n)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (hvar : ∀ j, 0 < tr.var n j) (hσ : 0 < tr.σ n) (hL : 1 ≤ L)
    (hSG : SubGaussianAt tr L (Cq sC A * M + 1) n)
    (he : epsN M n ≤ 1 / (29 * L ^ 2))
    (hm : (mM sC C1 M : ℝ) ≤ (Cq sC A * M + 1) * Real.log n)
    (hφ : 0 < phiN tr n (mM sC C1 M))
    (D : Data n (tr.p n)) (hD : ¬ Exceptional D) (S : Finset (Fin (tr.p n)))
    (θ : S → ℝ) (v : ℝ) (hv : 0 < v) (hd : dH tr n D S θ v ≤ epsN M n)
    (hs : (S.card : ℝ) ≤ ((tr.S0 n).card : ℝ) + C1 * M) :
    predNorm tr n (fun j => betaOrig D S θ j - tr.β n j) ≤ CL L * tr.σ n * epsN M n ∧
    |sigma2Orig D v / tr.σ n ^ 2 - 1| ≤ 8 * epsN M n ∧
    stdNorm tr n (fun j => betaOrig D S θ j - tr.β n j) ≤
      CL L * tr.σ n * epsN M n / Real.sqrt (phiN tr n (mM sC C1 M)) := by
  classical
  let U := S ∪ tr.S0 n
  let b := betaOrig D S θ
  let δ := fun j => b j - tr.β n j
  let a := ybar D - ∑ j, xbar D j * b j
  have hcard : U.card ≤ mM sC C1 M := by
    have hceil : C1 * M ≤ (⌈C1 * M⌉₊ : ℝ) := Nat.le_ceil _
    have hs' : S.card ≤ (tr.S0 n).card + ⌈C1 * M⌉₊ := by
      exact_mod_cast (hs.trans (add_le_add (le_refl ((tr.S0 n).card : ℝ)) hceil))
    have hu : U.card ≤ S.card + (tr.S0 n).card := Finset.card_union_le _ _
    have h0 := hSp.card_S0_le n
    unfold mM
    omega
  have hsupp (j : Fin (tr.p n)) (hj : j ∉ U) : δ j = 0 := by
    obtain ⟨hjS, hj0⟩ := Finset.notMem_union.mp hj
    have hβ : tr.β n j = 0 := by simpa [TruthSeq.S0] using hj0
    simp [δ, b, betaOrig, hjS, hβ]
  have hmean : fittedMean D S θ = fun x => a + ∑ j, x j * b j := by
    funext x
    simp only [fittedMean, a, b, sub_mul, Finset.sum_sub_distrib]
    ring
  have hd' : hellinger (tr.Px n) (fun x => a + ∑ j, x j * b j)
      (sigma2Orig D v) (tr.trueMean n) (tr.σ n ^ 2) ≤ epsN M n := by
    simpa only [dH, hmean] using hd
  have hsy : 0 < sy D := D1.ssd_pos_of_not_const hn (fun h => hD (Or.inr h))
  have hε : 0 ≤ epsN M n := Real.sqrt_nonneg _
  have hfit := lemma_A5_HL tr n hL2 hvar L hL U (fun t w hw => by
    apply hSG t w
    have hsub : (Finset.univ.filter fun j => w j ≠ 0) ⊆ U := by
      intro j hj
      by_contra h
      exact (Finset.mem_filter.mp hj).2 (hw j h)
    have hcount := (Finset.card_le_card hsub).trans hcard
    exact le_trans (by exact_mod_cast hcount) hm)
    a b (show 0 < sigma2Orig D v from mul_pos (sq_pos_of_pos hsy) hv) hσ hsupp hε he hd'
  obtain ⟨_, hpred, hratio⟩ := hfit
  refine ⟨hpred, hratio, ?_⟩
  apply (le_div_iff₀ (Real.sqrt_pos.mpr hφ)).2
  refine le_trans ?_ hpred
  by_cases hU : U.Nonempty
  · have hquad := phiN_mul_stdNorm_sq_le_predNorm_sq tr n _ hL2 hvar U
      Finset.subset_union_right (Finset.card_pos.mpr hU) hcard δ hsupp
    apply (sq_le_sq₀ (mul_nonneg (stdNorm_nonneg tr n δ) (Real.sqrt_nonneg _))
      (predNorm_nonneg tr n δ)).1
    rw [mul_pow, Real.sq_sqrt hφ.le, mul_comm]
    exact hquad
  · have hz (j : Fin (tr.p n)) : δ j = 0 := hsupp j (fun hj => hU ⟨j, hj⟩)
    change stdNorm tr n δ * _ ≤ predNorm tr n δ
    rw [stdNorm_eq_zero_of_forall_zero tr n hz, zero_mul]
    exact predNorm_nonneg tr n δ

/-- Transfer the single-sample Corollary 2(i) bound to both coefficient norms. -/
theorem coef_IIa_transfer (sC : ℕ) (A L C1 cH M : ℝ) (hL : 1 ≤ L) (hC1 : 0 < C1) (hM : 0 < M) :
    ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
      (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
      (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
      CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → Dimension tr A →
      ∀ n : ℕ, SubGaussianAt tr L (Cq sC A * M + 1) n →
        epsN M n ≤ 1 / (29 * L ^ 2) →
        (mM sC C1 M : ℝ) ≤ (Cq sC A * M + 1) * Real.log n →
        Pstar n {ω | Exceptional (DnC n ω) ∨
            (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v => epsN M n < dH tr n (DnC n ω) S θ v ∨
              ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) →
        0 < phiN tr n (mM sC C1 M) ∧
        Pstar n {ω | Exceptional (DnC n ω) ∨
            (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v =>
              CL L * tr.σ n * epsN M n <
                  predNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j) ∨
                8 * epsN M n < |sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1| ∨
                ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) ∧
        Pstar n {ω | Exceptional (DnC n ω) ∨
            (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v =>
              CL L * tr.σ n * epsN M n / Real.sqrt (phiN tr n (mM sC C1 M)) <
                  stdNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j) ∨
                8 * epsN M n < |sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1| ∨
                ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  classical
  intro tr Q Ω _ Pstar DnC hR hSp hDim n hSG he hm hCor
  have hn : 2 ≤ n := by
    have hm1 : (1 : ℝ) ≤ (mM sC C1 M : ℝ) := by exact_mod_cast one_le_mM sC hC1 hM
    have hw := hm1.trans hm
    by_contra h
    rcases (show n = 0 ∨ n = 1 by omega) with hz | hz <;> norm_num [hz] at hw
  have hφ := phiN_pos hR hSp hDim n hn hC1 hM
  have good := coef_good_draw tr n sC A L C1 M hSp hn (hR.px_memLp n) (hR.var_pos n)
    (hR.σ_pos n) hL hSG he hm hφ
  have bound (E : Ω n → DrawEvent (tr.p n))
      (incl : ∀ ω, ¬ Exceptional (DnC n ω) → ∀ S θ v, 0 < v →
        dH tr n (DnC n ω) S θ v ≤ epsN M n →
        (S.card : ℝ) ≤ ((tr.S0 n).card : ℝ) + C1 * M → ¬ E ω S θ v) :
      Pstar n {ω | Exceptional (DnC n ω) ∨
        (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (E ω)} ≤
        ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
    refine (measure_mono ?_).trans hCor
    intro ω hω
    rcases hω with hExc | hpost
    · exact Or.inl hExc
    · by_cases hD : Exceptional (DnC n ω)
      · exact Or.inl hD
      refine Or.inr (lt_of_lt_of_le hpost (D1.postProb_mono _ ?_))
      intro S θ v hv hbad
      by_cases hd : epsN M n < dH tr n (DnC n ω) S θ v
      · exact Or.inl hd
      · apply Or.inr
        by_contra hs
        exact incl ω hD S θ v hv (le_of_not_gt hd) (le_of_not_gt hs) hbad
  refine ⟨hφ, bound _ ?_, bound _ ?_⟩
  · intro ω hD S θ v hv hd hs
    obtain ⟨hp, hr, _⟩ := good _ hD S θ v hv hd hs
    rintro (hp' | hr' | hs')
    · exact (not_lt_of_ge hp) hp'
    · exact (not_lt_of_ge hr) hr'
    · exact (not_lt_of_ge hs) hs'
  · intro ω hD S θ v hv hd hs
    obtain ⟨_, hr, hst⟩ := good _ hD S θ v hv hd hs
    rintro (hst' | hr' | hs')
    · exact (not_lt_of_ge hst) hst'
    · exact (not_lt_of_ge hr) hr'
    · exact (not_lt_of_ge hs) hs'

private theorem coef_eps_eq {M : ℝ} (hM : 0 ≤ M) (n : ℕ) :
    epsN M n = Real.sqrt M * rN n := by
  unfold epsN rN
  rw [mul_div_assoc, Real.sqrt_mul hM]

/-- The two law-free cutoffs of Appendix A5, combined at their maximum. -/
private theorem coef_cutoff (sC : ℕ) (A L C1 M0 M : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hM0 : 1 ≤ M0) :
    ∃ K : ℕ, ∀ n ≥ K, M0 ≤ M →
      epsN M n ≤ 1 / (29 * L ^ 2) ∧
      (mM sC C1 M : ℝ) ≤ (Cq sC A * M + 1) * Real.log n := by
  by_cases hM : M0 ≤ M
  · have hpos : 0 < M := lt_of_lt_of_le zero_lt_one (hM0.trans hM)
    have ht : Tendsto (fun n : ℕ => epsN M n) atTop (nhds 0) := by
      simp only [coef_eps_eq hpos.le]
      simpa only [mul_zero] using TS.tendsto_rN.const_mul (Real.sqrt M)
    have hLpos : 0 < L := zero_lt_one.trans_le hL
    have he : (0 : ℝ) < 1 / (29 * L ^ 2) := by positivity
    obtain ⟨ne, hne⟩ := eventually_atTop.1 (ht.eventually (ge_mem_nhds he))
    have hc : 0 < Cq sC A * M + 1 :=
      add_pos (mul_pos (Cq_pos sC (zero_lt_one.trans_le hA).le) hpos) zero_lt_one
    have hlog : Tendsto (fun n : ℕ => Real.log (n : ℝ)) atTop atTop :=
      Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
    obtain ⟨nm, hnm⟩ := eventually_atTop.1 (hlog.eventually
      (eventually_ge_atTop ((mM sC C1 M : ℝ) / (Cq sC A * M + 1))))
    refine ⟨max ne nm, fun n hn _ => ⟨hne n ((le_max_left _ _).trans hn), ?_⟩⟩
    have h := (div_le_iff₀ hc).1 (hnm n ((le_max_right _ _).trans hn))
    simpa only [mul_comm (Real.log (n : ℝ))] using h
  · exact ⟨0, fun _ _ h => (hM h).elim⟩

/-- Use the law-free Corollary 2(i) witnesses at every sample size where
the two window hypotheses hold. -/
theorem coef_IIa_window (sC : ℕ) (A cψ κbar : ℝ) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 < κbar) :
    ∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L →
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧ ∃ N1 : ℝ → ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → Dimension tr A → BoundedSNR tr κbar →
        ∀ M : ℝ, M0 ≤ M → ∀ n : ℕ, N1 M ≤ n →
          SubGaussianAt tr L (Cq sC A * M + 1) n → NoNearCollinearityAt tr cψ (Cq sC A * M + 1) n →
          0 < phiN tr n (mM sC C1 M) ∧
          Pstar n {ω | Exceptional (DnC n ω) ∨
              (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v =>
                CL L * tr.σ n * epsN M n <
                    predNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j) ∨
                  8 * epsN M n < |sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1| ∨
                  ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) ∧
          Pstar n {ω | Exceptional (DnC n ω) ∨
              (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v =>
                CL L * tr.σ n * epsN M n / Real.sqrt (phiN tr n (mM sC C1 M)) <
                    stdNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j) ∨
                  8 * epsN M n < |sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1| ∨
                  ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  classical
  obtain ⟨C1, hC1, hW⟩ := cor_many_dist_window sC A cψ κbar hA hcψ hκ
  refine ⟨C1, hC1, fun L hL => ?_⟩
  obtain ⟨cH, hcH, M0, hM0, N, hN⟩ := hW L hL
  choose K hK using fun M => coef_cutoff sC A L C1 M0 M hA hL hM0
  refine ⟨cH, hcH, M0, hM0, fun M => max (N M) (K M), ?_⟩
  intro tr Q Ω _ Pstar DnC hR hSp hDim hSNR M hM n hn hSG hNC
  obtain ⟨he, hm⟩ := hK M n ((le_max_right _ _).trans hn) hM
  exact coef_IIa_transfer sC A L C1 cH M hL hC1 (zero_lt_one.trans_le (hM0.trans hM))
    tr Q Ω Pstar DnC hR hSp hDim n hSG he hm
    (hN tr Q Ω Pstar DnC hR hSp hDim hSNR M hM n ((le_max_left _ _).trans hn) hSG hNC)

/-- Global contraction and its prediction-norm consequence at the fixed
choice `M = M0`. -/
theorem coef_IIa (sC : ℕ) (A cψ κbar : ℝ) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 < κbar) :
    ∃ C1 : ℝ, 0 < C1 ∧ ∀ L : ℝ, 1 ≤ L →
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (Ω : ℕ → Type) [∀ n, MeasurableSpace (Ω n)]
        (Pstar : ∀ n, Measure (Ω n)) (DnC : ∀ n, Ω n → Data n (tr.p n)),
        CandGaussianResidual tr Q Ω Pstar DnC → Sparsity tr sC → Dimension tr A → SubGaussian tr L →
        NoNearCollinearity tr cψ → BoundedSNR tr κbar →
        (∀ M : ℝ, M0 ≤ M → ∃ n1 : ℕ, ∀ n : ℕ, n1 ≤ n →
          0 < phiN tr n (mM sC C1 M) ∧
          Pstar n {ω | Exceptional (DnC n ω) ∨
              (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v =>
                CL L * tr.σ n * epsN M n <
                    predNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j) ∨
                  8 * epsN M n < |sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1| ∨
                  ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) ∧
          Pstar n {ω | Exceptional (DnC n ω) ∨
              (n : ℝ) ^ (-(cH * M)) < postProb (DnC n ω) (fun S θ v =>
                CL L * tr.σ n * epsN M n / Real.sqrt (phiN tr n (mM sC C1 M)) <
                    stdNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j) ∨
                  8 * epsN M n < |sigma2Orig (DnC n ω) v / tr.σ n ^ 2 - 1| ∨
                  ((tr.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M)))) ∧
        (∀ η : ℝ, 0 < η →
          Filter.Tendsto
            (fun n : ℕ => Pstar n {ω | Exceptional (DnC n ω) ∨
              η < postProb (DnC n ω) (fun S θ _ =>
                CL L * Real.sqrt M0 * tr.σ n * rN n <
                  predNorm tr n (fun j => betaOrig (DnC n ω) S θ j - tr.β n j))})
            Filter.atTop (nhds 0)) := by
  classical
  obtain ⟨C1, hC1, hW⟩ := coef_IIa_window sC A cψ κbar hA hcψ hκ
  refine ⟨C1, hC1, fun L hL => ?_⟩
  obtain ⟨cH, hcH, M0, hM0, N, hN⟩ := hW L hL
  refine ⟨cH, hcH, M0, hM0, ?_⟩
  intro tr Q Ω _ Pstar DnC hR hSp hDim hSG hNC hSNR
  have hMpos : 0 < M0 := zero_lt_one.trans_le hM0
  refine (and_iff_left_of_imp ?_).2 ?_
  · intro hglobal η hη
    obtain ⟨n0, hn0⟩ := hglobal M0 le_rfl
    have ht := LX.tendsto_rpow_neg_nat (mul_pos hcH hMpos)
    have hu : Tendsto (fun n : ℕ => ENNReal.ofReal ((n : ℝ) ^ (-(cH * M0))))
        atTop (nhds 0) := by
      simpa only [ENNReal.ofReal_zero] using ENNReal.tendsto_ofReal ht
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hu
      (Eventually.of_forall fun _ => zero_le _) ?_
    filter_upwards [eventually_ge_atTop n0, ht.eventually (ge_mem_nhds hη)] with n hn hηn
    have hp := (hn0 n hn).2.1
    refine (measure_mono ?_).trans hp
    intro ω hω
    rcases hω with hexc | hpost
    · exact Or.inl hexc
    · refine Or.inr (lt_of_le_of_lt hηn (lt_of_lt_of_le hpost (D1.postProb_mono _ ?_)))
      intro S θ v _ hdraw
      apply Or.inl
      rwa [coef_eps_eq hMpos.le, show CL L * tr.σ n * (Real.sqrt M0 * rN n) =
        CL L * Real.sqrt M0 * tr.σ n * rN n by ring]
  · intro M hM
    have hc : 0 < Cq sC A * M + 1 := add_pos
      (mul_pos (Cq_pos sC (zero_lt_one.trans_le hA).le) (hMpos.trans_le hM)) zero_lt_one
    obtain ⟨ns, hns⟩ := hSG.mgf_le _ hc
    obtain ⟨nc, hnc⟩ := hNC.lmin_ge _ hc
    refine ⟨max (N M) (max ns nc), fun n hn => ?_⟩
    have hw := (le_max_right (N M) (max ns nc)).trans hn
    exact hN tr Q Ω Pstar DnC hR hSp hDim hSNR M hM n ((le_max_left _ _).trans hn)
      (hns n ((le_max_left _ _).trans hw)) (hnc n ((le_max_right _ _).trans hw))

end SmcBvs.Cor3
