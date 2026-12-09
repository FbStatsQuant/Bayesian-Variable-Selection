import Mathlib

/-!
# `ε`-nets of the unit sphere (volumetric bound) and the net-to-sphere lemma

Source: `Theory_work/Wave3/W3-DIST/work/E_bridges/B2core.md`, Step 3 (l.67–99): a maximal
`ε`-separated subset of the unit sphere of a `d`-dimensional real normed space has at most
`(1 + 2/ε)^d` points and is an `ε`-net; with `ε = 1/10` this is `21^d`.  The balls of radius `ε/2`
around the net points are disjoint and lie in the ball of radius `1 + ε/2`; the Haar measure
`addHaar_ball_of_pos` scales as `r^d`.

The deterministic step (`net_lower`, `quad_lower_of_net`) shows that control of `‖T ξ‖²` in
`[4/5, 2]` on a `1/10`-net gives `‖T ξ‖² ≥ 1/2` on the whole unit sphere (the source's constants:
`√(4/5) − √2/9 = 0.7373… > √(1/2)`).
-/

set_option linter.unusedSectionVars false
noncomputable section
open MeasureTheory Metric Module

namespace SmcBvs

section Packing

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- Volumetric packing bound (`B2core.md` l.67–70): an `ε`-separated finite subset of the unit
sphere has at most `(1 + 2/ε)^d` points, `d = dim E`. -/
lemma card_separated_le {ε : ℝ} (hε : 0 < ε) (S : Finset E) (hS : ∀ x ∈ S, ‖x‖ = 1)
    (hsep : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ε < ‖x - y‖) :
    (S.card : ℝ) ≤ (1 + 2 / ε) ^ (finrank ℝ E) := by
  borelize E
  let μ : Measure E := (Module.finBasis ℝ E).addHaar
  have : μ.IsAddHaarMeasure := inferInstance
  set d := finrank ℝ E with hd
  set V : ENNReal := μ (ball (0 : E) 1) with hV
  have hV0 : V ≠ 0 := (measure_ball_pos μ (0 : E) one_pos).ne'
  have hVt : V ≠ ⊤ := (measure_ball_lt_top (μ := μ)).ne
  have hε2 : 0 < ε / 2 := by positivity
  have hdisj : (S : Set E).PairwiseDisjoint fun x => ball x (ε / 2) := by
    intro x hx y hy hxy
    rw [Function.onFun, Set.disjoint_left]
    intro z hzx hzy
    have h1 := hsep x hx y hy hxy
    have h2 : ‖x - y‖ ≤ dist z x + dist z y := by
      rw [← dist_eq_norm, dist_comm z x]; exact dist_triangle x z y
    have h3 := mem_ball.mp hzx
    have h4 := mem_ball.mp hzy
    linarith
  have hsub : (⋃ x ∈ S, ball x (ε / 2)) ⊆ ball (0 : E) (1 + ε / 2) := by
    intro z hz
    simp only [Set.mem_iUnion] at hz
    obtain ⟨x, hx, hzx⟩ := hz
    rw [mem_ball] at hzx ⊢
    rw [dist_eq_norm] at hzx ⊢
    have := hS x hx
    calc ‖z - 0‖ = ‖(z - x) + x‖ := by simp
      _ ≤ ‖z - x‖ + ‖x‖ := norm_add_le _ _
      _ < 1 + ε / 2 := by linarith
  have hmeas : ∀ x ∈ S, MeasurableSet (ball x (ε / 2)) := fun x _ => measurableSet_ball
  have h1 : μ (⋃ x ∈ S, ball x (ε / 2)) = ∑ x ∈ S, μ (ball x (ε / 2)) :=
    measure_biUnion_finset hdisj hmeas
  have h2 : ∀ x ∈ S, μ (ball x (ε / 2)) = ENNReal.ofReal ((ε / 2) ^ d) * V := fun x _ =>
    Measure.addHaar_ball_of_pos μ x hε2
  have h3 : μ (⋃ x ∈ S, ball x (ε / 2)) ≤ ENNReal.ofReal ((1 + ε / 2) ^ d) * V := by
    refine (measure_mono hsub).trans ?_
    rw [Measure.addHaar_ball_of_pos μ _ (by positivity)]
  rw [h1, Finset.sum_congr rfl h2, Finset.sum_const, nsmul_eq_mul] at h3
  rw [← mul_assoc] at h3
  have h4 := (ENNReal.mul_le_mul_iff_left hV0 hVt).mp h3
  have h5 : (S.card : ℝ) * (ε / 2) ^ d ≤ (1 + ε / 2) ^ d := by
    have : ENNReal.ofReal ((S.card : ℝ) * (ε / 2) ^ d) ≤ ENNReal.ofReal ((1 + ε / 2) ^ d) := by
      rw [ENNReal.ofReal_mul (Nat.cast_nonneg _), ENNReal.ofReal_natCast]; exact h4
    exact (ENNReal.ofReal_le_ofReal_iff (by positivity)).mp this
  have h6 : (1 + 2 / ε) ^ d = (1 + ε / 2) ^ d / (ε / 2) ^ d := by
    rw [← div_pow]; congr 1; field_simp; ring
  rw [h6, le_div_iff₀ (by positivity)]
  exact h5

/-- A maximal separated subset of the unit sphere is an `ε`-net of at most `(1+2/ε)^d` points
(`B2core.md` l.67–70). -/
theorem exists_net {ε : ℝ} (hε : 0 < ε) :
    ∃ N : Finset E, (∀ x ∈ N, ‖x‖ = 1) ∧ (∀ x : E, ‖x‖ = 1 → ∃ y ∈ N, ‖x - y‖ ≤ ε) ∧
      (N.card : ℝ) ≤ (1 + 2 / ε) ^ (finrank ℝ E) := by
  classical
  let good : Finset E → Prop := fun S =>
    (∀ x ∈ S, ‖x‖ = 1) ∧ ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ε < ‖x - y‖
  set B : ℕ := ⌈(1 + 2 / ε) ^ (finrank ℝ E)⌉₊ with hB
  have hbdd : BddAbove {k | ∃ S, good S ∧ S.card = k} := by
    refine ⟨B, ?_⟩
    rintro k ⟨S, hS, rfl⟩
    have := card_separated_le hε S hS.1 hS.2
    exact_mod_cast this.trans (Nat.le_ceil _)
  have hne : {k | ∃ S, good S ∧ S.card = k}.Nonempty :=
    ⟨0, ∅, ⟨by simp, by simp⟩, rfl⟩
  obtain ⟨N, hN, hNc⟩ := Nat.sSup_mem hne hbdd
  refine ⟨N, hN.1, ?_, card_separated_le hε N hN.1 hN.2⟩
  intro x hx
  by_contra hcon
  push Not at hcon
  have hxN : x ∉ N := fun h => by
    have := hcon x h; simp at this; linarith
  have hgood : good (insert x N) := by
    refine ⟨?_, ?_⟩
    · intro y hy
      rcases Finset.mem_insert.mp hy with rfl | hy
      · exact hx
      · exact hN.1 y hy
    · intro y hy z hz hyz
      rcases Finset.mem_insert.mp hy with h1 | h1 <;> rcases Finset.mem_insert.mp hz with h2 | h2
      · exact absurd (h1.trans h2.symm) hyz
      · rw [h1]; exact hcon z h2
      · rw [h2, norm_sub_rev]; exact hcon y h1
      · exact hN.2 y h1 z h2 hyz
  have hle : (insert x N).card ≤ sSup {k | ∃ S, good S ∧ S.card = k} :=
    le_csSup hbdd ⟨_, hgood, rfl⟩
  rw [Finset.card_insert_of_notMem hxN, hNc] at hle
  omega

end Packing

section NetToSphere

variable {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup H] [NormedSpace ℝ H]

/-- **Net-to-sphere** (`B2core.md` Step 3, "Deterministic step", l.85–99): if `‖T y‖² ∈ [4/5, 2]` at
every point `y` of a `1/10`-net of the unit sphere, then `‖T x‖² ≥ 1/2` on the whole unit sphere.
The source's chain: `‖T‖ ≤ √2/(1−ε)` and `‖T x‖ ≥ √(4/5) − ε√2/(1−ε) = 0.7373… ` (here with the
rational bounds `√2 ≤ 1.4143`, `√(4/5) ≥ 0.894`, giving `‖Tx‖ ≥ 0.7368`, `‖Tx‖² ≥ 0.5429`). -/
theorem net_lower (T : E →ₗ[ℝ] H) (P : E → Prop)
    (hcov : ∀ x : E, ‖x‖ = 1 → ∃ y, P y ∧ ‖x - y‖ ≤ 1 / 10)
    (hbd : ∀ y, P y → 4 / 5 ≤ ‖T y‖ ^ 2 ∧ ‖T y‖ ^ 2 ≤ 2) :
    ∀ x : E, ‖x‖ = 1 → 1 / 2 ≤ ‖T x‖ ^ 2 := by
  let Tc : E →L[ℝ] H := LinearMap.toContinuousLinearMap T
  have hTc : ∀ z, Tc z = T z := fun z => rfl
  set K : ℝ := ‖Tc‖ with hK
  have hK0 : 0 ≤ K := norm_nonneg _
  have hbnd : ∀ z : E, ‖T z‖ ≤ K * ‖z‖ := fun z => by
    rw [← hTc]; exact Tc.le_opNorm z
  have hy_up : ∀ y, P y → ‖T y‖ ≤ 14143 / 10000 := by
    intro y hy
    have h := (hbd y hy).2
    have h0 : 0 ≤ ‖T y‖ := norm_nonneg _
    by_contra hc
    push Not at hc
    nlinarith
  have hup : ∀ x : E, ‖x‖ = 1 → ‖T x‖ ≤ 14143 / 10000 + K / 10 := by
    intro x hx
    obtain ⟨y, hy, hxy⟩ := hcov x hx
    have h1 : T x = T y + T (x - y) := by rw [map_sub]; abel_nf
    have h2 : ‖T (x - y)‖ ≤ K / 10 := by
      refine (hbnd _).trans ?_
      calc K * ‖x - y‖ ≤ K * (1 / 10) := mul_le_mul_of_nonneg_left hxy hK0
        _ = K / 10 := by ring
    calc ‖T x‖ = ‖T y + T (x - y)‖ := by rw [← h1]
      _ ≤ ‖T y‖ + ‖T (x - y)‖ := norm_add_le _ _
      _ ≤ _ := add_le_add (hy_up y hy) h2
  have hKle : K ≤ 14143 / 10000 + K / 10 :=
    ContinuousLinearMap.opNorm_le_of_unit_norm (by positivity) (fun x hx => by
      rw [hTc]; exact hup x hx)
  have hK2 : K ≤ 15715 / 10000 := by linarith
  intro x hx
  obtain ⟨y, hy, hxy⟩ := hcov x hx
  have h2 : ‖T (y - x)‖ ≤ K / 10 := by
    refine (hbnd _).trans ?_
    rw [norm_sub_rev] at hxy
    calc K * ‖y - x‖ ≤ K * (1 / 10) := mul_le_mul_of_nonneg_left hxy hK0
      _ = K / 10 := by ring
  have h3 : ‖T y‖ ≤ ‖T x‖ + ‖T (y - x)‖ := by
    calc ‖T y‖ = ‖T x + T (y - x)‖ := by rw [← map_add]; congr 1; abel_nf
      _ ≤ _ := norm_add_le _ _
  have hlo := (hbd y hy).1
  have hb0 : 0 ≤ ‖T y‖ := norm_nonneg _
  have hb : 894 / 1000 ≤ ‖T y‖ := by
    by_contra hc
    push Not at hc
    nlinarith
  have hx1 : 73685 / 100000 ≤ ‖T x‖ := by linarith
  nlinarith

/-- **Form-level net-to-sphere** (`B2core.md` Steps 1–3).  `F` realises the population form,
`‖F v‖² = Q(v)`, and `Aemp` the empirical one, `‖Aemp v‖² = Q̂(v)`.  If the empirical form vanishes on
`ker F` (Step 1), the net `Nv` covers the `F`-sphere within `1/10`, and `Q̂ ∈ [4/5, 2]` on `Nv`,
then `Q̂ ≥ ½ Q` everywhere. -/
theorem quad_lower_of_net {V G H : Type*} [AddCommGroup V] [Module ℝ V]
    [NormedAddCommGroup G] [NormedSpace ℝ G] [FiniteDimensional ℝ G]
    [NormedAddCommGroup H] [NormedSpace ℝ H]
    (F : V →ₗ[ℝ] G) (Aemp : V →ₗ[ℝ] H) (hker : ∀ v, F v = 0 → Aemp v = 0)
    (Nv : Finset V)
    (hcov : ∀ v : V, ‖F v‖ = 1 → ∃ v₀ ∈ Nv, ‖F v - F v₀‖ ≤ 1 / 10)
    (hbd : ∀ v₀ ∈ Nv, 4 / 5 ≤ ‖Aemp v₀‖ ^ 2 ∧ ‖Aemp v₀‖ ^ 2 ≤ 2) :
    ∀ v : V, 1 / 2 * ‖F v‖ ^ 2 ≤ ‖Aemp v‖ ^ 2 := by
  classical
  -- the subspace `R = range F` and a linear right inverse of `F` onto it
  obtain ⟨σ, hσ⟩ := F.rangeRestrict.exists_rightInverse_of_surjective
    (LinearMap.range_rangeRestrict F)
  have hFσ : ∀ y : LinearMap.range F, F (σ y) = y := fun y => by
    have := LinearMap.congr_fun hσ y
    simpa using congrArg Subtype.val this
  have hAσ : ∀ (v : V), Aemp v = Aemp (σ ⟨F v, LinearMap.mem_range_self F v⟩) := by
    intro v
    have : F (v - σ ⟨F v, LinearMap.mem_range_self F v⟩) = 0 := by
      rw [map_sub, hFσ]; simp
    have h := hker _ this
    rw [map_sub] at h
    exact sub_eq_zero.mp h
  let T : LinearMap.range F →ₗ[ℝ] H := Aemp ∘ₗ σ
  have hnet := net_lower T (fun y => ∃ v₀ ∈ Nv, (y : G) = F v₀)
    (by
      intro x hx
      obtain ⟨v, hv⟩ := x.2
      have hxn : ‖F v‖ = 1 := by rw [hv]; exact hx
      obtain ⟨v₀, hv₀, hd⟩ := hcov v hxn
      refine ⟨⟨F v₀, LinearMap.mem_range_self F v₀⟩, ⟨v₀, hv₀, rfl⟩, ?_⟩
      show ‖(x : G) - F v₀‖ ≤ 1 / 10
      rw [← hv]; exact hd)
    (by
      rintro y ⟨v₀, hv₀, hy⟩
      have : T y = Aemp v₀ := by
        have h := hker (σ y - v₀) (by rw [map_sub, hFσ, hy]; simp)
        rw [map_sub] at h
        exact sub_eq_zero.mp h
      rw [this]; exact hbd v₀ hv₀)
  intro v
  set y : LinearMap.range F := ⟨F v, LinearMap.mem_range_self F v⟩ with hy
  have hAv : Aemp v = T y := hAσ v
  have hyn : ‖y‖ = ‖F v‖ := rfl
  rw [hAv, ← hyn]
  rcases (norm_nonneg y).eq_or_lt with h0 | hpos
  · rw [← h0]; simp
  · have hu : ‖(‖y‖⁻¹) • y‖ = 1 := by
      rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hpos.ne']
    have h := hnet _ hu
    rw [map_smul, norm_smul, norm_inv, norm_norm, mul_pow, inv_pow] at h
    have hp2 : 0 < ‖y‖ ^ 2 := by positivity
    rw [← sub_nonneg] at h ⊢
    have : ‖T y‖ ^ 2 - 1 / 2 * ‖y‖ ^ 2 = ‖y‖ ^ 2 * ((‖y‖ ^ 2)⁻¹ * ‖T y‖ ^ 2 - 1 / 2) := by
      field_simp
    rw [this]
    exact mul_nonneg hp2.le h

/-- The net in the coordinates of `V` (`B2core.md` l.67–70): for a linear `F : V → G` into a
finite-dimensional normed space, a finite `Nv ⊆ V` with `‖F v₀‖ = 1`, which `1/10`-covers the
`F`-sphere, and `|Nv| ≤ 21^{dim V}`. -/
theorem exists_net_linear {V G : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]
    [NormedAddCommGroup G] [NormedSpace ℝ G] [FiniteDimensional ℝ G] (F : V →ₗ[ℝ] G) :
    ∃ Nv : Finset V, (∀ v₀ ∈ Nv, ‖F v₀‖ = 1) ∧
      (∀ v : V, ‖F v‖ = 1 → ∃ v₀ ∈ Nv, ‖F v - F v₀‖ ≤ 1 / 10) ∧
      (Nv.card : ℝ) ≤ 21 ^ (finrank ℝ V) := by
  classical
  obtain ⟨N, hN1, hNcov, hNcard⟩ := exists_net (E := LinearMap.range F) (ε := 1 / 10) (by norm_num)
  have hpre : ∀ y : LinearMap.range F, ∃ v, F v = y := fun y => y.2
  choose pre hpre using hpre
  refine ⟨N.image pre, ?_, ?_, ?_⟩
  · intro v₀ hv₀
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hv₀
    rw [hpre y]; exact hN1 y hy
  · intro v hv
    obtain ⟨y, hy, hd⟩ := hNcov ⟨F v, LinearMap.mem_range_self F v⟩ hv
    refine ⟨pre y, Finset.mem_image_of_mem _ hy, ?_⟩
    rw [hpre y]; exact hd
  · have h1 : ((N.image pre).card : ℝ) ≤ N.card := by exact_mod_cast Finset.card_image_le
    have h2 : finrank ℝ (LinearMap.range F) ≤ finrank ℝ V := LinearMap.finrank_range_le F
    have h3 : (1 + 2 / (1 / 10 : ℝ)) = 21 := by norm_num
    rw [h3] at hNcard
    refine h1.trans (hNcard.trans ?_)
    exact pow_le_pow_right₀ (by norm_num) h2

end NetToSphere

end SmcBvs
