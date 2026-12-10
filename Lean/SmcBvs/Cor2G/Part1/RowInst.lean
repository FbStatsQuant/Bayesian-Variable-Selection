import SmcBvs.Cor2G.Part1.Core
import SmcBvs.Cor2G.Part1.Adapters
import SmcBvs.Cor2G.Part1.Tools
import SmcBvs.Cor2G.DetFacts
import SmcBvs.LinAlg.Spectral

/-!
# Concrete row setting for Corollary 2G, Part I

The density and selection bounds share the row setting on the data space at sample size `n`.
Its unconditional inputs use the full whitened score on each candidate set and the conditional
whitened score on the coordinates added to the true support.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs.Cor2G.P1Inst

/-! ## Concrete row quantities -/

section Defs

variable {tr : TruthSeq} {n : ℕ}

/-- The centred raw response `y_c = yʳ - ȳʳ 1`. -/
def ycV {p : ℕ} (D : Data n p) : Fin n → ℝ := fun i => yraw D i - ybar D

/-- `θ* = D_x β*` restricted to `S₀`. -/
def th0 (D : Data n (tr.p n)) : tr.S0 n → ℝ := fun j => thetaVec D (tr.β n) j

/-- `r_S = μ_c - X_S m_S`, `m_S = n H_S⁻¹ X_Sᵀ y_c` (the slab minimiser on the centred raw response). -/
def rV (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : Fin n → ℝ :=
  muVec D (tr.β n) - colSub (Xmat D) S *ᵥ slabMean n (colSub (Xmat D) S) (ycV D)

/-- The slab penalty at the minimiser, `m_Sᵀ (G_S + I) m_S / n`. -/
def penQ (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ :=
  (slabMean n (colSub (Xmat D) S) (ycV D) ⬝ᵥ
      ((colSub (Xmat D) S)ᵀ * colSub (Xmat D) S + 1) *ᵥ slabMean n (colSub (Xmat D) S) (ycV D)) / n

/-- `eᵀ M_S e` with `e = Cε`. -/
def eMeF (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ :=
  resC (tr := tr) D ⬝ᵥ Msmooth n (colSub (Xmat D) S) *ᵥ resC (tr := tr) D

/-- `Q_S` on the centred raw response (`= s_y² · QS`). -/
def QF (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ := Qscore n (colSub (Xmat D) S) (ycV D)

/-- Lack of fit `𝖫_S := ‖r_S‖² + pen_S + eᵀM_Se`. -/
def LkF (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ := rV D S ⬝ᵥ rV D S + penQ D S + eMeF D S

/-- Cross term `cr_S := eᵀ r_S`. -/
def crF (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ := resC (tr := tr) D ⬝ᵥ rV D S

/-- Centre error `‖M_S y_c - μ_c‖² = ‖r_S‖²`. -/
def ctrF (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ := rV D S ⬝ᵥ rV D S

/-- `‖P_T e‖²`. -/
def PeF (D : Data n (tr.p n)) (T : Finset (Fin (tr.p n))) : ℝ :=
  (colProj (colSub (Xmat D) T) *ᵥ resC (tr := tr) D) ⬝ᵥ (colProj (colSub (Xmat D) T) *ᵥ resC (tr := tr) D)

/-- `χ²_J = ‖(P_{S₀∪J} - P_{S₀}) e‖²`. -/
def chi2F (D : Data n (tr.p n)) (J : Finset (Fin (tr.p n))) : ℝ :=
  (colProj (colSub (Xmat D) (tr.S0 n ∪ J)) *ᵥ resC (tr := tr) D -
      colProj (colSub (Xmat D) (tr.S0 n)) *ᵥ resC (tr := tr) D) ⬝ᵥ
    (colProj (colSub (Xmat D) (tr.S0 n ∪ J)) *ᵥ resC (tr := tr) D -
      colProj (colSub (Xmat D) (tr.S0 n)) *ᵥ resC (tr := tr) D)

/-- `‖e‖²`. -/
def e2F (D : Data n (tr.p n)) : ℝ := resC (tr := tr) D ⬝ᵥ resC (tr := tr) D

/-- `∑ εᵢ²`. -/
def sEF (D : Data n (tr.p n)) : ℝ := ∑ i, resVec (tr := tr) D i ^ 2

/-- `‖μ‖²`. -/
def mu2F (D : Data n (tr.p n)) : ℝ := ∑ i, muVec D (tr.β n) i ^ 2

/-- `‖θ*‖²`. -/
def th2F (D : Data n (tr.p n)) : ℝ := ∑ j, thetaVec D (tr.β n) j ^ 2

/-- `D_S`. -/
def DdF (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ := Dfac n (colSub (Xmat D) S)

/-- `s_y²`. -/
def sy2F {p : ℕ} (D : Data n p) : ℝ := sy D ^ 2

/-- `‖𝖶_T‖²` for the whitened block `u_T`. -/
def WTF (D : Data n (tr.p n)) (T : Finset (Fin (tr.p n))) : ℝ :=
  scoreSum tr n T.card T (uBlock tr n T) D ⬝ᵥ scoreSum tr n T.card T (uBlock tr n T) D

/-- `‖𝖶_{S₀∪J ∣ S₀}‖²` for the conditional whitened block `u_{S₀∪J ∣ S₀}`. -/
def WJF (D : Data n (tr.p n)) (J : Finset (Fin (tr.p n))) : ℝ :=
  scoreSum tr n ((tr.S0 n ∪ J) \ tr.S0 n).card (tr.S0 n ∪ J) (uCondBlock tr n (tr.S0 n) (tr.S0 n ∪ J)) D ⬝ᵥ
    scoreSum tr n ((tr.S0 n ∪ J) \ tr.S0 n).card (tr.S0 n ∪ J) (uCondBlock tr n (tr.S0 n) (tr.S0 n ∪ J)) D

/-- The failure set: exceptional data sets, or a removed (sample-constant) candidate. -/
def excF (D : Data n (tr.p n)) : Prop := Exceptional D ∨ pret D ≠ tr.p n

end Defs

/-- The size weight `w(k)` (`wPrior p k` for `k ≤ p`, padded by `1` beyond `p`). -/
def wF (p k : ℕ) : ℝ := if k ≤ p then wPrior p k else 1

/-- The row setting on the data space with law `μ` and model size cap `mbar`. -/
def mkRow (P : P1Par) (tr : TruthSeq) (n mbar : ℕ) (hp2 : 2 ≤ tr.p n)
    (hpA : (tr.p n : ℝ) ≤ (n : ℝ) ^ P.A) (hS0 : (tr.S0 n).card ≤ P.s) (hm1 : P.s ≤ mbar)
    (hm2 : (mbar : ℝ) ≤ P.cw * Real.log n) (μ : Measure (Data n (tr.p n))) :
    RowSetting P n (Data n (tr.p n)) μ (tr.p n) (tr.S0 n) mbar where
  hp2 := hp2
  hpA := hpA
  hS0 := hS0
  hmbar1 := hm1
  hmbar2 := hm2
  w := wF (tr.p n)
  Dd := DdF
  Q := QF
  sy2 := sy2F
  e2 := e2F
  sE := sEF
  eb := resBar (tr := tr)
  Pe := PeF
  chi2 := chi2F
  Lk := LkF
  cr := crF
  eMe := eMeF
  ctr := ctrF
  mu2 := mu2F
  th2 := th2F
  WT := WTF
  WJ := WJF
  E3 := fun δ D => EventE3 tr n (P.q n) δ D
  exc := excF

/-! ## Elementary facts -/

section Elem

variable {n : ℕ}

lemma dotSelfNN {ι : Type*} [Fintype ι] (v : ι → ℝ) : 0 ≤ v ⬝ᵥ v := by
  simp only [dotProduct]; exact Finset.sum_nonneg fun i _ => mul_self_nonneg _

lemma dotSelf_eq_sum_sq {ι : Type*} [Fintype ι] (v : ι → ℝ) : v ⬝ᵥ v = ∑ i, v i ^ 2 := by
  simp only [dotProduct, sq]

lemma isEmpty_coe_empty (p : ℕ) : IsEmpty (↥(∅ : Finset (Fin p))) :=
  ⟨fun x => Finset.notMem_empty x.1 x.2⟩

lemma mulVec_emptyCols {p : ℕ} (A : Matrix (Fin n) (↥(∅ : Finset (Fin p))) ℝ) (v : ↥(∅ : Finset (Fin p)) → ℝ) :
    A *ᵥ v = 0 := by
  haveI := isEmpty_coe_empty p
  funext i
  simp [Matrix.mulVec, dotProduct]

lemma dot_emptyIdx {p : ℕ} (u v : ↥(∅ : Finset (Fin p)) → ℝ) : u ⬝ᵥ v = 0 := by
  haveI := isEmpty_coe_empty p
  simp [dotProduct]

lemma Msmooth_emptyCols {p : ℕ} (A : Matrix (Fin n) (Fin p) ℝ) :
    Msmooth n (colSub A (∅ : Finset (Fin p))) = 0 := by
  haveI := isEmpty_coe_empty p
  ext i j
  simp [Msmooth, Matrix.mul_apply]

/-- A constant sample has zero sample standard deviation. -/
lemma ssd_eq_zero_of_const (hn : 1 ≤ n) {u : Fin n → ℝ} (h : IsConstVec u) : ssd u = 0 := by
  have hn0 : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (by omega)
  have hm : ∀ i, u i = smean u := by
    intro i
    unfold smean
    have hs : ∑ k, u k = (n : ℝ) * u i := by
      rw [Finset.sum_congr rfl fun k _ => h k i]
      simp
    rw [hs, mul_div_cancel_left₀ _ hn0]
  unfold ssd
  have h0 : ∑ i, (u i - smean u) ^ 2 = 0 := Finset.sum_eq_zero fun i _ => by rw [← hm i]; simp
  rw [h0, zero_div, Real.sqrt_zero]

/-- A zero sample standard deviation (with `n ≥ 2`) forces a constant sample. -/
lemma eq_smean_of_ssd_zero (hn : 2 ≤ n) {u : Fin n → ℝ} (h : ssd u = 0) (i : Fin n) : u i = smean u := by
  have hn1 : (0 : ℝ) < (n : ℝ) - 1 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  unfold ssd at h
  rw [Real.sqrt_eq_zero'] at h
  have hs : ∑ k, (u k - smean u) ^ 2 ≤ 0 := by
    have h' := (div_le_iff₀ hn1).1 h
    simpa using h'
  have hnn : ∀ k ∈ (Finset.univ : Finset (Fin n)), 0 ≤ (u k - smean u) ^ 2 := fun k _ => sq_nonneg _
  have h0 : ∑ k, (u k - smean u) ^ 2 = 0 := le_antisymm hs (Finset.sum_nonneg hnn)
  have hi := (Finset.sum_eq_zero_iff_of_nonneg hnn).1 h0 i (Finset.mem_univ i)
  have hi' : u i - smean u = 0 := (pow_eq_zero_iff two_ne_zero).1 hi
  linarith

/-- `‖y_c‖² = (n - 1) s_y²`. -/
lemma ycV_dot {p : ℕ} (hn : 2 ≤ n) (D : Data n p) : ycV D ⬝ᵥ ycV D = ((n : ℝ) - 1) * sy D ^ 2 := by
  have hn1 : (0 : ℝ) < (n : ℝ) - 1 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  have hs : 0 ≤ (∑ i, (yraw D i - smean (yraw D)) ^ 2) / ((n : ℝ) - 1) :=
    div_nonneg (Finset.sum_nonneg fun i _ => sq_nonneg _) hn1.le
  unfold sy ssd
  rw [Real.sq_sqrt hs, mul_div_cancel₀ _ hn1.ne']
  simp only [dotProduct, ycV, ybar, sq]

end Elem

/-! ## The response decomposition `y_c = μ_c + e`, `μ_c = X_{S₀} θ*` -/

section Decomp

variable {tr : TruthSeq} {n : ℕ}

/-- `y_c = μ_c + Cε` (any intercept). -/
lemma ycV_eq (hn : 1 ≤ n) (D : Data n (tr.p n)) : ycV D = muVec D (tr.β n) + resC (tr := tr) D := by
  have hn0 : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (by omega)
  have hy : ∀ k, (D k).2 = tr.α n + ∑ j, (D k).1 j * tr.β n j + resVec (tr := tr) D k := by
    intro k
    simp only [resVec, candRes, TruthSeq.trueMean]
    ring
  have hsum : ∑ k, (D k).2 =
      (n : ℝ) * tr.α n + ∑ k, ∑ j, (D k).1 j * tr.β n j + ∑ k, resVec (tr := tr) D k := by
    rw [Finset.sum_congr rfl fun k _ => hy k, Finset.sum_add_distrib, Finset.sum_add_distrib]
    simp
  funext i
  have hmu : muVec D (tr.β n) i =
      ∑ j, (D i).1 j * tr.β n j - (∑ k, ∑ j, (D k).1 j * tr.β n j) / n := by
    simp only [muVec, xbar, smean, xcol]
    rw [Finset.sum_comm (f := fun k j => (D k).1 j * tr.β n j), Finset.sum_div,
      ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← Finset.sum_mul]
    ring
  simp only [ycV, Pi.add_apply, yraw, ybar, smean, resC, resBar]
  rw [hmu, hsum, hy i]
  field_simp
  ring

/-- `μ_c = X_{S₀} θ*_{S₀}` (for `n ≥ 2`; a sample-constant column contributes `0` to both sides). -/
lemma muc_eq (hn : 2 ≤ n) (D : Data n (tr.p n)) :
    muVec D (tr.β n) = colSub (Xmat D) (tr.S0 n) *ᵥ th0 D := by
  funext i
  have hz : ∀ j, j ∉ tr.S0 n → tr.β n j = 0 := by
    intro j hj
    by_contra h
    exact hj (by simp [TruthSeq.S0, h])
  have hpt : ∀ j : Fin (tr.p n),
      tr.β n j * (xcol D j i - xbar D j) = Xstd D i j * (dcol D j * tr.β n j) := by
    intro j
    by_cases hd : dcol D j = 0
    · have hx := eq_smean_of_ssd_zero (u := xcol D j) hn hd i
      have hx' : xcol D j i - xbar D j = 0 := by
        show xcol D j i - smean (xcol D j) = 0
        rw [hx, sub_self]
      rw [hx', hd]
      ring
    · unfold Xstd
      rw [div_mul_eq_mul_div, eq_div_iff hd]
      ring
  calc muVec D (tr.β n) i = ∑ j ∈ tr.S0 n, tr.β n j * (xcol D j i - xbar D j) := by
        show ∑ j, tr.β n j * (xcol D j i - xbar D j) = _
        exact (Finset.sum_subset (Finset.subset_univ _) fun j _ hj => by rw [hz j hj, zero_mul]).symm
    _ = ∑ j : tr.S0 n, tr.β n j * (xcol D j i - xbar D j) :=
        (Finset.sum_coe_sort (s := tr.S0 n) (f := fun j => tr.β n j * (xcol D j i - xbar D j))).symm
    _ = (colSub (Xmat D) (tr.S0 n) *ᵥ th0 D) i := by
        simp only [Matrix.mulVec, dotProduct, colSub, Matrix.submatrix_apply, id_eq, Xmat, Matrix.of_apply,
          th0, thetaVec]
        exact Finset.sum_congr rfl fun j _ => hpt j

end Decomp

/-! ## Deterministic facts (D1)–(D4), (0.1) for the concrete quantities -/

section Det

variable {tr : TruthSeq} {n : ℕ}

lemma QF_decomp (hn : 1 ≤ n) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) :
    QF D S = LkF D S + 2 * crF D S + e2F D - eMeF D S := by
  have hJ := Qscore_eq_J_at_min hn (colSub (Xmat D) S) (ycV D)
  have hY : ycV D - colSub (Xmat D) S *ᵥ slabMean n (colSub (Xmat D) S) (ycV D) = rV D S + resC (tr := tr) D := by
    have h := ycV_eq hn D
    unfold rV
    linear_combination h
  unfold QF LkF crF e2F
  rw [hJ, hY]
  unfold penQ
  simp only [add_dotProduct, dotProduct_add, dotProduct_comm (resC (tr := tr) D) (rV D S)]
  ring

lemma eMeF_nonneg (hn : 1 ≤ n) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : 0 ≤ eMeF D S := by
  have h := dot_McSmooth_nonneg hn one_pos (colSub (Xmat D) S) (resC (tr := tr) D)
  rw [McSmooth_one hn] at h
  exact h

lemma PeF_nonneg (D : Data n (tr.p n)) (T : Finset (Fin (tr.p n))) : 0 ≤ PeF D T := dotSelfNN _

lemma eMeF_le (hn : 1 ≤ n) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : eMeF D S ≤ PeF D S := by
  have h := D1_upper hn (Xmat D) S (resC (tr := tr) D)
  have h1 : (n : ℝ) / (n + 1) ≤ 1 := by
    rw [div_le_one (by positivity : (0 : ℝ) < (n : ℝ) + 1)]
    linarith
  have hP := PeF_nonneg D S
  calc eMeF D S ≤ (n : ℝ) / (n + 1) * PeF D S := h
    _ ≤ 1 * PeF D S := mul_le_mul_of_nonneg_right h1 hP
    _ = PeF D S := one_mul _

lemma QF_nonneg (hn : 1 ≤ n) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : 0 ≤ QF D S :=
  Qscore_nonneg hn _ _

lemma QF_mono (hn : 1 ≤ n) (D : Data n (tr.p n)) {S S' : Finset (Fin (tr.p n))} (h : S ⊆ S') :
    QF D S' ≤ QF D S :=
  Qscore_antitone_cols hn (Xmat D) h (ycV D)

lemma QF_sup (hn : 2 ≤ n) (D : Data n (tr.p n)) {S : Finset (Fin (tr.p n))} (hS : tr.S0 n ⊆ S) :
    e2F D - PeF D S ≤ QF D S := by
  have hn1 : 1 ≤ n := by omega
  have h := Qscore_ge_proj hn1 (colSub (Xmat D) S) (ycV D)
  have hP : colProj (colSub (Xmat D) S) *ᵥ muVec D (tr.β n) = muVec D (tr.β n) := by
    rw [muc_eq hn D]
    exact colProj_colSub_mulVec_of_subset (Xmat D) hS _
  have hYP : ycV D - colProj (colSub (Xmat D) S) *ᵥ ycV D =
      resC (tr := tr) D - colProj (colSub (Xmat D) S) *ᵥ resC (tr := tr) D := by
    rw [ycV_eq hn1 D, Matrix.mulVec_add, hP]
    abel
  rw [hYP] at h
  have hs := dot_self_split (colSub (Xmat D) S) (resC (tr := tr) D)
  unfold e2F PeF QF
  linarith

lemma penQ_nonneg (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : 0 ≤ penQ D S := by
  unfold penQ
  rw [quad_G1]
  exact div_nonneg (add_nonneg (dotSelfNN _) (dotSelfNN _)) (Nat.cast_nonneg _)

lemma rV_le_LkF (hn : 1 ≤ n) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) :
    rV D S ⬝ᵥ rV D S ≤ LkF D S := by
  unfold LkF
  linarith [penQ_nonneg D S, eMeF_nonneg hn D S]

lemma LkF_nonneg (hn : 1 ≤ n) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : 0 ≤ LkF D S :=
  le_trans (dotSelfNN _) (rV_le_LkF hn D S)

lemma LkF_empty (D : Data n (tr.p n)) : LkF D ∅ = mu2F D := by
  unfold LkF rV penQ eMeF mu2F
  rw [mulVec_emptyCols, sub_zero, Msmooth_emptyCols, dot_emptyIdx, zero_div, Matrix.zero_mulVec, dotProduct_zero,
    add_zero, add_zero, dotSelf_eq_sum_sq]

lemma PeF_empty (D : Data n (tr.p n)) : PeF D ∅ = 0 := by
  obtain ⟨θ, hθ⟩ := colProj_mulVec_mem (colSub (Xmat D) (∅ : Finset (Fin (tr.p n)))) (resC (tr := tr) D)
  unfold PeF
  rw [hθ, mulVec_emptyCols, dotProduct_zero]

lemma chi2F_nonneg (D : Data n (tr.p n)) (J : Finset (Fin (tr.p n))) : 0 ≤ chi2F D J := dotSelfNN _

/-- (N3′): `|eᵀ r_S| ≤ ‖P_{S∪S₀} e‖ √𝖫_S`, since `r_S ∈ col(X_{S∪S₀})`. -/
lemma N3F (hn : 2 ≤ n) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) :
    |crF D S| ≤ Real.sqrt (PeF D (S ∪ tr.S0 n)) * Real.sqrt (LkF D S) := by
  have hn1 : 1 ≤ n := by omega
  have hPr : colProj (colSub (Xmat D) (S ∪ tr.S0 n)) *ᵥ rV D S = rV D S := by
    unfold rV
    rw [Matrix.mulVec_sub, muc_eq hn D,
      colProj_colSub_mulVec_of_subset (Xmat D) (Finset.subset_union_right : tr.S0 n ⊆ S ∪ tr.S0 n) (th0 D),
      colProj_colSub_mulVec_of_subset (Xmat D) (Finset.subset_union_left : S ⊆ S ∪ tr.S0 n) _]
  have h1 : crF D S = (colProj (colSub (Xmat D) (S ∪ tr.S0 n)) *ᵥ resC (tr := tr) D) ⬝ᵥ rV D S := by
    unfold crF
    rw [colProj_dot_symm, hPr]
  have hr := rV_le_LkF hn1 D S
  rw [h1]
  refine (abs_dot_le' _ _).trans ?_
  exact mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hr) (Real.sqrt_nonneg _)

lemma ctrF_le (hn : 1 ≤ n) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) :
    ctrF D S ≤ 2 * PeF D S + 2 * LkF D S := by
  have h1 := rV_le_LkF hn D S
  have h2 := PeF_nonneg D S
  have h3 := LkF_nonneg hn D S
  unfold ctrF
  linarith

lemma mu2F_nonneg (D : Data n (tr.p n)) : 0 ≤ mu2F D := Finset.sum_nonneg fun i _ => sq_nonneg _

lemma th2F_nonneg (D : Data n (tr.p n)) : 0 ≤ th2F D := Finset.sum_nonneg fun i _ => sq_nonneg _

lemma DdF_ge_one (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : 1 ≤ DdF D S := one_le_Dfac n _

lemma DdF_le_pow (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : DdF D S ≤ ((n : ℝ) + 1) ^ S.card := by
  have h := Dfac_le_pow_card n (colSub (Xmat D) S)
  rw [Fintype.card_coe] at h
  exact h

lemma DdF_ratio (D : Data n (tr.p n)) {S T : Finset (Fin (tr.p n))} (h : S ⊆ T) :
    DdF D T / DdF D S ≤ ((n : ℝ) + 1) ^ (T.card - S.card) :=
  D2_det_ratio_le n (Xmat D) h

/-- (D4): `Q_{S₀} ≤ ‖e‖² + (‖μ‖² + ‖θ*‖²)/n` (the slab objective at `θ = θ*`). -/
lemma D4F (hn : 2 ≤ n) (D : Data n (tr.p n)) : QF D (tr.S0 n) ≤ e2F D + (mu2F D + th2F D) / n := by
  have hn1 : 1 ≤ n := by omega
  have hn0 : (0 : ℝ) < n := Nat.cast_pos.2 (by omega)
  have h := Qscore_le_J hn1 (colSub (Xmat D) (tr.S0 n)) (ycV D) (th0 D)
  have hY : ycV D - colSub (Xmat D) (tr.S0 n) *ᵥ th0 D = resC (tr := tr) D := by
    rw [ycV_eq hn1 D, ← muc_eq hn D]
    abel
  rw [hY, quad_G1, ← muc_eq hn D] at h
  have hth : th0 D ⬝ᵥ th0 D ≤ th2F D := by
    unfold th2F
    simp only [dotProduct, th0]
    rw [Finset.sum_coe_sort (s := tr.S0 n)
      (f := fun j => thetaVec D (tr.β n) j * thetaVec D (tr.β n) j)]
    refine (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
      fun j _ _ => mul_self_nonneg _).trans (le_of_eq ?_)
    simp only [sq]
  have hmu : muVec D (tr.β n) ⬝ᵥ muVec D (tr.β n) = mu2F D := dotSelf_eq_sum_sq _
  have hdiv : (muVec D (tr.β n) ⬝ᵥ muVec D (tr.β n) + th0 D ⬝ᵥ th0 D) / n ≤ (mu2F D + th2F D) / n :=
    div_le_div_of_nonneg_right (by linarith) hn0.le
  unfold QF e2F
  linarith

lemma e2F_eq (hn : 1 ≤ n) (D : Data n (tr.p n)) :
    e2F D = sEF D - n * resBar (tr := tr) D ^ 2 := by
  have hn0 : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (by omega)
  have h := mean_sq_sub_mean hn (resVec (tr := tr) D)
  have key : ∑ i, (resVec (tr := tr) D i - (n : ℝ)⁻¹ * ∑ j, resVec (tr := tr) D j) ^ 2 =
      (n : ℝ) * ((n : ℝ)⁻¹ * ∑ i, (resVec (tr := tr) D i - (n : ℝ)⁻¹ * ∑ j, resVec (tr := tr) D j) ^ 2) :=
    (mul_inv_cancel_left₀ hn0 _).symm
  have hs : (n : ℝ) * ((n : ℝ)⁻¹ * ∑ i, resVec (tr := tr) D i ^ 2) = ∑ i, resVec (tr := tr) D i ^ 2 :=
    mul_inv_cancel_left₀ hn0 _
  unfold e2F sEF resC resBar
  simp only [dotSelf_eq_sum_sq]
  rw [key, h, mul_sub, hs]

/-- (0.1): `(n - 1) s_y² = ‖μ‖² + 2 eᵀμ + ‖e‖²` (`cr_∅ = eᵀμ`). -/
lemma sy2F_eq (hn : 2 ≤ n) (D : Data n (tr.p n)) :
    ((n : ℝ) - 1) * sy2F D = mu2F D + 2 * crF D ∅ + e2F D := by
  have hn1 : 1 ≤ n := by omega
  have hY := ycV_dot hn D
  rw [ycV_eq hn1 D] at hY
  unfold sy2F crF rV mu2F e2F
  rw [mulVec_emptyCols, sub_zero, ← hY, ← dotSelf_eq_sum_sq (muVec D (tr.β n))]
  simp only [add_dotProduct, dotProduct_add, dotProduct_comm (muVec D (tr.β n)) (resC (tr := tr) D)]
  ring

alias DdF_le := DdF_le_pow
alias DdF_div_le := DdF_ratio
alias QF_S0_le := D4F

end Det

/-! ### (D3) for the padded size weight -/

section Prior

lemma wF_of_le {p k : ℕ} (h : k ≤ p) : wF p k = wPrior p k := by
  unfold wF
  rw [if_pos h]

lemma wF_pos {p : ℕ} (hp : 1 ≤ p) (k : ℕ) : 0 < wF p k := by
  unfold wF
  split_ifs with h
  · exact wPrior_pos p k (by omega)
  · exact one_pos

lemma wF_D3a {p k k' : ℕ} (hkk : k < k') (hk' : k' ≤ p) :
    wF p k / wF p k' ≤ (2 * (p : ℝ)) ^ (k' - k) := by
  rw [wF_of_le (show k ≤ p by omega), wF_of_le hk']
  exact wPrior_div_le_pow hkk.le hk'

lemma wF_D3b {p s0 j : ℕ} (hj : 1 ≤ j) (hsj : s0 + j ≤ p) :
    (Nat.choose (p - s0) j : ℝ) * (wF p (s0 + j) / wF p s0) ≤ 2 * ((j : ℝ) + 1) ^ s0 * (1 / 2) ^ j := by
  rw [wF_of_le hsj, wF_of_le (show s0 ≤ p by omega)]
  obtain ⟨h1, h2⟩ := lem_prior_e hj hsj
  rw [one_div]
  exact h1.trans h2

lemma wF_D3c {p s0 : ℕ} (hp : 1 ≤ p) (hs : s0 ≤ p) : 1 / wF p s0 ≤ 2 * (2 * (p : ℝ)) ^ s0 := by
  rw [wF_of_le hs]
  have h := wPrior_ge hp (by omega : s0 ≤ 2 * p - 1)
  have ha : 0 < 1 / (2 * (2 * (p : ℝ)) ^ s0) := by positivity
  calc 1 / wPrior p s0 ≤ 1 / (1 / (2 * (2 * (p : ℝ)) ^ s0)) := one_div_le_one_div_of_le ha h
    _ = 2 * (2 * (p : ℝ)) ^ s0 := one_div_one_div _

lemma wF_D3d {p : ℕ} (hp : 1 ≤ p) : ∑ S : Finset (Fin p), wF p S.card = 1 := by
  have hc : ∀ S : Finset (Fin p), S.card ≤ p := fun S =>
    (Finset.card_le_univ S).trans_eq (Fintype.card_fin p)
  rw [Finset.sum_congr rfl fun S _ => wF_of_le (hc S)]
  exact sum_wPrior_subsets_eq_one hp

end Prior

/-! ## Noise and score bounds -/

section Prob

variable {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)} {Pd : ∀ n, Measure (Data n (tr.p n))}
  {n : ℕ}

lemma candRes_mgf (hσ : tr.σ n = 1) {K : ℝ} (hres : SubGaussianResidual tr Q K) (t : ℝ) :
    ∫⁻ z, ENNReal.ofReal (Real.exp (t * candRes tr n z)) ∂(Q n) ≤
      ENNReal.ofReal (Real.exp (K ^ 2 * t ^ 2 / 2)) := by
  have e : ∀ z, stdRes tr n z = candRes tr n z := fun z => by rw [stdRes, hσ, div_one]
  have h := hres.mgf_le n t
  simp only [e] at h
  exact h

lemma candRes_sq_int (hCP : CandidateProjection tr Q Pd) (hσ : tr.σ n = 1) :
    ∫ z, candRes tr n z ^ 2 ∂(Q n) = 1 := by
  rw [hCP.res_var_eq n, hσ, one_pow]

/-- Lemma B(b) for `ε` (`(N1′)`, first half). -/
lemma Bb_conc (hCP : CandidateProjection tr Q Pd) (hσ : tr.σ n = 1) {K : ℝ} (hK : 1 ≤ K)
    (hres : SubGaussianResidual tr Q K) (hn : 1 ≤ n) (τ : ℝ) (hτ : 0 < τ) (hτ1 : τ ≤ 1) :
    Pd n {ω | τ ≤ |sEF (tr := tr) ω / n - 1|} ≤
      ENNReal.ofReal (2 * Real.exp (-(n * τ ^ 2 / (640 * K ^ 4)))) := by
  haveI := hCP.Q_prob n
  have hn0 : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (by omega)
  have e : ∀ ω : Data n (tr.p n),
      sEF (tr := tr) ω / n - 1 = (n : ℝ)⁻¹ * ∑ i, (candRes tr n (ω i) ^ 2 - 1) := by
    intro ω
    simp only [sEF, resVec, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul, mul_one]
    rw [mul_sub, inv_mul_cancel₀ hn0, div_eq_inv_mul]
  have hset : {ω : Data n (tr.p n) | τ ≤ |sEF (tr := tr) ω / n - 1|} =
      {ω | τ ≤ |(n : ℝ)⁻¹ * ∑ i, (candRes tr n (ω i) ^ 2 - 1)|} := by
    ext ω
    simp only [Set.mem_setOf_eq, e ω]
  rw [hset, hCP.law n]
  exact P1Bridge.lemBHyp_holds.sq_tail (Q n) (candRes tr n) K measurable_candRes hK
    (candRes_sq_int hCP hσ) (candRes_mgf hσ hres) n τ hτ hτ1

/-- Lemma B(c) for `ε` (`(N1′)`, second half). -/
lemma Bc_conc (hCP : CandidateProjection tr Q Pd) (hσ : tr.σ n = 1) {K : ℝ} (hK : 1 ≤ K)
    (hres : SubGaussianResidual tr Q K) (τ : ℝ) (hτ : 0 < τ) :
    Pd n {ω | τ ≤ |resBar (tr := tr) ω|} ≤ ENNReal.ofReal (2 * Real.exp (-(n * τ ^ 2 / (2 * K ^ 2)))) := by
  haveI := hCP.Q_prob n
  rw [hCP.law n]
  exact P1Bridge.lemBHyp_holds.mean_tail (Q n) (candRes tr n) K measurable_candRes hK
    (candRes_sq_int hCP hσ) (candRes_mgf hσ hres) n τ hτ

/-- `ℰ₃(q, δ)` is monotone in `δ`. -/
lemma E3_mono {q : ℕ} {δ δ' : ℝ} {D : Data n (tr.p n)} (hle : δ ≤ δ') (hE : EventE3 tr n q δ D) :
    EventE3 tr n q δ' D := by
  intro w hw
  obtain ⟨h1, h2⟩ := hE w hw
  have hv : 0 ≤ variance (tr.wz n w) (tr.Px n) := variance_nonneg _ _
  exact ⟨h1.trans (mul_le_mul_of_nonneg_right hle hv),
    h2.trans (mul_le_mul_of_nonneg_right hle (Real.sqrt_nonneg _))⟩

/-- On `ℰ₃(q, δ)` with `q ≥ 1`, `δ ≥ 0` (test with a single standardised coordinate). -/
lemma delta_nonneg_of_E3 {q : ℕ} {δ : ℝ} {D : Data n (tr.p n)} (hq : 1 ≤ q) (hp : 1 ≤ tr.p n)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    (hE : EventE3 tr n q δ D) : 0 ≤ δ := by
  classical
  obtain ⟨h1, -⟩ := hE (Pi.single ⟨0, hp⟩ 1) (by rw [card_single]; exact hq)
  rw [variance_zeta hL2 hvar] at h1
  have h2 : 0 ≤ δ * 1 := (abs_nonneg _).trans h1
  linarith

lemma WTF_union_eq_add_WJF (hPD : CorrPosDefHyp tr) (D : Data n (tr.p n)) {J : Finset (Fin (tr.p n))}
    (hJ : Disjoint J (tr.S0 n)) :
    WTF (tr := tr) D (tr.S0 n ∪ J) = WTF (tr := tr) D (tr.S0 n) + WJF (tr := tr) D J :=
  scoreSum_union_sq_eq hPD (tr.S0 n) J D

lemma WJF_le_WTF_union (hPD : CorrPosDefHyp tr) (D : Data n (tr.p n)) {J : Finset (Fin (tr.p n))}
    (hJ : Disjoint J (tr.S0 n)) : WJF (tr := tr) D J ≤ WTF (tr := tr) D (tr.S0 n ∪ J) :=
  scoreSum_cond_sq_le_union hPD (tr.S0 n) J D

/-- Net tail for the full whitened score on a nonempty candidate set. -/
lemma SCnetT_of (P : P1Par) (hPD : CorrPosDefHyp tr) (hCP : CandidateProjection tr Q Pd)
    (hσ : tr.σ n = 1) (hn : 1 ≤ n) (hSG : SubGaussianWin tr P.L (P.q n) n)
    (hR2 : ScoreVarWin tr Q P.vk (P.q n) n) (hres : SubGaussianResidual tr Q P.K)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (T : Finset (Fin (tr.p n))) (hT1 : 1 ≤ T.card) (hTq : T.card ≤ P.q n)
    (x : ℝ) (hx : 0 < x) (hxn : Real.sqrt (2 * x) ≤ Real.sqrt n / (4 * P.bS)) :
    Pd n {D | 8 * P.vk * x < WTF (tr := tr) D T} ≤
      ENNReal.ofReal (5 ^ T.card * Real.exp (-x + 9 * P.bS ^ 3 * x ^ (3 / 2 : ℝ) / Real.sqrt n)) :=
  lemSC_net_tail P1Bridge.lemBHyp_holds P1Bridge.sphereNetHyp_holds hCP hσ P.hL P.hK P.hvk1 hn
    hSG hR2 hres hL2 (uBlock_whitened (hPD n T)) hTq hT1 hx hxn

/-- Critical truncated moment for the conditional score on `J` given the true support. -/
lemma SCcritJ_of (P : P1Par) (hPD : CorrPosDefHyp tr) (hCP : CandidateProjection tr Q Pd)
    (hσ : tr.σ n = 1) (hn : 1 ≤ n) (hSG : SubGaussianWin tr P.L (P.q n) n)
    (hR2 : ScoreVarWin tr Q P.vk (P.q n) n) (hres : SubGaussianResidual tr Q P.K)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (J : Finset (Fin (tr.p n))) (hJ : Disjoint J (tr.S0 n)) (hJ1 : 1 ≤ J.card)
    (hJq : (tr.S0 n ∪ J).card ≤ P.q n) (R : ℝ) (hR0 : 0 ≤ R)
    (hRd : 4 * (J.card : ℝ) ≤ R ^ 2) (hRn : 16 * P.bS * R ≤ Real.sqrt n) :
    ∫⁻ D, (if WJF (tr := tr) D J ≤ R ^ 2 then ENNReal.ofReal (Real.exp (WJF D J / (2 * P.vk))) else 0) ∂(Pd n) ≤
      ENNReal.ofReal (2 * Real.exp (24 * P.bS ^ 3 * R ^ 3 / Real.sqrt n) *
        (4 * Real.exp 1 * R ^ 2 / J.card) ^ ((J.card : ℝ) / 2)) := by
  let d := ((tr.S0 n ∪ J) \ tr.S0 n).card
  have hd : d = J.card := congrArg Finset.card (Finset.union_sdiff_cancel_left hJ.symm)
  have hd1 : 1 ≤ d := by simpa only [hd] using hJ1
  have hdR : 4 * (d : ℝ) ≤ R ^ 2 := by simpa only [hd] using hRd
  calc
    _ ≤ ENNReal.ofReal (2 * Real.exp (24 * P.bS ^ 3 * R ^ 3 / Real.sqrt n) *
          (4 * Real.exp 1 * R ^ 2 / d) ^ ((d : ℝ) / 2)) :=
      lemSC_crit_mgf P1Bridge.lemBHyp_holds hCP hσ P.hL P.hK P.hvk1 hn hSG hR2 hres hL2
        (uCondBlock_whitened (Aset := tr.S0 n) (hPD n (tr.S0 n ∪ J))) hJq hd1 hR0 hdR hRn
    _ = _ := by rw [hd]

lemma WJF_meas (J : Finset (Fin (tr.p n))) : Measurable fun D : Data n (tr.p n) => WJF D J := by
  have hWm := measurable_scoreSum (uCondBlock tr n (tr.S0 n) (tr.S0 n ∪ J))
  unfold WJF
  simp only [dotProduct]
  exact Finset.measurable_sum _ fun k _ =>
    ((measurable_pi_apply k).comp hWm).mul ((measurable_pi_apply k).comp hWm)

lemma WTF_nonneg (D : Data n (tr.p n)) (T : Finset (Fin (tr.p n))) : 0 ≤ WTF D T := dotSelfNN _

lemma WJF_nonneg (D : Data n (tr.p n)) (J : Finset (Fin (tr.p n))) : 0 ≤ WJF D J := dotSelfNN _

lemma WTF_empty (D : Data n (tr.p n)) : WTF D ∅ = 0 := by
  unfold WTF
  simp only [dotProduct, Finset.card_empty]
  exact Fintype.sum_empty _

end Prob

/-! ## Design-event facts on `ℰ₃` -/

section Design

variable {tr : TruthSeq} {n : ℕ}

lemma noexc_of (hn : 1 ≤ n) (hp2 : 2 ≤ tr.p n) {D : Data n (tr.p n)} (hpret : pret D = tr.p n)
    (hsy : 0 < sy2F D) : ¬ excF D := by
  rintro (hex | hex)
  · rcases hex with h | h
    · rw [hpret] at h
      omega
    · have h0 : sy D = 0 := ssd_eq_zero_of_const hn h
      unfold sy2F at hsy
      rw [h0] at hsy
      norm_num at hsy
  · exact hex hpret

/-- (D10) for the concrete quantities, with `‖y_c‖² = (n - 1) s_y²`. -/
lemma D10F (hn : 2 ≤ n) {q : ℕ} {g : ℝ} (hg : 0 < g) (D : Data n (tr.p n)) (hFW : FW (Xmat D) q g)
    (hs0q : (tr.S0 n).card ≤ q) (J : Finset (Fin (tr.p n))) :
    QF D (tr.S0 n) - QF D (tr.S0 n ∪ J) ≤
      n / ((n : ℝ) + 1) * (chi2F D J + ((n : ℝ) - 1) * sy2F D / (((n : ℝ) + 1) * g)) := by
  have hn1 : 1 ≤ n := by omega
  have hnR : (1 : ℝ) ≤ n := by exact_mod_cast hn1
  have hS : tr.S0 n ⊆ tr.S0 n ∪ J := Finset.subset_union_left
  have hfloor : tr.S0 n = ∅ ∨
      g ≤ lambdaMin ((colSub (Xmat D) (tr.S0 n))ᵀ * colSub (Xmat D) (tr.S0 n)) := by
    rcases (tr.S0 n).eq_empty_or_nonempty with h | h
    · exact Or.inl h
    · exact Or.inr (hFW _ h hs0q)
  have h := SmcBvs.D10 hn1 hg (Xmat D) hS hfloor (muVec D (tr.β n)) (resC (tr := tr) D) (ycV D) (th0 D)
    (muc_eq hn D) (ycV_eq hn1 D)
  have hng : (0 : ℝ) < ((n : ℝ) + 1) * g := mul_pos (by positivity) hg
  refine h.trans (mul_le_mul_of_nonneg_left (add_le_add (le_of_eq ?_) ?_) (by positivity))
  · rw [Matrix.sub_mulVec]
    rfl
  · split_ifs with h0
    · exact div_nonneg (mul_nonneg (by linarith) (sq_nonneg _)) hng.le
    · rw [ycV_dot hn D]
      exact le_rfl

lemma PRT_of (hPD : CorrPosDefHyp tr) {q : ℕ} {δ : ℝ} {D : Data n (tr.p n)} (hn : 3 ≤ n) (hq : 1 ≤ q)
    (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 8) (hE : EventE3 tr n q δ D)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    (T : Finset (Fin (tr.p n))) (hTq : T.card ≤ q) :
    PeF D T ≤ (1 + 5 * δ) * (Real.sqrt (WTF D T) + δ * Real.sqrt n * |resBar (tr := tr) D|) ^ 2 := by
  have h := lemPR_full hPD hn hq hδ0 hδ1 hE hL2 hvar hTq
  rw [mul_assoc δ]
  exact h

lemma PRJ_of (hPD : CorrPosDefHyp tr) {q : ℕ} {δ : ℝ} {D : Data n (tr.p n)} (hn : 3 ≤ n) (hq : 1 ≤ q)
    (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 8) (hE : EventE3 tr n q δ D)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    (J : Finset (Fin (tr.p n))) (hJq : (tr.S0 n ∪ J).card ≤ q) :
    chi2F D J ≤ (1 + 5 * δ) * (Real.sqrt (WJF D J) + 3 * δ * Real.sqrt (WTF D (tr.S0 n)) +
      2 * δ * Real.sqrt n * |resBar (tr := tr) D|) ^ 2 := by
  have h := lemPR hPD hn hq hδ0 hδ1 hE hL2 hvar (Finset.subset_union_left : tr.S0 n ⊆ tr.S0 n ∪ J) hJq
  rw [mul_assoc (2 * δ)]
  exact h

end Design

/-- Design consequences of the row event used in the selection bound. -/
theorem mkRow_E0 {P : P1Par} {tr : TruthSeq} {n : ℕ} {δ : ℝ} {D : Data n (tr.p n)}
    (hn : 3 ≤ n) (hq : 1 ≤ P.q n) (hs0q : (tr.S0 n).card ≤ P.q n)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    (hA5 : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → T.card ≤ P.q n →
             P.cψ ≤ n * lambdaMin (corrMat tr n T))
    (hSNR : BoundedSNR tr P.κbar)
    (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 8) (hE : EventE3 tr n (P.q n) δ D) :
    EdesPlus tr (P.q n) n D ∧ pret D = tr.p n ∧ FW (Xmat D) (P.q n) (p1_g0 P.cψ) := by
  let h := lemE3_ii_consequences hn hq hδ0 hδ1 P.hcψ P.hκbar.le hE hL2 hvar hA5 hs0q hSNR
  exact ⟨h.1, h.2.1, h.2.2.2.1⟩

/-! ## Onset for the design and score hypotheses -/

/-- From some `n_A` on: `n ≥ 3`, `log n ≥ 1`, `s ≤ c_w log n`, `q ≥ 1`, `s + m ≤ q` for `m ≤ c_w log n`, and A4,
(R2), A5 hold on all sets of at most `q` candidates (onsets at `c = c_w + s + 1`). -/
theorem exists_nA (P : P1Par) (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (hsg : SubGaussian tr P.L) (hnnc : NoNearCollinearity tr P.cψ) (hsv : BoundedScoreVar tr Q P.vk) :
    ∃ nA : ℕ, ∀ n : ℕ, nA ≤ n →
      3 ≤ n ∧ 1 ≤ Real.log n ∧ (P.s : ℝ) ≤ P.cw * Real.log n ∧ 1 ≤ P.q n ∧
      (∀ m : ℕ, (m : ℝ) ≤ P.cw * Real.log n → P.s + m ≤ P.q n) ∧
      SubGaussianWin tr P.L (P.q n) n ∧ ScoreVarWin tr Q P.vk (P.q n) n ∧
      (∀ T : Finset (Fin (tr.p n)), T.Nonempty → T.card ≤ P.q n →
        P.cψ ≤ n * lambdaMin (corrMat tr n T)) := by
  have hcw := P.hcw
  have hs0 : (0 : ℝ) ≤ P.s := Nat.cast_nonneg _
  set c : ℝ := P.cw + P.s + 1 with hc
  have hc0 : 0 < c := by rw [hc]; linarith
  obtain ⟨n1, hn1⟩ := Filter.eventually_atTop.1 (P1D.ev_log_ge (max 1 (max ((P.s : ℝ) / P.cw) (1 / P.cw))))
  obtain ⟨n2, hn2⟩ := hsg.mgf_le c hc0
  obtain ⟨n3, hn3⟩ := hsv.score_var_le c hc0
  obtain ⟨n4, hn4⟩ := hnnc.lmin_ge c hc0
  refine ⟨max 3 (max n1 (max n2 (max n3 n4))), fun n hn => ?_⟩
  have h3 : 3 ≤ n := le_trans (le_max_left _ _) hn
  have hn1' : n1 ≤ n := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hn
  have hn2' : n2 ≤ n :=
    le_trans (le_trans (le_max_left _ _) (le_trans (le_max_right _ _) (le_max_right _ _))) hn
  have hn3' : n3 ≤ n := le_trans (le_trans (le_max_left _ _)
    (le_trans (le_max_right _ _) (le_trans (le_max_right _ _) (le_max_right _ _)))) hn
  have hn4' : n4 ≤ n := le_trans (le_trans (le_max_right _ _)
    (le_trans (le_max_right _ _) (le_trans (le_max_right _ _) (le_max_right _ _)))) hn
  have hlog := hn1 n hn1'
  have hl1 : 1 ≤ Real.log n := le_trans (le_max_left _ _) hlog
  have hls : (P.s : ℝ) / P.cw ≤ Real.log n :=
    le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hlog
  have hlc : 1 / P.cw ≤ Real.log n :=
    le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hlog
  have hl0 : 0 ≤ Real.log n := by linarith
  have hsl : (P.s : ℝ) ≤ P.cw * Real.log n := by
    rw [div_le_iff₀ hcw] at hls
    linarith
  have hcl : 1 ≤ P.cw * Real.log n := by
    rw [div_le_iff₀ hcw] at hlc
    linarith
  have hX0 : 0 ≤ (P.cw + P.s) * Real.log n := mul_nonneg (by linarith) hl0
  have hqle : (P.q n : ℝ) ≤ (P.cw + P.s) * Real.log n := Nat.floor_le hX0
  have hqc : (P.q n : ℝ) ≤ c * Real.log n :=
    hqle.trans (mul_le_mul_of_nonneg_right (by rw [hc]; linarith) hl0)
  have hslog : (P.s : ℝ) ≤ P.s * Real.log n := by nlinarith
  refine ⟨h3, hl1, hsl, ?_, ?_, ?_, ?_, ?_⟩
  · show 1 ≤ p1_q P.s P.cw n
    unfold p1_q
    apply Nat.le_floor
    push_cast
    nlinarith
  · intro m hm
    show P.s + m ≤ p1_q P.s P.cw n
    unfold p1_q
    apply Nat.le_floor
    push_cast
    nlinarith
  · intro t w hw
    exact hn2 n hn2' t w (le_trans (by exact_mod_cast hw) hqc)
  · intro w hw
    exact hn3 n hn3' w (le_trans (by exact_mod_cast hw) hqc)
  · intro T hT hTq
    exact hn4 n hn4' T hT (le_trans (by exact_mod_cast hTq) hqc)

/-- The row inputs for the data law at the given sample size. -/
theorem coreInputs_mkRow (P : P1Par) (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (Pd : ∀ n, Measure (Data n (tr.p n))) (n mbar : ℕ)
    (hCP : CandidateProjection tr Q Pd) (hσ : ∀ n, tr.σ n = 1) (hsg : SubGaussian tr P.L)
    (hsnr : BoundedSNR tr P.κbar) (hres : SubGaussianResidual tr Q P.K)
    (hn3 : 3 ≤ n) (hq1 : 1 ≤ P.q n) (hsmq : P.s + mbar ≤ P.q n)
    (hSG : SubGaussianWin tr P.L (P.q n) n) (hR2 : ScoreVarWin tr Q P.vk (P.q n) n)
    (hA5 : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → T.card ≤ P.q n →
      P.cψ ≤ n * lambdaMin (corrMat tr n T))
    (hp2 : 2 ≤ tr.p n) (hpA : (tr.p n : ℝ) ≤ (n : ℝ) ^ P.A) (hS0 : (tr.S0 n).card ≤ P.s)
    (hm1 : P.s ≤ mbar) (hm2 : (mbar : ℝ) ≤ P.cw * Real.log n) :
    P1CoreInputs P n (mkRow P tr n mbar hp2 hpA hS0 hm1 hm2 (Pd n)) := by
  have hn1 : 1 ≤ n := by omega
  have hn2 : 2 ≤ n := by omega
  have hp1 : 1 ≤ tr.p n := by omega
  have hL2 := hsg.memLp_two n
  have hvar := hsg.var_pos n
  have hPD : CorrPosDefHyp tr := P1Bridge.corrPosDefHyp_of_cp hCP
  have hs0q : (tr.S0 n).card ≤ P.q n := by omega
  have hunion : ∀ J : Finset (Fin (tr.p n)), J.card ≤ mbar → (tr.S0 n ∪ J).card ≤ P.q n :=
    fun J hJ => (Finset.card_union_le _ _).trans (by omega)
  exact
  { E3prob := fun t ht hδ =>
      lemE3_prob P1Bridge.lemBHyp_holds P1Bridge.sphereNetHyp_holds hPD hCP P.hL hn3 hq1 hp1 ht hSG hL2 hδ
    E3mono := fun δ δ' ω hle hE => E3_mono hle hE
    des := fun δ ω hδ hE => by
      have hδ0 : 0 ≤ δ := delta_nonneg_of_E3 hq1 hp1 hL2 hvar hE
      obtain ⟨-, hpret, -, hFW, hDG, hmu, hth⟩ :=
        lemE3_ii_consequences hn3 hq1 hδ0 hδ P.hcψ P.hκbar.le hE hL2 hvar hA5 hs0q hsnr
      exact
      { noexc := fun hsy => noexc_of hn1 hp2 hpret hsy
        DG := fun S J hd hSJ => hDG hd hSJ
        D10 := fun J _ _ => D10F hn2 P.g0_pos ω hFW hs0q J
        E := by
          have h := hmu
          rw [hσ n, one_pow, mul_one] at h
          exact h
        C := by
          have h := hth
          rw [hσ n, one_pow, mul_one] at h
          exact h
        PRT := fun T _ hTq => PRT_of hPD hn3 hq1 hδ0 hδ hE hL2 hvar T hTq
        PRJ := fun J _ _ hJq => PRJ_of hPD hn3 hq1 hδ0 hδ hE hL2 hvar J hJq }
    Bb := fun τ hτ hτ1 => Bb_conc hCP (hσ n) P.hK hres hn1 τ hτ hτ1
    Bc := fun τ hτ => Bc_conc hCP (hσ n) P.hK hres τ hτ
    SCnetT := fun T hT1 hTq => SCnetT_of P hPD hCP (hσ n) hn1 hSG hR2 hres hL2 T hT1 hTq
    SCcritJ := fun J hJ hJ1 hJm =>
      SCcritJ_of P hPD hCP (hσ n) hn1 hSG hR2 hres hL2 J hJ hJ1 (hunion J hJm)
    WJ_le_WT := fun ω J hJ => WJF_le_WTF_union hPD ω hJ
    WJmeas := fun J => WJF_meas J
    WT_nn := fun ω T => WTF_nonneg ω T
    WT_empty := fun ω => WTF_empty ω
    WJ_nn := fun ω J => WJF_nonneg ω J
    Qdecomp := fun ω S => QF_decomp hn1 ω S
    eMe_nn := fun ω S => eMeF_nonneg hn1 ω S
    eMe_le := fun ω S => eMeF_le hn1 ω S
    Q_nn := fun ω S => QF_nonneg hn1 ω S
    Qmono := fun ω S S' h => QF_mono hn1 ω h
    Qsup := fun ω S h => QF_sup hn2 ω h
    Lk_nn := fun ω S => LkF_nonneg hn1 ω S
    Lk_empty := fun ω => LkF_empty ω
    N3 := fun ω S => N3F hn2 ω S
    Pe_nn := fun ω T => PeF_nonneg ω T
    Pe_empty := fun ω => PeF_empty ω
    chi2_nn := fun ω J => chi2F_nonneg ω J
    ctr_le := fun ω S => ctrF_le hn1 ω S
    mu2_nn := fun ω => mu2F_nonneg ω
    th2_nn := fun ω => th2F_nonneg ω
    D2a := fun ω S => DdF_ge_one ω S
    D2b := fun ω S => DdF_le_pow ω S
    D2c := fun ω S T h => DdF_ratio ω h
    w_pos := fun k => wF_pos hp1 k
    D3a := fun k k' hkk hk' => wF_D3a hkk hk'
    D3b := fun j hj hsj => wF_D3b hj hsj
    D3c := by
      show 1 / wF (tr.p n) (tr.S0 n).card ≤ 2 * (2 * (tr.p n : ℝ)) ^ (tr.S0 n).card
      exact wF_D3c hp1 ((Finset.card_le_univ _).trans_eq (Fintype.card_fin _))
    D3d := wF_D3d hp1
    D4 := fun ω => D4F hn2 ω
    e2_eq := fun ω => e2F_eq hn1 ω
    sy2_eq := fun ω => sy2F_eq hn2 ω }

end SmcBvs.Cor2G.P1Inst
