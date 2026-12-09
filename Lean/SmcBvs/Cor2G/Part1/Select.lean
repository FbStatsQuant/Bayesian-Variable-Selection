import SmcBvs.Cor2G.Part1.Core
import SmcBvs.Posterior.ClosedForm

/-!
# Corollary 2G, Part I(ii) in reduced units

Selection uses the common row event at level `log n`. A missing strong coordinate controls
the likelihood ratio for small increments. The two remaining superset tails are controlled
at cutoffs zero and `j₀` by the same row bound.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Filter Topology

namespace SmcBvs.Cor2G.P1Sel

open P1D

def js (pp : SelPar) (s0 : ℕ) : ℕ := j0kappa pp.A pp.vk s0

def Cst (pp : SelPar) (s0 : ℕ) : ℝ := p1_CstarSel s0 pp.A pp.vk

def c0max (pp : SelPar) : ℝ := (Finset.Icc 1 pp.s).fold max 0 fun k => p1_c0Sel k pp.A pp.vk

def cc (pp : SelPar) : ℝ := pp.Cβ ^ 2 / 16

def Omw (p m : ℕ) : Finset (Finset (Fin p)) := univ.filter fun S => S.card ≤ m

variable {pp : SelPar}

lemma js_ge (hv : pp.Valid) (s0 : ℕ) :
    (pp.A + 1 / 2) * s0 / thetaKappa pp.A pp.vk + 1 ≤ (js pp s0 : ℝ) := by
  have hth := thetaKappa_pos hv.one_le_A hv.vk_lt
  unfold js j0kappa
  have he : (2 * pp.A + 1) * (s0 : ℝ) / (1 - 2 * pp.A * (pp.vk - 1)) = (pp.A + 1 / 2) * s0 / thetaKappa pp.A pp.vk := by
    have hth' : (1 / 2 - pp.A * (pp.vk - 1)) ≠ 0 := by
      have := hth; unfold thetaKappa at this; exact this.ne'
    unfold thetaKappa
    have : (1 - 2 * pp.A * (pp.vk - 1)) = 2 * (1 / 2 - pp.A * (pp.vk - 1)) := by ring
    rw [this, div_eq_div_iff (mul_ne_zero two_ne_zero hth') hth']; ring
  push_cast
  rw [he]
  linarith only [Nat.le_ceil ((pp.A + 1 / 2) * s0 / thetaKappa pp.A pp.vk)]

lemma c0_le_c0max (s0 : ℕ) (h1 : 1 ≤ s0) (hs : s0 ≤ pp.s) :
    p1_c0Sel s0 pp.A pp.vk ≤ c0max pp := p1_c0Sel_le_fold pp.A pp.vk h1 hs

lemma c0max_lt_cc (hv : pp.Valid) : c0max pp < cc pp := by
  have h1 : p1_c0Sel 1 pp.A pp.vk < cc pp := c0Sel_lt_cc hv.Csel_lt le_rfl hv.one_le_s
  have hc := (p1_c0Sel_pos 1 pp.vk hv.one_le_A).trans h1
  by_contra! h
  unfold c0max at h
  rw [Finset.le_fold_max] at h
  rcases h with h | ⟨k, hk, h⟩
  · exact (not_le_of_gt hc) h
  · exact (not_le_of_gt (c0Sel_lt_cc hv.Csel_lt (mem_Icc.mp hk).1 (mem_Icc.mp hk).2)) h

/-- The selection onset adds the ridge, sample-size and large-increment bounds to the common onset. -/
structure NII (pp : SelPar) (hv : pp.Valid) (n : ℕ) : Prop where
  condI : CondI (toP1Par pp hv) n
  log_ge_9 : 9 ≤ Real.log n
  rhou_le : (toP1Par pp hv).rhou ≤ 48 * Real.log n
  n_div_4 : ((pp.s : ℝ) * (pp.A + 1) + 2) * Real.log n ≤ (n : ℝ) / 4
  tail_bound : ∀ s0 ∈ Finset.Icc 1 pp.s,
    (2 : ℝ) ^ ((3 / 2 : ℝ) * (pp.s : ℝ)) * (toP1Par pp hv).Cq ^ (js pp s0 + 1) *
      (Real.log n) ^ (pp.vk * (js pp s0 : ℝ) / 2) * (n : ℝ) ^ (-thetaKappa pp.A pp.vk) ≤ 1

theorem ev_NII (pp : SelPar) (hv : pp.Valid) : ∀ᶠ n : ℕ in atTop, NII pp hv n := by
  let P := toP1Par pp hv
  have hCq := P.Cq_pos
  have hθ := P.th_pos
  have eT : ∀ᶠ n : ℕ in atTop, ∀ s0 ∈ Finset.Icc 1 P.s,
      (2 : ℝ) ^ ((3 / 2 : ℝ) * (P.s : ℝ)) * P.Cq ^ (j0kappa P.A P.vk s0 + 1) *
        (Real.log n) ^ (P.vk * (j0kappa P.A P.vk s0 : ℝ) / 2) * (n : ℝ) ^ (-P.th) ≤ 1 := by
    rw [Filter.eventually_all_finset]
    intro s0 _
    exact ev_logrpow_mul_rpow_neg_le _ P.th _ 1 hθ (by positivity) one_pos
  have h4 : 0 ≤ 4 * ((P.s : ℝ) * (P.A + 1) + 2) := by have := P.A_pos; positivity
  filter_upwards [P.ev_CondI, ev_log_ge 9, ev_log_ge (P.rhou / 48),
    ev_c_logpow_le 1 (c := 4 * ((P.s : ℝ) * (P.A + 1) + 2)) (η := 1) h4 one_pos, eT]
    with n hI h9 hρ hq hT
  rw [pow_one] at hq
  exact
    { condI := hI
      log_ge_9 := h9
      rhou_le := by linarith only [hρ]
      n_div_4 := by
        change ((P.s : ℝ) * (P.A + 1) + 2) * Real.log n ≤ (n : ℝ) / 4
        linarith only [hq]
      tail_bound := hT }

theorem exists_nII (pp : SelPar) (hv : pp.Valid) : ∃ nII : ℕ, ∀ n, nII ≤ n → NII pp hv n :=
  Filter.eventually_atTop.mp (ev_NII pp hv)

variable {hv : pp.Valid} {n p : ℕ} {S0 : Finset (Fin p)} {m : ℕ}
  {μ : Measure (Data n p)} {bj : Fin p → ℝ}

/-- Lemma U, rate side: `(s₀(A+1) + 2) log n ≤ min((c log n - ρ_u)/8, n/4)` with `c = C_β²/16`. -/
theorem NII.lemU_rate_min_ge (hII : NII pp hv n) {s0 : ℕ} (h1 : 1 ≤ s0) (hs : s0 ≤ pp.s) :
    ((s0 : ℝ) * (pp.A + 1) + 2) * Real.log n ≤
      min ((cc pp * Real.log n - (toP1Par pp hv).rhou) / 8) ((n : ℝ) / 4) := by
  have hl : 9 ≤ Real.log n := hII.log_ge_9
  have hl0 : 0 ≤ Real.log n := by linarith only [hl]
  have hA := hv.one_le_A
  have hs0 : (1 : ℝ) ≤ s0 := by exact_mod_cast h1
  have hss : (s0 : ℝ) ≤ pp.s := by exact_mod_cast hs
  have hX : (s0 : ℝ) * (pp.A + 1) + 2 ≤ (pp.s : ℝ) * (pp.A + 1) + 2 := by
    linarith only [mul_le_mul_of_nonneg_right hss (by linarith only [hA] : (0 : ℝ) ≤ pp.A + 1)]
  have hX4 : 4 ≤ (s0 : ℝ) * (pp.A + 1) + 2 := by
    have h := mul_le_mul hs0 (show (2 : ℝ) ≤ pp.A + 1 by linarith only [hA]) (by norm_num) (Nat.cast_nonneg s0)
    linarith only [h]
  have hcc : 32 * ((s0 : ℝ) * (pp.A + 1) + 2) < cc pp := thirtytwo_margin_lt_cc hv.Csel_lt h1 hs
  refine le_min ?_ ?_
  · rw [le_div_iff₀ (by norm_num)]
    have hρ := hII.rhou_le
    have k1 := mul_le_mul_of_nonneg_right hcc.le hl0
    have k2 := mul_le_mul_of_nonneg_right hX4 hl0
    linarith only [k1, k2, hρ, hl0]
  · calc ((s0 : ℝ) * (pp.A + 1) + 2) * Real.log n ≤ ((pp.s : ℝ) * (pp.A + 1) + 2) * Real.log n :=
          mul_le_mul_of_nonneg_right hX hl0
      _ ≤ (n : ℝ) / 4 := hII.n_div_4

/-- Standing hypotheses at `n`: `n ≥ n_II`, `2 ≤ p ≤ n^A`, `1 ≤ s₀ ≤ s`, `s ≤ m ≤ c_w log n`. -/
structure Stand (pp : SelPar) (hv : pp.Valid) (n p : ℕ) (S0 : Finset (Fin p)) (m : ℕ) : Prop where
  nII : NII pp hv n
  p_ge : 2 ≤ p
  p_le : (p : ℝ) ≤ (n : ℝ) ^ pp.A
  s0_ge : 1 ≤ S0.card
  s0_le : S0.card ≤ pp.s
  m_ge : pp.s ≤ m
  m_le : (m : ℝ) ≤ pp.cw * Real.log n

private lemma Stand.logp_le (hS : Stand pp hv n p S0 m) : Real.log p ≤ pp.A * Real.log n := by
  have hn0 : (0 : ℝ) < n := by linarith only [hS.nII.condI.n_ge_256]
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (lt_of_lt_of_le two_pos hS.p_ge)
  simpa only [Real.log_rpow hn0] using Real.log_le_log hp0 hS.p_le

private lemma Stand.level (hS : Stand pp hv n p S0 m) : 1 ≤ Real.log n ∧ Real.log n ≤ Real.log n ^ 2 := by
  have h : 1 ≤ Real.log n := by linarith only [hS.nII.log_ge_9]
  exact ⟨h, by nlinarith only [h, mul_nonneg (sub_nonneg.mpr h) (Real.log_natCast_nonneg n)]⟩

/-- Selection quantities on the common row event. -/
structure P1SelAt (pp : SelPar) (hv : pp.Valid) (n p : ℕ) (S0 : Finset (Fin p)) (m : ℕ)
    (μ : Measure (Data n p)) (bj : Fin p → ℝ) where
  X : RowSetting (toP1Par pp hv) n (Data n p) μ p S0 m
  core : P1CoreInputs (toP1Par pp hv) n X
  RS : Data n p → Finset (Fin p) → ℝ
  VS : Data n p → Finset (Fin p) → ℝ
  NS : Data n p → Finset (Fin p) → ℝ
  DelS : Data n p → Finset (Fin p) → ℝ
  notExc : ∀ D, X.good (Real.log n) D → ¬ Exceptional D
  post_le : ∀ D, X.good (Real.log n) D → ∀ (E : Finset (Fin p) → Prop) (U : Finset (Finset (Fin p))),
    (∀ S ∈ Omw p m, ¬ E S → S ∈ U) →
    1 - postProbCap D m (fun S _ _ => E S) ≤ ∑ S ∈ U, X.ell D S / X.ell D S0
  signal : ∀ D, X.good (Real.log n) D → ∀ S j, j ∈ S0 \ S → S.card ≤ m → (S \ S0).card ≤ js pp S0.card →
    (n : ℝ) / 2 * (pp.φ * bj j) ^ 2 ≤ DelS D S
  Q_ge_RS : ∀ D, X.good (Real.log n) D → ∀ S, RS D S ≤ X.Q D S
  ridge_up : ∀ D, X.good (Real.log n) D → ∀ T : Finset (Fin p), T.Nonempty → T.card ≤ (toP1Par pp hv).q n →
    X.Q D T ≤ RS D T + (1 + 1 / p1_g0 pp.cψ) * (((n : ℝ) - 1) * X.sy2 D) / ((n : ℝ) + 1)
  pyth : ∀ D, X.good (Real.log n) D → ∀ S, RS D S = RS D (S ∪ S0) + VS D S
  sqrtV : ∀ D, X.good (Real.log n) D → ∀ S, Real.sqrt (DelS D S) - Real.sqrt (NS D S) ≤ Real.sqrt (VS D S)
  NS_le_Pe : ∀ D, X.good (Real.log n) D → ∀ S, NS D S ≤ X.Pe D (S ∪ S0)
  VS_nonneg : ∀ D, X.good (Real.log n) D → ∀ S, 0 ≤ VS D S
  NS_nonneg : ∀ D, X.good (Real.log n) D → ∀ S, 0 ≤ NS D S
  DelS_nonneg : ∀ D, X.good (Real.log n) D → ∀ S, 0 ≤ DelS D S

def P1SelAt.Gn (I : P1SelAt pp hv n p S0 m μ bj) : Set (Data n p) := {D | I.X.good (Real.log n) D}

structure P1SelInputs (pp : SelPar) (hv : pp.Valid) (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) (mbar : ℕ → ℕ) where
  nIn : ℕ
  at_n : ∀ n, nIn ≤ n → P1SelAt pp hv n (tr.p n) (tr.S0 n) (mbar n) (P n) (fun j => tr.beff n j)
  /-- (D7) for `Π^w`: `Π^w(S₀) > 1/2` gives `MPM^w = S₀` and every `HPM^w` equals `S₀`. -/
  D7 : ∀ n (D : Data n (tr.p n)), ¬ Exceptional D → 1 / 2 < postModelCap D (mbar n) (tr.S0 n) →
    mpmCap D (mbar n) = tr.S0 n ∧ ∀ T, IsHPMCap D (mbar n) T → T = tr.S0 n

private lemma card_union_sdiff (S T : Finset (Fin p)) : (S ∪ T).card = S.card + (T \ S).card := by
  rw [← union_sdiff_self_eq_union, card_union_of_disjoint disjoint_sdiff]

/-- On a small increment the row score and the perturbation together fit inside the noise margin. -/
private lemma noise_le (hS : Stand pp hv n p S0 m) (I : P1SelAt pp hv n p S0 m μ bj)
    {D : Data n p} (hD : D ∈ I.Gn) (F : I.X.Lem22 (Real.log n) D)
    {S : Finset (Fin p)} (hSm : S.card ≤ m) (hj : (S \ S0).card ≤ js pp S0.card) :
    I.NS D S ≤ cc pp * Real.log n := by
  let P := toP1Par pp hv
  let T := S ∪ S0
  let d : ℝ := (S0.card : ℝ) + js pp S0.card
  have hd : (T.card : ℝ) ≤ d := by
    change ((S ∪ S0).card : ℝ) ≤ (S0.card : ℝ) + js pp S0.card
    rw [union_comm, card_union_sdiff, Nat.cast_add]
    have hj' : (((S \ S0).card : ℕ) : ℝ) ≤ ((js pp S0.card : ℕ) : ℝ) := Nat.cast_le.mpr hj
    linarith only [hj']
  have hT : 1 ≤ T.card := hS.s0_ge.trans (card_le_card subset_union_right)
  have hq := I.X.card_union_le_q hS.nII.condI hSm
  have hg : I.X.good (Real.log n) D := hD
  have hw := hg.2.2 T hT hq
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (lt_of_lt_of_le two_pos hS.p_ge)
  have h5 : Real.log 5 + 1 ≤ 8 / 3 := by
    rw [show (5 : ℝ) = 2 ^ 2 * (5 / 4) by norm_num, Real.log_mul (by norm_num) (by norm_num), Real.log_pow]
    push_cast
    linarith only [Real.log_two_lt_d9, Real.log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 5 / 4)]
  have hlog : Real.log (5 * (p : ℝ)) + 1 ≤ pp.A * Real.log n + 8 / 3 := by
    rw [Real.log_mul (by norm_num) hp0.ne']
    linarith only [h5, hS.logp_le]
  have hA := hv.one_le_A
  have hl := Real.log_natCast_nonneg n
  have hA0 : 0 ≤ pp.A := by linarith only [hA]
  have hxd : I.X.xd T.card (Real.log n) ≤ d * (pp.A * Real.log n + 8 / 3) + Real.log n := by
    unfold RowSetting.xd
    have h := (mul_le_mul_of_nonneg_left hlog (Nat.cast_nonneg T.card)).trans
      (mul_le_mul_of_nonneg_right hd (by positivity))
    show (T.card : ℝ) * (Real.log (5 * (p : ℝ)) + 1) + Real.log n ≤ d * (pp.A * Real.log n + 8 / 3) + Real.log n
    linarith only [h]
  have hv0 : 0 ≤ 8 * pp.vk := by linarith only [hv.one_le_vk]
  have hv3 : pp.vk < 3 / 2 := P.vk_lt
  have hconst : 8 * pp.vk * (8 / 3) ≤ 32 := by linarith only [hv3]
  have hd0 : 0 ≤ d := by dsimp [d]; positivity
  have hmarg : 4 * pp.vk * Cst pp S0.card ≤ cc pp :=
    (four_vk_Cst_lt_cc hv.Csel_lt hS.s0_ge hS.s0_le).le
  calc I.NS D S ≤ I.X.WT D T + P.hn n := (I.NS_le_Pe D hD S).trans (F.N2a T hT hq)
    _ ≤ 8 * pp.vk * (pp.A * d + 1) * Real.log n + 32 * d + 1 := by
      have hW : I.X.WT D T ≤ 8 * pp.vk * (d * (pp.A * Real.log n + 8 / 3) + Real.log n) :=
        hw.trans (mul_le_mul_of_nonneg_left hxd hv0)
      have h1 : P.hn n ≤ 1 := hS.nII.condI.d3
      linarith only [hW, h1, mul_le_mul_of_nonneg_right hconst hd0]
    _ ≤ 4 * pp.vk * Cst pp S0.card * Real.log n := P.lemU_noise_le hS.nII.log_ge_9 hS.s0_ge
    _ ≤ _ := mul_le_mul_of_nonneg_right hmarg hl

private lemma signal_le (hS : Stand pp hv n p S0 m) (I : P1SelAt pp hv n p S0 m μ bj)
    {D : Data n p} (hD : D ∈ I.Gn) {S : Finset (Fin p)} (hSm : S.card ≤ m) {j : Fin p}
    (hj : j ∈ S0 \ S) (hstrong : pp.Cβ * tNp n p ≤ pp.φ * bj j) (hJ : (S \ S0).card ≤ js pp S0.card) :
    4 * cc pp * Real.log n ≤ I.DelS D S := by
  have hn : (0 : ℝ) < n := by linarith only [hS.nII.condI.n_ge_256]
  have hp : (0 : ℝ) < p := by exact_mod_cast (lt_of_lt_of_le two_pos hS.p_ge)
  have hβ := (p1_CselKappa_pos hv.one_le_s hv.one_le_A hv.one_le_vk hv.vk_lt).trans hv.Csel_lt
  have hl : Real.log n / 2 ≤ Real.log ((p : ℝ) * Real.sqrt n) := by
    rw [Real.log_mul hp.ne' (Real.sqrt_pos.mpr hn).ne', Real.log_sqrt hn.le]
    linarith only [Real.log_natCast_nonneg p]
  have hpos : 0 ≤ Real.log ((p : ℝ) * Real.sqrt n) / n :=
    div_nonneg (by linarith only [hl, Real.log_natCast_nonneg n]) hn.le
  have hsq : (pp.Cβ * tNp n p) ^ 2 ≤ (pp.φ * bj j) ^ 2 :=
    pow_le_pow_left₀ (mul_nonneg hβ.le (Real.sqrt_nonneg _)) hstrong 2
  rw [mul_pow, tNp, Real.sq_sqrt hpos] at hsq
  have hscale : (n : ℝ) / 2 * (pp.Cβ ^ 2 * (Real.log ((p : ℝ) * Real.sqrt n) / n)) =
      pp.Cβ ^ 2 / 2 * Real.log ((p : ℝ) * Real.sqrt n) := by field_simp [hn.ne'] <;> ring
  have h := mul_le_mul_of_nonneg_left hsq (show 0 ≤ (n : ℝ) / 2 by positivity)
  rw [hscale] at h
  unfold cc
  linarith only [mul_le_mul_of_nonneg_left hl (show 0 ≤ pp.Cβ ^ 2 / 2 by positivity),
    h, I.signal D hD S j hj hSm hJ]

/-- A positive denominator bounded by twice the sample size makes a gap of eight times
the target rate sufficient for the logarithmic penalty. -/
private lemma log_penalty {z u N ν r : ℝ} (hz : 0 < z) (hu : 0 < u) (hr : 0 ≤ r)
    (hN : 0 ≤ N) (huN : u ≤ 2 * N) (hrN : r ≤ N / 4) (hgap : 8 * r ≤ z - u)
    (hν : N / 2 ≤ ν) : r ≤ ν * (Real.log z - Real.log u) := by
  have hg : 0 ≤ z - u := by linarith only [hgap, hr]
  have hx : (z - u) / z ≤ Real.log z - Real.log u := by
    have h := Real.log_le_sub_one_of_pos (div_pos hu hz)
    rw [Real.log_div hu.ne' hz.ne'] at h
    rw [sub_div, div_self hz.ne']
    linarith only [h]
  have hrate : r ≤ N / 2 * ((z - u) / z) := by
    rw [← mul_div_assoc, le_div_iff₀ hz]
    linarith only [mul_le_mul_of_nonneg_left huN hr, mul_le_mul_of_nonneg_right hrN hg,
      mul_le_mul_of_nonneg_right hgap hN]
  exact hrate.trans (mul_le_mul hν hx (div_nonneg hg hz.le) (by linarith only [hν, hN]))

/-- Weight and determinant cost for adjoining the missing coordinates, on the log scale. -/
private lemma log_model_cost (hS : Stand pp hv n p S0 m) (I : P1SelAt pp hv n p S0 m μ bj)
    (D : Data n p) {S : Finset (Fin p)} {j : Fin p} (hj : j ∈ S0 \ S) :
    Real.log (I.X.w S.card) - Real.log (I.X.w (S ∪ S0).card) +
      (Real.log (I.X.Dd D (S ∪ S0)) - Real.log (I.X.Dd D S)) / 2 ≤
      S0.card * (pp.A + 1) * Real.log n := by
  let d := (S0 \ S).card
  have hd1 : 0 < d := card_pos.mpr ⟨j, hj⟩
  have hc : (S ∪ S0).card = S.card + d := card_union_sdiff S S0
  have hs : S.card < (S ∪ S0).card := by omega
  have hp : (S ∪ S0).card ≤ p := by simpa using (card_le_card (subset_univ (S ∪ S0)))
  have hw := I.core.D3a S.card (S ∪ S0).card hs hp
  have hdet := I.core.D2c D S (S ∪ S0) subset_union_left
  have hdiff : (S ∪ S0).card - S.card = d := by omega
  rw [hdiff] at hw hdet
  have hlogw := Real.log_le_log (div_pos (I.core.w_pos _) (I.core.w_pos _)) hw
  have hDpos : ∀ T, 0 < I.X.Dd D T := fun T => one_pos.trans_le (I.core.D2a D T)
  have hlogd := Real.log_le_log (div_pos (hDpos _) (hDpos _)) hdet
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (lt_of_lt_of_le two_pos hS.p_ge)
  rw [Real.log_div (I.core.w_pos _).ne' (I.core.w_pos _).ne', Real.log_pow,
    Real.log_mul (by norm_num) hp0.ne'] at hlogw
  rw [Real.log_div (hDpos _).ne' (hDpos _).ne', Real.log_pow] at hlogd
  have hn := hS.nII.condI.n_ge_256
  have hquad : (4 : ℝ) * ((n : ℝ) + 1) ≤ (n : ℝ) ^ 2 := by
    nlinarith only [hn, mul_nonneg (show 0 ≤ (n : ℝ) - 8 by linarith only [hn]) (Nat.cast_nonneg n)]
  have hlog := Real.log_le_log (by positivity) hquad
  rw [Real.log_mul (by norm_num) (by positivity), Real.log_pow,
    show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow] at hlog
  have hunit : Real.log 2 + Real.log p + Real.log ((n : ℝ) + 1) / 2 ≤ (pp.A + 1) * Real.log n := by
    push_cast at hlog
    linarith only [hlog, hS.logp_le]
  have hd : (d : ℝ) ≤ S0.card := by exact_mod_cast (card_le_card (sdiff_subset : S0 \ S ⊆ S0))
  have hA : 0 ≤ pp.A := by linarith only [hv.one_le_A]
  have hnlog := Real.log_natCast_nonneg n
  linarith only [hlogw, hlogd, mul_le_mul_of_nonneg_left hunit (Nat.cast_nonneg d),
    mul_le_mul_of_nonneg_right hd (show 0 ≤ (pp.A + 1) * Real.log n by positivity)]

set_option maxHeartbeats 600000 in
/-- A small-increment model missing a strong coordinate loses a factor of at least n²
relative to its union with the true support. -/
lemma lemU (hv : pp.Valid) (hS : Stand pp hv n p S0 m) (I : P1SelAt pp hv n p S0 m μ bj)
    {D : Data n p} (hD : D ∈ I.Gn) {S : Finset (Fin p)} (hSm : S.card ≤ m) {j : Fin p}
    (hj : j ∈ S0 \ S) (hjJ : pp.Cβ * Real.sqrt (Real.log (p * Real.sqrt n) / n) ≤ pp.φ * bj j)
    (hJ' : (S \ S0).card ≤ js pp S0.card) :
    I.X.ell D S / I.X.ell D (S ∪ S0) ≤ (n : ℝ) ^ (-(2 : ℝ)) := by
  let P := toP1Par pp hv
  let T := S ∪ S0
  have hI : CondI P n := hS.nII.condI
  have F := I.X.lem2_2 hI I.core hS.level.1 hS.level.2 hD
  have hn : (0 : ℝ) < n := by linarith only [hI.n_ge_256]
  have hN : 0 ≤ (n : ℝ) - 1 := by linarith only [hI.n_ge_256]
  have hl := Real.log_natCast_nonneg n
  have hc : 0 ≤ cc pp * Real.log n := by unfold cc; positivity
  have hΔ := signal_le hS I hD hSm hj hjJ hJ'
  have hnoise := noise_le hS I hD F hSm hJ'
  have hV : cc pp * Real.log n ≤ I.VS D S := by
    have h1 : 2 * Real.sqrt (cc pp * Real.log n) ≤ Real.sqrt (I.DelS D S) := by
      calc 2 * Real.sqrt (cc pp * Real.log n) = Real.sqrt (4 * (cc pp * Real.log n)) := by
            rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 4)]
            norm_num
        _ ≤ _ := Real.sqrt_le_sqrt (by linarith only [hΔ])
    have h2 := Real.sqrt_le_sqrt hnoise
    have h3 : Real.sqrt (cc pp * Real.log n) ≤ Real.sqrt (I.VS D S) := by
      linarith only [h1, h2, I.sqrtV D hD S]
    have h4 := pow_le_pow_left₀ (Real.sqrt_nonneg _) h3 2
    simpa only [Real.sq_sqrt hc, Real.sq_sqrt (I.VS_nonneg D hD S)] using h4
  have hTne : T.Nonempty := (Finset.card_pos.mp hS.s0_ge).mono subset_union_right
  have hq := I.X.card_union_le_q hI hSm
  have hridge := I.ridge_up D hD T hTne hq
  have hg0 : 0 ≤ 1 + 1 / P.g0 := by have := P.g0_pos; positivity
  have hρ : (1 + 1 / P.g0) * (((n : ℝ) - 1) * I.X.sy2 D) / ((n : ℝ) + 1) ≤ P.rhou := by
    rw [P.rhou_eq, div_le_iff₀ (by positivity)]
    have hs := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left F.E2b hN) hg0
    have hM := mul_nonneg hg0 (show 0 ≤ P.ME + 1 by linarith only [P.ME_pos])
    linarith only [hs, hM]
  have hgap : cc pp * Real.log n - P.rhou ≤ I.X.Q D S - I.X.Q D T := by
    change I.X.Q D T ≤ I.RS D T + (1 + 1 / P.g0) * (((n : ℝ) - 1) * I.X.sy2 D) / ((n : ℝ) + 1) at hridge
    linarith only [hridge, hρ, I.Q_ge_RS D hD S, I.pyth D hD S, hV]
  have hmean : (I.X.mu2 D + I.X.th2 D) / n ≤ P.B := by
    rw [P.B_eq, div_le_iff₀ hn]
    linarith only [F.E0_des.E, F.E0_des.C]
  have heps := P.eps1_le_eps1Star hS.level.2
  have hden : 2 * I.X.b D + I.X.Q D T ≤ 2 * (n : ℝ) := by
    have hmono := I.core.Qmono D S0 T subset_union_right
    linarith only [hmono, I.core.D4 D, hmean, F.E2c.2, (abs_le.mp F.E1a).2,
      F.E1b, mul_le_mul_of_nonneg_left heps hN, hI.d5]
  let r := ((S0.card : ℝ) * (pp.A + 1) + 2) * Real.log n
  have hrate : r ≤ min ((cc pp * Real.log n - P.rhou) / 8) ((n : ℝ) / 4) :=
    hS.nII.lemU_rate_min_ge hS.s0_ge hS.s0_le
  have h8 : 8 * r ≤ I.X.Q D S - I.X.Q D T := by
    linarith only [hrate.trans (min_le_left _ _), hgap]
  have hν : (n : ℝ) / 2 ≤ I.X.nu := by rw [I.X.nu_eq]; linarith only [hn]
  have hA := hv.one_le_A
  have hr0 : 0 ≤ r := by
    have : 0 ≤ pp.A := by linarith only [hA]
    dsimp only [r]
    positivity
  have hb := F.E2c.1
  have hz : ∀ U, 0 < 2 * I.X.b D + I.X.Q D U := fun U => by linarith only [hb, I.core.Q_nn D U]
  have hpen := log_penalty (hz S) (hz T) hr0 hn.le hden (hrate.trans (min_le_right _ _))
    (by linarith only [h8] : 8 * r ≤ (2 * I.X.b D + I.X.Q D S) - (2 * I.X.b D + I.X.Q D T)) hν
  have he := I.X.ell_pos I.core hb
  rw [← Real.log_le_log_iff (div_pos (he S) (he T)) (Real.rpow_pos_of_pos hn _),
    Real.log_div (he S).ne' (he T).ne', Real.log_rpow hn,
    I.X.log_ell I.core hb S, I.X.log_ell I.core hb (S ∪ S0)]
  dsimp only [r, T] at hpen
  linarith only [hpen, log_model_cost hS I D hj]

/-- The superset envelope at the selection level, including the case of cutoff zero. -/
private lemma sum_BF_le (hS : Stand pp hv n p S0 m) (I : P1SelAt pp hv n p S0 m μ bj)
    {D : Data n p} (hD : D ∈ I.Gn) (k : ℕ) : ∑ J ∈ I.X.Jbig k, I.X.BF D J ≤ I.X.UpsK k D := by
  refine I.X.lemSup_a hS.nII.condI I.core k hS.level.1 hS.level.2 ?_ hD
  linarith only [mul_nonneg (Nat.cast_nonneg k) (Real.log_natCast_nonneg n)]

def Zn (I : P1SelAt pp hv n p S0 m μ bj) (D : Data n p) : ℝ := I.X.K11 * I.X.UpsK (js pp S0.card) D

/-- Sum over any size-admissible family missing a strong coordinate in each model. -/
lemma under_bound (hv : pp.Valid) (hS : Stand pp hv n p S0 m) (I : P1SelAt pp hv n p S0 m μ bj)
    {D : Data n p} (hD : D ∈ I.Gn) (U : Finset (Finset (Fin p))) (hU : ∀ S ∈ U, S ∈ Omw p m)
    (hUj : ∀ S ∈ U, ∃ j ∈ S0 \ S, pp.Cβ * tNp n p ≤ pp.φ * bj j) :
    ∑ S ∈ U, I.X.ell D S / I.X.ell D S0 ≤
      2 ^ S0.card * (n : ℝ) ^ (-(2 : ℝ)) * (1 + I.X.UpsK 0 D) + 2 ^ S0.card * Zn I D := by
  classical
  set κ := (n : ℝ) ^ (-(2 : ℝ))
  have hκ0 : 0 ≤ κ := Real.rpow_nonneg (Nat.cast_nonneg _) _
  have hκ : ∀ S ∈ U, (S \ S0).card ≤ js pp S0.card → I.X.ell D S / I.X.ell D (S ∪ S0) ≤ κ := by
    intro S hSU hJ
    obtain ⟨j, hj, hstrong⟩ := hUj S hSU
    exact lemU hv hS I hD (mem_filter.mp (hU S hSU)).2 hj hstrong hJ
  have F := I.X.lem2_2 hS.nII.condI I.core hS.level.1 hS.level.2 hD
  have hb := F.E2c.1
  have hBF0 : ∀ J, 0 ≤ I.X.BF D J := fun J => (I.X.BF_pos I.core hb J).le
  have hD11 : ∀ S, I.X.ell D S / I.X.ell D (S ∪ S0) ≤ I.X.K11 := by
    intro S
    rw [I.X.K11_eq]
    exact I.X.D11 I.core hb S
  have hK0 := I.X.K11_pos.le
  set h : Finset (Fin p) → ℝ := fun J =>
    if J.card ≤ js pp S0.card then κ * I.X.BF D J else I.X.K11 * I.X.BF D J with hh
  have hh0 : ∀ J, 0 ≤ h J := by intro J; simp only [hh]; split_ifs <;> exact mul_nonneg (by assumption) (hBF0 J)
  -- pointwise: `ℓ(S)/ℓ(S₀) = ℓ(S)/ℓ(S') · BF_{J'(S)} ≤ h(J'(S))`
  have hpt : ∀ S ∈ U, I.X.ell D S / I.X.ell D S0 ≤ h (S \ S0) := by
    intro S hSU
    have hS' : S0 ∪ (S \ S0) = S ∪ S0 := by rw [union_sdiff_self_eq_union, union_comm]
    have heq : I.X.ell D S / I.X.ell D S0 = (I.X.ell D S / I.X.ell D (S ∪ S0)) * I.X.BF D (S \ S0) := by
      change _ = _ * (I.X.ell D (S0 ∪ (S \ S0)) / I.X.ell D S0)
      rw [hS']
      field_simp [(I.X.ell_pos I.core hb (S ∪ S0)).ne', (I.X.ell_pos I.core hb S0).ne'] <;> ring
    rw [heq]; simp only [hh]
    split_ifs with hc
    · exact mul_le_mul_of_nonneg_right (hκ S hSU hc) (hBF0 _)
    · exact mul_le_mul_of_nonneg_right (hD11 S) (hBF0 _)
  -- fibres of `S ↦ J'(S)` have at most `2^{s₀}` elements
  have hfib : ∀ J, (U.filter fun S => S \ S0 = J).card ≤ 2 ^ S0.card := by
    intro J
    have hinj : Set.InjOn (fun S => S ∩ S0) (U.filter fun S => S \ S0 = J) := by
      intro S hS1 T hT1 hST
      simp only [coe_filter, Set.mem_setOf_eq] at hS1 hT1
      simp only at hST
      rw [← sdiff_union_inter S S0, ← sdiff_union_inter T S0, hS1.2, hT1.2, hST]
    calc (U.filter fun S => S \ S0 = J).card ≤ S0.powerset.card :=
          card_le_card_of_injOn _ (fun S _ => mem_powerset.mpr inter_subset_right) hinj
      _ = 2 ^ S0.card := card_powerset _
  set A := (univ \ S0).powerset.filter fun J => J.card ≤ m with hA
  have himg : U.image (fun S => S \ S0) ⊆ A := by
    intro J hJ
    obtain ⟨S, hSU, rfl⟩ := mem_image.mp hJ
    have hm : S.card ≤ m := (mem_filter.mp (hU S hSU)).2
    simp only [hA, mem_filter, mem_powerset]
    exact ⟨sdiff_subset_sdiff (subset_univ _) (subset_refl _), le_trans (card_le_card sdiff_subset) hm⟩
  have hstep1 : ∑ S ∈ U, I.X.ell D S / I.X.ell D S0 ≤ 2 ^ S0.card * ∑ J ∈ A, h J := by
    calc ∑ S ∈ U, I.X.ell D S / I.X.ell D S0 ≤ ∑ S ∈ U, h (S \ S0) := sum_le_sum hpt
      _ = ∑ J ∈ U.image (fun S => S \ S0), (U.filter fun S => S \ S0 = J).card • h J := sum_comp _ _
      _ ≤ ∑ J ∈ U.image (fun S => S \ S0), 2 ^ S0.card * h J := by
          apply sum_le_sum; intro J _; rw [nsmul_eq_mul]
          exact mul_le_mul_of_nonneg_right (by exact_mod_cast hfib J) (hh0 J)
      _ = 2 ^ S0.card * ∑ J ∈ U.image (fun S => S \ S0), h J := by rw [mul_sum]
      _ ≤ 2 ^ S0.card * ∑ J ∈ A, h J := by
          exact mul_le_mul_of_nonneg_left (sum_le_sum_of_subset_of_nonneg himg (fun J _ _ => hh0 J)) (by positivity)
  -- split `A` by `|J| ≤ j_*`
  have hsplit : ∑ J ∈ A, h J = κ * ∑ J ∈ A.filter (fun J => J.card ≤ js pp S0.card), I.X.BF D J
      + I.X.K11 * ∑ J ∈ A.filter (fun J => ¬ J.card ≤ js pp S0.card), I.X.BF D J := by
    simp only [hh]; rw [sum_ite, mul_sum, mul_sum]
  have hsmall : ∑ J ∈ A.filter (fun J => J.card ≤ js pp S0.card), I.X.BF D J ≤ 1 + I.X.UpsK 0 D := by
    have hsub : A.filter (fun J => J.card ≤ js pp S0.card) ⊆ insert ∅ (I.X.Jbig 0) := by
      intro J hJ
      by_cases h : J = ∅
      · simp [h]
      · have hm := (mem_filter.mp hJ).1
        obtain ⟨hpow, hcard⟩ := mem_filter.mp hm
        apply mem_insert_of_mem
        exact (I.X.mem_Jbig).mpr ⟨(Finset.subset_sdiff.mp (mem_powerset.mp hpow)).2,
          card_pos.mpr (nonempty_iff_ne_empty.mpr h), hcard⟩
    have hempty : (∅ : Finset (Fin p)) ∉ I.X.Jbig 0 := by
      intro h
      simpa using ((I.X.mem_Jbig).mp h).2.1
    have hBF : I.X.BF D ∅ = 1 := by simp [RowSetting.BF, (I.X.ell_pos I.core hb S0).ne']
    calc _ ≤ ∑ J ∈ insert ∅ (I.X.Jbig 0), I.X.BF D J :=
          sum_le_sum_of_subset_of_nonneg hsub (fun J _ _ => hBF0 J)
      _ ≤ _ := by rw [sum_insert hempty, hBF]; linarith only [sum_BF_le hS I hD 0]
  have hlarge : ∑ J ∈ A.filter (fun J => ¬ J.card ≤ js pp S0.card), I.X.BF D J ≤ I.X.UpsK (js pp S0.card) D := by
    refine le_trans ?_ (sum_BF_le hS I hD _)
    refine sum_le_sum_of_subset_of_nonneg ?_ (fun J _ _ => hBF0 J)
    intro J hJ
    obtain ⟨hJA, hsize⟩ := mem_filter.mp hJ
    obtain ⟨hpow, hcard⟩ := mem_filter.mp hJA
    exact (I.X.mem_Jbig).mpr ⟨(Finset.subset_sdiff.mp (mem_powerset.mp hpow)).2, lt_of_not_ge hsize, hcard⟩
  calc ∑ S ∈ U, I.X.ell D S / I.X.ell D S0 ≤ 2 ^ S0.card * ∑ J ∈ A, h J := hstep1
    _ = 2 ^ S0.card * (κ * ∑ J ∈ A.filter (fun J => J.card ≤ js pp S0.card), I.X.BF D J
          + I.X.K11 * ∑ J ∈ A.filter (fun J => ¬ J.card ≤ js pp S0.card), I.X.BF D J) := by rw [hsplit]
    _ ≤ 2 ^ S0.card * (κ * (1 + I.X.UpsK 0 D) + I.X.K11 * I.X.UpsK (js pp S0.card) D) := by gcongr
    _ = _ := by unfold Zn; ring

/-- Strict supersets have distinct nonempty increments. -/
lemma super_bound (hv : pp.Valid) (hS : Stand pp hv n p S0 m) (I : P1SelAt pp hv n p S0 m μ bj)
    {D : Data n p} (hD : D ∈ I.Gn) :
    ∑ S ∈ (Omw p m).filter (fun S => S0 ⊆ S ∧ S ≠ S0), I.X.ell D S / I.X.ell D S0 ≤ I.X.UpsK 0 D := by
  classical
  let U := (Omw p m).filter (fun S => S0 ⊆ S ∧ S ≠ S0)
  have hinj : Set.InjOn (fun S => S \ S0) U := by
    intro S hS1 T hT1 hST
    have h1 : S0 ⊆ S := (mem_filter.mp hS1).2.1
    have h2 : S0 ⊆ T := (mem_filter.mp hT1).2.1
    simp only at hST
    rw [← union_sdiff_of_subset h1, ← union_sdiff_of_subset h2, hST]
  have hsub : U.image (fun S => S \ S0) ⊆ I.X.Jbig 0 := by
    intro J hJ
    obtain ⟨S, hSU, rfl⟩ := mem_image.mp hJ
    obtain ⟨hm, h0, hne⟩ := mem_filter.mp hSU
    apply (I.X.mem_Jbig).mpr
    exact ⟨sdiff_disjoint, card_pos.mpr (sdiff_nonempty.mpr (fun h => hne (subset_antisymm h h0))),
      (card_le_card sdiff_subset).trans (mem_filter.mp hm).2⟩
  have hb := (I.X.lem2_2 hS.nII.condI I.core hS.level.1 hS.level.2 hD).E2c.1
  calc ∑ S ∈ U, I.X.ell D S / I.X.ell D S0 = ∑ S ∈ U, I.X.BF D (S \ S0) := by
        apply sum_congr rfl; intro S hSU
        unfold RowSetting.BF
        change _ = I.X.ell D (S0 ∪ (S \ S0)) / I.X.ell D S0
        rw [union_sdiff_of_subset (mem_filter.mp hSU).2.1]
    _ = ∑ J ∈ U.image (fun S => S \ S0), I.X.BF D J := (sum_image hinj).symm
    _ ≤ ∑ J ∈ I.X.Jbig 0, I.X.BF D J :=
      sum_le_sum_of_subset_of_nonneg hsub (fun J _ _ => (I.X.BF_pos I.core hb J).le)
    _ ≤ _ := sum_BF_le hS I hD 0

private lemma large_increment_rate (hS : Stand pp hv n p S0 m) (I : P1SelAt pp hv n p S0 m μ bj) :
    I.X.K11 * ((toP1Par pp hv).Cq * rNKappa n p pp.vk) ^ (js pp S0.card + 1) ≤ rNKappa n p pp.vk := by
  let P := toP1Par pp hv
  let k := js pp S0.card
  let θ := thetaKappa pp.A pp.vk
  let L := Real.log n
  let r := rNKappa n p pp.vk
  have hn : (0 : ℝ) < n := by linarith only [hS.nII.condI.n_ge_256]
  have hp : (0 : ℝ) < p := by exact_mod_cast (lt_of_lt_of_le two_pos hS.p_ge)
  have hl : 1 < L := by change 1 < Real.log n; linarith only [hS.nII.log_ge_9]
  have hl0 : 0 < L := one_pos.trans hl
  have hp1 := one_le_two.trans hS.p_ge
  have hr : 0 < r := rNKappa_pos pp.vk hl hp1
  have hθ : 0 < θ := P.th_pos
  have hq := P.Cq_pos
  have h2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have hpl : Real.log p ≤ pp.A * L := hS.logp_le
  have hlogr : Real.log r ≤ -θ * L + pp.vk / 2 * Real.log L := by
    change Real.log (rNKappa n p pp.vk) ≤ _
    rw [log_rN pp.vk hl hp1]
    have h := mul_le_mul_of_nonneg_left hpl (sub_nonneg.mpr hv.one_le_vk)
    dsimp only [θ, thetaKappa, L] at h ⊢
    linarith only [h]
  have hjs : (pp.A + 1 / 2) * S0.card + θ ≤ (k : ℝ) * θ := by
    have h : (pp.A + 1 / 2) * S0.card / θ ≤ (k : ℝ) - 1 := by
      dsimp only [k, θ]
      linarith only [js_ge hv S0.card]
    linarith only [(div_le_iff₀ hθ).mp h]
  have hK : Real.log I.X.K11 ≤ 3 / 2 * (pp.s : ℝ) * Real.log 2 +
      (S0.card : ℝ) * (pp.A + 1 / 2) * L := by
    have hn2 : Real.log ((n : ℝ) + 1) ≤ Real.log 2 + L := by
      change Real.log ((n : ℝ) + 1) ≤ Real.log 2 + Real.log n
      rw [← Real.log_mul (by norm_num) hn.ne']
      exact Real.log_le_log (by positivity) (by linarith only [hS.nII.condI.n_ge_256])
    have hs0 : (S0.card : ℝ) ≤ pp.s := by exact_mod_cast hS.s0_le
    rw [I.X.K11_eq]
    change Real.log ((2 * (p : ℝ)) ^ S0.card * ((n : ℝ) + 1) ^ ((S0.card : ℝ) / 2)) ≤ _
    rw [Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_rpow (by positivity),
      Real.log_mul (by norm_num) hp.ne']
    linarith only [mul_le_mul_of_nonneg_left hn2 (Nat.cast_nonneg S0.card),
      mul_le_mul_of_nonneg_left hpl (Nat.cast_nonneg S0.card), mul_le_mul_of_nonneg_right hs0 h2]
  have ht := hS.nII.tail_bound S0.card (mem_Icc.mpr ⟨hS.s0_ge, hS.s0_le⟩)
  change (2 : ℝ) ^ ((3 / 2 : ℝ) * pp.s) * P.Cq ^ (k + 1) * L ^ (pp.vk * k / 2) * (n : ℝ) ^ (-θ) ≤ 1 at ht
  have htlog := Real.log_le_log (by positivity) ht
  rw [Real.log_one, Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity), Real.log_rpow (by norm_num), Real.log_pow,
    Real.log_rpow hl0, Real.log_rpow hn] at htlog
  change I.X.K11 * (P.Cq * r) ^ (k + 1) ≤ r
  rw [← Real.log_le_log_iff (mul_pos I.X.K11_pos (pow_pos (mul_pos hq hr) _)) hr,
    Real.log_mul I.X.K11_pos.ne' (by positivity), Real.log_pow, Real.log_mul hq.ne' hr.ne']
  push_cast at htlog ⊢
  have hjr := mul_le_mul_of_nonneg_left hlogr (Nat.cast_nonneg k)
  have hjθ := mul_le_mul_of_nonneg_right hjs hl0.le
  dsimp only [L] at htlog hK hjr hjθ
  linarith only [htlog, hK, hjr, hjθ]

lemma lem3_5_tail (hv : pp.Valid) (hS : Stand pp hv n p S0 m) (I : P1SelAt pp hv n p S0 m μ bj)
    {Θ : ℝ} (hΘ : 1 ≤ Θ) :
    μ {D | Θ * rNKappa n p pp.vk < Zn I D} ≤
      ENNReal.ofReal (16 * Real.exp (toP1Par pp hv).rhow * Ksel S0.card (js pp S0.card) * Θ ^ (-(2 / 3 : ℝ))) := by
  refine le_trans (measure_mono ?_) (I.X.lemSup_c hS.nII.condI I.core (js pp S0.card) hΘ)
  intro D hD
  change Θ * rNKappa n p pp.vk < I.X.K11 * I.X.UpsK (js pp S0.card) D at hD
  show Θ * ((toP1Par pp hv).Cq * rNKappa n p pp.vk) ^ (js pp S0.card + 1) < I.X.UpsK (js pp S0.card) D
  apply lt_of_not_ge
  intro h
  have h1 := mul_le_mul_of_nonneg_left h I.X.K11_pos.le
  have h2 := mul_le_mul_of_nonneg_left (large_increment_rate hS I) (show 0 ≤ Θ by linarith only [hΘ])
  linarith only [hD, h1, h2]

/-- `max_{1 ≤ s₀ ≤ s} max{K_{s₀,0}, K_{s₀,j_*(s₀)}}`. -/
def KselMax (s : ℕ) (A varkappa : ℝ) : ℝ :=
  (Finset.Icc 1 s).fold max 0 fun k => max (Ksel k 0) (Ksel k (j0kappa A varkappa k))

lemma Ksel_le_max {s s0 : ℕ} (h1 : 1 ≤ s0) (hs : s0 ≤ s) (A varkappa : ℝ) :
    Ksel s0 0 ≤ KselMax s A varkappa ∧ Ksel s0 (j0kappa A varkappa s0) ≤ KselMax s A varkappa := by
  have h : max (Ksel s0 0) (Ksel s0 (j0kappa A varkappa s0)) ≤ KselMax s A varkappa := by
    unfold KselMax; rw [Finset.le_fold_max]; exact Or.inr ⟨s0, Finset.mem_Icc.mpr ⟨h1, hs⟩, le_rfl⟩
  exact ⟨le_trans (le_max_left _ _) h, le_trans (le_max_right _ _) h⟩

/-- `Θ_ε := max{1, (48 e^{ρ_w} K_max / ε)^{3/2}}` (new arity: `κ̄`, `c_ψ` through `ρ_w`; independent of `c_w`). -/
def ThetaEps (ε : ℝ) (s : ℕ) (A cψ κbar varkappa : ℝ) : ℝ :=
  max 1 ((48 * Real.exp (p1_rhow cψ κbar) * KselMax s A varkappa / ε) ^ ((3 / 2 : ℝ)))

/-- `K_ε := 2^s (1 + Θ_ε C_𝔮 + Θ_ε) + Θ_ε C_𝔮` (one witness for both clauses; independent of `c_w`). -/
def Keps (ε : ℝ) (s : ℕ) (A cψ κbar varkappa : ℝ) : ℝ :=
  let Θ := ThetaEps ε s A cψ κbar varkappa
  let Cq := p1_Cq s A cψ varkappa
  (2 : ℝ) ^ s * (1 + Θ * Cq + Θ) + Θ * Cq

lemma one_le_ThetaEps (ε : ℝ) (s : ℕ) (A cψ κbar varkappa : ℝ) :
    1 ≤ ThetaEps ε s A cψ κbar varkappa := le_max_left _ _

lemma ThetaEps_ge_pow (ε : ℝ) (s : ℕ) (A cψ κbar varkappa : ℝ) :
    (48 * Real.exp (p1_rhow cψ κbar) * KselMax s A varkappa / ε) ^ ((3 / 2 : ℝ)) ≤
      ThetaEps ε s A cψ κbar varkappa := le_max_right _ _

/-- `16 e^ρ K Θ^{-2/3} ≤ ε/3` whenever `Θ ≥ max{1, (48 e^ρ K_max/ε)^{3/2}}` and `K ≤ K_max`. -/
theorem tail_le_third {ε K Kmax ρ Θ : ℝ} (hε : 0 < ε) (hK : 0 < K) (hKm : K ≤ Kmax)
    (hΘ : (48 * Real.exp ρ * Kmax / ε) ^ ((3 / 2 : ℝ)) ≤ Θ) (hΘ1 : 1 ≤ Θ) :
    16 * Real.exp ρ * K * Θ ^ (-(2 / 3 : ℝ)) ≤ ε / 3 := by
  have he := Real.exp_pos ρ
  have hKm0 : 0 < Kmax := lt_of_lt_of_le hK hKm
  have hY : 0 < 48 * Real.exp ρ * Kmax / ε := by positivity
  have hΘ0 : 0 < Θ := by linarith only [hΘ1]
  have hs : 48 * Real.exp ρ * Kmax / ε ≤ Θ ^ (2 / 3 : ℝ) := by
    have h := Real.rpow_le_rpow (Real.rpow_nonneg hY.le _) hΘ (by norm_num : (0 : ℝ) ≤ 2 / 3)
    rwa [← Real.rpow_mul hY.le, show (3 / 2 : ℝ) * (2 / 3) = 1 by norm_num, Real.rpow_one] at h
  have hp : 0 < Θ ^ (2 / 3 : ℝ) := Real.rpow_pos_of_pos hΘ0 _
  rw [Real.rpow_neg hΘ0.le, ← div_eq_mul_inv, div_le_iff₀ hp]
  have e : ε / 3 * (48 * Real.exp ρ * Kmax / ε) = 16 * Real.exp ρ * Kmax := by
    field_simp [hε.ne'] <;> ring
  calc 16 * Real.exp ρ * K ≤ 16 * Real.exp ρ * Kmax := by gcongr
    _ = ε / 3 * (48 * Real.exp ρ * Kmax / ε) := e.symm
    _ ≤ ε / 3 * Θ ^ (2 / 3 : ℝ) := by gcongr

/-- The tail bound at the witness: `16 e^{ρ_w} K Θ_ε^{-2/3} ≤ ε/3` for `K ≤ K_max(s, A, ϰ)`. -/
theorem tail_le_third_ThetaEps {ε K : ℝ} {s : ℕ} {A cψ κbar varkappa : ℝ} (hε : 0 < ε) (hK : 0 < K)
    (hKm : K ≤ KselMax s A varkappa) :
    16 * Real.exp (p1_rhow cψ κbar) * K * ThetaEps ε s A cψ κbar varkappa ^ (-(2 / 3 : ℝ)) ≤ ε / 3 :=
  tail_le_third hε hK hKm (ThetaEps_ge_pow ε s A cψ κbar varkappa) (one_le_ThetaEps ε s A cψ κbar varkappa)

theorem Keps_pos (ε : ℝ) (s : ℕ) {A cψ : ℝ} (κbar varkappa : ℝ) (hA : 0 ≤ A) (hψ : 0 < cψ) :
    0 < Keps ε s A cψ κbar varkappa := by
  have hΘ : 1 ≤ ThetaEps ε s A cψ κbar varkappa := one_le_ThetaEps ε s A cψ κbar varkappa
  have hC : 0 < p1_Cq s A cψ varkappa := p1_Cq_pos s hA hψ
  have h1 : 0 < ThetaEps ε s A cψ κbar varkappa := by linarith only [hΘ]
  show 0 < (2 : ℝ) ^ s * (1 + ThetaEps ε s A cψ κbar varkappa * p1_Cq s A cψ varkappa +
      ThetaEps ε s A cψ κbar varkappa) + ThetaEps ε s A cψ κbar varkappa * p1_Cq s A cψ varkappa
  positivity

def tailEv (I : P1SelAt pp hv n p S0 m μ bj) (Θ : ℝ) : Set (Data n p) :=
  {D | Θ * ((toP1Par pp hv).Cq * rNKappa n p pp.vk) < I.X.UpsK 0 D} ∪
    {D | Θ * rNKappa n p pp.vk < Zn I D}

lemma bad_prob (hv : pp.Valid) (hS : Stand pp hv n p S0 m) (I : P1SelAt pp hv n p S0 m μ bj)
    {ε : ℝ} (hε : 0 < ε) (hn : 21 / ε ≤ n) :
    μ (I.Gnᶜ ∪ tailEv I (ThetaEps ε pp.s pp.A pp.cψ pp.κbar pp.vk)) ≤ ENNReal.ofReal ε := by
  let P := toP1Par pp hv
  let Θ := ThetaEps ε pp.s pp.A pp.cψ pp.κbar pp.vk
  have hΘ : 1 ≤ Θ := one_le_ThetaEps _ _ _ _ _ _
  obtain ⟨hK0, hKj⟩ := Ksel_le_max hS.s0_ge hS.s0_le pp.A pp.vk
  have hn0 : (0 : ℝ) < n := by linarith only [hS.nII.condI.n_ge_256]
  have h1 : μ I.Gnᶜ ≤ ENNReal.ofReal (ε / 3) := by
    have h := I.X.lem2_1 hS.nII.condI I.core hS.level.1 hS.level.2
    rw [Real.exp_neg, Real.exp_log hn0, ← div_eq_mul_inv] at h
    refine h.trans (ENNReal.ofReal_le_ofReal ?_)
    rw [div_le_iff₀ hn0]
    linarith only [(div_le_iff₀ hε).mp hn]
  have h2 : μ {D | Θ * (P.Cq * rNKappa n p pp.vk) < I.X.UpsK 0 D} ≤ ENNReal.ofReal (ε / 3) := by
    have h := I.X.lemSup_c hS.nII.condI I.core 0 hΘ
    simp only [Nat.zero_add, pow_one] at h
    exact h.trans (ENNReal.ofReal_le_ofReal (tail_le_third_ThetaEps (cψ := pp.cψ) (κbar := pp.κbar)
      hε (Ksel_pos _ _) hK0))
  have h3 := (lem3_5_tail hv hS I hΘ).trans (ENNReal.ofReal_le_ofReal
    (tail_le_third_ThetaEps (cψ := pp.cψ) (κbar := pp.κbar) hε (Ksel_pos _ _) hKj))
  calc μ (I.Gnᶜ ∪ tailEv I Θ) ≤ μ I.Gnᶜ + (μ {D | Θ * (P.Cq * rNKappa n p pp.vk) < I.X.UpsK 0 D} +
          μ {D | Θ * rNKappa n p pp.vk < Zn I D}) :=
        (measure_union_le _ _).trans (add_le_add le_rfl (measure_union_le _ _))
    _ ≤ ENNReal.ofReal (ε / 3) + (ENNReal.ofReal (ε / 3) + ENNReal.ofReal (ε / 3)) := add_le_add h1 (add_le_add h2 h3)
    _ = ENNReal.ofReal ε := by
        rw [← ENNReal.ofReal_add (by positivity) (by positivity), ← ENNReal.ofReal_add (by positivity) (by positivity)]
        congr 1; ring

lemma good_bound (hv : pp.Valid) (hS : Stand pp hv n p S0 m) (I : P1SelAt pp hv n p S0 m μ bj)
    {Θ : ℝ} (hΘ : 1 ≤ Θ) {D : Data n p} (hT : D ∉ tailEv I Θ) :
    I.X.UpsK 0 D ≤ Θ * (toP1Par pp hv).Cq * rNKappa n p pp.vk ∧
      2 ^ S0.card * (n : ℝ) ^ (-(2 : ℝ)) * (1 + I.X.UpsK 0 D) + 2 ^ S0.card * Zn I D ≤
        2 ^ pp.s * (1 + Θ * (toP1Par pp hv).Cq + Θ) * rNKappa n p pp.vk := by
  let P := toP1Par pp hv
  let r := rNKappa n p pp.vk
  simp only [tailEv, Set.mem_union, Set.mem_setOf_eq, not_or, not_lt] at hT
  have hU : I.X.UpsK 0 D ≤ Θ * P.Cq * r := by simpa only [mul_assoc] using hT.1
  refine ⟨hU, ?_⟩
  have hr : 0 ≤ r := rNKappa_nonneg _ _ _
  have hr1 : r ≤ 1 := hS.nII.condI.rNKappa_le_one hS.p_ge hS.p_le
  have hκ : (n : ℝ) ^ (-(2 : ℝ)) ≤ r := hS.nII.condI.inv_sq_le_rNKappa (one_le_two.trans hS.p_ge)
  have hq := P.Cq_pos
  have hΘ0 : 0 ≤ Θ := by linarith only [hΘ]
  have h1 : 1 + I.X.UpsK 0 D ≤ 1 + Θ * P.Cq := by
    linarith only [hU.trans (mul_le_of_le_one_right (mul_nonneg hΘ0 hq.le) hr1)]
  have hs : (2 : ℝ) ^ S0.card ≤ 2 ^ pp.s := pow_le_pow_right₀ one_le_two hS.s0_le
  have hZ : Zn I D ≤ Θ * r := hT.2
  have hZ0 : 0 ≤ Zn I D := mul_nonneg I.X.K11_pos.le (I.X.UpsK_nonneg I.core _ D)
  have hU0 := I.X.UpsK_nonneg I.core 0 D
  have hterm := mul_le_mul (mul_le_mul hs hκ (Real.rpow_nonneg (Nat.cast_nonneg n) _) (by positivity))
    h1 (by linarith only [hU0]) (mul_nonneg (by positivity) hr)
  have hterm' := mul_le_mul hs hZ hZ0 (by positivity)
  change _ ≤ 2 ^ pp.s * (1 + Θ * P.Cq + Θ) * r
  linarith only [hterm, hterm']

set_option maxHeartbeats 600000 in
/-- Selection of every strong coordinate, and recovery of the support and both posterior
summaries under beta-min. The same window-independent witness serves both conclusions. -/
theorem cor2g_part1_select_reduced (pp : SelPar) (hv : pp.Valid) (tr : TruthSeq)
    (P : ∀ n, Measure (Data n (tr.p n))) (mbar : ℕ → ℕ)
    (hmbar : ∀ n : ℕ, (pp.s : ℝ) ≤ pp.cw * Real.log n → pp.s ≤ mbar n ∧ (mbar n : ℝ) ≤ pp.cw * Real.log n)
    (hsp : Sparsity tr pp.s) (hs1 : ∀ n : ℕ, 1 ≤ (tr.S0 n).card) (hdim : Dimension tr pp.A)
    (I : P1SelInputs pp hv tr P mbar) (ε : ℝ) (hε : 0 < ε) :
    (∃ nε : ℕ, ∀ n : ℕ, nε ≤ n →
      P n {D | Exceptional D ∨
          Keps ε pp.s pp.A pp.cψ pp.κbar pp.vk * rNKappa n (tr.p n) pp.vk <
            1 - postProbCap D (mbar n) (fun S _ _ => Jsel tr pp.φ pp.Cβ n ⊆ S)} ≤ ENNReal.ofReal ε) ∧
    (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr pp.φ pp.Cβ n) →
      ∃ nε : ℕ, ∀ n : ℕ, nε ≤ n →
        P n {D | Exceptional D ∨
            Keps ε pp.s pp.A pp.cψ pp.κbar pp.vk * rNKappa n (tr.p n) pp.vk < 1 - postModelCap D (mbar n) (tr.S0 n)}
          ≤ ENNReal.ofReal ε ∧
        ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
          (∀ D, ¬ Exceptional D → IsHPMCap D (mbar n) (hpm D)) →
          P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpmCap D (mbar n) ≠ tr.S0 n} ≤ ENNReal.ofReal ε) := by
  classical
  let R := toP1Par pp hv
  let Θ := ThetaEps ε pp.s pp.A pp.cψ pp.κbar pp.vk
  let Kε := Keps ε pp.s pp.A pp.cψ pp.κbar pp.vk
  have hΘ : 1 ≤ Θ := one_le_ThetaEps _ _ _ _ _ _
  have hK : Kε = 2 ^ pp.s * (1 + Θ * R.Cq + Θ) + Θ * R.Cq := rfl
  obtain ⟨nII, hII⟩ := exists_nII pp hv
  let N0 := max (max nII I.nIn) ⌈21 / ε⌉₊
  have hStand : ∀ n, N0 ≤ n → Stand pp hv n (tr.p n) (tr.S0 n) (mbar n) := by
    intro n hn
    have hN := hII n ((le_max_left _ _).trans ((le_max_left _ _).trans hn))
    have hn2 : 2 ≤ n := by exact_mod_cast (show (2 : ℝ) ≤ n by linarith only [hN.condI.n_ge_256])
    obtain ⟨hp2, hpA⟩ := hdim.bounds n hn2
    obtain ⟨hm1, hm2⟩ := hmbar n hN.condI.a_cw
    exact ⟨hN, hp2, hpA, hs1 n, hsp.card_S0_le n, hm1, hm2⟩
  have hIn : ∀ n, N0 ≤ n → I.nIn ≤ n := fun _ hn => (le_max_right _ _).trans ((le_max_left _ _).trans hn)
  have hεn : ∀ n, N0 ≤ n → 21 / ε ≤ (n : ℝ) := fun n hn =>
    (Nat.le_ceil _).trans (by exact_mod_cast (le_max_right _ _).trans hn)
  constructor
  · refine ⟨N0, fun n hn => ?_⟩
    have hS := hStand n hn
    let In := I.at_n n (hIn n hn)
    refine le_trans (measure_mono ?_) (bad_prob hv hS In hε (hεn n hn))
    intro D hD
    by_contra hbad
    simp only [Set.mem_union, Set.mem_compl_iff, not_or, not_not] at hbad
    obtain ⟨hG, hT⟩ := hbad
    rcases hD with hex | herr
    · exact In.notExc D hG hex
    · let U := (Omw (tr.p n) (mbar n)).filter fun S => ¬ Jsel tr pp.φ pp.Cβ n ⊆ S
      have hpost := In.post_le D hG (fun S => Jsel tr pp.φ pp.Cβ n ⊆ S) U
        (fun S hm h => mem_filter.mpr ⟨hm, h⟩)
      have hund := under_bound hv hS In hG U (fun _ h => (mem_filter.mp h).1) (by
        intro S hSU
        obtain ⟨j, hjJ, hjS⟩ := Finset.not_subset.mp (mem_filter.mp hSU).2
        obtain ⟨hj0, hjβ⟩ := Finset.mem_filter.mp (show j ∈ (tr.S0 n).filter
          (fun j => pp.Cβ * tNp n (tr.p n) ≤ pp.φ * tr.beff n j) from hjJ)
        exact ⟨j, mem_sdiff.mpr ⟨hj0, hjS⟩, hjβ⟩)
      have hmain := hpost.trans (hund.trans (good_bound hv hS In hΘ hT).2)
      have hθ0 : 0 ≤ Θ * R.Cq := mul_nonneg (by linarith only [hΘ]) R.Cq_pos.le
      change Kε * rNKappa n (tr.p n) pp.vk < _ at herr
      rw [hK] at herr
      linarith only [herr, hmain, mul_nonneg hθ0 (rNKappa_nonneg n (tr.p n) pp.vk)]
  · intro nβ hβ
    have hp : ∀ᶠ n : ℕ in atTop, 2 ≤ tr.p n ∧ (tr.p n : ℝ) ≤ (n : ℝ) ^ pp.A := by
      filter_upwards [Filter.eventually_ge_atTop 2] with n hn
      exact hdim.bounds n hn
    have hr := eventually_rNKappa_tendsto_zero hv.one_le_A hv.one_le_vk hv.vk_lt tr.p hp
    have hlim : Tendsto (fun n : ℕ => Kε * rNKappa n (tr.p n) pp.vk) atTop (nhds 0) := by
      have hc : Tendsto (fun _ : ℕ => Kε) atTop (nhds Kε) := tendsto_const_nhds
      simpa only [mul_zero] using hc.mul hr
    have hevent : ∀ᶠ n : ℕ in atTop, Kε * rNKappa n (tr.p n) pp.vk ≤ 1 / 4 :=
      hlim.eventually (ge_mem_nhds (by norm_num : (0 : ℝ) < 1 / 4))
    obtain ⟨nh, hnh⟩ := Filter.eventually_atTop.mp hevent
    refine ⟨max (max N0 nβ) nh, fun n hn => ?_⟩
    have hn0 : N0 ≤ n := (le_max_left _ _).trans ((le_max_left _ _).trans hn)
    have hnβ : nβ ≤ n := (le_max_right _ _).trans ((le_max_left _ _).trans hn)
    have hsmall := hnh n ((le_max_right _ _).trans hn)
    have hS := hStand n hn0
    let In := I.at_n n (hIn n hn0)
    have hmain : ∀ D, D ∈ In.Gn → D ∉ tailEv In Θ →
        1 - postModelCap D (mbar n) (tr.S0 n) ≤ Kε * rNKappa n (tr.p n) pp.vk := by
      intro D hG hT
      let Us := (Omw (tr.p n) (mbar n)).filter (fun S => tr.S0 n ⊆ S ∧ S ≠ tr.S0 n)
      let Uu := (Omw (tr.p n) (mbar n)).filter (fun S => ¬ tr.S0 n ⊆ S)
      have hpost := In.post_le D hG (fun S => S = tr.S0 n) (Us ∪ Uu) (by
        intro S hm hne
        by_cases h : tr.S0 n ⊆ S
        · exact mem_union_left _ (mem_filter.mpr ⟨hm, h, hne⟩)
        · exact mem_union_right _ (mem_filter.mpr ⟨hm, h⟩))
      have hdisj : Disjoint Us Uu := Finset.disjoint_filter.mpr fun S _ h1 h2 => h2 h1.1
      rw [sum_union hdisj] at hpost
      have hsup : ∑ S ∈ Us, In.X.ell D S / In.X.ell D (tr.S0 n) ≤ In.X.UpsK 0 D := super_bound hv hS In hG
      have hund := under_bound hv hS In hG Uu (fun _ h => (mem_filter.mp h).1) (by
        intro S hSU
        obtain ⟨j, hj0, hjS⟩ := Finset.not_subset.mp (mem_filter.mp hSU).2
        exact ⟨j, mem_sdiff.mpr ⟨hj0, hjS⟩, hβ n hnβ j hj0⟩)
      obtain ⟨hU, hgood⟩ := good_bound hv hS In hΘ hT
      change 1 - postProbCap D (mbar n) (fun S _ _ => S = tr.S0 n) ≤ _
      rw [hK]
      linarith only [hpost, hsup.trans hU, hund.trans hgood]
    constructor
    · refine le_trans (measure_mono ?_) (bad_prob hv hS In hε (hεn n hn0))
      intro D hD
      by_contra hbad
      simp only [Set.mem_union, Set.mem_compl_iff, not_or, not_not] at hbad
      rcases hD with hex | herr
      · exact In.notExc D hbad.1 hex
      · exact (not_lt_of_ge (hmain D hbad.1 hbad.2)) herr
    · intro hpm hhpm
      refine le_trans (measure_mono ?_) (bad_prob hv hS In hε (hεn n hn0))
      intro D hD
      by_contra hbad
      simp only [Set.mem_union, Set.mem_compl_iff, not_or, not_not] at hbad
      have hnex := In.notExc D hbad.1
      have hhalf : 1 / 2 < postModelCap D (mbar n) (tr.S0 n) := by
        linarith only [hmain D hbad.1 hbad.2, hsmall]
      obtain ⟨hmpm, hmode⟩ := I.D7 n D hnex hhalf
      rcases hD with hex | hH | hM
      · exact hnex hex
      · exact hH (hmode _ (hhpm D hnex))
      · exact hM hmpm

end SmcBvs.Cor2G.P1Sel
