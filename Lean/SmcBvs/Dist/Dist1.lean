import SmcBvs.Dist.LemmaX
import SmcBvs.Dist.Transfer

/-!
# DIST-1, display (1.1), in the good-event form used by PROOF.md (W3-DIST `lemmas/DIST12.md` §D.0–D.5)

Source: `Theory_work/Wave3/W3-DIST/lemmas/DIST12.md` §D.1–§D.4 and PROOF.md §5 Lemma D-3.1(b), (c). The proof
of (1.1) runs on the good event `G_t ∩ 𝒯_{1,t} ∩ 𝓘_t ∩ 𝓗_t`:
* `𝒯_{1,t}`: Lemma T at the deterministic level `d₁ = min{p, 2s₀ʳ + ⌈32t/log n⌉}`, `δ = e^{−t}`, `c = 4σ²`;
* `𝓘_t = {ε̄² ≤ 2σ²t/n}`, `P(𝓘_tᶜ) ≤ 2e^{−t}`;
* `𝓗_t = {Π(Bad_X | D) ≤ e^{−t/2}}` from Lemma X given the design (Fubini over design then noise);
* (D.3) via Lemma H (`dH_sq_le`) and (H-id) (`H_id`); the event inclusion of §D.4 Step 2 with `C′ = 33`.

Lean form (lead-fixed statement, CP3; DECISIONS L-9): the instance used by PROOF.md §6 — unit noise and zero
intercept (after L-SCALE), `κ₀ = ½` (`t ≤ √n`), the size clause dropped (PROOF.md §6 Step 3 drops it), and the
remainder is the outer measure of the data whose design is outside a design set `G` on which the interfaces
`p_ret = p`, (E; M), (C; M′), (ND; c_D, m_n(t)) hold (PROOF.md Lemma D-3.1(c3), Step 5: `G = E_des(q_n(M))`, so
the design failure is counted once). Exceptional data (`p_ret < 2` or constant `y`) count as failures: the
first is excluded on `G`, the second is null (Lemma D-3.1(b)).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory

namespace SmcBvs

/-- **DIST-1 (1.1), good-event form** (DIST12.md §D.4; PROOF.md Lemma D-3.1(b), (c)), unit-noise instance. -/
theorem dist1_good (s : ℕ) {A M M' cD : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hM' : 0 ≤ M') (hcD : 0 < cD) :
    ∃ Cs M0s : ℝ, 1 ≤ Cs ∧ 16 ≤ M0s ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      ∀ t : ℝ, M0s * Real.log n ≤ t → t ≤ Real.sqrt n →
      ∀ tr : TruthSeq, tr.α n = 0 → tr.σ n = 1 → 2 ≤ tr.p n → (tr.p n : ℝ) ≤ (n : ℝ) ^ A →
        (tr.S0 n).card ≤ s →
      ∀ G : Set (Fin n → Fin (tr.p n) → ℝ),
        (∀ X ∈ G, (∀ j, ¬ IsConstVec (xcol (DX X) j)) ∧
          ∑ i, muVec (DX X) (tr.β n) i ^ 2 ≤ n * M ∧
          ∑ j, thetaVec (DX X) (tr.β n) j ^ 2 ≤ n * M' ∧
          NDAvg n (Xmat (DX X)) (tr.S0 n) cD
            (mcut n (tr.p n) (tr.S0 n).card (capK n (tr.p n)) t)) →
        tr.iidLaw n {D | Exceptional D ∨ Real.exp (-(t / 2)) <
            postProb D (fun S θ v => Cs * Real.sqrt (t / n) < dH tr n D S θ v)}
          ≤ ENNReal.ofReal (3 * Real.exp (-(t / 2))) + tr.iidLaw n {D | (fun i => (D i).1) ∉ G} := by
  sorry

end SmcBvs
