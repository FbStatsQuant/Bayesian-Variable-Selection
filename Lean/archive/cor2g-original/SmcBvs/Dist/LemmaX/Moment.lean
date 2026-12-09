import SmcBvs.Dist.LemmaX.P1

/-!
# Lemma X §3 (X4(b),(c)): sizes in `(d_t, m_n(t)]`, untruncated fractional moment

Source: `X.md` §3 (l.127–167). `mid_det` is Step 4 (deterministic, every data set); `mid_prob` is Steps 1–3 and 5
(Step 1: `(E3)` + Lemma V(a); Step 2: fractional moment `λ = (4A+1)/(4A+2)` with (F4) `lintegral_exp_quad`
[rank `D′_J ≤ s₀ + j`, eigenvalues in `[0,1)`]; Step 3: Jensen + (ND) + `lem:prior`(e) and the geometric sum;
Step 5: Markov at power `λ`, `P(𝓔_t ∩ 𝓕₂ᶜ) ≤ C₅ e^{−2t} ≤ e^{−t}`, `t ≥ log C₅`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

/-- `A_n = 1 + 2^{s₀}(2p)^{s₀}(n+1)^{s₀/2}` (X.md l.162). -/
def An (n p s0 : ℕ) : ℝ := 1 + 2 ^ s0 * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2)

/-- `V = Σ_{J ⊆ [p]∖S₀, j₁ < |J| ≤ min(m, p − s₀)} BF_J`, `BF_J = ℓ(S₀ ∪ J)/ℓ(S₀)` (X.md l.129, l.162). -/
def Vsum (D : Data n p) (S0 : Finset (Fin p)) (j1 m : ℕ) : ℝ :=
  ∑ j ∈ Finset.Ioc j1 (min m (p - S0.card)),
    ∑ J ∈ (S0ᶜ).powersetCard j, ell D (S0 ∪ J) / ell D S0

/-- The event `𝓕₂ = {A_n V ≤ e^{−t}}` (X.md l.164; `j₁ = ⌈32t/log n⌉`). -/
def F2ev (n p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (t : ℝ) (ε : Fin n → ℝ) : Prop :=
  An n p (supSize β) *
      Vsum (noiseData X β ε) (suppF β) ⌈32 * t / Real.log n⌉₊ (mn n p β t) ≤ Real.exp (-t)

theorem wPrior_pow_le {p k : ℕ} : ∀ r : ℕ, k + r ≤ p →
    wPrior p k ≤ (2 * (p : ℝ)) ^ r * wPrior p (k + r) := by
  intro r
  induction r with
  | zero => intro _; simp
  | succ r ih =>
    intro h
    have h1 := ih (by omega)
    have h2 := wPrior_ratio_le (p := p) (k := k + r) (by omega)
    have h3 : (0 : ℝ) ≤ (2 * (p : ℝ)) ^ r := by positivity
    calc wPrior p k ≤ (2 * (p : ℝ)) ^ r * wPrior p (k + r) := h1
      _ ≤ (2 * (p : ℝ)) ^ r * (2 * p * wPrior p (k + r + 1)) := mul_le_mul_of_nonneg_left h2 h3
      _ = (2 * (p : ℝ)) ^ (r + 1) * wPrior p (k + (r + 1)) := by
          rw [pow_succ, ← add_assoc]; ring

theorem ell_nonneg (hn : 1 ≤ n) (D : Data n p) (hsy : 0 < sy D) (S : Finset (Fin p)) : 0 ≤ ell D S := by
  have h1 := modelPrior_nonneg D S
  have h2 := b0_pos
  have h3 := QS_nonneg hn D S
  have hs2 : 0 < sy D ^ 2 := by positivity
  have h4 : 0 ≤ Qc D S := by unfold Qc; positivity
  have h5 := DS_pos D S
  have h6 : 0 < 2 * (b0 * sy D ^ 2) + Qc D S := by positivity
  unfold ell; positivity

/-- `ℓ(S) ≤ (2p)^r (n+1)^{r/2} ℓ(S')` for `S ⊆ S'`, `r = |S'| − |S|` (X.md §3 Step 4). -/
theorem ell_le_of_subset (hn : 1 ≤ n) (D : Data n p) (hsy : 0 < sy D) (hret : pret D = p)
    {S S' : Finset (Fin p)} (hSS' : S ⊆ S') :
    ell D S ≤ (2 * (p : ℝ)) ^ (S'.card - S.card) * (((n : ℝ) + 1) ^ (((S'.card - S.card : ℕ) : ℝ) / 2))
      * ell D S' := by
  have hcard : S.card ≤ S'.card := Finset.card_le_card hSS'
  obtain ⟨r, hr⟩ : ∃ r, S'.card = S.card + r := ⟨S'.card - S.card, by omega⟩
  have hrr : S'.card - S.card = r := by omega
  rw [hrr]
  have hSp : S'.card ≤ p := by simpa using Finset.card_le_univ S'
  -- prior
  have hπ : modelPrior D S ≤ (2 * (p : ℝ)) ^ r * modelPrior D S' := by
    unfold modelPrior varpi
    rw [hret, hr]
    have hZ : 0 ≤ ∑ k' ∈ Finset.range (capK n p + 1), (Nat.choose p k' : ℝ) * wPrior p k' :=
      Finset.sum_nonneg fun k _ => mul_nonneg (by positivity) (wPrior_nonneg p k)
    rw [← mul_div_assoc]
    exact div_le_div_of_nonneg_right (wPrior_pow_le r (by omega)) hZ
  -- determinant
  have hD1 : DS D S' ≤ ((n : ℝ) + 1) ^ r * DS D S := by
    have := Dfac_le_of_subset n (Xmat D) hSS'
    rw [hrr] at this
    exact this
  have ha := DS_pos D S
  have ha' := DS_pos D S'
  have hc2 : (DS D S) ^ (-(1 : ℝ) / 2) ≤ (((n : ℝ) + 1) ^ ((r : ℝ) / 2)) * (DS D S') ^ (-(1 : ℝ) / 2) := by
    have hh : -(1 : ℝ) / 2 = -(1 / 2) := by ring
    rw [hh, Real.rpow_neg ha.le, Real.rpow_neg ha'.le]
    have hsq : (DS D S') ^ (1 / 2 : ℝ) ≤ (((n : ℝ) + 1) ^ ((r : ℝ) / 2)) * (DS D S) ^ (1 / 2 : ℝ) := by
      calc (DS D S') ^ (1 / 2 : ℝ) ≤ (((n : ℝ) + 1) ^ r * DS D S) ^ (1 / 2 : ℝ) :=
            Real.rpow_le_rpow ha'.le hD1 (by norm_num)
        _ = (((n : ℝ) + 1) ^ r) ^ (1 / 2 : ℝ) * (DS D S) ^ (1 / 2 : ℝ) :=
            Real.mul_rpow (by positivity) ha.le
        _ = (((n : ℝ) + 1) ^ ((r : ℝ) / 2)) * (DS D S) ^ (1 / 2 : ℝ) := by
            congr 1
            rw [← Real.rpow_natCast, ← Real.rpow_mul (by positivity)]
            congr 1; ring
    have h1 : 0 < (DS D S) ^ (1 / 2 : ℝ) := Real.rpow_pos_of_pos ha _
    have h2 : 0 < (DS D S') ^ (1 / 2 : ℝ) := Real.rpow_pos_of_pos ha' _
    rw [← one_div, ← one_div, mul_one_div, div_le_div_iff₀ h1 h2]
    linarith
  -- score
  have hQ : Qc D S' ≤ Qc D S := by
    have := Qscore_antitone_cols hn (Xmat D) hSS' (ystd D)
    unfold Qc QS
    exact mul_le_mul_of_nonneg_left this (sq_nonneg _)
  have hq' : 0 < 2 * (b0 * sy D ^ 2) + Qc D S' := by
    have h1 := b0_pos
    have h3 := QS_nonneg hn D S'
    have hs2 : 0 < sy D ^ 2 := by positivity
    have h4 : 0 ≤ Qc D S' := by unfold Qc; positivity
    positivity
  have hq3 : (2 * (b0 * sy D ^ 2) + Qc D S) ^ (-(nuPost n)) ≤
      (2 * (b0 * sy D ^ 2) + Qc D S') ^ (-(nuPost n)) :=
    Real.rpow_le_rpow_of_nonpos hq' (by linarith) (by have := nuPost_pos n; linarith)
  have hπ0 := modelPrior_nonneg D S
  have hπ0' := modelPrior_nonneg D S'
  have hrp0 : 0 ≤ ((n : ℝ) + 1) ^ ((r : ℝ) / 2) := by positivity
  have ha0 : 0 ≤ (DS D S') ^ (-(1 : ℝ) / 2) := by positivity
  have hq0 : 0 ≤ (2 * (b0 * sy D ^ 2) + Qc D S') ^ (-(nuPost n)) := by positivity
  have hq00 : 0 ≤ (2 * (b0 * sy D ^ 2) + Qc D S) ^ (-(nuPost n)) := by
    have h1 := b0_pos
    have h3 := QS_nonneg hn D S
    have hs2 : 0 < sy D ^ 2 := by positivity
    have h4 : 0 ≤ Qc D S := by unfold Qc; positivity
    positivity
  unfold ell
  calc modelPrior D S * (DS D S) ^ (-(1 : ℝ) / 2) * (2 * (b0 * sy D ^ 2) + Qc D S) ^ (-(nuPost n))
      ≤ ((2 * (p : ℝ)) ^ r * modelPrior D S') * ((((n : ℝ) + 1) ^ ((r : ℝ) / 2)) * (DS D S') ^ (-(1 : ℝ) / 2))
          * (2 * (b0 * sy D ^ 2) + Qc D S') ^ (-(nuPost n)) := by
        refine mul_le_mul (mul_le_mul hπ hc2 (by positivity) (by positivity)) hq3 hq00 (by positivity)
    _ = _ := by ring


/-- `Vsum` as a single sum over the union of the layers. -/
theorem Vsum_eq (D : Data n p) (S0 : Finset (Fin p)) (j1 m : ℕ) :
    Vsum D S0 j1 m =
      (∑ J ∈ (Finset.Ioc j1 (min m (p - S0.card))).biUnion (fun j => (S0ᶜ).powersetCard j),
        ell D (S0 ∪ J)) / ell D S0 := by
  classical
  unfold Vsum
  rw [Finset.sum_biUnion, Finset.sum_div]
  · refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.sum_div]
  · intro j _ j' _ hjj
    refine Finset.disjoint_left.2 fun J hJ hJ' => hjj ?_
    rw [Finset.mem_powersetCard] at hJ hJ'
    rw [← hJ.2, ← hJ'.2]

/-- **X.md §3 Step 4** (deterministic, every data set with `S₀ ∈ Ω`): the posterior mass of
`{d_t < |S| ≤ m}` is at most `A_n V` (union device through `S ∪ S₀`; `lem:prior`(b), Cauchy interlacing
`D_{S′}/D_S ≤ (n+1)^{|S′|−|S|}` [`lem:spec`(e)], `Q_{S′} ≤ Q_S` [`lem:spec`(d)]; `π(S) ≤ ℓ(S)/ℓ(S₀)`).
Here `j₁ = ⌈32t/log n⌉`, `d_t = s₀ + j₁`. -/
theorem mid_det (hn : 3 ≤ n) (D : Data n p) (hsy : 0 < sy D) (hp : 2 ≤ p)
    (hD : ∀ j, ¬ IsConstVec (xcol D j)) {S0 : Finset (Fin p)} (hS0 : S0 ∈ Omega D) (j1 m : ℕ)
    (hm : m ≤ capK n p) :
    postProb D (fun S _ _ => S0.card + j1 < S.card ∧ S.card ≤ m) ≤ An n p S0.card * Vsum D S0 j1 m := by
  classical
  have hn1 : 1 ≤ n := by omega
  have hret : retained D = Finset.univ := by
    unfold retained; exact Finset.filter_true_of_mem fun j _ => hD j
  have hpret : pret D = p := by unfold pret; rw [hret]; simp
  rw [post_model_eq hn D hsy]
  have hell0 : 0 < ell D S0 := by
    have h1 := modelPrior_pos_of_mem hS0
    have h2 := b0_pos
    have h3 := QS_nonneg hn1 D S0
    have hs2 : 0 < sy D ^ 2 := by positivity
    have h4 : 0 ≤ Qc D S0 := by unfold Qc; positivity
    have h5 := DS_pos D S0
    have h6 : 0 < 2 * (b0 * sy D ^ 2) + Qc D S0 := by positivity
    unfold ell; positivity
  have hnn : ∀ S, 0 ≤ ell D S := fun S => ell_nonneg hn1 D hsy S
  set F := (Omega D).filter (fun S => S0.card + j1 < S.card ∧ S.card ≤ m) with hF
  have hden : ell D S0 ≤ ∑ S ∈ Omega D, ell D S :=
    Finset.single_le_sum (f := ell D) (fun S _ => hnn S) hS0
  have hnum : 0 ≤ ∑ S ∈ F, ell D S := Finset.sum_nonneg fun S _ => hnn S
  set s0 := S0.card with hs0
  set K : ℝ := (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) with hK
  have hK0 : 0 ≤ K := by positivity
  set T' := (Finset.Ioc j1 (min m (p - s0))).biUnion (fun j => (S0ᶜ).powersetCard j) with hT'
  -- Step A
  have hA : ∀ S ∈ F, ell D S ≤ K * ell D (S0 ∪ (S \ S0)) := by
    intro S hS
    have hsub : S ⊆ S ∪ S0 := Finset.subset_union_left
    have h1 := ell_le_of_subset hn1 D hsy hpret hsub
    have hu : S ∪ S0 = S0 ∪ (S \ S0) := by
      rw [Finset.union_sdiff_self_eq_union, Finset.union_comm]
    have hr : (S ∪ S0).card - S.card ≤ s0 := by
      have := Finset.card_union_le S S0
      omega
    have h2 : (2 * (p : ℝ)) ^ ((S ∪ S0).card - S.card) ≤ (2 * (p : ℝ)) ^ s0 :=
      pow_le_pow_right₀ (by have : (2 : ℝ) ≤ p := by exact_mod_cast hp
                            linarith) hr
    have h3 : ((n : ℝ) + 1) ^ ((((S ∪ S0).card - S.card : ℕ) : ℝ) / 2) ≤ ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) :=
      Real.rpow_le_rpow_of_exponent_le (by have : (0 : ℝ) ≤ n := by positivity
                                           linarith)
        (by have : (((S ∪ S0).card - S.card : ℕ) : ℝ) ≤ s0 := by exact_mod_cast hr
            linarith)
    rw [show ell D (S ∪ S0) = ell D (S0 ∪ (S \ S0)) by rw [hu]] at h1
    refine h1.trans ?_
    have h4 := hnn (S0 ∪ (S \ S0))
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul h2 h3 (by positivity) (by positivity)) h4
  -- Step C: fibre count
  have hmaps : ∀ S ∈ F, S \ S0 ∈ T' := by
    intro S hS
    rw [hF, Finset.mem_filter] at hS
    obtain ⟨hSO, hlo, hhi⟩ := hS
    rw [hT', Finset.mem_biUnion]
    refine ⟨(S \ S0).card, ?_, ?_⟩
    · rw [Finset.mem_Ioc]
      have h1 : S.card - s0 ≤ (S \ S0).card := Finset.le_card_sdiff S0 S
      have h2 : (S \ S0).card ≤ S.card := Finset.card_le_card Finset.sdiff_subset
      have h3 : (S \ S0).card ≤ (S0ᶜ).card := Finset.card_le_card (by
        intro x hx
        rw [Finset.mem_sdiff] at hx
        exact Finset.mem_compl.2 hx.2)
      have h4 : (S0ᶜ).card = p - s0 := by rw [Finset.card_compl, Fintype.card_fin]
      refine ⟨by omega, ?_⟩
      rw [le_min_iff]
      exact ⟨by omega, by omega⟩
    · rw [Finset.mem_powersetCard]
      exact ⟨fun x hx => Finset.mem_compl.2 (Finset.mem_sdiff.1 hx).2, rfl⟩
  have hfib : ∀ J ∈ T', (∑ S ∈ F.filter (fun S => S \ S0 = J), ell D (S0 ∪ (S \ S0)))
      ≤ 2 ^ s0 * ell D (S0 ∪ J) := by
    intro J _
    have hcard : (F.filter (fun S => S \ S0 = J)).card ≤ 2 ^ s0 := by
      have : (F.filter (fun S => S \ S0 = J)).card ≤ (S0.powerset).card := by
        refine Finset.card_le_card_of_injOn (fun S => S ∩ S0) ?_ ?_
        · intro S _
          exact Finset.mem_coe.2 (Finset.mem_powerset.2 Finset.inter_subset_right)
        · intro S hS S' hS' hSS'
          rw [Finset.coe_filter, Set.mem_ofPred_eq] at hS hS'
          have e1 := hS.2
          have e2 := hS'.2
          ext x
          by_cases hx : x ∈ S0
          · have := congrArg (fun A => x ∈ A) hSS'
            simp only [Finset.mem_inter, hx, and_true] at this
            exact Iff.of_eq this
          · have h1 : x ∈ S ↔ x ∈ S \ S0 := by simp [hx]
            have h2 : x ∈ S' ↔ x ∈ S' \ S0 := by simp [hx]
            rw [h1, h2, e1, e2]
      simpa using this
    have hg : 0 ≤ ell D (S0 ∪ J) := hnn _
    calc (∑ S ∈ F.filter (fun S => S \ S0 = J), ell D (S0 ∪ (S \ S0)))
         = ∑ S ∈ F.filter (fun S => S \ S0 = J), ell D (S0 ∪ J) := by
           refine Finset.sum_congr rfl fun S hS => ?_
           rw [Finset.mem_filter] at hS; rw [hS.2]
       _ = (F.filter (fun S => S \ S0 = J)).card * ell D (S0 ∪ J) := by
           rw [Finset.sum_const, nsmul_eq_mul]
       _ ≤ 2 ^ s0 * ell D (S0 ∪ J) := by
           refine mul_le_mul_of_nonneg_right ?_ hg
           exact_mod_cast hcard
  have hC : ∑ S ∈ F, ell D (S0 ∪ (S \ S0)) ≤ 2 ^ s0 * ∑ J ∈ T', ell D (S0 ∪ J) := by
    rw [← Finset.sum_fiberwise_of_maps_to (g := fun S => S \ S0) (t := T') hmaps,
      Finset.mul_sum]
    exact Finset.sum_le_sum hfib
  have hB : ∑ S ∈ F, ell D S ≤ K * (2 ^ s0 * ∑ J ∈ T', ell D (S0 ∪ J)) := by
    calc ∑ S ∈ F, ell D S ≤ ∑ S ∈ F, K * ell D (S0 ∪ (S \ S0)) := Finset.sum_le_sum hA
      _ = K * ∑ S ∈ F, ell D (S0 ∪ (S \ S0)) := by rw [Finset.mul_sum]
      _ ≤ _ := mul_le_mul_of_nonneg_left hC hK0
  have hVs := Vsum_eq D S0 j1 m
  have hT0 : 0 ≤ ∑ J ∈ T', ell D (S0 ∪ J) := Finset.sum_nonneg fun J _ => hnn _
  have hV0 : 0 ≤ Vsum D S0 j1 m := by rw [hVs]; exact div_nonneg hT0 hell0.le
  have hAn : An n p s0 = 1 + 2 ^ s0 * K := by
    unfold An; rw [hK]; ring
  have key : (∑ S ∈ F, ell D S) / ∑ S ∈ Omega D, ell D S ≤ An n p s0 * Vsum D S0 j1 m := by
    calc (∑ S ∈ F, ell D S) / ∑ S ∈ Omega D, ell D S
        ≤ (∑ S ∈ F, ell D S) / ell D S0 := div_le_div_of_nonneg_left hnum hell0 hden
      _ ≤ (K * (2 ^ s0 * ∑ J ∈ T', ell D (S0 ∪ J))) / ell D S0 :=
          div_le_div_of_nonneg_right hB hell0.le
      _ = (2 ^ s0 * K) * Vsum D S0 j1 m := by
          rw [hVs]; field_simp; rfl
      _ ≤ An n p s0 * Vsum D S0 j1 m := by
          rw [hAn]
          exact mul_le_mul_of_nonneg_right (by linarith) hV0

  convert key using 3
  ext S; simp [hF]

theorem dot2_add_le {ι : Type*} [Fintype ι] [DecidableEq ι] (a b : ι → ℝ) :
    (a + b) ⬝ᵥ (a + b) ≤ 2 * (a ⬝ᵥ a) + 2 * (b ⬝ᵥ b) := by
  have h := dot_self_nonneg'' (a - b)
  simp only [sub_dotProduct, dotProduct_sub] at h
  simp only [add_dotProduct, dotProduct_add]
  have hc : b ⬝ᵥ a = a ⬝ᵥ b := dotProduct_comm b a
  linarith

theorem dot2_add_ge {ι : Type*} [Fintype ι] [DecidableEq ι] (a b : ι → ℝ) :
    (b ⬝ᵥ b) / 2 - a ⬝ᵥ a ≤ (a + b) ⬝ᵥ (a + b) := by
  have h := dot_self_nonneg'' (a + (1 / 2 : ℝ) • b)
  simp only [add_dotProduct, dotProduct_add, smul_dotProduct, dotProduct_smul, smul_eq_mul] at h
  simp only [add_dotProduct, dotProduct_add]
  have hc : b ⬝ᵥ a = a ⬝ᵥ b := dotProduct_comm b a
  nlinarith

/-- **Lemma V(a)(i)** (X.md §1): for `S₀ ⊆ S` (column subset `A₀ = A₁.submatrix id e`) and `Y = A₀θ + E`,
`Q_{S₀}(Y) − Q_S(Y) ≤ (Q^{(2)}_{S₀}(E) − Q^{(1/2)}_S(E)) + 3ρ′`, `ρ′ = (‖A₀θ‖² + ‖θ‖²)/n`. -/
theorem lemV_upper (hn : 1 ≤ n) {κ0 κ1 : Type*} [Fintype κ0] [Fintype κ1] [DecidableEq κ0]
    [DecidableEq κ1] (e : κ0 → κ1) (he : Function.Injective e) (A1 : Matrix (Fin n) κ1 ℝ)
    (θ : κ0 → ℝ) (E : Fin n → ℝ) :
    QcScore n 1 (A1.submatrix id e) (A1.submatrix id e *ᵥ θ + E)
        - QcScore n 1 A1 (A1.submatrix id e *ᵥ θ + E)
      ≤ (QcScore n 2 (A1.submatrix id e) E - QcScore n (1 / 2) A1 E)
        + 3 * (((A1.submatrix id e *ᵥ θ) ⬝ᵥ (A1.submatrix id e *ᵥ θ) + θ ⬝ᵥ θ) / n) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  obtain ⟨x, hxd⟩ : ∃ x : ℝ, x = 1 / (n : ℝ) := ⟨_, rfl⟩
  have hx : 0 ≤ x := by rw [hxd]; positivity
  have c1 : (1 : ℝ) / n = x := hxd.symm
  have c2 : (2 : ℝ) / n = 2 * x := by rw [hxd]; ring
  have c3 : (1 / 2 : ℝ) / n = x / 2 := by rw [hxd]; ring
  set A0 := A1.submatrix id e with hA0
  set Y := A0 *ᵥ θ + E with hY
  have hρ' : ((A0 *ᵥ θ) ⬝ᵥ (A0 *ᵥ θ) + θ ⬝ᵥ θ) / n = x * ((A0 *ᵥ θ) ⬝ᵥ (A0 *ᵥ θ) + θ ⬝ᵥ θ) := by
    rw [hxd]; ring
  rw [hρ']
  -- (a)
  have ha : QcScore n 1 A0 Y ≤ QcScore n 2 A0 E + 2 * (x * ((A0 *ᵥ θ) ⬝ᵥ (A0 *ᵥ θ) + θ ⬝ᵥ θ)) := by
    set φ := McMin n 2 A0 E with hφ
    have h2 : QcScore n 2 A0 E = Jc n 2 A0 E φ := QcScore_eq_Jc_min hn (by norm_num) A0 E
    have h1 : QcScore n 1 A0 Y ≤ Jc n 1 A0 Y (θ + φ) := QcScore_le_Jc hn one_pos A0 Y _
    rw [Jc_eq, c2] at h2
    rw [Jc_eq, c1] at h1
    have e1 : Y - A0 *ᵥ (θ + φ) = E - A0 *ᵥ φ := by
      rw [hY, Matrix.mulVec_add]; abel
    rw [e1, Matrix.mulVec_add] at h1
    have b1 := dot2_add_le (A0 *ᵥ θ) (A0 *ᵥ φ)
    have b2 := dot2_add_le θ φ
    have d1 := mul_le_mul_of_nonneg_left b1 hx
    have d2 := mul_le_mul_of_nonneg_left b2 hx
    nlinarith [d1, d2]
  -- (b)
  have hb : QcScore n (1 / 2) A1 E - x * ((A0 *ᵥ θ) ⬝ᵥ (A0 *ᵥ θ) + θ ⬝ᵥ θ) ≤ QcScore n 1 A1 Y := by
    set φs := McMin n 1 A1 Y with hφs
    set θ1 := padVec e θ with hθ1
    set φ' := φs - θ1 with hφ'
    have h1 : QcScore n 1 A1 Y = Jc n 1 A1 Y φs := QcScore_eq_Jc_min hn one_pos A1 Y
    have h2 : QcScore n (1 / 2) A1 E ≤ Jc n (1 / 2) A1 E φ' :=
      QcScore_le_Jc hn (by norm_num) A1 E φ'
    rw [Jc_eq, c1] at h1
    rw [Jc_eq, c3] at h2
    have hA1θ : A1 *ᵥ θ1 = A0 *ᵥ θ := pad_mulVec he A1 θ
    have hθθ : θ1 ⬝ᵥ θ1 = θ ⬝ᵥ θ := pad_dot he θ
    have hφs' : φs = φ' + θ1 := by rw [hφ']; abel
    have e1 : Y - A1 *ᵥ φs = E - A1 *ᵥ φ' := by
      rw [hφs', Matrix.mulVec_add, hA1θ, hY]; abel
    have e2 : A1 *ᵥ φs = A1 *ᵥ φ' + A0 *ᵥ θ := by rw [hφs', Matrix.mulVec_add, hA1θ]
    rw [e1, e2] at h1
    have b1 := dot2_add_ge (A0 *ᵥ θ) (A1 *ᵥ φ')
    have b2 := dot2_add_ge θ1 φ'
    have b1' : (A1 *ᵥ φ' + A0 *ᵥ θ) ⬝ᵥ (A1 *ᵥ φ' + A0 *ᵥ θ)
        ≥ (A1 *ᵥ φ' ⬝ᵥ A1 *ᵥ φ') / 2 - A0 *ᵥ θ ⬝ᵥ A0 *ᵥ θ := by
      rw [add_comm (A1 *ᵥ φ')]; exact b1
    have b2' : φs ⬝ᵥ φs ≥ (φ' ⬝ᵥ φ') / 2 - θ ⬝ᵥ θ := by
      rw [hφs', add_comm φ', ← hθθ]; exact b2
    have d1 := mul_le_mul_of_nonneg_left b1' hx
    have d2 := mul_le_mul_of_nonneg_left b2' hx
    nlinarith [d1, d2]
  linarith


/-! ### The matrix `D′ = M_S^{(1/2)} − M_{S₀}^{(2)}` (Lemma V(a)(ii)) -/

/-- `D′_J` of X.md §1, for the column subsets `S₀ ⊆ S` of a design `A`. -/
def Dp (n : ℕ) (A : Matrix (Fin n) (Fin p) ℝ) (S0 S : Finset (Fin p)) : Matrix (Fin n) (Fin n) ℝ :=
  McSmooth n (1 / 2) (colSub A S) - McSmooth n 2 (colSub A S0)

theorem Dp_symm (hn : 1 ≤ n) (A : Matrix (Fin n) (Fin p) ℝ) (S0 S : Finset (Fin p)) :
    (Dp n A S0 S)ᵀ = Dp n A S0 S := by
  unfold Dp
  rw [transpose_sub, McSmooth_symm hn (by norm_num), McSmooth_symm hn (by norm_num)]

theorem dot_Dp (A : Matrix (Fin n) (Fin p) ℝ) (S0 S : Finset (Fin p)) (y : Fin n → ℝ) :
    y ⬝ᵥ Dp n A S0 S *ᵥ y = QcScore n 2 (colSub A S0) y - QcScore n (1 / 2) (colSub A S) y := by
  unfold Dp
  rw [Matrix.sub_mulVec, dotProduct_sub, dot_McSmooth, dot_McSmooth]; ring

theorem Dp_psd (hn : 1 ≤ n) (A : Matrix (Fin n) (Fin p) ℝ) {S0 S : Finset (Fin p)} (h : S0 ⊆ S) :
    (Dp n A S0 S).PosSemidef := by
  refine Matrix.PosSemidef.of_dotProduct_mulVec_nonneg
    (Matrix.isHermitian_iff_isSymm.mpr (Dp_symm hn A S0 S)) fun y => ?_
  simp only [star_trivial]
  rw [dot_Dp]
  have h1 := QcScore_mono_c hn (c₁ := 1 / 2) (c₂ := 2) (by norm_num) (by norm_num) (colSub A S) y
  have h2 := QcScore_antitone_cols hn (c := 2) (by norm_num) A h y
  linarith

theorem proj_sub_Dp_psd (hn : 1 ≤ n) (A : Matrix (Fin n) (Fin p) ℝ) {S0 S : Finset (Fin p)}
    (h : S0 ⊆ S) : (colProj (colSub A S) - Dp n A S0 S).PosSemidef := by
  have h1 := McSmooth_le_proj hn (c := 1 / 2) (by norm_num) (colSub A S)
  have h2 := McSmooth_posSemidef hn (c := 2) (by norm_num) (colSub A S0)
  have : colProj (colSub A S) - Dp n A S0 S
      = (colProj (colSub A S) - McSmooth n (1 / 2) (colSub A S)) + McSmooth n 2 (colSub A S0) := by
    unfold Dp; abel
  rw [this]
  exact h1.add h2

/-- **(F4) with the rank bound** (X.md §3 Step 2): `E exp(l zᵀD′z/2) ≤ (1−l)^{−|S|/2}`, `0 ≤ l < 1`. -/
theorem lintegral_exp_Dp (hn : 1 ≤ n) (A : Matrix (Fin n) (Fin p) ℝ) {S0 S : Finset (Fin p)}
    (h : S0 ⊆ S) {l : ℝ} (hl0 : 0 ≤ l) (hl1 : l < 1) :
    ∫⁻ z, ENNReal.ofReal (Real.exp (l * (z ⬝ᵥ Dp n A S0 S *ᵥ z) / 2)) ∂(stdGaussPi n)
      ≤ ENNReal.ofReal ((1 - l) ^ (-(S.card : ℝ) / 2)) := by
  obtain ⟨r, htr, hr⟩ := colProj_colSub_trace A S
  refine (lintegral_exp_le_proj (colProj_isHermitian _) (colProj_idem _) htr
    (Dp_psd hn A h) (proj_sub_Dp_psd hn A h) hl0 hl1).trans ?_
  apply ENNReal.ofReal_le_ofReal
  have h1 : (0 : ℝ) < 1 - l := by linarith
  have h2 : 1 - l ≤ 1 := by linarith
  refine Real.rpow_le_rpow_of_exponent_ge h1 h2 ?_
  have : (r : ℝ) ≤ S.card := by exact_mod_cast hr
  linarith

/-- `M^{(c)} 1 = 0` for centred columns. -/
theorem McSmooth_one_vec {κ : Type*} [Fintype κ] [DecidableEq κ] (n : ℕ) (c : ℝ) (A : Matrix (Fin n) κ ℝ)
    (hA : ∀ j, ∑ i, A i j = 0) : McSmooth n c A *ᵥ (fun _ => (1 : ℝ)) = 0 := by
  have h : Aᵀ *ᵥ (fun _ => (1 : ℝ)) = 0 := by
    funext j; simp [Matrix.mulVec, dotProduct, hA j]
  unfold McSmooth
  rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, h]; simp

theorem quad_eC_Mc {κ : Type*} [Fintype κ] [DecidableEq κ] (hn : 1 ≤ n) (c : ℝ) (hc : 0 < c)
    (A : Matrix (Fin n) κ ℝ) (hA : ∀ j, ∑ i, A i j = 0) (ε : Fin n → ℝ) :
    eC ε ⬝ᵥ McSmooth n c A *ᵥ eC ε = ε ⬝ᵥ McSmooth n c A *ᵥ ε := by
  have h1 := McSmooth_one_vec n c A hA
  set M := McSmooth n c A with hM
  have hsym : Mᵀ = M := McSmooth_symm hn hc A
  have e : eC ε = ε - ((∑ k, ε k) / n) • (fun _ => (1 : ℝ)) := by
    funext i; simp [eC]
  have h2 : M *ᵥ eC ε = M *ᵥ ε := by
    rw [e, Matrix.mulVec_sub, Matrix.mulVec_smul, h1]; simp
  have h3 : (fun _ => (1 : ℝ)) ⬝ᵥ M *ᵥ ε = 0 := by
    rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hsym, h1]; simp
  rw [h2, e, sub_dotProduct, smul_dotProduct, h3]; simp


/-- `ρ′ ≤ B = M + M′`. -/
theorem rho_le {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ} (h : Setting P n p X β t) :
    (((Aof (DX X) (suppF β) *ᵥ (fun j : suppF β => thetaVec (DX X) β j)) ⬝ᵥ
        (Aof (DX X) (suppF β) *ᵥ (fun j : suppF β => thetaVec (DX X) β j)))
      + (fun j : suppF β => thetaVec (DX X) β j) ⬝ᵥ (fun j : suppF β => thetaVec (DX X) β j)) / n
      ≤ P.B := by
  have hn9 := h.nine_le
  have hn' : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hmem := muVec_eq_theta (by omega : 2 ≤ n) (X := X) (β := β) h.nonconst
  set θ : suppF β → ℝ := fun j => thetaVec (DX X) β j with hθ
  rw [← hmem]
  have h1 : (muVec (DX X) β) ⬝ᵥ (muVec (DX X) β) = ∑ i, muVec (DX X) β i ^ 2 := by
    simp [dotProduct, pow_two]
  have h2 : θ ⬝ᵥ θ ≤ ∑ j, thetaVec (DX X) β j ^ 2 := by
    have : θ ⬝ᵥ θ = ∑ j : suppF β, thetaVec (DX X) β j ^ 2 := by
      simp [dotProduct, pow_two, hθ]
    rw [this, Finset.sum_coe_sort (suppF β) (fun j => thetaVec (DX X) β j ^ 2)]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun j _ _ => sq_nonneg _)
  have hmu := h.mu_le
  have hth := h.theta_le
  rw [div_le_iff₀ hn', h1]
  unfold Par.B
  nlinarith

/-- `ℓ(S)/ℓ(S₀)` in product form. -/
theorem ell_ratio_eq {D : Data n p} {S S0 : Finset (Fin p)} (h0 : 0 < modelPrior D S0)
    (hd : 0 < DS D S) (hd0 : 0 < DS D S0) (hu : 0 < 2 * (b0 * sy D ^ 2) + Qc D S)
    (hu0 : 0 < 2 * (b0 * sy D ^ 2) + Qc D S0) :
    ell D S / ell D S0 = (modelPrior D S / modelPrior D S0) * Real.sqrt (DS D S0 / DS D S) *
      ((2 * (b0 * sy D ^ 2) + Qc D S0) / (2 * (b0 * sy D ^ 2) + Qc D S)) ^ (nuPost n) := by
  unfold ell
  set a := modelPrior D S
  set a0 := modelPrior D S0
  set d := DS D S
  set d0 := DS D S0
  set u := 2 * (b0 * sy D ^ 2) + Qc D S
  set u0 := 2 * (b0 * sy D ^ 2) + Qc D S0
  have e1 : d ^ (-(1 : ℝ) / 2) = (d ^ (1 / 2 : ℝ))⁻¹ := by
    rw [show (-(1 : ℝ) / 2) = -(1 / 2) by ring, Real.rpow_neg hd.le]
  have e2 : d0 ^ (-(1 : ℝ) / 2) = (d0 ^ (1 / 2 : ℝ))⁻¹ := by
    rw [show (-(1 : ℝ) / 2) = -(1 / 2) by ring, Real.rpow_neg hd0.le]
  have e3 : u ^ (-(nuPost n)) = (u ^ (nuPost n))⁻¹ := Real.rpow_neg hu.le _
  have e4 : u0 ^ (-(nuPost n)) = (u0 ^ (nuPost n))⁻¹ := Real.rpow_neg hu0.le _
  rw [Real.sqrt_eq_rpow, Real.div_rpow hd0.le hd.le, Real.div_rpow hu0.le hu.le, e1, e2, e3, e4]
  have p1 : 0 < d ^ (1 / 2 : ℝ) := Real.rpow_pos_of_pos hd _
  have p2 : 0 < d0 ^ (1 / 2 : ℝ) := Real.rpow_pos_of_pos hd0 _
  have p3 : 0 < u ^ (nuPost n) := Real.rpow_pos_of_pos hu _
  have p4 : 0 < u0 ^ (nuPost n) := Real.rpow_pos_of_pos hu0 _
  field_simp


/-- **Step 1 (pointwise, on `𝓔_t`)** of X.md §3: `BF_J ≤ [w(s₀+j)/w(s₀)] (D_{S₀}/D_{S_J})^{1/2}
exp{((1+ε₃)/2)(εᵀD′_Jε + 3B)}`. -/
theorem BF_pointwise {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hE : NoiseEv P n p X β t ε)
    {J : Finset (Fin p)} (hJd : Disjoint J (suppF β)) (hJ1 : 1 ≤ J.card)
    (hJm : J.card ≤ min (mn n p β t) (p - supSize β)) :
    ell (noiseData X β ε) (suppF β ∪ J) / ell (noiseData X β ε) (suppF β)
      ≤ (wPrior p (suppF β ∪ J).card / wPrior p (suppF β).card) *
        Real.sqrt (Dfac n (colSub (Xmat (DX X)) (suppF β)) /
          Dfac n (colSub (Xmat (DX X)) (suppF β ∪ J))) *
        Real.exp ((1 + eps3 P n t) / 2 *
          (ε ⬝ᵥ Dp n (Xmat (DX X)) (suppF β) (suppF β ∪ J) *ᵥ ε + 3 * P.B)) := by
  have hn9 := h.nine_le
  have hn1 : 1 ≤ n := by omega
  have hn2 : 2 ≤ n := by omega
  set D := noiseData X β ε with hD
  set S0 := suppF β with hS0
  set S := S0 ∪ J with hS
  have hSS' : S0 ⊆ S := Finset.subset_union_left
  have hcons := noise_consequences h hE
  obtain ⟨hQpos0, hνQ0⟩ := hcons.E3 J hJd hJ1 hJm
  obtain ⟨hsy10, hsy20⟩ := hcons.E2
  have hQpos : 0 < Qc D S := hQpos0
  have hνQ : nuPost n / Qc D S ≤ (1 + eps3 P n t) / 2 := hνQ0
  have hsy1 : 1 / 2 ≤ sy D ^ 2 := hsy10
  have hb0 := b0_pos
  have ha : 0 < 2 * (b0 * sy D ^ 2) := by
    have : 0 < sy D ^ 2 := by linarith
    positivity
  have hQ0S : Qc D S ≤ Qc D S0 := by
    rw [Qc_eq_Qscore hn1, Qc_eq_Qscore hn1]
    exact Qscore_antitone_cols hn1 (Xmat (DX X)) hSS' (ycen D)
  have hQ0 : 0 < Qc D S0 := lt_of_lt_of_le hQpos hQ0S
  have hπ0 : 0 < modelPrior D S0 := modelPrior_pos_of_mem (h.suppF_mem_Omega ε)
  have hdS : 0 < DS D S := DS_pos D S
  have hdS0 : 0 < DS D S0 := DS_pos D S0
  rw [ell_ratio_eq hπ0 hdS hdS0 (by linarith) (by linarith)]
  -- the prior ratio
  have hπ : modelPrior D S / modelPrior D S0 = wPrior p S.card / wPrior p S0.card := by
    unfold modelPrior
    rw [h.pret_eq ε, varpi_eq, varpi_eq]
    exact div_div_div_cancel_right₀ (WK_pos n p).ne' _ _
  rw [hπ]
  show _ ≤ _ * Real.sqrt (DS D S0 / DS D S) * _
  refine mul_le_mul_of_nonneg_left ?_
    (mul_nonneg (div_nonneg (wPrior_nonneg _ _) (wPrior_nonneg _ _)) (Real.sqrt_nonneg _))
  set a := 2 * (b0 * sy D ^ 2) with ha_def
  -- (a + Q0)/(a + QS) ≤ Q0/QS
  have hr1 : (a + Qc D S0) / (a + Qc D S) ≤ Qc D S0 / Qc D S := by
    rw [div_le_div_iff₀ (by linarith) hQpos]
    nlinarith
  have hδ : 0 ≤ Qc D S0 - Qc D S := by linarith
  have hr2 : Qc D S0 / Qc D S ≤ Real.exp ((Qc D S0 - Qc D S) / Qc D S) := by
    have := Real.add_one_le_exp ((Qc D S0 - Qc D S) / Qc D S)
    have e : Qc D S0 / Qc D S = (Qc D S0 - Qc D S) / Qc D S + 1 := by field_simp; ring
    linarith
  have hν := nuPost_pos n
  have hpos1 : 0 ≤ (a + Qc D S0) / (a + Qc D S) := by
    apply div_nonneg <;> linarith
  have hr3 : ((a + Qc D S0) / (a + Qc D S)) ^ (nuPost n) ≤ Real.exp ((Qc D S0 - Qc D S) / Qc D S * nuPost n) := by
    calc ((a + Qc D S0) / (a + Qc D S)) ^ (nuPost n) ≤ (Real.exp ((Qc D S0 - Qc D S) / Qc D S)) ^ (nuPost n) :=
          Real.rpow_le_rpow hpos1 (hr1.trans hr2) hν.le
      _ = Real.exp ((Qc D S0 - Qc D S) / Qc D S * nuPost n) := (Real.exp_mul _ _).symm
  refine hr3.trans (Real.exp_le_exp.mpr ?_)
  -- the exponent
  have hε3 : 0 ≤ (1 + eps3 P n t) / 2 := by
    have : 0 < nuPost n / Qc D S := div_pos hν hQpos
    linarith
  -- Lemma V(a)(i)
  have hY : ycen D = Aof (DX X) S0 *ᵥ (fun j : S0 => thetaVec (DX X) β j) + eC ε := by
    rw [hD, ycen_noise, ← muVec_eq_theta hn2 h.nonconst]
    funext i; simp
  have hV := lemV_upper hn1 (inclSub hSS') (inclSub_injective hSS') (colSub (Xmat (DX X)) S)
    (fun j : S0 => thetaVec (DX X) β j) (eC ε)
  rw [← colSub_eq_submatrix (Xmat (DX X)) hSS'] at hV
  have hAS0 : colSub (Xmat (DX X)) S0 = Aof (DX X) S0 := rfl
  have hAS : colSub (Xmat (DX X)) S = Aof (DX X) S := rfl
  rw [hAS0, hAS, ← hY] at hV
  have hQ0e : Qc D S0 = QcScore n 1 (Aof (DX X) S0) (ycen D) := by
    rw [Qc_eq_Qscore hn1, Qscore_eq_QcScore_one hn1]; rfl
  have hQSe : Qc D S = QcScore n 1 (Aof (DX X) S) (ycen D) := by
    rw [Qc_eq_Qscore hn1, Qscore_eq_QcScore_one hn1]; rfl
  have hρ := rho_le h
  have hDp : eC ε ⬝ᵥ Dp n (Xmat (DX X)) S0 S *ᵥ eC ε = ε ⬝ᵥ Dp n (Xmat (DX X)) S0 S *ᵥ ε := by
    have hcS : ∀ j, ∑ i, colSub (Xmat (DX X)) S i j = 0 := fun j => Aof_col_sum hn1 X S j
    have hcS0 : ∀ j, ∑ i, colSub (Xmat (DX X)) S0 i j = 0 := fun j => Aof_col_sum hn1 X S0 j
    unfold Dp
    rw [Matrix.sub_mulVec, dotProduct_sub, Matrix.sub_mulVec, dotProduct_sub,
      quad_eC_Mc hn1 _ (by norm_num) _ hcS ε,
      quad_eC_Mc hn1 _ (by norm_num) _ hcS0 ε]
  have hdp := dot_Dp (Xmat (DX X)) S0 S (eC ε)
  rw [hAS0, hAS] at hdp
  have hδle : Qc D S0 - Qc D S ≤ ε ⬝ᵥ Dp n (Xmat (DX X)) S0 S *ᵥ ε + 3 * P.B := by
    rw [hQ0e, hQSe]
    have h3 : 3 * ((((Aof (DX X) S0 *ᵥ (fun j : S0 => thetaVec (DX X) β j)) ⬝ᵥ
        (Aof (DX X) S0 *ᵥ (fun j : S0 => thetaVec (DX X) β j)))
      + (fun j : S0 => thetaVec (DX X) β j) ⬝ᵥ (fun j : S0 => thetaVec (DX X) β j)) / n) ≤ 3 * P.B :=
      by linarith
    linarith
  calc (Qc D S0 - Qc D S) / Qc D S * nuPost n = (nuPost n / Qc D S) * (Qc D S0 - Qc D S) := by ring
    _ ≤ ((1 + eps3 P n t) / 2) * (Qc D S0 - Qc D S) := mul_le_mul_of_nonneg_right hνQ hδ
    _ ≤ _ := mul_le_mul_of_nonneg_left hδle hε3

theorem real_rpow_add_le {a b l : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hl0 : 0 ≤ l) (hl1 : l ≤ 1) :
    (a + b) ^ l ≤ a ^ l + b ^ l := by
  lift a to NNReal using ha
  lift b to NNReal using hb
  exact_mod_cast NNReal.rpow_add_le_add_rpow a b hl0 hl1

/-- `(Σ aᵢ)^l ≤ Σ aᵢ^l` for `aᵢ ≥ 0`, `0 ≤ l ≤ 1`. -/
theorem rpow_sum_le_sum_rpow' {ι : Type*} (s : Finset ι) (f : ι → ℝ) (hf : ∀ i ∈ s, 0 ≤ f i)
    {l : ℝ} (hl0 : 0 < l) (hl1 : l ≤ 1) : (∑ i ∈ s, f i) ^ l ≤ ∑ i ∈ s, f i ^ l := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty]
    rw [Real.zero_rpow hl0.ne']
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha]
    have h1 : 0 ≤ f a := hf a (Finset.mem_insert_self _ _)
    have h2 : ∀ i ∈ s, 0 ≤ f i := fun i hi => hf i (Finset.mem_insert_of_mem hi)
    have h3 : 0 ≤ ∑ i ∈ s, f i := Finset.sum_nonneg h2
    refine (real_rpow_add_le h1 h3 hl0.le hl1).trans ?_
    have := ih h2
    linarith

/-- Power-mean (Jensen for `x ↦ x^l`, `0 < l ≤ 1`): if the mean of `f` is `≤ m` then
`Σ f^l ≤ N m^l`. -/
theorem sum_rpow_le_card_mul {ι : Type*} (s : Finset ι) (f : ι → ℝ) (hf : ∀ i ∈ s, 0 ≤ f i)
    {l : ℝ} (hl0 : 0 < l) (hl1 : l ≤ 1) (hne : s.Nonempty) {m : ℝ} (hm : 0 ≤ m)
    (hmean : (1 / (s.card : ℝ)) * ∑ i ∈ s, f i ≤ m) :
    ∑ i ∈ s, f i ^ l ≤ s.card * m ^ l := by
  have hN : (0 : ℝ) < s.card := by exact_mod_cast hne.card_pos
  have hw : ∀ i ∈ s, 0 ≤ (fun _ : ι => 1 / (s.card : ℝ)) i := fun i _ => by positivity
  have hw1 : ∑ i ∈ s, (fun _ : ι => 1 / (s.card : ℝ)) i = 1 := by
    simp only [Finset.sum_const, nsmul_eq_mul]; field_simp
  have hz : ∀ i ∈ s, 0 ≤ (fun i => f i ^ l) i := fun i hi => Real.rpow_nonneg (hf i hi) _
  have hpm := Real.rpow_arith_mean_le_arith_mean_rpow s (fun _ => 1 / (s.card : ℝ))
    (fun i => f i ^ l) hw hw1 hz (p := 1 / l) (by rw [le_div_iff₀ hl0]; linarith)
  have e1 : ∀ i ∈ s, (f i ^ l) ^ (1 / l) = f i := by
    intro i hi
    rw [one_div l, Real.rpow_rpow_inv (hf i hi) hl0.ne']
  have e2 : ∑ i ∈ s, (1 / (s.card : ℝ)) * (f i ^ l) ^ (1 / l) = (1 / (s.card : ℝ)) * ∑ i ∈ s, f i := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun i hi => by rw [e1 i hi]
  rw [e2] at hpm
  have hmean' : 0 ≤ ∑ i ∈ s, (1 / (s.card : ℝ)) * f i ^ l :=
    Finset.sum_nonneg fun i hi => mul_nonneg (by positivity) (hz i hi)
  have h3 : ∑ i ∈ s, (1 / (s.card : ℝ)) * f i ^ l ≤ m ^ l := by
    have h4 : (∑ i ∈ s, (1 / (s.card : ℝ)) * f i ^ l) ^ (1 / l) ≤ m := hpm.trans hmean
    calc ∑ i ∈ s, (1 / (s.card : ℝ)) * f i ^ l
        = ((∑ i ∈ s, (1 / (s.card : ℝ)) * f i ^ l) ^ (1 / l)) ^ l := by
          rw [one_div l, Real.rpow_inv_rpow hmean' hl0.ne']
      _ ≤ m ^ l := Real.rpow_le_rpow (Real.rpow_nonneg hmean' _) h4 hl0.le
  rw [← Finset.mul_sum] at h3
  have : ∑ i ∈ s, f i ^ l ≤ s.card * m ^ l := by
    have := mul_le_mul_of_nonneg_left h3 hN.le
    rwa [← mul_assoc, mul_one_div_cancel hN.ne', one_mul] at this
  exact this


theorem rpow_pow_eq {x : ℝ} (hx : 0 ≤ x) (a : ℝ) (j : ℕ) : (x ^ a) ^ j = x ^ (a * j) := by
  rw [← Real.rpow_natCast, ← Real.rpow_mul hx]

/-- X.md §3 Step 3, second bullet: `C(p−s₀, j) [w(s₀+j)/w(s₀)]^λ ≤ 2(j+1)^{s₀} C(p−s₀, j)^{1−λ}`. -/
theorem prior_part {p s0 j : ℕ} {l : ℝ} (hl0 : 0 < l) (hl1 : l ≤ 1) (hj : 1 ≤ j)
    (hsj : s0 + j ≤ p) :
    (Nat.choose (p - s0) j : ℝ) * (wPrior p (s0 + j) / wPrior p s0) ^ l
      ≤ 2 * ((j : ℝ) + 1) ^ s0 * (Nat.choose (p - s0) j : ℝ) ^ (1 - l) := by
  set N : ℝ := (Nat.choose (p - s0) j : ℝ) with hNdef
  have hN : 0 < N := by
    rw [hNdef]; exact_mod_cast Nat.choose_pos (by omega)
  set r : ℝ := wPrior p (s0 + j) / wPrior p s0 with hr
  have hr0 : 0 ≤ r := div_nonneg (wPrior_nonneg _ _) (wPrior_nonneg _ _)
  have hNr : N * r ≤ 2 * ((j : ℝ) + 1) ^ s0 := by
    obtain ⟨h1, h2⟩ := lem_prior_e (p := p) (s0 := s0) (j := j) hj hsj
    have h3 : (2 : ℝ)⁻¹ ^ j ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
    have h4 : 0 ≤ 2 * ((j : ℝ) + 1) ^ s0 := by positivity
    calc N * r ≤ 2 * ((j : ℝ) + 1) ^ s0 * (2 : ℝ)⁻¹ ^ j := h1.trans h2
      _ ≤ 2 * ((j : ℝ) + 1) ^ s0 * 1 := mul_le_mul_of_nonneg_left h3 h4
      _ = _ := mul_one _
  have h1 : 1 ≤ 2 * ((j : ℝ) + 1) ^ s0 := by
    have : (1 : ℝ) ≤ ((j : ℝ) + 1) ^ s0 := one_le_pow₀ (by linarith [(Nat.cast_nonneg j : (0 : ℝ) ≤ j)])
    linarith
  have h2 : (N * r) ^ l ≤ 2 * ((j : ℝ) + 1) ^ s0 := by
    calc (N * r) ^ l ≤ (2 * ((j : ℝ) + 1) ^ s0) ^ l := Real.rpow_le_rpow (by positivity) hNr hl0.le
      _ ≤ (2 * ((j : ℝ) + 1) ^ s0) ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le h1 hl1
      _ = _ := Real.rpow_one _
  have h3 : N * r ^ l = N ^ (1 - l) * (N * r) ^ l := by
    rw [Real.mul_rpow hN.le hr0, ← mul_assoc, ← Real.rpow_add hN]
    rw [show 1 - l + l = 1 by ring, Real.rpow_one]
  rw [h3, mul_comm]
  exact mul_le_mul_of_nonneg_right h2 (Real.rpow_nonneg hN.le _)

theorem lam_pos (P : Par) : 0 < P.lam := by
  unfold Par.lam; have := P.hA; positivity

theorem lam_le_one (P : Par) : P.lam ≤ 1 := by
  unfold Par.lam; have := P.hA
  rw [div_le_one (by positivity)]; linarith

theorem one_sub_lam (P : Par) : 1 - P.lam = 1 / (4 * P.A + 2) := by
  unfold Par.lam; have := P.hA
  field_simp; ring

theorem layer_exp_identity (P : Par) : P.A * (1 - P.lam) - P.lam / 2 = -(1 / 4) := by
  unfold Par.lam; have := P.hA
  field_simp; ring


theorem layer_sum {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {j : ℕ} (hj1 : 1 ≤ j) (hjm : j ≤ mn n p β t)
    (hjp : j ≤ p - (suppF β).card) :
    ∑ J ∈ (suppF β)ᶜ.powersetCard j,
        ((wPrior p ((suppF β).card + j) / wPrior p (suppF β).card) *
          Real.sqrt (Dfac n (colSub (Xmat (DX X)) (suppF β)) /
            Dfac n (colSub (Xmat (DX X)) (suppF β ∪ J)))) ^ P.lam
      ≤ 2 * ((j : ℝ) + 1) ^ (suppF β).card *
          ((min P.cD 1) ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 4)) ^ j := by
  have hn9 := h.nine_le
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  have hl0 := lam_pos P
  have hl1 := lam_le_one P
  set S0 := suppF β with hS0
  set s0 := S0.card with hs0
  set c : ℝ := min P.cD 1 with hc
  have hc0 : 0 < c := lt_min P.hcD one_pos
  have hc1 : c ≤ 1 := min_le_right _ _
  have hccD : c ≤ P.cD := min_le_left _ _
  set r : ℝ := wPrior p (s0 + j) / wPrior p s0 with hr
  have hr0 : 0 ≤ r := div_nonneg (wPrior_nonneg _ _) (wPrior_nonneg _ _)
  have hcard : (S0ᶜ).card = p - s0 := by rw [Finset.card_compl, Fintype.card_fin]
  have hjc : j ≤ (S0ᶜ).card := by rw [hcard]; exact hjp
  have hsj : s0 + j ≤ p := by
    have := h.two_le_p
    have hs : s0 ≤ p := by simpa using Finset.card_le_univ S0
    omega
  set N : ℝ := (Nat.choose (p - s0) j : ℝ) with hN
  have hNpos : 0 < N := by rw [hN]; exact_mod_cast Nat.choose_pos (by omega)
  -- the averaged degeneracy
  have hnd := h.nd j hj1 hjm hjc
  set f : Finset (Fin p) → ℝ := fun J => Real.sqrt (Dfac n (colSub (Xmat (DX X)) S0) /
            Dfac n (colSub (Xmat (DX X)) (S0 ∪ J))) with hf
  have hfnn : ∀ J ∈ (S0ᶜ).powersetCard j, 0 ≤ f J := fun J _ => Real.sqrt_nonneg _
  have hne : ((S0ᶜ).powersetCard j).Nonempty := Finset.powersetCard_nonempty.mpr hjc
  have hcardP : (((S0ᶜ).powersetCard j).card : ℝ) = N := by
    rw [Finset.card_powersetCard, hcard]
  have hm0 : 0 ≤ (c * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2) := by positivity
  have hmean : (1 / (((S0ᶜ).powersetCard j).card : ℝ)) * ∑ J ∈ (S0ᶜ).powersetCard j, f J ≤
      (c * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2) := by
    rw [hcardP]
    have h1 : (P.cD * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2) ≤ (c * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2) :=
      Real.rpow_le_rpow_of_nonpos (by positivity) (by nlinarith) (by
        have : (0 : ℝ) ≤ j := Nat.cast_nonneg j
        linarith [show -(j : ℝ) / 2 = -((j : ℝ) / 2) by ring])
    have h2 : (1 / ((Nat.choose (p - s0) j : ℕ) : ℝ)) * ∑ J ∈ (S0ᶜ).powersetCard j, f J ≤
        (P.cD * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2) := by
      have := hnd
      rwa [hcard] at this
    exact h2.trans h1
  have hJ := sum_rpow_le_card_mul ((S0ᶜ).powersetCard j) f hfnn hl0 hl1 hne hm0 hmean
  rw [hcardP] at hJ
  -- rewrite the summand
  have hsum : ∑ J ∈ (S0ᶜ).powersetCard j, (r * f J) ^ P.lam =
      r ^ P.lam * ∑ J ∈ (S0ᶜ).powersetCard j, f J ^ P.lam := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun J hJ' => ?_
    exact Real.mul_rpow hr0 (hfnn J hJ')
  -- the summand has `wPrior p (S0 ∪ J).card`; here we stated it with `s0 + j`
  rw [show (∑ J ∈ (S0ᶜ).powersetCard j, (r * f J) ^ P.lam) = _ from hsum]
  have hpp := prior_part (p := p) (s0 := s0) (j := j) hl0 hl1 hj1 hsj
  -- N r^λ ≤ 2 (j+1)^s0 N^(1-λ)
  have hstep1 : r ^ P.lam * ∑ J ∈ (S0ᶜ).powersetCard j, f J ^ P.lam ≤
      r ^ P.lam * (N * ((c * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2)) ^ P.lam) :=
    mul_le_mul_of_nonneg_left hJ (Real.rpow_nonneg hr0 _)
  have hstep2 : r ^ P.lam * (N * ((c * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2)) ^ P.lam) =
      (N * r ^ P.lam) * ((c * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2)) ^ P.lam := by ring
  -- N ≤ n^(A j)
  have hNle : N ≤ (n : ℝ) ^ (P.A * j) := by
    have h1 : N ≤ ((p - s0 : ℕ) : ℝ) ^ j := by
      rw [hN]; exact_mod_cast Nat.choose_le_pow (p - s0) j
    have h2 : ((p - s0 : ℕ) : ℝ) ≤ (p : ℝ) := by exact_mod_cast Nat.sub_le p s0
    have h3 : ((p - s0 : ℕ) : ℝ) ^ j ≤ (p : ℝ) ^ j := pow_le_pow_left₀ (Nat.cast_nonneg _) h2 j
    have h4 : (p : ℝ) ^ j ≤ ((n : ℝ) ^ P.A) ^ j := pow_le_pow_left₀ (Nat.cast_nonneg _) h.p_le j
    have h5 : ((n : ℝ) ^ P.A) ^ j = (n : ℝ) ^ (P.A * j) := rpow_pow_eq hn0.le _ _
    linarith
  have hNl : N ^ (1 - P.lam) ≤ (n : ℝ) ^ (P.A * j * (1 - P.lam)) := by
    have hexp : 0 ≤ 1 - P.lam := by linarith
    calc N ^ (1 - P.lam) ≤ ((n : ℝ) ^ (P.A * j)) ^ (1 - P.lam) := Real.rpow_le_rpow hNpos.le hNle hexp
      _ = _ := by rw [← Real.rpow_mul hn0.le]
  -- m^λ
  have hmL : ((c * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2)) ^ P.lam ≤
      c ^ (-(j : ℝ) / 2) * (n : ℝ) ^ (-(j : ℝ) / 2 * P.lam) := by
    rw [← Real.rpow_mul (show (0:ℝ) ≤ c * ((n : ℝ) + 1) by positivity), Real.mul_rpow hc0.le (by positivity)]
    have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg j
    have e1 : c ^ (-(j : ℝ) / 2 * P.lam) ≤ c ^ (-(j : ℝ) / 2) :=
      Real.rpow_le_rpow_of_exponent_ge hc0 hc1 (by nlinarith)
    have e2 : ((n : ℝ) + 1) ^ (-(j : ℝ) / 2 * P.lam) ≤ (n : ℝ) ^ (-(j : ℝ) / 2 * P.lam) :=
      Real.rpow_le_rpow_of_nonpos hn0 (by linarith) (by nlinarith)
    exact mul_le_mul e1 e2 (by positivity) (by positivity)
  have hpow : (n : ℝ) ^ (P.A * j * (1 - P.lam)) * (n : ℝ) ^ (-(j : ℝ) / 2 * P.lam) =
      ((n : ℝ) ^ (-(1 : ℝ) / 4)) ^ j := by
    rw [← Real.rpow_add hn0, rpow_pow_eq hn0.le]
    congr 1
    have := layer_exp_identity P
    nlinarith [this]
  have hcpow : (c ^ (-(1 : ℝ) / 2)) ^ j = c ^ (-(j : ℝ) / 2) := by
    rw [rpow_pow_eq hc0.le]; congr 1; ring
  have hpos1 : 0 ≤ 2 * ((j : ℝ) + 1) ^ s0 := by positivity
  calc r ^ P.lam * ∑ J ∈ (S0ᶜ).powersetCard j, f J ^ P.lam
      ≤ (N * r ^ P.lam) * ((c * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2)) ^ P.lam := hstep1.trans_eq hstep2
    _ ≤ (2 * ((j : ℝ) + 1) ^ s0 * N ^ (1 - P.lam)) *
          (c ^ (-(j : ℝ) / 2) * (n : ℝ) ^ (-(j : ℝ) / 2 * P.lam)) := by
        have hpp' : N * r ^ P.lam ≤ 2 * ((j : ℝ) + 1) ^ s0 * N ^ (1 - P.lam) := hpp
        exact mul_le_mul hpp' hmL (by positivity) (by positivity)
    _ ≤ (2 * ((j : ℝ) + 1) ^ s0 * (n : ℝ) ^ (P.A * j * (1 - P.lam))) *
          (c ^ (-(j : ℝ) / 2) * (n : ℝ) ^ (-(j : ℝ) / 2 * P.lam)) := by
        refine mul_le_mul_of_nonneg_right ?_ (by positivity)
        exact mul_le_mul_of_nonneg_left hNl hpos1
    _ = 2 * ((j : ℝ) + 1) ^ s0 * ((c ^ (-(j : ℝ) / 2)) *
          ((n : ℝ) ^ (P.A * j * (1 - P.lam)) * (n : ℝ) ^ (-(j : ℝ) / 2 * P.lam))) := by ring
    _ = _ := by rw [hpow, ← hcpow, mul_pow]

/-- The prior/design factor `κ_J = [w(s₀+j)/w(s₀)] (D_{S₀}/D_{S₀∪J})^{1/2}` of X.md §3 Step 1. -/
def kap (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (J : Finset (Fin p)) : ℝ :=
  (wPrior p (suppF β ∪ J).card / wPrior p (suppF β).card) *
    Real.sqrt (Dfac n (colSub (Xmat (DX X)) (suppF β)) / Dfac n (colSub (Xmat (DX X)) (suppF β ∪ J)))

theorem kap_nonneg (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (J : Finset (Fin p)) : 0 ≤ kap X β J :=
  mul_nonneg (div_nonneg (wPrior_nonneg _ _) (wPrior_nonneg _ _)) (Real.sqrt_nonneg _)

/-- The Step-1 majorant of `BF_J` (a continuous function of `ε`). -/
def Hfun (P : Par) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (t : ℝ) (J : Finset (Fin p))
    (ε : Fin n → ℝ) : ℝ :=
  kap X β J * Real.exp ((1 + eps3 P n t) / 2 *
    (ε ⬝ᵥ Dp n (Xmat (DX X)) (suppF β) (suppF β ∪ J) *ᵥ ε + 3 * P.B))

theorem Hfun_nonneg (P : Par) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (t : ℝ) (J : Finset (Fin p))
    (ε : Fin n → ℝ) : 0 ≤ Hfun P X β t J ε :=
  mul_nonneg (kap_nonneg X β J) (Real.exp_pos _).le

theorem one_add_eps3_pos {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) : 0 < 1 + eps3 P n t := by
  have hn9 := h.nine_le
  have h2 := h.nbounds.2.1
  have hn : (1 : ℝ) < n := by exact_mod_cast (by omega : 1 < n)
  have : 0 < ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - eps2 P n t)) := by
    apply div_pos
    · positivity
    · exact mul_pos (by linarith) (by linarith)
  unfold eps3; linarith

/-- `l = λ(1+ε₃)` satisfies `0 ≤ l` and `1 − l ≥ 1/(8A+4)`. -/
theorem l_bounds {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) :
    0 ≤ P.lam * (1 + eps3 P n t) ∧ 1 / (8 * P.A + 4) ≤ 1 - P.lam * (1 + eps3 P n t) := by
  have hA := P.hA
  have h3 := h.nbounds.2.2.1
  have hp := one_add_eps3_pos h
  have hl := lam_pos P
  refine ⟨by positivity, ?_⟩
  have e : P.lam * (1 + 1 / (8 * P.A + 2)) = (8 * P.A + 3) / (8 * P.A + 4) := by
    unfold Par.lam; field_simp; ring
  have h4 : P.lam * (1 + eps3 P n t) ≤ P.lam * (1 + 1 / (8 * P.A + 2)) :=
    mul_le_mul_of_nonneg_left (by linarith) hl.le
  have e2 : 1 - (8 * P.A + 3) / (8 * P.A + 4) = 1 / (8 * P.A + 4) := by field_simp; ring
  linarith

theorem Hfun_rpow (P : Par) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (t : ℝ) (J : Finset (Fin p))
    (ε : Fin n → ℝ) :
    (Hfun P X β t J ε) ^ P.lam = (kap X β J) ^ P.lam *
      Real.exp (P.lam * ((1 + eps3 P n t) / 2 * (3 * P.B))) *
      Real.exp (P.lam * (1 + eps3 P n t) *
        (ε ⬝ᵥ Dp n (Xmat (DX X)) (suppF β) (suppF β ∪ J) *ᵥ ε) / 2) := by
  unfold Hfun
  rw [Real.mul_rpow (kap_nonneg X β J) (Real.exp_pos _).le, mul_assoc, ← Real.exp_mul,
    ← Real.exp_add]
  congr 1
  congr 1
  ring


theorem B_nonneg (P : Par) : 0 ≤ P.B := add_nonneg P.hM P.hM'

theorem lintegral_Hfun {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) (J : Finset (Fin p)) :
    ∫⁻ ε, ENNReal.ofReal ((Hfun P X β t J ε) ^ P.lam) ∂(stdGaussPi n)
      ≤ ENNReal.ofReal ((kap X β J) ^ P.lam *
          (Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β ∪ J).card : ℝ) / 2))) := by
  have hn1 : 1 ≤ n := by have := h.nine_le; omega
  obtain ⟨hl0, hl1⟩ := l_bounds h
  have hA := P.hA
  have hu : (0 : ℝ) < 8 * P.A + 4 := by linarith
  set l : ℝ := P.lam * (1 + eps3 P n t) with hl
  have hl1' : l < 1 := by
    have : 0 < 1 / (8 * P.A + 4) := by positivity
    linarith
  set S0 := suppF β with hS0
  set C : ℝ := (kap X β J) ^ P.lam * Real.exp (P.lam * ((1 + eps3 P n t) / 2 * (3 * P.B))) with hC
  have hC0 : 0 ≤ C := mul_nonneg (Real.rpow_nonneg (kap_nonneg X β J) _) (Real.exp_pos _).le
  have hrew : ∀ ε, ENNReal.ofReal ((Hfun P X β t J ε) ^ P.lam) =
      ENNReal.ofReal C * ENNReal.ofReal (Real.exp (l * (ε ⬝ᵥ Dp n (Xmat (DX X)) S0 (S0 ∪ J) *ᵥ ε) / 2)) := by
    intro ε
    rw [Hfun_rpow, ← ENNReal.ofReal_mul hC0]
  simp_rw [hrew]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  have hI := lintegral_exp_Dp hn1 (Xmat (DX X)) (S := S0 ∪ J) (S0 := S0) Finset.subset_union_left hl0 hl1'
  refine (mul_le_mul_of_nonneg_left hI (zero_le)).trans ?_
  rw [← ENNReal.ofReal_mul hC0]
  apply ENNReal.ofReal_le_ofReal
  -- numeric bound
  have hex : Real.exp (P.lam * ((1 + eps3 P n t) / 2 * (3 * P.B))) ≤ Real.exp (3 * P.B / 2) := by
    apply Real.exp_le_exp.mpr
    have hB := B_nonneg P
    have : P.lam * ((1 + eps3 P n t) / 2 * (3 * P.B)) = l / 2 * (3 * P.B) := by rw [hl]; ring
    rw [this]; nlinarith
  have h1l : (0 : ℝ) < 1 - l := by linarith
  have hpw : (1 - l) ^ (-((S0 ∪ J).card : ℝ) / 2) ≤ (8 * P.A + 4) ^ (((S0 ∪ J).card : ℝ) / 2) := by
    have hx : (0 : ℝ) ≤ ((S0 ∪ J).card : ℝ) / 2 := by positivity
    calc (1 - l) ^ (-((S0 ∪ J).card : ℝ) / 2)
        = (1 - l) ^ (-(((S0 ∪ J).card : ℝ) / 2)) := by congr 1; ring
      _ ≤ (1 / (8 * P.A + 4)) ^ (-(((S0 ∪ J).card : ℝ) / 2)) :=
          Real.rpow_le_rpow_of_nonpos (by positivity) hl1 (by linarith)
      _ = (8 * P.A + 4) ^ (((S0 ∪ J).card : ℝ) / 2) := by
          rw [one_div, Real.inv_rpow hu.le, Real.rpow_neg hu.le, inv_inv]
  have hk : 0 ≤ (kap X β J) ^ P.lam := Real.rpow_nonneg (kap_nonneg X β J) _
  calc C * (1 - l) ^ (-((S0 ∪ J).card : ℝ) / 2)
      = (kap X β J) ^ P.lam * (Real.exp (P.lam * ((1 + eps3 P n t) / 2 * (3 * P.B))) *
          (1 - l) ^ (-((S0 ∪ J).card : ℝ) / 2)) := by rw [hC]; ring
    _ ≤ (kap X β J) ^ P.lam * (Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((S0 ∪ J).card : ℝ) / 2)) := by
        refine mul_le_mul_of_nonneg_left ?_ hk
        exact mul_le_mul hex hpw (Real.rpow_nonneg h1l.le _) (Real.exp_pos _).le

/-- Layer bound (X.md §3 Step 3, per `j`): the summed fractional-moment bound. -/
theorem layer_total {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {j : ℕ} (hj1 : 1 ≤ j) (hjm : j ≤ mn n p β t)
    (hjp : j ≤ p - (suppF β).card) :
    ∑ J ∈ (suppF β)ᶜ.powersetCard j, (kap X β J) ^ P.lam *
        (Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β ∪ J).card : ℝ) / 2))
      ≤ 2 * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^(((suppF β).card : ℝ) / 2) *
          ((j : ℝ) + 1) ^ (suppF β).card *
          ((8 * P.A + 4) ^ ((1 : ℝ) / 2) *
            ((min P.cD 1) ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 4))) ^ j := by
  have hA := P.hA
  have hu : (0 : ℝ) < 8 * P.A + 4 := by linarith
  set S0 := suppF β with hS0
  have hLS := layer_sum h hj1 hjm hjp
  have hcongr : ∀ J ∈ S0ᶜ.powersetCard j, (kap X β J) ^ P.lam *
        (Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((S0 ∪ J).card : ℝ) / 2)) =
      ((wPrior p (S0.card + j) / wPrior p S0.card) *
          Real.sqrt (Dfac n (colSub (Xmat (DX X)) S0) /
            Dfac n (colSub (Xmat (DX X)) (S0 ∪ J)))) ^ P.lam *
        (Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((S0.card + j : ℕ) : ℝ) / 2)) := by
    intro J hJ
    rw [Finset.mem_powersetCard] at hJ
    have hd : Disjoint S0 J := by
      rw [Finset.disjoint_left]
      intro a ha haJ
      have := hJ.1 haJ
      rw [Finset.mem_compl] at this
      exact this ha
    have hc : (S0 ∪ J).card = S0.card + j := by rw [Finset.card_union_of_disjoint hd, hJ.2]
    unfold kap
    rw [hc]
  rw [Finset.sum_congr rfl hcongr, ← Finset.sum_mul]
  have hE : Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((S0.card + j : ℕ) : ℝ) / 2) =
      Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((S0.card : ℕ) : ℝ) / 2) *
        ((8 * P.A + 4) ^ ((1 : ℝ) / 2)) ^ j := by
    rw [rpow_pow_eq hu.le, mul_assoc, ← Real.rpow_add hu]
    congr 2
    push_cast; ring
  rw [hE]
  have hnn : 0 ≤ Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((S0.card : ℕ) : ℝ) / 2) *
        ((8 * P.A + 4) ^ ((1 : ℝ) / 2)) ^ j := by positivity
  calc _ ≤ (2 * ((j : ℝ) + 1) ^ S0.card *
          ((min P.cD 1) ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 4)) ^ j) *
        (Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((S0.card : ℕ) : ℝ) / 2) *
          ((8 * P.A + 4) ^ ((1 : ℝ) / 2)) ^ j) := mul_le_mul_of_nonneg_right hLS hnn
    _ = _ := by rw [mul_pow]; ring

theorem geom_tail {ρ : ℝ} (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1 / 2) (j1 m : ℕ) :
    ∑ j ∈ Finset.Ioc j1 m, ρ ^ j ≤ 2 * ρ ^ (j1 + 1) := by
  have h := geom_sum_Ico_le_of_lt_one h0 (show ρ < 1 by linarith) (m := j1 + 1) (n := m + 1)
  have hI : Finset.Ioc j1 m = Finset.Ico (j1 + 1) (m + 1) := by
    ext x; simp only [Finset.mem_Ioc, Finset.mem_Ico]; omega
  rw [← hI] at h
  have h2 : ρ ^ (j1 + 1) / (1 - ρ) ≤ 2 * ρ ^ (j1 + 1) := by
    rw [div_le_iff₀ (by linarith)]
    have : 0 ≤ ρ ^ (j1 + 1) := by positivity
    nlinarith
  exact h.trans h2


theorem tau_sum {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) (m' : ℕ) :
    ∑ j ∈ Finset.Ioc ⌈32 * t / Real.log n⌉₊ m',
        2 * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2) *
          ((j : ℝ) + 1) ^ (suppF β).card *
          ((8 * P.A + 4) ^ ((1 : ℝ) / 2) *
            ((min P.cD 1) ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 4))) ^ j
      ≤ 4 * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2) *
          Real.exp (-(4 * t)) := by
  have hA := P.hA
  have hu : (0 : ℝ) < 8 * P.A + 4 := by linarith
  have hn9 := h.nine_le
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hlog := h.log_ge
  have hlogpos : 0 < Real.log n := by linarith
  have hc0 : 0 < min P.cD 1 := lt_min P.hcD one_pos
  set s0 := (suppF β).card with hs0
  set c : ℝ := min P.cD 1 with hc
  set j1 := ⌈32 * t / Real.log n⌉₊ with hj1
  set K0 : ℝ := 2 * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ ((s0 : ℝ) / 2) with hK0
  have hK0nn : 0 ≤ K0 := by positivity
  set ρ : ℝ := (n : ℝ) ^ (-(1 : ℝ) / 8) with hρ
  have hρ0 : 0 ≤ ρ := Real.rpow_nonneg hn0.le _
  -- ρ ≤ 1/2
  have hρ2 : ρ ≤ 1 / 2 := by
    have h1 : Real.exp 1 ≤ (n : ℝ) ^ ((1 : ℝ) / 8) := by
      have h8 := h.exp8_le
      calc Real.exp 1 = (Real.exp 8) ^ ((1 : ℝ) / 8) := by rw [← Real.exp_mul]; norm_num
        _ ≤ (n : ℝ) ^ ((1 : ℝ) / 8) := Real.rpow_le_rpow (Real.exp_pos _).le h8 (by norm_num)
    have h2 : (2 : ℝ) ≤ Real.exp 1 := by
      have := Real.add_one_le_exp (1 : ℝ); linarith
    have h3 : ρ = ((n : ℝ) ^ ((1 : ℝ) / 8))⁻¹ := by
      rw [hρ, ← Real.rpow_neg hn0.le]; congr 1; ring
    rw [h3]
    have : (0 : ℝ) < 2 := by norm_num
    calc ((n : ℝ) ^ ((1 : ℝ) / 8))⁻¹ ≤ (2 : ℝ)⁻¹ := inv_anti₀ this (h2.trans h1)
      _ = 1 / 2 := by norm_num
  -- term bound
  have hterm : ∀ j : ℕ, ((j : ℝ) + 1) ^ s0 *
      ((8 * P.A + 4) ^ ((1 : ℝ) / 2) * (c ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 4))) ^ j ≤ ρ ^ j := by
    intro j
    have hj : ((j : ℝ) + 1) ≤ Real.exp j := by simpa using Real.add_one_le_exp (j : ℝ)
    have h1 : ((j : ℝ) + 1) ^ s0 ≤ (Real.exp s0) ^ j := by
      calc ((j : ℝ) + 1) ^ s0 ≤ (Real.exp j) ^ s0 := pow_le_pow_left₀ (by positivity) hj s0
        _ = (Real.exp s0) ^ j := by rw [← Real.exp_nat_mul, ← Real.exp_nat_mul]; ring_nf
    have hd := (P.n0_spec h.n0_le).2.2.1
    have hes : Real.exp s0 ≤ Real.exp P.s := Real.exp_le_exp.mpr (by exact_mod_cast h.supp_le)
    have hq : Real.exp s0 * ((8 * P.A + 4) ^ ((1 : ℝ) / 2) *
        (c ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 4))) ≤ ρ := by
      have h2 : Real.exp s0 * ((8 * P.A + 4) ^ ((1 : ℝ) / 2) *
          (c ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 4))) =
          (Real.exp s0 * (8 * P.A + 4) ^ ((1 : ℝ) / 2) * c ^ (-(1 : ℝ) / 2)) *
            (n : ℝ) ^ (-(1 : ℝ) / 4) := by ring
      rw [h2]
      have h3 : Real.exp s0 * (8 * P.A + 4) ^ ((1 : ℝ) / 2) * c ^ (-(1 : ℝ) / 2) ≤
          (n : ℝ) ^ ((1 : ℝ) / 8) := by
        refine le_trans ?_ hd
        have : (0 : ℝ) ≤ (8 * P.A + 4) ^ ((1 : ℝ) / 2) * c ^ (-(1 : ℝ) / 2) := by positivity
        calc Real.exp s0 * (8 * P.A + 4) ^ ((1 : ℝ) / 2) * c ^ (-(1 : ℝ) / 2)
            = Real.exp s0 * ((8 * P.A + 4) ^ ((1 : ℝ) / 2) * c ^ (-(1 : ℝ) / 2)) := by ring
          _ ≤ Real.exp P.s * ((8 * P.A + 4) ^ ((1 : ℝ) / 2) * c ^ (-(1 : ℝ) / 2)) :=
              mul_le_mul_of_nonneg_right hes this
          _ = _ := by ring
      calc _ ≤ (n : ℝ) ^ ((1 : ℝ) / 8) * (n : ℝ) ^ (-(1 : ℝ) / 4) :=
            mul_le_mul_of_nonneg_right h3 (Real.rpow_nonneg hn0.le _)
        _ = ρ := by rw [← Real.rpow_add hn0, hρ]; congr 1; norm_num
    calc ((j : ℝ) + 1) ^ s0 *
        ((8 * P.A + 4) ^ ((1 : ℝ) / 2) * (c ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 4))) ^ j
        ≤ (Real.exp s0) ^ j * ((8 * P.A + 4) ^ ((1 : ℝ) / 2) *
          (c ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 4))) ^ j :=
          mul_le_mul_of_nonneg_right h1 (by positivity)
      _ = (Real.exp s0 * ((8 * P.A + 4) ^ ((1 : ℝ) / 2) *
          (c ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 4)))) ^ j := (mul_pow _ _ _).symm
      _ ≤ ρ ^ j := pow_le_pow_left₀ (by positivity) hq j
  -- sum
  have hsum : ∑ j ∈ Finset.Ioc j1 m', K0 * (((j : ℝ) + 1) ^ s0 *
      ((8 * P.A + 4) ^ ((1 : ℝ) / 2) * (c ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 4))) ^ j) ≤
      K0 * (2 * ρ ^ (j1 + 1)) := by
    rw [← Finset.mul_sum]
    refine mul_le_mul_of_nonneg_left ?_ hK0nn
    exact (Finset.sum_le_sum fun j _ => hterm j).trans (geom_tail hρ0 hρ2 j1 m')
  -- ρ^(j1+1) ≤ exp(-4t)
  have hρt : ρ ^ (j1 + 1) ≤ Real.exp (-(4 * t)) := by
    have hjj : 32 * t / Real.log n ≤ (j1 : ℝ) := Nat.le_ceil _
    have h32 : 32 * t ≤ (j1 : ℝ) * Real.log n := by
      rwa [div_le_iff₀ hlogpos] at hjj
    have e1 : ρ ^ (j1 + 1) = Real.exp (-((j1 + 1 : ℕ) : ℝ) * Real.log n / 8) := by
      rw [hρ, rpow_pow_eq hn0.le, Real.rpow_def_of_pos hn0]
      congr 1; ring
    rw [e1]
    apply Real.exp_le_exp.mpr
    push_cast
    nlinarith
  calc _ = ∑ j ∈ Finset.Ioc j1 m', K0 * (((j : ℝ) + 1) ^ s0 *
        ((8 * P.A + 4) ^ ((1 : ℝ) / 2) * (c ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 4))) ^ j) := by
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [hK0]; ring
    _ ≤ K0 * (2 * ρ ^ (j1 + 1)) := hsum
    _ ≤ K0 * (2 * Real.exp (-(4 * t))) :=
        mul_le_mul_of_nonneg_left (by linarith) hK0nn
    _ = _ := by rw [hK0]; ring

theorem An_le {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) :
    An n p (suppF β).card ≤ 2 * 4 ^ (suppF β).card * Real.exp t := by
  have hn9 := h.nine_le
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast (by omega : 2 ≤ n)
  have hlog := h.log_ge
  have hA := P.hA
  set s0 := (suppF β).card with hs0
  have hp0 : (2 : ℝ) ≤ p := by exact_mod_cast h.two_le_p
  unfold An
  set Y : ℝ := 2 ^ s0 * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) with hY
  have hY1 : 1 ≤ Y := by
    have a1 : (1 : ℝ) ≤ 2 ^ s0 := one_le_pow₀ (by norm_num)
    have a2 : (1 : ℝ) ≤ (2 * (p : ℝ)) ^ s0 := one_le_pow₀ (by linarith)
    have a3 : (1 : ℝ) ≤ ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) :=
      Real.one_le_rpow (by linarith) (by positivity)
    calc (1 : ℝ) = 1 * 1 * 1 := by norm_num
      _ ≤ Y := mul_le_mul (mul_le_mul a1 a2 zero_le_one (by positivity)) a3 zero_le_one (by positivity)
  have hY2 : Y ≤ 4 ^ s0 * (n : ℝ) ^ ((P.A + 1) * s0) := by
    have e1 : (2 : ℝ) ^ s0 * (2 * (p : ℝ)) ^ s0 = 4 ^ s0 * (p : ℝ) ^ s0 := by
      rw [← mul_pow, ← mul_pow]; congr 1; ring
    have e2 : (p : ℝ) ^ s0 ≤ (n : ℝ) ^ (P.A * s0) := by
      calc (p : ℝ) ^ s0 ≤ ((n : ℝ) ^ P.A) ^ s0 := pow_le_pow_left₀ (Nat.cast_nonneg _) h.p_le s0
        _ = _ := rpow_pow_eq hn0.le _ _
    have e3 : ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) ≤ (n : ℝ) ^ (s0 : ℝ) := by
      have h1 : (n : ℝ) + 1 ≤ (n : ℝ) ^ 2 := by nlinarith
      calc ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) ≤ ((n : ℝ) ^ 2) ^ ((s0 : ℝ) / 2) :=
            Real.rpow_le_rpow (by positivity) h1 (by positivity)
        _ = (n : ℝ) ^ (s0 : ℝ) := by
            rw [← Real.rpow_natCast, ← Real.rpow_mul hn0.le]; congr 1; push_cast; ring
    have e4 : (n : ℝ) ^ (P.A * s0) * (n : ℝ) ^ (s0 : ℝ) = (n : ℝ) ^ ((P.A + 1) * s0) := by
      rw [← Real.rpow_add hn0]; congr 1; ring
    calc Y = (4 ^ s0 * (p : ℝ) ^ s0) * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) := by rw [hY, e1]
      _ ≤ (4 ^ s0 * (n : ℝ) ^ (P.A * s0)) * (n : ℝ) ^ (s0 : ℝ) :=
          mul_le_mul (mul_le_mul_of_nonneg_left e2 (by positivity)) e3 (by positivity) (by positivity)
      _ = 4 ^ s0 * (n : ℝ) ^ ((P.A + 1) * s0) := by rw [mul_assoc, e4]
  have hY3 : (n : ℝ) ^ ((P.A + 1) * s0) ≤ Real.exp t := by
    rw [Real.rpow_def_of_pos hn0]
    apply Real.exp_le_exp.mpr
    have h1 : (P.A + 1) * (s0 : ℝ) ≤ P.M0 := by
      have : (P.A + 1) * (s0 : ℝ) ≤ (P.A + 1) * P.s :=
        mul_le_mul_of_nonneg_left (by exact_mod_cast h.supp_le) (by linarith)
      refine this.trans ?_
      unfold Par.M0; exact (le_max_right _ _).trans (le_max_left _ _)
    have h2 := h.t_lo
    nlinarith [h1, h2, Real.log_nonneg (show (1 : ℝ) ≤ n by linarith)]
  linarith [mul_le_mul_of_nonneg_left hY3 (show (0 : ℝ) ≤ 4 ^ s0 by positivity)]


theorem const_le {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) :
    8 * 4 ^ (suppF β).card * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2)
      ≤ Real.exp t := by
  have hA := P.hA
  have hu1 : (1 : ℝ) ≤ 8 * P.A + 4 := by linarith
  have hs : (suppF β).card ≤ P.s := h.supp_le
  have h1 : (4 : ℝ) ^ (suppF β).card ≤ 4 ^ P.s := pow_le_pow_right₀ (by norm_num) hs
  have h2 : (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2) ≤ (8 * P.A + 4) ^ ((P.s : ℝ) / 2) :=
    Real.rpow_le_rpow_of_exponent_le hu1 (by
      have : ((suppF β).card : ℝ) ≤ P.s := by exact_mod_cast hs
      linarith)
  have hC5 : 8 * 4 ^ (suppF β).card * Real.exp (3 * P.B / 2) *
        (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2) ≤ P.C5 := by
    unfold Par.C5
    have e : (2 : ℝ) * 4 ^ (P.s + 1) = 8 * 4 ^ P.s := by rw [pow_succ]; ring
    rw [e]
    have hE := (Real.exp_pos (3 * P.B / 2)).le
    have h4 : (0 : ℝ) ≤ 4 ^ (suppF β).card := by positivity
    calc 8 * 4 ^ (suppF β).card * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2)
        ≤ 8 * 4 ^ P.s * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2) := by
          gcongr
      _ ≤ _ := by gcongr
  have hC5pos : 0 < P.C5 := by unfold Par.C5; positivity
  have hM : Real.log P.C5 ≤ P.M0 := by unfold Par.M0; exact le_max_right _ _
  have hM16 : (16 : ℝ) ≤ P.M0 := by unfold Par.M0; exact (le_max_left _ _).trans (le_max_left _ _)
  have hlog := h.log_ge
  have ht := h.t_lo
  have hMt : P.M0 ≤ t := by nlinarith
  calc _ ≤ P.C5 := hC5
    _ = Real.exp (Real.log P.C5) := (Real.exp_log hC5pos).symm
    _ ≤ Real.exp t := Real.exp_le_exp.mpr (hM.trans hMt)

theorem final_bound {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) :
    (4 * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2) *
        Real.exp (-(4 * t))) * (An n p (suppF β).card * Real.exp t) ≤ Real.exp (-t) := by
  have hA := P.hA
  have hAn := An_le h
  have hcl := const_le h
  have hK : 0 ≤ 4 * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2) *
        Real.exp (-(4 * t)) := by positivity
  have hE := Real.exp_pos t
  calc _ ≤ (4 * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2) *
        Real.exp (-(4 * t))) * (2 * 4 ^ (suppF β).card * Real.exp t * Real.exp t) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hAn hE.le) hK
    _ = (8 * 4 ^ (suppF β).card * Real.exp (3 * P.B / 2) *
          (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2)) * (Real.exp (-(4 * t)) * Real.exp t * Real.exp t) := by
        ring
    _ = (8 * 4 ^ (suppF β).card * Real.exp (3 * P.B / 2) *
          (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2)) * Real.exp (-(2 * t)) := by
        rw [← Real.exp_add, ← Real.exp_add]; congr 2; ring
    _ ≤ Real.exp t * Real.exp (-(2 * t)) :=
        mul_le_mul_of_nonneg_right hcl (Real.exp_pos _).le
    _ = Real.exp (-t) := by rw [← Real.exp_add]; congr 1; ring

theorem continuous_quad (M : Matrix (Fin n) (Fin n) ℝ) :
    Continuous fun ε : Fin n → ℝ => ε ⬝ᵥ M *ᵥ ε := by
  simp only [dotProduct, mulVec]
  fun_prop

theorem Hfun_measurable (P : Par) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (t : ℝ)
    (J : Finset (Fin p)) : Measurable (Hfun P X β t J) := by
  unfold Hfun
  have := continuous_quad (n := n) (Dp n (Xmat (DX X)) (suppF β) (suppF β ∪ J))
  have hc : Continuous fun ε : Fin n → ℝ => kap X β J * Real.exp ((1 + eps3 P n t) / 2 *
    (ε ⬝ᵥ Dp n (Xmat (DX X)) (suppF β) (suppF β ∪ J) *ᵥ ε + 3 * P.B)) := by fun_prop
  exact hc.measurable

theorem sy_nonneg_M (D : Data n p) : 0 ≤ sy D := by unfold sy ssd; exact Real.sqrt_nonneg _

theorem BF_nonneg {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hE : NoiseEv P n p X β t ε) (J : Finset (Fin p)) :
    0 ≤ ell (noiseData X β ε) (suppF β ∪ J) / ell (noiseData X β ε) (suppF β) := by
  have hn1 : 1 ≤ n := by have := h.nine_le; omega
  have hcons := noise_consequences h hE
  obtain ⟨hsy10, _⟩ := hcons.E2
  have hsy : 0 < sy (noiseData X β ε) := by
    have h0 := sy_nonneg_M (noiseData X β ε)
    rcases h0.lt_or_eq with h1 | h1
    · exact h1
    · rw [← h1] at hsy10; norm_num at hsy10
  exact div_nonneg (ell_nonneg hn1 _ hsy _) (ell_nonneg hn1 _ hsy _)


/-- **X.md §3 Steps 1–3, 5**: `P(𝓔_t ∩ 𝓕₂ᶜ) ≤ e^{−t}` (outer measure). Uses (ND), `(E3)` on `𝓔_t`, the `n₀`
conditions (c), (d) and `M₀ ≥ log C₅`. Markov at power `λ` is applied to the continuous majorant
`Σ_J H_J(ε)^λ` (`H_J` the Step-1 bound), so no measurability of `𝓔_t` is needed. -/
theorem mid_prob {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) :
    stdGaussPi n {ε | NoiseEv P n p X β t ε ∧ ¬ F2ev n p X β t ε} ≤ ENNReal.ofReal (Real.exp (-t)) := by
  classical
  have hn9 := h.nine_le
  have hn1 : 1 ≤ n := by omega
  have hA := P.hA
  have hl0 := lam_pos P
  have hl1 := lam_le_one P
  have hAn1 : 1 ≤ An n p (suppF β).card := by
    unfold An
    have : (0 : ℝ) ≤ 2 ^ (suppF β).card * (2 * (p : ℝ)) ^ (suppF β).card *
        ((n : ℝ) + 1) ^ (((suppF β).card : ℝ) / 2) := by positivity
    linarith
  have hAnpos : 0 < An n p (suppF β).card := by linarith
  set c0 : ℝ := (Real.exp (-t) / An n p (suppF β).card) ^ P.lam with hc0
  have hc0pos : 0 < c0 := Real.rpow_pos_of_pos (by positivity) _
  set G : (Fin n → ℝ) → ℝ≥0∞ := fun ε =>
    ∑ j ∈ Finset.Ioc ⌈32 * t / Real.log n⌉₊ (min (mn n p β t) (p - (suppF β).card)),
      ∑ J ∈ (suppF β)ᶜ.powersetCard j, ENNReal.ofReal ((Hfun P X β t J ε) ^ P.lam) with hG
  have hmemR : ∀ j ∈ Finset.Ioc ⌈32 * t / Real.log n⌉₊ (min (mn n p β t) (p - (suppF β).card)),
      1 ≤ j ∧ j ≤ mn n p β t ∧ j ≤ p - (suppF β).card := by
    intro j hj
    rw [Finset.mem_Ioc] at hj
    exact ⟨by omega, hj.2.trans (min_le_left _ _), hj.2.trans (min_le_right _ _)⟩
  have hdisj : ∀ j, ∀ J ∈ (suppF β)ᶜ.powersetCard j, Disjoint J (suppF β) := by
    intro j J hJ
    rw [Finset.mem_powersetCard] at hJ
    rw [Finset.disjoint_left]
    intro a haJ haS
    have := hJ.1 haJ
    rw [Finset.mem_compl] at this
    exact this haS
  have hmeas : ∀ J : Finset (Fin p),
      Measurable fun ε => ENNReal.ofReal ((Hfun P X β t J ε) ^ P.lam) := fun J =>
    ENNReal.measurable_ofReal.comp ((Hfun_measurable P X β t J).pow_const _)
  -- 1. inclusion
  have hsub : {ε | NoiseEv P n p X β t ε ∧ ¬ F2ev n p X β t ε} ⊆ {ε | ENNReal.ofReal c0 ≤ G ε} := by
    rintro ε ⟨hE, hF⟩
    show ENNReal.ofReal c0 ≤ G ε
    have hBFnn := BF_nonneg h hE
    have hBF : ∀ j ∈ Finset.Ioc ⌈32 * t / Real.log n⌉₊ (min (mn n p β t) (p - (suppF β).card)),
        ∀ J ∈ (suppF β)ᶜ.powersetCard j,
        ell (noiseData X β ε) (suppF β ∪ J) / ell (noiseData X β ε) (suppF β) ≤ Hfun P X β t J ε := by
      intro j hj J hJ
      obtain ⟨hj1', hjm, hjp⟩ := hmemR j hj
      have hJc : J.card = j := (Finset.mem_powersetCard.mp hJ).2
      exact BF_pointwise h hE (hdisj j J hJ) (by rw [hJc]; exact hj1')
        (by rw [hJc]; exact le_min hjm hjp)
    have hF' : ¬ (An n p (suppF β).card * Vsum (noiseData X β ε) (suppF β)
        ⌈32 * t / Real.log n⌉₊ (mn n p β t) ≤ Real.exp (-t)) := hF
    set V := Vsum (noiseData X β ε) (suppF β) ⌈32 * t / Real.log n⌉₊ (mn n p β t) with hVdef
    have hV : V = ∑ j ∈ Finset.Ioc ⌈32 * t / Real.log n⌉₊ (min (mn n p β t) (p - (suppF β).card)),
        ∑ J ∈ (suppF β)ᶜ.powersetCard j,
          ell (noiseData X β ε) (suppF β ∪ J) / ell (noiseData X β ε) (suppF β) := rfl
    have h1 : Real.exp (-t) / An n p (suppF β).card < V := by
      rw [div_lt_iff₀ hAnpos]; linarith [not_le.mp hF', mul_comm V (An n p (suppF β).card)]
    have h2 : c0 ≤ V ^ P.lam := Real.rpow_le_rpow (by positivity) h1.le hl0.le
    have hinner : ∀ j ∈ Finset.Ioc ⌈32 * t / Real.log n⌉₊ (min (mn n p β t) (p - (suppF β).card)),
        0 ≤ ∑ J ∈ (suppF β)ᶜ.powersetCard j,
          ell (noiseData X β ε) (suppF β ∪ J) / ell (noiseData X β ε) (suppF β) :=
      fun j _ => Finset.sum_nonneg fun J _ => hBFnn J
    have h3 : V ^ P.lam ≤ ∑ j ∈ Finset.Ioc ⌈32 * t / Real.log n⌉₊ (min (mn n p β t) (p - (suppF β).card)),
        (∑ J ∈ (suppF β)ᶜ.powersetCard j,
          ell (noiseData X β ε) (suppF β ∪ J) / ell (noiseData X β ε) (suppF β)) ^ P.lam := by
      rw [hV]; exact rpow_sum_le_sum_rpow' _ _ hinner hl0 hl1
    have h6 : c0 ≤ ∑ j ∈ Finset.Ioc ⌈32 * t / Real.log n⌉₊ (min (mn n p β t) (p - (suppF β).card)),
        ∑ J ∈ (suppF β)ᶜ.powersetCard j, (Hfun P X β t J ε) ^ P.lam := by
      refine h2.trans (h3.trans (Finset.sum_le_sum fun j hj => ?_))
      refine (rpow_sum_le_sum_rpow' _ _ (fun J _ => hBFnn J) hl0 hl1).trans ?_
      exact Finset.sum_le_sum fun J hJ =>
        Real.rpow_le_rpow (hBFnn J) (hBF j hj J hJ) hl0.le
    have hnn : ∀ j, ∀ J ∈ (suppF β)ᶜ.powersetCard j, 0 ≤ (Hfun P X β t J ε) ^ P.lam :=
      fun j J _ => Real.rpow_nonneg (Hfun_nonneg P X β t J ε) _
    have e : ENNReal.ofReal (∑ j ∈ Finset.Ioc ⌈32 * t / Real.log n⌉₊ (min (mn n p β t) (p - (suppF β).card)),
        ∑ J ∈ (suppF β)ᶜ.powersetCard j, (Hfun P X β t J ε) ^ P.lam) = G ε := by
      rw [ENNReal.ofReal_sum_of_nonneg (fun j _ => Finset.sum_nonneg (hnn j))]
      exact Finset.sum_congr rfl fun j _ => ENNReal.ofReal_sum_of_nonneg (hnn j)
    exact (ENNReal.ofReal_le_ofReal h6).trans e.le
  -- 2. measurability
  have hGm : Measurable G := by
    refine Finset.measurable_sum _ fun j _ => Finset.measurable_sum _ fun J _ => hmeas J
  -- 3. the integral
  have hint : ∫⁻ ε, G ε ∂(stdGaussPi n) ≤ ENNReal.ofReal
      (4 * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2) * Real.exp (-(4 * t))) := by
    have e1 : ∫⁻ ε, G ε ∂(stdGaussPi n) = ∑ j ∈ Finset.Ioc ⌈32 * t / Real.log n⌉₊
        (min (mn n p β t) (p - (suppF β).card)), ∑ J ∈ (suppF β)ᶜ.powersetCard j,
          ∫⁻ ε, ENNReal.ofReal ((Hfun P X β t J ε) ^ P.lam) ∂(stdGaussPi n) := by
      simp only [hG]
      rw [lintegral_finset_sum _ (fun j _ => Finset.measurable_sum _ fun J _ => hmeas J)]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [lintegral_finset_sum _ (fun J _ => hmeas J)]
    rw [e1]
    have e2 : ∀ j ∈ Finset.Ioc ⌈32 * t / Real.log n⌉₊ (min (mn n p β t) (p - (suppF β).card)),
        ∑ J ∈ (suppF β)ᶜ.powersetCard j, ∫⁻ ε, ENNReal.ofReal ((Hfun P X β t J ε) ^ P.lam) ∂(stdGaussPi n)
        ≤ ENNReal.ofReal (2 * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2) *
          ((j : ℝ) + 1) ^ (suppF β).card *
          ((8 * P.A + 4) ^ ((1 : ℝ) / 2) *
            ((min P.cD 1) ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 4))) ^ j) := by
      intro j hj
      obtain ⟨hj1', hjm, hjp⟩ := hmemR j hj
      calc _ ≤ ∑ J ∈ (suppF β)ᶜ.powersetCard j, ENNReal.ofReal ((kap X β J) ^ P.lam *
            (Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β ∪ J).card : ℝ) / 2))) :=
            Finset.sum_le_sum fun J _ => lintegral_Hfun h J
        _ = ENNReal.ofReal (∑ J ∈ (suppF β)ᶜ.powersetCard j, (kap X β J) ^ P.lam *
            (Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β ∪ J).card : ℝ) / 2))) := by
            rw [ENNReal.ofReal_sum_of_nonneg]
            intro J _
            have hA0 : 0 ≤ P.A := by linarith
            exact mul_nonneg (Real.rpow_nonneg (kap_nonneg X β J) _) (by positivity)
        _ ≤ _ := ENNReal.ofReal_le_ofReal (layer_total h hj1' hjm hjp)
    refine (Finset.sum_le_sum e2).trans ?_
    rw [← ENNReal.ofReal_sum_of_nonneg]
    · exact ENNReal.ofReal_le_ofReal (tau_sum h _)
    · intro j _
      have hA0 : 0 ≤ P.A := by linarith
      have hc : 0 ≤ min P.cD 1 := (lt_min P.hcD one_pos).le
      exact mul_nonneg (mul_nonneg (mul_nonneg (by positivity) (by positivity)) (by positivity))
        (pow_nonneg (mul_nonneg (by positivity)
          (mul_nonneg (Real.rpow_nonneg hc _) (by positivity))) _)
  -- 4. Markov and the final bound
  have hmk : stdGaussPi n {ε | ENNReal.ofReal c0 ≤ G ε} ≤
      (∫⁻ ε, G ε ∂(stdGaussPi n)) / ENNReal.ofReal c0 :=
    meas_ge_le_lintegral_div hGm.aemeasurable (ENNReal.ofReal_pos.2 hc0pos).ne' ENNReal.ofReal_ne_top
  have hinv : 1 / c0 ≤ An n p (suppF β).card * Real.exp t := by
    have hb : 1 ≤ An n p (suppF β).card * Real.exp t := by
      have := Real.one_le_exp (show 0 ≤ t by linarith [h.t_ge])
      nlinarith
    have e : Real.exp (-t) / An n p (suppF β).card = (An n p (suppF β).card * Real.exp t)⁻¹ := by
      rw [Real.exp_neg]; field_simp
    rw [hc0, e, Real.inv_rpow (by positivity), one_div, inv_inv]
    calc (An n p (suppF β).card * Real.exp t) ^ P.lam
        ≤ (An n p (suppF β).card * Real.exp t) ^ (1 : ℝ) :=
          Real.rpow_le_rpow_of_exponent_le hb hl1
      _ = _ := Real.rpow_one _
  have hfin : (4 * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2) *
      Real.exp (-(4 * t))) / c0 ≤ Real.exp (-t) := by
    have hT : 0 ≤ 4 * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2) *
        Real.exp (-(4 * t)) := by positivity
    rw [div_eq_mul_one_div]
    exact (mul_le_mul_of_nonneg_left hinv hT).trans (final_bound h)
  calc _ ≤ stdGaussPi n {ε | ENNReal.ofReal c0 ≤ G ε} := measure_mono hsub
    _ ≤ _ := hmk
    _ ≤ ENNReal.ofReal (4 * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2) *
          Real.exp (-(4 * t))) / ENNReal.ofReal c0 := ENNReal.div_le_div_right hint _
    _ = ENNReal.ofReal ((4 * Real.exp (3 * P.B / 2) * (8 * P.A + 4) ^ (((suppF β).card : ℝ) / 2) *
          Real.exp (-(4 * t))) / c0) := (ENNReal.ofReal_div_of_pos hc0pos).symm
    _ ≤ _ := ENNReal.ofReal_le_ofReal hfin

end SmcBvs.LX
