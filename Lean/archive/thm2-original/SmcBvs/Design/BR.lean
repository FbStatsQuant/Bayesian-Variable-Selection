import SmcBvs.Design.LDes

/-!
# Lemma BR (L-DES(iv)′, LOCK v1.1) and the L-DES v1.1 assembly

Source: `Theory_work/Dept/a6_snr/BRIDGE.md` v0.2 §1–§2 (branch `dept/theory` at 5fdaaad4), with
`Theory_work/Dept/wave2/shared/L-DES.md` v1.1 §3 (P⁺), (iv)′. Under the new `a:th-bs` (bounded signal-to-noise
ratio, `Var(xᵀβ*) ≤ κ̄ σ*²`) the energy bounds (E), (C) come from the **signal event**
`𝓔₀ = {Σᵢ (uᵢ − ū)² ≤ 2(n−1) v*²}`, `uᵢ = xᵢᵀβ*`, `v*² = Var(xᵀβ*)`, and the design event is
`𝓔⁺_des(q) = 𝓔_des(q) ∩ 𝓔₀`.

* (1.1) `muVec_eq_sigU`: `μᵢ = uᵢ − ū`, so `‖μ‖² = Σᵢ (uᵢ − ū)²` on every data set.
* (P0) `E0_prob_sample`: `P(𝓔₀ᶜ) ≤ e^{−c₁ n/K⁴}` (`c₁ = 1/576`) under `(SG_q)` with `s₀ ≤ q`, `n ≥ 3`. The case
  `v*² = 0` is the almost-sure case of BRIDGE §2.2; for `v*² > 0` it is tail (2) of B1(a) for `Z = (u − Eu)/v*`.
* (P) `EdesPlus_prob_sample`: `P(𝓔⁺_des(q)ᶜ) ≤ (4p+1) e^{−c₁ n/K⁴} + e^{−c₂ n/K⁴}`, and
  `EdesPlus_prob_sample5`: `≤ 5p e^{−c₂ n/K⁴}` (`p ≥ 2`).
* (E) `BR_E`: on `𝓔₀`, under `v*² ≤ κ̄ σ*²`, `‖μ‖² ≤ 2(n−1) κ̄ σ*² ≤ n M_E σ*²`, `M_E = 2κ̄`.
* (C) `BR_C_floor`: on `𝓔₁` with the floor `λ_min(G_T) ≥ g₀` for `1 ≤ |T| ≤ q` and `s₀ ≤ q`,
  `g₀ ‖θ*‖² ≤ ‖μ‖²`; hence `‖θ*‖² ≤ n M_C σ*²`, `M_C = M_E/g₀ = 16κ̄/c_ψ` at `g₀ = c_ψ/8`.
* L-DES v1.1 assembly: `DesConclusions` (L-DES §3 (i)–(iii), (iv)′, (v)), `ldes_window` (per `n`) and
  `ldes_truth`, which replace the v1.0 versions (old A6 and B1(c)).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs

/-! ## The signal event and identity (1.1) -/

section Signal

variable {n p : ℕ}

/-- The signal values `uᵢ = xᵢᵀβ*` of a data set. -/
def sigU (D : Data n p) (β : Fin p → ℝ) : Fin n → ℝ := fun i => ∑ j, (D i).1 j * β j

/-- **The signal event `𝓔₀`** (BRIDGE §1): `Σᵢ (uᵢ − ū)² ≤ 2(n−1) v*²`, where `v2 = v*² = Var(xᵀβ*)`
(a population quantity, passed as a real number). It depends on the design rows only. -/
def E0 (β : Fin p → ℝ) (v2 : ℝ) (D : Data n p) : Prop :=
  ∑ i, (sigU D β i - smean (sigU D β)) ^ 2 ≤ 2 * ((n : ℝ) - 1) * v2

/-- **(1.1)** `μ = C Xʳ β* = (uᵢ − ū)ᵢ` on every data set. -/
lemma muVec_eq_sigU (D : Data n p) (β : Fin p → ℝ) (i : Fin n) :
    muVec D β i = sigU D β i - smean (sigU D β) := by
  unfold muVec sigU smean xbar smean xcol  -- `xbar` unfolds to `smean`, hence twice
  simp_rw [mul_sub, Finset.sum_sub_distrib]
  congr 1
  · exact Finset.sum_congr rfl fun j _ => mul_comm _ _
  · rw [Finset.sum_comm, Finset.sum_div]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← Finset.sum_mul]; ring

/-- `‖μ‖² = Σᵢ (uᵢ − ū)²`. -/
lemma sum_muVec_sq (D : Data n p) (β : Fin p → ℝ) :
    ∑ i, muVec D β i ^ 2 = ∑ i, (sigU D β i - smean (sigU D β)) ^ 2 := by
  simp_rw [muVec_eq_sigU]

/-- **(E)** (BRIDGE §2.2 (E)): on `𝓔₀`, under `v*² ≤ κ̄ σ*²`,
`‖μ‖² ≤ 2(n−1) κ̄ σ*² ≤ n (2κ̄) σ*²`. -/
theorem BR_E {β : Fin p → ℝ} {v2 κbar σ : ℝ} {D : Data n p} (hn : 1 ≤ n) (hκ : 0 ≤ κbar)
    (hE0 : E0 β v2 D) (hv : v2 ≤ κbar * σ ^ 2) :
    ∑ i, muVec D β i ^ 2 ≤ 2 * ((n : ℝ) - 1) * (κbar * σ ^ 2) ∧
      ∑ i, muVec D β i ^ 2 ≤ n * (2 * κbar) * σ ^ 2 := by
  have hn1 : (0 : ℝ) ≤ (n : ℝ) - 1 := by
    have : (1 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  have h1 : ∑ i, muVec D β i ^ 2 ≤ 2 * ((n : ℝ) - 1) * (κbar * σ ^ 2) := by
    rw [sum_muVec_sq]
    exact hE0.trans (mul_le_mul_of_nonneg_left hv (by positivity))
  refine ⟨h1, h1.trans (le_of_sub_nonneg ?_)⟩
  have : 0 ≤ κbar * σ ^ 2 := by positivity
  nlinarith

/-- `X θ* = μ` when no column is constant in the sample (`dcol ≠ 0`). -/
lemma Xmat_mulVec_theta {D : Data n p} (hd : ∀ j, dcol D j ≠ 0) (β : Fin p → ℝ) :
    Xmat D *ᵥ thetaVec D β = muVec D β := by
  funext i
  show ∑ j, Xmat D i j * thetaVec D β j = muVec D β i
  unfold Xmat thetaVec muVec
  simp only [Matrix.of_apply, Xstd]
  refine Finset.sum_congr rfl fun j _ => ?_
  field_simp [hd j]

/-- **(C), floor step** (BRIDGE §2.2 (C)): on `𝓔₁` (no constant column), if `λ_min(G_T) ≥ g₀` for every
`T` with `1 ≤ |T| ≤ q` and `|supp β*| ≤ q`, then `g₀ ‖θ*‖² ≤ ‖μ‖²` (`μ = X_{S₀} θ*_{S₀}`, Rayleigh at `T = S₀`;
the case `s₀ = 0` is `θ* = 0`). -/
theorem BR_C_floor (Px : Measure (Fin p → ℝ)) {D : Data n p} (hD : D ∈ E1D Px n) {q : ℕ} {g₀ : ℝ}
    (hF : FW (Xmat D) q g₀) (β : Fin p → ℝ) (hβ : supSize β ≤ q) :
    g₀ * ∑ j, thetaVec D β j ^ 2 ≤ ∑ i, muVec D β i ^ 2 := by
  classical
  have hd : ∀ j, dcol D j ≠ 0 := dcol_ne_zero_of_E1 Px hD
  set T : Finset (Fin p) := Finset.univ.filter fun j => β j ≠ 0 with hT
  by_cases hTe : T.Nonempty
  · have hcard : T.card ≤ q := by
      have : T.card = supSize β := by unfold supSize; rw [hT]
      omega
    have hgap := gapSupp_of_lambdaMin (Xmat D) hTe (hF T hTe hcard)
    have hsupp : ∀ j, j ∉ T → thetaVec D β j = 0 := by
      intro j hj
      have : β j = 0 := by
        by_contra h; exact hj (Finset.mem_filter.2 ⟨Finset.mem_univ _, h⟩)
      simp [thetaVec, this]
    have h := hgap (thetaVec D β) hsupp
    rw [Xmat_mulVec_theta hd] at h
    simpa [dotProduct, sq] using h
  · have hβ0 : ∀ j, β j = 0 := by
      intro j; by_contra h
      exact hTe ⟨j, Finset.mem_filter.2 ⟨Finset.mem_univ _, h⟩⟩
    have : ∀ j, thetaVec D β j = 0 := fun j => by simp [thetaVec, hβ0 j]
    simp only [this, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, Finset.sum_const_zero,
      mul_zero]
    exact Finset.sum_nonneg fun i _ => sq_nonneg _

end Signal

/-! ## (P0) and (P): the probability of the signal event and of `𝓔⁺_des(q)` -/

section Prob

variable {p : ℕ} {Px : Measure (Fin p → ℝ)} [IsProbabilityMeasure Px]

/-- `𝓔₀` for the design law `Px` as a set of samples `X` (rows `X i`): `v*² = Var_{Px}(xᵀβ)`. -/
def E0x (Px : Measure (Fin p → ℝ)) (β : Fin p → ℝ) {n : ℕ} (X : Fin n → (Fin p → ℝ)) : Prop :=
  E0 β (variance (fun x : Fin p → ℝ => ∑ j, x j * β j) Px) (DX X)

/-- The weights `w_j = β_j sd(x_j)`, so that `wᵀζ = xᵀβ − E xᵀβ`. -/
def wSig (Px : Measure (Fin p → ℝ)) (β : Fin p → ℝ) : Fin p → ℝ :=
  fun j => β j * Real.sqrt (colVar Px j)

omit [IsProbabilityMeasure Px] in
lemma signal_eq_wzs (hv : ∀ j, 0 < colVar Px j) (β : Fin p → ℝ) (x : Fin p → ℝ) :
    ∑ j, x j * β j = (∑ j, β j * colMean Px j) + wzs Px (wSig Px β) x := by
  unfold wzs wSig zstd
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  have hs : Real.sqrt (colVar Px j) ≠ 0 := (Real.sqrt_pos.2 (hv j)).ne'
  field_simp
  ring

omit [IsProbabilityMeasure Px] in
lemma supSize_wSig_le (β : Fin p → ℝ) :
    supSize (wSig Px β) ≤ supSize β := by
  classical
  unfold supSize
  refine Finset.card_le_card fun j hj => ?_
  have hj' := (Finset.mem_filter.1 hj).2
  refine Finset.mem_filter.2 ⟨Finset.mem_univ _, fun h => hj' ?_⟩
  simp only [wSig, h, zero_mul]

lemma variance_signal (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px)
    (hv : ∀ j, 0 < colVar Px j) (β : Fin p → ℝ) :
    variance (fun x : Fin p → ℝ => ∑ j, x j * β j) Px = wSig Px β ⬝ᵥ Gam Px *ᵥ wSig Px β := by
  have e : (fun x : Fin p → ℝ => ∑ j, x j * β j) =
      fun x => (∑ j, β j * colMean Px j) + wzs Px (wSig Px β) x :=
    funext (signal_eq_wzs hv β)
  have hm : Measurable (wzs Px (wSig Px β)) :=
    Finset.measurable_sum _ fun j _ => (measurable_zstd Px j).const_mul _
  rw [e, variance_const_add hm.aestronglyMeasurable, variance_wzs hL2]

omit [IsProbabilityMeasure Px] in
/-- Deterministic step of (P0): `Σᵢ (uᵢ − ū)² ≤ Σᵢ (wᵀζᵢ)²`. -/
lemma sum_sigU_centered_le (hv : ∀ j, 0 < colVar Px j) (β : Fin p → ℝ) {n : ℕ} (hn : 1 ≤ n)
    (X : Fin n → (Fin p → ℝ)) :
    ∑ i, (sigU (DX X) β i - smean (sigU (DX X) β)) ^ 2 ≤ ∑ i, wzs Px (wSig Px β) (X i) ^ 2 := by
  have e : sigU (DX X) β = fun i => (∑ j, β j * colMean Px j) + 1 * wzs Px (wSig Px β) (X i) := by
    funext i; rw [one_mul]; exact signal_eq_wzs hv β (X i)
  rw [e, sum_sq_centered hn]
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have : 0 ≤ (∑ i, wzs Px (wSig Px β) (X i)) ^ 2 / n := by positivity
  linarith

/-- **(P0)** (BRIDGE Lemma BR (P0)): if `(SG_q)` holds with constant `K ≥ 1` and `|supp β| ≤ q`, then for
`n ≥ 3`, `P(𝓔₀ᶜ) ≤ e^{−c₁ n/K⁴}` with `c₁ = 1/576` (outer measure). -/
theorem E0_prob_sample (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px)
    (hv : ∀ j, 0 < colVar Px j) {K : ℝ} (hK : 1 ≤ K) {q n : ℕ} (hSG : SGq Px K q)
    (β : Fin p → ℝ) (hβ : supSize β ≤ q) (hn : 3 ≤ n) :
    (Measure.pi fun _ : Fin n => Px) {X | ¬ E0x Px β X} ≤
      ENNReal.ofReal (Real.exp (-(1 / 576 * n / K ^ 4))) := by
  set w := wSig Px β with hw
  set V := w ⬝ᵥ Gam Px *ᵥ w with hV
  have hVar : variance (fun x : Fin p → ℝ => ∑ j, x j * β j) Px = V := variance_signal hL2 hv β
  have hwm : Measurable (wzs Px w) :=
    Finset.measurable_sum _ fun j _ => (measurable_zstd Px j).const_mul _
  have hint : ∫ x, wzs Px w x ^ 2 ∂Px = V := integral_wzs_sq hL2 w
  have hV0 : 0 ≤ V := by rw [← hint]; exact integral_nonneg fun x => sq_nonneg _
  have hn1 : 1 ≤ n := by omega
  have hn3 : (3 : ℝ) ≤ n := by exact_mod_cast hn
  -- `¬ 𝓔₀` forces `Σ (wᵀζᵢ)² > 2(n−1) V`
  have hkey : ∀ X : Fin n → (Fin p → ℝ), ¬ E0x Px β X →
      2 * ((n : ℝ) - 1) * V < ∑ i, wzs Px w (X i) ^ 2 := by
    intro X hX
    unfold E0x E0 at hX
    rw [hVar, not_le] at hX
    exact hX.trans_le (sum_sigU_centered_le hv β hn1 X)
  rcases hV0.lt_or_eq with hVpos | hVz
  · -- `v*² > 0`: tail (2) of B1(a) for `Z = wᵀζ / v*`
    set sV := Real.sqrt V with hsV
    have hsV0 : 0 < sV := Real.sqrt_pos.2 hVpos
    have hsV2 : sV ^ 2 = V := Real.sq_sqrt hVpos.le
    set Z : (Fin p → ℝ) → ℝ := fun x => wzs Px w x / sV with hZ
    have hZm : Measurable Z := hwm.div_const _
    have hZsg : SubG Z Px (K ^ 2) := by
      intro t
      have h := hSG w ((supSize_wSig_le β).trans hβ) (t / sV)
      have e1 : (fun x => ENNReal.ofReal (Real.exp (t * Z x))) =
          fun x => ENNReal.ofReal (Real.exp (t / sV * wzs Px w x)) := by
        funext x; congr 2; simp only [hZ]; ring
      rw [e1]
      refine h.trans (le_of_eq ?_)
      congr 2
      rw [← hV, ← hsV2]; field_simp
    have hZ2 : ∫ x, Z x ^ 2 ∂Px = 1 := by
      have e2 : (fun x => Z x ^ 2) = fun x => wzs Px w x ^ 2 / V := by
        funext x; simp only [hZ]; rw [div_pow, hsV2]
      rw [e2, integral_div, hint, div_self hVpos.ne']
    have htail := B1_upper_tail (by linarith : (0 : ℝ) < K) hZsg hZm hZ2 n
    have hsub : {X : Fin n → (Fin p → ℝ) | ¬ E0x Px β X} ⊆
        {X | 4 / 3 * n ≤ ∑ i : Fin n, Z (X i) ^ 2} := by
      intro X hX
      have h := hkey X hX
      have e3 : ∑ i : Fin n, Z (X i) ^ 2 = (∑ i, wzs Px w (X i) ^ 2) / V := by
        simp only [hZ, div_pow, hsV2]; rw [Finset.sum_div]
      show 4 / 3 * (n : ℝ) ≤ ∑ i : Fin n, Z (X i) ^ 2
      rw [e3, le_div_iff₀ hVpos]
      nlinarith
    refine (measure_mono hsub).trans (htail.trans (le_of_eq ?_))
    congr 3
    field_simp
  · -- `v*² = 0`: `wᵀζ = 0` a.s., so `𝓔₀` holds a.s.
    have h0 : ∫ x, wzs Px w x ^ 2 ∂Px = 0 := by rw [hint, ← hVz]
    have hae := (integral_eq_zero_iff_of_nonneg (fun x => sq_nonneg _)
      (integrable_wzs_sq hL2 w)).mp h0
    have hrow : ∀ i : Fin n, ∀ᵐ X ∂(Measure.pi fun _ : Fin n => Px), wzs Px w (X i) ^ 2 = 0 := by
      intro i
      exact (measurePreserving_eval (fun _ : Fin n => Px) i).quasiMeasurePreserving.ae hae
    have hall : ∀ᵐ X ∂(Measure.pi fun _ : Fin n => Px), ∀ i, wzs Px w (X i) ^ 2 = 0 :=
      ae_all_iff.2 hrow
    have hnull : (Measure.pi fun _ : Fin n => Px) {X | ¬ E0x Px β X} = 0 := by
      refine measure_mono_null (fun X hX => ?_) (ae_iff.1 hall)
      intro hX'
      have h := hkey X hX
      rw [Finset.sum_eq_zero fun i _ => hX' i, ← hVz, mul_zero] at h
      exact lt_irrefl _ h
    rw [hnull]; exact bot_le

/-- **(P)** (BRIDGE Lemma BR (P)), sample level: under the hypotheses of `Edes_prob_sample` and
`s₀ ≤ q' = min q p`, `P(𝓔⁺_des(q)ᶜ) ≤ (4p+1) e^{−c₁ n/K⁴} + e^{−c₂ n/K⁴}` (outer measure). -/
theorem EdesPlus_prob_sample (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px)
    (hv : ∀ j, 0 < colVar Px j) {K : ℝ} (hK : 1 ≤ K) {q n : ℕ} (hq : 1 ≤ q) (hp : 1 ≤ p)
    (hn : 3 ≤ n) (hSG : SGq Px K (min q p))
    (hent : ((min q p : ℕ) : ℝ) * Real.log (Real.exp 1 * p / (min q p : ℕ)) ≤ c2 * n / K ^ 4)
    (β : Fin p → ℝ) (hβ : supSize β ≤ min q p) :
    (Measure.pi fun _ : Fin n => Px) {X | ¬ (EdesX Px q X ∧ E0x Px β X)} ≤
      ENNReal.ofReal ((4 * p + 1) * Real.exp (-(1 / 576 * n / K ^ 4))) +
        ENNReal.ofReal (Real.exp (-(c2 * n / K ^ 4))) := by
  have hsub : {X : Fin n → (Fin p → ℝ) | ¬ (EdesX Px q X ∧ E0x Px β X)} ⊆
      {X | ¬ EdesX Px q X} ∪ {X | ¬ E0x Px β X} := by
    intro X hX
    by_cases h : EdesX Px q X
    · exact Or.inr fun h' => hX ⟨h, h'⟩
    · exact Or.inl h
  have h1 := Edes_prob_sample hL2 hv hK hq hp hn hSG hent
  have h0 := E0_prob_sample hL2 hv hK hSG β hβ hn
  refine (measure_mono hsub).trans ((measure_union_le _ _).trans ((add_le_add h1 h0).trans ?_))
  have e : ENNReal.ofReal ((4 * p + 1) * Real.exp (-(1 / 576 * n / K ^ 4))) =
      ENNReal.ofReal (4 * p * Real.exp (-(1 / 576 * n / K ^ 4))) +
        ENNReal.ofReal (Real.exp (-(1 / 576 * n / K ^ 4))) := by
    rw [← ENNReal.ofReal_add (by positivity) (by positivity)]; congr 1; ring
  rw [e]
  apply le_of_eq
  ring

/-- **(P)** with the constant `5p` (BRIDGE Lemma BR (P), last inequality; `c₂ < c₁`, `4p + 2 ≤ 5p` for
`p ≥ 2`). -/
theorem EdesPlus_prob_sample5 (hL2 : ∀ j, MemLp (fun x : Fin p → ℝ => x j) 2 Px)
    (hv : ∀ j, 0 < colVar Px j) {K : ℝ} (hK : 1 ≤ K) {q n : ℕ} (hq : 1 ≤ q) (hp : 2 ≤ p)
    (hn : 3 ≤ n) (hSG : SGq Px K (min q p))
    (hent : ((min q p : ℕ) : ℝ) * Real.log (Real.exp 1 * p / (min q p : ℕ)) ≤ c2 * n / K ^ 4)
    (β : Fin p → ℝ) (hβ : supSize β ≤ min q p) :
    (Measure.pi fun _ : Fin n => Px) {X | ¬ (EdesX Px q X ∧ E0x Px β X)} ≤
      ENNReal.ofReal (5 * p * Real.exp (-(c2 * n / K ^ 4))) := by
  refine (EdesPlus_prob_sample hL2 hv hK hq (by omega) hn hSG hent β hβ).trans ?_
  rw [← ENNReal.ofReal_add (by positivity) (by positivity)]
  apply ENNReal.ofReal_le_ofReal
  have hp2 : (2 : ℝ) ≤ p := by exact_mod_cast hp
  have hK4 : 0 < K ^ 4 := by positivity
  have h : Real.exp (-(1 / 576 * n / K ^ 4)) ≤ Real.exp (-(c2 * n / K ^ 4)) := by
    apply Real.exp_le_exp.mpr
    unfold c2
    have : (1 / 100000 : ℝ) * n / K ^ 4 ≤ 1 / 576 * n / K ^ 4 := by
      apply div_le_div_of_nonneg_right _ hK4.le
      have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      nlinarith
    linarith
  have h0 : 0 < Real.exp (-(c2 * n / K ^ 4)) := Real.exp_pos _
  have : (4 * (p : ℝ) + 1) * Real.exp (-(1 / 576 * n / K ^ 4)) ≤
      (4 * p + 1) * Real.exp (-(c2 * n / K ^ 4)) :=
    mul_le_mul_of_nonneg_left h (by positivity)
  nlinarith

end Prob

/-! ## The `TruthSeq` level: `𝓔⁺_des(q)` and its probability under the data law -/

section Truth

/-- `v*² = Var(xᵀβ*)` for the truth at `n` (Mathlib's real `variance`; under `a:th-subg` it is finite and
equals the extended-real `evariance` of `BoundedSNR`). -/
def sigVar (tr : TruthSeq) (n : ℕ) : ℝ := variance (tr.signal n) (tr.Px n)

/-- **The design event of PROOF.md v1.1, `𝓔⁺_des(q) = 𝓔₁ ∩ 𝓔₂(q) ∩ 𝓔₀`** for the truth `tr` at `n`. -/
def EdesPlus (tr : TruthSeq) (q n : ℕ) (D : Data n (tr.p n)) : Prop :=
  Edes (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q D ∧ E0 (tr.β n) (sigVar tr n) D

/-- **(P), data level**: `𝓔⁺_des(q)ᶜ` has small (outer) probability under the data law. -/
theorem EdesPlus_prob_data (tr : TruthSeq) (n q : ℕ) (bound : ℝ≥0∞)
    (h : (Measure.pi fun _ : Fin n => tr.Px n)
      {X | ¬ (EdesX (tr.Px n) q X ∧ E0x (tr.Px n) (tr.β n) X)} ≤ bound) :
    tr.iidLaw n {D | ¬ EdesPlus tr q n D} ≤ bound := by
  have h1 : {D : Data n (tr.p n) | ¬ EdesPlus tr q n D} =
      (fun (D : Data n (tr.p n)) i => (D i).1) ⁻¹'
        {X | ¬ (EdesX (tr.Px n) q X ∧ E0x (tr.Px n) (tr.β n) X)} := rfl
  rw [h1]
  refine (Measure.le_map_apply (tr.measurable_proj n).aemeasurable _).trans ?_
  rw [tr.iidLaw_map_proj n]
  exact h

/-- Under `a:th-subg`'s first sentence (`x_j ∈ L²`), `BoundedSNR` gives `v*² ≤ κ̄ σ*²` (real form). -/
lemma sigVar_le {tr : TruthSeq} {κbar : ℝ} (hSNR : BoundedSNR tr κbar) (n : ℕ)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hκσ : 0 ≤ κbar * tr.σ n ^ 2) :
    sigVar tr n ≤ κbar * tr.σ n ^ 2 := by
  have hmem : MemLp (tr.signal n) 2 (tr.Px n) := by
    have : tr.signal n = fun x => ∑ j, x j * tr.β n j := rfl
    rw [this]
    exact memLp_finsetSum _ fun j _ => (hL2 j).mul_const _
  have h := hSNR.var_le n
  rw [← hmem.ofReal_variance_eq] at h
  exact (ENNReal.ofReal_le_ofReal_iff hκσ).1 h

end Truth

/-! ## (L4) L-DES v1.1 at `q = q_n(M)`: the conclusions on `𝓔⁺_des` and the per-`n` / `TruthSeq` forms -/

section Corollary

variable {tr : TruthSeq} {L : ℝ}

/-- `s₀ ≤ q_n(M)` for `M ≥ 1`, `n ≥ 3` (BRIDGE §2.3 (1), PROOF.md v1.1 Step 4): `s₀ ≤ p`, and
`s₀ ≤ s < C_q ≤ C_q M log n`. -/
lemma card_le_qwin (n p s s₀ : ℕ) {A M : ℝ} (hA : 0 ≤ A) (hM : 1 ≤ M) (hn : 3 ≤ n) (hs₀ : s₀ ≤ s)
    (hs₀p : s₀ ≤ p) : s₀ ≤ qwin n p s A M := by
  refine le_min hs₀p ?_
  have hlog := log_ge_one hn
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hlog2' : Real.log 2 < 1 := by
    have := Real.log_two_lt_d9; linarith
  have hC : (s : ℝ) < Cq s A := by
    unfold Cq
    rw [lt_div_iff₀ hlog2]
    have : (0 : ℝ) ≤ s := Nat.cast_nonneg s
    nlinarith
  have hC0 : 0 ≤ Cq s A := le_trans (Nat.cast_nonneg s) hC.le
  have h1 : Cq s A ≤ Cq s A * M * Real.log n := by
    have : 1 ≤ M * Real.log n := by nlinarith
    calc Cq s A = Cq s A * 1 := (mul_one _).symm
      _ ≤ Cq s A * (M * Real.log n) := mul_le_mul_of_nonneg_left this hC0
      _ = _ := by ring
  have h2 : (s₀ : ℝ) ≤ Cq s A * M * Real.log n :=
    ((Nat.cast_le.2 hs₀).trans hC.le).trans h1
  exact Nat.cast_le.1 (h2.trans (Nat.le_ceil _))

/-- **L-DES v1.1 §3 (i)–(iii), (iv)′, (v) on `𝓔⁺_des(q)`**, in the form `PROOF.md` v1.1 Step 4 uses them,
for the truth `tr` at sample size `n`, window `q = q_n(M)`, `g₀ = c_ψ/8`, `c_D = g₀/(1+g₀)`,
`M_E = 2κ̄`, `M_C = M_E/g₀ = 16κ̄/c_ψ`. -/
def DesConclusions (tr : TruthSeq) (s : ℕ) (A cψ κbar M : ℝ) (n : ℕ) (D : Data n (tr.p n)) : Prop :=
  -- (i) `E₁`, all columns retained, `supp θ* = supp β*`
  (D ∈ E1D (tr.Px n) n ∧ retained D = Finset.univ ∧ pret D = tr.p n ∧ 2 ≤ pret D ∧
    ∀ j, dcol D j * tr.β n j ≠ 0 ↔ tr.β n j ≠ 0) ∧
  -- (ii) `E₂(q)`
  E2 (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) (qwin n (tr.p n) s A M) D ∧
  -- (iii) `(F_w; c_ψ/8)` through `q`, i.e. `λ_min(G_T) ≥ c_ψ/8` for `1 ≤ |T| ≤ q`
  FW (Xmat D) (qwin n (tr.p n) s A M) (cψ / 8) ∧
  -- (iv)′ (E; M_E), (C; M_C) in units of `σ*²` (BRIDGE Lemma BR (E), (C)). The last line is the right-hand half
  -- of remark 5, `(‖μ‖² + ‖θ*‖²)/n ≤ (M_E + M_C) σ*²`; the variational half `L_{S₀} ≤ (‖μ‖² + ‖θ*‖²)/n` is not
  -- recorded (not used downstream: `dist1_good` takes (E) and (C) directly)
  ((∑ i, muVec D (tr.β n) i ^ 2 ≤ 2 * ((n : ℝ) - 1) * (κbar * tr.σ n ^ 2)) ∧
    (∑ i, muVec D (tr.β n) i ^ 2 ≤ n * (2 * κbar) * tr.σ n ^ 2) ∧
    (∑ j, thetaVec D (tr.β n) j ^ 2 ≤ (∑ i, muVec D (tr.β n) i ^ 2) / (cψ / 8)) ∧
    (∑ j, thetaVec D (tr.β n) j ^ 2 ≤ n * (16 * κbar / cψ) * tr.σ n ^ 2) ∧
    ((∑ i, muVec D (tr.β n) i ^ 2 + ∑ j, thetaVec D (tr.β n) j ^ 2) / n ≤
      (2 * κbar + 16 * κbar / cψ) * tr.σ n ^ 2)) ∧
  -- (v) (DG), (ND), (W)
  (∀ {S J : Finset (Fin (tr.p n))}, Disjoint S J → (S ∪ J).card ≤ qwin n (tr.p n) s A M →
    (cD (cψ / 8) * ((n : ℝ) + 1)) ^ J.card ≤
      Dfac n (colSub (Xmat D) (S ∪ J)) / Dfac n (colSub (Xmat D) S)) ∧
  (∀ (S₀ : Finset (Fin (tr.p n))) (mm : ℕ), min (mm + S₀.card) (tr.p n) ≤ qwin n (tr.p n) s A M →
    NDAvg n (Xmat D) S₀ (cD (cψ / 8)) mm) ∧
  (∀ (K : ℕ) (S₀ : Finset (Fin (tr.p n))) (t : ℝ), S₀.card ≤ s → t ≤ M * Real.log n →
    NDAvg n (Xmat D) S₀ (cD (cψ / 8)) (mcut n (tr.p n) S₀.card K t))

/-- **(L4) L-DES v1.1 at `q = q_n(M)`, one sample size `n`** (`PROOF.md` v1.1 Step 4; the per-`n` core of
`ldes_truth`). Everything is at the single `n`: the sub-Gaussian mgf bound `h1` and the no-near-collinearity
bound `h2` are the bodies of `SubGaussian.mgf_le`, `NoNearCollinearity.lmin_ge` at `(c, n)`, `c = C_q M + 1`;
`hL2`, `hvar` are the first sentence of `a:th-subg`. For `n ≥ n_B(s,A,L)` with `M ≤ √n/log n`:
`P_n(𝓔⁺_des(q_n(M))ᶜ) ≤ 5 p e^{−c₂ n/L⁴}`, and on `𝓔⁺_des(q_n(M))`, `DesConclusions` holds. -/
theorem ldes_window {P : ∀ n, Measure (Data n (tr.p n))} {L cψ A κbar M : ℝ} {s : ℕ}
    (hL : 1 ≤ L) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 ≤ κbar) (hM : 1 ≤ M)
    (hGL : GaussianLinearModel tr P) (hDim : Dimension tr A) (hSp : Sparsity tr s)
    (hSNR : BoundedSNR tr κbar) (n : ℕ)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (hvar : ∀ j, 0 < tr.var n j)
    (h1 : ∀ (t : ℝ) (w : Fin (tr.p n) → ℝ), (#{j | w j ≠ 0} : ℝ) ≤ (Cq s A * M + 1) * Real.log n →
      ∫⁻ x, ENNReal.ofReal (Real.exp (t * tr.wz n w x)) ∂(tr.Px n)
        ≤ ENNReal.ofReal (Real.exp (L ^ 2 * t ^ 2 * variance (tr.wz n w) (tr.Px n) / 2)))
    (h2 : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → (T.card : ℝ) ≤ (Cq s A * M + 1) * Real.log n →
      cψ ≤ n * lambdaMin (corrMat tr n T))
    (hnB : nB s A L ≤ n) (hMn : M ≤ Real.sqrt n / Real.log n) :
    P n {D | ¬ EdesPlus tr (qwin n (tr.p n) s A M) n D} ≤
          ENNReal.ofReal (5 * (tr.p n : ℝ) * Real.exp (-(c2 * n / L ^ 4))) ∧
      ∀ D : Data n (tr.p n), EdesPlus tr (qwin n (tr.p n) s A M) n D →
        DesConclusions tr s A cψ κbar M n D := by
  classical
  have hL0 : 0 < L := by linarith
  obtain ⟨hnB3, hnBc⟩ := nB_spec s hA hL0
  have hn3 : 3 ≤ n := hnB3.trans hnB
  obtain ⟨hp2, hpA⟩ := hDim.bounds n (by omega)
  set q := qwin n (tr.p n) s A M with hq
  have hq1 : 1 ≤ q := qwin_one_le n (tr.p n) s (by linarith) hM (by omega) (by omega)
  have hqp : q ≤ tr.p n := min_le_left _ _
  have hminq : min q (tr.p n) = q := min_eq_left hqp
  have hqlog : (q : ℝ) ≤ (Cq s A * M + 1) * Real.log n := qwin_le_log n (tr.p n) s (by linarith) hM hn3
  have hv : ∀ j, 0 < colVar (tr.Px n) j := hvar
  have hSGq : SGq (tr.Px n) L q := SGq_of_mgf n hL2 h1 hqlog
  have hent : ((min q (tr.p n) : ℕ) : ℝ) * Real.log (Real.exp 1 * (tr.p n : ℕ) / (min q (tr.p n) : ℕ)) ≤
      c2 * n / L ^ 4 := by
    rw [hminq]; exact window_entropy_le n (tr.p n) s hA hL0 hM hnB hp2 hpA hMn
  -- `s₀ ≤ q_n(M)` (BRIDGE §2.3 (1))
  have hsupp : (Finset.univ.filter fun j => tr.β n j ≠ 0).card ≤ s := by
    have := hSp.card_S0_le n
    simpa [TruthSeq.S0] using this
  have hβq : supSize (tr.β n) ≤ q := by
    have hs0p : supSize (tr.β n) ≤ tr.p n := by
      unfold supSize
      exact (Finset.card_le_univ _).trans (by simp)
    exact card_le_qwin n (tr.p n) s _ (by linarith) hM hn3 (by unfold supSize; exact hsupp) hs0p
  have hPs := EdesPlus_prob_sample5 hL2 hv hL hq1 hp2 hn3 (by rw [hminq]; exact hSGq) hent (tr.β n)
    (by rw [hminq]; exact hβq)
  refine ⟨?_, fun D hE => ?_⟩
  · rw [hGL.law n]
    exact EdesPlus_prob_data tr n _ _ hPs
  · -- deterministic consequences
    obtain ⟨hE, hE0⟩ := hE
    have hσ : ∀ j, 0 < tr.sd n j := fun j => Real.sqrt_pos.2 (hvar j)
    have hΓ : (Matrix.of (tr.corr n)).IsHermitian := by
      have := (Gam_posSemidef (Px := tr.Px n) hL2).isHermitian
      rwa [Gam_eq] at this
    have hA5 : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → T.card ≤ q →
        cψ / n ≤ lambdaMin ((Matrix.of (tr.corr n)).submatrix (Subtype.val : T → Fin (tr.p n)) Subtype.val) := by
      intro T hT hTq
      have hcard : (T.card : ℝ) ≤ (Cq s A * M + 1) * Real.log n :=
        (Nat.cast_le.mpr hTq).trans hqlog
      have := h2 T hT hcard
      have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
      rw [div_le_iff₀ hn0]
      have e : corrMat tr n T = (Matrix.of (tr.corr n)).submatrix (Subtype.val : T → Fin (tr.p n)) Subtype.val := rfl
      rw [e] at this
      linarith
    have hn1' : 1 ≤ n := by omega
    have hn2'' : 2 ≤ n := by omega
    have hE1 : E1 (fun j => Real.sqrt (colVar (tr.Px n) j)) D := hE.1
    have hD : D ∈ E1D (tr.Px n) n := mem_E1D_of_E1 hv hE1
    have hFW : FW (Xmat D) q (cψ / 8) := FW_of_Edes (tr.mean n) (tr.sd n) _ q D hn1' hcψ hσ hΓ hE hA5
    -- (iv)′: (E) and (C)
    have hκσ : 0 ≤ κbar * tr.σ n ^ 2 := by positivity
    obtain ⟨hE1', hE2'⟩ := BR_E hn1' hκ hE0 (sigVar_le hSNR n hL2 hκσ)
    have hg : 0 < cψ / 8 := by positivity
    have hC := BR_C_floor (tr.Px n) hD hFW (tr.β n) hβq
    have hC1 : ∑ j, thetaVec D (tr.β n) j ^ 2 ≤ (∑ i, muVec D (tr.β n) i ^ 2) / (cψ / 8) := by
      rw [le_div_iff₀ hg, mul_comm]; exact hC
    have hnR : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
    have hC2 : ∑ j, thetaVec D (tr.β n) j ^ 2 ≤ n * (16 * κbar / cψ) * tr.σ n ^ 2 := by
      refine hC1.trans ?_
      rw [div_le_iff₀ hg]
      calc ∑ i, muVec D (tr.β n) i ^ 2 ≤ n * (2 * κbar) * tr.σ n ^ 2 := hE2'
        _ = n * (16 * κbar / cψ) * tr.σ n ^ 2 * (cψ / 8) := by field_simp; ring
    refine ⟨⟨hD, B1b_retained _ hD, B1b_pret _ hD, B1b_Dn _ (by omega) hD,
      B1b_theta_ne_zero_iff _ hD _⟩, hE.2, hFW, ⟨hE1', hE2', hC1, hC2, ?_⟩, ?_, ?_, ?_⟩
    · rw [div_le_iff₀ hnR]
      nlinarith
    · intro S J hd hSJ
      exact DG_of_Edes (tr.mean n) (tr.sd n) _ q D hn1' hcψ hσ hΓ hE hA5 hd hSJ
    · intro S₀ mm hm
      exact ND_of_Edes (tr.mean n) (tr.sd n) _ q D hn1' hcψ hσ hΓ hE hA5 S₀ mm hm
    · intro K S₀ t hS₀ ht
      exact W_of_Edes (tr.mean n) (tr.sd n) _ D s K hn1' hn2'' hcψ hσ hΓ hA hM hp2 hpA hE hA5
        S₀ hS₀ ht

/-- **(L4) L-DES v1.1 at `q = q_n(M)` for a `TruthSeq`** (`PROOF.md` v1.1 Step 4). Under `SubGaussian tr L`
(`L ≥ 1`), `Dimension tr A`, `NoNearCollinearity tr cψ`, `Sparsity`, `BoundedSNR` and `GaussianLinearModel`,
for a fixed `M ≥ 1` there is `n₀ ≥ 3` (the maximum of `n_B(s,A,L)` and the `n_c` of `a:th-subg`, `a:th-nec` at
`c = C_q M + 1`) such that for every `n ≥ n₀` with `M ≤ √n/log n`: `P_n(𝓔⁺_des(q_n(M))ᶜ) ≤ 5 p e^{−c₂ n/L⁴}`
(outer measure), and on `𝓔⁺_des(q_n(M))`, `DesConclusions` (L-DES v1.1 §3 (i)–(iii), (iv)′, (v)) holds. -/
theorem ldes_truth {P : ∀ n, Measure (Data n (tr.p n))} {L cψ A κbar M : ℝ} {s : ℕ}
    (hL : 1 ≤ L) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 ≤ κbar) (hM : 1 ≤ M)
    (hGL : GaussianLinearModel tr P) (hSG : SubGaussian tr L) (hDim : Dimension tr A)
    (hNC : NoNearCollinearity tr cψ) (hSp : Sparsity tr s) (hSNR : BoundedSNR tr κbar) :
    ∃ n₀ : ℕ, 3 ≤ n₀ ∧ ∀ n : ℕ, n₀ ≤ n → M ≤ Real.sqrt n / Real.log n →
      P n {D | ¬ EdesPlus tr (qwin n (tr.p n) s A M) n D} ≤
          ENNReal.ofReal (5 * (tr.p n : ℝ) * Real.exp (-(c2 * n / L ^ 4))) ∧
      ∀ D : Data n (tr.p n), EdesPlus tr (qwin n (tr.p n) s A M) n D →
        DesConclusions tr s A cψ κbar M n D := by
  have hL0 : 0 < L := by linarith
  have hC := Cq_pos s (by linarith : 0 ≤ A)
  obtain ⟨nc1, h1⟩ := hSG.mgf_le (Cq s A * M + 1) (by positivity)
  obtain ⟨nc2, h2⟩ := hNC.lmin_ge (Cq s A * M + 1) (by positivity)
  obtain ⟨hnB3, hnBc⟩ := nB_spec s hA hL0
  refine ⟨max (nB s A L) (max nc1 nc2), hnB3.trans (le_max_left _ _), fun n hn hMn => ?_⟩
  exact ldes_window hL hA hcψ hκ hM hGL hDim hSp hSNR n (fun j => hSG.memLp_two n j)
    (fun j => hSG.var_pos n j) (h1 n ((le_max_left _ _).trans ((le_max_right _ _).trans hn)))
    (h2 n ((le_max_right _ _).trans ((le_max_right _ _).trans hn))) (le_max_left _ _ |>.trans hn) hMn

end Corollary

end SmcBvs
