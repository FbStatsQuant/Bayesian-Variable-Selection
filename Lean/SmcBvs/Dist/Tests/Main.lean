import SmcBvs.Dist.LemmaX.Defs
import SmcBvs.Dist.Dist1.Meas
import SmcBvs.Frame.TestDraw
import SmcBvs.Frame.Noise
import SmcBvs.Dist.Tests.Size
import SmcBvs.Dist.Tests.VarMean
import SmcBvs.Design.LDes

/-! Fixed-design posterior contraction by variance, model-size, and mean tests
(Appendix A1, Lemma B-aux-core). -/

noncomputable section
open scoped BigOperators ENNReal
open Filter Topology MeasureTheory Matrix

set_option maxHeartbeats 1000000

namespace SmcBvs

variable {n p : ℕ}

def CX0 (A : ℝ) : ℝ := (Real.sqrt (35 * (3 * A + 5) + 6) + Real.sqrt 32) ^ 2

/-- The four eventual numerical conditions in (B-aux-nX). -/
private def onsetCond (s : ℕ) (A Cw g0 : ℝ) (n : ℕ) : Prop :=
  (Cw + (s : ℝ)) * Real.sqrt n ≤ (n : ℝ) / 2 - 1 ∧
  2 * ((3 * A + 6) * (Cw + (s : ℝ)) + 10) * (n : ℝ) ^ (-(1 : ℝ) / 4) * Real.log n ≤ 4 ∧
  (2 * Real.exp 1 * (3 * A + 6) / Frame.cD g0) * Real.log n ≤ Real.sqrt n ∧
  2 * Real.sqrt (2 * Real.sqrt n / ((n : ℝ) - 1)) +
    ((3 * A + 5) * (s : ℝ) * Real.log n + 10 * Real.sqrt n) / ((n : ℝ) - 1) ≤ 1 / 2

private lemma test_onset (s : ℕ) {A Cw g0 : ℝ} (hA : 1 ≤ A) :
    ∀ᶠ n : ℕ in atTop, onsetCond s A Cw g0 n := by
  let K := 2 * ((3 * A + 6) * (Cw + (s : ℝ)) + 10)
  let J := 2 * Real.exp 1 * (3 * A + 6) / Frame.cD g0
  let B := (3 * A + 5) * (s : ℝ)
  have hr : Tendsto (fun x : ℝ => Real.log x / x ^ ((1 : ℝ) / 4)) atTop (𝓝 0) :=
    (isLittleO_log_rpow_atTop (by norm_num : (0 : ℝ) < 1 / 4)).tendsto_div_nhds_zero
  have hK : Tendsto (fun n : ℕ => K * (Real.log n / (n : ℝ) ^ ((1 : ℝ) / 4))) atTop (𝓝 0) := by
    simpa only [mul_zero, Function.comp_apply] using
      (hr.comp tendsto_natCast_atTop_atTop).const_mul K
  have hJ : Tendsto (fun n : ℕ => J * (Real.log n / Real.sqrt n)) atTop (𝓝 0) := by
    simpa only [mul_zero] using LX.tendsto_log_div_sqrt_nat.const_mul J
  filter_upwards [hK.eventually (Iio_mem_nhds (by norm_num : (0 : ℝ) < 4)),
    hJ.eventually (Iio_mem_nhds zero_lt_one),
    LX.tendsto_log_div_sqrt_nat.eventually (Iio_mem_nhds zero_lt_one),
    LX.tendsto_sqrt_nat.eventually_ge_atTop (max 256 (max (2 * (Cw + s) + 2) (8 * (B + 10)))),
    eventually_ge_atTop 3] with n hk hj hl hs hn
  have hn' : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < n := by linarith
  have hN : 0 < (n : ℝ) - 1 := by linarith
  have hr0 := Real.sqrt_pos.mpr hn0
  have hr2 := Real.sq_sqrt hn0.le
  have hs' : max 256 (max (2 * (Cw + s) + 2) (8 * (B + 10))) ≤ Real.sqrt n := hs
  rcases max_le_iff.mp hs' with ⟨h256, hrest⟩
  rcases max_le_iff.mp hrest with ⟨hw, hb⟩
  have hlog : Real.log n ≤ Real.sqrt n := by
    have h : Real.log n / Real.sqrt n < 1 := hl
    simpa using ((div_lt_iff₀ hr0).mp h).le
  refine ⟨?_, ?_, ?_, ?_⟩
  · nlinarith [mul_le_mul_of_nonneg_right hw hr0.le]
  · change K * _ * Real.log n ≤ 4
    rw [show -(1 : ℝ) / 4 = -(1 / 4 : ℝ) by ring, Real.rpow_neg hn0.le]
    have h : K * (Real.log n / (n : ℝ) ^ ((1 : ℝ) / 4)) < 4 := hk
    simpa only [div_eq_mul_inv, mul_comm, mul_left_comm, mul_assoc] using h.le
  · change J * Real.log n ≤ Real.sqrt n
    have h : J * (Real.log n / Real.sqrt n) < 1 := hj
    rw [← mul_div_assoc, div_lt_iff₀ hr0, one_mul] at h
    exact h.le
  · have hrsmall : Real.sqrt (2 * Real.sqrt n / ((n : ℝ) - 1)) ≤ 1 / 8 := by
      apply Real.sqrt_le_iff.mpr
      refine ⟨by norm_num, (div_le_iff₀ hN).mpr ?_⟩
      nlinarith [mul_le_mul_of_nonneg_right h256 hr0.le]
    have hB : 0 ≤ B := mul_nonneg (by linarith) (Nat.cast_nonneg _)
    have hsmall : (B * Real.log n + 10 * Real.sqrt n) / ((n : ℝ) - 1) ≤ 1 / 4 := by
      rw [div_le_iff₀ hN]
      nlinarith [mul_le_mul_of_nonneg_left hlog hB, mul_le_mul_of_nonneg_right hb hr0.le,
        mul_le_mul_of_nonneg_right h256 hr0.le]
    change 2 * Real.sqrt (2 * Real.sqrt n / ((n : ℝ) - 1)) +
      (B * Real.log n + 10 * Real.sqrt n) / ((n : ℝ) - 1) ≤ 1 / 2
    linarith

private def goodResponse (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (A : ℝ) (d : ℕ) (t : ℝ) :
    Set (Fin n → ℝ) :=
  {x | smean x = 0 ∧ Frame.NoiseEvent A n X d (2 * t) (x - muVec (DX X) β)}

private lemma goodResponse_meas (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (A : ℝ) (d : ℕ) (t : ℝ) :
    MeasurableSet (goodResponse X β A d t) := by
  change MeasurableSet ({x : Fin n → ℝ | smean x = 0} ∩
    (fun x => x - muVec (DX X) β) ⁻¹' {e | Frame.NoiseEvent A n X d (2 * t) e})
  have hm : Measurable (smean (n := n)) := by unfold smean; fun_prop
  exact (measurableSet_eq_fun hm measurable_const).inter
    ((Frame.measurableSet_noiseEvent A n X d (2 * t)).preimage (measurable_id.sub measurable_const))

private lemma goodResponse_iff (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ)
    (A : ℝ) (d : ℕ) (t : ℝ) (ε : Fin n → ℝ) :
    LX.ycen (noiseData X β ε) ∈ goodResponse X β A d t ↔ Frame.NoiseEvent A n X d (2 * t) ε := by
  have hn' : (n : ℝ) ≠ 0 := by positivity
  have hsum : ∑ i, LX.eC ε i = 0 := by
    simp only [LX.eC, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, nsmul_eq_mul]
    field_simp [hn'] <;> ring
  have hid : LX.eC (LX.eC ε) = LX.eC ε := by
    funext i
    change LX.eC ε i - (∑ j, LX.eC ε j) / n = _
    rw [hsum, zero_div, sub_zero]
  have he : LX.ycen (noiseData X β ε) - muVec (DX X) β = LX.eC ε := by
    funext i
    simp [LX.ycen_noise]
  have hm : smean (LX.ycen (noiseData X β ε)) = 0 := by
    simp [smean, LX.ycen_noise, Finset.sum_add_distrib, LX.muVec_sum hn, hsum]
  change (smean (LX.ycen (noiseData X β ε)) = 0 ∧ Frame.NoiseEvent A n X d (2 * t)
    (LX.ycen (noiseData X β ε) - muVec (DX X) β)) ↔ _
  simp only [hm, true_and, he, Frame.NoiseEvent, Frame.N1, Frame.N2, hid]

private lemma residual_centered (hn : 1 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
    {A t : ℝ} {d : ℕ} {x : Fin n → ℝ} (hx : x ∈ goodResponse X β A d t) :
    LX.eC (x - muVec (DX X) β) = x - muVec (DX X) β := by
  have hm : (∑ i, x i) / n = 0 := hx.1
  funext i
  simp [LX.eC, Finset.sum_sub_distrib, LX.muVec_sum hn, hm]

private lemma projection_bound (hn : 1 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
    {A t : ℝ} (ht : 0 ≤ t) {d : ℕ} (T : Finset (Fin p)) (hT : T.card ≤ min d p)
    {x : Fin n → ℝ} (hx : x ∈ goodResponse X β A d t) :
    (colProj (colSub (Xmat (DX X)) T) *ᵥ (x - muVec (DX X) β)) ⬝ᵥ
      (colProj (colSub (Xmat (DX X)) T) *ᵥ (x - muVec (DX X) β)) ≤
        (3 * A + 5) * (T.card : ℝ) * Real.log n + 6 * t := by
  rcases Finset.eq_empty_or_nonempty T with he | hne
  · subst T
    haveI : IsEmpty (↥(∅ : Finset (Fin p))) := ⟨fun a => Finset.notMem_empty a.1 a.2⟩
    obtain ⟨θ, hθ⟩ := colProj_mulVec_mem (colSub (Xmat (DX X)) (∅ : Finset (Fin p))) (x - muVec (DX X) β)
    rw [hθ]
    simp [Matrix.mulVec, dotProduct] <;> positivity
  · have h := hx.2.2 T (Finset.card_pos.mpr hne) hT
    rw [residual_centered hn hx] at h
    linarith

private def responseBad (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (A t : ℝ) : DrawEvent p :=
  fun S θ v => CX0 A * t < (Aof (DX X) S *ᵥ θ - muVec (DX X) β) ⬝ᵥ
      (Aof (DX X) S *ᵥ θ - muVec (DX X) β) ∨
    CX0 A * Real.sqrt (t / n) < |v - 1| ∨ supSize β + ⌈32 * t / Real.log n⌉₊ < S.card

private lemma responseBad_meas (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (A t : ℝ)
    (S : Finset (Fin p)) : MeasurableSet {z : ℝ × (S → ℝ) | responseBad X β A t S z.2 z.1} := by
  unfold responseBad
  simp only [Set.ofPred_or]
  refine (measurableSet_lt measurable_const ?_).union ((measurableSet_lt measurable_const ?_).union ?_)
  · simp only [dotProduct, Matrix.mulVec, Pi.sub_apply]
    fun_prop
  · fun_prop
  · exact MeasurableSet.const _

private lemma responseBad_pullback (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (A t : ℝ)
    (ε : Fin n → ℝ) :
    (fun S θ v => responseBad X β A t S (sy (noiseData X β ε) • θ) (sy (noiseData X β ε) ^ 2 * v)) =
      badX (noiseData X β ε) β (supSize β) (CX0 A) 32 t := by
  funext S θ v
  have h : Aof (DX X) S *ᵥ (sy (noiseData X β ε) • θ) = fitCent (noiseData X β ε) S θ := by
    rw [Matrix.mulVec_smul] <;> rfl
  simp only [responseBad, badX, h, dotProduct, Pi.sub_apply, sq, sigma2Orig] <;> rfl

/-- Above the size cutoff the small-ball probability is at most exp(-8t). -/
private lemma size_power {A t g0 k : ℝ} (hg : 0 < g0) (hn : 0 < (n : ℝ))
    (hk : 0 < k) (ht : 0 ≤ t) (hlarge : 32 * t ≤ k * Real.log n)
    (hc : (2 * Real.exp 1 * (3 * A + 6) / Frame.cD g0) * Real.log n ≤ Real.sqrt n)
    {R : ℝ} (hR : R ^ 2 = (3 * A + 5) * k * Real.log n + 6 * t) :
    (2 * Real.exp 1 * R ^ 2 / (k * Frame.cD g0 * n)) ^ (k / 2) ≤ Real.exp (-8 * t) := by
  have hd := Frame.cD_pos hg
  have he := Real.exp_pos 1
  have hrad : R ^ 2 ≤ (3 * A + 6) * k * Real.log n := by nlinarith
  have hcoef : 2 * Real.exp 1 * (3 * A + 6) * Real.log n ≤ Real.sqrt n * Frame.cD g0 := by
    rwa [div_mul_eq_mul_div, div_le_iff₀ hd] at hc
  have hnum : 2 * Real.exp 1 * R ^ 2 ≤ k * Frame.cD g0 * Real.sqrt n := by
    nlinarith only [mul_le_mul_of_nonneg_left hrad (show 0 ≤ 2 * Real.exp 1 by positivity),
      mul_le_mul_of_nonneg_left hcoef hk.le]
  have hbase : 2 * Real.exp 1 * R ^ 2 / (k * Frame.cD g0 * n) ≤ (Real.sqrt n)⁻¹ := by
    rw [div_le_iff₀ (by positivity)]
    refine hnum.trans (le_of_eq ?_)
    calc k * Frame.cD g0 * Real.sqrt n =
        (Real.sqrt n)⁻¹ * (k * Frame.cD g0 * (Real.sqrt n) ^ 2) := by
          field_simp [(Real.sqrt_pos.mpr hn).ne'] <;> ring
         _ = _ := by rw [Real.sq_sqrt hn.le]
  calc _ ≤ ((Real.sqrt n)⁻¹) ^ (k / 2) := Real.rpow_le_rpow (by positivity) hbase (by positivity)
       _ = Real.exp (-(k * Real.log n / 4)) := by
         rw [Real.rpow_def_of_pos (by positivity), Real.log_inv, Real.sqrt_eq_rpow, Real.log_rpow hn]
         congr 1; ring
       _ ≤ _ := Real.exp_le_exp.mpr (by linarith)

open Classical in
private def testSlice (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (A t : ℝ)
    (d : ℕ) (S : Finset (Fin p)) (v : ℝ) : ℝ≥0∞ :=
  ∫⁻ θ : S → ℝ, if responseBad X β A t S θ v then
    ENNReal.ofReal (slabG n (Aof (DX X) S) v θ) * Frame.Qlaw X S θ v (goodResponse X β A d t)
    else 0

private lemma slice_of_pointwise (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ)
    (A t : ℝ) (d : ℕ) (S : Finset (Fin p)) {v : ℝ} (hv : 0 < v) (b : ℝ)
    (h : ∀ θ, responseBad X β A t S θ v →
      Frame.Qlaw X S θ v (goodResponse X β A d t) ≤ ENNReal.ofReal b) :
    testSlice X β A t d S v ≤ ENNReal.ofReal b := by
  classical
  unfold testSlice
  calc _ ≤ ∫⁻ θ : S → ℝ, ENNReal.ofReal (slabG n (Aof (DX X) S) v θ) * ENNReal.ofReal b := by
         apply lintegral_mono
         intro θ
         dsimp only
         split_ifs with hu
         · exact mul_le_mul_right (h θ hu) _
         · exact zero_le
       _ = _ := by rw [lintegral_mul_const' _ _ ENNReal.ofReal_ne_top, LX.lintegral_slabG hn _ hv, one_mul]

private lemma slice_le (hn : 10 ^ 8 ≤ n) {s q : ℕ} {A Cw g0 t : ℝ} (hA : 1 ≤ A)
    (hCw : 1 ≤ Cw) (hg0 : 0 < g0) (hc : onsetCond s A Cw g0 n)
    (ht16 : 16 * Real.log n ≤ t) (hts : (s : ℝ) * Real.log n ≤ t) (hthi : t ≤ Real.sqrt n)
    (hqw : (q : ℝ) ≤ Cw * t) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (hs : supSize β ≤ s) (hFW : FW (Xmat (DX X)) q g0)
    (S : Finset (Fin p)) (hSq : S.card ≤ q) {v : ℝ} (hv : 0 < v) :
    testSlice X β A t (min p (q + s)) S v ≤ ENNReal.ofReal (Real.exp (-8 * t)) := by
  classical
  let d := min p (q + s)
  let Gy := goodResponse X β A d t
  let T := S ∪ suppF β
  have hn3 : 3 ≤ n := by omega
  have hn1 : 1 ≤ n := by omega
  have hnR : (100000000 : ℝ) ≤ n := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < n := by linarith
  have hlog := log_ge_one hn3
  have hl : 0 < Real.log n := by linarith
  have ht : 0 < t := by linarith
  have hA0 : 0 ≤ 3 * A + 5 := by linarith
  have hs' : (suppF β).card ≤ s := hs
  have hTp : T.card ≤ p := by simpa using Finset.card_le_univ T
  have hTu : T.card ≤ S.card + (suppF β).card := Finset.card_union_le _ _
  have hTd : T.card ≤ d := le_min hTp (by omega)
  rcases hc with ⟨hc1, hc2, hc3, _⟩
  by_cases hfar : 50 * Real.sqrt (t / n) < |v - 1|
  · obtain ⟨dT, htr, hdT, hres⟩ := DT.resid_window hn hA hCw ht16 hts hthi hqw hc1 hc2 hnc T hTd
    refine slice_of_pointwise hn1 X β A t d S hv _ fun θ _ => ?_
    apply DT.test_var (β := β) (S := S) hn ht hthi hv hfar hnc htr hdT θ Gy
    intro x hx
    have h := hres (x - muVec (DX X) β) hx.2
    rwa [residual_centered hn1 hx] at h
  have hroot : 10000 ≤ Real.sqrt n := Real.le_sqrt_of_sq_le (by linarith only [hnR])
  have hu : Real.sqrt (t / n) ≤ 1 / 100 := by
    apply Real.sqrt_le_iff.mpr
    refine ⟨by norm_num, (div_le_iff₀ hn0).mpr ?_⟩
    nlinarith only [hthi, Real.sq_sqrt hn0.le, mul_nonneg
      (sub_nonneg.mpr hroot) (Real.sqrt_nonneg (n : ℝ))]
  have hnear := abs_le.mp (not_lt.mp hfar)
  have hvlo : 1 / 2 ≤ v := by linarith [hnear.1]
  have hvhi : v ≤ 3 / 2 := by linarith [hnear.2]
  by_cases hsize : supSize β + ⌈32 * t / Real.log n⌉₊ < S.card
  · have hk : 0 < S.card := by omega
    have hkR : 0 < (S.card : ℝ) := by exact_mod_cast hk
    have hSp : S.card ≤ p := by simpa using Finset.card_le_univ S
    have hSd : S.card ≤ min d p := le_min (le_min hSp (by omega)) hSp
    have hSne := Finset.card_pos.mp hk
    have hlarge : 32 * t ≤ (S.card : ℝ) * Real.log n := by
      apply (div_le_iff₀ hl).mp
      exact (Nat.le_ceil _).trans (by exact_mod_cast (by omega : ⌈32 * t / Real.log n⌉₊ ≤ S.card))
    let R := Real.sqrt ((3 * A + 5) * (S.card : ℝ) * Real.log n + 6 * t)
    have hR : R ^ 2 = (3 * A + 5) * (S.card : ℝ) * Real.log n + 6 * t := Real.sq_sqrt (by positivity)
    have hball := DT.test_size_ball hn3 hnc hSne hg0 (hFW S hSne hSq) hvlo (muVec (DX X) β)
      (R := R) (Real.sqrt_nonneg _) Gy (fun x hx => by rw [hR]; exact projection_bound hn1 ht.le S hSd hx)
    calc testSlice X β A t d S v ≤ ∫⁻ θ : S → ℝ,
          ENNReal.ofReal (slabG n (Aof (DX X) S) v θ) * Frame.Qlaw X S θ v Gy := by
            unfold testSlice
            apply lintegral_mono
            intro θ
            dsimp only
            split_ifs <;> first | exact le_rfl | exact zero_le
         _ ≤ _ := hball.trans
             (ENNReal.ofReal_le_ofReal (size_power hg0 hn0 hkR ht.le hlarge hc3 hR))
  · let H := 35 * (3 * A + 5) + 6
    have hH : 50 ≤ H := by dsimp [H]; linarith
    have hCX : 50 ≤ CX0 A := by
      change 50 ≤ (Real.sqrt H + Real.sqrt 32) ^ 2
      nlinarith [Real.sq_sqrt (show 0 ≤ H by linarith), Real.sqrt_nonneg H,
        mul_nonneg (Real.sqrt_nonneg H) (Real.sqrt_nonneg 32), sq_nonneg (Real.sqrt 32)]
    have hnot : ¬ CX0 A * Real.sqrt (t / n) < |v - 1| :=
      not_lt.mpr ((not_lt.mp hfar).trans (mul_le_mul_of_nonneg_right hCX (Real.sqrt_nonneg _)))
    have hcT : T.card ≤ 2 * s + ⌈32 * t / Real.log n⌉₊ := by omega
    have hcTr : (T.card : ℝ) ≤ 2 * (s : ℝ) + (⌈32 * t / Real.log n⌉₊ : ℝ) := by exact_mod_cast hcT
    have hcceil := Nat.ceil_lt_add_one (show 0 ≤ 32 * t / Real.log n by positivity)
    have hbudget : (T.card : ℝ) * Real.log n ≤ 35 * t := by
      have h := mul_le_mul_of_nonneg_right (hcTr.trans
        (add_le_add le_rfl hcceil.le)) hl.le
      have he := div_mul_cancel₀ (32 * t) hl.ne'
      nlinarith
    refine slice_of_pointwise hn1 X β A t d S hv _ fun θ hbad => ?_
    obtain hmean | hvar | hcard := hbad
    · apply DT.test_mean hn3 (H := H) (by linarith) ht hv hvhi hnc θ hmean Gy
      intro x hx
      refine (projection_bound hn1 ht.le T (le_min hTd hTp) hx).trans ?_
      dsimp [H]
      nlinarith [mul_le_mul_of_nonneg_left hbudget hA0]
    · exact (hnot hvar).elim
    · exact (hsize hcard).elim

private lemma integrate_variance {f : ℝ → ℝ≥0∞} {b : ℝ}
    (hf : ∀ v, 0 < v → f v ≤ ENNReal.ofReal b) :
    ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens (a0 + 1 / 2) LX.bminus v) * f v ≤
      ENNReal.ofReal b := by
  have ha := a0_pos
  have hb : 0 < LX.bminus := by unfold LX.bminus; have := b0_pos; positivity
  have hi := igMeasure_Ioi (show 0 < a0 + 1 / 2 by positivity) hb
  rw [igMeasure, withDensity_apply _ measurableSet_Ioi] at hi
  calc _ ≤ ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens (a0 + 1 / 2) LX.bminus v) *
        ENNReal.ofReal b := setLIntegral_mono' measurableSet_Ioi fun v hv => mul_le_mul_right (hf v hv) _
       _ = _ := by rw [lintegral_mul_const' _ _ ENNReal.ofReal_ne_top, hi, one_mul]

private lemma prior_mass_le (hp : 1 ≤ p) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) :
    ∑ S ∈ Omega (DX X), wPrior p S.card ≤ 1 := by
  classical
  refine le_trans (b := WK n p) ?_ (lem_prior_a_WK n hp).2.2
  have hret : retained (DX X) = Finset.univ :=
    LX.retained_eq_univ_of_nonconst (β := (0 : Fin p → ℝ)) 0 hnc
  have hpret : pret (DX X) = p := LX.pret_eq_of_nonconst (β := (0 : Fin p → ℝ)) 0 hnc
  rw [Omega, hret, hpret, Finset.sum_filter, Finset.sum_powerset_apply_card
    (fun k => if k ≤ capK n p then wPrior p k else 0)]
  simp only [Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  have hr : (Finset.range (p + 1)).filter (fun k => k ≤ capK n p) = Finset.range (capK n p + 1) := by
    ext k
    simp only [Finset.mem_filter, Finset.mem_range]
    have := capK_le n p
    omega
  apply le_of_eq
  unfold WK qPrior
  rw [← hr, Finset.sum_filter]
  exact Finset.sum_congr rfl fun k _ => by split_ifs <;> simp

private lemma sum_tests (hn : 10 ^ 8 ≤ n) {s q : ℕ} {A Cw g0 t : ℝ} (hA : 1 ≤ A)
    (hCw : 1 ≤ Cw) (hg0 : 0 < g0) (hc : onsetCond s A Cw g0 n)
    (ht16 : 16 * Real.log n ≤ t) (hts : (s : ℝ) * Real.log n ≤ t) (hthi : t ≤ Real.sqrt n)
    (hqw : (q : ℝ) ≤ Cw * t) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (hs : supSize β ≤ s) (hFW : FW (Xmat (DX X)) q g0)
    (hp : 1 ≤ p) (htail : p ≤ q ∨ (2 : ℝ)⁻¹ ^ q ≤ Real.exp (-8 * t)) :
    ∑ S ∈ Omega (DX X), ENNReal.ofReal (wPrior p S.card) *
      ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens (a0 + 1 / 2) LX.bminus v) *
        testSlice X β A t (min p (q + s)) S v ≤ ENNReal.ofReal (5 * Real.exp (-8 * t)) := by
  classical
  let E := Real.exp (-8 * t)
  have hE : 0 ≤ E := (Real.exp_pos _).le
  let Ω := Omega (DX X)
  let w (S : Finset (Fin p)) := wPrior p S.card
  have hw (S : Finset (Fin p)) : 0 ≤ w S := wPrior_nonneg _ _
  have htail' : ∑ S ∈ Ω.filter (fun S => q < S.card), w S ≤ E := by
    rcases htail with h | h
    · have he : Ω.filter (fun S => q < S.card) = ∅ := by
        refine Finset.eq_empty_iff_forall_notMem.mpr fun S hS => ?_
        have := (Finset.mem_filter.mp hS).2
        have hpS : S.card ≤ p := by simpa using Finset.card_le_univ S
        omega
      rw [he, Finset.sum_empty]; exact hE
    · have h' := Frame.prior_tail_window hp hnc (∅ : Finset (Fin p)) (q := q) (by simp)
      exact (by simpa [Ω, w] using h' : (∑ S ∈ Ω.filter (fun S => q < S.card), w S) ≤ (2 : ℝ)⁻¹ ^ q).trans h
  let b (S : Finset (Fin p)) := w S * E + (if q < S.card then w S else 0)
  have hb (S : Finset (Fin p)) : 0 ≤ b S := by
    have := hw S
    dsimp only [b]
    split_ifs <;> positivity
  calc _ ≤ ∑ S ∈ Ω, ENNReal.ofReal (b S) := by
          apply Finset.sum_le_sum
          intro S _
          by_cases h : q < S.card
          · have h1 : ∀ v, 0 < v → testSlice X β A t (min p (q + s)) S v ≤ ENNReal.ofReal 1 := by
              intro v hv
              apply slice_of_pointwise (by omega) X β A t _ S hv
              intro θ _
              simpa using Frame.Qlaw_le_one X S θ v (goodResponse X β A (min p (q + s)) t)
            refine (mul_le_mul_right (integrate_variance h1) _).trans ?_
            rw [ENNReal.ofReal_one, mul_one]
            apply ENNReal.ofReal_le_ofReal
            simp only [b, if_pos h]
            change w S ≤ w S * E + w S
            linarith [mul_nonneg (hw S) hE]
          · have hv := fun v (hv : 0 < v) => slice_le hn hA hCw hg0 hc ht16 hts hthi hqw hnc hs hFW S
                (not_lt.mp h) hv
            refine (mul_le_mul_right (integrate_variance hv) _).trans ?_
            rw [← ENNReal.ofReal_mul (hw S)]
            simp [b, h, w, E]
       _ = ENNReal.ofReal (∑ S ∈ Ω, b S) := (ENNReal.ofReal_sum_of_nonneg fun S _ => hb S).symm
       _ ≤ _ := by
         apply ENNReal.ofReal_le_ofReal
         simp only [b, Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.sum_filter]
         have hmass : ∑ S ∈ Ω, w S ≤ 1 := prior_mass_le hp hnc
         change _ ≤ 5 * E
         linarith [mul_le_mul_of_nonneg_right hmass hE]

private def CX8 (s : ℕ) (M g0 : ℝ) := 2 * (4 : ℝ) ^ s * Frame.kappaF M ^ 2 / Frame.cdenF M g0

private lemma evidence_factor {s k : ℕ} {A M g0 t : ℝ} (hn : 3 ≤ n) (hp : 2 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ A) (hk : k ≤ s) (hkp : k ≤ p)
    (hA : 1 ≤ A) (hM : 0 ≤ M) (hg0 : 0 < g0)
    (hC : Real.log (CX8 s M g0) ≤ 2 * t) (hlog : Real.log n ≤ t)
    (hbudget : ((A + 1) * (s : ℝ)) * Real.log n ≤ t) :
    Frame.Dn n p k M g0 ≤ Real.exp (4 * t) := by
  have hn3 : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hn0 : (0 : ℝ) < n := by linarith
  have hL := log_ge_one hn
  have hd := Frame.cdenF_pos hM hg0
  have hb : 0 < LX.bminus := by unfold LX.bminus; have := b0_pos; positivity
  have hκ : 0 < Frame.kappaF M := Real.rpow_pos_of_pos
    (div_pos (LX.bplus_pos (show 0 ≤ 3 * M / 2 by positivity)) hb) _
  have hpos : 0 < CX8 s M g0 := by unfold CX8; positivity
  have hCx := (Real.log_le_iff_le_exp hpos).mp hC
  have h1 : ((n : ℝ) + 1) ^ ((k : ℝ) / 2) ≤ (n : ℝ) ^ k := by
    calc _ ≤ ((n : ℝ) ^ 2) ^ ((k : ℝ) / 2) :=
           Real.rpow_le_rpow (by positivity) (by nlinarith [sq_nonneg ((n : ℝ) - 2)]) (by positivity)
         _ = _ := by
           rw [← Real.rpow_natCast (n : ℝ) 2, ← Real.rpow_mul hn0.le, ← Real.rpow_natCast (n : ℝ) k]
           congr 1; push_cast; ring
  have h2 : (2 * (p : ℝ)) ^ k * ((n : ℝ) + 1) ^ ((k : ℝ) / 2) ≤
      (4 : ℝ) ^ s * Real.exp t := by
    have hpow : (2 : ℝ) ^ k ≤ 4 ^ s :=
      (pow_le_pow_left₀ (by norm_num) (by norm_num : (2 : ℝ) ≤ 4) k).trans
        (pow_le_pow_right₀ (by norm_num) hk)
    have hex : ((n : ℝ) ^ A) ^ k * (n : ℝ) ^ k ≤ Real.exp t := by
      rw [← Real.rpow_natCast ((n : ℝ) ^ A) k, ← Real.rpow_mul hn0.le,
        ← Real.rpow_natCast (n : ℝ) k, ← Real.rpow_add hn0, Real.rpow_def_of_pos hn0]
      apply Real.exp_le_exp.mpr
      have hks : (k : ℝ) ≤ s := by exact_mod_cast hk
      nlinarith [mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left hks (show 0 ≤ A + 1 by linarith)) (show 0 ≤ Real.log n by linarith)]
    rw [mul_pow, mul_assoc]
    exact mul_le_mul hpow
      ((mul_le_mul (pow_le_pow_left₀ (Nat.cast_nonneg _) hpA k) h1 (by positivity) (by positivity)).trans hex)
      (by positivity) (by positivity)
  have hroot : Real.sqrt n ≤ Real.exp t := by
    rw [Real.sqrt_eq_rpow, Real.rpow_def_of_pos hn0]
    apply Real.exp_le_exp.mpr
    linarith
  refine (Frame.Dn_le (n := n) (by omega : 1 ≤ p) (by omega : k ≤ 2 * p - 1) hM hg0).trans ?_
  calc _ = (2 * Frame.kappaF M ^ 2 / Frame.cdenF M g0) * Real.sqrt n *
          ((2 * (p : ℝ)) ^ k * ((n : ℝ) + 1) ^ ((k : ℝ) / 2)) := by ring
       _ ≤ (2 * Frame.kappaF M ^ 2 / Frame.cdenF M g0) * Real.exp t *
          ((4 : ℝ) ^ s * Real.exp t) :=
         mul_le_mul (mul_le_mul_of_nonneg_left hroot (by positivity)) h2 (by positivity) (by positivity)
       _ = CX8 s M g0 * (Real.exp t * Real.exp t) := by unfold CX8; ring
       _ ≤ Real.exp (2 * t) * (Real.exp t * Real.exp t) := mul_le_mul_of_nonneg_right hCx (by positivity)
       _ = _ := by rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring

open Classical in
private lemma markov_finish {μ : Measure (Fin n → ℝ)} {P : (Fin n → ℝ) → ℝ}
    {G : Set (Fin n → ℝ)} {t : ℝ} (ht : 16 ≤ t) (hP : Measurable P) (hG : MeasurableSet G)
    (hnoise : μ Gᶜ ≤ ENNReal.ofReal (3 * Real.exp (-(2 * t))))
    (hint : ∫⁻ ε, ENNReal.ofReal (if ε ∈ G then P ε else 0) ∂μ ≤
      ENNReal.ofReal (5 * Real.exp (-4 * t))) :
    μ {ε | Real.exp (-(t / 2)) < P ε} ≤ ENNReal.ofReal (2 * Real.exp (-(t / 2))) := by
  classical
  let a := Real.exp (-(t / 2))
  have ha : 0 < a := Real.exp_pos _
  let f (ε : Fin n → ℝ) := ENNReal.ofReal (if ε ∈ G then P ε else 0)
  have hf : Measurable f := (Measurable.ite hG hP measurable_const).ennreal_ofReal
  let B := {ε | ENNReal.ofReal a ≤ f ε}
  have hm : ENNReal.ofReal a * μ B ≤ ENNReal.ofReal (5 * Real.exp (-4 * t)) :=
    (mul_meas_ge_le_lintegral₀ (hf.aemeasurable (μ := μ)) (ENNReal.ofReal a)).trans hint
  have he : ENNReal.ofReal (5 * Real.exp (-4 * t)) =
      ENNReal.ofReal a * ENNReal.ofReal (5 * Real.exp (-7 * t / 2)) := by
    rw [← ENNReal.ofReal_mul ha.le]
    congr 1
    dsimp [a]
    rw [mul_left_comm, ← Real.exp_add]
    congr 2 <;> ring
  rw [he] at hm
  have hB := (ENNReal.mul_le_mul_iff_right (ENNReal.ofReal_pos.mpr ha).ne' ENNReal.ofReal_ne_top).mp hm
  have hsub : {ε | a < P ε} ⊆ Gᶜ ∪ B := by
    intro ε hε
    by_cases hg : ε ∈ G
    · right
      simpa [B, f, hg] using (ENNReal.ofReal_le_ofReal (le_of_lt hε) : ENNReal.ofReal a ≤ ENNReal.ofReal (P ε))
    · exact Or.inl hg
  refine ((measure_mono hsub).trans (measure_union_le _ _)).trans ((add_le_add hnoise hB).trans ?_)
  rw [← ENNReal.ofReal_add (by positivity) (by positivity)]
  apply ENNReal.ofReal_le_ofReal
  have hsmall (b u : ℝ) (hb : b ≤ Real.exp u) (v : ℝ) :
      b * Real.exp v ≤ Real.exp (u + v) := by
    rw [Real.exp_add]
    exact mul_le_mul_of_nonneg_right hb (Real.exp_pos _).le
  have h1 := hsmall 3 (3 * t / 2) (by linarith [Real.add_one_le_exp (3 * t / 2)]) (-(2 * t))
  have h2 := hsmall 5 (3 * t) (by linarith [Real.add_one_le_exp (3 * t)]) (-7 * t / 2)
  rw [show 3 * t / 2 + -(2 * t) = -(t / 2) by ring] at h1
  rw [show 3 * t + -7 * t / 2 = -(t / 2) by ring] at h2
  linarith

theorem lemmaX_tests (s : ℕ) {A M g0 : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hg0 : 0 < g0) :
    ∃ M0 : ℝ, 16 ≤ M0 ∧ (2 * (s : ℝ)) ≤ M0 ∧
      ∀ Cw : ℝ, 1 ≤ Cw → ∃ n0 : ℕ, max (10 ^ 8) (2 * s) ≤ n0 ∧
        ∀ n : ℕ, n0 ≤ n → ∀ t : ℝ, M0 * Real.log n ≤ t → t ≤ Real.sqrt n →
        ∀ (p q : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ),
          2 ≤ p → (p : ℝ) ≤ (n : ℝ) ^ A → supSize β ≤ s →
          1 ≤ q → (q : ℝ) ≤ Cw * t →
          (p ≤ q ∨ (2 : ℝ)⁻¹ ^ q ≤ Real.exp (-8 * t)) →
          (suppF β).card ≤ min q (capK n p) →
          (∀ j, ¬ IsConstVec (xcol (DX X) j)) →
          ∑ i, muVec (DX X) β i ^ 2 ≤ n * M →
          FW (Xmat (DX X)) q g0 →
          stdGaussPi n {ε | Real.exp (-(t / 2)) <
              postProb (noiseData X β ε) (badX (noiseData X β ε) β (supSize β) (CX0 A) 32 t)}
            ≤ ENNReal.ofReal (2 * Real.exp (-(t / 2))) := by
  classical
  let M0 := max 16 (max ((A + 1) * (s : ℝ)) (max 0 (Real.log (CX8 s M g0) / 2)))
  have h16 : 16 ≤ M0 := le_max_left _ _
  have hAs : (A + 1) * (s : ℝ) ≤ M0 := (le_max_left _ _).trans (le_max_right _ _)
  have hC : Real.log (CX8 s M g0) / 2 ≤ M0 :=
    (le_max_right _ _).trans ((le_max_right _ _).trans (le_max_right _ _))
  have h2s : 2 * (s : ℝ) ≤ M0 := by
    nlinarith [mul_le_mul_of_nonneg_right hA (Nat.cast_nonneg s)]
  refine ⟨M0, h16, h2s, fun Cw hCw => ?_⟩
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (test_onset (g0 := g0) (Cw := Cw) s hA)
  refine ⟨max (max (10 ^ 8) (2 * s)) N, le_max_left _ _, ?_⟩
  intro n hn t htlo hthi p q X β hp hpA hs _hq hqw htail hcap hnc hmu hFW
  have hn8 : 10 ^ 8 ≤ n := by omega
  have hn3 : 3 ≤ n := by omega
  have hn1 : 1 ≤ n := by omega
  have hc := hN n (by omega)
  have hL := log_ge_one hn3
  have hl : 0 < Real.log n := by linarith
  have ht16 : 16 * Real.log n ≤ t := (mul_le_mul_of_nonneg_right h16 hl.le).trans htlo
  have ht : 16 ≤ t := by linarith
  have hts : (s : ℝ) * Real.log n ≤ t :=
    (mul_le_mul_of_nonneg_right (show (s : ℝ) ≤ M0 by linarith [Nat.cast_nonneg (α := ℝ) s]) hl.le).trans htlo
  have hbudget := (mul_le_mul_of_nonneg_right hAs hl.le).trans htlo
  have hClog : Real.log (CX8 s M g0) ≤ 2 * t := by
    nlinarith [mul_le_mul_of_nonneg_left hL (show 0 ≤ M0 by linarith)]
  have hsp : (suppF β).card ≤ p := by simpa using Finset.card_le_univ (suppF β)
  have hss : (suppF β).card ≤ s := hs
  have hsR : ((suppF β).card : ℝ) ≤ s := by exact_mod_cast hss
  have hsq : (suppF β).card ≤ q := hcap.trans (min_le_left _ _)
  let d := min p (q + s)
  let Gy := goodResponse X β A d t
  let G := {ε | Frame.NoiseEvent A n X d (2 * t) ε}
  have hG : MeasurableSet G := Frame.measurableSet_noiseEvent _ _ _ _ _
  have hy (ε : Fin n → ℝ) : LX.ycen (noiseData X β ε) ∈ Gy ↔ ε ∈ G :=
    goodResponse_iff hn1 X β A d t ε
  have hscale : ∀ ε, LX.ycen (noiseData X β ε) ∈ Gy →
      ¬ IsConstVec (yraw (noiseData X β ε)) ∧ LX.Bev (noiseData X β ε) (3 * M / 2) := by
    intro ε hε
    have hnR : (3 : ℝ) ≤ n := by exact_mod_cast hn3
    have hden : 0 ≤ (n : ℝ) - 1 := by linarith
    have hA' : 0 ≤ 3 * A + 5 := by linarith
    have hcond : 2 * Real.sqrt (2 * t / ((n : ℝ) - 1)) +
        ((3 * A + 5) * ((suppF β).card : ℝ) * Real.log n + 5 * (2 * t)) / ((n : ℝ) - 1) ≤ 1 / 2 := by
      refine le_trans (b := 2 * Real.sqrt (2 * Real.sqrt n / ((n : ℝ) - 1)) +
        ((3 * A + 5) * (s : ℝ) * Real.log n + 10 * Real.sqrt n) / ((n : ℝ) - 1)) ?_ hc.2.2.2
      refine add_le_add (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt
        (div_le_div_of_nonneg_right (by linarith) hden)) (by norm_num)) (div_le_div_of_nonneg_right ?_ hden)
      linarith [mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hsR hA') hl.le]
    have hS := Frame.noiseEvent_scale hn3 hA hM hg0 (show 0 ≤ 2 * t by linarith) hnc hmu
      (show (suppF β).card ≤ min d p from le_min (le_min hsp (by omega)) hsp) hcond ((hy ε).mp hε)
    exact ⟨hS.2.2.1, hS.2.2.2.1⟩
  have hdraw := Frame.testing_draw_set hn3 (by omega : 1 ≤ p) hnc (hcap.trans (min_le_right _ _))
    hM hg0 hmu (fun hne => hFW _ hne hsq) Gy (goodResponse_meas X β A d t) hscale
    (responseBad X β A t) (responseBad_meas X β A t)
  let P (ε : Fin n → ℝ) := postProb (noiseData X β ε)
    (badX (noiseData X β ε) β (supSize β) (CX0 A) 32 t)
  have hm : Measurable (noiseData X β) := by unfold noiseData; fun_prop
  have hP : Measurable P := (D1.meas_postProb_badX β (supSize β) (CX0 A) 32 t).comp hm
  have hD := evidence_factor hn3 hp hpA hss hsp hA hM hg0 hClog (by linarith) hbudget
  have hSum := sum_tests hn8 hA hCw hg0 hc ht16 hts hthi hqw hnc hs hFW (by omega) htail
  apply markov_finish (P := P) (G := G) ht hP hG
    (Frame.noiseEvent_bad_le hn3 hA (by omega) hpA X d (show 0 < 2 * t by linarith))
  calc _ ≤ ENNReal.ofReal (Frame.Dn n p (suppF β).card M g0) *
        (∑ S ∈ Omega (DX X), ENNReal.ofReal (wPrior p S.card) *
          ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens (a0 + 1 / 2) LX.bminus v) *
            testSlice X β A t d S v) := by
          simp only [hy, responseBad_pullback] at hdraw
          exact hdraw
       _ ≤ ENNReal.ofReal (Real.exp (4 * t)) * ENNReal.ofReal (5 * Real.exp (-8 * t)) :=
         mul_le_mul' (ENNReal.ofReal_le_ofReal hD) hSum
       _ = _ := by
         rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, mul_left_comm, ← Real.exp_add]
         congr 2 <;> ring

end SmcBvs
