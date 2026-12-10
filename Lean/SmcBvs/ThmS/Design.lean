import SmcBvs.ThmS.Consts
import SmcBvs.Design.BR
import SmcBvs.Dist.LemmaX.P1Aux

/-!
# Theorem 2, Part D: the design event

At unit noise the design event gives the energy bound and the Gram floor throughout the
window. On a completion of a model missing a strong predictor, the population floor A7′(a)
and the quadratic Gram bound give the signal loss required by the fixed-design theorem.
`design_step_fd` concludes the class `FDClassW`; `design_step` (Lemma B.5 with the earlier class `FDClass`)
keeps its statement because Corollary 3 uses it, and is derived from `design_step_fd`.
-/

noncomputable section
open scoped ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS
namespace PD

variable {n p : ℕ}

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

/-- The ceiling branch of the window pays the prior tail. -/
private lemma window_tail_bound {s s0 : ℕ} {A : ℝ} (hA : 1 ≤ A) (hn : 3 ≤ n) (hs : s0 ≤ s) :
    qwin n p s A 1 = p ∨ (n : ℝ) ^ ((s0 : ℝ) * (A + 1) + 1) ≤ (2 : ℝ) ^ qwin n p s A 1 := by
  unfold qwin
  rw [mul_one]
  by_cases hp : p ≤ ⌈Cq s A * Real.log n⌉₊
  · exact Or.inl (min_eq_left hp)
  right
  rw [min_eq_right (le_of_not_ge hp)]
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hlog : 0 ≤ Real.log n := by linarith [log_ge_one hn]
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hs' : (s0 : ℝ) ≤ s := by exact_mod_cast hs
  have hcoef : (s0 : ℝ) * (A + 1) + 1 ≤ 2 * ((s : ℝ) * (A + 2) + 4) := by
    have h1 := mul_le_mul_of_nonneg_right hs' (show 0 ≤ A + 1 by linarith)
    have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg _
    nlinarith [mul_nonneg hs0 (show 0 ≤ A by linarith)]
  apply (Real.log_le_log_iff (Real.rpow_pos_of_pos hn0 _) (pow_pos (by norm_num : (0 : ℝ) < 2) _)).mp
  rw [Real.log_rpow hn0, Real.log_pow]
  calc ((s0 : ℝ) * (A + 1) + 1) * Real.log n
      ≤ 2 * ((s : ℝ) * (A + 2) + 4) * Real.log n := mul_le_mul_of_nonneg_right hcoef hlog
    _ = (Cq s A * Real.log n) * Real.log 2 := by unfold Cq; field_simp [hl2.ne'] <;> ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (Nat.le_ceil _) hl2.le

/-- The threshold at a strong coordinate, expressed in population units at unit noise. -/
private lemma strong_coordinate {tr : TruthSeq} {φ Cβ : ℝ} (hn : 1 ≤ n) (hp : 1 ≤ tr.p n)
    (hσ : tr.σ n = 1) (hCβ : 0 ≤ Cβ) {j : Fin (tr.p n)} (hj : j ∈ Jsel tr φ Cβ n) :
    4 * (Cβ ^ 2 / 16) * Real.log n ≤
      (n : ℝ) / 2 * (φ ^ 2 * (tr.sd n j * tr.β n j) ^ 2) := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hlog := half_log_le_log_p_sqrt hn hp
  have hlog0 : 0 ≤ Real.log n := Real.log_nonneg (by exact_mod_cast hn)
  have ht2 : tNp n (tr.p n) ^ 2 = Real.log ((tr.p n : ℝ) * Real.sqrt n) / n :=
    Real.sq_sqrt (div_nonneg (by linarith) hn0.le)
  simp only [Jsel, Finset.mem_filter] at hj
  have ht0 : 0 ≤ tNp n (tr.p n) := Real.sqrt_nonneg _
  have hsq := pow_le_pow_left₀ (mul_nonneg hCβ ht0) hj.2 2
  rw [mul_pow, mul_pow, ht2, TruthSeq.beff, hσ, div_one, mul_pow, sq_abs] at hsq
  rw [← mul_div_assoc, div_le_iff₀ hn0] at hsq
  nlinarith only [hsq, mul_le_mul_of_nonneg_left hlog (sq_nonneg Cβ)]

/-- A missed strong coordinate survives every fit on S. Transport its population
quadratic form to the residual using the Gram inequality on the completion. -/
private lemma signal_on_completion {tr : TruthSeq} {A φ Cβ : ℝ} {q : ℕ}
    {X : Fin n → Fin (tr.p n) → ℝ} (hn : 2 ≤ n) (hp : 1 ≤ tr.p n) (hσ : tr.σ n = 1)
    (hCβ : 0 ≤ Cβ) (hfloor : SmallSetFloor tr A φ) (hΓ : (Matrix.of (tr.corr n)).IsHermitian)
    (hsd : ∀ j, 0 < tr.sd n j) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (hE1 : E1 (tr.sd n) (DX X)) (hE2 : E2 (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q (DX X))
    (S : Finset (Fin (tr.p n))) (hmiss : ¬ Jsel tr φ Cβ n ⊆ S)
    (hadded : (S \ suppF (tr.β n)).card ≤ j0sel A (tr.S0 n).card)
    (hwin : (S ∪ suppF (tr.β n)).card ≤ q) (γ : S → ℝ) :
    4 * (Cβ ^ 2 / 16) * Real.log n ≤
      (muVec (DX X) (tr.β n) - colSub (Xmat (DX X)) S *ᵥ γ) ⬝ᵥ
        (muVec (DX X) (tr.β n) - colSub (Xmat (DX X)) S *ᵥ γ) := by
  classical
  obtain ⟨j, hj, hjS⟩ := Finset.not_subset.mp hmiss
  have hj0 : j ∈ suppF (tr.β n) := by
    rw [← S0_eq_suppF tr n]
    have hmem := hj
    simp only [Jsel, Finset.mem_filter] at hmem
    exact hmem.1
  let T := S ∪ suppF (tr.β n)
  have h0 : suppF (tr.β n) ⊆ T := Finset.subset_union_right
  have hS : S ⊆ T := Finset.subset_union_left
  let θ : suppF (tr.β n) → ℝ := fun k => thetaVec (DX X) (tr.β n) k
  let u : T → ℝ := padVec (inclSub h0) θ - padVec (inclSub hS) γ
  have hfit : colSub (Xmat (DX X)) T *ᵥ u =
      muVec (DX X) (tr.β n) - colSub (Xmat (DX X)) S *ᵥ γ := by
    dsimp only [u]
    rw [Matrix.mulVec_sub, pad_mulVec (inclSub_injective h0), pad_mulVec (inclSub_injective hS),
      LX.muVec_eq_theta hn hnc] <;> rfl
  let k : T := ⟨j, h0 hj0⟩
  have hk0 : padVec (inclSub h0) θ k = θ ⟨j, hj0⟩ :=
    padVec_apply (inclSub_injective h0) θ ⟨j, hj0⟩
  have hkS : padVec (inclSub hS) γ k = 0 := by
    apply padVec_apply_of_notMem
    rintro ⟨i, hi⟩
    have hij : (i : Fin (tr.p n)) = j := congrArg Subtype.val hi
    exact hjS (hij ▸ i.property)
  have huk : u k = thetaVec (DX X) (tr.β n) j := by
    change padVec (inclSub h0) θ k - padVec (inclSub hS) γ k = _
    rw [hk0, hkS, sub_zero]
  let v : T → ℝ := fun i => tr.sd n i / dcol (DX X) i * u i
  let w := padVec (Subtype.val : T → Fin (tr.p n)) v
  have hwj : w j = tr.sd n j * tr.β n j := by
    have he : w j = v k := padVec_apply Subtype.val_injective v k
    rw [he]
    change tr.sd n j / dcol (DX X) j * u k = _
    rw [huk, thetaVec]
    have hd : dcol (DX X) j ≠ 0 := (LX.ssd_pos_of_nonconst hn (hnc j)).ne'
    field_simp [hd] <;> ring
  have hwT : ∀ i, i ∉ T → w i = 0 := by
    intro i hi
    apply padVec_apply_of_notMem
    rintro ⟨a, rfl⟩
    exact hi a.property
  have hfl : φ ^ 2 ≤ lambdaMin (corrMat tr n T) := by
    have hcard : (S \ tr.S0 n).card ≤ j0sel A (tr.S0 n).card := by
      simpa only [S0_eq_suppF] using hadded
    have hf := hfloor.floor n (S \ tr.S0 n) Finset.sdiff_disjoint hcard
    rw [Finset.union_sdiff_self_eq_union, Finset.union_comm, S0_eq_suppF] at hf
    exact hf
  have hpop := rayleigh_supp (Matrix.of (tr.corr n)) hΓ (show T.Nonempty from ⟨j, h0 hj0⟩) hfl w hwT
  have hcoord : (tr.sd n j * tr.β n j) ^ 2 ≤ w ⬝ᵥ w := by
    rw [← hwj, sq]
    exact Finset.single_le_sum (f := fun i => w i * w i) (fun i _ => mul_self_nonneg _) (Finset.mem_univ j)
  have hquad := gram_quad_one (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q (DX X)
    (by omega) hsd hE1 hE2 T hwin u
  rw [quad_G, hfit] at hquad
  exact (strong_coordinate (by omega) hp hσ hCβ hj).trans
    ((mul_le_mul_of_nonneg_left ((mul_le_mul_of_nonneg_left hcoord (sq_nonneg φ)).trans hpop)
      (show 0 ≤ (n : ℝ) / 2 by positivity)).trans hquad)

/-- The design event at unit noise supplies the fixed-design class `FDClassW` for each selection threshold. -/
theorem design_step_fd {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} {s : ℕ}
    {A L cψ κbar φ : ℝ} (h : SelAssumptions tr P s A L cψ κbar φ) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hcψ : 0 < cψ) (hκ : 0 < κbar) (hφ0 : 0 < φ) (n : ℕ) (hσ : tr.σ n = 1)
    (hnW : nWindow tr s A L cψ ≤ n) (hnB : nB s A L ≤ n) (hn2s : 2 * s ≤ n) :
    P n {D | (fun i => (D i).1) ∉ Agood tr s A n}
        ≤ ENNReal.ofReal (5 * (tr.p n : ℝ) * Real.exp (-(c2 * n / L ^ 4))) ∧
      ∀ X ∈ Agood tr s A n, ∀ Cβ : ℝ, Csel s A < Cβ →
        FDClassW n (tr.p n) (tr.S0 n).card (qwin n (tr.p n) s A 1) A (2 * κbar) (cψ / 8)
          (Cβ ^ 2 / 16) (Cq s A + 1) X (tr.β n) (Jsel tr φ Cβ n) ∧
        (BetaMinAt tr φ Cβ n → Jsel tr φ Cβ n = suppF (tr.β n)) := by
  classical
  have hL0 : 0 < L := by linarith
  obtain ⟨hnB3, -⟩ := nB_spec s hA hL0
  have hn3 : 3 ≤ n := hnB3.trans hnB
  have hnR : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  obtain ⟨hp2, -⟩ := h.dim.bounds n (by omega)
  obtain ⟨hSG, hNC⟩ := window_of_le h (by linarith) hnW
  have hlog0 : 0 < Real.log n := Real.log_pos (by exact_mod_cast (by omega : 1 < n))
  have hMn : (1 : ℝ) ≤ Real.sqrt n / Real.log n := by
    rw [le_div_iff₀ hlog0, one_mul]; exact log_le_sqrt_self hnR
  have hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n) := fun j => h.subg.memLp_two n j
  have hW := ldes_window (tr := tr) (P := P) (M := 1) hL hA hcψ hκ.le le_rfl h.gl h.dim h.sparse h.snr n
    hL2 (fun j => h.subg.var_pos n j) (by rw [mul_one]; exact hSG) (by rw [mul_one]; exact hNC) hnB hMn
  refine ⟨(measure_mono fun D hD => hD).trans hW.1, fun X hX Cβ hCβ => ?_⟩
  obtain ⟨⟨-, hret, -, -, -⟩, hE2, hFW, ⟨-, hmu, -, -, -⟩, -⟩ := hW.2 (DX X) hX
  have hS0 := S0_eq_suppF tr n
  have hs := h.sparse.card_S0_le n
  have hsp : (tr.S0 n).card ≤ tr.p n := (Finset.card_le_univ _).trans (by simp)
  have hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j) := by
    intro j
    have hj : j ∈ retained (DX X) := by rw [hret]; exact Finset.mem_univ j
    exact (Finset.mem_filter.mp hj).2
  have hA0 : 0 ≤ A := by linarith
  have hCβ0 : 0 ≤ Cβ := (show 0 ≤ Csel s A by unfold Csel; positivity).trans hCβ.le
  have hJ : Jsel tr φ Cβ n ⊆ tr.S0 n := Finset.filter_subset _ _
  refine ⟨{
    nonconst := hnc
    card_S0 := by rw [hS0]
    S0_le_K := le_min hsp ((Nat.le_div_iff_mul_le (by norm_num : 0 < 2)).2 (by omega))
    J_sub := by simpa only [← hS0] using hJ
    window_lo := card_le_qwin n (tr.p n) s _ hA0 le_rfl hn3 hs hsp
    window_hi := ⟨min_le_left _ _, by simpa only [mul_one] using qwin_le_log n (tr.p n) s hA0 (M := 1) le_rfl hn3⟩
    window_tail := window_tail_bound hA hn3 hs
    energy := by simpa only [hσ, one_pow, mul_one] using hmu
    floor := hFW
    sig := ?_ }, ?_⟩
  · have hΓ : (Matrix.of (tr.corr n)).IsHermitian := (Gam_posSemidef (Px := tr.Px n) hL2).isHermitian
    exact signal_on_completion (by omega) (by omega) hσ hCβ0 h.floor hΓ
      (fun j => Real.sqrt_pos.2 (h.subg.var_pos n j)) hnc hX.1.1 hE2
  · intro hbm
    rw [← hS0]
    apply Finset.Subset.antisymm hJ
    intro j hj
    exact Finset.mem_filter.mpr ⟨hj, hbm j hj⟩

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
  -- probability bound, (F_w) on the window, and the non-constancy/size/energy fields: from `design_step_fd`
  obtain ⟨hPdes, hgood⟩ := design_step_fd h hA hL hcψ hκ hφ0 n hσ hnW hnB hn2s
  refine ⟨hPdes, fun X hX => ?_⟩
  obtain ⟨hcl, -⟩ := hgood X hX (Csel s A + 1) (lt_add_one _)
  have hL0 : 0 < L := by linarith
  obtain ⟨hnB3, -⟩ := nB_spec s hA hL0
  have hn3 : 3 ≤ n := hnB3.trans hnB
  have hn1 : 1 ≤ n := by omega
  have hnR : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  obtain ⟨hp2, hpA⟩ := h.dim.bounds n (by omega)
  have hlog0 : 0 < Real.log n := Real.log_pos (by exact_mod_cast (by omega : 1 < n))
  have hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n) := fun j => h.subg.memLp_two n j
  have hS0 := S0_eq_suppF tr n
  set s0 := (tr.S0 n).card with hs0
  have hs0s : s0 ≤ s := h.sparse.card_S0_le n
  have hs01 : 1 ≤ s0 := h.s0_pos n
  have hσj : ∀ j, 0 < tr.sd n j := fun j => Real.sqrt_pos.2 (h.subg.var_pos n j)
  have hΓ : (Matrix.of (tr.corr n)).IsHermitian := (Gam_posSemidef (Px := tr.Px n) hL2).isHermitian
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
    have h12 := half_log_le_log_p_sqrt (n := n) (p := tr.p n) hn1 (by omega)
    have hT0 : 0 ≤ Real.log ((tr.p n : ℝ) * Real.sqrt n) / n := div_nonneg (by linarith) hnR.le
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
      nlinarith [mul_le_mul_of_nonneg_left h12 (sq_nonneg Cβ)]
    have k4 : φ ^ 2 * tr.beff n j ^ 2 * n ≤ 2 * thetaVec (DX X) (tr.β n) j ^ 2 * (φ ^ 2 * n) := by
      nlinarith [mul_pos hφ2 hnR]
    nlinarith
  refine ⟨⟨hcl.nonconst, hcl.card_S0, hcl.S0_le_K, hcl.energy, ?_, ?_⟩, ?_, ?_⟩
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
    exact hcl.floor _ hT hTq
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
