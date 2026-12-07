import SmcBvs.ThmS.FD.Defs
import SmcBvs.Design.BR

/-!
# THM2 Part D, Step 2 and Lemma B.5: the design event and the class of Theorem FD

For the unit-noise truth (`σ = 1`; Step 1) at a sample size `n ≥ max{n_{C_q+1}, n_B(s,A,L), 2s}`:
the design event `𝒜_n := 𝓔⁺_des(q_n)` (`EdesPlus` at window `q_n = qwin n p s A 1`, Thm 1's event with `M = 1`)
has outer probability `≤ 5p e^{-c₂n/L⁴}` (Lemma B.5 (o), via `ldes_window`), and on it the raw design `X` satisfies
`FDClass n p s₀ A (2κ̄) (φ/2) (c_ψ/8) X β` (Lemma B.5 (i)–(iv)), `J_n ⊆ J^samp(C_β²/16)` and, under A7′(b) at `n`,
BM(`C_β²/16`) (Lemma B.5 (v), (vi)).

Route deviation R1 (allowed by the brief): (E) is taken from Thm 1's event `E₀` (`BR_E`) with `M_E = 2κ̄`, instead
of Lemma B.4's `M_E = 2s²κ̄/φ²`; Lemma B.4 is not needed.
(F_λ) uses `gram_floor_one`, a single-set copy of `gram_floor` (`Design/B2.lean`) fed by A7′(a) with `c_ψ := nφ²`.
-/

noncomputable section
open scoped ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS
namespace PD

variable {n p : ℕ}

/-- **B2(a) for one set `T`** (copy of `gram_floor`, `Design/B2.lean`, with the A5 hypothesis only at `T`). -/
theorem gram_floor_one (m σ : Fin p → ℝ) (Γ : Matrix (Fin p) (Fin p) ℝ) (q : ℕ) (D : Data n p)
    {cψ : ℝ} (hn : 1 ≤ n) (hcψ : 0 < cψ) (hσ : ∀ j, 0 < σ j) (hΓ : Γ.IsHermitian)
    (hE1 : E1 σ D) (hE2 : E2 m σ Γ q D) (T : Finset (Fin p)) (hT : T.Nonempty) (hTq : T.card ≤ q)
    (hA5 : cψ / n ≤ lambdaMin (Γ.submatrix (Subtype.val : T → Fin p) Subtype.val)) :
    cψ / 4 ≤ lambdaMin ((colSub (Xmat D) T)ᵀ * colSub (Xmat D) T) := by
  have : Nonempty T := hT.to_subtype
  rw [le_lambdaMin_iff (isHermitian_gram _)]
  intro u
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
  have hmul : (n : ℝ)⁻¹ * (∑ i, (a + ∑ j, w j * zrow m σ D i j) ^ 2) ≥
      (1 / 2) * (a ^ 2 + w ⬝ᵥ Γ *ᵥ w) := hE
  have hS : (n : ℝ) / 2 * (a ^ 2 + w ⬝ᵥ Γ *ᵥ w)
      ≤ ∑ i, (a + ∑ j, w j * zrow m σ D i j) ^ 2 := by
    have := mul_le_mul_of_nonneg_left hmul hnpos.le
    rw [mul_inv_cancel_left₀ hnpos.ne'] at this
    linarith
  have hwq : cψ / n * (w ⬝ᵥ w) ≤ w ⬝ᵥ Γ *ᵥ w := hA
  have ha2 : 0 ≤ a ^ 2 := sq_nonneg a
  have h5 : (n : ℝ) / 2 * (cψ / n * (w ⬝ᵥ w)) = cψ / 2 * (w ⬝ᵥ w) := by field_simp
  have h6 : cψ / 2 * (w ⬝ᵥ w) ≤ (n : ℝ) / 2 * (w ⬝ᵥ Γ *ᵥ w) := by
    rw [← h5]; exact mul_le_mul_of_nonneg_left hwq (by positivity)
  have h7 : cψ / 2 * ((1 / 2) * (u ⬝ᵥ u)) ≤ cψ / 2 * (ũ ⬝ᵥ ũ) :=
    mul_le_mul_of_nonneg_left hratio (by positivity)
  rw [hww] at h6
  nlinarith [h6, h7, hS, ha2, hnpos]

/-! ## Arithmetic -/

lemma S0_eq_suppF (tr : TruthSeq) (n : ℕ) : tr.S0 n = suppF (tr.β n) := by
  classical
  ext j
  simp [TruthSeq.S0, suppF]

/-- `log x ≤ √x` for `x > 0`. -/
lemma log_le_sqrt_self {x : ℝ} (hx : 0 < x) : Real.log x ≤ Real.sqrt x := by
  have hs : 0 < Real.sqrt x := Real.sqrt_pos.2 hx
  have h2 := Real.add_one_le_exp (Real.log (Real.sqrt x) - 1)
  rw [Real.exp_sub, Real.exp_log hs] at h2
  have he : 2 ≤ Real.exp 1 := by have := Real.add_one_le_exp 1; linarith
  have h3 : Real.log (Real.sqrt x) * Real.exp 1 ≤ Real.sqrt x := by
    have : Real.log (Real.sqrt x) ≤ Real.sqrt x / Real.exp 1 := by linarith
    rwa [le_div_iff₀ (Real.exp_pos 1)] at this
  rw [Real.log_sqrt hx.le] at h3
  by_cases hl : 0 ≤ Real.log x
  · nlinarith
  · linarith

/-- **B.5 (iii), arithmetic**: `|S₀ ∪ J| ≤ q_n` for `|J| ≤ j₀(s₀)`, `s₀ ≤ s`, `n ≥ 2`. -/
lemma card_union_le_qwin (n s s0 : ℕ) {A : ℝ} (hA : 0 ≤ A) (hn : 2 ≤ n) (hs0 : s0 ≤ s)
    (S J : Finset (Fin p)) (hS : S.card = s0) (hJ : J.card ≤ j0sel A s0) :
    (S ∪ J).card ≤ qwin n p s A 1 := by
  unfold qwin
  refine le_min ((Finset.card_le_univ _).trans (by simp)) ?_
  have h1 : (S ∪ J).card ≤ s0 + j0sel A s0 := (Finset.card_union_le _ _).trans (by omega)
  have hc : ((j0sel A s0 : ℕ) : ℝ) ≤ (2 * A + 1) * s0 + 2 := by
    unfold j0sel
    push_cast
    have := Nat.ceil_lt_add_one (show 0 ≤ (2 * A + 1) * (s0 : ℝ) by positivity)
    linarith
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hlogn : Real.log 2 ≤ Real.log n :=
    Real.log_le_log (by norm_num) (by exact_mod_cast hn)
  have hs' : (s0 : ℝ) ≤ s := by exact_mod_cast hs0
  have hK : 0 ≤ 2 * ((s : ℝ) * (A + 2) + 4) := by positivity
  have hCq : 2 * ((s : ℝ) * (A + 2) + 4) ≤ Cq s A * 1 * Real.log n := by
    unfold Cq
    rw [mul_one, div_mul_eq_mul_div, le_div_iff₀ hlog2]
    exact mul_le_mul_of_nonneg_left hlogn hK
  have hAs : A * s0 ≤ A * s := mul_le_mul_of_nonneg_left hs' hA
  have h2 : ((s0 + j0sel A s0 : ℕ) : ℝ) ≤ Cq s A * 1 * Real.log n := by
    push_cast
    nlinarith
  have h3 : s0 + j0sel A s0 ≤ ⌈Cq s A * 1 * Real.log n⌉₊ := by
    have := h2.trans (Nat.le_ceil _)
    exact_mod_cast this
  exact h1.trans h3

/-- The window index: from `nWindow` on, A4 and A5 hold on sets of at most `(C_q+1) log n` predictors. -/
lemma window_of_le {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} {s : ℕ} {A L cψ κbar φ : ℝ}
    (h : SelAssumptions tr P s A L cψ κbar φ) (hA : 0 ≤ A) {n : ℕ} (hn : nWindow tr s A L cψ ≤ n) :
    SubGaussianAt tr L (Cq s A + 1) n ∧ NoNearCollinearityAt tr cψ (Cq s A + 1) n := by
  have hC : 0 < Cq s A + 1 := by have := Cq_pos s hA; linarith
  obtain ⟨nc1, h1⟩ := h.subg.mgf_le (Cq s A + 1) hC
  obtain ⟨nc2, h2⟩ := h.nec.lmin_ge (Cq s A + 1) hC
  have hne : max nc1 nc2 ∈ {m : ℕ | ∀ n : ℕ, m ≤ n →
      SubGaussianAt tr L (Cq s A + 1) n ∧ NoNearCollinearityAt tr cψ (Cq s A + 1) n} :=
    fun k hk => ⟨h1 k ((le_max_left _ _).trans hk), h2 k ((le_max_right _ _).trans hk)⟩
  exact Nat.sInf_mem ⟨_, hne⟩ n hn

/-- The design event `𝒜_n` of Step 2 (Thm 1's `𝓔⁺_des` at window `M = 1`). -/
abbrev Agood (tr : TruthSeq) (s : ℕ) (A : ℝ) (n : ℕ) : Set (Fin n → Fin (tr.p n) → ℝ) :=
  {X | EdesPlus tr (qwin n (tr.p n) s A 1) n (DX X)}

/-- **Step 2 / Lemma B.5** for the unit-noise truth (`σ = 1`), at `n ≥ max{n_{C_q+1}, n_B, 2s}`. -/
theorem design_step {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} {s : ℕ}
    {A L cψ κbar φ : ℝ} (h : SelAssumptions tr P s A L cψ κbar φ) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hcψ : 0 < cψ) (hκ : 0 < κbar) (hφ0 : 0 < φ) (n : ℕ) (hσ : tr.σ n = 1)
    (hnW : nWindow tr s A L cψ ≤ n) (hnB : nB s A L ≤ n) (hn2s : 2 * s ≤ n) :
    P n {D | (fun i => (D i).1) ∉ Agood tr s A n}
        ≤ ENNReal.ofReal (5 * (tr.p n : ℝ) * Real.exp (-(c2 * n / L ^ 4))) ∧
      ∀ X ∈ Agood tr s A n,
        FDClass n (tr.p n) (tr.S0 n).card A (2 * κbar) (φ / 2) (cψ / 8) X (tr.β n) ∧
        (∀ Cβ : ℝ, 0 ≤ Cβ → Jsel tr φ Cβ n ⊆ Jsamp n (Cβ ^ 2 / 16) (φ / 2) X (tr.β n)) ∧
        (∀ Cβ : ℝ, 0 ≤ Cβ → BetaMinAt tr φ Cβ n → BM n (Cβ ^ 2 / 16) (φ / 2) X (tr.β n)) := by
  classical
  have hL0 : 0 < L := by linarith
  obtain ⟨hnB3, -⟩ := nB_spec s hA hL0
  have hn3 : 3 ≤ n := hnB3.trans hnB
  have hn1 : 1 ≤ n := by omega
  have hnR : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  obtain ⟨hp2, hpA⟩ := h.dim.bounds n (by omega)
  obtain ⟨hSG, hNC⟩ := window_of_le h (by linarith) hnW
  have hlog0 : 0 < Real.log n := Real.log_pos (by exact_mod_cast (by omega : 1 < n))
  have hMn : (1 : ℝ) ≤ Real.sqrt n / Real.log n := by
    rw [le_div_iff₀ hlog0, one_mul]; exact log_le_sqrt_self hnR
  have hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n) := fun j => h.subg.memLp_two n j
  have hW := ldes_window (tr := tr) (P := P) (M := 1) hL hA hcψ hκ.le le_rfl h.gl h.dim h.sparse h.snr n
    hL2 (fun j => h.subg.var_pos n j) (by rw [mul_one]; exact hSG) (by rw [mul_one]; exact hNC) hnB hMn
  refine ⟨(measure_mono fun D hD => hD).trans hW.1, fun X hX => ?_⟩
  obtain ⟨⟨-, hret, -, -, -⟩, -, hFW, ⟨-, hmu, -, -, -⟩, -, -, -⟩ := hW.2 (DX X) hX
  have hS0 := S0_eq_suppF tr n
  set s0 := (tr.S0 n).card with hs0
  have hs0s : s0 ≤ s := h.sparse.card_S0_le n
  have hs01 : 1 ≤ s0 := h.s0_pos n
  have hσj : ∀ j, 0 < tr.sd n j := fun j => Real.sqrt_pos.2 (h.subg.var_pos n j)
  have hΓ : (Matrix.of (tr.corr n)).IsHermitian := by
    have := (Gam_posSemidef (Px := tr.Px n) hL2).isHermitian
    rwa [Gam_eq] at this
  have hE1 : E1 (tr.sd n) (DX X) := hX.1.1
  -- θ*_j² ≥ b_j²/2 (Lemma B.5 (v))
  have hθ : ∀ j, tr.beff n j ^ 2 / 2 ≤ thetaVec (DX X) (tr.β n) j ^ 2 := by
    intro j
    have hb : tr.beff n j = |tr.β n j| * tr.sd n j := by
      unfold TruthSeq.beff; rw [hσ, div_one]
    rw [hb]
    unfold thetaVec
    have := (hE1 j).1
    rw [mul_pow, mul_pow, sq_abs]
    nlinarith [sq_nonneg (tr.β n j)]
  -- the sample beta-min at one `j` (Lemma B.5 (vi))
  have hBMj : ∀ Cβ : ℝ, 0 ≤ Cβ → ∀ j, Cβ * tNp n (tr.p n) ≤ φ * tr.beff n j →
      Cβ ^ 2 / 16 * Real.log n / (n * (φ / 2) ^ 2) ≤ thetaVec (DX X) (tr.β n) j ^ 2 := by
    intro Cβ hCβ j hj
    have hpR : (1 : ℝ) ≤ tr.p n := by exact_mod_cast (by omega : 1 ≤ tr.p n)
    have hsn : 0 < Real.sqrt n := Real.sqrt_pos.2 hnR
    have hlp : Real.log ((tr.p n : ℝ) * Real.sqrt n) = Real.log (tr.p n) + Real.log n / 2 := by
      rw [Real.log_mul (by positivity) hsn.ne', Real.log_sqrt hnR.le]
    have hlogp : 0 ≤ Real.log (tr.p n : ℝ) := Real.log_nonneg hpR
    have hT0 : 0 ≤ Real.log ((tr.p n : ℝ) * Real.sqrt n) / n := by
      rw [hlp]; positivity
    have ht2 : tNp n (tr.p n) ^ 2 = Real.log ((tr.p n : ℝ) * Real.sqrt n) / n := by
      unfold tNp; rw [Real.sq_sqrt hT0]
    have ht0 : 0 ≤ tNp n (tr.p n) := Real.sqrt_nonneg _
    have hsq : (Cβ * tNp n (tr.p n)) ^ 2 ≤ (φ * tr.beff n j) ^ 2 :=
      pow_le_pow_left₀ (mul_nonneg hCβ ht0) hj 2
    rw [mul_pow, mul_pow, ht2] at hsq
    have hφ2 : 0 < φ ^ 2 := by positivity
    rw [div_le_iff₀ (by positivity)]
    have hθj := hθ j
    -- `Cβ² log n / 16 ≤ θ² n φ² / 4`
    have k1 : Cβ ^ 2 * (Real.log ((tr.p n : ℝ) * Real.sqrt n) / n) * n
        = Cβ ^ 2 * Real.log ((tr.p n : ℝ) * Real.sqrt n) := by field_simp
    have k2 : Cβ ^ 2 * Real.log ((tr.p n : ℝ) * Real.sqrt n) ≤ φ ^ 2 * tr.beff n j ^ 2 * n := by
      rw [← k1]; exact mul_le_mul_of_nonneg_right hsq hnR.le
    have k3 : Cβ ^ 2 * Real.log n ≤ 2 * (Cβ ^ 2 * Real.log ((tr.p n : ℝ) * Real.sqrt n)) := by
      rw [hlp]; nlinarith [sq_nonneg Cβ]
    have k4 : φ ^ 2 * tr.beff n j ^ 2 * n ≤ 2 * thetaVec (DX X) (tr.β n) j ^ 2 * (φ ^ 2 * n) := by
      nlinarith [mul_pos hφ2 hnR]
    nlinarith
  refine ⟨⟨fun j hj => ?_, by rw [← hS0], ?_, ?_, ?_, ?_⟩, ?_, ?_⟩
  · have hj' : j ∈ retained (DX X) := by rw [hret]; exact Finset.mem_univ j
    exact (Finset.mem_filter.1 hj').2 hj
  · -- s₀ ≤ K
    unfold capK
    refine le_min ?_ ?_
    · exact (Finset.card_le_univ _).trans (by simp)
    · exact (Nat.le_div_iff_mul_le (by norm_num)).2 (by omega)
  · -- (E)
    rw [hσ] at hmu; linarith
  · -- (F_λ)
    intro J hJ hJc
    rw [← hS0] at hJ ⊢
    have hT : (tr.S0 n ∪ J).Nonempty :=
      (Finset.card_pos.1 (by omega : 0 < (tr.S0 n).card)).mono Finset.subset_union_left
    have hTq := card_union_le_qwin (p := tr.p n) n s s0 (by linarith) (by omega) hs0s _ J rfl hJc
    have hfl := h.floor.floor n J hJ hJc
    have hA5 : (n * φ ^ 2) / n ≤ lambdaMin ((Matrix.of (tr.corr n)).submatrix
        (Subtype.val : (tr.S0 n ∪ J : Finset _) → Fin (tr.p n)) Subtype.val) := by
      rw [mul_div_cancel_left₀ _ hnR.ne']; exact hfl
    have := gram_floor_one (tr.mean n) (tr.sd n) _ _ (DX X) hn1 (by positivity) hσj hΓ hE1 hX.1.2 _ hT
      hTq hA5
    show ((n : ℝ) - 1) * (φ / 2) ^ 2 ≤ lambdaMin ((colSub (Xmat (DX X)) (tr.S0 n ∪ J))ᵀ *
      colSub (Xmat (DX X)) (tr.S0 n ∪ J))
    refine le_trans ?_ this
    nlinarith [sq_nonneg φ]
  · -- (F_w)
    intro J hJ hJc
    rw [← hS0] at hJ ⊢
    have hT : (tr.S0 n ∪ J).Nonempty :=
      (Finset.card_pos.1 (by omega : 0 < (tr.S0 n).card)).mono Finset.subset_union_left
    have hwin := window_min_le n (tr.p n) s s0 (capK n (tr.p n)) A 1 0 (by omega) hA le_rfl hp2 hpA hs0s
      (by rw [one_mul]; exact hlog0.le)
    have hc1 : (tr.S0 n ∪ J).card ≤ msharp n (tr.p n) s0 + s0 := by
      have := Finset.card_union_le (tr.S0 n) J
      unfold msharp at hJc ⊢
      omega
    have hc2 : (tr.S0 n ∪ J).card ≤ tr.p n := (Finset.card_le_univ _).trans (by simp)
    have hTq : (tr.S0 n ∪ J).card ≤ qwin n (tr.p n) s A 1 := (le_min hc1 hc2).trans hwin
    exact hFW _ hT hTq
  · -- `J_n ⊆ J^samp`
    intro Cβ hCβ j hj
    unfold Jsel at hj
    rw [Finset.mem_filter] at hj
    unfold Jsamp
    rw [Finset.mem_filter, ← hS0]
    exact ⟨hj.1, hBMj Cβ hCβ j hj.2⟩
  · -- BM
    intro Cβ hCβ hbm j hj
    rw [← hS0] at hj
    exact hBMj Cβ hCβ j (hbm j hj)

end PD
end TS
end SmcBvs
