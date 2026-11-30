import SmcBvs.Dist.LemmaX.NoiseAux2

/-!
# Lemma X §2 (X1): the noise event `𝓔_t` and its consequences (E1)–(E4)

Source: `X.md` §1 (Lemma V(a), l.80–97, used inside the proofs below) and §2 (l.99–125). Unit noise `σ = 1`,
`z = e`, `e = Uᵀε`; every `e`-quantity is stated with `ε` through the centring `C` (see `Contrast.lean`):
`‖e‖² = ‖Cε‖²`, `‖P_T e‖² = ‖P_T ε‖²` (`col X_{c,T} ⊆ 1^⊥`), `eᵀ(I−M_S)μ_c = εᵀ(I−M_S)μ` (`(I−M_S)μ ∈ 1^⊥`).

* `NoiseEv` = (N1) ∧ (N2) ∧ (N3); `noise_prob`: `P(𝓔_tᶜ) ≤ 5e^{−t}` (X.md l.108–112).
* `NoiseCons` = (E1)–(E4); `noise_consequences`: deterministic, on `𝓔_t`, `n ≥ n₀` (X.md l.114–125).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

/-- **The noise event `𝓔_t`** (X.md l.101–107; `σ = 1`):
(N1) `|‖e‖² − N| ≤ 2√(Nt) + 2t`;
(N2) `‖P_T e‖² ≤ C_A′ |T| log n + 4t` for all `T ⊆ [p]`, `1 ≤ |T| ≤ min(p, m_n(t) + s₀)`;
(N3) `|eᵀ(I − M_S)μ_c| ≤ √(2 x_{|S|} L_S)` for all `S ⊆ [p]`, `|S| ≤ m_n(t)` (`S = ∅` included). -/
structure NoiseEv (P : Par) (n p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (t : ℝ)
    (ε : Fin n → ℝ) : Prop where
  N1 : |(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)| ≤ 2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t
  N2 : ∀ T : Finset (Fin p), 1 ≤ T.card → T.card ≤ min p (mn n p β t + supSize β) →
    projSq (Aof (DX X) T) ε ≤ P.CAp * T.card * Real.log n + 4 * t
  N3 : ∀ S : Finset (Fin p), S.card ≤ mn n p β t →
    |ε ⬝ᵥ ((1 - Msmooth n (Aof (DX X) S)) *ᵥ muVec (DX X) β)|
      ≤ Real.sqrt (2 * xk p t S.card * Lpop X β S)

/-- **`P(𝓔_tᶜ) ≤ 5e^{−t}`** (X.md l.108–112): (N1) by (F1) [`laurentMassart_upper/lower`], (N2) by (F2)
[`lem_chi_a`, `chiSqMgf_proj`] with a union bound, (N3) by (F3) [`gaussianReal_abs_gt_le_sigma`]
with a union bound. Outer measure. **Sorry.** -/
theorem noise_prob {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) :
    stdGaussPi n {ε | ¬ NoiseEv P n p X β t ε} ≤ ENNReal.ofReal (5 * Real.exp (-t)) := by
  have hn9 := h.nine_le
  have hlogn := h.log_ge
  have ht16 := h.t_ge
  have ht : 0 < t := by linarith
  have hp1 : 1 ≤ p := by have := h.two_le_p; omega
  have hlogp := h.log_p_le
  have hlogp0 : 0 ≤ Real.log p := Real.log_natCast_nonneg p
  have hA := P.hA
  -- (N2) per-model bound
  set E2 : Finset (Fin p) → Set (Fin n → ℝ) := fun T =>
    {ε | 1 ≤ T.card ∧ T.card ≤ min p (mn n p β t + supSize β) ∧
      P.CAp * T.card * Real.log n + 4 * t < projSq (Aof (DX X) T) ε} with hE2
  have hE2b : ∀ T : Finset (Fin p), stdGaussPi n (E2 T) ≤
      ENNReal.ofReal (1 * Real.exp (-((T.card : ℝ) * (Real.log p + 1) + t))) := by
    intro T
    by_cases hc : 1 ≤ T.card ∧ T.card ≤ min p (mn n p β t + supSize β)
    · have hx : 0 ≤ (T.card : ℝ) * (Real.log p + 1) + t := by positivity
      have hsub : E2 T ⊆ {ε | 2 * (Fintype.card T : ℝ) * Real.log 2 + 4 * ((T.card : ℝ) * (Real.log p + 1) + t)
          ≤ projSq (Aof (DX X) T) ε} := by
        intro ε hε
        obtain ⟨_, _, hε⟩ := hε
        simp only [Set.mem_setOf_eq, Fintype.card_coe]
        have hl2 : Real.log 2 ≤ 1 := by
          have := Real.log_two_lt_d9; linarith
        have hk : (0 : ℝ) ≤ T.card := Nat.cast_nonneg _
        have : 2 * Real.log 2 + 4 * Real.log p + 4 ≤ P.CAp * Real.log n := by
          unfold Par.CAp; nlinarith
        nlinarith
      calc stdGaussPi n (E2 T) ≤ _ := measure_mono hsub
        _ ≤ ENNReal.ofReal (Real.exp (-((T.card : ℝ) * (Real.log p + 1) + t))) := projSq_tail _ hx
        _ = _ := by rw [one_mul]
    · have : E2 T = ∅ := by
        ext ε; simp only [hE2, Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false]
        intro ⟨h1, h2, _⟩; exact hc ⟨h1, h2⟩
      rw [this]; simp
  -- (N3) per-model bound
  set E3 : Finset (Fin p) → Set (Fin n → ℝ) := fun S =>
    {ε | S.card ≤ mn n p β t ∧ ¬ |ε ⬝ᵥ ((1 - Msmooth n (Aof (DX X) S)) *ᵥ muVec (DX X) β)|
      ≤ Real.sqrt (2 * xk p t S.card * Lpop X β S)} with hE3
  have hE3b : ∀ S : Finset (Fin p), stdGaussPi n (E3 S) ≤
      ENNReal.ofReal ((2 * Real.exp (-1)) * Real.exp (-((S.card : ℝ) * (Real.log p + 1) + t))) := by
    intro S
    by_cases hc : S.card ≤ mn n p β t
    · have hx0 : 0 ≤ xk p t S.card := by unfold xk; positivity
      have hsub : E3 S ⊆ {ε | ¬ |ε ⬝ᵥ ((1 - Msmooth n (Aof (DX X) S)) *ᵥ muVec (DX X) β)|
          ≤ Real.sqrt (2 * xk p t S.card * Lpop X β S)} := fun ε hε => hε.2
      calc stdGaussPi n (E3 S) ≤ _ := measure_mono hsub
        _ ≤ ENNReal.ofReal (2 * Real.exp (-xk p t S.card)) :=
            tail_N3 (by omega) (Aof (DX X) S) (muVec (DX X) β) hx0 (le_refl _)
        _ = _ := by
            congr 1
            unfold xk
            rw [show -((S.card : ℝ) * (Real.log p + 1) + t + 1)
              = -1 + -((S.card : ℝ) * (Real.log p + 1) + t) by ring, Real.exp_add]
            ring
    · have : E3 S = ∅ := by
        ext ε; simp only [hE3, Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false]
        intro ⟨h1, _⟩; exact hc h1
      rw [this]; simp
  -- union
  have hsub : {ε | ¬ NoiseEv P n p X β t ε} ⊆
      ({ε | ¬ (|(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)|
        ≤ 2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t)} ∪ ⋃ T, E2 T) ∪ ⋃ S, E3 S := by
    intro ε hε
    by_contra hcon
    simp only [Set.mem_union, Set.mem_iUnion, Set.mem_setOf_eq, not_or, not_not, not_exists] at hcon
    obtain ⟨⟨h1, h2⟩, h3⟩ := hcon
    apply hε
    refine ⟨h1, fun T hT1 hT2 => ?_, fun S hS => ?_⟩
    · have := h2 T
      simp only [hE2, Set.mem_setOf_eq, not_and, not_lt] at this
      exact this hT1 hT2
    · have := h3 S
      simp only [hE3, Set.mem_setOf_eq, not_and, not_not] at this
      exact this hS
  have hr := Real.exp_one_gt_d9
  have hr1 : Real.exp (-1) ≤ 2 / 5 := by
    rw [Real.exp_neg, inv_le_comm₀ (Real.exp_pos _) (by norm_num)]
    norm_num; linarith
  have hr0 : 0 < Real.exp (-1) := Real.exp_pos _
  have hden : 0 < 1 - Real.exp (-1) := by linarith
  have hS2 := sum_card_le hp1 1 t (by norm_num)
  have hS3 := sum_card_le hp1 (2 * Real.exp (-1)) t (by positivity)
  calc stdGaussPi n {ε | ¬ NoiseEv P n p X β t ε}
      ≤ stdGaussPi n (({ε | ¬ (|(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)|
        ≤ 2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t)} ∪ ⋃ T, E2 T) ∪ ⋃ S, E3 S) := measure_mono hsub
    _ ≤ (stdGaussPi n {ε | ¬ (|(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)|
        ≤ 2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t)} + ∑ T, stdGaussPi n (E2 T))
        + ∑ S, stdGaussPi n (E3 S) := by
        refine (measure_union_le _ _).trans (add_le_add ((measure_union_le _ _).trans
          (add_le_add le_rfl (measure_iUnion_fintype_le _ _))) (measure_iUnion_fintype_le _ _))
    _ ≤ (ENNReal.ofReal (2 * Real.exp (-t)) + ∑ T : Finset (Fin p), ENNReal.ofReal
          (1 * Real.exp (-((T.card : ℝ) * (Real.log p + 1) + t))))
        + ∑ S : Finset (Fin p), ENNReal.ofReal ((2 * Real.exp (-1)) *
          Real.exp (-((S.card : ℝ) * (Real.log p + 1) + t))) :=
        add_le_add (add_le_add (tail_N1 (by omega) ht) (Finset.sum_le_sum fun T _ => hE2b T))
          (Finset.sum_le_sum fun S _ => hE3b S)
    _ = ENNReal.ofReal ((2 * Real.exp (-t) + ∑ T : Finset (Fin p),
          1 * Real.exp (-((T.card : ℝ) * (Real.log p + 1) + t)))
        + ∑ S : Finset (Fin p), (2 * Real.exp (-1)) *
          Real.exp (-((S.card : ℝ) * (Real.log p + 1) + t))) := by
        rw [ENNReal.ofReal_add, ENNReal.ofReal_add, ENNReal.ofReal_sum_of_nonneg,
          ENNReal.ofReal_sum_of_nonneg]
        all_goals first
          | (intro i _; positivity)
          | positivity
          | (exact Finset.sum_nonneg fun i _ => by positivity)
          | (exact add_nonneg (by positivity) (Finset.sum_nonneg fun i _ => by positivity))
    _ ≤ ENNReal.ofReal (5 * Real.exp (-t)) := by
        apply ENNReal.ofReal_le_ofReal
        have he := Real.exp_pos (-t)
        have key : 1 / (1 - Real.exp (-1)) * (1 + 2 * Real.exp (-1)) ≤ 3 := by
          rw [one_div, inv_mul_le_iff₀ hden]; nlinarith
        nlinarith [mul_nonneg he.le (sub_nonneg.2 key)]

/-- **The consequences (E1)–(E4)** of `𝓔_t` (X.md l.114–125), for the noise data `D = noiseData X β ε`
(response units; `ν = a₀ + n/2`, `Q_S := Q^c_S = Qc D S`, `S₀ = supp β`, `b = b₀ s_y²`):
* (E1) `‖e‖² ∈ N[1 − ε₁, 1 + ε₁]`;
* (E2) `1/2 ≤ s_y² ≤ 2(M + 1)` (so `𝓔_t ⊆ 𝓑_n` and `2b ≤ b̄`);
* (E3) for `J ∩ S₀ = ∅`, `1 ≤ |J| ≤ min(m_n(t), p − s₀)`, `S = S₀ ∪ J`: `Q_S > 0` and `ν/Q_S ≤ (1 + ε₃)/2`;
* (E4) for `S ∈ Ω`, `|S| ≤ d_t`: `‖P_S e‖² ≤ C_P t` and `x_{|S|} ≤ C_x t`. -/
structure NoiseCons (P : Par) (n p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (t : ℝ)
    (ε : Fin n → ℝ) : Prop where
  E1 : |(eC ε ⬝ᵥ eC ε) / ((n : ℝ) - 1) - 1| ≤ eps1 n t
  E2 : 1 / 2 ≤ sy (noiseData X β ε) ^ 2 ∧ sy (noiseData X β ε) ^ 2 ≤ 2 * (P.M + 1)
  E3 : ∀ J : Finset (Fin p), Disjoint J (suppF β) → 1 ≤ J.card →
    J.card ≤ min (mn n p β t) (p - supSize β) →
    0 < Qc (noiseData X β ε) (suppF β ∪ J) ∧
      nuPost n / Qc (noiseData X β ε) (suppF β ∪ J) ≤ (1 + eps3 P n t) / 2
  E4 : ∀ S ∈ Omega (noiseData X β ε), S.card ≤ dt n (supSize β) t →
    projSq (Aof (DX X) S) ε ≤ P.CP * t ∧ xk p t S.card ≤ P.Cx * t

section Cons

variable {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ} {ε : Fin n → ℝ}

/-- The `n₀` bounds (b), (c) at the given `t` (`t ∈ (0, √n]`). -/
theorem Setting.nbounds (h : Setting P n p X β t) :
    eps1 n t + 12 * t / ((n : ℝ) - 1) ≤ 1 / 2 ∧ eps2 P n t < 1 ∧ eps3 P n t ≤ 1 / (8 * P.A + 2) ∧
      P.bbar + P.B + ((n : ℝ) - 1) * (1 + eps1 n t) ≤ 2 * ((n : ℝ) - 1) ∧ t ≤ 8 * n / P.Lam :=
  (P.n0_spec h.n0_le).2.1 t (by linarith [h.t_ge]) h.t_hi

theorem abs_div_sub_one_le {N e2 t : ℝ} (hN : 0 < N) (ht : 0 ≤ t)
    (h : |e2 - N| ≤ 2 * Real.sqrt (N * t) + 2 * t) :
    |e2 / N - 1| ≤ 2 * Real.sqrt (t / N) + 2 * t / N := by
  have hsq : Real.sqrt (t / N) = Real.sqrt (N * t) / N := by
    have : t / N = (N * t) / N ^ 2 := by field_simp
    rw [this, Real.sqrt_div (by positivity), Real.sqrt_sq hN.le]
  rw [hsq]
  have : e2 / N - 1 = (e2 - N) / N := by field_simp
  rw [this, abs_div, abs_of_pos hN, div_le_iff₀ hN]
  have : (2 * (Real.sqrt (N * t) / N) + 2 * t / N) * N = 2 * Real.sqrt (N * t) + 2 * t := by
    field_simp
  rw [this]; exact h

theorem noise_E1 (h : Setting P n p X β t) (hE : NoiseEv P n p X β t ε) :
    |(eC ε ⬝ᵥ eC ε) / ((n : ℝ) - 1) - 1| ≤ eps1 n t := by
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by
    have : (9 : ℝ) ≤ n := by exact_mod_cast h.nine_le
    linarith
  have := abs_div_sub_one_le hN (by linarith [h.t_ge]) hE.N1
  unfold eps1; exact this

/-- (E2): `1/2 ≤ s_y² ≤ 2(M+1)` (X.md §2 (E2), re-derived in squared form). -/
theorem noise_E2 (h : Setting P n p X β t) (hE : NoiseEv P n p X β t ε) :
    1 / 2 ≤ sy (noiseData X β ε) ^ 2 ∧ sy (noiseData X β ε) ^ 2 ≤ 2 * (P.M + 1) := by
  have hn9 : (9 : ℝ) ≤ n := by exact_mod_cast h.nine_le
  have hn9' := h.nine_le
  have hn1 : 1 ≤ n := by omega
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have ht128 := h.t_ge
  have hM := P.hM
  set N : ℝ := (n : ℝ) - 1 with hNd
  set D := noiseData X β ε with hD
  set μ := muVec (DX X) β with hμ
  set e2 := eC ε ⬝ᵥ eC ε with he2
  set m2 := μ ⬝ᵥ μ with hm2
  have hm2n : 0 ≤ m2 := dotProduct_self_nonneg' μ
  have hm2le : m2 ≤ n * P.M := by
    have := h.mu_le
    simpa [hm2, dotProduct, sq] using this
  -- `N sy² = m2 + 2 μ·ε + e2`
  have hsy := sy_sq_eq (by omega : 2 ≤ n) D
  have hy : ycen D = fun i => μ i + eC ε i := ycen_noise X β ε
  have hμe : μ ⬝ᵥ eC ε = μ ⬝ᵥ ε := by
    have h1 : eC ε = ε - ((∑ k, ε k) / n) • (fun _ => (1 : ℝ)) := by funext i; simp [eC]
    rw [h1, dotProduct_sub, dotProduct_smul]
    have : μ ⬝ᵥ (fun _ => (1 : ℝ)) = 0 := by
      simpa [dotProduct] using muVec_sum hn1 X β
    rw [this]; simp
  have hdot : ycen D ⬝ᵥ ycen D = m2 + 2 * (μ ⬝ᵥ ε) + e2 := by
    rw [hy]
    simp only [dotProduct, Pi.add_apply, add_mul, mul_add, Finset.sum_add_distrib]
    have h2 : ∑ i, eC ε i * μ i = ∑ i, μ i * eC ε i := Finset.sum_congr rfl fun i _ => mul_comm _ _
    have h3 : ∑ i, μ i * eC ε i = ∑ i, μ i * ε i := by simpa [dotProduct] using hμe
    simp only [hm2, he2, dotProduct]
    rw [h2, h3]; ring
  have hNsy : N * sy D ^ 2 = m2 + 2 * (μ ⬝ᵥ ε) + e2 := by
    rw [hsy, hdot]
    change N * ((m2 + 2 * (μ ⬝ᵥ ε) + e2) / N) = _
    field_simp
  -- `|μ·ε| ≤ √(2 (t+1) m2)` from (N3) at `S = ∅`
  have hN3 := hE.N3 ∅ (by simp)
  haveI : IsEmpty ((∅ : Finset (Fin p))) := inferInstance
  rw [Msmooth_isEmpty] at hN3
  simp only [sub_zero, Matrix.one_mulVec] at hN3
  have hL : Lpop X β ∅ = m2 := by
    unfold Lpop; rw [Qscore_isEmpty]
  rw [hL, dotProduct_comm] at hN3
  have hxk : xk p t (∅ : Finset (Fin p)).card = t + 1 := by simp [xk]
  rw [hxk] at hN3
  set q := |μ ⬝ᵥ ε| with hq
  have hq0 : 0 ≤ q := abs_nonneg _
  have hq2 : q ^ 2 ≤ 2 * (t + 1) * m2 := by
    exact (Real.le_sqrt hq0 (mul_nonneg (by linarith) hm2n)).1 hN3
  have hq2' : q ^ 2 ≤ 4 * t * m2 := by nlinarith
  have hA1 : 2 * q ≤ m2 + 4 * t := by
    nlinarith [sq_nonneg (m2 - 4 * t), sq_nonneg (2 * q - m2 - 4 * t)]
  have hA2 : 2 * q ≤ m2 / 3 + 12 * t := by
    nlinarith [sq_nonneg (m2 / 3 - 12 * t), sq_nonneg (2 * q - m2 / 3 - 12 * t)]
  have hμε : |μ ⬝ᵥ ε| = q := rfl
  have hlo : -q ≤ μ ⬝ᵥ ε := by have := neg_abs_le (μ ⬝ᵥ ε); linarith
  have hhi : μ ⬝ᵥ ε ≤ q := le_abs_self _
  -- (E1) numerics
  have hE1 := noise_E1 h hE
  have hb := h.nbounds.1
  have hb' : N * eps1 n t + 12 * t ≤ N / 2 := by
    have : eps1 n t + 12 * t / N ≤ 1 / 2 := hb
    have h2 := mul_le_mul_of_nonneg_left this hN.le
    have h3 : N * (eps1 n t + 12 * t / N) = N * eps1 n t + 12 * t := by field_simp
    nlinarith
  have he2lo : N * (1 - eps1 n t) ≤ e2 := by
    have := (abs_le.1 hE1).1
    have h2 : (1 - eps1 n t) ≤ e2 / N := by linarith
    rw [le_div_iff₀ hN] at h2; linarith
  have he2hi : e2 ≤ N * (1 + eps1 n t) := by
    have := (abs_le.1 hE1).2
    have h2 : e2 / N ≤ 1 + eps1 n t := by linarith
    rw [div_le_iff₀ hN] at h2; linarith
  constructor
  · have h1 : N / 2 ≤ N * sy D ^ 2 := by rw [hNsy]; linarith
    have : N * (1 / 2) ≤ N * sy D ^ 2 := by linarith
    exact le_of_mul_le_mul_left this hN
  · have hnN : (n : ℝ) = N + 1 := by rw [hNd]; ring
    have hNM : 0 ≤ (N - 8) * P.M := mul_nonneg (by linarith) hM
    have hNM' : 0 ≤ N * P.M := mul_nonneg hN.le hM
    have h8 : (n : ℝ) * P.M ≤ 9 / 8 * N * P.M := by rw [hnN]; linarith
    have h9 : m2 ≤ 9 / 8 * N * P.M := le_trans hm2le h8
    have h1 : N * sy D ^ 2 ≤ N * (2 * (P.M + 1)) := by rw [hNsy]; linarith
    exact le_of_mul_le_mul_left h1 hN

/-- (E3): `Q_S ≥ N(1 − ε₂) > 0` and `ν/Q_S ≤ (1 + ε₃)/2` for `S = S₀ ∪ J` (X.md §2 (E3)). -/
theorem noise_E3 (h : Setting P n p X β t) (hE : NoiseEv P n p X β t ε) :
    ∀ J : Finset (Fin p), Disjoint J (suppF β) → 1 ≤ J.card →
      J.card ≤ min (mn n p β t) (p - supSize β) →
      0 < Qc (noiseData X β ε) (suppF β ∪ J) ∧
        nuPost n / Qc (noiseData X β ε) (suppF β ∪ J) ≤ (1 + eps3 P n t) / 2 := by
  intro J hdisj hJ1 hJle
  have hn9' := h.nine_le
  have hn9 : (9 : ℝ) ≤ n := by exact_mod_cast hn9'
  have hn1 : 1 ≤ n := by omega
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have ht128 := h.t_ge
  have hL := h.log_ge
  have hb := h.nbounds
  have hCAp := P.CAp_pos
  have hCm := P.Cm_nonneg
  set S := suppF β ∪ J with hS
  have hcard : S.card = supSize β + J.card := by
    rw [hS, Finset.card_union_of_disjoint hdisj.symm]; rfl
  have hJmn : J.card ≤ mn n p β t := (le_min_iff.1 hJle).1
  have hSmn : S.card ≤ mn n p β t + supSize β := by omega
  have hSp : S.card ≤ p := by simpa using Finset.card_le_univ S
  have hN2 := hE.N2 S (by omega) (le_min hSp hSmn)
  have hSCm : (S.card : ℝ) ≤ P.Cm * t := by
    have h1 := mn_add_le h
    have h2 : (S.card : ℝ) ≤ mn n p β t + supSize β := by exact_mod_cast hSmn
    linarith
  obtain ⟨θ, hθ⟩ := muVec_mem (by omega : 2 ≤ n) h.nonconst
    (Finset.subset_union_left : suppF β ⊆ S)
  have hPμ : colProj (Aof (DX X) S) *ᵥ muVec (DX X) β = muVec (DX X) β := by
    rw [hθ, colProj_mulVec_col]
  have hlow : eC ε ⬝ᵥ eC ε - projSq (Aof (DX X) S) ε ≤ Qc (noiseData X β ε) S := by
    rw [Qc_eq_Qscore hn1, Aof_noiseData]
    refine le_trans ?_ (Qscore_ge_proj hn1 (Aof (DX X) S) _)
    have hycen : ycen (noiseData X β ε) = muVec (DX X) β + eC ε := ycen_noise X β ε
    rw [hycen]
    have hY : muVec (DX X) β + eC ε - colProj (Aof (DX X) S) *ᵥ (muVec (DX X) β + eC ε)
        = eC ε - colProj (Aof (DX X) S) *ᵥ eC ε := by
      rw [Matrix.mulVec_add, hPμ]; abel
    rw [hY]
    have h1 := dot_self_split (Aof (DX X) S) (eC ε)
    have h2 := dot_colProj (Aof (DX X) S) (eC ε)
    rw [← projSq_eC (Aof (DX X) S) (Aof_col_sum hn1 X S) ε, projSq_eq]
    linarith
  have hE1 := noise_E1 h hE
  have he2lo : ((n : ℝ) - 1) * (1 - eps1 n t) ≤ eC ε ⬝ᵥ eC ε := by
    have := (abs_le.1 hE1).1
    have h2 : (1 - eps1 n t) ≤ (eC ε ⬝ᵥ eC ε) / ((n : ℝ) - 1) := by linarith
    rw [le_div_iff₀ hN] at h2; linarith
  have hid : ((n : ℝ) - 1) * (1 - eps2 P n t)
      = ((n : ℝ) - 1) * (1 - eps1 n t) - (P.CAp * P.Cm + 4) * t * Real.log n := by
    unfold eps2; field_simp; ring
  have hproj1 : P.CAp * S.card * Real.log n ≤ P.CAp * (P.Cm * t) * Real.log n :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hSCm hCAp.le) (by linarith)
  have hproj2 : 4 * t ≤ 4 * t * Real.log n := by nlinarith
  have hQ : ((n : ℝ) - 1) * (1 - eps2 P n t) ≤ Qc (noiseData X β ε) S := by
    rw [hid]; nlinarith
  have hpos : 0 < ((n : ℝ) - 1) * (1 - eps2 P n t) := mul_pos hN (by linarith [hb.2.1])
  refine ⟨lt_of_lt_of_le hpos hQ, ?_⟩
  have hnu : nuPost n = ((n : ℝ) + 0.02) / 2 := by
    unfold nuPost a0; ring
  have h3 : 1 + eps3 P n t = ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - eps2 P n t)) := by
    unfold eps3; ring
  rw [h3, hnu]
  calc ((n : ℝ) + 0.02) / 2 / Qc (noiseData X β ε) S
      ≤ ((n : ℝ) + 0.02) / 2 / (((n : ℝ) - 1) * (1 - eps2 P n t)) :=
        div_le_div_of_nonneg_left (by positivity) hpos hQ
    _ = ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - eps2 P n t)) / 2 := by ring

/-- (E4): `‖P_S e‖² ≤ C_P t`, `x_{|S|} ≤ C_x t` for `S ∈ Ω`, `|S| ≤ d_t` (X.md §2 (E4)). -/
theorem noise_E4 (h : Setting P n p X β t) (hE : NoiseEv P n p X β t ε) :
    ∀ S ∈ Omega (noiseData X β ε), S.card ≤ dt n (supSize β) t →
      projSq (Aof (DX X) S) ε ≤ P.CP * t ∧ xk p t S.card ≤ P.Cx * t := by
  intro S hS hd
  have hK := h.omega_card ε hS
  have hle : S.card ≤ mn n p β t := le_mn h hK hd
  have hSp : S.card ≤ p := by simpa using Finset.card_le_univ S
  have hLge := h.log_ge
  have ht128 := h.t_ge
  have hA := P.hA
  have hCAp := P.CAp_pos
  have hlogp := h.log_p_le
  have hLpos : 0 < Real.log n := by linarith
  have hproj : projSq (Aof (DX X) S) ε ≤ P.CAp * S.card * Real.log n + 4 * t := by
    by_cases hc : 1 ≤ S.card
    · exact hE.N2 S hc (le_min hSp (by omega))
    · have h0 : S = ∅ := Finset.card_eq_zero.1 (by omega)
      subst h0
      haveI : IsEmpty ((∅ : Finset (Fin p))) := inferInstance
      rw [projSq_isEmpty]
      simp only [Finset.card_empty, Nat.cast_zero, mul_zero, zero_mul, zero_add]
      linarith
  have hk0 : (0 : ℝ) ≤ S.card := Nat.cast_nonneg _
  have hk1 : (S.card : ℝ) ≤ supSize β + ⌈32 * t / Real.log n⌉₊ := by
    have : S.card ≤ supSize β + ⌈32 * t / Real.log n⌉₊ := hd
    exact_mod_cast this
  have hceil := Nat.ceil_lt_add_one (show 0 ≤ 32 * t / Real.log n by positivity)
  have hs0 : (supSize β : ℝ) ≤ P.s := by exact_mod_cast h.supp_le
  have hs : (0 : ℝ) ≤ P.s := Nat.cast_nonneg _
  have hM0a : (P.A + 1) * P.s ≤ P.M0 :=
    le_trans (le_max_right _ _) (le_trans (le_max_left _ _) (le_refl _))
  have hM0b := P.M0_ge
  have hs1 : ((supSize β : ℝ) + 1) ≤ 2 * P.M0 := by nlinarith
  have hs2 : ((supSize β : ℝ) + 1) * Real.log n ≤ 2 * t := by
    have := h.t_lo
    nlinarith
  have hkL : (S.card : ℝ) * Real.log n ≤ 34 * t := by
    have h1 : (S.card : ℝ) ≤ supSize β + 32 * t / Real.log n + 1 := by linarith
    have h2 : (S.card : ℝ) * Real.log n ≤ (supSize β + 32 * t / Real.log n + 1) * Real.log n :=
      mul_le_mul_of_nonneg_right h1 hLpos.le
    have h3 : (supSize β + 32 * t / Real.log n + 1) * Real.log n
        = ((supSize β : ℝ) + 1) * Real.log n + 32 * t := by field_simp <;> ring
    linarith
  constructor
  · have : P.CAp * S.card * Real.log n ≤ P.CAp * (34 * t) := by
      rw [mul_assoc]; exact mul_le_mul_of_nonneg_left hkL hCAp.le
    unfold Par.CP Cd
    nlinarith
  · unfold xk Par.Cx Cd
    have h1 : (S.card : ℝ) * Real.log p ≤ (S.card : ℝ) * (P.A * Real.log n) :=
      mul_le_mul_of_nonneg_left hlogp hk0
    have h2 : (S.card : ℝ) * (P.A * Real.log n) = P.A * ((S.card : ℝ) * Real.log n) := by ring
    have h3 : P.A * ((S.card : ℝ) * Real.log n) ≤ P.A * (34 * t) :=
      mul_le_mul_of_nonneg_left hkL (by linarith)
    have h4 : (S.card : ℝ) ≤ (S.card : ℝ) * Real.log n := by nlinarith
    nlinarith

end Cons

/-- (E1)–(E4) are deterministic consequences of `𝓔_t` for `n ≥ n₀` on the range (uses Lemma V(a) (X.md §1),
`lem:spec`(b), the `n₀` conditions (a), (b), (c), `M₀ ≥ max{16, (A+1)s}`). **Sorry.** -/
theorem noise_consequences {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hE : NoiseEv P n p X β t ε) :
    NoiseCons P n p X β t ε :=
  ⟨noise_E1 h hE, noise_E2 h hE, noise_E3 h hE, noise_E4 h hE⟩

end SmcBvs.LX
