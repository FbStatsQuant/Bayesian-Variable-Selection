import SmcBvs.Thm5.Statement
import SmcBvs.Cor2.NonVacuity
import SmcBvs.Thm4.AbstractStreamCore
import SmcBvs.Thm4.Positive
import SmcBvs.Thm5.ScoreInsert

/-!
# Theorem 5: non-vacuity of the hypotheses (`CP1_thm5.md` §3)

The hypotheses of the mains of `SmcBvs.Thm5.Proof` are satisfiable.

1. **Sequence mains** (`thm_bridge_S0`, `thm_bridge_C2i`, `thm_bridge_C2i_search`, `thm_bridge_C2ii`, `rem_search`,
   `thm_bridge_retained`). The witness truth `trW κ̄` (`p = 2`, `Pₓ = N(0, I₂)`, `α* = 0`, `β* = (√κ̄, 0)`, `σ* = 1`;
   definitionally `nvTruthB √κ̄` of `ThmD/NonVacuity.lean`, written through `trGen` of `Cor2/NonVacuity.lean` so that
   its lemmas apply), with `P n = iidLaw n`:
   * `selAssumptions`: `SelAssumptions` (A1–A6, `1 ≤ s₀ ≤ s`, A7′(a)) for all `s ≥ 1`, `A, L ≥ 1`, every `c_ψ`,
     `κ̄ > 0`, `φ ∈ [0, 1]`;
   * `windowFloor`: `WindowFloor tr φ w` for EVERY window `w` (`Corr = I`, `λ_min = 1 ≥ φ²`);
   * `betaMin`: A7′(b) from some `n_β`, for every `C_β` (`φ > 0`);
   * `hyps_C2i`, `hyps_retained`, `hyps_C2ii`: the hypothesis lists of those mains, as corollaries.
2. **Fixed-data mains** (T1–T5, C1a, `rem_search_P2`): `D3 : Data 3 1` with `x = (0, 1, 2)`, `y = (0, 1, 0)`:
   `validData_D3`, `Omega_D3 : Omega D3 = {∅, {0}}`, `empty_mem_Omega_D3`; for T4 `half_lt_piPost_D3 :
   1/2 < piPost D3 ∅` (`x`, `y` uncorrelated in the sample, so `γ({0})/γ(∅) = 3^{-1/2}`).
3. **Joint experiment** (`RunLaw`): `runE`, `runPs` (`P ⊗ λ^{⊗R}`, `λ = U[0,1)^{⊗ℕ}`), `runLaw`.
-/

noncomputable section
open scoped BigOperators ENNReal Topology
open MeasureTheory ProbabilityTheory Finset Filter
open scoped Matrix

namespace SmcBvs.T5.NV

open SmcBvs SmcBvs.Cor2NV

/-! ## 1. The witness truth sequence -/

/-- `β* = (√κ̄, 0)`. -/
def bW (κbar : ℝ) : Fin 2 → ℝ := fun j => if j = 0 then Real.sqrt κbar else 0

/-- The witness truth: `p = 2`, `Pₓ = N(0, I₂)`, `α* = 0`, `β* = (√κ̄, 0)`, `σ* = 1`. -/
def trW (κbar : ℝ) : TruthSeq := trGen (bW κbar) 1

/-- The witness is the truth `nvTruthB √κ̄` of `ThmD/NonVacuity.lean`. -/
lemma trW_eq_nvTruthB (κbar : ℝ) : trW κbar = nvTruthB (Real.sqrt κbar) := rfl

/-- The law of the data: `n` i.i.d. rows. -/
def PW (κbar : ℝ) : ∀ n, Measure (Data n ((trW κbar).p n)) := fun n => (trW κbar).iidLaw n

lemma bW_spec (κbar : ℝ) : ∀ j, bW κbar j = if j = 0 then Real.sqrt κbar else 0 := fun _ => rfl

lemma S0_trW {κbar : ℝ} (hκ : 0 < κbar) (n : ℕ) : (trW κbar).S0 n = ({0} : Finset (Fin 2)) :=
  S0_gen_one (bW κbar) 1 _ (bW_spec κbar) (Real.sqrt_pos.2 hκ).ne' n

lemma card_S0_trW {κbar : ℝ} (hκ : 0 < κbar) (n : ℕ) : ((trW κbar).S0 n).card = 1 :=
  card_S0_gen_one (bW κbar) 1 _ (bW_spec κbar) (Real.sqrt_pos.2 hκ).ne' n

/-- **(b) The floor on every window.** `Corr = I`, so `λ_min{Corr(x_{S₀ ∪ J})} = 1 ≥ φ²` for every `J`. -/
theorem windowFloor {κbar φ : ℝ} (hκ : 0 < κbar) (hφ0 : 0 ≤ φ) (hφ1 : φ ≤ 1) (w : ℕ → ℕ) :
    WindowFloor (trW κbar) φ w := by
  intro n J _ _
  have hne : ((trW κbar).S0 n ∪ J).Nonempty := by
    have : 0 < ((trW κbar).S0 n).card := by rw [card_S0_trW hκ n]; norm_num
    exact (Finset.card_pos.1 this).mono Finset.subset_union_left
  have h1 : 1 ≤ lambdaMin (corrMat (trW κbar) n ((trW κbar).S0 n ∪ J)) :=
    one_le_lambdaMin_gen (bW κbar) 1 n _ hne
  nlinarith

/-- A7′(a) for every `A` and every `φ ∈ [0, 1]`. -/
theorem smallSetFloor {κbar φ : ℝ} (hκ : 0 < κbar) (hφ0 : 0 ≤ φ) (hφ1 : φ ≤ 1) (A : ℝ) :
    SmallSetFloor (trW κbar) A φ :=
  ⟨fun n J hJ hc => windowFloor hκ hφ0 hφ1 (fun n => j0sel A ((trW κbar).S0 n).card) n J hJ hc⟩

/-- **(a) The hypotheses of Theorem 2(b)**: A1–A6 with `1 ≤ s₀ ≤ s` and A7′(a). -/
theorem selAssumptions (s : ℕ) (A L cψ κbar φ : ℝ) (hs : 1 ≤ s) (hA : 1 ≤ A) (hL : 1 ≤ L) (hκ : 0 < κbar)
    (hφ0 : 0 ≤ φ) (hφ1 : φ ≤ 1) :
    SelAssumptions (trW κbar) (PW κbar) s A L cψ κbar φ where
  gl := ⟨fun _ => one_pos, fun _ => rfl⟩
  sparse := ⟨fun n => by rw [card_S0_trW hκ n]; exact hs⟩
  s0_pos := fun n => by rw [card_S0_trW hκ n]
  dim := dimension_gen (bW κbar) 1 hA
  subg := subGaussian_gen (bW κbar) 1 hL
  nec := noNearCollinearity_gen (bW κbar) 1
  snr := boundedSNR_gen (bW κbar) 1 _ (bW_spec κbar) (by rw [Real.sq_sqrt hκ.le]; simp)
  floor := smallSetFloor hκ hφ0 hφ1 A

/-- **(c) A7′(b)** from some `n_β`, for every `C_β` (`b₁ = √κ̄ > 0` fixed, `t_{n,2} → 0`). -/
theorem betaMin {κbar φ : ℝ} (hκ : 0 < κbar) (hφ : 0 < φ) (Cβ : ℝ) :
    ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt (trW κbar) φ Cβ n := by
  obtain ⟨nβ, h⟩ := betaMinAt_gen (bW κbar) 1 _ (bW_spec κbar) (Real.sqrt_pos.2 hκ) one_pos (Cβ / φ)
  refine ⟨nβ, fun n hn j hj => ?_⟩
  have h1 := h n hn j hj
  calc Cβ * tNp n ((trW κbar).p n) = φ * (Cβ / φ * tNp n ((trW κbar).p n)) := by field_simp
    _ ≤ φ * (1 * (trW κbar).beff n j) := mul_le_mul_of_nonneg_left h1 hφ.le
    _ = φ * (trW κbar).beff n j := by ring

/-! ### (d) The hypothesis lists of the sequence mains -/

/-- The hypotheses of `thm_bridge_C2i` / `thm_bridge_C2i_search` (A1–A4, A6, `1 ≤ s₀ ≤ s`, the floor on the window
`u = 16`, A7′(b) from some `n_β` for every `C_β`). -/
theorem hyps_C2i (s : ℕ) (A L κbar φ : ℝ) (hs : 1 ≤ s) (hA : 1 ≤ A) (hL : 1 ≤ L) (hκ : 0 < κbar)
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) :
    GaussianLinearModel (trW κbar) (PW κbar) ∧ Sparsity (trW κbar) s ∧ (∀ n, 1 ≤ ((trW κbar).S0 n).card) ∧
      Dimension (trW κbar) A ∧ SubGaussian (trW κbar) L ∧ BoundedSNR (trW κbar) κbar ∧
      WindowFloor (trW κbar) φ (fun _ => uCap) ∧
      ∀ Cβ : ℝ, ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt (trW κbar) φ Cβ n := by
  have h := selAssumptions s A L 1 κbar φ hs hA hL hκ hφ0.le hφ1
  exact ⟨h.gl, h.sparse, h.s0_pos, h.dim, h.subg, h.snr, windowFloor hκ hφ0.le hφ1 _, betaMin hκ hφ0⟩

/-- The hypotheses of `thm_bridge_retained` (A1, A3, A4). -/
theorem hyps_retained (A L κbar : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) :
    GaussianLinearModel (trW κbar) (PW κbar) ∧ Dimension (trW κbar) A ∧ SubGaussian (trW κbar) L :=
  ⟨⟨fun _ => one_pos, fun _ => rfl⟩, dimension_gen (bW κbar) 1 hA, subGaussian_gen (bW κbar) 1 hL⟩

/-- The hypotheses of `thm_bridge_S0`, `rem_search` (`SelAssumptions`, A7′(b)) and of `thm_bridge_C2ii` (with the
floor on the window `max{j₀, 16}`). -/
theorem hyps_C2ii (s : ℕ) (A L cψ κbar φ : ℝ) (hs : 1 ≤ s) (hA : 1 ≤ A) (hL : 1 ≤ L) (hκ : 0 < κbar)
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) :
    SelAssumptions (trW κbar) (PW κbar) s A L cψ κbar φ ∧
      WindowFloor (trW κbar) φ (fun n => max (j0sel A ((trW κbar).S0 n).card) uCap) ∧
      ∀ Cβ : ℝ, ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt (trW κbar) φ Cβ n :=
  ⟨selAssumptions s A L cψ κbar φ hs hA hL hκ hφ0.le hφ1, windowFloor hκ hφ0.le hφ1 _, betaMin hκ hφ0⟩

/-- **Packaged.** For every constant tuple of the sequence mains (`s ≥ 1`, `A, L ≥ 1`, `c_ψ, κ̄ > 0`,
`φ ∈ (0, 1]`) some truth sequence with its i.i.d. law satisfies `SelAssumptions`, the floor on every window, and
A7′(b) from some `n_β` for every `C_β`. -/
theorem thm5_sequence_nonvacuous (s : ℕ) (A L cψ κbar φ : ℝ) (hs : 1 ≤ s) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (_hcψ : 0 < cψ) (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) :
    ∃ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
      SelAssumptions tr P s A L cψ κbar φ ∧ (∀ w : ℕ → ℕ, WindowFloor tr φ w) ∧
      ∀ Cβ : ℝ, ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n :=
  ⟨trW κbar, PW κbar, selAssumptions s A L cψ κbar φ hs hA hL hκ hφ0.le hφ1,
    windowFloor hκ hφ0.le hφ1, betaMin hκ hφ0⟩

/-! ## 2. A fixed-data witness: `n = 3`, `p = 1`, `x = (0, 1, 2)`, `y = (0, 1, 0)` -/

/-- The data set `x = (0, 1, 2)`, `y = (0, 1, 0)`. -/
def D3 : Data 3 1 := ![(![0], 0), (![1], 1), (![2], 0)]

lemma validData_D3 : ValidData D3 := by
  refine ⟨le_rfl, le_rfl, fun h => ?_, fun j h => ?_⟩
  · have := h 0 1
    simp [yraw, D3] at this
  · have := h 0 1
    simp [xcol, D3] at this

lemma retained_D3 : retained D3 = Finset.univ := by
  classical
  ext j
  simp only [retained, Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
  convert validData_D3.2.2.2 j

lemma Omega_D3 : Omega D3 = {∅, {0}} := by
  classical
  have hp : pret D3 = 1 := by rw [pret, retained_D3]; rfl
  unfold Omega
  rw [retained_D3, hp]
  decide

lemma empty_mem_Omega_D3 : (∅ : Finset (Fin 1)) ∈ Omega D3 := empty_mem_Omega D3

lemma singleton_mem_Omega_D3 : ({0} : Finset (Fin 1)) ∈ Omega D3 := by
  rw [Omega_D3]; simp

/-! ### The witness for T4: `π(∅) > 1/2`

`x = (0, 1, 2)` and `y = (0, 1, 0)` are uncorrelated in the sample, so adding `x` does not change the fit
(`Δ = 0`) and only pays the determinant price: by (C.1) (`T5.gamma_insert_div`),
`γ({0}) / γ(∅) = 1 · ((1 + 4c)/(1 + a))^{-1/2} · 1 = 3^{-1/2} < 1` with `c = a = |x_std|² = 2`. -/

lemma pret_D3 : pret D3 = 1 := by rw [pret, retained_D3]; rfl

lemma xbar_D3 : xbar D3 0 = 1 := by
  norm_num [xbar, smean, xcol, D3, Fin.sum_univ_three]

lemma ybar_D3 : ybar D3 = 1 / 3 := by
  norm_num [ybar, smean, yraw, D3, Fin.sum_univ_three]

lemma dcol_D3 : dcol D3 0 = 1 := by
  unfold dcol ssd
  rw [show smean (xcol D3 0) = 1 from xbar_D3]
  norm_num [xcol, D3, Fin.sum_univ_three]

lemma Xstd_D3 (i : Fin 3) : Xstd D3 i 0 = xcol D3 0 i - 1 := by
  rw [Xstd, xbar_D3, dcol_D3, div_one]

lemma ystd_D3 (i : Fin 3) : ystd D3 i = (yraw D3 i - 1 / 3) / sy D3 := by
  rw [ystd, ybar_D3]

/-- With no columns, `X_∅ M X_∅ᵀ = 0`. -/
lemma Aof_empty_mul (M : Matrix (↥(∅ : Finset (Fin 1))) (↥(∅ : Finset (Fin 1))) ℝ) :
    Aof D3 ∅ * M * (Aof D3 ∅)ᵀ = 0 := by
  have : IsEmpty (↥(∅ : Finset (Fin 1))) := ⟨fun x => Finset.notMem_empty _ x.2⟩
  ext i k
  simp [Matrix.mul_apply]

lemma xx_D3 : T5.xIns D3 0 ⬝ᵥ T5.xIns D3 0 = 2 := by
  simp only [dotProduct, T5.xIns, Xstd_D3, Fin.sum_univ_three]
  norm_num [xcol, D3]

lemma cIns_D3 : T5.cIns D3 ∅ 0 = 2 := by
  unfold T5.cIns T5.BIns
  rw [Aof_empty_mul, sub_zero, Matrix.one_mulVec, xx_D3]

lemma aIns_D3 : T5.aIns D3 ∅ 0 = 2 := by
  unfold T5.aIns
  rw [Aof_empty_mul, sub_zero, Matrix.one_mulVec, xx_D3]

lemma zIns_D3 : T5.zIns D3 ∅ 0 = 0 := by
  unfold T5.zIns T5.BIns
  rw [Aof_empty_mul, sub_zero, Matrix.one_mulVec]
  simp only [dotProduct, T5.xIns, Xstd_D3, ystd_D3, Fin.sum_univ_three]
  norm_num [xcol, yraw, D3] <;> ring

lemma deltaIns_D3 : T5.deltaIns D3 ∅ 0 = 0 := by
  rw [T5.deltaIns, zIns_D3]; simp

/-- `γ({0}) / γ(∅) = 3^{-1/2} < 1`. -/
theorem gamma_ratio_D3 : modelPrior D3 {0} * mS D3 {0} / (modelPrior D3 ∅ * mS D3 ∅) < 1 := by
  have h := T5.gamma_insert_div D3 (S := ∅) (j := 0) (Finset.notMem_empty 0)
    (by rw [Finset.insert_empty]; exact singleton_mem_Omega_D3)
  rw [Finset.insert_empty] at h
  have hQ : 0 < 2 * b0 + QS D3 ∅ := by
    have := b0_pos; have := QS_nonneg (by norm_num) D3 ∅; linarith
  rw [h, cIns_D3, aIns_D3, deltaIns_D3, pret_D3, sub_zero, div_self hQ.ne', Real.one_rpow, mul_one,
    Finset.card_empty]
  norm_num
  exact Real.rpow_lt_one_of_one_lt_of_neg (by norm_num) (by norm_num)

/-- **The witness for T4**: `π(∅ ∣ D3) > 1/2`. -/
theorem half_lt_piPost_D3 : 1 / 2 < piPost D3 ∅ := by
  rw [Thm4.Positive.piPost_eq D3 validData_D3]
  simp only [empty_mem_Omega_D3, ↓reduceIte]
  have hZ : Zev D3 = modelPrior D3 ∅ * mS D3 ∅ + modelPrior D3 {0} * mS D3 {0} := by
    unfold Zev
    rw [Omega_D3, Finset.sum_pair (Finset.singleton_ne_empty 0).symm]
  have h0 : 0 < modelPrior D3 ∅ * mS D3 ∅ := T5.gamma_pos (by norm_num) empty_mem_Omega_D3
  have h1 : 0 < modelPrior D3 {0} * mS D3 {0} := T5.gamma_pos (by norm_num) singleton_mem_Omega_D3
  have hr := gamma_ratio_D3
  rw [div_lt_one h0] at hr
  rw [hZ, lt_div_iff₀ (by linarith)]
  linarith

/-! ## 3. A joint experiment satisfying `RunLaw` -/

/-- `λ = U[0,1)^{⊗ℕ}`, the law of one island stream. -/
def lam : Measure (ℕ → ℝ) := Measure.infinitePi fun _ : ℕ => Thm4.StreamCore.uniform01

/-- The joint experiment `Ω' = Data n p × (Fin R → ℕ → ℝ)`, `Dat = fst`, `U = snd`, constant settings and
calibration, `Deliv = true`, `branch = univ`. -/
def runE (n p R : ℕ) (ss : SamplerSettings p) (c : Calib) : RunSetup n p R (Data n p × (Fin R → ℕ → ℝ)) where
  Dat := Prod.fst
  ssOf := fun _ => ss
  Cal := fun _ => c
  Deliv := fun _ => true
  U := Prod.snd
  branch := Set.univ

/-- The product law `P ⊗ λ^{⊗R}`. -/
def runPs {n p : ℕ} (R : ℕ) (P : Measure (Data n p)) : Measure (Data n p × (Fin R → ℕ → ℝ)) :=
  P.prod (Measure.pi fun _ : Fin R => lam)

theorem runLaw {n p R : ℕ} (P : Measure (Data n p)) [IsProbabilityMeasure P] (ss : SamplerSettings p)
    (c : Calib) : RunLaw (runPs R P) (runE n p R ss c) := by
  have hlam : IsProbabilityMeasure lam := by unfold lam; infer_instance
  have hPs : IsProbabilityMeasure (runPs R P) := by unfold runPs; infer_instance
  have hstream : ∀ r : Fin R,
      MeasurePreserving (fun ω : Data n p × (Fin R → ℕ → ℝ) => ω.2 r) (runPs R P) lam := fun r =>
    (measurePreserving_eval (fun _ : Fin R => lam) r).comp
      (measurePreserving_snd (μ := P) (ν := Measure.pi fun _ : Fin R => lam))
  refine
    { prob := hPs
      meas_dat := measurable_fst
      meas_cal := measurable_const
      meas_deliv := measurable_const
      meas_ss := fun ss' => MeasurableSet.const (ss = ss')
      meas_branch := MeasurableSet.univ
      iid := fun r => ?_
      indep := fun r => ?_ }
  · have hm : ∀ i, Measurable fun ω : Data n p × (Fin R → ℕ → ℝ) => ω.2 r i :=
      fun i => (measurable_pi_apply i).comp (hstream r).measurable
    have hlaw : ∀ i, (runPs R P).map (fun ω : Data n p × (Fin R → ℕ → ℝ) => ω.2 r i)
        = volume.restrict (Set.Ico (0 : ℝ) 1) := by
      intro i
      have e : (fun ω : Data n p × (Fin R → ℕ → ℝ) => ω.2 r i)
          = (fun x : ℕ → ℝ => x i) ∘ (fun ω : Data n p × (Fin R → ℕ → ℝ) => ω.2 r) := rfl
      rw [e, ← Measure.map_map (measurable_pi_apply i) (hstream r).measurable, (hstream r).map_eq]
      unfold lam
      rw [Measure.infinitePi_map_eval]
      rfl
    refine ⟨hm, ?_, hlaw⟩
    show iIndepFun (fun i (ω : Data n p × (Fin R → ℕ → ℝ)) => ω.2 r i) (runPs R P)
    rw [iIndepFun_iff_map_fun_eq_infinitePi_map hm]
    simp_rw [hlaw]
    exact (hstream r).map_eq
  · have hX : Measurable fun D : Data n p => (D, c, true) := measurable_id.prodMk measurable_const
    have hY : Measurable fun u : Fin R → ℕ → ℝ => u r := measurable_pi_apply r
    exact indepFun_prod (μ := P) (ν := Measure.pi fun _ : Fin R => lam) hX hY

end SmcBvs.T5.NV
