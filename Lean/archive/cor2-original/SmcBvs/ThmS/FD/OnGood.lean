import SmcBvs.ThmS.FD.GoodDefs

/-!
# Theorem FD: Lemma C.4 (deterministic consequences of `𝒢_n`) (W1, skeleton)

`THM2.md` §4 Part C, Lemma C.4 (a)–(d), in the frame (`y_c = μ + e_c`, `Q^c_S = Qscore n X_S y_c`, `b = b₀ s_y²`).
All hypotheses at `n` are bundled in `FDHyp` (class, `n₀` conditions `NCond`, `2 ≤ p ≤ n^A`).
`δ_n` is the `p`-free `deltaN` (Frame docstring); (b) uses `msharp_add_le` to pass from `C_A(m♯+s₀) log n` to it.
Ingredients: `Qscore_ge_proj`, `Msmooth_ge_proj_of_lambdaMin`, `colProj_*`, `LX.muVec_mem` (`μ ∈ col X_S` for `S ⊇ S₀`),
`LX.sy_sq_eq` (`(n−1)s_y² = ‖y_c‖²`); `λ_min` of a principal submatrix via `gapSupp_of_lambdaMin`/`padVec`
(no interlacing, route R3).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC Qc)

namespace SmcBvs
namespace TS

variable {n p : ℕ} {s0 : ℕ} {A M φ0 g0 c : ℝ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}

/-! ## Helpers (W8) -/

private lemma sq_nn (v : Fin n → ℝ) : 0 ≤ sq v := by
  unfold sq; exact dot_self_nonneg' v

private lemma mul_div_self' {N K : ℝ} (hN : N ≠ 0) : N * (K / N) = K := by
  field_simp

/-- `3√(N L) = N · 3√(L/N)` for `N > 0`. -/
private lemma three_sqrt_eq {N L : ℝ} (hN : 0 < N) :
    3 * Real.sqrt (N * L) = N * (3 * Real.sqrt (L / N)) := by
  have h : N * L = N ^ 2 * (L / N) := by
    rw [mul_div_assoc', eq_div_iff hN.ne']; ring
  rw [h, Real.sqrt_mul (sq_nonneg N), Real.sqrt_sq hN.le]; ring

private lemma n_ge (h : FDHyp s0 A M φ0 g0 c n p X β) : (16 : ℝ) ≤ n := by
  exact_mod_cast h.nc.n16

/-- (G1) in the form `N − N s ≤ ‖e_c‖² ≤ N + N s`, `s = 3√(log n/N)`. -/
private lemma g1_bounds (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ} (hG1 : G1 n ε) :
    ((n : ℝ) - 1) - ((n : ℝ) - 1) * (3 * Real.sqrt (Real.log n / ((n : ℝ) - 1))) ≤ sq (eC ε) ∧
      sq (eC ε) ≤ ((n : ℝ) - 1) + ((n : ℝ) - 1) * (3 * Real.sqrt (Real.log n / ((n : ℝ) - 1))) := by
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith [n_ge h]
  unfold G1 at hG1
  rw [three_sqrt_eq hN] at hG1
  have h1 := (abs_le.mp hG1).1
  have h2 := (abs_le.mp hG1).2
  constructor <;> linarith

private lemma sq_add_le (u v : Fin n → ℝ) : sq (u + v) ≤ 2 * sq u + 2 * sq v := by
  have h0 := dot_self_nonneg' (u - v)
  unfold sq
  simp only [add_dotProduct, dotProduct_add, sub_dotProduct, dotProduct_sub] at h0 ⊢
  rw [dotProduct_comm v u] at h0 ⊢
  linarith

private lemma yc_add (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) :
    yc X β ε = muVec (DX X) β + eC ε := by
  rw [yc_eq]; rfl

private lemma Qc_eq (h1 : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (S : Finset (Fin p)) : Qc (noiseData X β ε) S = Qscore n (XT X S) (yc X β ε) := by
  unfold yc
  rw [LX.Qc_eq_Qscore h1, Aof_noiseData]

/-- `P_T μ = μ` for `T ⊇ S₀` (`μ ∈ col X_T`). -/
private lemma proj_mu (h2 : 2 ≤ n) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {T : Finset (Fin p)}
    (hT : suppF β ⊆ T) : PT X T *ᵥ muVec (DX X) β = muVec (DX X) β := by
  obtain ⟨θ, hθ⟩ := LX.muVec_mem h2 hnc hT
  rw [hθ]
  exact colProj_mulVec_col (XT X T) θ

/-- `(I − P_T) y_c = (I − P_T) e_c` for `T ⊇ S₀`. -/
private lemma resid_eq (h2 : 2 ≤ n) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {T : Finset (Fin p)}
    (hT : suppF β ⊆ T) (ε : Fin n → ℝ) :
    yc X β ε - PT X T *ᵥ yc X β ε = eC ε - PT X T *ᵥ eC ε := by
  rw [yc_add, mulVec_add, proj_mu h2 hnc hT]; abel

/-- `‖(I − P_T) e_c‖² ≤ ‖e_c‖²`. -/
private lemma resid_le (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) (e : Fin n → ℝ) :
    sq (e - PT X T *ᵥ e) ≤ sq e := by
  have hs := dot_self_split (XT X T) e
  have h0 := dot_self_nonneg' (colProj (XT X T) *ᵥ e)
  unfold sq PT; linarith

/-- `P_∅ = 0`. -/
private lemma PT_empty_mulVec (X : Fin n → Fin p → ℝ) (y : Fin n → ℝ) : PT X ∅ *ᵥ y = 0 := by
  obtain ⟨θ, hθ⟩ := colProj_mulVec_mem (XT X ∅) y
  have : θ = 0 := funext fun x => absurd x.2 (Finset.notMem_empty _)
  unfold PT; rw [hθ, this, mulVec_zero]

/-- `λ_min` of a principal submatrix (no interlacing: `gapSupp_of_lambdaMin` and padding). -/
private lemma lambdaMin_sub {S T : Finset (Fin p)} (hST : S ⊆ T) (hS : S.Nonempty) {g : ℝ}
    (hg : g ≤ lambdaMin (gramT X T)) : g ≤ lambdaMin (gramT X S) := by
  unfold gramT at hg ⊢
  have hgap := gapSupp_of_lambdaMin (Xmat (DX X)) (hS.mono hST) hg
  have : Nonempty S := hS.to_subtype
  refine (le_lambdaMin_iff (isHermitian_gram _) g).mpr fun w => ?_
  have hsupp : ∀ j, j ∉ T → padVec (Subtype.val : S → Fin p) w j = 0 := by
    intro j hj
    refine padVec_apply_of_notMem w ?_
    rintro ⟨i, rfl⟩
    exact hj (hST i.2)
  have h := hgap _ hsupp
  rw [pad_dot (Subtype.val_injective (p := (· ∈ S))),
    pad_mulVec (Subtype.val_injective (p := (· ∈ S)))] at h
  rw [quad_G]
  exact h

/-- `P_{S'} P_S = P_S` (as operators) for `S ⊆ S'`. -/
private lemma PT_PT_of_subset {S T : Finset (Fin p)} (hST : S ⊆ T) (z : Fin n → ℝ) :
    PT X T *ᵥ (PT X S *ᵥ z) = PT X S *ᵥ z := by
  obtain ⟨θ, hθ⟩ := colProj_mulVec_mem (XT X S) z
  let e : S → T := fun j => ⟨j.1, hST j.2⟩
  have he : Function.Injective e := fun a b hab => by
    have h' := congrArg Subtype.val hab
    exact Subtype.ext h'
  have hcol : XT X S *ᵥ θ = XT X T *ᵥ padVec e θ := (pad_mulVec he (XT X T) θ).symm
  unfold PT
  rw [hθ, hcol, colProj_mulVec_col]

/-- Pythagoras for `S ⊆ S'`: `‖(I−P_S)y‖² = ‖(I−P_{S'})y‖² + ‖(P_{S'}−P_S)y‖²`. -/
private lemma pyth_sub {S T : Finset (Fin p)} (hST : S ⊆ T) (y : Fin n → ℝ) :
    sq (y - PT X S *ᵥ y) = sq (y - PT X T *ᵥ y) + sq ((PT X T - PT X S) *ᵥ y) := by
  have hpy : (y - PT X T *ᵥ y) ⬝ᵥ (PT X T *ᵥ y - PT X S *ᵥ y) = 0 := by
    have e1 : PT X T *ᵥ y - PT X S *ᵥ y = PT X T *ᵥ (y - PT X S *ᵥ y) := by
      rw [mulVec_sub, PT_PT_of_subset hST]
    obtain ⟨θ', hθ'⟩ := colProj_mulVec_mem (XT X T) (y - PT X S *ᵥ y)
    rw [e1]
    unfold PT at hθ' ⊢
    rw [hθ']
    exact colProj_orth _ _ _
  have hsplit : y - PT X S *ᵥ y = (y - PT X T *ᵥ y) + (PT X T *ᵥ y - PT X S *ᵥ y) := by abel
  rw [sub_mulVec, hsplit]
  unfold sq
  rw [add_dotProduct, dotProduct_add, dotProduct_add, hpy,
    dotProduct_comm (PT X T *ᵥ y - PT X S *ᵥ y) (y - PT X T *ᵥ y), hpy]
  ring

private lemma CmF_nonneg (hA : 1 ≤ A) : 0 ≤ CmF s0 A := by
  unfold CmF
  have h1 : 0 ≤ (s0 : ℝ) * A := mul_nonneg (Nat.cast_nonneg _) (by linarith)
  have h2 : 0 ≤ ((s0 : ℝ) * A + ((s0 : ℝ) + 2) / 2) / Real.log 2 :=
    div_nonneg (by positivity) (Real.log_pos one_lt_two).le
  have h3 : (0 : ℝ) ≤ s0 := Nat.cast_nonneg _
  linarith

private lemma CAF_pos (hA : 1 ≤ A) : 0 < CAF A := by unfold CAF; linarith

/-- `N(1 − δ_n) = N − N s − C_A C_m (log n)²`. -/
private lemma N_one_sub_delta (hN : (0 : ℝ) < (n : ℝ) - 1) :
    ((n : ℝ) - 1) * (1 - deltaN s0 A n) = ((n : ℝ) - 1) -
      ((n : ℝ) - 1) * (3 * Real.sqrt (Real.log n / ((n : ℝ) - 1))) -
        CAF A * CmF s0 A * Real.log n ^ 2 := by
  unfold deltaN
  rw [mul_sub, mul_one, mul_add ((n : ℝ) - 1) (3 * _), mul_div_self' hN.ne']
  ring

/-- **Lemma C.4(a)**: on (G1), `‖y_c‖² ≤ 4n(M+1)` and `b ≤ 6b₀(M+1)`. -/
theorem onGood_a (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ} (hG1 : G1 n ε) :
    sq (yc X β ε) ≤ 4 * n * (M + 1) ∧ bsc X β ε ≤ 6 * b0 * (M + 1) := by
  have hn16 := n_ge h
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hs1 : 3 * Real.sqrt (Real.log n / ((n : ℝ) - 1)) ≤ 1 := h.nc.sqrtLog
  obtain ⟨-, he⟩ := g1_bounds h hG1
  have hM := h.hM
  have hmu : sq (muVec (DX X) β) ≤ n * M := by
    calc sq (muVec (DX X) β) = ∑ i, muVec (DX X) β i ^ 2 := by
          unfold sq dotProduct; exact Finset.sum_congr rfl fun i _ => by ring
      _ ≤ n * M := h.cl.energy
  have hNs : ((n : ℝ) - 1) * (3 * Real.sqrt (Real.log n / ((n : ℝ) - 1))) ≤ (n : ℝ) - 1 :=
    mul_le_of_le_one_right hN.le hs1
  have hnM : 0 ≤ (n : ℝ) * M := mul_nonneg (by linarith) hM
  have hY : sq (yc X β ε) ≤ 4 * n * (M + 1) := by
    rw [yc_add]
    have := sq_add_le (muVec (DX X) β) (eC ε)
    nlinarith
  refine ⟨hY, ?_⟩
  have hb : bsc X β ε = b0 * (sq (yc X β ε) / ((n : ℝ) - 1)) := by
    unfold bsc
    rw [LX.sy_sq_eq (by have := h.nc.n16; omega) (noiseData X β ε)]
    rfl
  rw [hb]
  have hq : sq (yc X β ε) / ((n : ℝ) - 1) ≤ 6 * (M + 1) := by
    rw [div_le_iff₀ hN]
    nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ M + 1) (by linarith : (0 : ℝ) ≤ (n : ℝ) - 3)]
  calc b0 * (sq (yc X β ε) / ((n : ℝ) - 1)) ≤ b0 * (6 * (M + 1)) :=
        mul_le_mul_of_nonneg_left hq b0_pos.le
    _ = 6 * b0 * (M + 1) := by ring

/-- **Lemma C.4(b)**: on `𝒢_n`, `Q^c_S ≥ N(1 − δ_n)` for every `S ⊇ S₀` with `|S| ≤ m♯ + s₀` (and `δ_n ≤ ½` is
`NCond.delta`). -/
theorem onGood_b (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ} (hG : Good s0 A X β ε)
    {S : Finset (Fin p)} (hS : suppF β ⊆ S) (hcard : S.card ≤ msharp n p s0 + s0) :
    ((n : ℝ) - 1) * (1 - deltaN s0 A n) ≤ Qc (noiseData X β ε) S := by
  have hn16 := n_ge h
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have h1 : 1 ≤ n := by have := h.nc.n16; omega
  have h2 : 2 ≤ n := by have := h.nc.n16; omega
  have h3 : 3 ≤ n := by have := h.nc.n16; omega
  obtain ⟨he, -⟩ := g1_bounds h hG.g1
  -- `Q^c_S ≥ ‖(I − P_S) y_c‖² = ‖(I − P_S) e_c‖² = ‖e_c‖² − ‖P_S e_c‖²`
  have hq := Qscore_ge_proj h1 (XT X S) (yc X β ε)
  rw [show colProj (XT X S) = PT X S from rfl, resid_eq h2 h.cl.nonconst hS ε] at hq
  have hs := dot_self_split (XT X S) (eC ε)
  rw [show colProj (XT X S) = PT X S from rfl] at hs
  have hQ : sq (eC ε) - sq (PT X S *ᵥ eC ε) ≤ Qc (noiseData X β ε) S := by
    rw [Qc_eq h1]; unfold sq; linarith
  have hcardS : 1 ≤ S.card := by
    have := Finset.card_le_card hS
    rw [h.cl.card_S0] at this
    have := h.hs0
    omega
  have hG2 := hG.g2 S hcardS hcard
  have hm := msharp_add_le (s0 := s0) h.hA h3 h.hp h.hpA
  have hlog : 0 ≤ Real.log n := Real.log_nonneg (by linarith)
  have hK : CAF A * ((msharp n p s0 : ℝ) + s0) * Real.log n ≤ CAF A * CmF s0 A * Real.log n ^ 2 := by
    have h4 := mul_le_mul_of_nonneg_left hm (CAF_pos h.hA).le
    have h5 := mul_le_mul_of_nonneg_right h4 hlog
    calc CAF A * ((msharp n p s0 : ℝ) + s0) * Real.log n
        ≤ CAF A * (CmF s0 A * Real.log n) * Real.log n := h5
      _ = CAF A * CmF s0 A * Real.log n ^ 2 := by ring
  rw [N_one_sub_delta hN]
  linarith

/-- **Lemma C.4(c)**, first part: on `𝒢_n`, for underfitting `S` with `|S| ≤ m♯` and `|J'(S)| ≤ j₀`,
`2b + Q^c_S ≤ E_n + V_S`. -/
theorem onGood_c (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ} (hG : Good s0 A X β ε)
    {S : Finset (Fin p)} (hu : ¬ suppF β ⊆ S) (hcard : S.card ≤ msharp n p s0)
    (hJ' : (S \ suppF β).card ≤ j0sel A s0) :
    2 * bsc X β ε + Qc (noiseData X β ε) S ≤ En X β ε + VS X β ε S := by
  have hn16 := n_ge h
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have h1 : 1 ≤ n := by have := h.nc.n16; omega
  have h2 : 2 ≤ n := by have := h.nc.n16; omega
  have hY0 := sq_nn (yc X β ε)
  have hc0 : 0 ≤ 2 / ((n : ℝ) + 1) * sq (yc X β ε) := mul_nonneg (by positivity) hY0
  -- Step 1: `Q^c_S ≤ ‖(I − P_S) y_c‖² + (2/(n+1)) ‖y_c‖²`
  have hQ : Qc (noiseData X β ε) S ≤
      sq (yc X β ε - PT X S *ᵥ yc X β ε) + 2 / ((n : ℝ) + 1) * sq (yc X β ε) := by
    rw [Qc_eq h1]
    rcases S.eq_empty_or_nonempty with h0 | hne
    · have hq := Qscore_le_J h1 (XT X S) (yc X β ε) 0
      simp only [mulVec_zero, sub_zero, zero_dotProduct, zero_div, add_zero] at hq
      rw [h0] at hq ⊢
      rw [PT_empty_mulVec, sub_zero]
      unfold sq at hc0 ⊢
      linarith
    · have : Nonempty S := hne.to_subtype
      have hfl := h.cl.floor_lam (S \ suppF β) Finset.sdiff_disjoint hJ'
      rw [Finset.union_sdiff_self_eq_union, Finset.union_comm] at hfl
      have hg1 : 1 ≤ ((n : ℝ) - 1) * φ0 ^ 2 := h.nc.floor1
      have hl := lambdaMin_sub (X := X) Finset.subset_union_left hne hfl
      have hpsd := one_sub_Msmooth_le_of_lambdaMin h1 (by linarith : (0 : ℝ) < ((n : ℝ) - 1) * φ0 ^ 2)
        (XT X S) hl
      have hv := hpsd.dotProduct_mulVec_nonneg (yc X β ε)
      simp only [star_trivial, sub_mulVec, add_mulVec, smul_mulVec, one_mulVec, dotProduct_sub,
        dotProduct_add, dotProduct_smul, smul_eq_mul] at hv
      rw [Qscore_eq_dot]
      simp only [sub_mulVec, one_mulVec, dotProduct_sub]
      have hs := dot_self_split (XT X S) (yc X β ε)
      have hP := dot_colProj (XT X S) (yc X β ε)
      have hPP := dot_self_nonneg' (colProj (XT X S) *ᵥ yc X β ε)
      have hR := dot_self_nonneg' (yc X β ε - colProj (XT X S) *ᵥ yc X β ε)
      have hinv : 1 / (((n : ℝ) - 1) * φ0 ^ 2) ≤ 1 := (div_le_one (by linarith)).mpr hg1
      have hcoef : 1 / ((n : ℝ) + 1) * (1 + 1 / (((n : ℝ) - 1) * φ0 ^ 2)) ≤ 2 / ((n : ℝ) + 1) := by
        rw [one_div_mul_eq_div]
        exact div_le_div_of_nonneg_right (by linarith) (by positivity)
      have hP0 : 0 ≤ yc X β ε ⬝ᵥ colProj (XT X S) *ᵥ yc X β ε := by rw [hP]; exact hPP
      have hP1 : yc X β ε ⬝ᵥ colProj (XT X S) *ᵥ yc X β ε ≤ yc X β ε ⬝ᵥ yc X β ε := by linarith
      have hm1 := mul_le_mul_of_nonneg_right hcoef hP0
      have hm2 := mul_le_mul_of_nonneg_left hP1 (by positivity : (0 : ℝ) ≤ 2 / ((n : ℝ) + 1))
      unfold sq PT
      linarith
  -- Step 2: Pythagoras with `S' = S ∪ S₀`, and `(I − P_{S'}) y_c = (I − P_{S'}) e_c`
  have hSS : S ⊆ S ∪ suppF β := Finset.subset_union_left
  have hpy : sq (yc X β ε - PT X S *ᵥ yc X β ε) = sq (yc X β ε - PT X (S ∪ suppF β) *ᵥ yc X β ε) +
      sq ((PT X (S ∪ suppF β) - PT X S) *ᵥ yc X β ε) := pyth_sub hSS (yc X β ε)
  rw [resid_eq h2 h.cl.nonconst Finset.subset_union_right ε] at hpy
  have hres := resid_le X (S ∪ suppF β) (eC ε)
  unfold En VS
  linarith

/-- **Lemma C.4(c)**, second part: on `𝒢_n`, `N(1 − δ_n) ≤ E_n ≤ N(1 + δ''_n)`. -/
theorem onGood_En (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ} (hG : Good s0 A X β ε) :
    ((n : ℝ) - 1) * (1 - deltaN s0 A n) ≤ En X β ε ∧ En X β ε ≤ ((n : ℝ) - 1) * (1 + delta2N M n) := by
  have hn16 := n_ge h
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  obtain ⟨he_lo, he_up⟩ := g1_bounds h hG.g1
  obtain ⟨hy, hb⟩ := onGood_a h hG.g1
  have hy0 := sq_nn (yc X β ε)
  have hb0 : 0 ≤ bsc X β ε := by unfold bsc; exact mul_nonneg b0_pos.le (sq_nonneg _)
  have hlog : 0 ≤ Real.log n := Real.log_nonneg (by linarith)
  have hM := h.hM
  constructor
  · have hK0 : 0 ≤ CAF A * CmF s0 A * Real.log n ^ 2 :=
      mul_nonneg (mul_nonneg (CAF_pos h.hA).le (CmF_nonneg h.hA)) (sq_nonneg _)
    have hc0 : 0 ≤ 2 / ((n : ℝ) + 1) * sq (yc X β ε) := mul_nonneg (by positivity) hy0
    rw [N_one_sub_delta hN]
    unfold En
    linarith
  · have h2y : 2 / ((n : ℝ) + 1) * sq (yc X β ε) ≤ 8 * (M + 1) := by
      rw [div_mul_eq_mul_div, div_le_iff₀ (by linarith)]
      nlinarith
    unfold En delta2N
    rw [mul_add ((n : ℝ) - 1) 1, mul_one, mul_add ((n : ℝ) - 1) (3 * _), mul_div_self' hN.ne']
    linarith

/-- **Lemma C.4(d)**: on `𝒢_n`, if `B ≥ N(1 − δ_n)` then `ν (n/(n+1)) η_n ‖y_c‖² / B ≤ ρ_n`. -/
theorem onGood_d (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ} (hG : Good s0 A X β ε) {B : ℝ}
    (hB : ((n : ℝ) - 1) * (1 - deltaN s0 A n) ≤ B) :
    nuPost n * ((n : ℝ) / ((n : ℝ) + 1)) * (etaN φ0 n * sq (yc X β ε)) / B ≤ rhoN M φ0 n := by
  have hn16 := n_ge h
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  obtain ⟨hy, -⟩ := onGood_a h hG.g1
  have hy0 := sq_nn (yc X β ε)
  have hφ : 0 < φ0 ^ 2 := by have := h.hφ0; positivity
  have hM := h.hM
  have hδ : deltaN s0 A n ≤ 1 / 2 := h.nc.delta
  have hB2 : ((n : ℝ) - 1) / 2 ≤ B := by nlinarith
  have hB0 : 0 < B := by linarith
  have ha0 : a0 = 1 / 100 := by unfold a0; norm_num
  have hν0 : 0 ≤ nuPost n := by unfold nuPost; rw [ha0]; positivity
  have hνn : nuPost n ≤ n := by unfold nuPost; rw [ha0]; linarith
  have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by linarith
  have hNφ : 0 < ((n : ℝ) - 1) * φ0 ^ 2 := mul_pos hN hφ
  have hφne : φ0 ≠ 0 := h.hφ0.ne'
  have e1 : nuPost n * ((n : ℝ) / ((n : ℝ) + 1)) * (etaN φ0 n * sq (yc X β ε)) =
      nuPost n * sq (yc X β ε) * n / (((n : ℝ) + 1) ^ 2 * (((n : ℝ) - 1) * φ0 ^ 2)) := by
    unfold etaN
    field_simp
    try ring
  rw [e1, div_div, div_le_iff₀ (by positivity)]
  have e2 : rhoN M φ0 n * (((n : ℝ) + 1) ^ 2 * (((n : ℝ) - 1) * φ0 ^ 2) * B) =
      8 * (M + 1) * ((n : ℝ) + 1) ^ 2 * B := by
    unfold rhoN
    field_simp
    try ring
  rw [e2]
  have hcube : (n : ℝ) ^ 3 ≤ ((n : ℝ) + 1) ^ 2 * ((n : ℝ) - 1) := by nlinarith
  calc nuPost n * sq (yc X β ε) * n ≤ n * (4 * n * (M + 1)) * n :=
        mul_le_mul_of_nonneg_right (mul_le_mul hνn hy hy0 (by linarith)) (by linarith)
    _ = 4 * (M + 1) * (n : ℝ) ^ 3 := by ring
    _ ≤ 4 * (M + 1) * (((n : ℝ) + 1) ^ 2 * ((n : ℝ) - 1)) :=
        mul_le_mul_of_nonneg_left hcube (by linarith)
    _ = 8 * (M + 1) * ((n : ℝ) + 1) ^ 2 * (((n : ℝ) - 1) / 2) := by ring
    _ ≤ 8 * (M + 1) * ((n : ℝ) + 1) ^ 2 * B :=
        mul_le_mul_of_nonneg_left hB2 (by positivity)

end TS
end SmcBvs
