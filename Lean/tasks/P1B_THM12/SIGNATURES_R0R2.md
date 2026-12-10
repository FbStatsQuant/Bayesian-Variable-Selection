# Frozen Lean Interfaces: R0 Shared Frame + R2 Core (`lean/p1b-thm12`)

Every Wave 1–4 worker MUST match these exact module paths, namespaces, and declaration signatures so parallel modules compose cleanly without type drift.

---

## 1. `SmcBvs.Design.B2` (`Lean/SmcBvs/Design/B2.lean`)

Add immediately before `gram_floor_one` (keeping `gram_floor_one`'s statement and ALL `def`/`structure` declarations 100% unchanged):

```lean
theorem gram_quad_one (m σ : Fin p → ℝ) (Γ : Matrix (Fin p) (Fin p) ℝ) (q : ℕ) (D : Data n p)
    (hn : 1 ≤ n) (hσ : ∀ j, 0 < σ j) (hE1 : E1 σ D) (hE2 : E2 m σ Γ q D)
    (T : Finset (Fin p)) (hTq : T.card ≤ q) (u : T → ℝ) :
    (n : ℝ) / 2 *
      (padVec (Subtype.val : T → Fin p) (fun k => σ k / dcol D k * u k) ⬝ᵥ
        Γ *ᵥ padVec (Subtype.val : T → Fin p) (fun k => σ k / dcol D k * u k))
    ≤ u ⬝ᵥ ((colSub (Xmat D) T)ᵀ * colSub (Xmat D) T) *ᵥ u
```
Refactor `gram_floor_one` to call `gram_quad_one`.

---

## 2. Shared R0 Frame (`Lean/SmcBvs/Frame/`, namespace `SmcBvs.Frame`)

**HARD RULE:** `Frame/{Comp,Noise,Test}.lean` MUST have **zero imports from `SmcBvs.ThmS.*`** and **zero imports between one another** (so each builds independently and R1 can import `SmcBvs.Frame.*` cleanly).

### 2A. `Lean/SmcBvs/Frame/Comp.lean`
Imports:
```lean
import SmcBvs.Dist.LemmaX.P1
import SmcBvs.Dist.LemmaX.Ell
import SmcBvs.Dist.LemmaX.Retained
import SmcBvs.Dist.LemmaX.NoiseAux2
import SmcBvs.LinAlg.SpectralDet
import SmcBvs.Prior.Lemmas
```
Declarations in `namespace SmcBvs.Frame` (`variable {n p : ℕ}`):
```lean
def cD (g0 : ℝ) : ℝ := g0 / (1 + g0)
def hRem (g0 : ℝ) (n : ℕ) (y : Fin n → ℝ) : ℝ := (1 + 1 / g0) / ((n : ℝ) + 1) * (y ⬝ᵥ y)
def hBar (B g0 : ℝ) : ℝ := 3 * (B + 1) * (1 + 1 / g0)
def rhoBar (B g0 : ℝ) : ℝ := B * (1 + 1 / g0)

lemma cD_pos {g0 : ℝ} (hg0 : 0 < g0) : 0 < cD g0
lemma hRem_nonneg {g0 : ℝ} (hg0 : 0 < g0) (y : Fin n → ℝ) : 0 ≤ hRem g0 n y
lemma hBar_nonneg {B g0 : ℝ} (hB : 0 ≤ B) (hg0 : 0 < g0) : 0 ≤ hBar B g0
lemma rhoBar_nonneg {B g0 : ℝ} (hB : 0 ≤ B) (hg0 : 0 < g0) : 0 ≤ rhoBar B g0

/-- `A0r:comp`(a): `ℓ(S)/ℓ(S ∪ S₀) ≤ (2p)^{|S₀ \ S|} (n+1)^{|S₀ \ S|/2}` (normalized prior). -/
theorem comp_a (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (hy : ¬ IsConstVec (yraw (noiseData X β ε))) (S : Finset (Fin p)) :
    LX.ell (noiseData X β ε) S / LX.ell (noiseData X β ε) (S ∪ suppF β) ≤
      (2 * (p : ℝ)) ^ (suppF β \ S).card * ((n : ℝ) + 1) ^ (((suppF β \ S).card : ℝ) / 2)

/-- `A0r:comp`(b), first part: `‖(I - P_S) y_c‖² ≤ Q^c_S`. -/
theorem comp_b_ge (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (S : Finset (Fin p)) :
    ((1 - colProj (colSub (Xmat (DX X)) S)) *ᵥ LX.ycen (noiseData X β ε)) ⬝ᵥ
      ((1 - colProj (colSub (Xmat (DX X)) S)) *ᵥ LX.ycen (noiseData X β ε)) ≤
      LX.Qc (noiseData X β ε) S

/-- `A0r:comp`(b), second part: for `S₀ ⊆ D`, `(I - P_D) y_c = (I - P_D) e_c` and `‖e_c‖² - ‖P_D e_c‖² ≤ Q^c_D`. -/
theorem comp_b_sup (hn : 2 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ} {D : Finset (Fin p)}
    (hD : suppF β ⊆ D) (ε : Fin n → ℝ) :
    (1 - colProj (colSub (Xmat (DX X)) D)) *ᵥ LX.ycen (noiseData X β ε) =
      (1 - colProj (colSub (Xmat (DX X)) D)) *ᵥ LX.eC ε ∧
    LX.eC ε ⬝ᵥ LX.eC ε -
      (colProj (colSub (Xmat (DX X)) D) *ᵥ LX.eC ε) ⬝ᵥ
        (colProj (colSub (Xmat (DX X)) D) *ᵥ LX.eC ε) ≤ LX.Qc (noiseData X β ε) D

/-- `A0r:comp`(c), nonempty `D ⊇ S₀`: `Q^c_D ≤ ‖(I - P_D) e_c‖² + h(y_c)`. -/
theorem comp_c (hn : 2 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ} {D : Finset (Fin p)}
    (hD : suppF β ⊆ D) (hDne : D.Nonempty) {g0 : ℝ} (hg0 : 0 < g0)
    (hfl : g0 ≤ lambdaMin ((colSub (Xmat (DX X)) D)ᵀ * colSub (Xmat (DX X)) D))
    (ε : Fin n → ℝ) :
    LX.Qc (noiseData X β ε) D ≤
      ((1 - colProj (colSub (Xmat (DX X)) D)) *ᵥ LX.eC ε) ⬝ᵥ
        ((1 - colProj (colSub (Xmat (DX X)) D)) *ᵥ LX.eC ε) +
      hRem g0 n (LX.ycen (noiseData X β ε))

/-- `A0r:comp`(c), empty case `D = S₀ = ∅`: `Q^c_∅ = ‖y_c‖² = ‖e_c‖²` and `Dfac n (colSub _ ∅) = 1`. -/
theorem comp_c_empty (hn : 1 ≤ n) (X : Fin n → Fin p → ℝ) {β : Fin p → ℝ}
    (hS0 : suppF β = ∅) (ε : Fin n → ℝ) :
    LX.ycen (noiseData X β ε) = LX.eC ε ∧
      LX.Qc (noiseData X β ε) ∅ = LX.eC ε ⬝ᵥ LX.eC ε ∧
      Dfac n (colSub (Xmat (DX X)) ∅) = 1

/-- `A0r:comp`(d): under (E; B) and (F) on `S₀`, `‖θ*‖² ≤ n B / g0` and `Q^c_{S₀} ≤ ‖e_c‖² + ρ̄`. -/
theorem comp_d (hn : 2 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ} {B g0 : ℝ}
    (hB : 0 ≤ B) (hg0 : 0 < g0)
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * B)
    (hfl : (suppF β).Nonempty → g0 ≤ lambdaMin ((colSub (Xmat (DX X)) (suppF β))ᵀ * colSub (Xmat (DX X)) (suppF β)))
    (ε : Fin n → ℝ) :
    thetaVec (DX X) β ⬝ᵥ thetaVec (DX X) β ≤ n * B / g0 ∧
      LX.Qc (noiseData X β ε) (suppF β) ≤ LX.eC ε ⬝ᵥ LX.eC ε + rhoBar B g0

/-- `A0r:comp`(e): for disjoint `S, J`, `(c_D(g0) (n+1))^{|J|} ≤ D_{S ∪ J} / D_S`. -/
theorem comp_e (X : Fin n → Fin p → ℝ) {S J : Finset (Fin p)} (hSJ : Disjoint S J)
    (hne : (S ∪ J).Nonempty) {g0 : ℝ} (hg0 : 0 < g0)
    (hfl : g0 ≤ lambdaMin ((colSub (Xmat (DX X)) (S ∪ J))ᵀ * colSub (Xmat (DX X)) (S ∪ J))) :
    (cD g0 * ((n : ℝ) + 1)) ^ J.card ≤
      Dfac n (colSub (Xmat (DX X)) (S ∪ J)) / Dfac n (colSub (Xmat (DX X)) S)
```

### 2B. `Lean/SmcBvs/Frame/Noise.lean`
Imports:
```lean
import SmcBvs.Dist.LemmaX.NoiseAux2
import SmcBvs.Dist.LemmaX.P1
import SmcBvs.Probability.ChiSquare
import SmcBvs.LinAlg.Proj
import SmcBvs.Dist.Dist1.Noise
```
Declarations in `namespace SmcBvs.Frame` (`variable {n p : ℕ}`):
```lean
def N1 (n : ℕ) (x : ℝ) (ε : Fin n → ℝ) : Prop :=
  |(LX.eC ε ⬝ᵥ LX.eC ε) - ((n : ℝ) - 1)| ≤ 2 * Real.sqrt (((n : ℝ) - 1) * x) + 2 * x

def N2 (A : ℝ) (n : ℕ) (X : Fin n → Fin p → ℝ) (dbar : ℕ) (x : ℝ) (ε : Fin n → ℝ) : Prop :=
  ∀ T : Finset (Fin p), 1 ≤ T.card → T.card ≤ min dbar p →
    (colProj (colSub (Xmat (DX X)) T) *ᵥ LX.eC ε) ⬝ᵥ
      (colProj (colSub (Xmat (DX X)) T) *ᵥ LX.eC ε) ≤
      (3 * A + 5) * (T.card : ℝ) * Real.log n + 3 * x

def NoiseEvent (A : ℝ) (n : ℕ) (X : Fin n → Fin p → ℝ) (dbar : ℕ) (x : ℝ) (ε : Fin n → ℝ) : Prop :=
  N1 n x ε ∧ N2 A n X dbar x ε

theorem measurableSet_noiseEvent (A : ℝ) (n : ℕ) (X : Fin n → Fin p → ℝ) (dbar : ℕ) (x : ℝ) :
    MeasurableSet {ε : Fin n → ℝ | NoiseEvent A n X dbar x ε}

/-- `A0r:noise`, tail bound: `P_e(ℋ_x(d̄)ᶜ) ≤ 3 e^{-x}`. -/
theorem noiseEvent_bad_le (hn : 3 ≤ n) {A : ℝ} (hA : 1 ≤ A) (hp : 1 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ A) (X : Fin n → Fin p → ℝ) (dbar : ℕ) {x : ℝ} (hx : 0 < x) :
    stdGaussPi n {ε | ¬ NoiseEvent A n X dbar x ε} ≤ ENNReal.ofReal (3 * Real.exp (-x))

/-- `A0r:noise`, scale & remainder bounds on `ℋ_x(d̄)` (note `3 b₀ (B + 1) = LX.bplus (3 * B / 2)`). -/
theorem noiseEvent_scale (hn : 3 ≤ n) {A B g0 x : ℝ} (hA : 1 ≤ A) (hB : 0 ≤ B) (hg0 : 0 < g0)
    (hx : 0 ≤ x) {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    {β : Fin p → ℝ} (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * B)
    {dbar : ℕ} (hs0 : (suppF β).card ≤ min dbar p)
    (hcond : 2 * Real.sqrt (x / ((n : ℝ) - 1)) +
        ((3 * A + 5) * ((suppF β).card : ℝ) * Real.log n + 5 * x) / ((n : ℝ) - 1) ≤ 1 / 2)
    {ε : Fin n → ℝ} (hH : NoiseEvent A n X dbar x ε) :
    ((n : ℝ) - 1) / 2 ≤ LX.ycen (noiseData X β ε) ⬝ᵥ LX.ycen (noiseData X β ε) ∧
    LX.ycen (noiseData X β ε) ⬝ᵥ LX.ycen (noiseData X β ε) ≤ 3 * (B + 1) * ((n : ℝ) - 1) ∧
    ¬ IsConstVec (yraw (noiseData X β ε)) ∧
    LX.Bev (noiseData X β ε) (3 * B / 2) ∧
    (1 + 1 / g0) / ((n : ℝ) + 1) * (LX.ycen (noiseData X β ε) ⬝ᵥ LX.ycen (noiseData X β ε)) ≤
      3 * (B + 1) * (1 + 1 / g0)
```

### 2C. `Lean/SmcBvs/Frame/Test.lean`
Imports:
```lean
import SmcBvs.Dist.LemmaX.P1
import SmcBvs.Dist.LemmaX.Retained
import SmcBvs.Dist.LemmaX.NoiseAux2
import SmcBvs.LinAlg.SpectralDet
import SmcBvs.LinAlg.SpectralCore
import SmcBvs.Prior.Lemmas
```
Declarations in `namespace SmcBvs.Frame` (`variable {n p : ℕ}`):
```lean
def bplusF (B : ℝ) : ℝ := 3 * b0 * (B + 1)
lemma bplusF_eq_LX (B : ℝ) : bplusF B = LX.bplus (3 * B / 2)
def kappaF (B : ℝ) : ℝ := LX.kappa (3 * B / 2)
def cdenF (B g0 : ℝ) : ℝ :=
  bplusF B ^ (a0 + 1 / 2) * Real.exp (-bplusF B - B * (1 + 1 / g0) / 2 - 1 / 2) / Real.Gamma (a0 + 1 / 2)
lemma cdenF_pos {B g0 : ℝ} (hB : 0 ≤ B) (hg0 : 0 < g0) : 0 < cdenF B g0
def Dn (n p s0 : ℕ) (B g0 : ℝ) : ℝ :=
  kappaF B ^ 2 * Real.sqrt n * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) / (cdenF B g0 * wPrior p s0)

/-- `ν^{-1/2} e^{-1/2} ≤ Γ(ν) e^z z^{-ν}` for `ν > 0, z > 0`. -/
theorem gamma_lower {ν z : ℝ} (hν : 0 < ν) (hz : 0 < z) :
    ν ^ (-(1 : ℝ) / 2) * Real.exp (-1 / 2) ≤ Real.Gamma ν * Real.exp z * z ^ (-ν)

/-- `A0r:test`(a): `m_{b_+}(S₀; y_c) ≥ c_den D_{S₀}^{-1/2} ν^{-1/2} f₀(y_c)` for EVERY `ε`. -/
theorem evidence_lower (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ} {B g0 : ℝ}
    (hB : 0 ≤ B) (hg0 : 0 < g0) (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * B)
    (hfl : (suppF β).Nonempty → g0 ≤ lambdaMin ((colSub (Xmat (DX X)) (suppF β))ᵀ * colSub (Xmat (DX X)) (suppF β)))
    (ε : Fin n → ℝ) :
    cdenF B g0 * DS (noiseData X β ε) (suppF β) ^ (-(1 : ℝ) / 2) * (nuPost n) ^ (-(1 : ℝ) / 2) ≤
      LX.mcB (noiseData X β ε) (bplusF B) (suppF β) / LX.f0 n ε

/-- Last sentence of `A0r:test`: `D_n ≤ 2 κ² √n (2p)^{s₀} (n+1)^{s₀/2} / c_den`. -/
theorem Dn_le (hp : 1 ≤ p) {s0 : ℕ} (hs0 : s0 ≤ 2 * p - 1) {B g0 : ℝ} (hB : 0 ≤ B) (hg0 : 0 < g0) :
    Dn n p s0 B g0 ≤
      2 * kappaF B ^ 2 * Real.sqrt n * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) / cdenF B g0

/-- `A0r:test`(c): model-set testing inequality on `G ⊆ {y nonconst} ∩ {b_- ≤ b ≤ b_+}`. -/
theorem testing_model_set (hn : 3 ≤ n) (hp : 1 ≤ p) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ}
    (hs0K : (suppF β).card ≤ capK n p) {B g0 : ℝ} (hB : 0 ≤ B) (hg0 : 0 < g0)
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * B)
    (hfl : (suppF β).Nonempty → g0 ≤ lambdaMin ((colSub (Xmat (DX X)) (suppF β))ᵀ * colSub (Xmat (DX X)) (suppF β)))
    (G : Set (Fin n → ℝ))
    (hG : ∀ ε ∈ G, ¬ IsConstVec (yraw (noiseData X β ε)) ∧ LX.Bev (noiseData X β ε) (3 * B / 2))
    (𝒜 : Finset (Fin p) → Prop) :
    ∫⁻ ε, ENNReal.ofReal (if ε ∈ G then postProb (noiseData X β ε) (fun S _ _ => 𝒜 S) else 0)
        ∂(stdGaussPi n) ≤
      ENNReal.ofReal (Dn n p (suppF β).card B g0 *
        ∑ S ∈ (Omega (DX X)).filter 𝒜, wPrior p S.card)

/-- Lemma 5 of `W_C2A.md` §6: prior tail on `|S ∪ S₀| > q` (`≤ 2^{s₀ - q}`). -/
theorem prior_tail_window (hp : 1 ≤ p) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (S0 : Finset (Fin p)) {q : ℕ} (hq : S0.card ≤ q) :
    ∑ S ∈ (Omega (DX X)).filter (fun S => q < (S ∪ S0).card), wPrior p S.card ≤
      (2 : ℝ)⁻¹ ^ (q - S0.card)
```

---

## 3. Rewritten `SmcBvs.ThmS.FD` (namespace `SmcBvs.TS`)

**UNTOUCHED:** `Lean/SmcBvs/ThmS/FD/Chi.lean` (Pod 1 reservation `TS.chi_trunc`).
**DELETED:** `FD/{GoodG34,GoodDefs,GoodG12,SizeScale,SizeDen,SizeTail}.lean`.

### 3A. `SmcBvs.ThmS.FD.Defs`
Keep `gramT`, `Lstar`, `Zi`. Replace `FDClass` and `Ziv`:
```lean
structure FDClass (n p s0 q : ℕ) (A M g0 c Cw : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ)
    (J : Finset (Fin p)) : Prop where
  nonconst : ∀ j, ¬ IsConstVec (xcol (DX X) j)
  card_S0 : (suppF β).card = s0
  S0_le_K : s0 ≤ capK n p
  J_sub : J ⊆ suppF β
  window_lo : s0 ≤ q
  window_hi : q ≤ p ∧ (q : ℝ) ≤ Cw * Real.log n
  window_tail : q = p ∨ (n : ℝ) ^ ((s0 : ℝ) * (A + 1) + 1) ≤ (2 : ℝ) ^ q
  energy : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M
  floor : ∀ T : Finset (Fin p), T.Nonempty → T.card ≤ q → g0 ≤ lambdaMin (gramT X T)
  sig : ∀ S : Finset (Fin p), ¬ J ⊆ S → (S \ suppF β).card ≤ j0sel A s0 → (S ∪ suppF β).card ≤ q →
    ∀ γ : S → ℝ, 4 * c * Real.log n ≤
      (muVec (DX X) β - colSub (Xmat (DX X)) S *ᵥ γ) ⬝ᵥ
        (muVec (DX X) β - colSub (Xmat (DX X)) S *ᵥ γ)

def Ziv (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (J : Finset (Fin p)) (ε : Fin n → ℝ) : ℝ := by
  classical exact if IsConstVec (yraw (noiseData X β ε)) then 1
    else postProb (noiseData X β ε) fun S _ _ => ¬ J ⊆ S
```

### 3B. `SmcBvs.ThmS.FD.Frame`
Must keep `sq`, `XT`, `PT`, `yc`, `bsc`, `lr`, `lr_eq`, `postProb_le_sum_lr`, `chiJ`, `NS`, `VS`, `DeltaS`, `Aof_noiseData`, `Omega_noiseData`, `yc_eq`, `twob_add_Qc_pos`, `ell_pos_of_mem`, `sum_ell_pos`, `modelPrior_noiseData`, `wPrior_card_pos`, `ell_pos`, `one_sub_postModel`, `postProb_mono`, `postProb_union_le` (keeping `FD/Chi.lean` compiling untouched!).
Delete `En`, `etaN`, `delta2N`, `CmF`, `msharp_add_le`, `CAF`, `tS`, old `rhoN`.
Add new deterministic constants & sequences matching `A2_thm2.tex` ll. 136–138:
```lean
def BA (s0 : ℕ) (A : ℝ) : ℝ := (3 * A + 5) * ((s0 : ℝ) + 1) + 3
def tauJ (s0 : ℕ) (A : ℝ) (n j : ℕ) : ℝ := BA s0 A * j * Real.log n
def cDF (g0 : ℝ) : ℝ := Frame.cD g0
def hBar (M g0 : ℝ) : ℝ := Frame.hBar M g0
def deltaN (A Cw : ℝ) (n : ℕ) : ℝ :=
  2 * Real.sqrt (Real.log n / ((n : ℝ) - 1)) +
    ((3 * A + 5) * Cw + 5) * Real.log n ^ 2 / ((n : ℝ) - 1)
def upsN (A Cw : ℝ) (n : ℕ) : ℝ :=
  ((n : ℝ) + 2 * a0) / (((n : ℝ) - 1) * (1 - deltaN A Cw n))
def epsN (s0 : ℕ) (A Cw : ℝ) (n : ℕ) : ℝ := (upsN A Cw n - 1) * BA s0 A * Real.log n / 2
def rhoN (s0 : ℕ) (A g0 Cw : ℝ) (n : ℕ) : ℝ :=
  Real.sqrt (Real.exp 1 * BA s0 A * Real.log n / (4 * cDF g0 * ((n : ℝ) + 1)) *
    Real.exp (2 * epsN s0 A Cw n))
def cRho (s0 : ℕ) (A g0 : ℝ) : ℝ := Real.sqrt (Real.exp 1 * BA s0 A / cDF g0)

structure NCond (s0 : ℕ) (A M g0 c Cw : ℝ) (n : ℕ) : Prop where
  n5 : 5 ≤ n
  nM : M + 1 ≤ n
  delta : deltaN A Cw n ≤ 1 / 2
  eps : Real.exp (2 * epsN s0 A Cw n) ≤ 4
  rho : rhoN s0 A g0 Cw n ≤ 1 / 2
  clog : c * Real.log n ≤ 2 * n

structure FDHyp (s0 : ℕ) (A M g0 c Cw : ℝ) (n p q : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ)
    (J : Finset (Fin p)) : Prop where
  hs0 : 1 ≤ s0
  hA : 1 ≤ A
  hM : 0 ≤ M
  hg0 : 0 < g0
  hCw : 1 ≤ Cw
  hc : Lstar s0 A < c
  nc : NCond s0 A M g0 c Cw n
  hp : 2 ≤ p
  hpA : (p : ℝ) ≤ (n : ℝ) ^ A
  cl : FDClass n p s0 q A M g0 c Cw X β J
```

### 3C. `SmcBvs.ThmS.FD.Good`, `Threshold`, `OnGood`, `Super`, `SuperExp`, `Under`, `UnderMass`, `Assembly`, `Main`
- `Good.lean`: `def Good (A : ℝ) (n : ℕ) (X : Fin n → Fin p → ℝ) (q : ℕ) (ε : Fin n → ℝ) : Prop := Frame.NoiseEvent A n X q (Real.log n) ε`; `measurableSet_good`; `good_bad_le` (`≤ 3 / n`).
- `Threshold.lean`: `exists_n0FD (s0 : ℕ) (hs0 : 1 ≤ s0) {A M g0 c Cw : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hg0 : 0 < g0) (hCw : 1 ≤ Cw) (hc : Lstar s0 A < c) : ∃ n0 : ℕ, ∀ n, n0 ≤ n → NCond s0 A M g0 c Cw n`.
- `OnGood.lean`:
  - `aD (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (D : Finset (Fin p)) : ℝ := 2 * bsc X β ε + sq ((1 - PT X D) *ᵥ eC ε)`
  - `onGood_a`, `onGood_b` (including `N/2 ≤ aD ≤ 2n`, `¬ IsConstVec y`, `Bev (3*M/2)`, `hRem ≤ hBar M g0`), `onGood_c1` (`‖P_D e_c‖² ≤ tauJ` for `|J| = j ≥ 1`), `onGood_c2` (`‖P_D e_c‖² ≤ 4 Cstar s0 A * Real.log n` for `|D| ≤ min q (s0 + j0sel A s0)`).
- `Super.lean` & `SuperExp.lean`: `ups s0 A g0 Cw X β q ε a`, `superset_sum_le`, `rhoN_le_rN`, `ups_expect` (`≤ 2 * Real.exp (hBar M g0) * KS s0 a * rhoN s0 A g0 Cw n ^ (a + 1)`).
- `Under.lean`: `DeltaS_ge_of_sig`, `sagainst` (`lr X β ε S (S ∪ suppF β) ≤ Real.exp (2 * hBar M g0) / (n : ℝ) ^ 2` on `Good`).
- `UnderMass.lean`: `under_mass_le` (`≤ 2^s0 * exp(2 hBar) * n^{-2} * (1 + ups 0) + 2^s0 * (2p)^s0 * (n+1)^{s0/2} * ups (j0sel A s0)` on `Good`).
- `Assembly.lean`: `sizes_expect_le` (`(2^(s0+1) * kappaF M ^ 2 / cdenF M g0) * n ^ (-(1:ℝ)/2)`), `Ziv_pointwise`, `Zi_pointwise`.
- `Main.lean`:
```lean
theorem thmFD (s0 : ℕ) (hs0 : 1 ≤ s0) {A M g0 c Cw : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M)
    (hg0 : 0 < g0) (hCw : 1 ≤ Cw) (hc : Lstar s0 A < c) :
    ∃ CFD : ℝ, ∃ nFD : ℕ, ∀ n : ℕ, nFD ≤ n → ∀ p q : ℕ, 2 ≤ p → (p : ℝ) ≤ (n : ℝ) ^ A →
      ∀ (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (J : Finset (Fin p)),
        FDClass n p s0 q A M g0 c Cw X β J →
        ∫⁻ ε, ENNReal.ofReal (Ziv X β J ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFD * rN n) ∧
        (J = suppF β →
          ∫⁻ ε, ENNReal.ofReal (Zi X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFD * rN n))
```

---

## 4. `SmcBvs.ThmS.Design`, `Integrate`, `Proof`

### 4A. `SmcBvs.ThmS.Design`
```lean
theorem design_step {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} {s : ℕ}
    {A L cψ κbar φ : ℝ} (h : SelAssumptions tr P s A L cψ κbar φ) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hcψ : 0 < cψ) (hκ : 0 < κbar) (hφ0 : 0 < φ) (n : ℕ) (hσ : tr.σ n = 1)
    (hnW : nWindow tr s A L cψ ≤ n) (hnB : nB s A L ≤ n) (hn2s : 2 * s ≤ n) :
    P n {D | (fun i => (D i).1) ∉ Agood tr s A n}
        ≤ ENNReal.ofReal (5 * (tr.p n : ℝ) * Real.exp (-(c2 * n / L ^ 4))) ∧
      ∀ X ∈ Agood tr s A n, ∀ Cβ : ℝ, Csel s A < Cβ →
        FDClass n (tr.p n) (tr.S0 n).card (qwin n (tr.p n) s A 1) A (2 * κbar) (cψ / 8)
          (Cβ ^ 2 / 16) (Cq s A + 1) X (tr.β n) (Jsel tr φ Cβ n) ∧
        (BetaMinAt tr φ Cβ n → Jsel tr φ Cβ n = suppF (tr.β n))
```
### 4B. `SmcBvs.ThmS.Integrate`
```lean
def FDConclusion (s0 : ℕ) (A M g0 c Cw : ℝ) : Prop :=
  ∃ CFD : ℝ, ∃ nFD : ℕ, ∀ n : ℕ, nFD ≤ n → ∀ p q : ℕ, 2 ≤ p → (p : ℝ) ≤ (n : ℝ) ^ A →
    ∀ (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (J : Finset (Fin p)),
      FDClass n p s0 q A M g0 c Cw X β J →
      ∫⁻ ε, ENNReal.ofReal (Ziv X β J ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFD * rN n) ∧
      (J = suppF β →
        ∫⁻ ε, ENNReal.ofReal (Zi X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFD * rN n))

theorem expectation_bound (s : ℕ) {A L cψ κbar φ Cβ : ℝ} (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hCβ : Csel s A < Cβ)
    (hFD : ∀ s0 : ℕ, 1 ≤ s0 → Lstar s0 A < Cβ ^ 2 / 16 →
      FDConclusion s0 A (2 * κbar) (cψ / 8) (Cβ ^ 2 / 16) (Cq s A + 1)) :
    ∃ CE : ℝ, 0 < CE ∧ ∃ nE : ℕ, 3 ≤ nE ∧
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        ∀ n : ℕ, max (nWindow tr s A L cψ) nE ≤ n →
          OuterExpLE (P n) (fun D => ENNReal.ofReal (lossIncl tr φ Cβ n D))
              (ENNReal.ofReal (CE * rN n)) ∧
          (BetaMinAt tr φ Cβ n →
            OuterExpLE (P n) (fun D => ENNReal.ofReal (lossExact tr n D))
              (ENNReal.ofReal (CE * rN n)))
```
### 4C. `SmcBvs.ThmS.Proof`
Keep `thm_th_select` and `cor_fixed_effects` headers **BYTE-IDENTICAL**. Update only lines 95–98:
```lean
  have hFD : ∀ s0 : ℕ, 1 ≤ s0 → TS.Lstar s0 A < Cβ ^ 2 / 16 →
      TS.PD.FDConclusion s0 A (2 * κbar) (cψ / 8) (Cβ ^ 2 / 16) (Cq s A + 1) :=
    fun s0 hs0 hc => TS.thmFD s0 hs0 hA (by positivity) (by positivity)
      (by have := Cq_pos s hA0; linarith) hc
  obtain ⟨CE, hCE, nE, hnE3, hD1⟩ := TS.PD.expectation_bound s hA hL hcψ hκ hφ0 hCβ hFD
```
