import SmcBvs.ThmD.Companion
import SmcBvs.Design.B2
import SmcBvs.Posterior.Basic

/-!
# Theorem 2 (`thm:th-select`, selection consistency) and Corollary 1: the Lean statement (CP1)

Signed text: `Theory_work/Dept/t2/THM2.md` §1–§2 (verbatim from `phase1/PROPOSAL_FINAL.md` §1.1–§1.4 and ledger
rows L-01 … L-07), signed by the owner 2026-12-06. Line-by-line map: `Lean/CP1_thm2.md`.

Reading conventions (as for Theorem 1, `Lean/CP1.md`, `Lean/DECISIONS.md` L-2 … L-5):
* `P n` is the law `P*` of the data at sample size `n`; `P n A` on an arbitrary set is its **outer measure**, so an
  upper bound `P n {failure} ≤ ε` needs no measurability side condition and implies `P*(success) ≥ 1 - ε` for the
  inner measure of the success event.
* `E*` of a loss is the **outer expectation**: `∃ g` measurable with `loss ≤ g` and `∫⁻ g dP ≤ bound`
  (`OuterExpLE`). It implies the plain expectation bound whenever the loss is measurable.
* Excluded data sets (`Exceptional D`: fewer than two non-constant predictors, or a constant response) are failures
  in every probability and carry loss 1 in every expectation (§1.1, "Other data sets").
* `Π(S ∣ Dₙ)` is `postProb D (fun S' _ _ => S' = S)` (`Posterior/Basic.lean`): the Bayes-formula posterior of the
  working model of §1.1 on the retained predictors, extended by zero to every subset of the raw `[p]` (a set with a
  dropped predictor, or larger than `K`, gets mass 0 because `postNum` sums over `Ω` only).
-/

noncomputable section
open scoped ENNReal
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

/-! ## Constants of §1.1 -/

/-- `j₀(k) := ⌈(2A+1)k⌉ + 1`. -/
def j0sel (A : ℝ) (k : ℕ) : ℕ := ⌈(2 * A + 1) * (k : ℝ)⌉₊ + 1

/-- **[Δ1]** `C_*(k,A) := 2k + 3[A j₀(k) + k + log(j₀(k)+1) + 1]`. -/
def Cstar (k : ℕ) (A : ℝ) : ℝ :=
  2 * (k : ℝ) + 3 * (A * (j0sel A k : ℝ) + (k : ℝ) + Real.log ((j0sel A k : ℝ) + 1) + 1)

/-- **[Δ1]** `c₀(s,A) := max_{1≤k≤s} max{4 C_*(k,A), 32[k(A+1)+2]}`. (Written as a fold of `max` from `0`; every
term is positive, so for `s ≥ 1` this is the maximum over `1 ≤ k ≤ s`. Theorem 2 is used only with `s ≥ s₀ ≥ 1`.) -/
def c0sel (s : ℕ) (A : ℝ) : ℝ :=
  (Finset.Icc 1 s).fold max 0 fun k => max (4 * Cstar k A) (32 * ((k : ℝ) * (A + 1) + 2))

/-- **[Δ1]** `C_sel(s,A) := 4 √(c₀(s,A))`. -/
def Csel (s : ℕ) (A : ℝ) : ℝ := 4 * Real.sqrt (c0sel s A)

/-- `r_n := √(log n / n)`. -/
def rN (n : ℕ) : ℝ := Real.sqrt (Real.log n / n)

/-- `t_{n,p} := √(log(p √n) / n)`. -/
def tNp (n p : ℕ) : ℝ := Real.sqrt (Real.log ((p : ℝ) * Real.sqrt n) / n)

/-- `n_{C_q+1}` (§1.1): the index from which A4 and A5 hold on sets of at most `(C_q+1) log n` predictors, i.e. the
least `m` such that the window forms of `a:th-subg` and `a:th-nec` at `c = C_q + 1` hold at every `n ≥ m`
(`C_q = Cq s A = 2(s(A+2)+4)/log 2`, `Design/B2.lean`). Under `SubGaussian` and `NoNearCollinearity` the set is
nonempty. -/
def nWindow (tr : TruthSeq) (s : ℕ) (A L cψ : ℝ) : ℕ :=
  sInf {m : ℕ | ∀ n : ℕ, m ≤ n →
    SubGaussianAt tr L (Cq s A + 1) n ∧ NoNearCollinearityAt tr cψ (Cq s A + 1) n}

/-! ## Assumption A7′ (ledger row L-07) and the set `J_n` -/

/-- **A7′(a) (small-set floor, anchored at the true model).** With `j₀ := ⌈(2A+1)s₀⌉ + 1` (`s₀ = |S₀|` at this `n`):
`λ_min{Corr(x_{S₀ ∪ J})} ≥ φ²` for every set `J` of at most `j₀` predictors outside `S₀`. (`φ ∈ (0,1]` is a
hypothesis of the theorem. Sets are subsets of `{1,…,p}`.) -/
structure SmallSetFloor (tr : TruthSeq) (A φ : ℝ) : Prop where
  floor : ∀ (n : ℕ) (J : Finset (Fin (tr.p n))), Disjoint J (tr.S0 n) →
    J.card ≤ j0sel A (tr.S0 n).card → φ ^ 2 ≤ lambdaMin (corrMat tr n (tr.S0 n ∪ J))

/-- **A7′(b) (beta-min) at sample size `n`** with constant `C_β`: `φ b_min ≥ C_β √(log(p√n)/n)`, written as
`φ b_j ≥ C_β t_{n,p}` for every `j ∈ S₀` (equivalent, `b_min` being the minimum over the nonempty `S₀`). -/
def BetaMinAt (tr : TruthSeq) (φ Cβ : ℝ) (n : ℕ) : Prop :=
  ∀ j ∈ tr.S0 n, Cβ * tNp n (tr.p n) ≤ φ * tr.beff n j

/-- `J_n := {j ∈ S₀ : φ b_j ≥ C_β t_{n,p}}` (deterministic). -/
def Jsel (tr : TruthSeq) (φ Cβ : ℝ) (n : ℕ) : Finset (Fin (tr.p n)) := by
  classical exact (tr.S0 n).filter fun j => Cβ * tNp n (tr.p n) ≤ φ * tr.beff n j

/-! ## Posterior summaries (§1.1) -/

variable {n p : ℕ}

/-- `Π(S ∣ Dₙ)` for a set `S` of raw predictors (zero outside `Ω`). -/
def postModel (D : Data n p) (S : Finset (Fin p)) : ℝ := postProb D fun S' _ _ => S' = S

/-- `PIP_j = Π(j ∈ S ∣ Dₙ)`. -/
def pip (D : Data n p) (j : Fin p) : ℝ := postProb D fun S _ _ => j ∈ S

/-- `MPM = {j : PIP_j > 1/2}`. -/
def mpm (D : Data n p) : Finset (Fin p) := by
  classical exact univ.filter fun j => 1 / 2 < pip D j

/-- `S` is a highest-probability model: a maximiser of `Π(· ∣ Dₙ)` over all sets of raw predictors. A tie rule is
any choice of such a maximiser. -/
def IsHPM (D : Data n p) (S : Finset (Fin p)) : Prop := ∀ T : Finset (Fin p), postModel D T ≤ postModel D S

/-- Outer expectation bound `E* f ≤ b`: some measurable `g ≥ f` has `∫⁻ g dμ ≤ b`. -/
def OuterExpLE {α : Type*} [MeasurableSpace α] (μ : Measure α) (f : α → ℝ≥0∞) (b : ℝ≥0∞) : Prop :=
  ∃ g : α → ℝ≥0∞, Measurable g ∧ f ≤ g ∧ ∫⁻ x, g x ∂μ ≤ b

/-- The loss `1 - Π(S₀ ∣ Dₙ)`, set to `1` on excluded data sets. -/
def lossExact (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : ℝ := by
  classical exact if Exceptional D then 1 else 1 - postModel D (tr.S0 n)

/-! ## The hypotheses of Theorem 2 -/

/-- "Assume A1–A6 with `1 ≤ s₀ ≤ s`, and A7′(a)", for the fixed constants `s, A, L, c_ψ, κ̄, φ`. -/
structure SelAssumptions (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n)))
    (s : ℕ) (A L cψ κbar φ : ℝ) : Prop where
  /-- A1 (L-01) -/
  gl : GaussianLinearModel tr P
  /-- A2 (L-02), `s₀ ≤ s` -/
  sparse : Sparsity tr s
  /-- `1 ≤ s₀` (theorem hypothesis) -/
  s0_pos : ∀ n, 1 ≤ (tr.S0 n).card
  /-- A3 (L-03) -/
  dim : Dimension tr A
  /-- A4 (L-04) -/
  subg : SubGaussian tr L
  /-- A5 (L-05) -/
  nec : NoNearCollinearity tr cψ
  /-- A6 (L-06) -/
  snr : BoundedSNR tr κbar
  /-- A7′(a) (L-07(a)) -/
  floor : SmallSetFloor tr A φ

/-! ## Theorem 2 -/

/-- **Theorem 2 (`thm:th-select`, selection consistency).** `THM2.md` §1.2, signed 2026-12-06. Fixed constants
`s, A ≥ 1, L ≥ 1, c_ψ > 0, κ̄ > 0, φ ∈ (0,1]` and `C_β > C_sel(s,A)`.

1. **(a), `O_P` form, and (b), `O_P` form** ("Meaning of `O_P`"): for every `ε > 0` there are `K_ε`, `n'_ε` (chosen
   before the law, so depending only on `ε` and the constants) such that for every law satisfying the assumptions:
   in (a), for every `n ≥ max{n_{C_q+1}, n'_ε}`, the failure probability of `Π(S ⊇ J_n ∣ Dₙ) = 1 - O_P(r_n)` and of
   `max_{j∈J_n}(1 - PIP_j) = O_P(r_n)` is at most `ε`; in (b), if A7′(b) holds from `n_β` on, for every
   `n ≥ max{n_{C_q+1}, n_β, n'_ε}` the failure probability of `1 - Π(S₀ ∣ Dₙ) = O_P(r_n)` is at most `ε`.
2. **(a), last sentence:** if `J_n = ∅`, `Π(S ⊇ J_n ∣ Dₙ) = 1` on every data set with a defined posterior.
3. **(b), inclusion probabilities:** on every data set with a defined posterior,
   `max_j |PIP_j - 1{j ∈ S₀}| ≤ 1 - Π(S₀ ∣ Dₙ)`.
4. **(b), expectation and HPM/MPM:** there are `C_E`, `n_E` (chosen before the law) such that, if A7′(b) holds from
   `n_β` on, for every `n ≥ max{n_{C_q+1}, n_β, n_E}`: `E*{1 - Π(S₀ ∣ Dₙ)} ≤ C_E r_n` and, for every tie rule,
   `P*(HPM = MPM = S₀) ≥ 1 - 2 C_E r_n` (as: the failure event has outer probability `≤ 2 C_E r_n`). -/
theorem thm_th_select (s : ℕ) (A L cψ κbar φ Cβ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel s A < Cβ) :
    -- 1. (a) and (b) in probability, with every starting index shown
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        (∀ n : ℕ, max (nWindow tr s A L cψ) nε ≤ n →
          P n {D | Exceptional D ∨ Kε * rN n < 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
              ≤ ENNReal.ofReal ε ∧
          P n {D | Exceptional D ∨ ∃ j ∈ Jsel tr φ Cβ n, Kε * rN n < 1 - pip D j}
              ≤ ENNReal.ofReal ε) ∧
        (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nε) ≤ n →
            P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε)) ∧
    -- 2. (a): `J_n = ∅` gives posterior probability 1 on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    -- 3. (b): inclusion probabilities, on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) ∧
    -- 4. (b): expectation bound and HPM = MPM = S₀
    (∃ CE : ℝ, ∃ nE : ℕ,
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nE) ≤ n →
            OuterExpLE (P n) (fun D => ENNReal.ofReal (lossExact tr n D)) (ENNReal.ofReal (CE * rN n)) ∧
            ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
              (∀ D, ¬ Exceptional D → IsHPM D (hpm D)) →
              P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpm D ≠ tr.S0 n}
                ≤ ENNReal.ofReal (2 * CE * rN n)) := by
  sorry

/-! ## Corollary 1 (fixed effects): proposed at CP1, pending HQ's ruling -/

/-- `n*(b̲, φ, A, s)`: the least `n ≥ 3` with `(C_sel + 1) √((A + ½) log n / n) ≤ φ b̲` (`THM2.md` §1.3). -/
def nStar (s : ℕ) (A φ bl : ℝ) : ℕ :=
  sInf {n : ℕ | 3 ≤ n ∧ (Csel s A + 1) * Real.sqrt ((A + 1 / 2) * Real.log n / n) ≤ φ * bl}

/-- **Corollary 1 (fixed effects).** `THM2.md` §1.3 with notes 7–8: under A1–A6 with `1 ≤ s₀ ≤ s` and A7′(a), if
`b_min ≥ b̲` for a fixed `b̲ > 0`, the conclusions of Theorem 2(b) hold with `C_β := C_sel(s,A) + 1` and
`n_β ≤ n*(b̲, φ, A, s)`. Stated as: (i) A7′(b) holds with this `C_β` at every `n ≥ n*` (so the least such index
`n_β` is at most `n*`); (ii) the `O_P` form of (b), (iii) the inclusion-probability inequality, (iv) the expectation
and HPM/MPM bounds, each from the actual `n_β` on (any index from which A7′(b) holds with `C_β = C_sel + 1`, so
`n_β` itself), with `K_ε`, `n'_ε`, `C_E`, `n_E` chosen before `b̲` and the law (so `C_E`, `n_E` depend only on
`(s, A, L, c_ψ, κ̄, φ)`, note 8). (CP1 Astra read: B1, B2, M1.) -/
theorem cor_fixed_effects (s : ℕ) (A L cψ κbar φ : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) :
    -- (i) A7′(b) with `C_β = C_sel + 1` from `n*` on, hence `n_β ≤ n*`
    (∀ bl : ℝ, 0 < bl → ∀ (tr : TruthSeq), Dimension tr A →
      (∀ n : ℕ, ∀ j ∈ tr.S0 n, bl ≤ tr.beff n j) →
      ∀ n : ℕ, nStar s A φ bl ≤ n → BetaMinAt tr φ (Csel s A + 1) n) ∧
    -- (ii) (b) in probability
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ, ∀ bl : ℝ, 0 < bl →
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        (∀ n : ℕ, ∀ j ∈ tr.S0 n, bl ≤ tr.beff n j) →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ (Csel s A + 1) n) →
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nε) ≤ n →
            P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε) ∧
    -- (iii) (b): inclusion probabilities, on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) ∧
    -- (iv) expectation bound and HPM = MPM = S₀
    (∃ CE : ℝ, ∃ nE : ℕ, ∀ bl : ℝ, 0 < bl →
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        (∀ n : ℕ, ∀ j ∈ tr.S0 n, bl ≤ tr.beff n j) →
        ∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ (Csel s A + 1) n) →
          ∀ n : ℕ, max (nWindow tr s A L cψ) (max nβ nE) ≤ n →
            OuterExpLE (P n) (fun D => ENNReal.ofReal (lossExact tr n D)) (ENNReal.ofReal (CE * rN n)) ∧
            ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
              (∀ D, ¬ Exceptional D → IsHPM D (hpm D)) →
              P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpm D ≠ tr.S0 n}
                ≤ ENNReal.ofReal (2 * CE * rN n)) := by
  sorry

end SmcBvs
