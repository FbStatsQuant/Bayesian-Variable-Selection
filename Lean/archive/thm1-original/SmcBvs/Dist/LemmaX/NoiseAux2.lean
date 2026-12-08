import SmcBvs.Dist.LemmaX.NoiseAux

/-!
# Lemma X §2 helpers for `noise_consequences` (deterministic linear algebra / arithmetic)

* design facts: `Aof (noiseData X β ε) = Aof (DX X)`, centred columns, `col A ⊥ 1`, `μ ∈ col A_S` for `S ⊇ supp β`;
* `projSq` of the centred noise equals `projSq` of the noise (`P_T 1 = 0`);
* the size window: `m_n(t) + s₀ ≤ C_m t` and `min(d_t, K) ≤ m_n(t)` (X.md §0, l.60 and §2 (E3), (E4)).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

theorem Aof_noiseData (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (S : Finset (Fin p)) :
    Aof (noiseData X β ε) S = Aof (DX X) S := rfl

/-- `ssd` of a non-constant vector is positive (`n ≥ 2`). -/
theorem ssd_pos_of_nonconst (hn : 2 ≤ n) {u : Fin n → ℝ} (h : ¬ IsConstVec u) : 0 < ssd u := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  unfold ssd
  apply Real.sqrt_pos.mpr
  apply div_pos _ (by linarith)
  obtain ⟨i, hi⟩ : ∃ i, u i ≠ smean u := by
    by_contra hcon
    have hcon' : ∀ i, u i = smean u := fun i => by
      by_contra hne; exact hcon ⟨i, hne⟩
    exact h fun i k => (hcon' i).trans (hcon' k).symm
  exact Finset.sum_pos' (fun i _ => sq_nonneg _)
    ⟨i, Finset.mem_univ _, sq_pos_of_ne_zero (sub_ne_zero.mpr hi)⟩

/-- Standardised columns are centred: `∑ᵢ X_{ij} = 0`. -/
theorem sum_Xstd (D : Data n p) (hn : 1 ≤ n) (j : Fin p) : ∑ i, Xstd D i j = 0 := by
  have hn' : (n : ℝ) ≠ 0 := by positivity
  unfold Xstd
  rw [← Finset.sum_div, Finset.sum_sub_distrib]
  unfold xbar smean
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [mul_div_cancel₀ _ hn']
  simp

/-- `P_{A} 1 = 0` for a design with centred columns. -/
theorem colProj_one {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) (hA : ∀ j, ∑ i, A i j = 0) :
    colProj A *ᵥ (fun _ => (1 : ℝ)) = 0 := by
  obtain ⟨θ, hθ⟩ := colProj_mulVec_mem A (fun _ => (1 : ℝ))
  have h1 := colProj_orth A (fun _ => (1 : ℝ)) θ
  rw [hθ, sub_dotProduct] at h1
  have h2 : (fun _ : Fin n => (1 : ℝ)) ⬝ᵥ (A *ᵥ θ) = 0 := by
    simp only [dotProduct, one_mul, Matrix.mulVec]
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [← Finset.sum_mul, hA j, zero_mul]
  rw [h2, zero_sub, neg_eq_zero] at h1
  rw [hθ, dotProduct_self_eq_zero.1 h1]

/-- `P_A (Cε) = P_A ε` for a design with centred columns. -/
theorem colProj_eC {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) (hA : ∀ j, ∑ i, A i j = 0)
    (ε : Fin n → ℝ) : colProj A *ᵥ eC ε = colProj A *ᵥ ε := by
  have h : eC ε = ε - ((∑ k, ε k) / n) • (fun _ => (1 : ℝ)) := by
    funext i; simp [eC]
  rw [h, Matrix.mulVec_sub, Matrix.mulVec_smul, colProj_one A hA, smul_zero, sub_zero]

/-- `Aof (DX X)` has centred columns. -/
theorem Aof_col_sum (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (S : Finset (Fin p)) (j : S) :
    ∑ i, Aof (DX X) S i j = 0 := sum_Xstd (DX X) hn j

/-- `1ᵀ μ = 0`: `μ` is centred. -/
theorem muVec_sum (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) :
    ∑ i, muVec (DX X) β i = 0 := by
  have hn' : (n : ℝ) ≠ 0 := by positivity
  unfold muVec
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero fun j _ => ?_
  rw [← Finset.mul_sum]
  have : ∑ i, (xcol (DX X) j i - xbar (DX X) j) = 0 := by
    rw [Finset.sum_sub_distrib]
    unfold xbar smean
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    rw [mul_div_cancel₀ _ hn']
    simp
  rw [this, mul_zero]

/-- `μ ∈ col A_S` for `S ⊇ supp β` (`μ = A_S (d_j β_j)_{j ∈ S}`; non-constant columns). -/
theorem muVec_mem (hn : 2 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {S : Finset (Fin p)} (hS : suppF β ⊆ S) :
    ∃ θ : S → ℝ, muVec (DX X) β = Aof (DX X) S *ᵥ θ := by
  refine ⟨fun j => dcol (DX X) j * β j, ?_⟩
  funext i
  have hd : ∀ j, dcol (DX X) j ≠ 0 := fun j => (ssd_pos_of_nonconst hn (hnc j)).ne'
  simp only [Matrix.mulVec, dotProduct, Aof, Matrix.of_apply, muVec]
  have h1 : ∀ j : S, Xstd (DX X) i j * (dcol (DX X) j * β j)
      = β j * (xcol (DX X) j i - xbar (DX X) j) := by
    intro j
    unfold Xstd
    field_simp [hd j]
  rw [Finset.sum_congr rfl fun j _ => h1 j]
  rw [Finset.sum_coe_sort S (fun j => β j * (xcol (DX X) j i - xbar (DX X) j))]
  symm
  apply Finset.sum_subset (Finset.subset_univ _)
  intro j _ hj
  have : β j = 0 := by
    by_contra hb
    exact hj (hS (by simp [suppF, hb]))
  rw [this, zero_mul]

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

/-! ### The size window -/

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

end SmcBvs.LX
