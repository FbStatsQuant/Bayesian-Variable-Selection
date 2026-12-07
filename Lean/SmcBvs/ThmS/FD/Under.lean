import SmcBvs.ThmS.FD.Super

/-!
# Theorem FD: Lemmas C.7 (`S` against `S′`) and C.8 (signal) (W1 skeleton; proofs W10)

`THM2.md` §4 Part C. For a model `S`: `J(S) = S₀ \ S`, `J′(S) = S \ S₀`, `S′ = S ∪ S₀`; `S` is underfitting iff
`S₀ ⊄ S`. Ingredients: `lr_eq` (C.1); prior factor `w(|S|)/w(|S′|) ≤ (2p)^{|J|}` (iterate `wPrior_ratio_le`;
Lemma A.5(a)); `Dfac_ratio_le` (`D_{S′}/D_S ≤ (n+1)^{|J|}`); `Qscore_antitone_cols` (`Q^c_{S′} ≤ Q^c_S`);
for (b): (F_λ) at `J′(S)`, `Msmooth_ge_proj_of_lambdaMin` for `S′`, `Msmooth_le_scaled_proj` for `S`, `onGood_c`,
`onGood_En`, `onGood_d` (with `B = E_n`), `(1 − x)^ν ≤ e^{−νx}`, `ν ≥ n/2`, `E_n ≤ 2N`.
C.8: `(I − P_S)μ_c` is `X_{S′}ϑ` with `ϑ = (θ*_J, −γ)`, `‖X_{S′}ϑ‖² ≥ λ_min(G_{S′})‖ϑ‖²`; `√V_S ≥ √Δ_S − √N_S`, (G4).
W10 route notes: C.8(a) through `GapSupp` on `S₀ ∪ J′(S)` (Rayleigh bound for vectors supported there; no
interlacing); C.8(b) uses `‖a+b‖² ≥ ‖a‖²/2 − ‖b‖² ≥ ‖a‖²/4` for `‖b‖² ≤ ‖a‖²/4` (equivalent to `√V ≥ √Δ − √N`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC Qc)

namespace SmcBvs
namespace TS

variable {n p : ℕ} {s0 : ℕ} {A M φ0 g0 c : ℝ} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ}

/-! ## Helpers (W10) -/

/-- Iterated prior ratio (Lemma A.5(a)): `w(k) ≤ (2p)^j w(k+j)` for `k + j ≤ p`. -/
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

/-- Prior × determinant factor of C.7: `(w(|S|)/w(|S′|)) (D_{S′}/D_S)^{1/2} ≤ (2p)^{|J|}(n+1)^{|J|/2}`. -/
theorem u_pd_le (S : Finset (Fin p)) :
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

/-- `Q^c_T ≤ Q^c_S` for `S ⊆ T` (Lemma A.4(d)). -/
theorem u_Qc_anti (hn1 : 1 ≤ n) {S T : Finset (Fin p)} (hST : S ⊆ T) (ε : Fin n → ℝ) :
    Qc (noiseData X β ε) T ≤ Qc (noiseData X β ε) S := by
  rw [fd_Qc_eq hn1, fd_Qc_eq hn1]
  exact Qscore_antitone_cols hn1 (Xmat (DX X)) hST _

/-- Score factor of C.7(b) (pure arithmetic): `(u′/u)^ν ≤ exp{−min(V/8, n/5) + ρ}`. -/
theorem u_score {u u' Δt V W E ν c ρ n : ℝ} (hu'eq : u' = u - Δt) (hu' : 0 < u') (hΔ0 : 0 ≤ Δt)
    (hΔ : c * (V - W) ≤ Δt) (huE : u ≤ E + V) (hV : 0 ≤ V) (hW : 0 ≤ W) (hE : 0 < E)
    (hE2 : E ≤ 2 * (n - 1)) (hc : 0 ≤ c) (hν : 0 ≤ ν) (hρ : ν * c * W / E ≤ ρ)
    (ha1 : (n - 1) / 2 ≤ ν * c) (ha2 : 2 * n / 5 ≤ ν * c) :
    (u' / u) ^ ν ≤ Real.exp (-min (V / 8) (n / 5) + ρ) := by
  have hu : 0 < u := by linarith
  have hEV : 0 < E + V := by linarith
  have ha0 : 0 ≤ ν * c := mul_nonneg hν hc
  -- (A) `(u′/u)^ν ≤ exp(−ν Δt/u)`
  have hA : (u' / u) ^ ν ≤ Real.exp (-(ν * (Δt / u))) := by
    have e : u' / u = -(Δt / u) + 1 := by rw [hu'eq, sub_div, div_self hu.ne']; ring
    have h1 : u' / u ≤ Real.exp (-(Δt / u)) := by rw [e]; exact Real.add_one_le_exp _
    calc (u' / u) ^ ν ≤ Real.exp (-(Δt / u)) ^ ν := Real.rpow_le_rpow (div_pos hu' hu).le h1 hν
      _ = Real.exp (-(ν * (Δt / u))) := by rw [← Real.exp_mul]; congr 1; ring
  -- (B) `ν Δt/u ≥ ν c V/(E+V) − ρ`
  have hWE : ν * c * W / (E + V) ≤ ρ :=
    le_trans (div_le_div_of_nonneg_left (mul_nonneg ha0 hW) hE (by linarith)) hρ
  have hB : ν * c * (V / (E + V)) - ρ ≤ ν * (Δt / u) := by
    by_cases hVW : W ≤ V
    · have h1 : c * (V - W) / (E + V) ≤ Δt / u :=
        le_trans (div_le_div_of_nonneg_left (mul_nonneg hc (by linarith)) hu huE)
          (div_le_div_of_nonneg_right hΔ hu.le)
      have h2 := mul_le_mul_of_nonneg_left h1 hν
      have e : ν * (c * (V - W) / (E + V)) = ν * c * (V / (E + V)) - ν * c * W / (E + V) := by ring
      linarith
    · have h1 : ν * c * (V / (E + V)) ≤ ν * c * W / (E + V) := by
        rw [mul_div_assoc]
        exact mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right (by linarith) hEV.le) ha0
      have h2 : 0 ≤ ν * (Δt / u) := mul_nonneg hν (div_nonneg hΔ0 hu.le)
      linarith
  -- (C) `ν c V/(E+V) ≥ min(V/8, n/5)`
  have hC : min (V / 8) (n / 5) ≤ ν * c * (V / (E + V)) := by
    by_cases hVE : V ≤ E
    · have hN : 0 < n - 1 := by linarith
      have h1 : V / (4 * (n - 1)) ≤ V / (E + V) := div_le_div_of_nonneg_left hV hEV (by linarith)
      have h2 : (n - 1) / 2 * (V / (4 * (n - 1))) = V / 8 := by
        rw [div_mul_div_comm, div_eq_div_iff (mul_ne_zero two_ne_zero
          (mul_ne_zero four_ne_zero hN.ne')) (by norm_num)]
        ring
      calc min (V / 8) (n / 5) ≤ V / 8 := min_le_left _ _
        _ = (n - 1) / 2 * (V / (4 * (n - 1))) := h2.symm
        _ ≤ ν * c * (V / (E + V)) := mul_le_mul ha1 h1 (div_nonneg hV (by linarith)) ha0
    · have h1 : 1 / 2 ≤ V / (E + V) := by
        rw [le_div_iff₀ hEV]; linarith
      calc min (V / 8) (n / 5) ≤ n / 5 := min_le_right _ _
        _ = 2 * n / 5 * (1 / 2) := by ring
        _ ≤ ν * c * (V / (E + V)) := mul_le_mul ha2 h1 (by norm_num) ha0
  refine hA.trans (Real.exp_le_exp.mpr ?_)
  linarith

/-- `μ = X θ*` (no constant column). -/
theorem u_mu_eq (hn : 2 ≤ n) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) :
    muVec (DX X) β = Xmat (DX X) *ᵥ thetaVec (DX X) β := by
  have hd : ∀ j, dcol (DX X) j ≠ 0 := fun j => (LX.ssd_pos_of_nonconst hn (hnc j)).ne'
  funext i
  simp only [Matrix.mulVec, dotProduct, Xmat, Matrix.of_apply, muVec, thetaVec]
  refine Finset.sum_congr rfl fun j _ => ?_
  unfold Xstd
  rw [div_mul_eq_mul_div, eq_div_iff (hd j)]
  ring

/-- `A_S γ = A (γ extended by zero)`. -/
theorem u_colSub_mulVec (B : Matrix (Fin n) (Fin p) ℝ) (S : Finset (Fin p)) (γ : S → ℝ) :
    colSub B S *ᵥ γ = B *ᵥ extZ γ := by
  rw [colSub_mulVec_extZ]
  funext i
  rw [colSub_mulVec_apply]
  simp only [Matrix.mulVec, dotProduct]
  exact Finset.sum_subset (Finset.subset_univ S) fun k _ hk => by simp [extZ, hk]

/-- `‖a + b‖² ≥ ‖a‖²/4` when `‖b‖² ≤ ‖a‖²/4`. -/
theorem u_sq_add_ge (a b : Fin n → ℝ) (h : sq b ≤ sq a / 4) : sq a / 4 ≤ sq (a + b) := by
  have h0 := fd_sq_nonneg (a + b + b)
  unfold sq at *
  simp only [add_dotProduct, dotProduct_add] at h0 ⊢
  rw [dotProduct_comm b a] at h0 ⊢
  linarith

/-- `(2p)^{|J|}(n+1)^{|J|/2} ≤ e^{s₀(A+1) log n}` for `|J| ≤ s₀`, `p ≤ n^A`, `n ≥ 16`. -/
theorem u_pd_exp (h : FDHyp s0 A M φ0 g0 c n p X β) {j : ℕ} (hj : j ≤ s0) :
    (2 * (p : ℝ)) ^ j * ((n : ℝ) + 1) ^ ((j : ℝ) / 2) ≤
      Real.exp ((s0 : ℝ) * (A + 1) * Real.log n) := by
  have hnR : (16 : ℝ) ≤ n := by exact_mod_cast h.nc.n16
  have hn0 : (0 : ℝ) < n := by linarith
  have hp2 : (2 : ℝ) ≤ p := by exact_mod_cast h.hp
  have hr1 : (1 : ℝ) ≤ Real.sqrt ((n : ℝ) + 1) := by
    have := Real.sqrt_le_sqrt (by linarith : (1 : ℝ) ≤ (n : ℝ) + 1)
    rwa [Real.sqrt_one] at this
  have hr : 2 * Real.sqrt ((n : ℝ) + 1) ≤ n := by
    have : Real.sqrt ((n : ℝ) + 1) ≤ n / 2 :=
      (Real.sqrt_le_left (by positivity)).mpr (by nlinarith)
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

/-! ## Lemma C.7 -/

/-- **Lemma C.7(a)**: for every data set with `s_y > 0` and no constant column, every `S`:
`ℓ(S)/ℓ(S′) ≤ (2p)^{|J(S)|} (n+1)^{|J(S)|/2}`. -/
theorem under_ratio_crude (hn : 3 ≤ n) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (S : Finset (Fin p)) :
    lr X β ε S (S ∪ suppF β) ≤
      (2 * (p : ℝ)) ^ (suppF β \ S).card * ((n : ℝ) + 1) ^ (((suppF β \ S).card : ℝ) / 2) := by
  have hn1 : 1 ≤ n := by omega
  rw [lr_eq hn hnc β ε hy S (S ∪ suppF β)]
  have hb := fd_bsc_pos (by omega) hy
  have hQS := fd_Qc_nonneg hn1 X β ε S
  have hQS' := fd_Qc_nonneg hn1 X β ε (S ∪ suppF β)
  have hQle : Qc (noiseData X β ε) (S ∪ suppF β) ≤ Qc (noiseData X β ε) S :=
    u_Qc_anti hn1 Finset.subset_union_left ε
  have hF : ((2 * bsc X β ε + Qc (noiseData X β ε) (S ∪ suppF β)) /
      (2 * bsc X β ε + Qc (noiseData X β ε) S)) ^ nuPost n ≤ 1 :=
    Real.rpow_le_one (div_nonneg (by linarith) (by linarith))
      ((div_le_one (by linarith)).mpr (by linarith)) (nuPost_pos n).le
  calc _ ≤ (2 * (p : ℝ)) ^ (suppF β \ S).card * ((n : ℝ) + 1) ^ (((suppF β \ S).card : ℝ) / 2) * 1 :=
        mul_le_mul (u_pd_le S) hF (Real.rpow_nonneg (div_nonneg (by linarith) (by linarith)) _)
          (by positivity)
    _ = _ := mul_one _

/-- **Lemma C.7(a)**, uniform form: `ℓ(S)/ℓ(S′) ≤ (2p)^{s₀} (n+1)^{s₀/2}` when `|S₀| = s₀`. -/
theorem under_ratio_crude' (hn : 3 ≤ n) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (hS0 : (suppF β).card = s0) {ε : Fin n → ℝ} (hy : ¬ IsConstVec (yraw (noiseData X β ε)))
    (S : Finset (Fin p)) :
    lr X β ε S (S ∪ suppF β) ≤ (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) := by
  refine (under_ratio_crude hn hnc hy S).trans ?_
  have hj : (suppF β \ S).card ≤ s0 := hS0 ▸ Finset.card_le_card Finset.sdiff_subset
  rcases Nat.eq_zero_or_pos p with hp | hp
  · subst hp
    have h0 : ∀ T : Finset (Fin 0), T.card = 0 := fun T => by
      rw [Finset.card_eq_zero]; exact Finset.eq_empty_of_isEmpty T
    rw [h0, ← hS0, h0]
  · have hp1 : (1 : ℝ) ≤ 2 * p := by
      have : (1 : ℝ) ≤ p := by exact_mod_cast hp
      linarith
    refine mul_le_mul (pow_le_pow_right₀ hp1 hj) ?_ (Real.rpow_nonneg (by positivity) _)
      (pow_nonneg (by linarith) _)
    exact Real.rpow_le_rpow_of_exponent_le (by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])
      (div_le_div_of_nonneg_right (by exact_mod_cast hj) (by norm_num))

/-- **Lemma C.7(b)**: on `𝒢_n`, for underfitting `S` with `|S| ≤ m♯`, `|J′(S)| ≤ j₀`:
`ℓ(S)/ℓ(S′) ≤ (2p)^{|J|}(n+1)^{|J|/2} exp{−min(V_S/8, n/5) + ρ_n}`. -/
theorem under_ratio_good (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε) {S : Finset (Fin p)}
    (hu : ¬ suppF β ⊆ S) (hcard : S.card ≤ msharp n p s0) (hJ' : (S \ suppF β).card ≤ j0sel A s0) :
    lr X β ε S (S ∪ suppF β) ≤
      (2 * (p : ℝ)) ^ (suppF β \ S).card * ((n : ℝ) + 1) ^ (((suppF β \ S).card : ℝ) / 2) *
        Real.exp (-min (VS X β ε S / 8) ((n : ℝ) / 5) + rhoN M φ0 n) := by
  have hn16 := h.nc.n16
  have hn3 : 3 ≤ n := by omega
  have hn2 : 2 ≤ n := by omega
  have hn1 : 1 ≤ n := by omega
  have hnR : (16 : ℝ) ≤ n := by exact_mod_cast hn16
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hnc := h.cl.nonconst
  have hSS : S ⊆ S ∪ suppF β := Finset.subset_union_left
  rw [lr_eq hn3 hnc β ε hy S (S ∪ suppF β)]
  -- the score inputs
  have hb := fd_bsc_pos hn2 hy
  have hQS := fd_Qc_nonneg hn1 X β ε S
  have hQS' := fd_Qc_nonneg hn1 X β ε (S ∪ suppF β)
  have hQle : Qc (noiseData X β ε) (S ∪ suppF β) ≤ Qc (noiseData X β ε) S := u_Qc_anti hn1 hSS ε
  have hu'eq : 2 * bsc X β ε + Qc (noiseData X β ε) (S ∪ suppF β) =
      (2 * bsc X β ε + Qc (noiseData X β ε) S) - (tS X β ε (S ∪ suppF β) - tS X β ε S) := by
    rw [Qc_eq_sub hn1 X β ε, Qc_eq_sub hn1 X β ε]; ring
  have hΔ0 : 0 ≤ tS X β ε (S ∪ suppF β) - tS X β ε S := by
    rw [Qc_eq_sub hn1 X β ε, Qc_eq_sub hn1 X β ε] at hQle; linarith
  have hS0ne : (suppF β).Nonempty := Finset.card_pos.mp (by rw [h.cl.card_S0]; exact h.hs0)
  have hS'ne : (S ∪ suppF β).Nonempty := hS0ne.mono Finset.subset_union_right
  have hlam : ((n : ℝ) - 1) * φ0 ^ 2 ≤ lambdaMin (gramT X (S ∪ suppF β)) := by
    have hfl := h.cl.floor_lam (S \ suppF β) Finset.sdiff_disjoint hJ'
    rwa [Finset.union_sdiff_self_eq_union, Finset.union_comm] at hfl
  have hM' := fd_M_ge hn2 h.hφ0 X hS'ne hlam (yc X β ε)
  have hM := fd_M_le hn1 X S (yc X β ε)
  have hVeq : VS X β ε S = yc X β ε ⬝ᵥ PT X (S ∪ suppF β) *ᵥ yc X β ε -
      yc X β ε ⬝ᵥ PT X S *ᵥ yc X β ε := fd_projdiff_sq X hSS (yc X β ε)
  have hq := (fd_quad_le X (S ∪ suppF β) (yc X β ε)).2
  have hη : 0 ≤ etaN φ0 n := by
    unfold etaN
    exact div_nonneg zero_le_one (mul_nonneg (by linarith) (mul_nonneg hN.le (sq_nonneg _)))
  have hc0 : (0 : ℝ) ≤ (n : ℝ) / ((n : ℝ) + 1) := by positivity
  have hΔ : (n : ℝ) / ((n : ℝ) + 1) * (VS X β ε S - etaN φ0 n * sq (yc X β ε)) ≤
      tS X β ε (S ∪ suppF β) - tS X β ε S := by
    have hP := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hq hη) hc0
    have ht' : tS X β ε (S ∪ suppF β) = yc X β ε ⬝ᵥ Msmooth n (XT X (S ∪ suppF β)) *ᵥ yc X β ε := rfl
    have ht : tS X β ε S = yc X β ε ⬝ᵥ Msmooth n (XT X S) *ᵥ yc X β ε := rfl
    rw [hVeq, ht', ht]
    calc (n : ℝ) / ((n : ℝ) + 1) * ((yc X β ε ⬝ᵥ PT X (S ∪ suppF β) *ᵥ yc X β ε -
          yc X β ε ⬝ᵥ PT X S *ᵥ yc X β ε) - etaN φ0 n * sq (yc X β ε))
        ≤ (n : ℝ) / ((n : ℝ) + 1) * ((yc X β ε ⬝ᵥ PT X (S ∪ suppF β) *ᵥ yc X β ε -
          yc X β ε ⬝ᵥ PT X S *ᵥ yc X β ε) - etaN φ0 n * (yc X β ε ⬝ᵥ PT X (S ∪ suppF β) *ᵥ yc X β ε)) := by
          nlinarith
      _ = (n : ℝ) / (n + 1) * (1 - etaN φ0 n) * (yc X β ε ⬝ᵥ PT X (S ∪ suppF β) *ᵥ yc X β ε) -
          (n : ℝ) / (n + 1) * (yc X β ε ⬝ᵥ PT X S *ᵥ yc X β ε) := by ring
      _ ≤ _ := by linarith
  have hEn := onGood_En h hG
  have hδ := h.nc.delta
  have hδ2 := h.nc.delta2
  have hE : 0 < En X β ε := by
    have : 0 < ((n : ℝ) - 1) * (1 - deltaN s0 A n) := mul_pos hN (by linarith)
    linarith [hEn.1]
  have hE2 : En X β ε ≤ 2 * ((n : ℝ) - 1) := by
    have := mul_le_mul_of_nonneg_left (by linarith : 1 + delta2N M n ≤ 2) hN.le
    linarith [hEn.2]
  have hρ := onGood_d h hG hEn.1
  have hν : (n : ℝ) / 2 ≤ nuPost n := by
    unfold nuPost; have : (0 : ℝ) ≤ a0 := by unfold a0; norm_num
    linarith
  have hk : (n : ℝ) / 2 * ((n : ℝ) / ((n : ℝ) + 1)) ≤ nuPost n * ((n : ℝ) / ((n : ℝ) + 1)) :=
    mul_le_mul_of_nonneg_right hν hc0
  have ha1 : ((n : ℝ) - 1) / 2 ≤ nuPost n * ((n : ℝ) / ((n : ℝ) + 1)) := by
    refine le_trans ?_ hk
    rw [div_mul_div_comm, le_div_iff₀ (by positivity)]
    nlinarith
  have ha2 : 2 * (n : ℝ) / 5 ≤ nuPost n * ((n : ℝ) / ((n : ℝ) + 1)) := by
    refine le_trans ?_ hk
    rw [div_mul_div_comm, le_div_iff₀ (by positivity)]
    nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ (n : ℝ) - 16) (by linarith : (0 : ℝ) ≤ (n : ℝ))]
  have hF := u_score hu'eq (by linarith) hΔ0 hΔ (onGood_c h hG hu hcard hJ') (fd_sq_nonneg _)
    (mul_nonneg hη (fd_sq_nonneg _)) hE hE2 hc0 (nuPost_pos n).le hρ ha1 ha2
  calc _ ≤ (2 * (p : ℝ)) ^ (suppF β \ S).card * ((n : ℝ) + 1) ^ (((suppF β \ S).card : ℝ) / 2) *
        Real.exp (-min (VS X β ε S / 8) ((n : ℝ) / 5) + rhoN M φ0 n) :=
      mul_le_mul (u_pd_le S) hF (Real.rpow_nonneg (div_nonneg (by linarith) (by linarith)) _)
        (by positivity)

/-! ## Lemma C.8 -/

/-- **Lemma C.8(a)**: `Δ_S ≥ Nφ₀² ‖θ*_{J(S)}‖²` for `|J′(S)| ≤ j₀` (by (F_λ) at `J′(S)`). -/
theorem signal_lower (hn : 2 ≤ n) (hcl : FDClass n p s0 A M φ0 g0 X β) {S : Finset (Fin p)}
    (hJ' : (S \ suppF β).card ≤ j0sel A s0) :
    ((n : ℝ) - 1) * φ0 ^ 2 * ∑ j ∈ suppF β \ S, thetaVec (DX X) β j ^ 2 ≤ DeltaS X β S := by
  classical
  have hnR : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hg0 : 0 ≤ ((n : ℝ) - 1) * φ0 ^ 2 := mul_nonneg (by linarith) (sq_nonneg _)
  rcases (suppF β \ S).eq_empty_or_nonempty with he | hne
  · rw [he, Finset.sum_empty, mul_zero]; exact fd_sq_nonneg _
  have hTne : (suppF β ∪ (S \ suppF β)).Nonempty :=
    (hne.mono Finset.sdiff_subset).mono Finset.subset_union_left
  have hgap : GapSupp (Xmat (DX X)) (suppF β ∪ (S \ suppF β)) (((n : ℝ) - 1) * φ0 ^ 2) :=
    gapSupp_of_lambdaMin (Xmat (DX X)) hTne (hcl.floor_lam (S \ suppF β) Finset.sdiff_disjoint hJ')
  obtain ⟨γ, hγ⟩ := colProj_mulVec_mem (XT X S) (muVec (DX X) β)
  have hres : (1 - PT X S) *ᵥ muVec (DX X) β = Xmat (DX X) *ᵥ (thetaVec (DX X) β - extZ γ) := by
    unfold PT
    rw [sub_mulVec, one_mulVec, hγ]
    unfold XT
    rw [u_colSub_mulVec, mulVec_sub, ← u_mu_eq hn hcl.nonconst]
  have hsupp : ∀ j, j ∉ suppF β ∪ (S \ suppF β) → (thetaVec (DX X) β - extZ γ) j = 0 := by
    intro j hj
    have hjS : j ∉ S := fun h => hj (by
      by_cases h0 : j ∈ suppF β
      · exact Finset.mem_union_left _ h0
      · exact Finset.mem_union_right _ (Finset.mem_sdiff.mpr ⟨h, h0⟩))
    have hj0 : j ∉ suppF β := fun h => hj (Finset.mem_union_left _ h)
    have hβ : β j = 0 := by simpa [suppF] using hj0
    simp [thetaVec, extZ, hjS, hβ]
  have h1 := hgap _ hsupp
  have h2 : ∑ j ∈ suppF β \ S, thetaVec (DX X) β j ^ 2 ≤
      (thetaVec (DX X) β - extZ γ) ⬝ᵥ (thetaVec (DX X) β - extZ γ) := by
    calc ∑ j ∈ suppF β \ S, thetaVec (DX X) β j ^ 2
        = ∑ j ∈ suppF β \ S, (thetaVec (DX X) β - extZ γ) j * (thetaVec (DX X) β - extZ γ) j := by
          refine Finset.sum_congr rfl fun j hj => ?_
          have hjS : j ∉ S := (Finset.mem_sdiff.mp hj).2
          simp [extZ, hjS, pow_two]
      _ ≤ ∑ j, (thetaVec (DX X) β - extZ γ) j * (thetaVec (DX X) β - extZ γ) j :=
          Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun j _ _ => mul_self_nonneg _
      _ = _ := rfl
  unfold DeltaS sq
  rw [hres]
  exact le_trans (mul_le_mul_of_nonneg_left h2 hg0) h1

/-- **Lemma C.8(b)**: on `𝒢_n`, for underfitting `S` with `|S| ≤ m♯`, `|J′(S)| ≤ j₀`, if `Δ_S ≥ L log n` with
`L ≥ 4C_*`, then `ℓ(S)/ℓ(S′) ≤ exp{s₀(A+1) log n + ρ_n − min(L log n/32, n/5)}`. -/
theorem under_ratio_signal (h : FDHyp s0 A M φ0 g0 c n p X β) {ε : Fin n → ℝ}
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (hG : Good s0 A X β ε) {S : Finset (Fin p)}
    (hu : ¬ suppF β ⊆ S) (hcard : S.card ≤ msharp n p s0) (hJ' : (S \ suppF β).card ≤ j0sel A s0)
    {L : ℝ} (hL : 4 * Cstar s0 A ≤ L) (hΔ : L * Real.log n ≤ DeltaS X β S) :
    lr X β ε S (S ∪ suppF β) ≤
      Real.exp ((s0 : ℝ) * (A + 1) * Real.log n + rhoN M φ0 n -
        min (L * Real.log n / 32) ((n : ℝ) / 5)) := by
  have hn16 := h.nc.n16
  have hn2 : 2 ≤ n := by omega
  have hnc := h.cl.nonconst
  have hlog0 : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  -- `N_S ≤ Δ_S/4`
  have hNS := hG.g4 S hu hcard hJ'
  have hN4 : NS X β ε S ≤ DeltaS X β S / 4 := by
    have : Cstar s0 A * Real.log n ≤ L / 4 * Real.log n :=
      mul_le_mul_of_nonneg_right (by linarith) hlog0
    linarith
  -- `V_S ≥ Δ_S/4`
  have h0 : (PT X (S ∪ suppF β) - PT X S) *ᵥ muVec (DX X) β = (1 - PT X S) *ᵥ muVec (DX X) β := by
    rw [sub_mulVec, sub_mulVec, one_mulVec, fd_proj_mu hn2 hnc Finset.subset_union_right]
  have hsplit : (PT X (S ∪ suppF β) - PT X S) *ᵥ yc X β ε =
      (1 - PT X S) *ᵥ muVec (DX X) β + (PT X (S ∪ suppF β) - PT X S) *ᵥ eC ε := by
    rw [fd_yc_add, mulVec_add, h0]
  have hV : DeltaS X β S / 4 ≤ VS X β ε S := by
    unfold VS
    rw [hsplit]
    exact u_sq_add_ge _ _ hN4
  have hmin : min (L * Real.log n / 32) ((n : ℝ) / 5) ≤ min (VS X β ε S / 8) ((n : ℝ) / 5) :=
    min_le_min (by linarith) le_rfl
  have hj : (suppF β \ S).card ≤ s0 := h.cl.card_S0 ▸ Finset.card_le_card Finset.sdiff_subset
  calc lr X β ε S (S ∪ suppF β)
      ≤ (2 * (p : ℝ)) ^ (suppF β \ S).card * ((n : ℝ) + 1) ^ (((suppF β \ S).card : ℝ) / 2) *
        Real.exp (-min (VS X β ε S / 8) ((n : ℝ) / 5) + rhoN M φ0 n) :=
        under_ratio_good h hy hG hu hcard hJ'
    _ ≤ Real.exp ((s0 : ℝ) * (A + 1) * Real.log n) *
        Real.exp (-min (L * Real.log n / 32) ((n : ℝ) / 5) + rhoN M φ0 n) :=
        mul_le_mul (u_pd_exp h hj) (Real.exp_le_exp.mpr (by linarith)) (Real.exp_pos _).le
          (Real.exp_pos _).le
    _ = _ := by rw [← Real.exp_add]; congr 1; ring

end TS
end SmcBvs
