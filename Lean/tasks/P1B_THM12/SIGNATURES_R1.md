# Frozen Lean Interfaces: R1 Core (`lean/p1b-thm12`, `theory/p1b-thm12-core` @ `28311bf8`)

Every R1 Wave A–B worker MUST match these exact module paths, namespaces, and declaration signatures so R1 builds cleanly in parallel with R2 (`SmcBvs/ThmS/**`) on top of the shared `SmcBvs/Frame/*` R0 layer.

**HARD RULES FOR ALL R1 WORKERS:**
1. **Shared Frame items (`W_C2B.md` §6 items 1, 2, 4):** `gamma_lower` and `evidence_lower` live in `SmcBvs/Frame/Test.lean`, and `NoiseEvent` (at arbitrary level `x`, used at `2 * t`) lives in `SmcBvs/Frame/Noise.lean`. Build them ONCE there — do NOT duplicate them!
2. **Sibling policy:** NEVER delete, move, or re-sign `lemmaX` (`Dist/LemmaX.lean`) or `dist1_good` (`Dist/Dist1.lean`). Add siblings instead (`lemmaX_tests` in `Dist/Tests/Main.lean`, `dist1_good_tests` in `Dist/Dist1Tests.lean`), and switch ONLY `ThmD/Proof.lean`'s `thm_th_dist_window` body.
3. **Locked headers (`C = 24`):** `thm_th_dist`, `thm_th_dist_window`, `thm_th_dist_density`, `thm_th_dist_window_density`, `ThmD/Statement.lean`, and all 2019 lines of existing headers stay BYTE-IDENTICAL.
4. **`bplus` pitfall:** `LX.bplus M = b0 * (2 * M + 3)`, while `Frame.bplusF B = 3 * b0 * (B + 1) = LX.bplus (3 * B / 2)`. Always pass `3 * B / 2` to `LX.Bev`, `LX.kappa`, `LX.thmTa`.
5. **Pre-R3 constraint:** Until R3 is relayed, keep `(C)`, `(ND)`, and `(W)` proved in `Design/`.

---

## R1-A0. Shared `SmcBvs.Frame.Qlaw` (`Lean/SmcBvs/Frame/Qlaw.lean`)

Created by Lead right after Wave 1 merges; imported by `TestDraw`, `Size`, `VarMean`, and `Dist/Tests/Main`.

```lean
namespace SmcBvs.Frame

/-- `Q_{S,θ,v}(Gy)` on centered vectors: law of `X_S θ + √v · e_c(z)` under `z ~ N(0, I_n)`. -/
def Qlaw (X : Fin n → Fin p → ℝ) (S : Finset (Fin p)) (θ : S → ℝ) (v : ℝ)
    (Gy : Set (Fin n → ℝ)) : ℝ≥0∞ :=
  stdGaussPi n {z | Aof (DX X) S *ᵥ θ + Real.sqrt v • LX.eC z ∈ Gy}

lemma Qlaw_le_one (X : Fin n → Fin p → ℝ) (S : Finset (Fin p)) (θ : S → ℝ) (v : ℝ)
    (Gy : Set (Fin n → ℝ)) : Qlaw X S θ v Gy ≤ 1

end SmcBvs.Frame
```

---

## R1-A1. `SmcBvs.Frame.TestDraw` (`Lean/SmcBvs/Frame/TestDraw.lean`)

Imports: `SmcBvs.Frame.Test`, `SmcBvs.Frame.Qlaw`, `SmcBvs.Dist.LemmaX.ContrastMarg`, `SmcBvs.Dist.LemmaX.NumAux`, `SmcBvs.Dist.LemmaX.ModelMass`.

```lean
namespace SmcBvs.Frame

/-- `A0r:test`(b): draw-set testing inequality on `Gy` (where `ε ∈ G ↔ ycen (noiseData X β ε) ∈ Gy`). -/
theorem testing_draw_set (hn : 3 ≤ n) (hp : 1 ≤ p) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ}
    (hs0K : (suppF β).card ≤ capK n p) {B g0 : ℝ} (hB : 0 ≤ B) (hg0 : 0 < g0)
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * B)
    (hfl : (suppF β).Nonempty →
      g0 ≤ lambdaMin ((colSub (Xmat (DX X)) (suppF β))ᵀ * colSub (Xmat (DX X)) (suppF β)))
    (Gy : Set (Fin n → ℝ)) (hGy_meas : MeasurableSet Gy)
    (hGy : ∀ ε, LX.ycen (noiseData X β ε) ∈ Gy →
      ¬ IsConstVec (yraw (noiseData X β ε)) ∧ LX.Bev (noiseData X β ε) (3 * B / 2))
    (U : DrawEvent p)
    (hU_meas : ∀ S : Finset (Fin p), MeasurableSet {q : ℝ × (S → ℝ) | U S q.2 q.1}) :
    ∫⁻ ε, ENNReal.ofReal
        (if LX.ycen (noiseData X β ε) ∈ Gy then
           postProb (noiseData X β ε) (fun S θ v =>
             U S (sy (noiseData X β ε) • θ) (sy (noiseData X β ε) ^ 2 * v))
         else 0) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (Dn n p (suppF β).card B g0) *
        ∑ S ∈ Omega (DX X), ENNReal.ofReal (wPrior p S.card) *
          ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens (a0 + 1 / 2) LX.bminus v) *
            ∫⁻ θ : S → ℝ,
              if U S θ v then
                ENNReal.ofReal (slabG n (Aof (DX X) S) v θ) * Qlaw X S θ v Gy
              else 0

end SmcBvs.Frame
```

---

## R1-A2. `SmcBvs.DistTests.Size` (`Lean/SmcBvs/Dist/Tests/Size.lean`)

Imports: `SmcBvs.Frame.Qlaw`, `SmcBvs.Frame.Comp`, `SmcBvs.Posterior.ClosedForm`, `SmcBvs.Posterior.GaussInt`, `SmcBvs.Probability.Gaussian`, `SmcBvs.LinAlg.Proj`.

```lean
namespace SmcBvs.DT

theorem gamma_add_one_ge {z : ℝ} (hz : 0 < z) :
    z ^ z * Real.exp (-z) ≤ Real.Gamma (z + 1)

theorem test_size_ball (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {S : Finset (Fin p)} (hSne : S.Nonempty)
    {g0 : ℝ} (hg0 : 0 < g0)
    (hfl : g0 ≤ lambdaMin ((colSub (Xmat (DX X)) S)ᵀ * colSub (Xmat (DX X)) S))
    {v : ℝ} (hv : 1 / 2 ≤ v) (m : Fin n → ℝ) {R : ℝ} (hR : 0 ≤ R)
    (Gy : Set (Fin n → ℝ))
    (hGy : ∀ x ∈ Gy,
      (colProj (colSub (Xmat (DX X)) S) *ᵥ (x - m)) ⬝ᵥ
        (colProj (colSub (Xmat (DX X)) S) *ᵥ (x - m)) ≤ R ^ 2) :
    ∫⁻ θ : S → ℝ, ENNReal.ofReal (slabG n (Aof (DX X) S) v θ) * Frame.Qlaw X S θ v Gy ≤
      ENNReal.ofReal ((2 * Real.exp 1 * R ^ 2 / ((S.card : ℝ) * Frame.cD g0 * n)) ^
        ((S.card : ℝ) / 2))

end SmcBvs.DT
```

---

## R1-A3. `SmcBvs.DistTests.VarMean` (`Lean/SmcBvs/Dist/Tests/VarMean.lean`)

Imports: `SmcBvs.Frame.Qlaw`, `SmcBvs.Frame.Noise`, `SmcBvs.Probability.Gaussian`, `SmcBvs.Probability.ChiSquare`, `SmcBvs.LinAlg.Proj`.

```lean
namespace SmcBvs.DT

def P1perp (n : ℕ) : Matrix (Fin n) (Fin n) ℝ :=
  (1 : Matrix (Fin n) (Fin n) ℝ) - (1 / (n : ℝ)) • Matrix.of fun _ _ => (1 : ℝ)

def QT (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) : Matrix (Fin n) (Fin n) ℝ :=
  P1perp n - colProj (colSub (Xmat (DX X)) T)

/-- `A1:eq:WT`: residual degrees of freedom `d_T ≥ n/2` and `|W_T - d_T| ≤ 10 u d_T`. -/
theorem resid_window (hn : 10 ^ 8 ≤ n) {s q : ℕ} {A Cw t : ℝ} (hA : 1 ≤ A) (hCw : 1 ≤ Cw)
    (ht_lo : 16 * Real.log n ≤ t) (ht_s : (s : ℝ) * Real.log n ≤ t) (ht_hi : t ≤ Real.sqrt n)
    (hq_hi : (q : ℝ) ≤ Cw * t)
    (hcond1 : (Cw + (s : ℝ)) * Real.sqrt n ≤ (n : ℝ) / 2 - 1)
    (hcond2 : 2 * ((3 * A + 6) * (Cw + (s : ℝ)) + 10) * (n : ℝ) ^ (-(1 : ℝ) / 4) * Real.log n ≤ 4)
    {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (T : Finset (Fin p)) (hT : T.card ≤ min p (q + s)) :
    ∃ dT : ℕ, (QT X T).trace = (dT : ℝ) ∧ (n : ℝ) / 2 ≤ (dT : ℝ) ∧
      ∀ e : Fin n → ℝ, Frame.NoiseEvent A n X (min p (q + s)) (2 * t) e →
        |((1 - colProj (colSub (Xmat (DX X)) T)) *ᵥ LX.eC e) ⬝ᵥ
            ((1 - colProj (colSub (Xmat (DX X)) T)) *ᵥ LX.eC e) - (dT : ℝ)| ≤
          10 * Real.sqrt (t / n) * (dT : ℝ)

/-- Step 3(b): variance test (`|v - 1| > 50 u`). -/
theorem test_var (hn : 10 ^ 8 ≤ n) {t v : ℝ} (ht_pos : 0 < t) (ht_hi : t ≤ Real.sqrt n)
    (hv_pos : 0 < v) (hv_far : 50 * Real.sqrt (t / n) < |v - 1|)
    {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ}
    {S : Finset (Fin p)} {dT : ℕ} (hdT_tr : (QT X (S ∪ suppF β)).trace = (dT : ℝ))
    (hdT_lo : (n : ℝ) / 2 ≤ (dT : ℝ))
    (θ : S → ℝ) (Gy : Set (Fin n → ℝ))
    (hGy : ∀ x ∈ Gy,
      |((1 - colProj (colSub (Xmat (DX X)) (S ∪ suppF β))) *ᵥ (x - muVec (DX X) β)) ⬝ᵥ
          ((1 - colProj (colSub (Xmat (DX X)) (S ∪ suppF β))) *ᵥ (x - muVec (DX X) β)) - (dT : ℝ)| ≤
        10 * Real.sqrt (t / n) * (dT : ℝ)) :
    Frame.Qlaw X S θ v Gy ≤ ENNReal.ofReal (Real.exp (-8 * t))

/-- Step 3(d): mean test (`‖X_S θ - μ‖ > (√H + √32) √t`, `0 < v ≤ 3/2`). -/
theorem test_mean (hn : 3 ≤ n) {H t v : ℝ} (hH : 0 ≤ H) (ht : 0 < t)
    (hv0 : 0 < v) (hv1 : v ≤ 3 / 2)
    {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ}
    {S : Finset (Fin p)} (θ : S → ℝ)
    (hmean : (Real.sqrt H + Real.sqrt 32) ^ 2 * t <
      (Aof (DX X) S *ᵥ θ - muVec (DX X) β) ⬝ᵥ (Aof (DX X) S *ᵥ θ - muVec (DX X) β))
    (Gy : Set (Fin n → ℝ))
    (hGy : ∀ x ∈ Gy,
      (colProj (colSub (Xmat (DX X)) (S ∪ suppF β)) *ᵥ (x - muVec (DX X) β)) ⬝ᵥ
        (colProj (colSub (Xmat (DX X)) (S ∪ suppF β)) *ᵥ (x - muVec (DX X) β)) ≤ H * t) :
    Frame.Qlaw X S θ v Gy ≤ ENNReal.ofReal (Real.exp (-8 * t))

end SmcBvs.DT
```

---

## R1-B1. `SmcBvs.DistTests.Main` (`Lean/SmcBvs/Dist/Tests/Main.lean`)

Imports: `SmcBvs.Dist.LemmaX.Defs`, `SmcBvs.Frame.TestDraw`, `SmcBvs.Dist.Tests.Size`, `SmcBvs.Dist.Tests.VarMean`, `SmcBvs.Design.LDes` (for `FW`).

```lean
namespace SmcBvs

def CX0 (A : ℝ) : ℝ := (Real.sqrt (35 * (3 * A + 5) + 6) + Real.sqrt 32) ^ 2

theorem lemmaX_tests (s : ℕ) {A M g0 : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hg0 : 0 < g0) :
    ∃ M0 : ℝ, 16 ≤ M0 ∧ (2 * (s : ℝ)) ≤ M0 ∧
      ∀ Cw : ℝ, 1 ≤ Cw → ∃ n0 : ℕ, max (10 ^ 8) (2 * s) ≤ n0 ∧
        ∀ n : ℕ, n0 ≤ n → ∀ t : ℝ, M0 * Real.log n ≤ t → t ≤ Real.sqrt n →
        ∀ (p q : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ),
          2 ≤ p → (p : ℝ) ≤ (n : ℝ) ^ A → supSize β ≤ s →
          1 ≤ q → (q : ℝ) ≤ Cw * t →
          (p ≤ q ∨ (2 : ℝ)⁻¹ ^ q ≤ Real.exp (-8 * t)) →
          (suppF β).card ≤ min q (capK n p) →
          (∀ j, ¬ IsConstVec (xcol (DX X) j)) →
          ∑ i, muVec (DX X) β i ^ 2 ≤ n * M →
          FW (Xmat (DX X)) q g0 →
          stdGaussPi n {ε | Real.exp (-(t / 2)) <
              postProb (noiseData X β ε) (badX (noiseData X β ε) β (supSize β) (CX0 A) 32 t)}
            ≤ ENNReal.ofReal (2 * Real.exp (-(t / 2)))

end SmcBvs
```

---

## R1-B2. `SmcBvs.Dist.Dist1Tests` (`Lean/SmcBvs/Dist/Dist1Tests.lean`) & `SmcBvs/ThmD/Proof.lean`

`Dist1Tests.lean` imports: `SmcBvs.Dist.Tests.Main`, `SmcBvs.Dist.Dist1` (reusing `D1.*` helpers without touching `Dist1.lean`).

```lean
namespace SmcBvs

theorem dist1_good_tests (s : ℕ) {A M g0 : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hg0 : 0 < g0) :
    ∃ Cs M0s : ℝ, 1 ≤ Cs ∧ 16 ≤ M0s ∧ ∀ Cw : ℝ, 1 ≤ Cw → ∃ n0 : ℕ,
      ∀ n : ℕ, n0 ≤ n → ∀ t : ℝ, M0s * Real.log n ≤ t → t ≤ Real.sqrt n →
      ∀ (tr : TruthSeq) (q : ℕ),
        tr.α n = 0 → tr.σ n = 1 → 2 ≤ tr.p n → (tr.p n : ℝ) ≤ (n : ℝ) ^ A →
        (tr.S0 n).card ≤ s → (∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) →
        1 ≤ q → (q : ℝ) ≤ Cw * t →
        (tr.p n ≤ q ∨ (2 : ℝ)⁻¹ ^ q ≤ Real.exp (-8 * t)) →
        (tr.S0 n).card ≤ min q (capK n (tr.p n)) →
      ∀ G : Set (Fin n → Fin (tr.p n) → ℝ),
        (∀ X ∈ G, (∀ j, ¬ IsConstVec (xcol (DX X) j)) ∧
          ∑ i, muVec (DX X) (tr.β n) i ^ 2 ≤ n * M ∧
          FW (Xmat (DX X)) q g0 ∧
          ∀ (a : ℝ) (u : Fin (tr.p n) → ℝ), supSize u ≤ 2 * s + ⌈32 * t / Real.log n⌉₊ →
            ∫ x, (a + u ⬝ᵥ x) ^ 2 ∂(tr.Px n) ≤ 2 / n * ∑ i, (a + u ⬝ᵥ X i) ^ 2) →
        tr.iidLaw n {D | Exceptional D ∨ Real.exp (-(t / 2)) <
            postProb D (fun S θ v => Cs * Real.sqrt (t / n) < dH tr n D S θ v ∨
              ((tr.S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ))}
          ≤ ENNReal.ofReal (3 * Real.exp (-(t / 2))) + tr.iidLaw n {D | (fun i => (D i).1) ∉ G}

end SmcBvs
```

`ThmD/Proof.lean`: import `SmcBvs.Dist.Dist1Tests`; update ONLY `thm_th_dist_window` body to obtain `Cs, M0s, hCs, hM0s, hDist` from `dist1_good_tests s (A := A) (M := 2 * κbar) (g0 := cψ / 8)` and specialize at `Cw := Cq s A * Cs ^ 2 + 1`. Keep all 4 `thm_th_dist*` headers byte-identical!
