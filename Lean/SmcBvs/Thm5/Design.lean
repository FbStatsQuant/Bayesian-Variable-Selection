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

/-! ## 1. Bernstein bound for a centred product (Steps 2–3) -/

/-- `e^{(a+b)/2} ≤ (e^a + e^b)/2`. -/
lemma exp_half_add_le (a b : ℝ) : Real.exp ((a + b) / 2) ≤ (Real.exp a + Real.exp b) / 2 := by
  sorry

/-- Pointwise bound: for `|λ| ≤ 1/(320 c⁴)`, `B ≥ 0`, `|A| ≤ B + 1`: `A² e^{|λA|} ≤ 204 c⁴ e^{B/(4c²)}`. -/
lemma prod_pointwise {c : ℝ} (hc : 1 ≤ c) {lam : ℝ} (hl : |lam| ≤ 1 / (320 * c ^ 4)) {A B : ℝ}
    (hB : 0 ≤ B) (hAB : |A| ≤ B + 1) :
    A ^ 2 * Real.exp (|lam * A|) ≤ 204 * c ^ 4 * Real.exp (B / (4 * c ^ 2)) := by
  sorry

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
  sorry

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
  sorry

/-- `ŝ_j²/Var(x_j) = c_{jj}`. -/
lemma ratio_eq_cstd (tr : TruthSeq) {n : ℕ} (hn : 2 ≤ n) (D : Data n (tr.p n)) {j : Fin (tr.p n)}
    (hj : 0 < tr.var n j) : dcol D j ^ 2 / tr.var n j = cstd tr n (dsgn D) j j := by
  sorry

/-- `r̂_{jk} = c_{jk}/√(c_{jj} c_{kk})`. -/
lemma sampleCorrX_eq_cstd (tr : TruthSeq) {n : ℕ} (hn : 2 ≤ n) (D : Data n (tr.p n))
    {j k : Fin (tr.p n)} (hj : 0 < tr.var n j) (hk : 0 < tr.var n k) :
    ThmM.sampleCorrX D j k = cstd tr n (dsgn D) j k /
      (Real.sqrt (cstd tr n (dsgn D) j j) * Real.sqrt (cstd tr n (dsgn D) k k)) := by
  sorry

/-- Step 4, covariance: `|c_{jk} − ρ| ≤ 2(t + x²) + 2/n`. -/
lemma cstd_near (tr : TruthSeq) {n : ℕ} (hn : 2 ≤ n) (X : Fin n → Fin (tr.p n) → ℝ)
    {j k : Fin (tr.p n)} {ρ t x : ℝ} (hρ : |ρ| ≤ 1) (hm : |mprod tr n X j k - ρ| ≤ t)
    (hzj : |zbar tr n X j| ≤ x) (hzk : |zbar tr n X k| ≤ x) :
    |cstd tr n X j k - ρ| ≤ 2 * (t + x ^ 2) + 2 / n := by
  sorry

/-- Step 4, correlation: `|c/√(c_j c_k) − ρ| ≤ 4e` when `e ≤ 1/2`. -/
lemma corr_near {c cj ck ρ e : ℝ} (he : e ≤ 1 / 2) (hρ : |ρ| ≤ 1) (h : |c - ρ| ≤ e)
    (hj : |cj - 1| ≤ e) (hk : |ck - 1| ≤ e) :
    |c / (Real.sqrt cj * Real.sqrt ck) - ρ| ≤ 4 * e := by
  sorry

/-! ## 3. Linear algebra (E1), (E3) -/

/-- (E3), row-sum form: entrywise `|A − B| ≤ e` gives `uᵀAu ≥ uᵀBu − e·|ι|·uᵀu`. -/
lemma quad_rowsum {ι : Type*} [Fintype ι] (A B : Matrix ι ι ℝ) {e : ℝ} (he : 0 ≤ e)
    (h : ∀ a b, |A a b - B a b| ≤ e) (u : ι → ℝ) :
    u ⬝ᵥ B *ᵥ u - e * Fintype.card ι * (u ⬝ᵥ u) ≤ u ⬝ᵥ A *ᵥ u := by
  sorry

/-- `λ_min` on an empty index type is `0`. -/
lemma lambdaMin_of_isEmpty {ι : Type*} [Fintype ι] [IsEmpty ι] (C : Matrix ι ι ℝ) : lambdaMin C = 0 := by
  sorry

/-- (E1) interlacing: a lower bound on `λ_min` of a principal submatrix passes to smaller principal
submatrices. -/
lemma lambdaMin_principal_mono {κ : Type*} [Fintype κ] [DecidableEq κ] (C : Matrix κ κ ℝ)
    (hC : C.IsHermitian) {S T : Finset κ} (hST : S ⊆ T) (hS : S.Nonempty) {g : ℝ}
    (hg : g ≤ lambdaMin (C.submatrix (Subtype.val : T → κ) Subtype.val)) :
    g ≤ lambdaMin (C.submatrix (Subtype.val : S → κ) Subtype.val) := by
  sorry

/-- The sample correlation matrix is symmetric. -/
lemma sampleCorrX_isHermitian {n k : ℕ} (D : Data n k) : (ThmM.sampleCorrX D).IsHermitian := by
  sorry

/-- The population correlation matrix on `T` is symmetric. -/
lemma corrMat_isHermitian (tr : TruthSeq) (n : ℕ) (T : Finset (Fin (tr.p n))) :
    (corrMat tr n T).IsHermitian := by
  sorry

/-- Step 5 (deterministic): entrywise closeness on a window `T` of size `≤ m` and a population floor give
`λ_min(R̂_T) ≥ φ² − m ε`. -/
lemma window_floor (tr : TruthSeq) {n : ℕ} (D : Data n (tr.p n)) (T : Finset (Fin (tr.p n)))
    {φ ε : ℝ} {m : ℕ} (hε : 0 ≤ ε) (hT : T.card ≤ m)
    (hfl : φ ^ 2 ≤ lambdaMin (corrMat tr n T))
    (hclose : ∀ j k, |ThmM.sampleCorrX D j k - tr.corr n j k| ≤ ε) :
    φ ^ 2 - (m : ℝ) * ε ≤
      lambdaMin ((ThmM.sampleCorrX D).submatrix (Subtype.val : T → Fin (tr.p n)) Subtype.val) := by
  sorry

/-- `G_T = (n − 1) R̂_T`. -/
lemma gram_eq_smul (tr : TruthSeq) {n : ℕ} (hn : 2 ≤ n) (D : Data n (tr.p n))
    (T : Finset (Fin (tr.p n))) :
    gram D T = ((n : ℝ) - 1) •
      (ThmM.sampleCorrX D).submatrix (Subtype.val : T → Fin (tr.p n)) Subtype.val := by
  sorry

/-- A floor `g` for `R̂_T` gives the floor `(n − 1) g` for `G_{T'}`, every nonempty `T' ⊆ T` (E1). -/
lemma gram_floor_sub (tr : TruthSeq) {n : ℕ} (hn : 2 ≤ n) (D : Data n (tr.p n))
    {T T' : Finset (Fin (tr.p n))} (hT' : T' ⊆ T) (hne : T'.Nonempty) {g : ℝ}
    (hg : g ≤ lambdaMin ((ThmM.sampleCorrX D).submatrix (Subtype.val : T → Fin (tr.p n)) Subtype.val)) :
    ((n : ℝ) - 1) * g ≤ lambdaMin (gram D T') := by
  sorry

/-! ## 4. Population facts and the rate -/

/-- `ρ_{jk} = E ζ_j ζ_k`. -/
lemma corr_eq_integral (tr : TruthSeq) (n : ℕ) (j k : Fin (tr.p n)) :
    tr.corr n j k = ∫ x, tr.zeta n j x * tr.zeta n k x ∂(tr.Px n) := by
  sorry

/-- `|ρ_{jk}| ≤ 1`. -/
lemma abs_corr_le_one (tr : TruthSeq) (n : ℕ) (hv : ∀ j, 0 < tr.var n j)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (j k : Fin (tr.p n)) :
    |tr.corr n j k| ≤ 1 := by
  sorry

/-- **`ε_n → 0` under A3.** -/
theorem tendsto_epsD (tr : TruthSeq) {A : ℝ} (hA : Dimension tr A) (L : ℝ) :
    Tendsto (epsD tr L) atTop (𝓝 0) := by
  sorry

/-! ## 5. Lemma `A7:design` -/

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
  sorry

/-! ## 6. Consequences on `𝓔_n` -/

/-- (i), variance ratios: `1 − ε ≤ ŝ_j²/Var(x_j) ≤ 1 + ε`. -/
lemma designEvent_ratio {tr : TruthSeq} {φ ε : ℝ} {s w n : ℕ} {D : Data n (tr.p n)}
    (hD : D ∈ designEvent tr φ s w ε n) (j : Fin (tr.p n)) :
    1 - ε ≤ dcol D j ^ 2 / tr.var n j ∧ dcol D j ^ 2 / tr.var n j ≤ 1 + ε := by
  sorry

/-- (i), retention: for `ε < 1` every column is retained. -/
lemma designEvent_retained {tr : TruthSeq} {φ ε : ℝ} {s w n : ℕ} {D : Data n (tr.p n)}
    (hD : D ∈ designEvent tr φ s w ε n) (hε : ε < 1) : retained D = Finset.univ := by
  sorry

/-- (i), `p_ret = p` for `ε < 1`. -/
lemma designEvent_pret {tr : TruthSeq} {φ ε : ℝ} {s w n : ℕ} {D : Data n (tr.p n)}
    (hD : D ∈ designEvent tr φ s w ε n) (hε : ε < 1) : pret D = tr.p n := by
  sorry

/-- (iii), Gram form: `λ_min(G_T) ≥ (n − 1)(φ² − (s + w)ε)` on every nonempty window `T = S₀ ∪ J`. -/
lemma designEvent_gram_floor {tr : TruthSeq} {φ ε : ℝ} {s w n : ℕ} (hn : 2 ≤ n)
    {D : Data n (tr.p n)} (hD : D ∈ designEvent tr φ s w ε n) {J : Finset (Fin (tr.p n))}
    (hJ : Disjoint J (tr.S0 n)) (hJw : J.card ≤ w) (hne : (tr.S0 n ∪ J).Nonempty) :
    ((n : ℝ) - 1) * (φ ^ 2 - ((s : ℝ) + w) * ε) ≤ lambdaMin (gram D (tr.S0 n ∪ J)) := by
  sorry

/-- (iii) on principal sub-windows (interlacing (E1)): every nonempty `T' ⊆ S₀ ∪ J`. -/
lemma designEvent_gram_floor_sub {tr : TruthSeq} {φ ε : ℝ} {s w n : ℕ} (hn : 2 ≤ n)
    {D : Data n (tr.p n)} (hD : D ∈ designEvent tr φ s w ε n) {J T' : Finset (Fin (tr.p n))}
    (hJ : Disjoint J (tr.S0 n)) (hJw : J.card ≤ w) (hT' : T' ⊆ tr.S0 n ∪ J) (hne : T'.Nonempty) :
    ((n : ℝ) - 1) * (φ ^ 2 - ((s : ℝ) + w) * ε) ≤ lambdaMin (gram D T') := by
  sorry

/-- Measurability of `𝓔_n` (under A2 and the floor, where (iii) follows from (ii)). -/
theorem measurableSet_designEvent (tr : TruthSeq) {s w : ℕ} {φ ε : ℝ} (n : ℕ) (hε : 0 ≤ ε)
    (hS : Sparsity tr s)
    (hfloor : ∀ (J : Finset (Fin (tr.p n))), Disjoint J (tr.S0 n) → J.card ≤ w →
      φ ^ 2 ≤ lambdaMin (corrMat tr n (tr.S0 n ∪ J))) :
    MeasurableSet (designEvent tr φ s w ε n) := by
  sorry

end SmcBvs.T5
