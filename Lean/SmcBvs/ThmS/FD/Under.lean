import SmcBvs.ThmS.FD.Super

/-!
# Theorem FD: Lemma `A2:sagainst` (`S` against its completion)

`A2_thm2.tex` Part C, Lemma `A2:sagainst`. For a model `S` put `J'(S) = S \ S₀` and `D = D(S) = S ∪ S₀` (its
completion). For `n ≥ n₀`, `S ⊉ J°`, `|J'(S)| ≤ j₀` and `|D| ≤ q`, on `H`:
`ℓ(S)/ℓ(D) ≤ e^{2h̄} n^{−2}` (`sagainst`).

Route (the paper's proof):
* (SIG) is a hypothesis of the class (`FDClassW.sig`); `DeltaS_ge_of_sig` reads it as `Δ_S = ‖(I − P_S)μ‖² ≥ 4c log n`
  (`P_S μ = X_S γ` for some `γ`).
* *Fit.* `2b + Q^c_S ≥ 2b + ‖(I − P_S)y_c‖² = a_D + V_S` (`Frame.comp_b_ge`, Pythagoras, `Frame.comp_b_sup`), and
  `2b + Q^c_D ≤ a_D + 𝗁` (`Frame.comp_c`, floor on the window); `N/2 ≤ a_D ≤ 2n`, `𝗁 ≤ h̄` (`onGood_b`).
* *Signal and noise.* `(P_D − P_S)y_c = (I − P_S)μ + (P_D − P_S)e_c`, `N_S ≤ ‖P_D e_c‖² ≤ 4C_* log n < c log n`
  (`onGood_c2`), so `V_S ≥ Δ_S/4 ≥ c log n` (`u_sq_add_ge`).
* *Conclusion.* With `x = c log n/(2n) ≤ 1` (`NCond.clog`), `a_D x ≤ V_S`, `e^{x/2} ≤ 1 + x`, `ν ≤ 2a_D`, `ν ≥ n/2`:
  the score factor is `≤ exp(2h̄ − (c/8) log n)` (`u_score_sig`); the prior × determinant factor is
  `≤ (2p)^{s₀}(n+1)^{s₀/2} ≤ n^{s₀(A+1)}` (`u_pd_le`, `u_pd_exp`); and `c/8 ≥ 4[s₀(A+1)+2]` as `c > L_*`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC Qc)

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-! ## Helpers -/

/-- Iterated prior ratio (`A2:weights`(a)): `w(k) ≤ (2p)^j w(k+j)` for `k + j ≤ p`. -/
theorem u_wPrior_iter {p k : ℕ} (j : ℕ) (hj : k + j ≤ p) :
    wPrior p k ≤ (2 * (p : ℝ)) ^ j * wPrior p (k + j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    have ih' := ih (by omega)
    have hs := wPrior_ratio_le (p := p) (k := k + j) (by omega)
    have h2p : (0 : ℝ) ≤ 2 * p := by positivity
    calc wPrior p k ≤ (2 * (p : ℝ)) ^ j * wPrior p (k + j) := ih'
      _ ≤ (2 * (p : ℝ)) ^ j * (2 * p * wPrior p (k + j + 1)) :=
          mul_le_mul_of_nonneg_left hs (pow_nonneg h2p _)
      _ = (2 * (p : ℝ)) ^ (j + 1) * wPrior p (k + (j + 1)) := by rw [pow_succ, ← add_assoc]; ring

/-- `|S ∪ S₀| = |S| + |S₀ \ S|`. -/
theorem u_card_union (S S0 : Finset (Fin p)) : (S ∪ S0).card = S.card + (S0 \ S).card := by
  rw [← Finset.union_sdiff_self_eq_union, Finset.card_union_of_disjoint Finset.disjoint_sdiff]

/-- Prior × determinant factor of (C.1) with `T = D(S)`:
`(w(|S|)/w(|S ∪ S₀|)) (D_{S∪S₀}/D_S)^{1/2} ≤ (2p)^{|S₀∖S|}(n+1)^{|S₀∖S|/2}`. -/
theorem u_pd_le {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} (S : Finset (Fin p)) :
    wPrior p S.card / wPrior p (S ∪ suppF β).card *
        Real.sqrt (Dfac n (XT X (S ∪ suppF β)) / Dfac n (XT X S)) ≤
      (2 * (p : ℝ)) ^ (suppF β \ S).card * ((n : ℝ) + 1) ^ (((suppF β \ S).card : ℝ) / 2) := by
  have hcard := u_card_union S (suppF β)
  have hle : S.card + (suppF β \ S).card ≤ p := by
    rw [← hcard]; simpa using (S ∪ suppF β).card_le_univ
  have hw := u_wPrior_iter (p := p) (k := S.card) (suppF β \ S).card hle
  have hwpos : 0 < wPrior p (S.card + (suppF β \ S).card) := wPrior_pos p _ (by omega)
  have h1 : wPrior p S.card / wPrior p (S ∪ suppF β).card ≤ (2 * (p : ℝ)) ^ (suppF β \ S).card := by
    rw [hcard, div_le_iff₀ hwpos]; exact hw
  have h2 : Real.sqrt (Dfac n (XT X (S ∪ suppF β)) / Dfac n (XT X S)) ≤
      ((n : ℝ) + 1) ^ (((suppF β \ S).card : ℝ) / 2) := by
    have hD := Dfac_ratio_le n (Xmat (DX X)) (Finset.subset_union_left : S ⊆ S ∪ suppF β)
    rw [hcard, Nat.add_sub_cancel_left] at hD
    rw [Real.sqrt_le_left (Real.rpow_nonneg (by positivity) _), fd_rpow_half_sq (by positivity)]
    exact hD
  exact mul_le_mul h1 h2 (Real.sqrt_nonneg _) (pow_nonneg (by positivity) _)

/-- `‖a + b‖² ≥ ‖a‖²/4` when `‖b‖² ≤ ‖a‖²/4` (that is, `√V ≥ √Δ − √N` in squared form). -/
theorem u_sq_add_ge (a b : Fin n → ℝ) (h : sq b ≤ sq a / 4) : sq a / 4 ≤ sq (a + b) := by
  have h0 := fd_sq_nonneg (a + b + b)
  unfold sq at *
  simp only [add_dotProduct, dotProduct_add] at h0 ⊢
  rw [dotProduct_comm b a] at h0 ⊢
  linarith

/-- `e^{x/2} ≤ 1 + x` for `0 ≤ x ≤ 1` (`|e^y − 1 − y| ≤ y²` at `y = x/2`). -/
theorem u_exp_half_le {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) : Real.exp (x / 2) ≤ 1 + x := by
  have hab : |x / 2| ≤ 1 := by
    rw [abs_of_nonneg (by linarith : (0 : ℝ) ≤ x / 2)]; linarith
  have h := (abs_le.mp (Real.abs_exp_sub_one_sub_id_le hab)).2
  have hxx : x * x ≤ x := by nlinarith
  nlinarith

/-- Score factor of `A2:sagainst` (pure arithmetic): for `0 < a`, `0 < u_D ≤ a + r`, `a + V ≤ u_S`, `0 ≤ r`,
`0 ≤ x ≤ 1`, `a x ≤ V` and `ν ≥ 0`: `(u_D/u_S)^ν ≤ exp((r/a − x/2) ν)` (`1 + t ≤ e^t`, `e^{x/2} ≤ 1 + x`). -/
theorem u_score_sig {uD uS a r V x ν : ℝ} (ha : 0 < a) (huD0 : 0 < uD) (huD : uD ≤ a + r)
    (huS : a + V ≤ uS) (_hr : 0 ≤ r) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (hax : a * x ≤ V) (hν : 0 ≤ ν) :
    (uD / uS) ^ ν ≤ Real.exp ((r / a - x / 2) * ν) := by
  have hS1 : a * (1 + x) ≤ uS := by linarith
  have hax0 : 0 < a * (1 + x) := mul_pos ha (by linarith)
  have huS0 : 0 < uS := lt_of_lt_of_le hax0 hS1
  have h1 : a + r ≤ a * Real.exp (r / a) := by
    have e2 : r / a * a = r := div_mul_cancel₀ r ha.ne'
    have h3 := mul_le_mul_of_nonneg_left (Real.add_one_le_exp (r / a)) ha.le
    nlinarith
  have h2 : a * Real.exp (x / 2) ≤ a * (1 + x) :=
    mul_le_mul_of_nonneg_left (u_exp_half_le hx0 hx1) ha.le
  have hle : uD / uS ≤ Real.exp (r / a - x / 2) := by
    calc uD / uS ≤ (a * Real.exp (r / a)) / (a * Real.exp (x / 2)) :=
          div_le_div₀ (mul_pos ha (Real.exp_pos _)).le (huD.trans h1) (mul_pos ha (Real.exp_pos _))
            (h2.trans hS1)
      _ = Real.exp (r / a - x / 2) := by rw [mul_div_mul_left _ _ ha.ne', ← Real.exp_sub]
  calc (uD / uS) ^ ν ≤ Real.exp (r / a - x / 2) ^ ν :=
        Real.rpow_le_rpow (div_nonneg huD0.le huS0.le) hle hν
    _ = Real.exp ((r / a - x / 2) * ν) := (Real.exp_mul _ _).symm

/-! ## (SIG) as a lower bound on `Δ_S` -/

/-- **(SIG) ⇒ `Δ_S ≥ 4c log n`**: for `S ⊉ J°` with `|S \ S₀| ≤ j₀` and `|S ∪ S₀| ≤ q`,
`Δ_S = ‖(I − P_S)μ‖² = min_γ ‖μ − X_S γ‖² ≥ 4c log n` (the class hypothesis `FDClassW.sig` at the minimiser
`γ` with `P_S μ = X_S γ`). -/
theorem DeltaS_ge_of_sig {s0 q : ℕ} {A M g0 c Cw : ℝ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
    {J : Finset (Fin p)} (hcl : FDClassW n p s0 q A M g0 c Cw X β J) {S : Finset (Fin p)}
    (hJS : ¬ J ⊆ S) (hJ' : (S \ suppF β).card ≤ j0sel A s0) (hDq : (S ∪ suppF β).card ≤ q) :
    4 * c * Real.log n ≤ DeltaS X β S := by
  obtain ⟨γ, hγ⟩ := colProj_mulVec_mem (XT X S) (muVec (DX X) β)
  have hres : (1 - PT X S) *ᵥ muVec (DX X) β = muVec (DX X) β - XT X S *ᵥ γ := by
    unfold PT
    rw [Matrix.sub_mulVec, Matrix.one_mulVec, hγ]
  unfold DeltaS sq
  rw [hres]
  exact hcl.sig S hJS hJ' hDq γ

/-! ## Lemma `A2:sagainst` -/

variable {s0 : ℕ} {A M g0 c Cw : ℝ} {q : ℕ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}
  {Jc : Finset (Fin p)}

/-- `(2p)^j (n+1)^{j/2} ≤ e^{s₀(A+1) log n} = n^{s₀(A+1)}` for `j ≤ s₀`, `p ≤ n^A`, `n ≥ 5`
(`2√(n+1) ≤ n`). -/
theorem u_pd_exp (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {j : ℕ} (hj : j ≤ s0) :
    (2 * (p : ℝ)) ^ j * ((n : ℝ) + 1) ^ ((j : ℝ) / 2) ≤
      Real.exp ((s0 : ℝ) * (A + 1) * Real.log n) := by
  have hnR : (5 : ℝ) ≤ n := by exact_mod_cast h.nc.n5
  have hn0 : (0 : ℝ) < n := by linarith
  have hp2 : (2 : ℝ) ≤ p := by exact_mod_cast h.hp
  have hr1 : (1 : ℝ) ≤ Real.sqrt ((n : ℝ) + 1) := by
    have := Real.sqrt_le_sqrt (by linarith : (1 : ℝ) ≤ (n : ℝ) + 1)
    rwa [Real.sqrt_one] at this
  have hr : 2 * Real.sqrt ((n : ℝ) + 1) ≤ n := by
    have : Real.sqrt ((n : ℝ) + 1) ≤ n / 2 :=
      (Real.sqrt_le_left (by positivity)).mpr
        (by nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ (n : ℝ) - 5) hn0.le])
    linarith
  have hbase : 2 * (p : ℝ) * Real.sqrt ((n : ℝ) + 1) ≤ (n : ℝ) ^ (A + 1) := by
    rw [Real.rpow_add_one hn0.ne']
    calc 2 * (p : ℝ) * Real.sqrt ((n : ℝ) + 1) = p * (2 * Real.sqrt ((n : ℝ) + 1)) := by ring
      _ ≤ (n : ℝ) ^ A * n := mul_le_mul h.hpA hr (by positivity) (Real.rpow_nonneg hn0.le _)
  have e1 : ((n : ℝ) + 1) ^ ((j : ℝ) / 2) = Real.sqrt ((n : ℝ) + 1) ^ j := by
    rw [← fd_sq_rpow_half (Real.sqrt_nonneg _) j, Real.sq_sqrt (by positivity)]
  rw [e1, ← mul_pow]
  calc (2 * (p : ℝ) * Real.sqrt ((n : ℝ) + 1)) ^ j
      ≤ (2 * (p : ℝ) * Real.sqrt ((n : ℝ) + 1)) ^ s0 :=
        pow_le_pow_right₀ (by nlinarith) hj
    _ ≤ ((n : ℝ) ^ (A + 1)) ^ s0 := pow_le_pow_left₀ (by positivity) hbase s0
    _ = Real.exp ((s0 : ℝ) * (A + 1) * Real.log n) := by
        rw [Real.rpow_def_of_pos hn0, ← Real.exp_nat_mul]; congr 1; ring

/-- **Lemma `A2:sagainst`** (`S` against its completion): for `n ≥ n₀`, on `H`, for every `S` with `S ⊉ J°`,
`|S \ S₀| ≤ j₀` and `|S ∪ S₀| ≤ q`: `ℓ(S)/ℓ(S ∪ S₀) ≤ e^{2h̄} n^{−2}`. -/
theorem sagainst (h : FDHyp s0 A M g0 c Cw n p q X β Jc) {ε : Fin n → ℝ} (hG : Good A n X q ε)
    {S : Finset (Fin p)} (hJS : ¬ Jc ⊆ S) (hJ' : (S \ suppF β).card ≤ j0sel A s0)
    (hDq : (S ∪ suppF β).card ≤ q) :
    lr X β ε S (S ∪ suppF β) ≤ Real.exp (2 * hBar M g0) / (n : ℝ) ^ 2 := by
  have h5 : 5 ≤ n := h.nc.n5
  have h5R : (5 : ℝ) ≤ n := by exact_mod_cast h5
  have hn3 : 3 ≤ n := by omega
  have hn2 : 2 ≤ n := by omega
  have hn1 : 1 ≤ n := by omega
  have hn0 : (0 : ℝ) < n := by linarith
  have hL1 : 1 ≤ Real.log n := log_ge_one hn3
  have hL0 : 0 ≤ Real.log n := by linarith
  have hnc := h.cl.nonconst
  obtain ⟨hy, -, hRle, haDb⟩ := onGood_b h hG
  -- the sets
  have hSD : S ⊆ S ∪ suppF β := Finset.subset_union_left
  have hS0D : suppF β ⊆ S ∪ suppF β := Finset.subset_union_right
  have hS0ne : (suppF β).Nonempty := Finset.card_pos.mp (by rw [h.cl.card_S0]; exact h.hs0)
  have hDne : (S ∪ suppF β).Nonempty := hS0ne.mono hS0D
  have hDj : (S ∪ suppF β).card ≤ s0 + j0sel A s0 := by
    have e : S \ suppF β ∪ suppF β = S ∪ suppF β := Finset.sdiff_union_self_eq_union
    have hc := Finset.card_union_le (S \ suppF β) (suppF β)
    rw [e, h.cl.card_S0] at hc
    omega
  -- fit (C.2): `2b + Q^c_D ≤ a_D + 𝗁` and `2b + Q^c_S ≥ a_D + V_S`
  have hQD : Qc (noiseData X β ε) (S ∪ suppF β) ≤
      sq ((1 - PT X (S ∪ suppF β)) *ᵥ eC ε) + Frame.hRem g0 n (yc X β ε) :=
    Frame.comp_c hn2 hnc hS0D hDne h.hg0 (h.cl.floor (S ∪ suppF β) hDne hDq) ε
  have hQS : sq ((1 - PT X S) *ᵥ yc X β ε) ≤ Qc (noiseData X β ε) S := Frame.comp_b_ge hn1 X β ε S
  have hresD : (1 - PT X (S ∪ suppF β)) *ᵥ yc X β ε = (1 - PT X (S ∪ suppF β)) *ᵥ eC ε :=
    (Frame.comp_b_sup hn2 hnc hS0D ε).1
  have hres2 : sq ((1 - PT X (S ∪ suppF β)) *ᵥ yc X β ε) = sq ((1 - PT X (S ∪ suppF β)) *ᵥ eC ε) := by
    rw [hresD]
  have r1 := fd_resid_sq X S (yc X β ε)
  have r2 := fd_resid_sq X (S ∪ suppF β) (yc X β ε)
  have r3 := fd_projdiff_sq X hSD (yc X β ε)
  have r4 : yc X β ε ⬝ᵥ PT X S *ᵥ yc X β ε = sq (PT X S *ᵥ yc X β ε) := dot_colProj (XT X S) _
  have r5 : yc X β ε ⬝ᵥ PT X (S ∪ suppF β) *ᵥ yc X β ε = sq (PT X (S ∪ suppF β) *ᵥ yc X β ε) :=
    dot_colProj (XT X (S ∪ suppF β)) _
  have hVdef : VS X β ε S = sq ((PT X (S ∪ suppF β) - PT X S) *ᵥ yc X β ε) := rfl
  have haDdef : aD X β ε (S ∪ suppF β) = 2 * bsc X β ε + sq ((1 - PT X (S ∪ suppF β)) *ᵥ eC ε) := rfl
  obtain ⟨haDlo, haDhi⟩ := haDb (S ∪ suppF β) hS0D hDq
  have haD0 : 0 < aD X β ε (S ∪ suppF β) := by linarith
  have hb := fd_bsc_pos hn2 hy
  have hQD0 := fd_Qc_nonneg hn1 X β ε (S ∪ suppF β)
  have huD0 : 0 < 2 * bsc X β ε + Qc (noiseData X β ε) (S ∪ suppF β) := by linarith
  have huD : 2 * bsc X β ε + Qc (noiseData X β ε) (S ∪ suppF β) ≤
      aD X β ε (S ∪ suppF β) + Frame.hRem g0 n (yc X β ε) := by linarith
  have huS : aD X β ε (S ∪ suppF β) + VS X β ε S ≤ 2 * bsc X β ε + Qc (noiseData X β ε) S := by
    linarith
  -- signal and noise: `V_S ≥ Δ_S/4 ≥ c log n`
  have hΔ : 4 * c * Real.log n ≤ DeltaS X β S := DeltaS_ge_of_sig h.cl hJS hJ' hDq
  have n1 := fd_projdiff_sq X hSD (eC ε)
  have n2 : eC ε ⬝ᵥ PT X (S ∪ suppF β) *ᵥ eC ε = sq (PT X (S ∪ suppF β) *ᵥ eC ε) :=
    dot_colProj (XT X (S ∪ suppF β)) _
  have n3 := (fd_quad_le X S (eC ε)).1
  have hc2 := onGood_c2 h hG hS0D hDq hDj
  have hCL : 4 * Cstar s0 A ≤ Lstar s0 A := le_max_left _ _
  have hcpos : 0 < c := lt_trans (m_Lstar_pos h.hA) h.hc
  have hCc : 4 * Cstar s0 A * Real.log n ≤ c * Real.log n :=
    mul_le_mul_of_nonneg_right (by linarith [h.hc]) hL0
  have hN4 : sq ((PT X (S ∪ suppF β) - PT X S) *ᵥ eC ε) ≤ sq ((1 - PT X S) *ᵥ muVec (DX X) β) / 4 := by
    have hΔ' : 4 * c * Real.log n ≤ sq ((1 - PT X S) *ᵥ muVec (DX X) β) := hΔ
    linarith
  have h0 : (PT X (S ∪ suppF β) - PT X S) *ᵥ muVec (DX X) β = (1 - PT X S) *ᵥ muVec (DX X) β := by
    rw [Matrix.sub_mulVec, Matrix.sub_mulVec, Matrix.one_mulVec, fd_proj_mu hn2 hnc hS0D]
  have hsplit : (PT X (S ∪ suppF β) - PT X S) *ᵥ yc X β ε =
      (1 - PT X S) *ᵥ muVec (DX X) β + (PT X (S ∪ suppF β) - PT X S) *ᵥ eC ε := by
    rw [fd_yc_add, Matrix.mulVec_add, h0]
  have hV4 : DeltaS X β S / 4 ≤ VS X β ε S := by
    unfold VS
    rw [hsplit]
    exact u_sq_add_ge _ _ hN4
  have hV : c * Real.log n ≤ VS X β ε S := by linarith
  -- `x = c log n/(2n) ∈ [0, 1]`, `a_D x ≤ V_S`
  obtain ⟨x, hxdef⟩ : ∃ x : ℝ, x = c * Real.log n / (2 * n) := ⟨_, rfl⟩
  have h2n : (0 : ℝ) < 2 * n := by linarith
  have hx0 : 0 ≤ x := by rw [hxdef]; exact div_nonneg (mul_nonneg hcpos.le hL0) h2n.le
  have hx1 : x ≤ 1 := by rw [hxdef, div_le_one h2n]; linarith [h.nc.clog]
  have hx2 : x * (2 * (n : ℝ)) = c * Real.log n := by rw [hxdef]; exact div_mul_cancel₀ _ h2n.ne'
  have hax : aD X β ε (S ∪ suppF β) * x ≤ VS X β ε S := by
    have := mul_le_mul_of_nonneg_right haDhi hx0
    linarith
  have hh0 := Frame.hRem_nonneg h.hg0 (yc X β ε)
  have hF := u_score_sig haD0 huD0 huD huS hh0 hx0 hx1 hax (nuPost_pos n).le
  -- the exponent: `(𝗁/a_D − x/2) ν ≤ 2h̄ − (c/8) log n`
  have ha0v : a0 = 1 / 100 := by unfold a0; norm_num
  have hνa : nuPost n ≤ 2 * aD X β ε (S ∪ suppF β) := by
    unfold nuPost; rw [ha0v]; linarith
  have hνn : (n : ℝ) / 2 ≤ nuPost n := by
    unfold nuPost; rw [ha0v]; linarith
  have hk1 : Frame.hRem g0 n (yc X β ε) / aD X β ε (S ∪ suppF β) * nuPost n ≤ 2 * hBar M g0 := by
    calc Frame.hRem g0 n (yc X β ε) / aD X β ε (S ∪ suppF β) * nuPost n
        ≤ Frame.hRem g0 n (yc X β ε) / aD X β ε (S ∪ suppF β) * (2 * aD X β ε (S ∪ suppF β)) :=
          mul_le_mul_of_nonneg_left hνa (div_nonneg hh0 haD0.le)
      _ = 2 * (Frame.hRem g0 n (yc X β ε) / aD X β ε (S ∪ suppF β) * aD X β ε (S ∪ suppF β)) := by
          ring
      _ = 2 * Frame.hRem g0 n (yc X β ε) := by rw [div_mul_cancel₀ _ haD0.ne']
      _ ≤ 2 * hBar M g0 := by linarith
  have hk2 : (n : ℝ) / 2 * x ≤ nuPost n * x := mul_le_mul_of_nonneg_right hνn hx0
  have e3 : (Frame.hRem g0 n (yc X β ε) / aD X β ε (S ∪ suppF β) - x / 2) * nuPost n =
      Frame.hRem g0 n (yc X β ε) / aD X β ε (S ∪ suppF β) * nuPost n - nuPost n * x / 2 := by ring
  have hexp1 : (Frame.hRem g0 n (yc X β ε) / aD X β ε (S ∪ suppF β) - x / 2) * nuPost n ≤
      2 * hBar M g0 - c * Real.log n / 8 := by
    rw [e3]; linarith
  -- the prior × determinant factor
  have hj : (suppF β \ S).card ≤ s0 := h.cl.card_S0 ▸ Finset.card_le_card Finset.sdiff_subset
  have hPD := (u_pd_le (X := X) (β := β) S).trans (u_pd_exp h hj)
  -- `s₀(A+1) log n + 2h̄ − (c/8) log n ≤ 2h̄ − 2 log n`
  have hLs : 32 * ((s0 : ℝ) * (A + 1) + 2) ≤ Lstar s0 A := le_max_right _ _
  have hsA : 0 ≤ (s0 : ℝ) * (A + 1) := mul_nonneg (Nat.cast_nonneg _) (by linarith [h.hA])
  have hcoef : 0 ≤ c / 8 - ((s0 : ℝ) * (A + 1) + 2) := by linarith [h.hc]
  have hcl := mul_nonneg hcoef hL0
  have hsq : Real.exp (2 * Real.log n) = (n : ℝ) ^ 2 := by
    rw [show (2 : ℝ) * Real.log n = Real.log ((n : ℝ) ^ 2) by rw [Real.log_pow]; norm_num,
      Real.exp_log (pow_pos hn0 2)]
  have huS0 : 0 < 2 * bsc X β ε + Qc (noiseData X β ε) S := by
    linarith [fd_Qc_nonneg hn1 X β ε S]
  have hF0 : 0 ≤ ((2 * bsc X β ε + Qc (noiseData X β ε) (S ∪ suppF β)) /
      (2 * bsc X β ε + Qc (noiseData X β ε) S)) ^ nuPost n :=
    Real.rpow_nonneg (div_nonneg huD0.le huS0.le) _
  rw [lr_eq hn3 hnc β ε hy S (S ∪ suppF β)]
  calc _ ≤ Real.exp ((s0 : ℝ) * (A + 1) * Real.log n) *
        Real.exp (2 * hBar M g0 - c * Real.log n / 8) :=
        mul_le_mul hPD (hF.trans (Real.exp_le_exp.mpr hexp1)) hF0 (Real.exp_pos _).le
    _ ≤ Real.exp (2 * hBar M g0 - 2 * Real.log n) := by
        rw [← Real.exp_add]
        exact Real.exp_le_exp.mpr (by linarith only [hcl])
    _ = Real.exp (2 * hBar M g0) / (n : ℝ) ^ 2 := by rw [Real.exp_sub, hsq]

end TS
end SmcBvs
