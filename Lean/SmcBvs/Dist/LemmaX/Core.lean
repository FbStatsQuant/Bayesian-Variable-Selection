import SmcBvs.Dist.LemmaX.P1

/-!
# Lemma X: Theorem 1-only parts of the shared Lemma X files

Moved verbatim (SHORT cleanup, T2 handoff item 17: split partly-used shared files) from `Constants`, `NoiseAux`,
`NoiseAux2`, `DenAux` and `P1`: the declarations that only Theorem 1's Lemma X uses (the `Setting` bundle, the size
cut `mn`, the noise-event helpers, the size window, `den_analytic`, `lemDenRho`, ...). Names and namespaces are
unchanged. Theorem 2 imports the shared files but not this one; `Noise` imports it.
-/

noncomputable section

namespace SmcBvs.LX

/-! ### From `Dist/LemmaX/Constants.lean` -/

section
open scoped BigOperators ENNReal
open MeasureTheory
private theorem igDens_cont {M : ℝ} (hM : 0 ≤ M) :
    ContinuousOn (fun v => igDens (a0 + 1 / 2) (bplus M) v) (Set.Icc (1 : ℝ) 2) := by
  have h1 : ContinuousOn (fun v : ℝ => (bplus M) ^ (a0 + 1 / 2) / Real.Gamma (a0 + 1 / 2) *
      v ^ (-(a0 + 1 / 2) - 1) * Real.exp (-(bplus M) / v)) (Set.Icc (1 : ℝ) 2) := by
    refine ContinuousOn.mul (ContinuousOn.mul continuousOn_const ?_) ?_
    · exact ContinuousOn.rpow_const continuousOn_id fun x hx => Or.inl (by
        have := hx.1; show x ≠ 0; linarith)
    · exact Real.continuous_exp.comp_continuousOn
        (continuousOn_const.div continuousOn_id fun x hx => by
          have := hx.1; show x ≠ 0; linarith)
  refine h1.congr fun v hv => ?_
  have : 0 < v := by have := hv.1; linarith
  simp [igDens, this]

/-- The minimum defining `c_IG` is attained, and positive ([P1] l.324: `c_IG > 0`). -/
theorem cIG_isLeast {M : ℝ} (hM : 0 ≤ M) :
    IsLeast ((fun v => igDens (a0 + 1 / 2) (bplus M) v) '' Set.Icc (1 : ℝ) 2) (cIG M) := by
  obtain ⟨x0, hx0, hmin⟩ := (isCompact_Icc (a := (1 : ℝ)) (b := 2)).exists_isMinOn
    (Set.nonempty_Icc.mpr (by norm_num)) (igDens_cont hM)
  have hleast : IsLeast ((fun v => igDens (a0 + 1 / 2) (bplus M) v) '' Set.Icc (1 : ℝ) 2)
      (igDens (a0 + 1 / 2) (bplus M) x0) :=
    ⟨⟨x0, hx0, rfl⟩, by rintro _ ⟨x, hx, rfl⟩; exact hmin hx⟩
  have : cIG M = igDens (a0 + 1 / 2) (bplus M) x0 := hleast.csInf_eq
  rw [this]; exact hleast

/-- `c_IG ≤ IG(v; 0.51, b₊)` on `[1, 2]`. -/
theorem cIG_le {M v : ℝ} (hM : 0 ≤ M) (hv : v ∈ Set.Icc (1 : ℝ) 2) :
    cIG M ≤ igDens (a0 + 1 / 2) (bplus M) v :=
  (cIG_isLeast hM).2 ⟨v, hv, rfl⟩

/-- `c_IG > 0`. -/
theorem cIG_pos {M : ℝ} (hM : 0 ≤ M) : 0 < cIG M := by
  obtain ⟨⟨x0, hx0, hx⟩, _⟩ := cIG_isLeast hM
  have hb := bplus_pos hM
  have hv : 0 < x0 := by have := hx0.1; linarith
  have ha : 0 < a0 + 1 / 2 := by unfold a0; norm_num
  rw [← hx]
  simp only [igDens, hv, if_true]
  have := Real.Gamma_pos_of_pos ha
  positivity


namespace Par
variable (P : Par)
/-- `λ = (4A+1)/(4A+2)`. -/
def lam : ℝ := (4 * P.A + 1) / (4 * P.A + 2)

/-- `C₅ = 2·4^{s+1} e^{3B/(2σ²)} (8A+4)^{s/2}` (X.md l.41, [v0.4]). -/
def C5 : ℝ := 2 * 4 ^ (P.s + 1) * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ ((P.s : ℝ) / 2)

/-- `M₀ = max{16, (A+1)s, log C₅}`. -/
def M0 : ℝ := max (max 16 ((P.A + 1) * P.s)) (Real.log P.C5)

end Par

theorem Par.n0_spec (P : Par) {n : ℕ} (h : P.n0 ≤ n) : N0Cond P n :=
  Classical.choose_spec (exists_n0 P) n h

theorem Par.C_pos (P : Par) : 0 < P.C := by
  have h1 : (0 : ℝ) < Cd := by unfold Cd; norm_num
  have hA : 0 < P.A := by linarith [P.hA]
  have hCAp : 0 < P.CAp := by unfold Par.CAp; linarith
  have hCP : 0 < P.CP := by unfold Par.CP; positivity
  have hlog : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hLam : 0 < P.Lam := by
    unfold Par.Lam
    exact lt_of_lt_of_le (by positivity : (0 : ℝ) < 48 / Real.log 2)
      (le_trans (le_max_right _ _) (le_max_right _ _))
  unfold Par.C
  exact lt_of_lt_of_le (by positivity) (le_max_left _ _)

theorem Par.M0_ge (P : Par) : 16 ≤ P.M0 :=
  le_trans (le_max_left _ _) (le_max_left _ _)

/-- `d_t = s₀ + ⌈32 t / log n⌉` (`C′ = 32`). -/
def dt (n s0 : ℕ) (t : ℝ) : ℕ := s0 + ⌈32 * t / Real.log n⌉₊

/-- The size cut `m_n(t)` of the instance (`K = capK n p`). -/
def mn (n p : ℕ) (β : Fin p → ℝ) (t : ℝ) : ℕ := mcut n p (supSize β) (capK n p) t

/-- The hypotheses of Lemma X as one bundle (design side, range of `(n, t)`), shared by all sub-lemmas.
The fields are exactly the hypotheses of the lead-fixed `lemmaX`; `n₀`, `M₀` are those of `Par`. -/
structure Setting (P : Par) (n p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (t : ℝ) : Prop where
  n0_le : P.n0 ≤ n
  t_lo : P.M0 * Real.log n ≤ t
  t_hi : t ≤ Real.sqrt n
  two_le_p : 2 ≤ p
  p_le : (p : ℝ) ≤ (n : ℝ) ^ P.A
  supp_le : supSize β ≤ P.s
  nonconst : ∀ j, ¬ IsConstVec (xcol (DX X) j)
  mu_le : ∑ i, muVec (DX X) β i ^ 2 ≤ n * P.M
  theta_le : ∑ j, thetaVec (DX X) β j ^ 2 ≤ n * P.M'
  nd : NDAvg n (Xmat (DX X)) (suppF β) P.cD (mn n p β t)

/-- `S₀ = supp β ∈ Ω`: X.md uses `S₀ ∈ Ω` (e.g. §3 Step 4, §4) without saying where `s₀ ≤ K = min(p, ⌊n/2⌋)`
comes from; it follows from (d) (`n^{1/8} ≥ e^s`, so `n ≥ e^{8s} ≥ 2s`, using `min c_D 1 ≤ 1`),
`s₀ ≤ s`, `s₀ ≤ p`, and `p_ret = p` (no constant column). -/
theorem Setting.suppF_mem_Omega {P : Par} {n p : ℕ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) (ε : Fin n → ℝ) : suppF β ∈ Omega (noiseData X β ε) := by
  have hret : retained (noiseData X β ε) = Finset.univ := by
    classical
    unfold retained
    refine Finset.filter_true_of_mem fun j _ => ?_
    exact h.nonconst j
  have hpret : pret (noiseData X β ε) = p := by
    unfold pret; rw [hret]; simp
  -- `2 s ≤ n` from (d)
  have hd := (P.n0_spec h.n0_le).2.2.1
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have hc1 : (min P.cD 1) ^ (-(1 : ℝ) / 2) ≥ 1 := by
    have hpos : 0 < min P.cD 1 := lt_min P.hcD one_pos
    have hle : min P.cD 1 ≤ 1 := min_le_right _ _
    rw [show (-(1 : ℝ) / 2) = -(1 / 2) by ring, Real.rpow_neg hpos.le]
    have : (min P.cD 1) ^ ((1 : ℝ) / 2) ≤ 1 := Real.rpow_le_one hpos.le hle (by norm_num)
    have hp2 : 0 < (min P.cD 1) ^ ((1 : ℝ) / 2) := Real.rpow_pos_of_pos hpos _
    exact (one_le_inv₀ hp2).mpr this
  have hc2 : (8 * P.A + 4) ^ ((1 : ℝ) / 2) ≥ 1 :=
    Real.one_le_rpow (by linarith [P.hA]) (by norm_num)
  have hes : Real.exp P.s ≤ (n : ℝ) ^ ((1 : ℝ) / 8) := by
    have h1 : Real.exp P.s ≤ Real.exp P.s * (8 * P.A + 4) ^ ((1 : ℝ) / 2) :=
      le_mul_of_one_le_right (Real.exp_pos _).le hc2
    have h2 : Real.exp P.s * (8 * P.A + 4) ^ ((1 : ℝ) / 2) ≤
        Real.exp P.s * (8 * P.A + 4) ^ ((1 : ℝ) / 2) * (min P.cD 1) ^ (-(1 : ℝ) / 2) :=
      le_mul_of_one_le_right (by positivity) hc1
    linarith
  have h8 : Real.exp (8 * P.s) ≤ (n : ℝ) := by
    have h1 : (Real.exp P.s) ^ 8 ≤ ((n : ℝ) ^ ((1 : ℝ) / 8)) ^ 8 :=
      pow_le_pow_left₀ (Real.exp_pos _).le hes 8
    have h2 : ((n : ℝ) ^ ((1 : ℝ) / 8)) ^ 8 = n := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul hn0]; norm_num
    have h3 : (Real.exp P.s) ^ 8 = Real.exp (8 * P.s) := by
      rw [← Real.exp_nat_mul]; norm_num
    linarith
  have h2s : 2 * P.s ≤ n := by
    have := Real.add_one_le_exp (8 * (P.s : ℝ))
    have hs0 : (0 : ℝ) ≤ P.s := Nat.cast_nonneg _
    have : (2 * P.s : ℝ) ≤ n := by linarith
    exact_mod_cast this
  have hcard : (suppF β).card ≤ P.s := h.supp_le
  unfold Omega
  rw [Finset.mem_filter, Finset.mem_powerset, hpret, hret]
  refine ⟨Finset.subset_univ _, ?_⟩
  unfold capK
  refine le_min ?_ ?_
  · simpa using Finset.card_le_univ (suppF β)
  · exact (Nat.le_div_iff_mul_le (by norm_num)).mpr (by omega)


end

/-! ### From `Dist/LemmaX/NoiseAux.lean` -/

section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Matrix
variable {n p : ℕ}
/-- `‖P_T u‖²` where `P_T` is the orthogonal projection onto `col A`, as `‖u‖² − min_φ ‖u − Aφ‖²`. -/
def projSq {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) (u : Fin n → ℝ) : ℝ :=
  u ⬝ᵥ u - ⨅ φ : κ → ℝ, (u - A *ᵥ φ) ⬝ᵥ (u - A *ᵥ φ)

/-- `L_S = μ_cᵀ(I − M_S)μ_c = Q_S(μ_c)` (X.md l.17 "`L_{S₀} ≤ ρ′`"; `‖(I−M_S)μ_c‖² ≤ L_S`), `μ_c = μ`. -/
def Lpop (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (S : Finset (Fin p)) : ℝ :=
  Qscore n (Aof (DX X) S) (muVec (DX X) β)

/-- `x_k = k(log p + 1) + t + 1` (X.md l.107). -/
def xk (p : ℕ) (t : ℝ) (k : ℕ) : ℝ := k * (Real.log p + 1) + t + 1

theorem projSq_eq {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) (u : Fin n → ℝ) :
    projSq A u = u ⬝ᵥ colProj A *ᵥ u := by
  unfold projSq
  have h : (⨅ φ : κ → ℝ, (u - A *ᵥ φ) ⬝ᵥ (u - A *ᵥ φ))
      = (u - colProj A *ᵥ u) ⬝ᵥ (u - colProj A *ᵥ u) := by
    apply le_antisymm
    · obtain ⟨θ, hθ⟩ := colProj_mulVec_mem A u
      calc (⨅ φ : κ → ℝ, (u - A *ᵥ φ) ⬝ᵥ (u - A *ᵥ φ))
          ≤ (u - A *ᵥ θ) ⬝ᵥ (u - A *ᵥ θ) :=
            ciInf_le ⟨0, by rintro _ ⟨φ, rfl⟩; exact dot_self_nonneg' _⟩ θ
        _ = (u - colProj A *ᵥ u) ⬝ᵥ (u - colProj A *ᵥ u) := by rw [← hθ]
    · exact le_ciInf fun φ => colProj_least_squares A u φ
  rw [h]
  have h1 := dot_self_split A u
  have h2 := dot_colProj A u
  linarith

/-- (F2): `P(‖P_A ε‖² ≥ 2 d log 2 + 4x) ≤ e^{−x}` with `d = #columns`. -/
theorem projSq_tail {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) {x : ℝ} (hx : 0 ≤ x) :
    stdGaussPi n {ε | 2 * (Fintype.card κ : ℝ) * Real.log 2 + 4 * x ≤ projSq A ε}
      ≤ ENNReal.ofReal (Real.exp (-x)) := by
  obtain ⟨r, htr, hr⟩ := colProj_trace_eq_rank A
  have hX := chiSqMgf_proj (colProj_isHermitian A) (colProj_idem A) htr
  have hle : ChiSqMgfLe (fun z => z ⬝ᵥ colProj A *ᵥ z) (stdGaussPi n) r :=
    hX.toLe (ae_of_all _ fun z => by rw [dot_colProj]; exact dot_self_nonneg' _)
  have := lem_chi_a hle hr hx
  simpa only [projSq_eq] using this


section F3
variable {κ : Type*} [Fintype κ] [DecidableEq κ]
theorem oneSub_apply (A : Matrix (Fin n) κ ℝ) (Y : Fin n → ℝ) :
    (1 - Msmooth n A) *ᵥ Y = Y - A *ᵥ slabMean n A Y := by
  unfold Msmooth slabMean
  rw [Matrix.sub_mulVec, Matrix.one_mulVec, Matrix.smul_mulVec, Matrix.mulVec_smul,
    Matrix.mulVec_mulVec, Matrix.mulVec_mulVec]

/-- `‖(I − M_S) Y‖² ≤ Y ᵀ(I − M_S) Y = Q_S(Y)` (X.md l.112: `0 ⪯ I − M_S ⪯ I`). -/
theorem oneSub_sq_le (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) (Y : Fin n → ℝ) :
    ((1 - Msmooth n A) *ᵥ Y) ⬝ᵥ ((1 - Msmooth n A) *ᵥ Y) ≤ Qscore n A Y := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [oneSub_apply]
  have h := Qscore_eq_J_at_min hn A Y
  have hq : 0 ≤ (slabMean n A Y ⬝ᵥ (Aᵀ * A + 1) *ᵥ slabMean n A Y) / n := by
    rw [quad_G1]
    exact div_nonneg (add_nonneg (dot_self_nonneg'' _) (dot_self_nonneg'' _)) hn'.le
  linarith

/-- (F3): for `a = (I − M_S) Y` with `‖a‖² ≤ L`: `P(|aᵀε| > √(2 x₀ L)) ≤ 2e^{−x₀}`. -/
theorem tail_N3 (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) (Y : Fin n → ℝ) {x0 : ℝ} (hx0 : 0 ≤ x0)
    {L : ℝ} (hL : Qscore n A Y ≤ L) :
    stdGaussPi n {ε | ¬ |ε ⬝ᵥ ((1 - Msmooth n A) *ᵥ Y)| ≤ Real.sqrt (2 * x0 * L)}
      ≤ ENNReal.ofReal (2 * Real.exp (-x0)) := by
  set a : Fin n → ℝ := (1 - Msmooth n A) *ᵥ Y with ha
  have haL : a ⬝ᵥ a ≤ L := (oneSub_sq_le hn A Y).trans hL
  set s : ℝ := Real.sqrt (a ⬝ᵥ a) with hs
  have hs2 : s ^ 2 = a ⬝ᵥ a := Real.sq_sqrt (dot_self_nonneg' a)
  have hmeas : Measurable (fun z : Fin n → ℝ => a ⬝ᵥ z) := by
    unfold dotProduct; fun_prop
  have hsub : {ε : Fin n → ℝ | ¬ |ε ⬝ᵥ a| ≤ Real.sqrt (2 * x0 * L)}
      ⊆ (fun z => a ⬝ᵥ z) ⁻¹' {x | s * Real.sqrt (2 * x0) < |x|} := by
    intro ε hε
    simp only [Set.mem_setOf_eq, not_le] at hε
    simp only [Set.mem_preimage, Set.mem_setOf_eq]
    rw [dotProduct_comm] at hε
    have : s * Real.sqrt (2 * x0) ≤ Real.sqrt (2 * x0 * L) := by
      rw [hs, ← Real.sqrt_mul (dot_self_nonneg' a)]
      exact Real.sqrt_le_sqrt (by nlinarith)
    linarith
  have hnn : NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a) = NNReal.mk (s ^ 2) (sq_nonneg s) := by
    ext; simp [hs2]
  calc stdGaussPi n _ ≤ stdGaussPi n ((fun z => a ⬝ᵥ z) ⁻¹' {x | s * Real.sqrt (2 * x0) < |x|}) :=
        measure_mono hsub
    _ ≤ (stdGaussPi n).map (fun z => a ⬝ᵥ z) {x | s * Real.sqrt (2 * x0) < |x|} :=
        Measure.le_map_apply hmeas.aemeasurable _
    _ = gaussianReal 0 (NNReal.mk (s ^ 2) (sq_nonneg s)) {x | s * Real.sqrt (2 * x0) < |x|} := by
        rw [stdGaussPi_map_dotProduct, hnn]
    _ ≤ ENNReal.ofReal (2 * Real.exp (-x0)) :=
        gaussianReal_abs_gt_le_sigma_of_nonneg (Real.sqrt_nonneg _) hx0

end F3

section SettingFacts
variable {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
theorem Setting.exp8_le (h : Setting P n p X β t) : Real.exp 8 ≤ n := (P.n0_spec h.n0_le).1

theorem Setting.nine_le (h : Setting P n p X β t) : 9 ≤ n := by
  have h1 := Real.add_one_le_exp (8 : ℝ)
  have h2 : (9 : ℝ) ≤ n := by linarith [h.exp8_le]
  exact_mod_cast h2

theorem Setting.log_ge (h : Setting P n p X β t) : 8 ≤ Real.log n := by
  have hn : (0 : ℝ) < n := by exact_mod_cast (by have := h.nine_le; omega : 0 < n)
  rw [Real.le_log_iff_exp_le hn]
  exact h.exp8_le

theorem Setting.t_ge_log (h : Setting P n p X β t) : 16 * Real.log n ≤ t := by
  have h1 := P.M0_ge
  have h2 := h.log_ge
  nlinarith [h.t_lo]

theorem Setting.t_ge (h : Setting P n p X β t) : 128 ≤ t := by
  have := h.t_ge_log
  have := h.log_ge
  linarith

theorem Setting.log_p_le (h : Setting P n p X β t) : Real.log p ≤ P.A * Real.log n := by
  have hp : (0 : ℝ) < p := by exact_mod_cast (by have := h.two_le_p; omega : 0 < p)
  have hn : (0 : ℝ) < n := by exact_mod_cast (by have := h.nine_le; omega : 0 < n)
  have := Real.log_le_log hp h.p_le
  rwa [Real.log_rpow hn] at this

end SettingFacts

end

/-! ### From `Dist/LemmaX/NoiseAux2.lean` -/

section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Matrix
variable {n p : ℕ}
/-- `projSq` of the centred noise equals `projSq` of the noise (`P_A 1 = 0`). -/
theorem projSq_eC {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) (hA : ∀ j, ∑ i, A i j = 0)
    (ε : Fin n → ℝ) : projSq A (eC ε) = projSq A ε := by
  rw [projSq_eq, projSq_eq, colProj_eC A hA, dotProduct_comm (eC ε), colProj_dot_symm,
    colProj_eC A hA, dotProduct_comm]

/-- `M_∅ = 0` and `Q_∅(Y) = ‖Y‖²`. -/
theorem Msmooth_isEmpty {κ : Type*} [Fintype κ] [DecidableEq κ] [IsEmpty κ]
    (A : Matrix (Fin n) κ ℝ) : Msmooth n A = 0 := by
  unfold Msmooth
  ext i j
  simp [Matrix.mul_apply]

theorem Qscore_isEmpty {κ : Type*} [Fintype κ] [DecidableEq κ] [IsEmpty κ]
    (A : Matrix (Fin n) κ ℝ) (Y : Fin n → ℝ) : Qscore n A Y = Y ⬝ᵥ Y := by
  rw [Qscore_eq_dot, Msmooth_isEmpty]; simp

theorem projSq_isEmpty {κ : Type*} [Fintype κ] [IsEmpty κ]
    (A : Matrix (Fin n) κ ℝ) (u : Fin n → ℝ) : projSq A u = 0 := by
  rw [projSq_eq]
  obtain ⟨θ, hθ⟩ := colProj_mulVec_mem A u
  rw [hθ]
  have : A *ᵥ θ = 0 := by ext i; simp [Matrix.mulVec, dotProduct]
  rw [this]; simp


section SettingModel
variable {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
theorem Setting.retained_eq (h : Setting P n p X β t) (ε : Fin n → ℝ) :
    retained (noiseData X β ε) = Finset.univ := by
  classical
  unfold retained
  exact Finset.filter_true_of_mem fun j _ => h.nonconst j

theorem Setting.pret_eq (h : Setting P n p X β t) (ε : Fin n → ℝ) : pret (noiseData X β ε) = p := by
  unfold pret; rw [h.retained_eq]; simp

theorem Setting.omega_card (h : Setting P n p X β t) (ε : Fin n → ℝ) {S : Finset (Fin p)}
    (hS : S ∈ Omega (noiseData X β ε)) : S.card ≤ capK n p := by
  unfold Omega at hS
  rw [Finset.mem_filter, h.pret_eq] at hS
  exact hS.2

end SettingModel

/-- The argument of the ceiling in `m_n(t)` (X.md l.62, `W3-DIST/STATEMENT.md:62`). -/
def Zw (n p s0 : ℕ) (t : ℝ) : ℝ :=
  ((s0 : ℝ) * Real.log (2 * p) + (((s0 : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1) + 3 * t) / Real.log 2

theorem mn_eq (n p : ℕ) (β : Fin p → ℝ) (t : ℝ) :
    mn n p β t = min (capK n p) (supSize β + ⌈Zw n p (supSize β) t⌉₊) := rfl


section Window
variable {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
theorem Zw_nonneg (h : Setting P n p X β t) : 0 ≤ Zw n p (supSize β) t := by
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have ht := h.t_ge
  have hp : 2 ≤ p := h.two_le_p
  have h1 : 0 ≤ Real.log (2 * (p : ℝ)) := Real.log_nonneg (by
    have : (2 : ℝ) ≤ p := by exact_mod_cast hp
    linarith)
  have h2 : 0 ≤ Real.log ((n : ℝ) + 1) := Real.log_nonneg (by
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg _
    linarith)
  unfold Zw
  have hs : (0 : ℝ) ≤ supSize β := Nat.cast_nonneg _
  positivity

/-- `m_n(t) + s₀ ≤ C_m t` (X.md §2 (E3): "`|S| ≤ m_n(t) + s₀ ≤ C_m t`"). -/
theorem mn_add_le (h : Setting P n p X β t) : (mn n p β t : ℝ) + supSize β ≤ P.Cm * t := by
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hs0 : (supSize β : ℝ) ≤ P.s := by exact_mod_cast h.supp_le
  have hs00 : (0 : ℝ) ≤ supSize β := Nat.cast_nonneg _
  have hlogp := h.log_p_le
  have hLt := h.t_ge_log
  have hLge := h.log_ge
  have ht := h.t_ge
  have hA := P.hA
  have hn9 := h.nine_le
  have hnR : (9 : ℝ) ≤ n := by exact_mod_cast hn9
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (by have := h.two_le_p; omega : 0 < p)
  have hlog2p : Real.log (2 * (p : ℝ)) ≤ Real.log 2 + P.A * Real.log n := by
    rw [Real.log_mul (by norm_num) hp0.ne']; linarith
  have hlogn1 : Real.log ((n : ℝ) + 1) ≤ 2 * Real.log n := by
    have : Real.log ((n : ℝ) + 1) ≤ Real.log ((n : ℝ) * n) :=
      Real.log_le_log (by linarith) (by nlinarith)
    rwa [Real.log_mul (by linarith) (by linarith), ← two_mul] at this
  have hZ := Zw_nonneg h
  have hmn : (mn n p β t : ℝ) ≤ supSize β + Zw n p (supSize β) t + 1 := by
    rw [mn_eq]
    have h1 : (min (capK n p) (supSize β + ⌈Zw n p (supSize β) t⌉₊) : ℕ)
        ≤ supSize β + ⌈Zw n p (supSize β) t⌉₊ := min_le_right _ _
    have h2 : ((min (capK n p) (supSize β + ⌈Zw n p (supSize β) t⌉₊) : ℕ) : ℝ)
        ≤ ((supSize β + ⌈Zw n p (supSize β) t⌉₊ : ℕ) : ℝ) := Nat.cast_le.2 h1
    have h3 := Nat.ceil_lt_add_one hZ
    rw [Nat.cast_add] at h2
    linarith
  have hnum : (supSize β : ℝ) * Real.log (2 * p) + (((supSize β : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1)
      + 3 * t ≤ supSize β * Real.log 2 + ((P.s : ℝ) * (P.A + 2) + 5) * t := by
    have e1 : (supSize β : ℝ) * Real.log (2 * p) ≤ supSize β * (Real.log 2 + P.A * Real.log n) :=
      mul_le_mul_of_nonneg_left hlog2p hs00
    have e2 : (((supSize β : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1)
        ≤ (((supSize β : ℝ) + 2) / 2) * (2 * Real.log n) :=
      mul_le_mul_of_nonneg_left hlogn1 (by positivity)
    have e3 : (supSize β : ℝ) * (P.A * Real.log n) ≤ P.s * P.A * t := by
      have : (supSize β : ℝ) * P.A ≤ P.s * P.A := mul_le_mul_of_nonneg_right hs0 (by linarith)
      have h16 : Real.log n ≤ t := by linarith
      calc (supSize β : ℝ) * (P.A * Real.log n) = ((supSize β : ℝ) * P.A) * Real.log n := by ring
        _ ≤ (P.s * P.A) * t := mul_le_mul this h16 (by linarith) (by positivity)
    have e4 : ((supSize β : ℝ) + 2) * Real.log n ≤ (P.s + 2) * t := by
      have h16 : Real.log n ≤ t := by linarith
      exact mul_le_mul (by linarith) h16 (by linarith) (by positivity)
    have hs : (0 : ℝ) ≤ P.s := Nat.cast_nonneg _
    have hst : 0 ≤ (P.s : ℝ) * t := by positivity
    nlinarith
  have hZle : Zw n p (supSize β) t ≤ supSize β + ((P.s : ℝ) * (P.A + 2) + 5) * t / Real.log 2 := by
    unfold Zw
    calc _ ≤ ((supSize β : ℝ) * Real.log 2 + ((P.s : ℝ) * (P.A + 2) + 5) * t) / Real.log 2 :=
          div_le_div_of_nonneg_right hnum hl2.le
      _ = _ := by field_simp
  unfold Par.Cm
  have hs : (0 : ℝ) ≤ P.s := Nat.cast_nonneg _
  have key : 3 * (supSize β : ℝ) + 1 ≤ (2 * P.s + 1) * t := by nlinarith
  have e5 : (2 * (P.s : ℝ) + 1 + (P.s * (P.A + 2) + 5) / Real.log 2) * t
      = (2 * P.s + 1) * t + ((P.s : ℝ) * (P.A + 2) + 5) * t / Real.log 2 := by ring
  rw [e5]
  linarith

/-- `min(d_t, K) ≤ m_n(t)` (X.md l.60: "By (a), `32/log n ≤ 3/log 2`"). -/
theorem le_mn (h : Setting P n p X β t) {k : ℕ} (hK : k ≤ capK n p) (hd : k ≤ dt n (supSize β) t) :
    k ≤ mn n p β t := by
  rw [mn_eq]
  refine le_min hK ?_
  refine hd.trans ?_
  unfold dt
  refine Nat.add_le_add_left (Nat.ceil_mono ?_) _
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hl2' := Real.log_two_lt_d9
  have hLge := h.log_ge
  have ht := h.t_ge
  have hn9 := h.nine_le
  have hp : 2 ≤ p := h.two_le_p
  have h1 : 0 ≤ Real.log (2 * (p : ℝ)) := Real.log_nonneg (by
    have : (2 : ℝ) ≤ p := by exact_mod_cast hp
    linarith)
  have h2 : 0 ≤ Real.log ((n : ℝ) + 1) := Real.log_nonneg (by
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg _
    linarith)
  have hs : (0 : ℝ) ≤ supSize β := Nat.cast_nonneg _
  have hLpos : 0 < Real.log n := by linarith
  have h3 : 3 * t / Real.log 2 ≤ Zw n p (supSize β) t := by
    unfold Zw
    refine div_le_div_of_nonneg_right ?_ hl2.le
    have := mul_nonneg hs h1
    have := mul_nonneg (by positivity : (0 : ℝ) ≤ ((supSize β : ℝ) + 2) / 2) h2
    linarith
  refine le_trans ?_ h3
  rw [div_le_div_iff₀ hLpos hl2]
  nlinarith

end Window

end

/-! ### From `Dist/LemmaX/DenAux.lean` -/

section
set_option linter.unusedSectionVars false
open scoped BigOperators ENNReal
open MeasureTheory Matrix
/-- The window inequality. -/
theorem window_ineq {n : ℕ} (hn : 1 ≤ n) {E B v : ℝ} (hE : 0 ≤ E) (hB : 0 ≤ B) (hv1 : 1 ≤ v)
    (hv2 : v ≤ 1 + 1 / Real.sqrt n) :
    Real.exp (-(|E - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + E / (2 * n) + B / 2)) * Real.exp (-E / 2)
      ≤ v ^ (-((n : ℝ) - 1) / 2) * Real.exp (-(E + B) / (2 * v)) := by
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hv0 : 0 < v := by linarith
  have hsq : 0 < Real.sqrt n := Real.sqrt_pos.2 (by linarith)
  set δ : ℝ := 1 / Real.sqrt n with hδ
  have hδ0 : 0 < δ := by positivity
  have hδ2 : δ ^ 2 = 1 / n := by
    rw [hδ, div_pow, Real.sq_sqrt (by linarith)]; simp
  set h : ℝ := v - 1 with hh
  have hh0 : 0 ≤ h := by linarith
  have hhδ : h ≤ δ := by linarith
  have hlog : Real.log v ≤ h := Real.log_le_sub_one_of_pos hv0
  have hN0 : 0 ≤ (n : ℝ) - 1 := by linarith
  -- power part
  have hpow : Real.exp (-(((n : ℝ) - 1) * h) / 2) ≤ v ^ (-((n : ℝ) - 1) / 2) := by
    rw [Real.rpow_def_of_pos hv0]
    apply Real.exp_le_exp.2
    have : ((n : ℝ) - 1) * Real.log v ≤ ((n : ℝ) - 1) * h := mul_le_mul_of_nonneg_left hlog hN0
    have e : Real.log v * (-((n : ℝ) - 1) / 2) = -(((n : ℝ) - 1) * Real.log v) / 2 := by ring
    rw [e]; linarith
  -- exponent part
  have hu : 1 - h ≤ 1 / v := by
    rw [le_div_iff₀ hv0]; nlinarith
  have hu2 : 1 / v ≤ 1 := by rw [div_le_one hv0]; exact hv1
  have e1 : (E + B) / (2 * v) = (E + B) * (1 / v) / 2 := by field_simp
  have h1 : E * h * (1 - h) ≤ E * h * (1 / v) := mul_le_mul_of_nonneg_left hu (mul_nonneg hE hh0)
  have h2 : B * (1 / v) ≤ B := by nlinarith
  have hd : -(|E - ((n : ℝ) - 1)| * δ) ≤ (E - ((n : ℝ) - 1)) * h := by
    have := neg_abs_le (E - ((n : ℝ) - 1))
    have h3 : |E - ((n : ℝ) - 1)| * h ≤ |E - ((n : ℝ) - 1)| * δ :=
      mul_le_mul_of_nonneg_left hhδ (abs_nonneg _)
    nlinarith [mul_nonneg (abs_nonneg (E - ((n : ℝ) - 1))) hh0]
  have h4 : E * h ^ 2 ≤ E * δ ^ 2 := by
    have : h ^ 2 ≤ δ ^ 2 := by nlinarith
    exact mul_le_mul_of_nonneg_left this hE
  have e2 : |E - ((n : ℝ) - 1)| / (2 * Real.sqrt n) = |E - ((n : ℝ) - 1)| * δ / 2 := by
    rw [hδ]; field_simp
  have e3 : E / (2 * n) = E * δ ^ 2 / 2 := by rw [hδ2]; field_simp
  have hexp : -(|E - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + E / (2 * n) + B / 2) + (-E / 2) ≤
      -(((n : ℝ) - 1) * h) / 2 + (-(E + B) / (2 * v)) := by
    rw [e2, e3]
    have : -(E + B) / (2 * v) = -((E + B) * (1 / v)) / 2 := by rw [neg_div, e1]; ring
    rw [this]
    have h5 : 1 / v = 1 - h * (1 / v) := by rw [hh]; field_simp; ring
    have h6 : E * (1 / v) = E - E * h * (1 / v) := by
      calc E * (1 / v) = E * (1 - h * (1 / v)) := by rw [← h5]
        _ = E - E * h * (1 / v) := by ring
    have h7 : (E + B) * (1 / v) = E * (1 / v) + B * (1 / v) := by ring
    rw [h7]
    linarith [h1, h2, h4, hd, h6]
  calc _ = Real.exp (-(|E - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + E / (2 * n) + B / 2) + (-E / 2)) := by
        rw [Real.exp_add]
    _ ≤ Real.exp (-(((n : ℝ) - 1) * h) / 2 + (-(E + B) / (2 * v))) := Real.exp_le_exp.2 hexp
    _ = Real.exp (-(((n : ℝ) - 1) * h) / 2) * Real.exp (-(E + B) / (2 * v)) := Real.exp_add _ _
    _ ≤ _ := mul_le_mul_of_nonneg_right hpow (Real.exp_pos _).le

/-- **The denominator bound, analytic part** ([P1] `lem:den` with `ρ′ ≤ B`). -/
theorem den_analytic {n : ℕ} (hn : 2 ≤ n) {M : ℝ} (hM : 0 ≤ M) {B E Q : ℝ} (hB : 0 ≤ B)
    (hE : 0 ≤ E) (hQ : 0 ≤ Q) (hQE : Q ≤ E + B) :
    cIG M * (n : ℝ) ^ (-(1 : ℝ) / 2) *
        Real.exp (-(|E - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + E / (2 * n) + B / 2)) ≤
      ((2 * bplus M) ^ (a0 + 1 / 2) * Real.Gamma (nuPost n) /
          (Real.pi ^ (((n : ℝ) - 1) / 2) * Real.Gamma (a0 + 1 / 2))
          * (2 * bplus M + Q) ^ (-(nuPost n))) /
        ((2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-E / 2)) := by
  have hn1 : 1 ≤ n := by omega
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn1
  have hb := bplus_pos hM
  have ha : 0 < a0 + 1 / 2 := by unfold a0; norm_num
  have hcIG := cIG_pos hM
  have hsq : 0 < Real.sqrt n := Real.sqrt_pos.2 (by linarith)
  have hNc : ((n - 1 : ℕ) : ℝ) = (n : ℝ) - 1 := by rw [Nat.cast_sub hn1, Nat.cast_one]
  have hν : a0 + 1 / 2 + ((n - 1 : ℕ) : ℝ) / 2 = nuPost n := by
    unfold nuPost; rw [hNc]; ring
  set δ : ℝ := 1 / Real.sqrt n with hδ
  have hδ0 : 0 < δ := by positivity
  have hδ1 : δ ≤ 1 := by
    rw [hδ, div_le_one hsq]
    calc (1 : ℝ) = Real.sqrt 1 := Real.sqrt_one.symm
      _ ≤ Real.sqrt n := Real.sqrt_le_sqrt hn'
  set Λ : ℝ := |E - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + E / (2 * n) + B / 2 with hΛ
  set f0' : ℝ := (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-E / 2) with hf0'
  have hf0pos : 0 < f0' := by rw [hf0']; positivity
  set cm : ℝ := (2 * bplus M) ^ (a0 + 1 / 2) * Real.Gamma (nuPost n) /
          (Real.pi ^ (((n : ℝ) - 1) / 2) * Real.Gamma (a0 + 1 / 2)) with hcm
  have hcmpos : 0 < cm := by
    have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
    have h4 := Real.Gamma_pos_of_pos ha
    rw [hcm]; positivity
  -- the integral identity at `x = E + B`
  have hI := lintegral_ig_gauss (n - 1) ha hb (by linarith : 0 ≤ E + B)
  rw [hν, hNc] at hI
  change ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens (a0 + 1 / 2) (bplus M) v *
        ((2 * Real.pi * v) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-(E + B) / (2 * v))))
      = ENNReal.ofReal (cm * (2 * bplus M + (E + B)) ^ (-(nuPost n))) at hI
  -- window lower bound
  have hwin : ENNReal.ofReal (cIG M * (f0' * Real.exp (-Λ))) * ENNReal.ofReal δ ≤
      ENNReal.ofReal (cm * (2 * bplus M + (E + B)) ^ (-(nuPost n))) := by
    rw [← hI]
    calc ENNReal.ofReal (cIG M * (f0' * Real.exp (-Λ))) * ENNReal.ofReal δ
        = ∫⁻ v in Set.Icc (1 : ℝ) (1 + δ), ENNReal.ofReal (cIG M * (f0' * Real.exp (-Λ))) := by
          rw [setLIntegral_const, Real.volume_Icc]
          congr 2; ring
      _ ≤ ∫⁻ v in Set.Icc (1 : ℝ) (1 + δ), ENNReal.ofReal (igDens (a0 + 1 / 2) (bplus M) v *
            ((2 * Real.pi * v) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-(E + B) / (2 * v)))) := by
          refine setLIntegral_mono' measurableSet_Icc fun v hv => ?_
          apply ENNReal.ofReal_le_ofReal
          have hv1 : 1 ≤ v := hv.1
          have hv2 : v ≤ 1 + δ := hv.2
          have hv0 : 0 < v := by linarith
          have h1 := cIG_le hM (v := v) ⟨hv1, by linarith⟩
          have h2 := window_ineq hn1 hE hB hv1 hv2
          have e : (2 * Real.pi * v) ^ (-((n : ℝ) - 1) / 2)
              = (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * v ^ (-((n : ℝ) - 1) / 2) :=
            Real.mul_rpow (by positivity) hv0.le
          have hnn : 0 ≤ igDens (a0 + 1 / 2) (bplus M) v := igDens_nonneg ha hb.le v
          rw [e]
          have h3 : f0' * Real.exp (-Λ) ≤ (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * v ^ (-((n : ℝ) - 1) / 2)
              * Real.exp (-(E + B) / (2 * v)) := by
            rw [hf0']
            have := mul_le_mul_of_nonneg_left h2 (by positivity : (0:ℝ) ≤ (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2))
            calc _ = (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * (Real.exp (-Λ) * Real.exp (-E / 2)) := by ring
              _ ≤ _ := by rw [hΛ] at *; linarith
          calc cIG M * (f0' * Real.exp (-Λ)) ≤ igDens (a0 + 1 / 2) (bplus M) v *
                ((2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * v ^ (-((n : ℝ) - 1) / 2)
                  * Real.exp (-(E + B) / (2 * v))) :=
                mul_le_mul h1 h3 (by positivity) hnn
            _ = _ := by ring
      _ ≤ _ := lintegral_mono_set (fun v hv => (show (0 : ℝ) < v from lt_of_lt_of_le one_pos hv.1))
  -- back to reals
  have hL : 0 ≤ cIG M * (f0' * Real.exp (-Λ)) := by positivity
  rw [← ENNReal.ofReal_mul hL, ENNReal.ofReal_le_ofReal_iff (by positivity)] at hwin
  have hmono : cm * (2 * bplus M + (E + B)) ^ (-(nuPost n)) ≤ cm * (2 * bplus M + Q) ^ (-(nuPost n)) := by
    refine mul_le_mul_of_nonneg_left ?_ hcmpos.le
    exact Real.rpow_le_rpow_of_nonpos (by linarith) (by linarith) (by linarith [nuPost_pos n])
  rw [le_div_iff₀ hf0pos]
  have e : (n : ℝ) ^ (-(1 : ℝ) / 2) = δ := by
    rw [hδ, Real.sqrt_eq_rpow, show (-1 : ℝ) / 2 = -(1 / 2) by norm_num,
      Real.rpow_neg (by positivity)]
    simp
  rw [e]
  calc cIG M * δ * Real.exp (-Λ) * f0' = cIG M * (f0' * Real.exp (-Λ)) * δ := by ring
    _ ≤ _ := hwin.trans hmono


end

/-! ### From `Dist/LemmaX/P1.lean` -/

section
open scoped BigOperators ENNReal
open MeasureTheory Matrix
variable {n p : ℕ}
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


end
end SmcBvs.LX
