import SmcBvs.ThmD.Companion
import SmcBvs.Design.B2
import SmcBvs.Posterior.Basic

/-!
# Theorem 2 (`thm:select`, selection consistency) and Corollary 1: constants and definitions of the Lean statement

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

/-! ## Corollary 1 (fixed effects)

The theorems `thm_th_select` and `cor_fixed_effects` are in `ThmS/Proof.lean`. -/

/-- `n*(b̲, φ, A, s)`: the least `n ≥ 3` with `(C_sel + 1) √((A + ½) log n / n) ≤ φ b̲` (`THM2.md` §1.3). -/
def nStar (s : ℕ) (A φ bl : ℝ) : ℕ :=
  sInf {n : ℕ | 3 ≤ n ∧ (Csel s A + 1) * Real.sqrt ((A + 1 / 2) * Real.log n / n) ≤ φ * bl}


end SmcBvs
