import SmcBvs.Design.LDes
import SmcBvs.Cor2G.GenericProb
import SmcBvs.ThmM.LimitsF2
import SmcBvs.LinAlg.LambdaMinEig

/-!
# Theorem 5, Lemma `A7:design` (design on fixed windows)

Manuscript: `appendix/A7_thm5.tex`, Lemma `A7:design` (l.379–436), with facts (E1), (E3) (l.353–377).

Setting: i.i.d. rows (`P n = tr.iidLaw n`), A2 (`Sparsity tr s`), A3 (`Dimension tr A`), A4 used for single
predictors only (`SubGaussian tr L` at `w = e_j`, onset `n₁` at `c = 1`), and the population floor `φ²` on the
windows `S₀ ∪ J`, `|J| ≤ w`, for a fixed `w`. No A5, A6 or A7′(b).

With `ε_n := C_D L² √(log(p n)/n)` (`epsD`, `C_D = 528` absolute), the event `𝓔_n` (`designEvent`) of
(i) `|ŝ_j²/Var(x_j) − 1| ≤ ε_n` for all `j`, (ii) every sample correlation within `ε_n` of the population one,
(iii) `λ_min(R̂_T) ≥ φ² − (s + w) ε_n` on every window `T = S₀ ∪ J`,
has `P(𝓔_nᶜ) ≤ 4/n` for `n ≥ n_D` (`design_fixed_windows`).

Proof (paper Steps 1–5):
* Step 1: `SGq_of_mgf`, `SGq.single` (A4 at `w = e_j`).
Helpers (Steps 2–5) are in `SmcBvs.T5.DesignAux`.
* Steps 2–3: Bernstein bound for the centred product `ζ_j ζ_k − ρ_jk` from the single-coordinate mgf bounds only
  (`subg_prod_mean_tail`; the sub-exponential step is derived from the mgf, as in `Cor2G.subg_sq_mean_tail`,
  instead of quoting Vershynin 2.5.2/2.7.7/2.8.3), Chernoff for the means (`Cor2G.subg_mean_tail`), union bounds.
* Step 4: the deterministic algebra `sampleCovX_eq`, `cstd_near`, `corr_near`.
* Step 5: the row-sum bound (E3) (`quad_rowsum`) and the Rayleigh characterisation `le_lambdaMin_iff`.
Downstream consequences: `tendsto_epsD`, `designEvent_ratio`, `designEvent_retained`, `designEvent_pret`,
`designEvent_gram_floor`, `designEvent_gram_floor_sub` (interlacing (E1)), `measurableSet_designEvent`.
-/

set_option linter.unusedSectionVars false
noncomputable section
open MeasureTheory ProbabilityTheory Finset Matrix Filter
open scoped ENNReal Topology

namespace SmcBvs.T5

/-! ## 0. Rate, constant, event -/

/-- `log(p n)` (the paper's `log(pn)`). -/
def logPN (tr : TruthSeq) (n : ℕ) : ℝ := Real.log ((tr.p n : ℝ) * n)

/-- `√(log(p n)/n)`. -/
def rateD (tr : TruthSeq) (n : ℕ) : ℝ := Real.sqrt (logPN tr n / n)

/-- The absolute constant `C_D`. -/
def CD : ℝ := 528

/-- `ε_n = C_D L² √(log(p n)/n)`. -/
def epsD (tr : TruthSeq) (L : ℝ) (n : ℕ) : ℝ := CD * L ^ 2 * rateD tr n

/-- The event `𝓔_n` of Lemma `A7:design` (i)–(iii), at level `ε`, window size `w`, sparsity `s`, floor `φ²`.
(iii) is stated for the sample correlation matrix `R̂_T = G_T/(n−1)` (`designEvent_gram_floor`). -/
def designEvent (tr : TruthSeq) (φ : ℝ) (s w : ℕ) (ε : ℝ) (n : ℕ) : Set (Data n (tr.p n)) :=
  {D | (∀ j, |dcol D j ^ 2 / tr.var n j - 1| ≤ ε) ∧
    (∀ j k, |ThmM.sampleCorrX D j k - tr.corr n j k| ≤ ε) ∧
    ∀ J : Finset (Fin (tr.p n)), Disjoint J (tr.S0 n) → J.card ≤ w →
      φ ^ 2 - ((s : ℝ) + w) * ε ≤
        lambdaMin ((ThmM.sampleCorrX D).submatrix
          (Subtype.val : (↥(tr.S0 n ∪ J)) → Fin (tr.p n)) Subtype.val)}

/-- The event of items (i) and (ii) of `A7:design` (no window condition). -/
def designEventMoments (tr : TruthSeq) (ε : ℝ) (n : ℕ) : Set (Data n (tr.p n)) :=
  {D | (∀ j, |dcol D j ^ 2 / tr.var n j - 1| ≤ ε) ∧
    (∀ j k, |ThmM.sampleCorrX D j k - tr.corr n j k| ≤ ε)}

/-! Helpers live in `SmcBvs.T5.DesignAux` (names chosen freely; kept out of `SmcBvs.T5`). -/

namespace DesignAux

/-! ## 1. Bernstein bound for a centred product (Steps 2–3) -/

/-- `e^{(a+b)/2} ≤ (e^a + e^b)/2`. -/
lemma exp_half_add_le (a b : ℝ) : Real.exp ((a + b) / 2) ≤ (Real.exp a + Real.exp b) / 2 := by
  have ha : Real.exp a = Real.exp (a / 2) * Real.exp (a / 2) := by
    rw [← Real.exp_add]; ring_nf
  have hb : Real.exp b = Real.exp (b / 2) * Real.exp (b / 2) := by
    rw [← Real.exp_add]; ring_nf
  rw [show (a + b) / 2 = a / 2 + b / 2 by ring, Real.exp_add, ha, hb]
  nlinarith [sq_nonneg (Real.exp (a / 2) - Real.exp (b / 2))]

/-- Pointwise bound: for `|λ| ≤ 1/(320 c⁴)`, `B ≥ 0`, `|A| ≤ B + 1`: `A² e^{|λA|} ≤ 204 c⁴ e^{B/(4c²)}`. -/
lemma prod_pointwise {c : ℝ} (hc : 1 ≤ c) {lam : ℝ} (hl : |lam| ≤ 1 / (320 * c ^ 4)) {A B : ℝ}
    (hB : 0 ≤ B) (hAB : |A| ≤ B + 1) :
    A ^ 2 * Real.exp (|lam * A|) ≤ 204 * c ^ 4 * Real.exp (B / (4 * c ^ 2)) := by
  have hc0 : 0 < c := by linarith
  have hc2 : 1 ≤ c ^ 2 := one_le_pow₀ hc
  have hB1 : 0 ≤ B + 1 := by linarith
  have h := Cor2G.gp_sq_pointwise hc hl (A := B + 2) (by linarith)
  rw [show B + 2 - 1 = B + 1 by ring] at h
  have hA2 : A ^ 2 ≤ (B + 1) ^ 2 := by
    rw [← sq_abs A]; exact pow_le_pow_left₀ (abs_nonneg A) hAB 2
  have hexpA : Real.exp (|lam * A|) ≤ Real.exp (|lam * (B + 1)|) := by
    apply Real.exp_le_exp.2
    rw [abs_mul, abs_mul, abs_of_nonneg hB1]
    exact mul_le_mul_of_nonneg_left hAB (abs_nonneg lam)
  have hhalf : Real.exp (1 / 2) ≤ 2 := by
    have h1 := Real.exp_one_lt_d9
    have h2 : Real.exp (1 / 2) * Real.exp (1 / 2) = Real.exp 1 := by
      rw [← Real.exp_add]; norm_num
    nlinarith [Real.exp_pos (1 / 2)]
  have hsplit : Real.exp ((B + 2) / (4 * c ^ 2)) ≤ 2 * Real.exp (B / (4 * c ^ 2)) := by
    rw [show (B + 2) / (4 * c ^ 2) = B / (4 * c ^ 2) + 2 / (4 * c ^ 2) by ring, Real.exp_add]
    have h3 : Real.exp (2 / (4 * c ^ 2)) ≤ 2 := by
      refine le_trans (Real.exp_le_exp.2 ?_) hhalf
      rw [div_le_iff₀ (by positivity)]; nlinarith
    nlinarith [Real.exp_pos (B / (4 * c ^ 2))]
  calc A ^ 2 * Real.exp (|lam * A|) ≤ (B + 1) ^ 2 * Real.exp (|lam * (B + 1)|) :=
        mul_le_mul hA2 hexpA (Real.exp_pos _).le (sq_nonneg _)
    _ ≤ 102 * c ^ 4 * Real.exp ((B + 2) / (4 * c ^ 2)) := h
    _ ≤ 102 * c ^ 4 * (2 * Real.exp (B / (4 * c ^ 2))) := by gcongr
    _ = 204 * c ^ 4 * Real.exp (B / (4 * c ^ 2)) := by ring

/-- **Steps 2–3 (Bernstein for a product).** If `X`, `Y` have unit second moments and the single-coordinate
mgf bound `E e^{tX} ≤ e^{c²t²/2}`, `E e^{tY} ≤ e^{c²t²/2}` (no assumption on the pair), then for `0 < τ ≤ 1`:
`P{|n⁻¹ ∑ (X_i Y_i − E XY)| ≥ τ} ≤ 2 exp(−n τ²/(1224 c⁴))`. -/
theorem subg_prod_mean_tail {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
    {X Y : Ω → ℝ} (hX : Measurable X) (hY : Measurable Y) {c : ℝ} (hc : 1 ≤ c)
    (h2X : ∫ x, X x ^ 2 ∂μ = 1) (h2Y : ∫ x, Y x ^ 2 ∂μ = 1)
    (hmX : ∀ t : ℝ, ∫⁻ x, ENNReal.ofReal (Real.exp (t * X x)) ∂μ ≤
      ENNReal.ofReal (Real.exp (c ^ 2 * t ^ 2 / 2)))
    (hmY : ∀ t : ℝ, ∫⁻ x, ENNReal.ofReal (Real.exp (t * Y x)) ∂μ ≤
      ENNReal.ofReal (Real.exp (c ^ 2 * t ^ 2 / 2)))
    {n : ℕ} (hn : 1 ≤ n) {τ : ℝ} (hτ0 : 0 < τ) (hτ1 : τ ≤ 1) :
    Measure.pi (fun _ : Fin n => μ)
        {ω | τ ≤ |(n : ℝ)⁻¹ * ∑ i : Fin n, (X (ω i) * Y (ω i) - ∫ x, X x * Y x ∂μ)|} ≤
      ENNReal.ofReal (2 * Real.exp (-(n * τ ^ 2 / (1224 * c ^ 4)))) := by
  have hc0 : 0 < c := by linarith
  have hc4 : 1 ≤ c ^ 4 := one_le_pow₀ hc
  have hc2p : 0 < c ^ 2 := by positivity
  have hc4p : 0 < c ^ 4 := by positivity
  -- `G_X = e^{X²/(4c²)}`, `G_Y = e^{Y²/(4c²)}` integrable with integrals `≤ √2`
  obtain ⟨hGX, hGXle⟩ := Cor2G.gp_integrable_of_lintegral_le (μ := μ)
    (f := fun x => Real.exp (X x ^ 2 / (4 * c ^ 2))) (by fun_prop) (fun _ => (Real.exp_pos _).le)
    (Real.sqrt_nonneg 2) (Cor2G.subg_sq_mgf_quarter hX hc hmX)
  obtain ⟨hGY, hGYle⟩ := Cor2G.gp_integrable_of_lintegral_le (μ := μ)
    (f := fun x => Real.exp (Y x ^ 2 / (4 * c ^ 2))) (by fun_prop) (fun _ => (Real.exp_pos _).le)
    (Real.sqrt_nonneg 2) (Cor2G.subg_sq_mgf_quarter hY hc hmY)
  have hsq2 : Real.sqrt 2 ≤ 3 / 2 := by
    rw [Real.sqrt_le_left (by norm_num)]; norm_num
  have hsqle : ∀ z : ℝ, z ^ 2 ≤ 4 * c ^ 2 * Real.exp (z ^ 2 / (4 * c ^ 2)) := by
    intro z
    have := Real.add_one_le_exp (z ^ 2 / (4 * c ^ 2))
    have e : z ^ 2 = 4 * c ^ 2 * (z ^ 2 / (4 * c ^ 2)) := by field_simp
    nlinarith [mul_le_mul_of_nonneg_left this (by positivity : (0 : ℝ) ≤ 4 * c ^ 2)]
  have hX2i : Integrable (fun x => X x ^ 2) μ := by
    refine Integrable.mono' (hGX.const_mul (4 * c ^ 2)) (by fun_prop) (ae_of_all _ fun x => ?_)
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
    exact hsqle (X x)
  have hY2i : Integrable (fun x => Y x ^ 2) μ := by
    refine Integrable.mono' (hGY.const_mul (4 * c ^ 2)) (by fun_prop) (ae_of_all _ fun x => ?_)
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
    exact hsqle (Y x)
  -- `G = e^{B/(4c²)}`, `B = (X² + Y²)/2`
  have hGpt : ∀ x, Real.exp (((X x ^ 2 + Y x ^ 2) / 2) / (4 * c ^ 2)) ≤
      (Real.exp (X x ^ 2 / (4 * c ^ 2)) + Real.exp (Y x ^ 2 / (4 * c ^ 2))) / 2 := by
    intro x
    have := exp_half_add_le (X x ^ 2 / (4 * c ^ 2)) (Y x ^ 2 / (4 * c ^ 2))
    rw [show ((X x ^ 2 + Y x ^ 2) / 2) / (4 * c ^ 2) =
      (X x ^ 2 / (4 * c ^ 2) + Y x ^ 2 / (4 * c ^ 2)) / 2 by ring]
    exact this
  have hGXY : Integrable (fun x => (Real.exp (X x ^ 2 / (4 * c ^ 2)) +
      Real.exp (Y x ^ 2 / (4 * c ^ 2))) / 2) μ := (hGX.add hGY).div_const 2
  have hGi : Integrable (fun x => Real.exp (((X x ^ 2 + Y x ^ 2) / 2) / (4 * c ^ 2))) μ := by
    refine Integrable.mono' hGXY (by fun_prop) (ae_of_all _ fun x => ?_)
    rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
    exact hGpt x
  have hGle : ∫ x, Real.exp (((X x ^ 2 + Y x ^ 2) / 2) / (4 * c ^ 2)) ∂μ ≤ 3 / 2 := by
    calc ∫ x, Real.exp (((X x ^ 2 + Y x ^ 2) / 2) / (4 * c ^ 2)) ∂μ
        ≤ ∫ x, (Real.exp (X x ^ 2 / (4 * c ^ 2)) + Real.exp (Y x ^ 2 / (4 * c ^ 2))) / 2 ∂μ :=
          integral_mono hGi hGXY hGpt
      _ = ((∫ x, Real.exp (X x ^ 2 / (4 * c ^ 2)) ∂μ) +
            ∫ x, Real.exp (Y x ^ 2 / (4 * c ^ 2)) ∂μ) / 2 := by
          rw [integral_div, integral_add hGX hGY]
      _ ≤ 3 / 2 := by linarith
  -- `XY` integrable, `|E XY| ≤ 1`
  have hXYpt : ∀ x, |X x * Y x| ≤ (X x ^ 2 + Y x ^ 2) / 2 := by
    intro x
    rw [abs_mul]
    nlinarith [sq_nonneg (|X x| - |Y x|), sq_abs (X x), sq_abs (Y x)]
  have hXYi : Integrable (fun x => X x * Y x) μ := by
    refine Integrable.mono' ((hX2i.add hY2i).div_const 2) (by fun_prop) (ae_of_all _ fun x => ?_)
    rw [Real.norm_eq_abs]
    exact hXYpt x
  have hB1 : ∫ x, (X x ^ 2 + Y x ^ 2) / 2 ∂μ = 1 := by
    rw [integral_div, integral_add hX2i hY2i, h2X, h2Y]; norm_num
  set ρ := ∫ x, X x * Y x ∂μ with hρ_def
  have hρ : |ρ| ≤ 1 := by
    rw [abs_le]
    constructor
    · have h1 : ∫ x, -((X x ^ 2 + Y x ^ 2) / 2) ∂μ ≤ ρ :=
        integral_mono ((hX2i.add hY2i).div_const 2).neg hXYi
          (fun x => neg_le_of_abs_le (hXYpt x))
      rw [integral_neg, hB1] at h1
      exact h1
    · have h1 : ρ ≤ ∫ x, (X x ^ 2 + Y x ^ 2) / 2 ∂μ :=
        integral_mono hXYi ((hX2i.add hY2i).div_const 2) (fun x => (le_abs_self _).trans (hXYpt x))
      rw [hB1] at h1
      exact h1
  have hYi : Integrable (fun x => X x * Y x - ρ) μ := hXYi.sub (integrable_const _)
  have hY0 : ∫ x, (X x * Y x - ρ) ∂μ = 0 := by
    rw [integral_sub hXYi (integrable_const _)]; simp [hρ_def]
  -- the mgf of `X Y − ρ` near `0`
  have hkey : ∀ lam : ℝ, |lam| ≤ 1 / (320 * c ^ 4) →
      Integrable (fun x => Real.exp (lam * (X x * Y x - ρ))) μ ∧
      ∫ x, Real.exp (lam * (X x * Y x - ρ)) ∂μ ≤ Real.exp (306 * c ^ 4 * lam ^ 2) := by
    intro lam hl
    have hpt : ∀ x, Real.exp (lam * (X x * Y x - ρ)) ≤
        1 + lam * (X x * Y x - ρ) + lam ^ 2 * (204 * c ^ 4) *
          Real.exp (((X x ^ 2 + Y x ^ 2) / 2) / (4 * c ^ 2)) := by
      intro x
      have h1 := Cor2G.gp_exp_le_quad (lam * (X x * Y x - ρ))
      have hAB : |X x * Y x - ρ| ≤ (X x ^ 2 + Y x ^ 2) / 2 + 1 :=
        (Cor2G.gp_abs_sub_le _ _).trans (add_le_add (hXYpt x) hρ)
      have h2 := prod_pointwise hc hl (by positivity : (0 : ℝ) ≤ (X x ^ 2 + Y x ^ 2) / 2) hAB
      have e : (lam * (X x * Y x - ρ)) ^ 2 * Real.exp |lam * (X x * Y x - ρ)| =
          lam ^ 2 * ((X x * Y x - ρ) ^ 2 * Real.exp |lam * (X x * Y x - ρ)|) := by ring
      have h3 : lam ^ 2 * ((X x * Y x - ρ) ^ 2 * Real.exp |lam * (X x * Y x - ρ)|) ≤
          lam ^ 2 * (204 * c ^ 4 * Real.exp (((X x ^ 2 + Y x ^ 2) / 2) / (4 * c ^ 2))) :=
        mul_le_mul_of_nonneg_left h2 (sq_nonneg _)
      nlinarith
    have hgi : Integrable (fun x => 1 + lam * (X x * Y x - ρ) + lam ^ 2 * (204 * c ^ 4) *
        Real.exp (((X x ^ 2 + Y x ^ 2) / 2) / (4 * c ^ 2))) μ :=
      ((integrable_const _).add (hYi.const_mul lam)).add (hGi.const_mul _)
    have hei : Integrable (fun x => Real.exp (lam * (X x * Y x - ρ))) μ := by
      refine Integrable.mono' hgi (by fun_prop) (ae_of_all _ fun x => ?_)
      rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
      exact hpt x
    refine ⟨hei, ?_⟩
    calc ∫ x, Real.exp (lam * (X x * Y x - ρ)) ∂μ
        ≤ ∫ x, (1 + lam * (X x * Y x - ρ) + lam ^ 2 * (204 * c ^ 4) *
            Real.exp (((X x ^ 2 + Y x ^ 2) / 2) / (4 * c ^ 2))) ∂μ :=
          integral_mono hei hgi hpt
      _ = 1 + lam * ∫ x, (X x * Y x - ρ) ∂μ + lam ^ 2 * (204 * c ^ 4) *
            ∫ x, Real.exp (((X x ^ 2 + Y x ^ 2) / 2) / (4 * c ^ 2)) ∂μ := by
          have hA : Integrable (fun x => (1 : ℝ) + lam * (X x * Y x - ρ)) μ :=
            (integrable_const _).add (hYi.const_mul lam)
          have hB : Integrable (fun x => lam ^ 2 * (204 * c ^ 4) *
              Real.exp (((X x ^ 2 + Y x ^ 2) / 2) / (4 * c ^ 2))) μ := hGi.const_mul _
          have hC : Integrable (fun x => lam * (X x * Y x - ρ)) μ := hYi.const_mul lam
          rw [integral_add hA hB, integral_add (integrable_const (1 : ℝ)) hC, integral_const_mul,
            integral_const_mul]
          simp
      _ ≤ 1 + 306 * c ^ 4 * lam ^ 2 := by
          rw [hY0, mul_zero, add_zero]
          have : lam ^ 2 * (204 * c ^ 4) *
              ∫ x, Real.exp (((X x ^ 2 + Y x ^ 2) / 2) / (4 * c ^ 2)) ∂μ ≤
              lam ^ 2 * (204 * c ^ 4) * (3 / 2) :=
            mul_le_mul_of_nonneg_left hGle (by positivity)
          nlinarith [sq_nonneg lam]
      _ ≤ Real.exp (306 * c ^ 4 * lam ^ 2) := by
          linarith [Real.add_one_le_exp (306 * c ^ 4 * lam ^ 2)]
  -- Chernoff at `s = τ/(612 c⁴)`
  set s := τ / (612 * c ^ 4) with hs_def
  have hs0 : 0 ≤ s := by positivity
  have hsl : |s| ≤ 1 / (320 * c ^ 4) := by
    rw [abs_of_nonneg hs0, hs_def, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  have hsl' : |-s| ≤ 1 / (320 * c ^ 4) := by rw [abs_neg]; exact hsl
  obtain ⟨hp, hKp⟩ := hkey s hsl
  obtain ⟨hm, hKm⟩ := hkey (-s) hsl'
  have e : ∀ x, -s * (X x * Y x - ρ) = s * -(X x * Y x - ρ) := fun x => by ring
  simp_rw [e, neg_sq] at hm hKm
  rw [Cor2G.gp_mean_set_eq hn τ (fun ω : Fin n → Ω => ∑ i : Fin n, (X (ω i) * Y (ω i) - ρ))]
  refine (Cor2G.pi_abs_sum_ge_le (Y := fun x => X x * Y x - ρ) hs0 hp hm hKp hKm n
    ((n : ℝ) * τ)).trans (ENNReal.ofReal_le_ofReal (le_of_eq ?_))
  rw [← Real.exp_nat_mul, ← Real.exp_add, hs_def]
  congr 2
  field_simp
  ring

/-! ## 2. Deterministic algebra (Step 4) -/

/-- The design part of a data set. -/
def dsgn {n p : ℕ} (D : Data n p) : Fin n → Fin p → ℝ := fun i => (D i).1

/-- `ζ̄_j = n⁻¹ ∑ᵢ ζ_{ij}`. -/
def zbar (tr : TruthSeq) (n : ℕ) (X : Fin n → Fin (tr.p n) → ℝ) (j : Fin (tr.p n)) : ℝ :=
  (n : ℝ)⁻¹ * ∑ i, tr.zeta n j (X i)

/-- `m_{jk} = n⁻¹ ∑ᵢ ζ_{ij} ζ_{ik}`. -/
def mprod (tr : TruthSeq) (n : ℕ) (X : Fin n → Fin (tr.p n) → ℝ) (j k : Fin (tr.p n)) : ℝ :=
  (n : ℝ)⁻¹ * ∑ i, tr.zeta n j (X i) * tr.zeta n k (X i)

/-- `c_{jk} = n/(n−1) (m_{jk} − ζ̄_j ζ̄_k)`, the sample covariance of the standardised columns. -/
def cstd (tr : TruthSeq) (n : ℕ) (X : Fin n → Fin (tr.p n) → ℝ) (j k : Fin (tr.p n)) : ℝ :=
  (n : ℝ) / ((n : ℝ) - 1) * (mprod tr n X j k - zbar tr n X j * zbar tr n X k)

/-- The sample covariance of the raw columns is `sd_j sd_k c_{jk}` (affine equivariance). -/
lemma sampleCovX_eq (tr : TruthSeq) {n : ℕ} (hn : 2 ≤ n) (D : Data n (tr.p n)) {j k : Fin (tr.p n)}
    (hj : 0 < tr.var n j) (hk : 0 < tr.var n k) :
    ThmM.sampleCovX D j k = tr.sd n j * tr.sd n k * cstd tr n (dsgn D) j k := by
  have hn0 : (n : ℝ) ≠ 0 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  have hsd : ∀ l : Fin (tr.p n), 0 < tr.var n l → tr.sd n l ≠ 0 := fun l hl =>
    (Real.sqrt_pos.2 hl).ne'
  -- `x_{il} − x̄_l = sd_l (ζ_{il} − ζ̄_l)`
  have hc : ∀ l : Fin (tr.p n), 0 < tr.var n l → ∀ i : Fin n,
      xcol D l i - xbar D l = tr.sd n l * (tr.zeta n l (D i).1 - zbar tr n (dsgn D) l) := by
    intro l hl i
    have hx : ∀ i : Fin n, xcol D l i = tr.mean n l + tr.sd n l * tr.zeta n l (D i).1 := by
      intro i
      simp only [xcol, TruthSeq.zeta]
      field_simp [hsd l hl]
      ring
    have hxbar : xbar D l = tr.mean n l + tr.sd n l * zbar tr n (dsgn D) l := by
      simp only [xbar, smean, zbar, dsgn]
      rw [Finset.sum_congr rfl fun i _ => hx i, Finset.sum_add_distrib, ← Finset.mul_sum,
        Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      field_simp
    rw [hx i, hxbar]; ring
  simp only [ThmM.sampleCovX, Matrix.of_apply]
  rw [Finset.sum_congr rfl fun i _ => by rw [hc j hj i, hc k hk i]]
  have hsum : ∀ l : Fin (tr.p n), ∑ i : Fin n, tr.zeta n l (D i).1 = (n : ℝ) * zbar tr n (dsgn D) l := by
    intro l; simp only [zbar, dsgn]; field_simp
  have e : ∀ i : Fin n, tr.sd n j * (tr.zeta n j (D i).1 - zbar tr n (dsgn D) j) *
        (tr.sd n k * (tr.zeta n k (D i).1 - zbar tr n (dsgn D) k)) =
      tr.sd n j * tr.sd n k * (tr.zeta n j (D i).1 * tr.zeta n k (D i).1) -
        tr.sd n j * tr.sd n k * zbar tr n (dsgn D) k * tr.zeta n j (D i).1 -
        tr.sd n j * tr.sd n k * zbar tr n (dsgn D) j * tr.zeta n k (D i).1 +
        tr.sd n j * tr.sd n k * zbar tr n (dsgn D) j * zbar tr n (dsgn D) k := fun i => by ring
  rw [Finset.sum_congr rfl fun i _ => e i]
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [hsum j, hsum k]
  simp only [cstd, mprod, dsgn]
  have hn1 : (n : ℝ) - 1 ≠ 0 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  field_simp
  ring

/-- `ŝ_j²/Var(x_j) = c_{jj}`. -/
lemma ratio_eq_cstd (tr : TruthSeq) {n : ℕ} (hn : 2 ≤ n) (D : Data n (tr.p n)) {j : Fin (tr.p n)}
    (hj : 0 < tr.var n j) : dcol D j ^ 2 / tr.var n j = cstd tr n (dsgn D) j j := by
  rw [ThmM.dcol_sq_eq (by omega) D j, sampleCovX_eq tr hn D hj hj]
  have : tr.sd n j * tr.sd n j = tr.var n j := Real.mul_self_sqrt hj.le
  rw [this]
  field_simp

/-- `r̂_{jk} = c_{jk}/√(c_{jj} c_{kk})`. -/
lemma sampleCorrX_eq_cstd (tr : TruthSeq) {n : ℕ} (hn : 2 ≤ n) (D : Data n (tr.p n))
    {j k : Fin (tr.p n)} (hj : 0 < tr.var n j) (hk : 0 < tr.var n k) :
    ThmM.sampleCorrX D j k = cstd tr n (dsgn D) j k /
      (Real.sqrt (cstd tr n (dsgn D) j j) * Real.sqrt (cstd tr n (dsgn D) k k)) := by
  have hd : ∀ l : Fin (tr.p n), 0 < tr.var n l →
      dcol D l = tr.sd n l * Real.sqrt (cstd tr n (dsgn D) l l) := by
    intro l hl
    rw [ThmM.dcol_eq_sqrt, sampleCovX_eq tr hn D hl hl,
      Real.sqrt_mul (mul_self_nonneg _),
      Real.sqrt_mul_self (show (0 : ℝ) ≤ tr.sd n l from Real.sqrt_nonneg _)]
  simp only [ThmM.sampleCorrX, Matrix.of_apply]
  rw [sampleCovX_eq tr hn D hj hk, hd j hj, hd k hk, mul_mul_mul_comm]
  exact mul_div_mul_left _ _
    (mul_ne_zero (Real.sqrt_pos.2 hj).ne' (Real.sqrt_pos.2 hk).ne')

/-- Step 4, covariance: `|c_{jk} − ρ| ≤ 2(t + x²) + 2/n`. -/
lemma cstd_near (tr : TruthSeq) {n : ℕ} (hn : 2 ≤ n) (X : Fin n → Fin (tr.p n) → ℝ)
    {j k : Fin (tr.p n)} {ρ t x : ℝ} (hρ : |ρ| ≤ 1) (hm : |mprod tr n X j k - ρ| ≤ t)
    (hzj : |zbar tr n X j| ≤ x) (hzk : |zbar tr n X k| ≤ x) :
    |cstd tr n X j k - ρ| ≤ 2 * (t + x ^ 2) + 2 / n := by
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hn1 : 0 < (n : ℝ) - 1 := by linarith
  have hx0 : 0 ≤ x := (abs_nonneg _).trans hzj
  have hab : |zbar tr n X j * zbar tr n X k| ≤ x ^ 2 := by
    rw [abs_mul, sq]
    exact mul_le_mul hzj hzk (abs_nonneg _) hx0
  have e : cstd tr n X j k - ρ = (n : ℝ) / ((n : ℝ) - 1) *
      ((mprod tr n X j k - ρ) - zbar tr n X j * zbar tr n X k) + ρ * (1 / ((n : ℝ) - 1)) := by
    unfold cstd; field_simp; ring
  rw [e]
  have h1 : |(mprod tr n X j k - ρ) - zbar tr n X j * zbar tr n X k| ≤ t + x ^ 2 :=
    (Cor2G.gp_abs_sub_le _ _).trans (add_le_add hm hab)
  have h2 : (n : ℝ) / ((n : ℝ) - 1) ≤ 2 := by rw [div_le_iff₀ hn1]; linarith
  have h3 : 1 / ((n : ℝ) - 1) ≤ 2 / n := by
    rw [div_le_div_iff₀ hn1 (by linarith)]; linarith
  have h4 : 0 ≤ (n : ℝ) / ((n : ℝ) - 1) := by positivity
  have h5 : 0 ≤ 1 / ((n : ℝ) - 1) := by positivity
  have h6 : 0 ≤ t + x ^ 2 := (abs_nonneg _).trans h1
  calc |(n : ℝ) / ((n : ℝ) - 1) * ((mprod tr n X j k - ρ) - zbar tr n X j * zbar tr n X k) +
        ρ * (1 / ((n : ℝ) - 1))|
      ≤ |(n : ℝ) / ((n : ℝ) - 1) * ((mprod tr n X j k - ρ) - zbar tr n X j * zbar tr n X k)| +
        |ρ * (1 / ((n : ℝ) - 1))| := Cor2G.gp_abs_add_le _ _
    _ = (n : ℝ) / ((n : ℝ) - 1) * |(mprod tr n X j k - ρ) - zbar tr n X j * zbar tr n X k| +
        |ρ| * (1 / ((n : ℝ) - 1)) := by
        rw [abs_mul, abs_mul, abs_of_nonneg h4, abs_of_nonneg h5]
    _ ≤ 2 * (t + x ^ 2) + 1 * (2 / n) :=
        add_le_add (mul_le_mul h2 h1 (abs_nonneg _) (by norm_num))
          (mul_le_mul hρ h3 h5 (by norm_num))
    _ = 2 * (t + x ^ 2) + 2 / n := by ring

/-- Step 4, correlation: `|c/√(c_j c_k) − ρ| ≤ 4e` when `e ≤ 1/2`. -/
lemma corr_near {c cj ck ρ e : ℝ} (he : e ≤ 1 / 2) (hρ : |ρ| ≤ 1) (h : |c - ρ| ≤ e)
    (hj : |cj - 1| ≤ e) (hk : |ck - 1| ≤ e) :
    |c / (Real.sqrt cj * Real.sqrt ck) - ρ| ≤ 4 * e := by
  have he0 : 0 ≤ e := (abs_nonneg _).trans h
  have hj1 := abs_le.mp hj
  have hk1 := abs_le.mp hk
  have hcj : 0 ≤ cj := by linarith
  have hck : 0 ≤ ck := by linarith
  set q := Real.sqrt cj * Real.sqrt ck with hq_def
  have hq0 : 0 ≤ q := by positivity
  have hq2 : q ^ 2 = cj * ck := by
    rw [hq_def, mul_pow, Real.sq_sqrt hcj, Real.sq_sqrt hck]
  have hlo : (1 - e) ^ 2 ≤ q ^ 2 := by
    rw [hq2]; nlinarith
  have hhi : q ^ 2 ≤ (1 + e) ^ 2 := by
    rw [hq2]; nlinarith
  have hq_lo : 1 - e ≤ q := by nlinarith
  have hq_hi : q ≤ 1 + e := by nlinarith
  have hq_pos : 0 < q := by linarith
  rw [show c / q - ρ = (c - ρ * q) / q by field_simp, abs_div, abs_of_pos hq_pos,
    div_le_iff₀ hq_pos]
  have hnum : |c - ρ * q| ≤ 2 * e := by
    rw [show c - ρ * q = (c - ρ) + ρ * (1 - q) by ring]
    refine (Cor2G.gp_abs_add_le _ _).trans ?_
    rw [abs_mul]
    have h1q : |1 - q| ≤ e := abs_le.2 ⟨by linarith, by linarith⟩
    have : |ρ| * |1 - q| ≤ 1 * e := mul_le_mul hρ h1q (abs_nonneg _) (by norm_num)
    linarith
  nlinarith

/-! ## 3. Linear algebra (E1), (E3) -/

/-- (E3), row-sum form: entrywise `|A − B| ≤ e` gives `uᵀAu ≥ uᵀBu − e·|ι|·uᵀu`. -/
lemma quad_rowsum {ι : Type*} [Fintype ι] (A B : Matrix ι ι ℝ) {e : ℝ} (he : 0 ≤ e)
    (h : ∀ a b, |A a b - B a b| ≤ e) (u : ι → ℝ) :
    u ⬝ᵥ B *ᵥ u - e * Fintype.card ι * (u ⬝ᵥ u) ≤ u ⬝ᵥ A *ᵥ u := by
  have e1 : u ⬝ᵥ A *ᵥ u - u ⬝ᵥ B *ᵥ u = ∑ a, ∑ b, (A a b - B a b) * (u a * u b) := by
    simp only [dotProduct, Matrix.mulVec, Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring
  have e2 : ∀ a b, -(e / 2 * (u a * u a) + e / 2 * (u b * u b)) ≤ (A a b - B a b) * (u a * u b) := by
    intro a b
    have h2 : |u a * u b| ≤ (u a * u a + u b * u b) / 2 := by
      rw [abs_mul]
      nlinarith [abs_mul_abs_self (u a), abs_mul_abs_self (u b), sq_nonneg (|u a| - |u b|)]
    have h3 : |(A a b - B a b) * (u a * u b)| ≤ e * ((u a * u a + u b * u b) / 2) := by
      rw [abs_mul]; exact mul_le_mul (h a b) h2 (abs_nonneg _) he
    have := neg_abs_le ((A a b - B a b) * (u a * u b))
    linarith
  have e3 : ∑ a, ∑ b, (e / 2 * (u a * u a) + e / 2 * (u b * u b)) =
      e * Fintype.card ι * (u ⬝ᵥ u) := by
    simp only [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
      dotProduct, ← Finset.mul_sum]
    ring
  have e4 : -(∑ a, ∑ b, (e / 2 * (u a * u a) + e / 2 * (u b * u b))) ≤
      ∑ a, ∑ b, (A a b - B a b) * (u a * u b) := by
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_le_sum fun a _ => ?_
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_le_sum fun b _ => e2 a b
  linarith

/-- `λ_min` on an empty index type is `0`. -/
lemma lambdaMin_of_isEmpty {ι : Type*} [Fintype ι] [IsEmpty ι] (C : Matrix ι ι ℝ) : lambdaMin C = 0 := by
  unfold lambdaMin
  have : IsEmpty {w : ι → ℝ // w ≠ 0} := ⟨fun w => w.2 (Subsingleton.elim _ _)⟩
  exact Real.iInf_of_isEmpty _

/-- (E1) interlacing: a lower bound on `λ_min` of a principal submatrix passes to smaller principal
submatrices. -/
lemma lambdaMin_principal_mono {κ : Type*} [Fintype κ] [DecidableEq κ] (C : Matrix κ κ ℝ)
    (hC : C.IsHermitian) {S T : Finset κ} (hST : S ⊆ T) (hS : S.Nonempty) {g : ℝ}
    (hg : g ≤ lambdaMin (C.submatrix (Subtype.val : T → κ) Subtype.val)) :
    g ≤ lambdaMin (C.submatrix (Subtype.val : S → κ) Subtype.val) := by
  have : Nonempty S := hS.to_subtype
  have hH : (C.submatrix (Subtype.val : S → κ) Subtype.val).IsHermitian := hC.submatrix _
  refine (le_lambdaMin_iff hH g).mpr fun u => ?_
  have hsupp : ∀ j, j ∉ T → padVec (Subtype.val : S → κ) u j = 0 := by
    intro j hj
    refine padVec_apply_of_notMem u ?_
    rintro ⟨i, rfl⟩
    exact hj (hST i.2)
  have h := rayleigh_supp C hC (hS.mono hST) hg _ hsupp
  rwa [pad_dot (Subtype.val_injective (p := (· ∈ S))),
    pad_quad (Subtype.val_injective (p := (· ∈ S)))] at h

/-- The sample correlation matrix is symmetric. -/
lemma sampleCorrX_isHermitian {n k : ℕ} (D : Data n k) : (ThmM.sampleCorrX D).IsHermitian := by
  refine Matrix.IsHermitian.ext fun i j => ?_
  simp only [ThmM.sampleCorrX, ThmM.sampleCovX, Matrix.of_apply, star_trivial]
  rw [mul_comm (dcol D j) (dcol D i)]
  congr 2
  exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

/-- The population correlation matrix on `T` is symmetric. -/
lemma corrMat_isHermitian (tr : TruthSeq) (n : ℕ) (T : Finset (Fin (tr.p n))) :
    (corrMat tr n T).IsHermitian := by
  have hsym : ∀ a b : Fin (tr.p n), tr.corr n a b = tr.corr n b a := by
    intro a b
    unfold TruthSeq.corr
    rw [mul_comm (tr.sd n a) (tr.sd n b)]
    congr 1
    exact integral_congr_ae (ae_of_all _ fun x => mul_comm _ _)
  refine Matrix.IsHermitian.ext fun i j => ?_
  simp only [corrMat, Matrix.of_apply, star_trivial]
  exact hsym _ _

/-- Step 5 (deterministic): entrywise closeness on a window `T` of size `≤ m` and a population floor give
`λ_min(R̂_T) ≥ φ² − m ε`. -/
lemma window_floor (tr : TruthSeq) {n : ℕ} (D : Data n (tr.p n)) (T : Finset (Fin (tr.p n)))
    {φ ε : ℝ} {m : ℕ} (hε : 0 ≤ ε) (hT : T.card ≤ m)
    (hfl : φ ^ 2 ≤ lambdaMin (corrMat tr n T))
    (hclose : ∀ j k, |ThmM.sampleCorrX D j k - tr.corr n j k| ≤ ε) :
    φ ^ 2 - (m : ℝ) * ε ≤
      lambdaMin ((ThmM.sampleCorrX D).submatrix (Subtype.val : T → Fin (tr.p n)) Subtype.val) := by
  rcases T.eq_empty_or_nonempty with hT0 | hne
  · subst hT0
    have : IsEmpty (↥(∅ : Finset (Fin (tr.p n)))) := ⟨fun x => Finset.notMem_empty _ x.2⟩
    rw [lambdaMin_of_isEmpty] at hfl ⊢
    have : (0 : ℝ) ≤ m * ε := by positivity
    linarith
  · have : Nonempty T := hne.to_subtype
    have hH := (sampleCorrX_isHermitian D).submatrix (Subtype.val : T → Fin (tr.p n))
    refine (le_lambdaMin_iff hH _).mpr fun u => ?_
    have hpop := (le_lambdaMin_iff (corrMat_isHermitian tr n T) _).mp hfl u
    have hrow := quad_rowsum ((ThmM.sampleCorrX D).submatrix (Subtype.val : T → Fin (tr.p n))
      Subtype.val) (corrMat tr n T) hε (fun a b => hclose a b) u
    have hcard : (Fintype.card T : ℝ) ≤ m := by
      rw [Fintype.card_coe]; exact_mod_cast hT
    have huu : 0 ≤ u ⬝ᵥ u := Finset.sum_nonneg fun i _ => mul_self_nonneg (u i)
    have h1 : ε * Fintype.card T * (u ⬝ᵥ u) ≤ ε * m * (u ⬝ᵥ u) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hcard hε) huu
    nlinarith

/-- `G_T = (n − 1) R̂_T`. -/
lemma gram_eq_smul (tr : TruthSeq) {n : ℕ} (hn : 2 ≤ n) (D : Data n (tr.p n))
    (T : Finset (Fin (tr.p n))) :
    gram D T = ((n : ℝ) - 1) •
      (ThmM.sampleCorrX D).submatrix (Subtype.val : T → Fin (tr.p n)) Subtype.val := by
  ext a b
  rw [Matrix.smul_apply, Matrix.submatrix_apply, smul_eq_mul, ThmM.gram_apply_eq hn]

/-- A floor `g` for `R̂_T` gives the floor `(n − 1) g` for `G_{T'}`, every nonempty `T' ⊆ T` (E1). -/
lemma gram_floor_sub (tr : TruthSeq) {n : ℕ} (hn : 2 ≤ n) (D : Data n (tr.p n))
    {T T' : Finset (Fin (tr.p n))} (hT' : T' ⊆ T) (hne : T'.Nonempty) {g : ℝ}
    (hg : g ≤ lambdaMin ((ThmM.sampleCorrX D).submatrix (Subtype.val : T → Fin (tr.p n)) Subtype.val)) :
    ((n : ℝ) - 1) * g ≤ lambdaMin (gram D T') := by
  have : Nonempty T' := hne.to_subtype
  have hg' := lambdaMin_principal_mono _ (sampleCorrX_isHermitian D) hT' hne hg
  have hH := (sampleCorrX_isHermitian D).submatrix (Subtype.val : T' → Fin (tr.p n))
  have hn1 : (0 : ℝ) ≤ (n : ℝ) - 1 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  rw [gram_eq_smul tr hn D T']
  refine ThmM.le_lambdaMin_of_quad _ _ fun u => ?_
  have h := (le_lambdaMin_iff hH g).mp hg' u
  rw [Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul]
  have := mul_le_mul_of_nonneg_left h hn1
  linarith

/-! ## 4. Population facts and the rate -/

/-- `ρ_{jk} = E ζ_j ζ_k`. -/
lemma corr_eq_integral (tr : TruthSeq) (n : ℕ) (j k : Fin (tr.p n)) :
    tr.corr n j k = ∫ x, tr.zeta n j x * tr.zeta n k x ∂(tr.Px n) := by
  exact (integral_zstd_mul (Px := tr.Px n) j k).symm

/-- `|ρ_{jk}| ≤ 1`. -/
lemma abs_corr_le_one (tr : TruthSeq) (n : ℕ) (hv : ∀ j, 0 < tr.var n j)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (j k : Fin (tr.p n)) :
    |tr.corr n j k| ≤ 1 := by
  rw [corr_eq_integral, abs_le]
  have hjj := integrable_zstd_mul hL2 j j
  have hkk := integrable_zstd_mul hL2 k k
  have hjk : Integrable (fun x => tr.zeta n j x * tr.zeta n k x) (tr.Px n) :=
    integrable_zstd_mul hL2 j k
  have h1 : ∫ x, zstd (tr.Px n) j x * zstd (tr.Px n) j x ∂(tr.Px n) = 1 := by
    simpa [sq] using integral_zstd_sq (tr.Px n) j (hv j)
  have h2 : ∫ x, zstd (tr.Px n) k x * zstd (tr.Px n) k x ∂(tr.Px n) = 1 := by
    simpa [sq] using integral_zstd_sq (tr.Px n) k (hv k)
  have hB : Integrable (fun x => (zstd (tr.Px n) j x * zstd (tr.Px n) j x +
      zstd (tr.Px n) k x * zstd (tr.Px n) k x) / 2) (tr.Px n) := (hjj.add hkk).div_const 2
  have hBi : ∫ x, (zstd (tr.Px n) j x * zstd (tr.Px n) j x +
      zstd (tr.Px n) k x * zstd (tr.Px n) k x) / 2 ∂(tr.Px n) = 1 := by
    rw [integral_div, integral_add hjj hkk, h1, h2]; norm_num
  constructor
  · have : ∫ x, -((zstd (tr.Px n) j x * zstd (tr.Px n) j x +
        zstd (tr.Px n) k x * zstd (tr.Px n) k x) / 2) ∂(tr.Px n) ≤
        ∫ x, tr.zeta n j x * tr.zeta n k x ∂(tr.Px n) := integral_mono hB.neg hjk (fun x => by
      show -((zstd (tr.Px n) j x * zstd (tr.Px n) j x +
        zstd (tr.Px n) k x * zstd (tr.Px n) k x) / 2) ≤ zstd (tr.Px n) j x * zstd (tr.Px n) k x
      nlinarith [sq_nonneg (zstd (tr.Px n) j x + zstd (tr.Px n) k x)])
    rw [integral_neg, hBi] at this
    exact this
  · have := integral_mono hjk hB (fun x => by
      show zstd (tr.Px n) j x * zstd (tr.Px n) k x ≤ (zstd (tr.Px n) j x * zstd (tr.Px n) j x +
        zstd (tr.Px n) k x * zstd (tr.Px n) k x) / 2
      nlinarith [sq_nonneg (zstd (tr.Px n) j x - zstd (tr.Px n) k x)])
    rw [hBi] at this
    exact this

end DesignAux

open DesignAux

/-- **`ε_n → 0` under A3.** -/
theorem tendsto_epsD (tr : TruthSeq) {A : ℝ} (hA : Dimension tr A) (L : ℝ) :
    Tendsto (epsD tr L) atTop (𝓝 0) := by
  have hlog : Tendsto (fun n : ℕ => Real.log n / n) atTop (𝓝 0) := by
    have h := (Real.tendsto_pow_log_div_mul_add_atTop 1 0 1 one_ne_zero).comp
      tendsto_natCast_atTop_atTop
    refine h.congr fun n => ?_
    simp
  have hup : Tendsto (fun n : ℕ => (A + 1) * (Real.log n / n)) atTop (𝓝 0) := by
    simpa using hlog.const_mul (A + 1)
  have hratio : Tendsto (fun n : ℕ => logPN tr n / n) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hup ?_ ?_
    · filter_upwards [eventually_ge_atTop 2] with n hn
      have hp := (hA.bounds n hn).1
      have h1 : (1 : ℝ) ≤ (tr.p n : ℝ) * n := by
        have : (1 : ℝ) ≤ tr.p n := by exact_mod_cast (by omega : 1 ≤ tr.p n)
        have : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
        nlinarith
      exact div_nonneg (Real.log_nonneg h1) (Nat.cast_nonneg n)
    · filter_upwards [eventually_ge_atTop 2] with n hn
      obtain ⟨hp, hpA⟩ := hA.bounds n hn
      have hp0 : (0 : ℝ) < tr.p n := by exact_mod_cast (by omega : 0 < tr.p n)
      have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
      have hl : logPN tr n ≤ (A + 1) * Real.log n := by
        unfold logPN
        rw [Real.log_mul hp0.ne' hn0.ne']
        have := Real.log_le_log hp0 hpA
        rw [Real.log_rpow hn0] at this
        linarith
      rw [← mul_div_assoc]
      exact div_le_div_of_nonneg_right hl hn0.le
  have hrate : Tendsto (rateD tr) atTop (𝓝 0) := by
    have := (Real.continuous_sqrt.tendsto 0).comp hratio
    rw [Real.sqrt_zero] at this
    exact this
  have := hrate.const_mul (CD * L ^ 2)
  rw [mul_zero] at this
  exact this

namespace DesignAux

/-! ## 5. Steps 3–5 assembled -/

/-- Steps 4–5 on the good event: entrywise closeness of the standardised moments gives `𝓔_n`. -/
lemma mem_designEvent_of_good (tr : TruthSeq) {n : ℕ} (hn : 2 ≤ n) (hv : ∀ j, 0 < tr.var n j)
    (hρ1 : ∀ j k, |tr.corr n j k| ≤ 1) (hdiag : ∀ j, tr.corr n j j = 1)
    {s w : ℕ} {φ t x ε : ℝ} (hS : (tr.S0 n).card ≤ s)
    (hfloor : ∀ J : Finset (Fin (tr.p n)), Disjoint J (tr.S0 n) → J.card ≤ w →
      φ ^ 2 ≤ lambdaMin (corrMat tr n (tr.S0 n ∪ J)))
    (ht : 0 ≤ t) (hε : 4 * (2 * (t + x ^ 2) + 2 / n) ≤ ε) (hε2 : ε ≤ 1 / 2)
    (D : Data n (tr.p n))
    (hm : ∀ j k, |mprod tr n (dsgn D) j k - tr.corr n j k| ≤ t)
    (hz : ∀ j, |zbar tr n (dsgn D) j| ≤ x) :
    D ∈ designEvent tr φ s w ε n := by
  have hn0 : (0 : ℝ) < n := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  have he0 : 0 ≤ 2 * (t + x ^ 2) + 2 / n := by
    have : 0 ≤ (2 : ℝ) / n := by positivity
    nlinarith [sq_nonneg x]
  have hε0 : 0 ≤ ε := by linarith
  have he2 : 2 * (t + x ^ 2) + 2 / n ≤ 1 / 2 := by linarith
  have hc : ∀ j k, |cstd tr n (dsgn D) j k - tr.corr n j k| ≤ 2 * (t + x ^ 2) + 2 / n :=
    fun j k => cstd_near tr hn (dsgn D) (hρ1 j k) (hm j k) (hz j) (hz k)
  have hcd : ∀ j, |cstd tr n (dsgn D) j j - 1| ≤ 2 * (t + x ^ 2) + 2 / n := fun j => by
    have := hc j j
    rwa [hdiag j] at this
  have hii : ∀ j k, |ThmM.sampleCorrX D j k - tr.corr n j k| ≤ ε := by
    intro j k
    rw [sampleCorrX_eq_cstd tr hn D (hv j) (hv k)]
    exact (corr_near he2 (hρ1 j k) (hc j k) (hcd j) (hcd k)).trans hε
  refine ⟨fun j => ?_, hii, fun J hJ hJw => ?_⟩
  · rw [ratio_eq_cstd tr hn D (hv j)]
    exact (hcd j).trans (by linarith)
  · have hcard : (tr.S0 n ∪ J).card ≤ s + w :=
      (Finset.card_union_le _ _).trans (add_le_add hS hJw)
    have := window_floor tr D (tr.S0 n ∪ J) hε0 hcard (hfloor J hJ hJw) hii
    push_cast at this
    exact this

/-- Step 4 on the good event: items (i) and (ii). -/
lemma mem_designEventMoments_of_good (tr : TruthSeq) {n : ℕ} (hn : 2 ≤ n)
    (hv : ∀ j, 0 < tr.var n j) (hρ1 : ∀ j k, |tr.corr n j k| ≤ 1) (hdiag : ∀ j, tr.corr n j j = 1)
    {t x ε : ℝ} (ht : 0 ≤ t) (hε : 4 * (2 * (t + x ^ 2) + 2 / n) ≤ ε) (hε2 : ε ≤ 1 / 2)
    (D : Data n (tr.p n))
    (hm : ∀ j k, |mprod tr n (dsgn D) j k - tr.corr n j k| ≤ t)
    (hz : ∀ j, |zbar tr n (dsgn D) j| ≤ x) :
    D ∈ designEventMoments tr ε n := by
  have hn0 : (0 : ℝ) < n := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  have he0 : 0 ≤ 2 * (t + x ^ 2) + 2 / n := by
    have : 0 ≤ (2 : ℝ) / n := by positivity
    nlinarith [sq_nonneg x]
  have he2 : 2 * (t + x ^ 2) + 2 / n ≤ 1 / 2 := by linarith
  have hc : ∀ j k, |cstd tr n (dsgn D) j k - tr.corr n j k| ≤ 2 * (t + x ^ 2) + 2 / n :=
    fun j k => cstd_near tr hn (dsgn D) (hρ1 j k) (hm j k) (hz j) (hz k)
  have hcd : ∀ j, |cstd tr n (dsgn D) j j - 1| ≤ 2 * (t + x ^ 2) + 2 / n := fun j => by
    have := hc j j
    rwa [hdiag j] at this
  refine ⟨fun j => ?_, fun j k => ?_⟩
  · rw [ratio_eq_cstd tr hn D (hv j)]
    exact (hcd j).trans (by linarith)
  · rw [sampleCorrX_eq_cstd tr hn D (hv j) (hv k)]
    exact (corr_near he2 (hρ1 j k) (hc j k) (hcd j) (hcd k)).trans hε

/-- Step 5: on (i)–(ii), A2 and the floor give (iii). -/
lemma designEventMoments_subset (tr : TruthSeq) {n s w : ℕ} {φ ε : ℝ} (hε : 0 ≤ ε)
    (hS : (tr.S0 n).card ≤ s)
    (hfloor : ∀ J : Finset (Fin (tr.p n)), Disjoint J (tr.S0 n) → J.card ≤ w →
      φ ^ 2 ≤ lambdaMin (corrMat tr n (tr.S0 n ∪ J))) :
    designEventMoments tr ε n ⊆ designEvent tr φ s w ε n := by
  rintro D ⟨h1, h2⟩
  refine ⟨h1, h2, fun J hJ hJw => ?_⟩
  have hcard : (tr.S0 n ∪ J).card ≤ s + w :=
    (Finset.card_union_le _ _).trans (add_le_add hS hJw)
  have := window_floor tr D (tr.S0 n ∪ J) hε hcard (hfloor J hJ hJw) h2
  push_cast at this
  exact this

/-- The design marginal: data events that depend on the design only. -/
lemma iidLaw_preimage (tr : TruthSeq) (n : ℕ) {B : Set (Fin n → Fin (tr.p n) → ℝ)}
    (hB : MeasurableSet B) :
    tr.iidLaw n ((fun (D : Data n (tr.p n)) i => (D i).1) ⁻¹' B) =
      (Measure.pi fun _ : Fin n => tr.Px n) B := by
  rw [← Measure.map_apply (tr.measurable_proj n) hB, tr.iidLaw_map_proj n]

lemma sum_ofReal_const {ι : Type*} [Fintype ι] (b : ℝ) :
    ∑ _i : ι, ENNReal.ofReal b = ENNReal.ofReal (Fintype.card ι * b) := by
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← ENNReal.ofReal_natCast,
    ← ENNReal.ofReal_mul (Nat.cast_nonneg _)]

/-- Step 3, products: union bound over the `p²` pairs. -/
lemma prob_bad_prod (tr : TruthSeq) {n : ℕ} (hn : 1 ≤ n) {K : ℝ} (hK : 1 ≤ K)
    (hv : ∀ j, 0 < tr.var n j)
    (hmgf : ∀ (j : Fin (tr.p n)) (t : ℝ),
      ∫⁻ x, ENNReal.ofReal (Real.exp (t * tr.zeta n j x)) ∂(tr.Px n) ≤
        ENNReal.ofReal (Real.exp (K ^ 2 * t ^ 2 / 2)))
    {τ : ℝ} (hτ0 : 0 < τ) (hτ1 : τ ≤ 1) :
    (Measure.pi fun _ : Fin n => tr.Px n)
      (⋃ j, ⋃ k, {X : Fin n → Fin (tr.p n) → ℝ |
        τ ≤ |(n : ℝ)⁻¹ * ∑ i : Fin n, (tr.zeta n j (X i) * tr.zeta n k (X i) - tr.corr n j k)|}) ≤
      ENNReal.ofReal ((tr.p n : ℝ) * ((tr.p n : ℝ) *
        (2 * Real.exp (-(n * τ ^ 2 / (1224 * K ^ 4)))))) := by
  have hterm : ∀ j k : Fin (tr.p n), (Measure.pi fun _ : Fin n => tr.Px n)
      {X : Fin n → Fin (tr.p n) → ℝ |
        τ ≤ |(n : ℝ)⁻¹ * ∑ i : Fin n, (tr.zeta n j (X i) * tr.zeta n k (X i) - tr.corr n j k)|} ≤
      ENNReal.ofReal (2 * Real.exp (-(n * τ ^ 2 / (1224 * K ^ 4)))) := by
    intro j k
    have h := subg_prod_mean_tail (μ := tr.Px n) (X := tr.zeta n j) (Y := tr.zeta n k)
      (measurable_zstd (tr.Px n) j) (measurable_zstd (tr.Px n) k) hK
      (integral_zstd_sq (tr.Px n) j (hv j)) (integral_zstd_sq (tr.Px n) k (hv k))
      (hmgf j) (hmgf k) hn hτ0 hτ1
    rw [← corr_eq_integral] at h
    exact h
  refine (measure_iUnion_fintype_le _ _).trans ?_
  calc ∑ j, (Measure.pi fun _ : Fin n => tr.Px n) (⋃ k, {X : Fin n → Fin (tr.p n) → ℝ |
        τ ≤ |(n : ℝ)⁻¹ * ∑ i : Fin n, (tr.zeta n j (X i) * tr.zeta n k (X i) - tr.corr n j k)|})
      ≤ ∑ j : Fin (tr.p n), ∑ k : Fin (tr.p n),
          ENNReal.ofReal (2 * Real.exp (-(n * τ ^ 2 / (1224 * K ^ 4)))) :=
        Finset.sum_le_sum fun j _ => (measure_iUnion_fintype_le _ _).trans
          (Finset.sum_le_sum fun k _ => hterm j k)
    _ = _ := by
        rw [Finset.sum_congr rfl fun j _ => sum_ofReal_const _,
          sum_ofReal_const _, Fintype.card_fin]

/-- Step 3, means: union bound over the `p` predictors. -/
lemma prob_bad_mean (tr : TruthSeq) {n : ℕ} (hn : 1 ≤ n) {K : ℝ} (hK : 1 ≤ K)
    (hmgf : ∀ (j : Fin (tr.p n)) (t : ℝ),
      ∫⁻ x, ENNReal.ofReal (Real.exp (t * tr.zeta n j x)) ∂(tr.Px n) ≤
        ENNReal.ofReal (Real.exp (K ^ 2 * t ^ 2 / 2)))
    {x : ℝ} (hx : 0 < x) :
    (Measure.pi fun _ : Fin n => tr.Px n)
      (⋃ j, {X : Fin n → Fin (tr.p n) → ℝ | x ≤ |(n : ℝ)⁻¹ * ∑ i : Fin n, tr.zeta n j (X i)|}) ≤
      ENNReal.ofReal ((tr.p n : ℝ) * (2 * Real.exp (-(n * x ^ 2 / (2 * K ^ 2))))) := by
  refine (measure_iUnion_fintype_le _ _).trans ?_
  calc ∑ j, (Measure.pi fun _ : Fin n => tr.Px n)
        {X : Fin n → Fin (tr.p n) → ℝ | x ≤ |(n : ℝ)⁻¹ * ∑ i : Fin n, tr.zeta n j (X i)|}
      ≤ ∑ _j : Fin (tr.p n), ENNReal.ofReal (2 * Real.exp (-(n * x ^ 2 / (2 * K ^ 2)))) :=
        Finset.sum_le_sum fun j _ => Cor2G.subg_mean_tail (μ := tr.Px n) (X := tr.zeta n j)
          (measurable_zstd (tr.Px n) j) hK (hmgf j) hn hx
    _ = _ := by rw [sum_ofReal_const _, Fintype.card_fin]

end DesignAux

/-! ## 6. Lemma `A7:design` -/

/-- **`A7:design` (i)–(ii), probability.** Under A1 (i.i.d. rows), A3 and A4 (single predictors) only: there is
`n_D` (depending on `A`, `L` and the onset `n₁` of A4 at `c = 1`) such that for `n ≥ n_D`, `ε_n ≤ 1/2` and
`P((i) ∧ (ii) fails) ≤ 4/n` (outer measure). -/
theorem designEventMoments_prob (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n)))
    (hlaw : ∀ n, P n = tr.iidLaw n) {A L : ℝ} (hA : Dimension tr A) (hL : SubGaussian tr L) :
    ∃ nD : ℕ, 3 ≤ nD ∧ ∀ n : ℕ, nD ≤ n →
      epsD tr L n ≤ 1 / 2 ∧
      P n (designEventMoments tr (epsD tr L n) n)ᶜ ≤ ENNReal.ofReal (4 / n) := by
  -- Step 1: A4 at `w = e_j`, onset `n₁` at `c = 1`
  obtain ⟨n1, hn1⟩ := hL.mgf_le 1 one_pos
  have hSG : ∀ n, n1 ≤ n → 3 ≤ n → ∀ j : Fin (tr.p n),
      SubG (zstd (tr.Px n) j) (tr.Px n) (L ^ 2) := by
    intro n h1 h3 j
    have hq : ((1 : ℕ) : ℝ) ≤ 1 * Real.log n := by
      rw [one_mul, Nat.cast_one]; exact log_ge_one h3
    exact (SGq_of_mgf n (hL.memLp_two n) (hn1 n h1) hq).single le_rfl j (hL.var_pos n j)
  -- `|L| ≥ 1` (unit variance of `ζ_j`)
  have hK1 : 1 ≤ |L| := by
    by_contra hlt0
    have hlt := not_le.mp hlt0
    have hn0 : 2 ≤ max n1 3 := le_trans (by norm_num) (le_max_right _ _)
    have hp := (hA.bounds (max n1 3) hn0).1
    have h := hSG (max n1 3) (le_max_left _ _) (le_max_right _ _) ⟨0, by omega⟩
    have hK' : (0 : ℝ) < (1 + |L|) / 2 := by positivity
    have hmono : SubG (zstd (tr.Px (max n1 3)) ⟨0, by omega⟩) (tr.Px (max n1 3))
        (((1 + |L|) / 2) ^ 2) :=
      h.mono (by rw [← sq_abs L]; nlinarith [abs_nonneg L])
    have := one_le_of_subG_sq hK' hmono (measurable_zstd _ _)
      (integral_zstd_sq _ _ (hL.var_pos _ _))
    linarith
  have hLK : L ^ 2 = |L| ^ 2 := (sq_abs L).symm
  have hmgf : ∀ n, n1 ≤ n → 3 ≤ n → ∀ (j : Fin (tr.p n)) (t : ℝ),
      ∫⁻ x, ENNReal.ofReal (Real.exp (t * tr.zeta n j x)) ∂(tr.Px n) ≤
        ENNReal.ofReal (Real.exp (|L| ^ 2 * t ^ 2 / 2)) := by
    intro n h1 h3 j t
    have := hSG n h1 h3 j t
    rw [hLK] at this
    exact this
  -- the onset `n_D`: `ε_n ≤ 1/2`
  have hev := (tendsto_epsD tr hA L).eventually (ge_mem_nhds (by norm_num : (0 : ℝ) < 1 / 2))
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  refine ⟨max (max n1 3) N, le_trans (le_max_right _ _) (le_max_left _ _), fun n hn => ?_⟩
  have h1 : n1 ≤ n := le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hn
  have h3 : 3 ≤ n := le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hn
  have hε2 : epsD tr L n ≤ 1 / 2 := hN n (le_trans (le_max_right _ _) hn)
  refine ⟨hε2, ?_⟩
  -- numerics: `ℓ = log(pn) ≥ 1`, `r = √(ℓ/n) ∈ [1/n, 1]`
  have hp := (hA.bounds n (by omega)).1
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hn1' : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  have hp1 : (1 : ℝ) ≤ tr.p n := by exact_mod_cast (by omega : 1 ≤ tr.p n)
  have hpn0 : (0 : ℝ) < (tr.p n : ℝ) * n := by positivity
  have hℓ1 : 1 ≤ logPN tr n := by
    have h3' : 3 ≤ tr.p n * n := by nlinarith
    have := log_ge_one h3'
    unfold logPN
    push_cast at this
    exact this
  have hr2 : rateD tr n ^ 2 = logPN tr n / n := Real.sq_sqrt (by positivity)
  have hr0 : 0 < rateD tr n := Real.sqrt_pos.2 (by positivity)
  have hK2 : 1 ≤ |L| ^ 2 := by nlinarith
  have hK0 : 0 < |L| := by linarith
  have hKne : |L| ≠ 0 := hK0.ne'
  have hnne : (n : ℝ) ≠ 0 := hn0.ne'
  have hεeq : epsD tr L n = 528 * |L| ^ 2 * rateD tr n := by rw [epsD, hLK, CD]
  have hr1 : rateD tr n ≤ 1 := by
    rw [hεeq] at hε2
    nlinarith
  have hrn : 1 / (n : ℝ) ≤ rateD tr n := by
    have : 1 / (n : ℝ) ≤ rateD tr n ^ 2 := by
      rw [hr2]; exact div_le_div_of_nonneg_right hℓ1 hn0.le
    nlinarith
  -- thresholds `t_n = 61 L² r`, `x_n = 2 |L| r`
  have ht0 : 0 < 61 * |L| ^ 2 * rateD tr n := by positivity
  have ht1 : 61 * |L| ^ 2 * rateD tr n ≤ 1 := by
    rw [hεeq] at hε2
    nlinarith
  have hx0 : 0 < 2 * |L| * rateD tr n := by positivity
  have hε4 : 4 * (2 * (61 * |L| ^ 2 * rateD tr n + (2 * |L| * rateD tr n) ^ 2) + 2 / n) ≤
      epsD tr L n := by
    rw [hεeq]
    have e1 : (2 * |L| * rateD tr n) ^ 2 = 4 * |L| ^ 2 * rateD tr n ^ 2 := by ring
    have e2 : rateD tr n ^ 2 ≤ rateD tr n := by nlinarith
    have e3 : 2 / (n : ℝ) ≤ 2 * |L| ^ 2 * rateD tr n := by
      have : 2 / (n : ℝ) = 2 * (1 / n) := by ring
      rw [this]; nlinarith
    rw [e1]
    nlinarith
  -- the bad sets
  have hz : ∀ (j : Fin (tr.p n)) (i : Fin n),
      Measurable (fun X : Fin n → Fin (tr.p n) → ℝ => tr.zeta n j (X i)) := fun j i =>
    (measurable_zstd (tr.Px n) j).comp (measurable_pi_apply i)
  set B1 : Set (Fin n → Fin (tr.p n) → ℝ) := ⋃ j, ⋃ k, {X : Fin n → Fin (tr.p n) → ℝ |
      61 * |L| ^ 2 * rateD tr n ≤
        |(n : ℝ)⁻¹ * ∑ i : Fin n, (tr.zeta n j (X i) * tr.zeta n k (X i) - tr.corr n j k)|}
    with hB1
  set B2 : Set (Fin n → Fin (tr.p n) → ℝ) := ⋃ j, {X : Fin n → Fin (tr.p n) → ℝ |
      2 * |L| * rateD tr n ≤ |(n : ℝ)⁻¹ * ∑ i : Fin n, tr.zeta n j (X i)|} with hB2
  have hB1m : MeasurableSet B1 :=
    MeasurableSet.iUnion fun j => MeasurableSet.iUnion fun k =>
      measurableSet_le measurable_const (measurable_const.mul (Finset.measurable_sum _
        fun i _ => ((hz j i).mul (hz k i)).sub_const _)).abs
  have hB2m : MeasurableSet B2 :=
    MeasurableSet.iUnion fun j =>
      measurableSet_le measurable_const (measurable_const.mul (Finset.measurable_sum _
        fun i _ => hz j i)).abs
  -- off the bad sets, `D ∈ 𝓔_n` (Steps 4–5)
  have hsub : (designEventMoments tr (epsD tr L n) n)ᶜ ⊆
      (fun (D : Data n (tr.p n)) i => (D i).1) ⁻¹' (B1 ∪ B2) := by
    intro D hD
    by_contra hnot
    apply hD
    refine mem_designEventMoments_of_good tr (by omega) (hL.var_pos n)
      (abs_corr_le_one tr n (hL.var_pos n) (hL.memLp_two n))
      (fun j => Gam_diag (Px := tr.Px n) j (hL.var_pos n j))
      ht0.le hε4 hε2 D (fun j k => ?_) (fun j => ?_)
    · have hlt : ¬ (61 * |L| ^ 2 * rateD tr n ≤
          |(n : ℝ)⁻¹ * ∑ i : Fin n, (tr.zeta n j (D i).1 * tr.zeta n k (D i).1 - tr.corr n j k)|) :=
        fun h => hnot (Set.mem_union_left _ (Set.mem_iUnion.2 ⟨j, Set.mem_iUnion.2 ⟨k, h⟩⟩))
      have key : mprod tr n (dsgn D) j k - tr.corr n j k =
          (n : ℝ)⁻¹ * ∑ i : Fin n, (tr.zeta n j (D i).1 * tr.zeta n k (D i).1 - tr.corr n j k) := by
        simp only [mprod, dsgn]
        rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
          nsmul_eq_mul]
        field_simp
      rw [key]
      exact (not_le.mp hlt).le
    · have hlt : ¬ (2 * |L| * rateD tr n ≤ |(n : ℝ)⁻¹ * ∑ i : Fin n, tr.zeta n j (D i).1|) :=
        fun h => hnot (Set.mem_union_right _ (Set.mem_iUnion.2 ⟨j, h⟩))
      exact (not_le.mp hlt).le
  -- the probability bounds
  have hpb1 := prob_bad_prod tr (by omega) hK1 (hL.var_pos n) (hmgf n h1 h3) ht0 ht1
  have hpb2 := prob_bad_mean tr (n := n) (by omega) hK1 (hmgf n h1 h3) hx0
  have hnpow : ∀ k : ℕ, 1 ≤ k → (n : ℝ) ≤ (tr.p n : ℝ) * n ^ k := by
    intro k hk
    have h1 : (1 : ℝ) ≤ (n : ℝ) ^ (k - 1) := one_le_pow₀ hn1'
    have h2 : (n : ℝ) ^ k = n * n ^ (k - 1) := by
      rw [← pow_succ']; congr 1; omega
    have h3 : (n : ℝ) ≤ n ^ k := by
      rw [h2]; nlinarith
    have h4 : (n : ℝ) ^ k ≤ (tr.p n : ℝ) * n ^ k := le_mul_of_one_le_left (by positivity) hp1
    linarith
  have hn3 := hnpow 3 (by norm_num)
  have hn2 := hnpow 2 (by norm_num)
  have hexp : ∀ k : ℕ, Real.exp (-((k : ℝ) * logPN tr n)) = (((tr.p n : ℝ) * n) ^ k)⁻¹ := by
    intro k
    rw [Real.exp_neg, Real.exp_nat_mul, logPN, Real.exp_log hpn0]
  have hr1' : (tr.p n : ℝ) * ((tr.p n : ℝ) *
      (2 * Real.exp (-(n * (61 * |L| ^ 2 * rateD tr n) ^ 2 / (1224 * |L| ^ 4))))) ≤ 2 / n := by
    have e1 : Real.exp (-(n * (61 * |L| ^ 2 * rateD tr n) ^ 2 / (1224 * |L| ^ 4))) ≤
        Real.exp (-(((3 : ℕ) : ℝ) * logPN tr n)) := by
      apply Real.exp_le_exp.2
      have : (n : ℝ) * (61 * |L| ^ 2 * rateD tr n) ^ 2 / (1224 * |L| ^ 4) =
          3721 / 1224 * logPN tr n := by
        rw [mul_pow, hr2]; field_simp; ring
      rw [this]; push_cast; nlinarith
    rw [hexp] at e1
    have e2 : (tr.p n : ℝ) * ((tr.p n : ℝ) * (2 * (((tr.p n : ℝ) * n) ^ 3)⁻¹)) =
        2 / ((tr.p n : ℝ) * n ^ 3) := by field_simp
    calc _ ≤ (tr.p n : ℝ) * ((tr.p n : ℝ) * (2 * (((tr.p n : ℝ) * n) ^ 3)⁻¹)) := by gcongr
      _ = 2 / ((tr.p n : ℝ) * n ^ 3) := e2
      _ ≤ 2 / n := div_le_div_of_nonneg_left (by norm_num) hn0 hn3
  have hr2' : (tr.p n : ℝ) * (2 * Real.exp (-(n * (2 * |L| * rateD tr n) ^ 2 / (2 * |L| ^ 2)))) ≤
      2 / n := by
    have e1 : Real.exp (-(n * (2 * |L| * rateD tr n) ^ 2 / (2 * |L| ^ 2))) =
        Real.exp (-(((2 : ℕ) : ℝ) * logPN tr n)) := by
      congr 2
      rw [mul_pow, mul_pow, hr2]; push_cast; field_simp
    rw [e1, hexp]
    have e2 : (tr.p n : ℝ) * (2 * (((tr.p n : ℝ) * n) ^ 2)⁻¹) = 2 / ((tr.p n : ℝ) * n ^ 2) := by
      field_simp
    rw [e2]
    exact div_le_div_of_nonneg_left (by norm_num) hn0 hn2
  rw [hlaw n]
  calc tr.iidLaw n (designEventMoments tr (epsD tr L n) n)ᶜ
      ≤ tr.iidLaw n ((fun (D : Data n (tr.p n)) i => (D i).1) ⁻¹' (B1 ∪ B2)) := measure_mono hsub
    _ = (Measure.pi fun _ : Fin n => tr.Px n) (B1 ∪ B2) := iidLaw_preimage tr n (hB1m.union hB2m)
    _ ≤ (Measure.pi fun _ : Fin n => tr.Px n) B1 + (Measure.pi fun _ : Fin n => tr.Px n) B2 :=
        measure_union_le _ _
    _ ≤ ENNReal.ofReal (2 / n) + ENNReal.ofReal (2 / n) :=
        add_le_add (hpb1.trans (ENNReal.ofReal_le_ofReal hr1'))
          (hpb2.trans (ENNReal.ofReal_le_ofReal hr2'))
    _ = ENNReal.ofReal (4 / n) := by
        rw [← ENNReal.ofReal_add (by positivity) (by positivity)]
        congr 1; ring

/-- **Lemma `A7:design`.** Under A1 (i.i.d. rows), A2, A3, A4 (single predictors) and the population floor `φ²`
on the windows `S₀ ∪ J`, `|J| ≤ w`: there is `n_D` (depending on `A`, `L` and the onset `n₁` of A4 at `c = 1`)
such that for `n ≥ n_D`, `ε_n ≤ 1/2` and `P(𝓔_nᶜ) ≤ 4/n` (outer measure), `𝓔_n = designEvent … (ε_n)`. -/
theorem design_fixed_windows (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n)))
    (hlaw : ∀ n, P n = tr.iidLaw n) {s w : ℕ} {A L φ : ℝ}
    (hS : Sparsity tr s) (hA : Dimension tr A) (hL : SubGaussian tr L)
    (hfloor : ∀ n (J : Finset (Fin (tr.p n))), Disjoint J (tr.S0 n) → J.card ≤ w →
      φ ^ 2 ≤ lambdaMin (corrMat tr n (tr.S0 n ∪ J))) :
    ∃ nD : ℕ, 3 ≤ nD ∧ ∀ n : ℕ, nD ≤ n →
      epsD tr L n ≤ 1 / 2 ∧
      P n (designEvent tr φ s w (epsD tr L n) n)ᶜ ≤ ENNReal.ofReal (4 / n) := by
  obtain ⟨nD, h3, h⟩ := designEventMoments_prob tr P hlaw hA hL
  refine ⟨nD, h3, fun n hn => ⟨(h n hn).1, (measure_mono ?_).trans (h n hn).2⟩⟩
  have hε : 0 ≤ epsD tr L n := by unfold epsD rateD CD; positivity
  exact Set.compl_subset_compl.2 (designEventMoments_subset tr hε (hS.card_S0_le n) (hfloor n))

/-- **`A7:design` (i), retention, without A2 or a floor** (D-T5-1): under A1, A3, A4 the probability that some
column is constant in the sample is at most `4/n` for `n ≥ n_D`. -/
theorem const_column_prob (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) (A L : ℝ)
    (hA1 : GaussianLinearModel tr P) (hA3 : Dimension tr A) (hA4 : SubGaussian tr L) :
    ∃ nD : ℕ, ∀ n : ℕ, nD ≤ n →
      P n {D | ∃ j : Fin (tr.p n), IsConstVec (xcol D j)} ≤ ENNReal.ofReal (4 / (n : ℝ)) := by
  obtain ⟨nD, -, h⟩ := designEventMoments_prob tr P hA1.law hA3 hA4
  refine ⟨nD, fun n hn => (measure_mono ?_).trans (h n hn).2⟩
  rintro D ⟨j, hj⟩ hD
  have h0 : dcol D j = 0 := ssd_const _ hj
  have h1 := hD.1 j
  rw [h0, sq, zero_mul, zero_div, zero_sub, abs_neg, abs_one] at h1
  linarith [(h n hn).1]

/-! ## 7. Consequences on `𝓔_n` -/

/-- (i), variance ratios: `1 − ε ≤ ŝ_j²/Var(x_j) ≤ 1 + ε`. -/
lemma designEvent_ratio {tr : TruthSeq} {φ ε : ℝ} {s w n : ℕ} {D : Data n (tr.p n)}
    (hD : D ∈ designEvent tr φ s w ε n) (j : Fin (tr.p n)) :
    1 - ε ≤ dcol D j ^ 2 / tr.var n j ∧ dcol D j ^ 2 / tr.var n j ≤ 1 + ε := by
  have h := abs_le.mp (hD.1 j)
  constructor <;> linarith [h.1, h.2]

/-- (i), retention: for `ε < 1` every column is retained. -/
lemma designEvent_retained {tr : TruthSeq} {φ ε : ℝ} {s w n : ℕ} {D : Data n (tr.p n)}
    (hD : D ∈ designEvent tr φ s w ε n) (hε : ε < 1) : retained D = Finset.univ := by
  classical
  unfold retained
  refine Finset.filter_true_of_mem fun j _ hc => ?_
  have h0 : dcol D j = 0 := ssd_const _ hc
  have := (designEvent_ratio hD j).1
  rw [h0, sq, zero_mul, zero_div] at this
  linarith

/-- (i), `p_ret = p` for `ε < 1`. -/
lemma designEvent_pret {tr : TruthSeq} {φ ε : ℝ} {s w n : ℕ} {D : Data n (tr.p n)}
    (hD : D ∈ designEvent tr φ s w ε n) (hε : ε < 1) : pret D = tr.p n := by
  unfold pret
  rw [designEvent_retained hD hε]
  simp

/-- (iii), Gram form: `λ_min(G_T) ≥ (n − 1)(φ² − (s + w)ε)` on every nonempty window `T = S₀ ∪ J`. -/
lemma designEvent_gram_floor {tr : TruthSeq} {φ ε : ℝ} {s w n : ℕ} (hn : 2 ≤ n)
    {D : Data n (tr.p n)} (hD : D ∈ designEvent tr φ s w ε n) {J : Finset (Fin (tr.p n))}
    (hJ : Disjoint J (tr.S0 n)) (hJw : J.card ≤ w) (hne : (tr.S0 n ∪ J).Nonempty) :
    ((n : ℝ) - 1) * (φ ^ 2 - ((s : ℝ) + w) * ε) ≤ lambdaMin (gram D (tr.S0 n ∪ J)) := by
  exact gram_floor_sub tr hn D (subset_refl _) hne (hD.2.2 J hJ hJw)

/-- (iii) on principal sub-windows (interlacing (E1)): every nonempty `T' ⊆ S₀ ∪ J`. -/
lemma designEvent_gram_floor_sub {tr : TruthSeq} {φ ε : ℝ} {s w n : ℕ} (hn : 2 ≤ n)
    {D : Data n (tr.p n)} (hD : D ∈ designEvent tr φ s w ε n) {J T' : Finset (Fin (tr.p n))}
    (hJ : Disjoint J (tr.S0 n)) (hJw : J.card ≤ w) (hT' : T' ⊆ tr.S0 n ∪ J) (hne : T'.Nonempty) :
    ((n : ℝ) - 1) * (φ ^ 2 - ((s : ℝ) + w) * ε) ≤ lambdaMin (gram D T') := by
  exact gram_floor_sub tr hn D hT' hne (hD.2.2 J hJ hJw)

/-- Measurability of `𝓔_n` (under A2 and the floor, where (iii) follows from (ii)). -/
theorem measurableSet_designEvent (tr : TruthSeq) {s w : ℕ} {φ ε : ℝ} (n : ℕ) (hε : 0 ≤ ε)
    (hS : Sparsity tr s)
    (hfloor : ∀ (J : Finset (Fin (tr.p n))), Disjoint J (tr.S0 n) → J.card ≤ w →
      φ ^ 2 ≤ lambdaMin (corrMat tr n (tr.S0 n ∪ J))) :
    MeasurableSet (designEvent tr φ s w ε n) := by
  have hx : ∀ (j : Fin (tr.p n)) (i : Fin n),
      Measurable (fun D : Data n (tr.p n) => xcol D j i) := fun j i =>
    (measurable_pi_apply j).comp (measurable_fst.comp (measurable_pi_apply i))
  have hxbar : ∀ j : Fin (tr.p n), Measurable (fun D : Data n (tr.p n) => xbar D j) := by
    intro j
    simp only [xbar, smean]
    exact (Finset.measurable_sum _ fun i _ => hx j i).div_const _
  have hdcol : ∀ j : Fin (tr.p n), Measurable (fun D : Data n (tr.p n) => dcol D j) := by
    intro j
    simp only [dcol, ssd]
    exact ((Finset.measurable_sum _ fun i _ =>
      (((hx j i).sub (hxbar j)).pow_const 2)).div_const _).sqrt
  have hcov : ∀ j k : Fin (tr.p n),
      Measurable (fun D : Data n (tr.p n) => ThmM.sampleCovX D j k) := by
    intro j k
    simp only [ThmM.sampleCovX, Matrix.of_apply]
    exact (Finset.measurable_sum _ fun i _ =>
      ((hx j i).sub (hxbar j)).mul ((hx k i).sub (hxbar k))).div_const _
  have hcorr : ∀ j k : Fin (tr.p n),
      Measurable (fun D : Data n (tr.p n) => ThmM.sampleCorrX D j k) := by
    intro j k
    simp only [ThmM.sampleCorrX, Matrix.of_apply]
    exact (hcov j k).div ((hdcol j).mul (hdcol k))
  have hset : designEvent tr φ s w ε n =
      (⋂ j, {D : Data n (tr.p n) | |dcol D j ^ 2 / tr.var n j - 1| ≤ ε}) ∩
        ⋂ j, ⋂ k, {D : Data n (tr.p n) | |ThmM.sampleCorrX D j k - tr.corr n j k| ≤ ε} := by
    ext D
    simp only [designEvent, Set.mem_ofPred_eq, Set.mem_inter_iff, Set.mem_iInter]
    constructor
    · exact fun h => ⟨h.1, h.2.1⟩
    · rintro ⟨h1, h2⟩
      refine ⟨h1, h2, fun J hJ hJw => ?_⟩
      have hcard : (tr.S0 n ∪ J).card ≤ s + w :=
        (Finset.card_union_le _ _).trans (add_le_add (hS.card_S0_le n) hJw)
      have := window_floor tr D (tr.S0 n ∪ J) hε hcard (hfloor J hJ hJw) h2
      push_cast at this
      exact this
  rw [hset]
  refine MeasurableSet.inter (MeasurableSet.iInter fun j => ?_)
    (MeasurableSet.iInter fun j => MeasurableSet.iInter fun k => ?_)
  · exact measurableSet_le ((((hdcol j).pow_const 2).div_const _).sub_const 1).abs measurable_const
  · exact measurableSet_le (((hcorr j k).sub_const _).abs) measurable_const

end SmcBvs.T5
