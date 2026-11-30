import SmcBvs.Dist.LemmaX.Contrast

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

/-- `‖P_T u‖²` where `P_T` is the orthogonal projection onto `col A`, as `‖u‖² − min_φ ‖u − Aφ‖²`. -/
def projSq {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) (u : Fin n → ℝ) : ℝ :=
  u ⬝ᵥ u - ⨅ φ : κ → ℝ, (u - A *ᵥ φ) ⬝ᵥ (u - A *ᵥ φ)

/-- `L_S = μ_cᵀ(I − M_S)μ_c = Q_S(μ_c)` (X.md l.17 "`L_{S₀} ≤ ρ′`"; `‖(I−M_S)μ_c‖² ≤ L_S`), `μ_c = μ`. -/
def Lpop (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (S : Finset (Fin p)) : ℝ :=
  Qscore n (Aof (DX X) S) (muVec (DX X) β)

/-- `x_k = k(log p + 1) + t + 1` (X.md l.107). -/
def xk (p : ℕ) (t : ℝ) (k : ℕ) : ℝ := k * (Real.log p + 1) + t + 1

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
  sorry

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

/-- (E1)–(E4) are deterministic consequences of `𝓔_t` for `n ≥ n₀` on the range (uses Lemma V(a) (X.md §1),
`lem:spec`(b), the `n₀` conditions (a), (b), (c), `M₀ ≥ max{16, (A+1)s}`). **Sorry.** -/
theorem noise_consequences {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}
    (h : Setting P n p X β t) {ε : Fin n → ℝ} (hE : NoiseEv P n p X β t ε) :
    NoiseCons P n p X β t ε := by
  sorry

end SmcBvs.LX
