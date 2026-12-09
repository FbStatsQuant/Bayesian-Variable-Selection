import SmcBvs.LinAlg.Spectral
import SmcBvs.LinAlg.Net
import SmcBvs.Model.Truth
import SmcBvs.Model.Data
import SmcBvs.Assumptions.Basic

/-!
# L-DES, deterministic parts of B2 (a)–(d), (e) second sentence (`shared/L-DES.md` §3–§5; `B2.md`)

Everything here is deterministic: the design event is a hypothesis, and the probability bounds (B1,
B2-core tails, B2(e) first sentence) live elsewhere.
-/

set_option linter.unusedSectionVars false
noncomputable section
open Matrix Finset

namespace SmcBvs

/-- `1 ≤ log n` for `n ≥ 3` (the one copy, used by Thm 1 and Thm 2). -/
lemma log_ge_one {n : ℕ} (hn : 3 ≤ n) : 1 ≤ Real.log n := by
  have h3 : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have : 1 < Real.log 3 := by
    rw [Real.lt_log_iff_exp_lt (by norm_num)]
    have := Real.exp_one_lt_d9; linarith
  linarith [Real.log_le_log (by norm_num) h3]

/-! ## The window `q_n` and the cutoff `m_n` -/

section Window

/-- The window constant `C_q = 2(s(A+2)+4)/log 2` (`STATEMENT.md:168`). -/
def Cq (s : ℕ) (A : ℝ) : ℝ := 2 * ((s : ℝ) * (A + 2) + 4) / Real.log 2

/-- The window `q_n(M) = min{p, ⌈C_q M log n⌉}` (`STATEMENT.md:168`). -/
def qwin (n p s : ℕ) (A M : ℝ) : ℕ := min p ⌈Cq s A * M * Real.log n⌉₊

/-- The cutoff `m_n(t) = min{K, s₀ + ⌈(s₀ log(2p) + ((s₀+2)/2) log(n+1) + 3t)/log 2⌉}`
(`W3-DIST/STATEMENT.md:62`, `B2.md:35`), with `K` the model-size cap. -/
def mcut (n p s₀ K : ℕ) (t : ℝ) : ℕ :=
  min K (s₀ + ⌈((s₀ : ℝ) * Real.log (2 * p) + (((s₀ : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1)
    + 3 * t) / Real.log 2⌉₊)

lemma mcut_mono (n p s₀ K : ℕ) {t t' : ℝ} (h : t ≤ t') : mcut n p s₀ K t ≤ mcut n p s₀ K t' := by
  unfold mcut
  have hl : 0 < Real.log 2 := Real.log_pos (by norm_num)
  refine min_le_min le_rfl (Nat.add_le_add_left (Nat.ceil_mono ?_) _)
  exact div_le_div_of_nonneg_right (by linarith) hl.le

/-- **B2(d), the arithmetic core** (`B2.md` l.76–88; `L-DES.md` §4, (W)):
`m_n(M log n) + s ≤ ⌈C_q M log n⌉` for `n ≥ 2`, `M ≥ 1`, `A ≥ 1`, `2 ≤ p ≤ n^A`, `s₀ ≤ s`, any cap `K`.
The source's bracket `(2sA+4s+5)M − (sA+s+2) ≥ sA+3s+3` is the step `hbr` below. -/
theorem window_arith (n p s s₀ K : ℕ) (A M : ℝ) (hn : 2 ≤ n) (hA : 1 ≤ A) (hM : 1 ≤ M)
    (hp2 : 2 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A) (hs : s₀ ≤ s) :
    ((mcut n p s₀ K (M * Real.log n) + s : ℕ) : ℝ) ≤ (⌈Cq s A * M * Real.log n⌉₊ : ℝ) := by
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  set L := Real.log n with hL
  have hLge : Real.log 2 ≤ L := Real.log_le_log (by norm_num) hn2
  have hLpos : 0 < L := lt_of_lt_of_le hl2 hLge
  have hs0 : (s₀ : ℝ) ≤ s := by exact_mod_cast hs
  have hs0n : (0 : ℝ) ≤ s₀ := Nat.cast_nonneg _
  have hsn : (0 : ℝ) ≤ s := Nat.cast_nonneg _
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (by omega : 0 < p)
  -- log p ≤ A log n
  have hlogp : Real.log p ≤ A * L := by
    have := Real.log_le_log hp0 hpA
    rwa [Real.log_rpow (by linarith)] at this
  have hlog2p : Real.log (2 * p) ≤ Real.log 2 + A * L := by
    rw [Real.log_mul (by norm_num) hp0.ne']; linarith
  have hlog2p0 : 0 ≤ Real.log (2 * (p : ℝ)) :=
    Real.log_nonneg (by have : (2 : ℝ) ≤ p := by exact_mod_cast hp2
                        linarith)
  have hlogn1 : Real.log ((n : ℝ) + 1) ≤ 2 * L := by
    have h1 : ((n : ℝ) + 1) ≤ (n : ℝ) ^ 2 := by nlinarith
    have h2 := Real.log_le_log (by linarith) h1
    rw [Real.log_pow] at h2
    simpa using h2
  -- the numerator N
  set N : ℝ := (s₀ : ℝ) * Real.log (2 * p) + (((s₀ : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1)
    + 3 * (M * L) with hN
  have hN0 : 0 ≤ N := by
    have : 0 ≤ (((s₀ : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1) :=
      mul_nonneg (by positivity) (Real.log_nonneg (by linarith))
    have : 0 ≤ 3 * (M * L) := by positivity
    have : 0 ≤ (s₀ : ℝ) * Real.log (2 * p) := mul_nonneg hs0n hlog2p0
    linarith
  have hNle : N ≤ (s : ℝ) * Real.log 2 + ((s : ℝ) * A + s + 2 + 3 * M) * L := by
    have e1 : (s₀ : ℝ) * Real.log (2 * p) ≤ (s : ℝ) * (Real.log 2 + A * L) :=
      calc (s₀ : ℝ) * Real.log (2 * p) ≤ (s : ℝ) * Real.log (2 * p) :=
            mul_le_mul_of_nonneg_right hs0 hlog2p0
        _ ≤ _ := mul_le_mul_of_nonneg_left hlog2p hsn
    have e2 : (((s₀ : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1) ≤ ((s : ℝ) + 2) * L := by
      calc (((s₀ : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1)
          ≤ (((s : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1) :=
            mul_le_mul_of_nonneg_right (by linarith) (Real.log_nonneg (by linarith))
        _ ≤ (((s : ℝ) + 2) / 2) * (2 * L) :=
            mul_le_mul_of_nonneg_left hlogn1 (by positivity)
        _ = ((s : ℝ) + 2) * L := by ring
    rw [hN]; nlinarith
  -- ceiling
  have hceil : (⌈N / Real.log 2⌉₊ : ℝ) ≤ N / Real.log 2 + 1 :=
    (Nat.ceil_lt_add_one (div_nonneg hN0 hl2.le)).le
  have hmc : ((mcut n p s₀ K (M * L) : ℕ) : ℝ) ≤ (s₀ : ℝ) + (N / Real.log 2 + 1) := by
    have : mcut n p s₀ K (M * L) ≤ s₀ + ⌈N / Real.log 2⌉₊ := min_le_right _ _
    have h' : ((mcut n p s₀ K (M * L) : ℕ) : ℝ) ≤ ((s₀ + ⌈N / Real.log 2⌉₊ : ℕ) : ℝ) :=
      by exact_mod_cast this
    push_cast at h'
    linarith
  have hbr : (3 * (s : ℝ) + 1) * Real.log 2
      ≤ (((2 * (s : ℝ) * A + 4 * s + 5) * M - ((s : ℝ) * A + s + 2))) * L := by
    have hsA : 0 ≤ (s : ℝ) * A := mul_nonneg hsn (by linarith)
    have hb : (s : ℝ) * A + 3 * s + 3 ≤ (2 * (s : ℝ) * A + 4 * s + 5) * M - ((s : ℝ) * A + s + 2) := by
      nlinarith [mul_nonneg (by positivity : (0 : ℝ) ≤ 2 * (s : ℝ) * A + 4 * s + 5) (sub_nonneg.mpr hM)]
    have hb0 : 0 ≤ (s : ℝ) * A + 3 * s + 3 := by positivity
    calc (3 * (s : ℝ) + 1) * Real.log 2 ≤ (3 * (s : ℝ) + 3) * Real.log 2 :=
          mul_le_mul_of_nonneg_right (by linarith) hl2.le
      _ ≤ ((s : ℝ) * A + 3 * s + 3) * Real.log 2 :=
          mul_le_mul_of_nonneg_right (by linarith) hl2.le
      _ ≤ ((s : ℝ) * A + 3 * s + 3) * L := mul_le_mul_of_nonneg_left hLge hb0
      _ ≤ _ := mul_le_mul_of_nonneg_right hb hLpos.le
  -- combine
  have hmain : ((mcut n p s₀ K (M * L) : ℕ) : ℝ) + s ≤ Cq s A * M * L := by
    have h3 : N / Real.log 2 ≤ (s : ℝ) + ((s : ℝ) * A + s + 2 + 3 * M) * L / Real.log 2 := by
      rw [div_le_iff₀ hl2]
      calc N ≤ _ := hNle
        _ = ((s : ℝ) + ((s : ℝ) * A + s + 2 + 3 * M) * L / Real.log 2) * Real.log 2 := by
          field_simp
    have h4 : (3 * (s : ℝ) + 1) + ((s : ℝ) * A + s + 2 + 3 * M) * L / Real.log 2
        ≤ Cq s A * M * L := by
      unfold Cq
      rw [← sub_nonneg]
      have : 2 * ((s : ℝ) * (A + 2) + 4) / Real.log 2 * M * L
          - ((3 * (s : ℝ) + 1) + ((s : ℝ) * A + s + 2 + 3 * M) * L / Real.log 2)
          = ((((2 * (s : ℝ) * A + 4 * s + 5) * M - ((s : ℝ) * A + s + 2))) * L
              - (3 * (s : ℝ) + 1) * Real.log 2) / Real.log 2 := by
        field_simp; ring
      rw [this]
      exact div_nonneg (by linarith) hl2.le
    linarith
  calc ((mcut n p s₀ K (M * Real.log n) + s : ℕ) : ℝ) = ((mcut n p s₀ K (M * L) : ℕ) : ℝ) + s := by
        push_cast; rfl
    _ ≤ Cq s A * M * L := hmain
    _ ≤ _ := Nat.le_ceil _

/-- **B2(d), consequence** (`B2.md` l.86–88; `L-DES.md` §3 (W)): for `t ≤ M log n`,
`min{m_n(t) + s₀, p} ≤ q_n(M)`. -/
theorem window_min_le (n p s s₀ K : ℕ) (A M t : ℝ) (hn : 2 ≤ n) (hA : 1 ≤ A) (hM : 1 ≤ M)
    (hp2 : 2 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A) (hs : s₀ ≤ s) (ht : t ≤ M * Real.log n) :
    min (mcut n p s₀ K t + s₀) p ≤ qwin n p s A M := by
  have h1 := window_arith n p s s₀ K A M hn hA hM hp2 hpA hs
  have h2 : mcut n p s₀ K t ≤ mcut n p s₀ K (M * Real.log n) := mcut_mono n p s₀ K ht
  have h3 : mcut n p s₀ K t + s₀ ≤ ⌈Cq s A * M * Real.log n⌉₊ := by
    have : ((mcut n p s₀ K t + s₀ : ℕ) : ℝ) ≤ (⌈Cq s A * M * Real.log n⌉₊ : ℝ) := by
      push_cast
      have : (s₀ : ℝ) ≤ s := by exact_mod_cast hs
      have h2' : (mcut n p s₀ K t : ℝ) ≤ mcut n p s₀ K (M * Real.log n) := by exact_mod_cast h2
      push_cast at h1
      linarith
    exact_mod_cast this
  unfold qwin
  exact le_min (min_le_right _ _) ((min_le_left _ _).trans h3)

end Window

/-! ## (DG) and (ND) from the Gram floor -/

section DG

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

/-- `c_D = g₀/(1+g₀)` (`L-DES.md` §3 (v)). -/
def cD (g₀ : ℝ) : ℝ := g₀ / (1 + g₀)

/-- `(F_w; g₀)` on all column sets of size at most `q`: `λ_min(G_T) ≥ g₀` for `1 ≤ |T| ≤ q`,
`G_T = A_Tᵀ A_T` (`B2.md` (a)). -/
def FW (A : Matrix ι κ ℝ) (q : ℕ) (g₀ : ℝ) : Prop :=
  ∀ T : Finset κ, T.Nonempty → T.card ≤ q → g₀ ≤ lambdaMin ((colSub A T)ᵀ * colSub A T)

lemma cD_mul_eq {g₀ : ℝ} (hg : 0 < g₀) (n : ℕ) :
    ((n : ℝ) + 1) / (1 + 1 / g₀) = cD g₀ * ((n : ℝ) + 1) := by
  unfold cD; field_simp; ring

/-- **B2(b), (DG)** (`B2.md` l.54–69, `L-DES.md` §3 (v)): for disjoint `S, J` with `|S ∪ J| ≤ q`,
`D_{S∪J}/D_S ≥ [c_D (n+1)]^{|J|}`.  Route: `Dfac_ratio_ge_lambdaMin` (one column at a time by the
matrix determinant lemma, [P1] lem:spec(e)) instead of the source's Cauchy interlacing. -/
theorem DG (n : ℕ) (A : Matrix ι κ ℝ) {q : ℕ} {g₀ : ℝ} (hg : 0 < g₀) (hF : FW A q g₀)
    {S J : Finset κ} (hd : Disjoint S J) (hSJ : (S ∪ J).card ≤ q) :
    (cD g₀ * ((n : ℝ) + 1)) ^ J.card
      ≤ Dfac n (colSub A (S ∪ J)) / Dfac n (colSub A S) := by
  have hpos : 0 < Dfac n (colSub A S) := lt_of_lt_of_le one_pos (one_le_Dfac n _)
  rcases J.eq_empty_or_nonempty with rfl | hJ
  · have e0 : S ∪ (∅ : Finset κ) = S := by ext; simp
    rw [e0, div_self hpos.ne']; simp
  · have hT : (S ∪ J).Nonempty := hJ.mono Finset.subset_union_right
    have h := Dfac_ratio_ge_lambdaMin n A (Finset.subset_union_left (s₂ := J)) hT hg
      (hF _ hT hSJ)
    rw [cD_mul_eq hg n, Finset.card_union_of_disjoint hd, Nat.add_sub_cancel_left] at h
    exact h

/-- The averaged degeneracy condition `(ND; c_D, m)` for the anchor `S₀` (`STATEMENT.md:60–61`):
for `1 ≤ j ≤ min(m, p − s₀)`,
`C(p−s₀, j)⁻¹ Σ_{J ⊆ [p]∖S₀, |J|=j} (D_{S₀}/D_{S₀∪J})^{1/2} ≤ [c_D (n+1)]^{−j/2}`. -/
def NDAvg (n : ℕ) (A : Matrix ι κ ℝ) (S₀ : Finset κ) (c : ℝ) (m : ℕ) : Prop :=
  ∀ j : ℕ, 1 ≤ j → j ≤ m → j ≤ (S₀ᶜ).card →
    (1 / (((S₀ᶜ).card.choose j : ℕ) : ℝ)) *
        ∑ J ∈ (S₀ᶜ).powersetCard j,
          Real.sqrt (Dfac n (colSub A S₀) / Dfac n (colSub A (S₀ ∪ J)))
      ≤ (c * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2)

lemma sqrt_inv_pow {y : ℝ} (hy : 0 < y) (j : ℕ) :
    Real.sqrt (((y ^ j)⁻¹ : ℝ)) = y ^ (-(j : ℝ) / 2) := by
  rw [Real.sqrt_inv, Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul hy.le,
    ← Real.rpow_neg (by positivity)]
  congr 1; ring

/-- **B2(c), (ND)** (`B2.md` l.71–74): if `min{m + s₀, p} ≤ q` then `(ND; c_D, m)` holds for every
anchor `S₀` with `|S₀| = s₀`. -/
theorem ND (n : ℕ) (A : Matrix ι κ ℝ) {q : ℕ} {g₀ : ℝ} (hg : 0 < g₀) (hF : FW A q g₀)
    (S₀ : Finset κ) (m : ℕ) (hm : min (m + S₀.card) (Fintype.card κ) ≤ q) :
    NDAvg n A S₀ (cD g₀) m := by
  intro j hj1 hjm hjp
  have hcD : 0 < cD g₀ := div_pos hg (by linarith)
  set y : ℝ := cD g₀ * ((n : ℝ) + 1) with hy
  have hy0 : 0 < y := by positivity
  have hch : (0 : ℝ) < ((S₀ᶜ).card.choose j : ℕ) := by exact_mod_cast Nat.choose_pos hjp
  have hbound : ∀ J ∈ (S₀ᶜ).powersetCard j,
      Real.sqrt (Dfac n (colSub A S₀) / Dfac n (colSub A (S₀ ∪ J))) ≤ y ^ (-(j : ℝ) / 2) := by
    intro J hJ
    rw [Finset.mem_powersetCard] at hJ
    obtain ⟨hJs, hJc⟩ := hJ
    have hd : Disjoint S₀ J := by
      rw [Finset.disjoint_left]; intro a ha haJ
      exact (Finset.mem_compl.mp (hJs haJ)) ha
    have hcard : (S₀ ∪ J).card = S₀.card + j := by rw [Finset.card_union_of_disjoint hd, hJc]
    have hle : (S₀ ∪ J).card ≤ q := by
      refine le_trans ?_ hm
      rw [hcard]
      refine le_min (by omega) ?_
      have := Finset.card_add_card_compl S₀
      omega
    have h := DG n A hg hF hd hle
    rw [hJc] at h
    have hD1 : 0 < Dfac n (colSub A S₀) := lt_of_lt_of_le one_pos (one_le_Dfac n _)
    have hD2 : 0 < Dfac n (colSub A (S₀ ∪ J)) := lt_of_lt_of_le one_pos (one_le_Dfac n _)
    rw [← sqrt_inv_pow hy0 j]
    apply Real.sqrt_le_sqrt
    rw [le_div_iff₀ hD1] at h
    rw [div_le_iff₀ hD2]
    have hyj : 0 < y ^ j := by positivity
    rw [inv_mul_eq_div, le_div_iff₀ hyj]
    nlinarith [h]
  have hsum := Finset.sum_le_card_nsmul _ _ _ hbound
  rw [Finset.card_powersetCard, nsmul_eq_mul] at hsum
  calc _ ≤ (1 / (((S₀ᶜ).card.choose j : ℕ) : ℝ)) *
        (((S₀ᶜ).card.choose j : ℕ) * y ^ (-(j : ℝ) / 2)) :=
        mul_le_mul_of_nonneg_left hsum (by positivity)
    _ = _ := by field_simp

end DG

/-! ## The design events and the Gram floor -/

section Gram

variable {n p : ℕ}

/-- The standardised design `X = P⊥ Xʳ D_X⁻¹` as a matrix (`Xstd` of `Model/Data.lean`). -/
def Xmat (D : Data n p) : Matrix (Fin n) (Fin p) ℝ := Matrix.of (Xstd D)

/-- Population-standardised rows: `ζ_{ij} = (x_{ij} − m_j)/σ_j` for population mean `m_j` and
standard deviation `σ_j` (real parameters; for the truth `m_j = tr.mean n j`, `σ_j = tr.sd n j`). -/
def zrow (m σ : Fin p → ℝ) (D : Data n p) (i : Fin n) (j : Fin p) : ℝ :=
  (xcol D j i - m j) / σ j

/-- Support size of a coefficient vector. -/
def supSize (w : Fin p → ℝ) : ℕ := by classical exact (Finset.univ.filter fun j => w j ≠ 0).card

/-- The event `E₁` (`L-DES.md` §3): `½ ≤ ŝ_j²/Var(x_j) ≤ 2` for all `j`, with `ŝ_j = dcol D j`
and `Var(x_j) = σ_j²`. -/
def E1 (σ : Fin p → ℝ) (D : Data n p) : Prop :=
  ∀ j, (1 / 2) * σ j ^ 2 ≤ dcol D j ^ 2 ∧ dcol D j ^ 2 ≤ 2 * σ j ^ 2

/-- The event `E₂(q)` (`L-DES.md` §3, `B2core.md` l.13–17): for every `a` and every `w` with at most
`q` nonzero entries, `n⁻¹ Σ_i (a + wᵀζ_i)² ≥ ½ (a² + Var(wᵀζ))`, where `Var(wᵀζ) = wᵀΓw` and `Γ` is the
population correlation matrix (real parameter). -/
def E2 (m σ : Fin p → ℝ) (Γ : Matrix (Fin p) (Fin p) ℝ) (q : ℕ) (D : Data n p) : Prop :=
  ∀ (a : ℝ) (w : Fin p → ℝ), supSize w ≤ q →
    (1 / 2) * (a ^ 2 + w ⬝ᵥ Γ *ᵥ w)
      ≤ ((n : ℝ))⁻¹ * ∑ i, (a + ∑ j, w j * zrow m σ D i j) ^ 2

/-- The design event `E_des(q) = E₁ ∩ E₂(q)`. -/
def Edes (m σ : Fin p → ℝ) (Γ : Matrix (Fin p) (Fin p) ℝ) (q : ℕ) (D : Data n p) : Prop :=
  E1 σ D ∧ E2 m σ Γ q D

lemma pad_quad {κ₁ κ₂ : Type*} [Fintype κ₁] [Fintype κ₂] [DecidableEq κ₂] {e : κ₁ → κ₂}
    (he : Function.Injective e) (C : Matrix κ₂ κ₂ ℝ) (θ : κ₁ → ℝ) :
    padVec e θ ⬝ᵥ C *ᵥ padVec e θ = θ ⬝ᵥ (C.submatrix e e) *ᵥ θ := by
  rw [pad_mulVec he, dotProduct]
  have h := sum_pad he θ (fun j t => t * ((C.submatrix id e) *ᵥ θ) j) (fun j => by simp)
  simp only [dotProduct]
  rw [h]
  refine Finset.sum_congr rfl fun k _ => ?_
  simp [Matrix.mulVec, dotProduct, Matrix.submatrix_apply]

/-- Rayleigh bound on vectors supported in `T`, from `g ≤ λ_min(C_T)`. -/
lemma rayleigh_supp {κ : Type*} [Fintype κ] [DecidableEq κ] (C : Matrix κ κ ℝ) {T : Finset κ}
    (hC : C.IsHermitian) (hT : T.Nonempty) {g : ℝ}
    (hg : g ≤ lambdaMin (C.submatrix (Subtype.val : T → κ) Subtype.val)) (w : κ → ℝ)
    (hw : ∀ j, j ∉ T → w j = 0) : g * (w ⬝ᵥ w) ≤ w ⬝ᵥ C *ᵥ w := by
  have : Nonempty T := hT.to_subtype
  have hH : (C.submatrix (Subtype.val : T → κ) Subtype.val).IsHermitian := hC.submatrix _
  have h := (le_lambdaMin_iff hH g).mp hg (fun j : T => w j)
  have hw' : padVec (Subtype.val : T → κ) (fun j : T => w j) = w := by
    funext j
    by_cases hj : j ∈ T
    · exact padVec_apply Subtype.val_injective (fun j : T => w j) ⟨j, hj⟩
    · rw [padVec_apply_of_notMem _ (by rintro ⟨i, hi⟩; exact hj (by rw [← hi]; exact i.2)),
        hw j hj]
  have hdot := pad_dot (Subtype.val_injective (p := (· ∈ T))) (fun j : T => w j)
  have hq := pad_quad (Subtype.val_injective (p := (· ∈ T))) C (fun j : T => w j)
  rw [hw'] at hdot hq
  rw [hdot, hq]
  exact h


lemma zrow_sub_mean (m σ : Fin p → ℝ) (D : Data n p) (hn : 1 ≤ n) (j : Fin p) (hσ : σ j ≠ 0)
    (i : Fin n) :
    zrow m σ D i j - (∑ i', zrow m σ D i' j) / n = (xcol D j i - xbar D j) / σ j := by
  have hn0 : (n : ℝ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  unfold zrow xbar smean
  rw [← Finset.sum_div, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  field_simp
  ring

/-- **B2(a), the quadratic-form lower bound** (Lemma 1 of `W_C2A.md` §6; `B2.md` l.45–52): on
`E₁ ∩ E₂(q)`, for `|T| ≤ q` and every `u`, `(n/2) ũᵀ Γ ũ ≤ uᵀ G_T u` with `ũ` the zero-padding of
`(σ_k/ŝ_k) u_k`, where `G_T = X_Tᵀ X_T` for the standardised design `X = Xmat D`.  The proof follows
the source: `X_T u = Σ_j ũ_j(ζ_j − ζ̄_j)`, then `E₂` with `a = −wᵀζ̄` and `a² ≥ 0`. -/
theorem gram_quad_one (m σ : Fin p → ℝ) (Γ : Matrix (Fin p) (Fin p) ℝ) (q : ℕ) (D : Data n p)
    (hn : 1 ≤ n) (hσ : ∀ j, 0 < σ j) (hE1 : E1 σ D) (hE2 : E2 m σ Γ q D)
    (T : Finset (Fin p)) (hTq : T.card ≤ q) (u : T → ℝ) :
    (n : ℝ) / 2 *
      (padVec (Subtype.val : T → Fin p) (fun k => σ k / dcol D k * u k) ⬝ᵥ
        Γ *ᵥ padVec (Subtype.val : T → Fin p) (fun k => σ k / dcol D k * u k))
    ≤ u ⬝ᵥ ((colSub (Xmat D) T)ᵀ * colSub (Xmat D) T) *ᵥ u := by
  rw [quad_G]
  have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
  have hd0 : ∀ j, 0 < dcol D j := by
    intro j
    have h1 : 0 ≤ dcol D j := Real.sqrt_nonneg _
    have h2 := (hE1 j).1
    have h3 : 0 < σ j ^ 2 := by have := hσ j; positivity
    rcases h1.eq_or_lt with h | h
    · rw [← h] at h2; nlinarith
    · exact h
  -- the padded coefficient vector
  set ũ : T → ℝ := fun j => σ j / dcol D j * u j with hũ
  set w : Fin p → ℝ := padVec (Subtype.val : T → Fin p) ũ with hw
  have hinj : Function.Injective (Subtype.val : T → Fin p) := Subtype.val_injective
  have hwT : ∀ j, j ∉ T → w j = 0 := fun j hj =>
    padVec_apply_of_notMem ũ (by rintro ⟨i, hi⟩; exact hj (by rw [← hi]; exact i.2))
  have hsup : supSize w ≤ q := by
    unfold supSize
    refine le_trans (Finset.card_le_card ?_) hTq
    intro j hj
    rw [Finset.mem_filter] at hj
    by_contra hjT
    exact hj.2 (hwT j hjT)
  set zbar : Fin p → ℝ := fun j => (∑ i, zrow m σ D i j) / n with hzbar
  set a : ℝ := -∑ j, w j * zbar j with ha
  have hrow : ∀ i, (colSub (Xmat D) T *ᵥ u) i = a + ∑ j, w j * zrow m σ D i j := by
    intro i
    have e1 : ∑ j, w j * zrow m σ D i j = ∑ k : T, ũ k * zrow m σ D i k :=
      sum_pad hinj ũ (fun j t => t * zrow m σ D i j) (fun j => by simp)
    have e2 : ∑ j, w j * zbar j = ∑ k : T, ũ k * zbar k :=
      sum_pad hinj ũ (fun j t => t * zbar j) (fun j => by simp)
    rw [e1, ha, e2, ← Finset.sum_neg_distrib]
    rw [← Finset.sum_add_distrib]
    simp only [Matrix.mulVec, dotProduct, colSub, Matrix.submatrix_apply, id]
    refine Finset.sum_congr rfl fun k _ => ?_
    have hk := hσ k
    have hdk := hd0 k
    have h := zrow_sub_mean m σ D hn k hk.ne' i
    have h' : -(ũ k * zbar k) + ũ k * zrow m σ D i k
        = ũ k * (zrow m σ D i k - zbar k) := by ring
    have hX : Xmat D i k = (xcol D k i - xbar D k) / dcol D k := rfl
    have hmv : (colSub (Xmat D) T *ᵥ u) i = ∑ k : T, Xmat D i k * u k := rfl
    rw [h', hũ]
    simp only [hzbar]
    rw [h]
    show Xmat D i k * u k = _
    rw [hX]
    field_simp
  have hE := hE2 a w hsup
  have hsq : (colSub (Xmat D) T *ᵥ u) ⬝ᵥ (colSub (Xmat D) T *ᵥ u)
      = ∑ i, (a + ∑ j, w j * zrow m σ D i j) ^ 2 := by
    simp only [dotProduct]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [hrow, sq]
  rw [hsq]
  have hmul : (n : ℝ)⁻¹ * (∑ i, (a + ∑ j, w j * zrow m σ D i j) ^ 2) ≥
      (1 / 2) * (a ^ 2 + w ⬝ᵥ Γ *ᵥ w) := hE
  have hS : (n : ℝ) / 2 * (a ^ 2 + w ⬝ᵥ Γ *ᵥ w)
      ≤ ∑ i, (a + ∑ j, w j * zrow m σ D i j) ^ 2 := by
    have := mul_le_mul_of_nonneg_left hmul hnpos.le
    rw [mul_inv_cancel_left₀ hnpos.ne'] at this
    linarith
  have ha2 : 0 ≤ (n : ℝ) / 2 * a ^ 2 := by positivity
  nlinarith [hS, ha2]

/-- **B2(a), the Gram floor for one set `T`** (`B2.md` l.45–52, `L-DES.md` §4 (iii)): on `E₁ ∩ E₂(q)`,
with A5 on `T` of size `≤ q` (`λ_min(Corr(x_T)) ≥ c_ψ/n`), `λ_min(G_T) ≥ c_ψ/4` for `1 ≤ |T| ≤ q`, where
`G_T = X_Tᵀ X_T` for the standardised design `X = Xmat D`.  Via `gram_quad_one`, A5, and
`ŝ_j² ≤ 2σ_j²`. -/
theorem gram_floor_one (m σ : Fin p → ℝ) (Γ : Matrix (Fin p) (Fin p) ℝ) (q : ℕ) (D : Data n p)
    {cψ : ℝ} (hn : 1 ≤ n) (hcψ : 0 < cψ) (hσ : ∀ j, 0 < σ j) (hΓ : Γ.IsHermitian)
    (hE1 : E1 σ D) (hE2 : E2 m σ Γ q D) (T : Finset (Fin p)) (hT : T.Nonempty) (hTq : T.card ≤ q)
    (hA5 : cψ / n ≤ lambdaMin (Γ.submatrix (Subtype.val : T → Fin p) Subtype.val)) :
    cψ / 4 ≤ lambdaMin ((colSub (Xmat D) T)ᵀ * colSub (Xmat D) T) := by
  have : Nonempty T := hT.to_subtype
  rw [le_lambdaMin_iff (isHermitian_gram _)]
  intro u
  have hQ := gram_quad_one m σ Γ q D hn hσ hE1 hE2 T hTq u
  have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
  have hd0 : ∀ j, 0 < dcol D j := by
    intro j
    have h1 : 0 ≤ dcol D j := Real.sqrt_nonneg _
    have h2 := (hE1 j).1
    have h3 : 0 < σ j ^ 2 := by have := hσ j; positivity
    rcases h1.eq_or_lt with h | h
    · rw [← h] at h2; nlinarith
    · exact h
  set ũ : T → ℝ := fun j => σ j / dcol D j * u j with hũ
  set w : Fin p → ℝ := padVec (Subtype.val : T → Fin p) ũ with hw
  have hinj : Function.Injective (Subtype.val : T → Fin p) := Subtype.val_injective
  have hwT : ∀ j, j ∉ T → w j = 0 := fun j hj =>
    padVec_apply_of_notMem ũ (by rintro ⟨i, hi⟩; exact hj (by rw [← hi]; exact i.2))
  -- A5 and the ratio
  have hA := rayleigh_supp Γ hΓ hT hA5 w hwT
  have hww : w ⬝ᵥ w = ũ ⬝ᵥ ũ := pad_dot hinj ũ
  have hratio : (1 / 2) * (u ⬝ᵥ u) ≤ ũ ⬝ᵥ ũ := by
    simp only [dotProduct]
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun k _ => ?_
    have hk := hσ k
    have hdk := hd0 k
    have h2 := (hE1 k).2
    have : ũ k * ũ k = (σ k / dcol D k) ^ 2 * (u k * u k) := by rw [hũ]; ring
    rw [this]
    have hq : 1 / 2 ≤ (σ k / dcol D k) ^ 2 := by
      rw [div_pow, le_div_iff₀ (by positivity)]
      linarith
    nlinarith [mul_self_nonneg (u k)]
  have hwq : cψ / n * (w ⬝ᵥ w) ≤ w ⬝ᵥ Γ *ᵥ w := hA
  have h5 : (n : ℝ) / 2 * (cψ / n * (w ⬝ᵥ w)) = cψ / 2 * (w ⬝ᵥ w) := by field_simp
  have h6 : cψ / 2 * (w ⬝ᵥ w) ≤ (n : ℝ) / 2 * (w ⬝ᵥ Γ *ᵥ w) := by
    rw [← h5]; exact mul_le_mul_of_nonneg_left hwq (by positivity)
  have h7 : cψ / 2 * ((1 / 2) * (u ⬝ᵥ u)) ≤ cψ / 2 * (ũ ⬝ᵥ ũ) :=
    mul_le_mul_of_nonneg_left hratio (by positivity)
  rw [hww] at h6
  nlinarith [h6, h7, hQ, hnpos]

/-- **B2(a), the Gram floor**: `gram_floor_one` for every `T` with `1 ≤ |T| ≤ q`. -/
theorem gram_floor (m σ : Fin p → ℝ) (Γ : Matrix (Fin p) (Fin p) ℝ) (q : ℕ) (D : Data n p)
    {cψ : ℝ} (hn : 1 ≤ n) (hcψ : 0 < cψ) (hσ : ∀ j, 0 < σ j) (hΓ : Γ.IsHermitian)
    (hE1 : E1 σ D) (hE2 : E2 m σ Γ q D)
    (hA5 : ∀ T : Finset (Fin p), T.Nonempty → T.card ≤ q →
      cψ / n ≤ lambdaMin (Γ.submatrix (Subtype.val : T → Fin p) Subtype.val)) :
    ∀ T : Finset (Fin p), T.Nonempty → T.card ≤ q →
      cψ / 4 ≤ lambdaMin ((colSub (Xmat D) T)ᵀ * colSub (Xmat D) T) :=
  fun T hT hTq => gram_floor_one m σ Γ q D hn hcψ hσ hΓ hE1 hE2 T hT hTq (hA5 T hT hTq)

end Gram

/-! ## B2-core: the deterministic net implication -/

section B2core

variable {p n : ℕ}

open scoped MatrixOrder in
/-- A positive semidefinite real matrix is `Bᵀ B` (`B = √P`, CFC square root). -/
lemma exists_factor {ι : Type*} [Fintype ι] [DecidableEq ι] {P : Matrix ι ι ℝ} (hP : P.PosSemidef) :
    ∃ B : Matrix ι ι ℝ, P = Bᵀ * B := by
  have h0 : 0 ≤ P := Matrix.nonneg_iff_posSemidef.mpr hP
  refine ⟨CFC.sqrt P, ?_⟩
  have hs : (CFC.sqrt P) = (CFC.sqrt P)ᴴ := by
    have := (Matrix.nonneg_iff_posSemidef.mp (CFC.sqrt_nonneg P)).isHermitian
    exact this.eq.symm
  rw [Matrix.conjTranspose_eq_transpose_of_trivial] at hs
  rw [← hs, CFC.sqrt_mul_sqrt_self P h0]

/-- `F(a,u) = (B u, a)` into Euclidean space. -/
def Fmap {T : Type*} [Fintype T] [DecidableEq T] (B : Matrix T T ℝ) :
    (ℝ × (T → ℝ)) →ₗ[ℝ] EuclideanSpace ℝ (T ⊕ Unit) where
  toFun v := WithLp.toLp 2 (Sum.elim (B *ᵥ v.2) (fun _ => v.1))
  map_add' := by
    intro v w; ext x; cases x <;> simp [Matrix.mulVec_add]
  map_smul' := by
    intro c v; ext x; cases x <;> simp [Matrix.mulVec_smul]

lemma norm_Fmap_sq {T : Type*} [Fintype T] [DecidableEq T] (B : Matrix T T ℝ) (v : ℝ × (T → ℝ)) :
    ‖Fmap B v‖ ^ 2 = v.1 ^ 2 + (B *ᵥ v.2) ⬝ᵥ (B *ᵥ v.2) := by
  rw [EuclideanSpace.norm_sq_eq]
  simp [Fmap, Fintype.sum_sum_type, dotProduct, sq]
  ring

/-- Population form on `V_T = ℝ × ℝ^T` (`B2core.md` Step 0): `Q(a,u) = a² + uᵀΓ_T u = E(a + uᵀz_T)²`. -/
def Qpop (Γ : Matrix (Fin p) (Fin p) ℝ) (T : Finset (Fin p)) (v : ℝ × (T → ℝ)) : ℝ :=
  v.1 ^ 2 + v.2 ⬝ᵥ (Γ.submatrix (Subtype.val : T → Fin p) Subtype.val) *ᵥ v.2

/-- Empirical form `Q̂(a,u) = n⁻¹ Σ_i (a + u_Tᵀ ζ_{i,T})²` (`B2core.md` Step 0: `vᵀŴ_T v`). -/
def Qemp (Z : Fin n → Fin p → ℝ) (T : Finset (Fin p)) (v : ℝ × (T → ℝ)) : ℝ :=
  ((n : ℝ))⁻¹ * ∑ i, (v.1 + ∑ j : T, v.2 j * Z i j) ^ 2

lemma Qpop_nonneg_of_factor {Γ : Matrix (Fin p) (Fin p) ℝ} {T : Finset (Fin p)}
    {B : Matrix T T ℝ} (hB : Γ.submatrix (Subtype.val : T → Fin p) Subtype.val = Bᵀ * B)
    (v : ℝ × (T → ℝ)) : ‖Fmap B v‖ ^ 2 = Qpop Γ T v := by
  rw [norm_Fmap_sq, Qpop, hB, quad_G]

/-- Aemp : `V_T → ℝ^n`, `(a,u) ↦ n^{-1/2}(a + Σ u_j ζ_ij)_i`. -/
def Amap (Z : Fin n → Fin p → ℝ) (T : Finset (Fin p)) :
    (ℝ × (T → ℝ)) →ₗ[ℝ] EuclideanSpace ℝ (Fin n) where
  toFun v := WithLp.toLp 2 (fun i => ((n : ℝ)⁻¹).sqrt * (v.1 + ∑ j : T, v.2 j * Z i j))
  map_add' := by
    intro v w; ext i
    simp [mul_add, Finset.sum_add_distrib, add_mul]; ring
  map_smul' := by
    intro c v; ext i
    simp [Finset.mul_sum, mul_add, mul_assoc, mul_left_comm, mul_comm]

lemma norm_Amap_sq (Z : Fin n → Fin p → ℝ) (T : Finset (Fin p)) (v : ℝ × (T → ℝ)) :
    ‖Amap Z T v‖ ^ 2 = Qemp Z T v := by
  rw [EuclideanSpace.norm_sq_eq]
  simp only [Amap, Qemp, LinearMap.coe_mk, AddHom.coe_mk, Real.norm_eq_abs, sq_abs,
    mul_pow, Real.sq_sqrt (inv_nonneg.mpr (Nat.cast_nonneg n)), ← Finset.mul_sum]

theorem exists_netQ {Γ : Matrix (Fin p) (Fin p) ℝ} (hΓ : Γ.PosSemidef) (T : Finset (Fin p)) :
    ∃ Nv : Finset (ℝ × (T → ℝ)), (∀ v₀ ∈ Nv, Qpop Γ T v₀ = 1) ∧
      (∀ v, Qpop Γ T v = 1 → ∃ v₀ ∈ Nv, Qpop Γ T (v - v₀) ≤ (1 / 10) ^ 2) ∧
      (Nv.card : ℝ) ≤ 21 ^ (1 + T.card) := by
  classical
  have hΓT : (Γ.submatrix (Subtype.val : T → Fin p) Subtype.val).PosSemidef :=
    hΓ.submatrix _
  obtain ⟨B, hB⟩ := exists_factor hΓT
  obtain ⟨Nv, h1, h2, h3⟩ := exists_net_linear (Fmap B)
  refine ⟨Nv, ?_, ?_, ?_⟩
  · intro v₀ hv₀
    have := h1 v₀ hv₀
    rw [← Qpop_nonneg_of_factor hB, this]; norm_num
  · intro v hv
    have hv' : ‖Fmap B v‖ = 1 := by
      have := Qpop_nonneg_of_factor hB v
      rw [hv] at this
      have h0 : 0 ≤ ‖Fmap B v‖ := norm_nonneg _
      nlinarith
    obtain ⟨v₀, hv₀, hd⟩ := h2 v hv'
    refine ⟨v₀, hv₀, ?_⟩
    rw [← Qpop_nonneg_of_factor hB, map_sub]
    have h0 : 0 ≤ ‖Fmap B v - Fmap B v₀‖ := norm_nonneg _
    nlinarith
  · have : Module.finrank ℝ (ℝ × (T → ℝ)) = 1 + T.card := by
      rw [Module.finrank_prod, Module.finrank_self, Module.finrank_fintype_fun_eq_card,
        Fintype.card_coe]
    rwa [this] at h3

/-- **B2-core, deterministic form** (`B2core.md` Steps 1–3): if `Q̂` vanishes on the null directions of
`Q` (`𝓝_T`, Step 1) and `Q̂ ∈ [4/5, 2]` on a `1/10`-net of the `Q`-sphere (Step 3), then
`Q̂ ≥ ½ Q` on all of `V_T`. -/
theorem Qemp_lower_of_net {Γ : Matrix (Fin p) (Fin p) ℝ} (hΓ : Γ.PosSemidef) (T : Finset (Fin p))
    (Z : Fin n → Fin p → ℝ) (Nv : Finset (ℝ × (T → ℝ)))
    (hnull : ∀ v, Qpop Γ T v = 0 → Qemp Z T v = 0)
    (hcov : ∀ v, Qpop Γ T v = 1 → ∃ v₀ ∈ Nv, Qpop Γ T (v - v₀) ≤ (1 / 10) ^ 2)
    (hbd : ∀ v₀ ∈ Nv, 4 / 5 ≤ Qemp Z T v₀ ∧ Qemp Z T v₀ ≤ 2) :
    ∀ v, 1 / 2 * Qpop Γ T v ≤ Qemp Z T v := by
  classical
  have hΓT : (Γ.submatrix (Subtype.val : T → Fin p) Subtype.val).PosSemidef :=
    hΓ.submatrix _
  obtain ⟨B, hB⟩ := exists_factor hΓT
  have hF := Qpop_nonneg_of_factor hB
  have hA := norm_Amap_sq Z T
  have key := quad_lower_of_net (Fmap B) (Amap Z T)
    (by
      intro v hv
      have h0 : Qpop Γ T v = 0 := by rw [← hF, hv]; simp
      have h1 := hnull v h0
      rw [← hA] at h1
      exact norm_eq_zero.mp (by nlinarith [norm_nonneg (Amap Z T v)]))
    Nv
    (by
      intro v hv
      obtain ⟨v₀, hv₀, hd⟩ := hcov v (by rw [← hF, hv]; norm_num)
      refine ⟨v₀, hv₀, ?_⟩
      rw [← map_sub]
      have h0 : 0 ≤ ‖Fmap B (v - v₀)‖ := norm_nonneg _
      have := hF (v - v₀)
      nlinarith)
    (by intro v₀ hv₀; rw [hA]; exact hbd v₀ hv₀)
  intro v
  have := key v
  rwa [hF, hA] at this

/-- The chosen `1/10`-net of the `Q`-sphere (`exists_netQ`). -/
def netQ {Γ : Matrix (Fin p) (Fin p) ℝ} (hΓ : Γ.PosSemidef) (T : Finset (Fin p)) :
    Finset (ℝ × (T → ℝ)) := Classical.choose (exists_netQ hΓ T)

lemma netQ_card {Γ : Matrix (Fin p) (Fin p) ℝ} (hΓ : Γ.PosSemidef) (T : Finset (Fin p)) :
    ((netQ hΓ T).card : ℝ) ≤ 21 ^ (1 + T.card) :=
  (Classical.choose_spec (exists_netQ hΓ T)).2.2

lemma netQ_sphere {Γ : Matrix (Fin p) (Fin p) ℝ} (hΓ : Γ.PosSemidef) (T : Finset (Fin p)) :
    ∀ v₀ ∈ netQ hΓ T, Qpop Γ T v₀ = 1 :=
  (Classical.choose_spec (exists_netQ hΓ T)).1

lemma netQ_cover {Γ : Matrix (Fin p) (Fin p) ℝ} (hΓ : Γ.PosSemidef) (T : Finset (Fin p)) :
    ∀ v, Qpop Γ T v = 1 → ∃ v₀ ∈ netQ hΓ T, Qpop Γ T (v - v₀) ≤ (1 / 10) ^ 2 :=
  (Classical.choose_spec (exists_netQ hΓ T)).2.1

/-- **B2-core, deterministic implication** (`B2core.md` Steps 0–4, `L-DES.md` §6): suppose, for every
`T` with `|T| = q'` (`q' = min q p`), (i) `Q̂_T` vanishes on the null directions of `Q_T`
(the almost-sure event `𝓝_T` of Step 1), and (ii) `Q̂_T(v₀) ∈ [4/5, 2]` at every point `v₀` of the net
`netQ hΓ T` (at most `21^{1+q'}` points, each with `Q_T(v₀) = 1`).  Then `E₂(q)` holds. -/
theorem E2_of_net (m σ : Fin p → ℝ) {Γ : Matrix (Fin p) (Fin p) ℝ} (hΓ : Γ.PosSemidef) (q : ℕ)
    (D : Data n p)
    (hnull : ∀ T : Finset (Fin p), T.card = min q p → ∀ v, Qpop Γ T v = 0 →
      Qemp (zrow m σ D) T v = 0)
    (hbd : ∀ T : Finset (Fin p), T.card = min q p → ∀ v₀ ∈ netQ hΓ T,
      4 / 5 ≤ Qemp (zrow m σ D) T v₀ ∧ Qemp (zrow m σ D) T v₀ ≤ 2) :
    E2 m σ Γ q D := by
  classical
  intro a w hsw
  have hS : (univ.filter fun j => w j ≠ 0).card ≤ min q p :=
    le_min (by simpa [supSize] using hsw) (by simpa using Finset.card_le_univ (α := Fin p) (univ.filter fun j => w j ≠ 0))
  obtain ⟨T, hST, hTc⟩ := Finset.exists_superset_card_eq (hS) (by simp)
  have hwT : ∀ j, j ∉ T → w j = 0 := by
    intro j hj
    by_contra h
    exact hj (hST (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩))
  have hinj : Function.Injective (Subtype.val : T → Fin p) := Subtype.val_injective
  set u0 : T → ℝ := fun j => w j with hu0
  have hw' : padVec (Subtype.val : T → Fin p) u0 = w := by
    funext j
    by_cases hj : j ∈ T
    · exact padVec_apply hinj u0 ⟨j, hj⟩
    · rw [padVec_apply_of_notMem _ (by rintro ⟨i, hi⟩; exact hj (by rw [← hi]; exact i.2)),
        hwT j hj]
  have key := Qemp_lower_of_net hΓ T (zrow m σ D) (netQ hΓ T)
    (hnull T hTc) (netQ_cover hΓ T) (hbd T hTc) (a, u0)
  have e1 : Qpop Γ T (a, u0) = a ^ 2 + w ⬝ᵥ Γ *ᵥ w := by
    unfold Qpop
    rw [← hw', pad_quad hinj]
  have e2 : Qemp (zrow m σ D) T (a, u0)
      = ((n : ℝ))⁻¹ * ∑ i, (a + ∑ j, w j * zrow m σ D i j) ^ 2 := by
    unfold Qemp
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    congr 2
    rw [← hw']
    exact (sum_pad hinj u0 (fun j t => t * zrow m σ D i j) (fun j => by simp)).symm
  rw [e1, e2] at key
  exact key

end B2core

/-! ## B2(e), second sentence: the sample-size threshold `n_B` -/

section nB

/-- The constant `c₂ = 10⁻⁵` (`B2core.md`). -/
def c2 : ℝ := 1 / 100000

lemma Cq_pos (s : ℕ) {A : ℝ} (hA : 0 ≤ A) : 0 < Cq s A := by
  unfold Cq
  have : 0 < Real.log 2 := Real.log_pos (by norm_num)
  positivity

/-- The inequality defining `n_B` (`B2.md` l.32–34, `L-DES.md` §3 (P)):
`(C_q √N + 1)(1 + A log N) ≤ c₂ N / L⁴`. -/
def NBcond (s : ℕ) (A L : ℝ) (N : ℕ) : Prop :=
  (Cq s A * Real.sqrt N + 1) * (1 + A * Real.log N) ≤ c2 * N / L ^ 4

/-- `n_B` is finite: the left side of `NBcond` is `O(√N log N)` (`B2.md` l.33–34). -/
theorem exists_nB (s : ℕ) {A L : ℝ} (hA : 1 ≤ A) (hL : 0 < L) :
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N → NBcond s A L N := by
  have hC := Cq_pos s (by linarith : 0 ≤ A)
  set R : ℝ := (Cq s A + 1) * (1 + 4 * A) * L ^ 4 / c2 with hR
  have hc2 : 0 < c2 := by unfold c2; norm_num
  refine ⟨⌈R ^ 4⌉₊ + 1, fun N hN => ?_⟩
  have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast (by omega : 1 ≤ N)
  have hN0 : (0 : ℝ) ≤ N := by linarith
  set r : ℝ := (N : ℝ) ^ ((1 : ℝ) / 4) with hr
  have hr1 : 1 ≤ r := Real.one_le_rpow hN1 (by norm_num)
  have hr4 : r ^ 4 = N := by
    rw [hr, ← Real.rpow_natCast, ← Real.rpow_mul hN0]; norm_num
  have hrR : R ≤ r := by
    have h1 : R ^ 4 ≤ N := by
      have := Nat.le_ceil (R ^ 4)
      have h2 : (⌈R ^ 4⌉₊ : ℝ) ≤ N := by exact_mod_cast (by omega : ⌈R ^ 4⌉₊ ≤ N)
      linarith
    rw [← hr4] at h1
    exact le_of_pow_le_pow_left₀ (by norm_num) (by linarith) h1
  have hsq : Real.sqrt N ≤ r ^ 2 := by
    rw [Real.sqrt_le_iff]
    refine ⟨by positivity, ?_⟩
    nlinarith [hr4]
  have hlog : Real.log N ≤ 4 * r := by
    have := Real.log_le_rpow_div hN0 (by norm_num : (0 : ℝ) < 1 / 4)
    rw [← hr] at this
    linarith [this, show 4 * r = r / (1 / 4) by field_simp]
  have hlogN : 0 ≤ Real.log N := Real.log_nonneg hN1
  have h1 : Cq s A * Real.sqrt N + 1 ≤ (Cq s A + 1) * r ^ 2 := by
    have := mul_le_mul_of_nonneg_left hsq hC.le
    nlinarith [sq_nonneg r, Real.sqrt_nonneg (N : ℝ)]
  have h2 : 1 + A * Real.log N ≤ (1 + 4 * A) * r := by
    nlinarith [mul_le_mul_of_nonneg_left hlog (by linarith : 0 ≤ A)]
  have h3 : (Cq s A * Real.sqrt N + 1) * (1 + A * Real.log N)
      ≤ (Cq s A + 1) * r ^ 2 * ((1 + 4 * A) * r) :=
    mul_le_mul h1 h2 (by nlinarith [Real.sqrt_nonneg (N : ℝ)]) (by positivity)
  unfold NBcond
  refine h3.trans ?_
  rw [le_div_iff₀ (by positivity), ← hr4]
  have hRr : (Cq s A + 1) * (1 + 4 * A) * L ^ 4 ≤ c2 * r := by
    have := mul_le_mul_of_nonneg_left hrR hc2.le
    have e : c2 * R = (Cq s A + 1) * (1 + 4 * A) * L ^ 4 := by
      rw [hR]; field_simp
    linarith
  have hpos : 0 ≤ (Cq s A + 1) * r ^ 2 * r := by positivity
  nlinarith [mul_le_mul_of_nonneg_left hRr hpos]

open Classical in
/-- `n_B(s, A, L)`: the least integer `≥ 3` such that `NBcond` holds for all `N ≥ n_B`
(`B2.md` l.32–34, `L-DES.md` §3 (P)). -/
def nB (s : ℕ) (A L : ℝ) : ℕ :=
  if h : ∃ N₀ : ℕ, 3 ≤ N₀ ∧ ∀ N : ℕ, N₀ ≤ N → NBcond s A L N then Nat.find h else 3

lemma nB_spec (s : ℕ) {A L : ℝ} (hA : 1 ≤ A) (hL : 0 < L) :
    3 ≤ nB s A L ∧ ∀ N : ℕ, nB s A L ≤ N → NBcond s A L N := by
  classical
  have h : ∃ N₀ : ℕ, 3 ≤ N₀ ∧ ∀ N : ℕ, N₀ ≤ N → NBcond s A L N := by
    obtain ⟨N₀, hN₀⟩ := exists_nB s hA hL
    exact ⟨max N₀ 3, le_max_right _ _, fun N hN => hN₀ N ((le_max_left _ _).trans hN)⟩
  unfold nB
  split_ifs
  · exact Nat.find_spec h

/-- **B2(e), second sentence** (`B2.md` l.90–92, `L-DES.md` §4 (P)): for `n ≥ n_B`, `2 ≤ p ≤ n^A`,
`1 ≤ M ≤ √n/log n`, the window `q = q_n(M)` satisfies `q log(ep/q) ≤ c₂ n/L⁴`.  Proof as in the
source: `q ≤ C_q M log n + 1 ≤ C_q √n + 1` and `log(ep/q) ≤ 1 + A log n`. -/
theorem window_entropy_le (n p s : ℕ) {A L M : ℝ} (hA : 1 ≤ A) (hL : 0 < L) (hM : 1 ≤ M)
    (hn : nB s A L ≤ n) (hp2 : 2 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A)
    (hMn : M ≤ Real.sqrt n / Real.log n) :
    (qwin n p s A M : ℝ) * Real.log (Real.exp 1 * p / (qwin n p s A M)) ≤ c2 * n / L ^ 4 := by
  obtain ⟨h3, hcond⟩ := nB_spec s hA hL
  have hn3 : 3 ≤ n := h3.trans hn
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast (by omega : 2 ≤ n)
  have hlogpos : 0 < Real.log n := Real.log_pos (by linarith)
  have hC := Cq_pos s (by linarith : 0 ≤ A)
  set q := qwin n p s A M with hq
  have hMlog : M * Real.log n ≤ Real.sqrt n := by
    rw [le_div_iff₀ hlogpos] at hMn; exact hMn
  have hq_le_p : q ≤ p := min_le_left _ _
  have hceil : ⌈Cq s A * M * Real.log n⌉₊ ≥ 1 := by
    apply Nat.one_le_iff_ne_zero.mpr
    rw [Ne, Nat.ceil_eq_zero, not_le]
    have : 0 < Cq s A * M * Real.log n := by positivity
    exact this
  have hq1 : 1 ≤ q := le_min (by omega) hceil
  have hq1r : (1 : ℝ) ≤ q := by exact_mod_cast hq1
  have hqle : (q : ℝ) ≤ Cq s A * Real.sqrt n + 1 := by
    have h1 : (q : ℝ) ≤ (⌈Cq s A * M * Real.log n⌉₊ : ℝ) := by exact_mod_cast min_le_right _ _
    have h2 := (Nat.ceil_lt_add_one (by positivity : 0 ≤ Cq s A * M * Real.log n)).le
    have h3 : Cq s A * M * Real.log n ≤ Cq s A * Real.sqrt n := by
      rw [mul_assoc]; exact mul_le_mul_of_nonneg_left hMlog hC.le
    linarith
  have hqp : (q : ℝ) ≤ p := by exact_mod_cast hq_le_p
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (by omega : 0 < p)
  have hlogp : Real.log p ≤ A * Real.log n := by
    have := Real.log_le_log hp0 hpA
    rwa [Real.log_rpow (by linarith)] at this
  have hlogq : 0 ≤ Real.log q := Real.log_nonneg hq1r
  have hent : Real.log (Real.exp 1 * p / q) ≤ 1 + A * Real.log n := by
    rw [Real.log_div (by positivity) (by positivity), Real.log_mul (by positivity) hp0.ne',
      Real.log_exp]
    linarith
  have hent0 : 0 ≤ Real.log (Real.exp 1 * p / q) := by
    apply Real.log_nonneg
    rw [le_div_iff₀ (by positivity)]
    have : (1 : ℝ) ≤ Real.exp 1 := by
      have := Real.add_one_le_exp (1 : ℝ); linarith
    nlinarith
  have hc := hcond n hn
  unfold NBcond at hc
  calc (q : ℝ) * Real.log (Real.exp 1 * p / q)
      ≤ (Cq s A * Real.sqrt n + 1) * (1 + A * Real.log n) :=
        mul_le_mul hqle hent hent0 (by positivity)
    _ ≤ _ := hc

end nB

/-! ## Assembly: design event ⇒ (F_w), (DG), (ND), (W) -/

section Assembly

variable {n p : ℕ}

/-- **L-DES §3 (iii) via B2(a)**: on `E_des(q)` with A5 on sets of size `≤ q`, `(F_w; c_ψ/8)` holds
for the standardised design on all column sets of size at most `q` (`g₀ = c_ψ/8 ≤ c_ψ/4`). -/
theorem FW_of_Edes (m σ : Fin p → ℝ) (Γ : Matrix (Fin p) (Fin p) ℝ) (q : ℕ) (D : Data n p)
    {cψ : ℝ} (hn : 1 ≤ n) (hcψ : 0 < cψ) (hσ : ∀ j, 0 < σ j) (hΓ : Γ.IsHermitian)
    (hE : Edes m σ Γ q D)
    (hA5 : ∀ T : Finset (Fin p), T.Nonempty → T.card ≤ q →
      cψ / n ≤ lambdaMin (Γ.submatrix (Subtype.val : T → Fin p) Subtype.val)) :
    FW (Xmat D) q (cψ / 8) := by
  intro T hT hTq
  have := gram_floor m σ Γ q D hn hcψ hσ hΓ hE.1 hE.2 hA5 T hT hTq
  linarith

/-- **L-DES §3 (v) (DG)** on the design event (`B2.md` (b)): for disjoint `S, J ⊆ [p]` with
`|S ∪ J| ≤ q`, `D_{S∪J}/D_S ≥ [c_D (n+1)]^{|J|}`, `c_D = g₀/(1+g₀)`, `g₀ = c_ψ/8`. -/
theorem DG_of_Edes (m σ : Fin p → ℝ) (Γ : Matrix (Fin p) (Fin p) ℝ) (q : ℕ) (D : Data n p)
    {cψ : ℝ} (hn : 1 ≤ n) (hcψ : 0 < cψ) (hσ : ∀ j, 0 < σ j) (hΓ : Γ.IsHermitian)
    (hE : Edes m σ Γ q D)
    (hA5 : ∀ T : Finset (Fin p), T.Nonempty → T.card ≤ q →
      cψ / n ≤ lambdaMin (Γ.submatrix (Subtype.val : T → Fin p) Subtype.val))
    {S J : Finset (Fin p)} (hd : Disjoint S J) (hSJ : (S ∪ J).card ≤ q) :
    (cD (cψ / 8) * ((n : ℝ) + 1)) ^ J.card
      ≤ Dfac n (colSub (Xmat D) (S ∪ J)) / Dfac n (colSub (Xmat D) S) :=
  DG n (Xmat D) (by positivity) (FW_of_Edes m σ Γ q D hn hcψ hσ hΓ hE hA5) hd hSJ

/-- **L-DES §3 (v) (ND)** on the design event (`B2.md` (c)): for every anchor `S₀` and integer `m ≥ 0`
with `min{m + |S₀|, p} ≤ q`, `(ND; c_D, m)` holds. -/
theorem ND_of_Edes (m σ : Fin p → ℝ) (Γ : Matrix (Fin p) (Fin p) ℝ) (q : ℕ) (D : Data n p)
    {cψ : ℝ} (hn : 1 ≤ n) (hcψ : 0 < cψ) (hσ : ∀ j, 0 < σ j) (hΓ : Γ.IsHermitian)
    (hE : Edes m σ Γ q D)
    (hA5 : ∀ T : Finset (Fin p), T.Nonempty → T.card ≤ q →
      cψ / n ≤ lambdaMin (Γ.submatrix (Subtype.val : T → Fin p) Subtype.val))
    (S₀ : Finset (Fin p)) (mm : ℕ) (hm : min (mm + S₀.card) p ≤ q) :
    NDAvg n (Xmat D) S₀ (cD (cψ / 8)) mm := by
  refine ND n (Xmat D) (by positivity) (FW_of_Edes m σ Γ q D hn hcψ hσ hΓ hE hA5) S₀ mm ?_
  simpa using hm

/-- **L-DES §3 (v) (W)** (`B2.md` (d)): with `q = q_n(M)`, `|S₀| ≤ s`, `t ≤ M log n`,
`(ND; c_D, m_n(t))` holds on the design event. -/
theorem W_of_Edes (m σ : Fin p → ℝ) (Γ : Matrix (Fin p) (Fin p) ℝ) (D : Data n p)
    {cψ A M t : ℝ} (s K : ℕ) (hn : 1 ≤ n) (hn2 : 2 ≤ n) (hcψ : 0 < cψ) (hσ : ∀ j, 0 < σ j)
    (hΓ : Γ.IsHermitian) (hA : 1 ≤ A) (hM : 1 ≤ M) (hp2 : 2 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A)
    (hE : Edes m σ Γ (qwin n p s A M) D)
    (hA5 : ∀ T : Finset (Fin p), T.Nonempty → T.card ≤ qwin n p s A M →
      cψ / n ≤ lambdaMin (Γ.submatrix (Subtype.val : T → Fin p) Subtype.val))
    (S₀ : Finset (Fin p)) (hS₀ : S₀.card ≤ s) (ht : t ≤ M * Real.log n) :
    NDAvg n (Xmat D) S₀ (cD (cψ / 8)) (mcut n p S₀.card K t) :=
  ND_of_Edes m σ Γ _ D hn hcψ hσ hΓ hE hA5 S₀ _
    (window_min_le n p s S₀.card K A M t hn2 hA hM hp2 hpA hS₀ ht)

end Assembly

end SmcBvs
