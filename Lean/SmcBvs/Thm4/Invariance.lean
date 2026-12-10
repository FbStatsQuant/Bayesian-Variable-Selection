import SmcBvs.Thm4.Statement
import SmcBvs.Thm4.Positive
import SmcBvs.Thm4.ReversibilityCore

/-!
# Theorem 4: bridge from `ReversibilityCore` (Lemmas 0, 3, 4) to the objects of `Statement.lean`

* **Model translation.** `toModelSpec D hD ss : RevCore.ModelSpec` (with `p`, `K = Kc D`, `J = ss.J`,
  `B = ss.B`, `m = mS D`, `w = wPrior (pret D)`, `blockOf`, `nbr` of `ss`), and the equalities of
  `Omega`, `eBlock`, `FTable`, `D0Table`, `pi0`, `dFunc`, `gammaPhi`, `qPhi`, `oProb`.
* **Lemma 0 bridge.** `D0_pos`, `eBlock_pos`, `FTable_pos_iff`, `FTable_eq`, `lem0_denominators`,
  `lem0_samplerLaw` for the `Statement.lean` tables.
* **`ξ`-marginalisation.** A record of `Statement.lean` stores the independence proposal `ξ`; summing it
  out gives the record kernel of `RevCore` (`sum_stepProb_indep`, `sum_Rker_xi`, `sum_Rker_mul`).
* **Lemma 3 bridge.** Nonnegativity, support on `Omega D`, unit row sums and `q_φ`-invariance of
  `stepProb`, `Rker`, `Kker`, `KTker`; posterior invariance of `Kker D ss 1`.
* **Lemma 4 bridge.** `piBar` is a probability, `piBar(h_j) = PIP_j`, `piBar(f_0) = 1`,
  `piBar(f_{j+1}) = 0`, `|f_k| ≤ 1`.

`toModelSpec` is an `abbrev`, so `(toModelSpec D hD ss).p` is reducibly `p` and the finsets of
`Statement.lean` (over `Fin p`) are reducibly finsets over `Fin (toModelSpec D hD ss).p`. The number
of steps `(toModelSpec D hD ss).mstar` is only definitionally (not reducibly) `mStar p ss.B`; every
step that mixes the two is done by elaboration at default transparency (`show`, `exact`, `calc`).
-/

noncomputable section
open scoped BigOperators
open Finset

namespace SmcBvs.Thm4.Invariance

/-! ## 1. The model translation -/

theorem one_le_J {p : ℕ} (hp : 1 ≤ p) (ss : SamplerSettings p) : 1 ≤ ss.J := by
  have := (ss.blocks.blockOf ⟨0, hp⟩).isLt
  omega

theorem Kc_le_p {n p : ℕ} (D : Data n p) (hD : ValidData D) : Kc D ≤ p := by
  rw [Positive.Kc_eq D hD]
  exact min_le_left _ _

theorem wPrior_pos_of_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (k : ℕ) (hk : k ≤ Kc D) :
    0 < wPrior (pret D) k := by
  have h1 := Kc_le_p D hD
  have h2 := Positive.pret_eq D hD
  have hp := hD.2.1
  have hc : (0 : ℝ) < (Nat.choose (2 * pret D - 1) k : ℝ) := by
    exact_mod_cast Nat.choose_pos (by omega)
  unfold wPrior
  positivity

/-- The `RevCore` model specification of the data `D` and the sampler settings `ss` (reducible, so
that its fields are reducibly the corresponding objects of `Statement.lean`). -/
abbrev toModelSpec {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    RevCore.ModelSpec :=
  { p := p
    K := Kc D
    J := ss.J
    B := ss.B
    one_le_p := hD.2.1
    K_le_p := Kc_le_p D hD
    one_le_J := one_le_J hD.2.1 ss
    m := mS D
    m_pos := Positive.mS_pos_of_valid D hD
    w := wPrior (pret D)
    w_pos := wPrior_pos_of_le D hD
    blockOf := ss.blocks.blockOf
    nbr := ss.graph.nbr
    nbr_symm := ss.graph.symm
    nbr_irrefl := ss.graph.irrefl }

theorem toModelSpec_K {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    (toModelSpec D hD ss).K = Kc D := rfl

theorem toModelSpec_p {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    (toModelSpec D hD ss).p = p := rfl

theorem toModelSpec_nbr {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    (toModelSpec D hD ss).nbr = ss.graph.nbr := rfl

theorem Omega_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    Omega D = (toModelSpec D hD ss).Omega := by
  show (retained D).powerset.filter (fun S => S.card ≤ capK n (pret D)) =
    (univ : Finset (Fin p)).powerset.filter (fun S => S.card ≤ capK n (pret D))
  rw [Positive.retained_eq_univ D hD]

theorem mem_Omega_iff {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (S : Finset (Fin p)) : S ∈ Omega D ↔ S ∈ (toModelSpec D hD ss).Omega :=
  Iff.of_eq (congrArg (fun T : Finset (Finset (Fin p)) => S ∈ T) (Omega_eq D hD ss))

theorem mem_Omega_of_mem {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {S : Finset (Fin p)} (hS : S ∈ Omega D) : S ∈ (toModelSpec D hD ss).Omega :=
  (mem_Omega_iff D hD ss S).mp hS

theorem notMem_Omega_of_notMem {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) {S : Finset (Fin p)} (hS : S ∉ Omega D) :
    S ∉ (toModelSpec D hD ss).Omega :=
  fun h => hS ((mem_Omega_iff D hD ss S).mpr h)

theorem blockN_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (b : ℕ) :
    blockN ss b = (toModelSpec D hD ss).blockN b := by
  show blockN ss b = univ.filter (fun i : Fin p => (ss.blocks.blockOf i : ℕ) = b)
  unfold blockN
  split_ifs with h
  · show univ.filter (fun i => ss.blocks.blockOf i = ⟨b, h⟩) = _
    exact Finset.filter_congr (fun i _ => Fin.ext_iff)
  · symm
    refine Finset.filter_eq_empty_iff.mpr (fun i _ hi => h ?_)
    have h1 := (ss.blocks.blockOf i).isLt
    have h2 : (ss.blocks.blockOf i : ℕ) = b := hi
    omega

theorem eBlock_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (b j : ℕ) :
    eBlock D ss b j = (toModelSpec D hD ss).eBlock b j := by
  by_cases hj : j ≤ Kc D
  · rewrite [RevCore.ModelSpec.eBlock_eq_of_le _ b j hj, eBlock, ite_eq_left hj, blockN_eq D hD ss]
    exact rfl
  · rw [eBlock, ite_eq_right hj, RevCore.ModelSpec.eBlock, ite_eq_right]
    intro h
    exact hj (h.trans (min_le_right _ _))

theorem FTable_eq_rev {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    FTable D ss = (toModelSpec D hD ss).FTable := by
  funext b k
  induction b generalizing k with
  | zero => simp only [FTable, RevCore.ModelSpec.FTable]
  | succ b ih =>
    simp only [FTable, RevCore.ModelSpec.FTable]
    exact Finset.sum_congr rfl (fun j _ => by rw [eBlock_eq D hD ss, ih])

theorem D0_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    D0Table D ss = (toModelSpec D hD ss).D0 := by
  rewrite [D0Table, RevCore.ModelSpec.D0, FTable_eq_rev D hD ss]
  exact rfl

theorem modelPrior_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (S : Finset (Fin p)) : modelPrior D S = (toModelSpec D hD ss).varpi S := by
  show wPrior (pret D) S.card /
      ∑ k' ∈ range (capK n (pret D) + 1), (Nat.choose (pret D) k' : ℝ) * wPrior (pret D) k' =
    wPrior (pret D) S.card /
      ∑ k ∈ range (capK n (pret D) + 1), (Nat.choose p k : ℝ) * wPrior (pret D) k
  rw [Positive.pret_eq D hD]

theorem gamma0_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (S : Finset (Fin p)) : gamma0 D ss S = (toModelSpec D hD ss).gamma0 S := by
  show modelPrior D S * ∏ b : Fin ss.J, rRatio D (S ∩ ss.blocks.block b) = _
  rewrite [modelPrior_eq D hD ss S]
  exact rfl

theorem Z0bar_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    Z0bar D ss = (toModelSpec D hD ss).Z0bar := by
  rw [Z0bar, RevCore.ModelSpec.Z0bar, Omega_eq D hD ss]
  exact Finset.sum_congr rfl (fun S _ => gamma0_eq D hD ss S)

theorem pi0_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (S : Finset (Fin p)) : pi0 D ss S = (toModelSpec D hD ss).pi0 S := by
  by_cases hS : S ∈ Omega D
  · have hS' := mem_Omega_of_mem D hD ss hS
    rw [pi0, ite_eq_left hS, RevCore.ModelSpec.pi0, ite_eq_left hS', gamma0_eq D hD ss S,
      Z0bar_eq D hD ss]
  · have hS' := notMem_Omega_of_notMem D hD ss hS
    rw [pi0, ite_eq_right hS, RevCore.ModelSpec.pi0, ite_eq_right hS']

theorem dFunc_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (S : Finset (Fin p)) : dFunc D ss S = (toModelSpec D hD ss).dFunc S := rfl

theorem gammaPhi_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (φ : ℝ)
    (S : Finset (Fin p)) : gammaPhi D ss φ S = (toModelSpec D hD ss).gammaPhi φ S := by
  by_cases hS : S ∈ Omega D
  · have hS' := mem_Omega_of_mem D hD ss hS
    rw [gammaPhi, ite_eq_left hS, RevCore.ModelSpec.gammaPhi, ite_eq_left hS', gamma0_eq D hD ss S,
      dFunc_eq D hD ss S]
  · have hS' := notMem_Omega_of_notMem D hD ss hS
    rw [gammaPhi, ite_eq_right hS, RevCore.ModelSpec.gammaPhi, ite_eq_right hS']

theorem qPhi_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (φ : ℝ)
    (S : Finset (Fin p)) : qPhi D ss φ S = (toModelSpec D hD ss).qPhi φ S := by
  have hZ : ∑ S' ∈ Omega D, gammaPhi D ss φ S' = (toModelSpec D hD ss).Zphi φ := by
    rw [Omega_eq D hD ss]
    exact Finset.sum_congr rfl (fun T _ => gammaPhi_eq D hD ss φ T)
  show gammaPhi D ss φ S / ∑ S' ∈ Omega D, gammaPhi D ss φ S' =
    (toModelSpec D hD ss).gammaPhi φ S / (toModelSpec D hD ss).Zphi φ
  rw [hZ, gammaPhi_eq D hD ss φ S]

theorem oProb_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (φ : ℝ)
    (j : Fin p) (S : Finset (Fin p)) : oProb D ss φ j S = (toModelSpec D hD ss).oProb φ S j := by
  show gammaPhi D ss φ (insert j S) / (gammaPhi D ss φ (insert j S) + gammaPhi D ss φ (S.erase j)) = _
  rewrite [gammaPhi_eq D hD ss φ (insert j S), gammaPhi_eq D hD ss φ (S.erase j)]
  exact rfl

theorem qPhi_eq_zero_of_not_mem {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (φ : ℝ) {S : Finset (Fin p)} (hS : S ∉ Omega D) :
    qPhi D ss φ S = 0 :=
  (qPhi_eq D hD ss φ S).trans
    ((toModelSpec D hD ss).qPhi_out φ (notMem_Omega_of_notMem D hD ss hS))

theorem piPost_eq_zero_of_not_mem {n p : ℕ} (D : Data n p) (hD : ValidData D)
    {S : Finset (Fin p)} (hS : S ∉ Omega D) : piPost D S = 0 := by
  rw [Positive.piPost_eq D hD S, ite_eq_right hS]

theorem piPost_eq_qPhi {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (S : Finset (Fin p)) : piPost D S = (toModelSpec D hD ss).qPhi 1 S :=
  (Positive.qPhi_one_eq_piPost D ss hD S).symm.trans (qPhi_eq D hD ss 1 S)

/-- A product congruence used for the term-mode bridges. -/
theorem mul_congr_br {a b c d : ℝ} (h₁ : a = b) (h₂ : c = d) : a * c = b * d := by
  rw [h₁, h₂]

/-! ## 2. Lemma 0 for the tables of `Statement.lean` -/

theorem D0_pos {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    0 < D0Table D ss := by
  rw [D0_eq D hD ss]
  exact (toModelSpec D hD ss).D0_pos

theorem eBlock_pos {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (b j : ℕ)
    (hj : j ≤ min (blockN ss b).card (Kc D)) : 0 < eBlock D ss b j := by
  rw [eBlock_eq D hD ss]
  rw [blockN_eq D hD ss] at hj
  exact (toModelSpec D hD ss).eBlock_pos b j hj

/-- `F_b(k) = ∑_{S ⊆ C_1 ∪ ⋯ ∪ C_b, |S| = k} ∏_{i < b} r(S ∩ C_{i+1})` for `k ≤ K`. -/
theorem FTable_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (b k : ℕ)
    (hk : k ≤ Kc D) :
    FTable D ss b k = ∑ S ∈ (univ.filter fun i => (ss.blocks.blockOf i : ℕ) < b).powersetCard k,
      ∏ i ∈ range b, rRatio D (S ∩ blockN ss i) := by
  rw [FTable_eq_rev D hD ss, RevCore.ModelSpec.FTable_eq _ b k hk]
  simp only [blockN_eq D hD ss]
  rfl

theorem FTable_pos_iff {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (b k : ℕ) (hk : k ≤ Kc D) :
    0 < FTable D ss b k ↔ k ≤ (univ.filter fun i => (ss.blocks.blockOf i : ℕ) < b).card := by
  rw [FTable_eq_rev D hD ss]
  exact (toModelSpec D hD ss).FTable_pos_iff b k hk

/-- **Lemma 0, denominators.** Along every outcome of nonzero probability of the backward sampler,
`D_0 > 0`, every `F_i(s_i) > 0` and every `e_i(j_i) > 0` (the tables of `Statement.lean`). -/
theorem lem0_denominators {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (o : (toModelSpec D hD ss).Outcome) (h : (toModelSpec D hD ss).outcomeProb o ≠ 0) :
    0 < D0Table D ss ∧
      (∀ i ≤ ss.J, 0 < FTable D ss i
        ((toModelSpec D hD ss).remSize ((toModelSpec D hD ss).oK o) ((toModelSpec D hD ss).oJs o) i)) ∧
      ∀ i < ss.J, 0 < eBlock D ss i ((toModelSpec D hD ss).oJs o i) := by
  rw [D0_eq D hD ss, FTable_eq_rev D hD ss]
  simp only [eBlock_eq D hD ss]
  exact (toModelSpec D hD ss).lem0_denominators o h

/-- **Lemma 0.** The backward sampler returns `s ∈ Ω` with probability `π₀(s)`. -/
theorem lem0_samplerLaw {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (s : Finset (Fin p)) (hs : s ∈ Omega D) :
    (toModelSpec D hD ss).samplerLaw s = pi0 D ss s :=
  ((toModelSpec D hD ss).lem0_samplerLaw s (mem_Omega_of_mem D hD ss hs)).trans
    (pi0_eq D hD ss s).symm

/-! ## 3. Labels and orders -/

/-- The `RevCore` label of a `Statement.lean` label. -/
def toRevLabel {p B : ℕ} : SmcBvs.StepLabel p B → RevCore.StepLabel p B
  | .gibbs j => .gibbs j
  | .unifSwap => .uswap
  | .nbrSwap b => .nswap b
  | .indep => .indep

/-- The position (number) of a label. -/
def posOf (p B : ℕ) : RevCore.StepLabel p B → Fin (mStar p B)
  | .gibbs j => ⟨j.1, by have := j.isLt; unfold mStar; omega⟩
  | .uswap => ⟨p, by unfold mStar; omega⟩
  | .nswap b => ⟨p + 1 + b.1, by have := b.isLt; unfold mStar; omega⟩
  | .indep => ⟨p + 1 + B, by unfold mStar; omega⟩

theorem labelOf_of_lt {p B : ℕ} {k : Fin (mStar p B)} (h : k.1 < p) :
    labelOf k = .gibbs ⟨k.1, h⟩ := by
  unfold labelOf
  rw [dite_eq_left h]

theorem labelOf_of_eq {p B : ℕ} {k : Fin (mStar p B)} (h : k.1 = p) : labelOf k = .unifSwap := by
  have h1 : ¬ k.1 < p := by omega
  unfold labelOf
  rw [dite_eq_right h1, dite_eq_left h]

theorem labelOf_of_nbr {p B : ℕ} {k : Fin (mStar p B)} (h0 : p < k.1) (h : k.1 < p + 1 + B) :
    labelOf k = .nbrSwap ⟨k.1 - (p + 1), by omega⟩ := by
  have h1 : ¬ k.1 < p := by omega
  have h2 : ¬ k.1 = p := by omega
  unfold labelOf
  rw [dite_eq_right h1, dite_eq_right h2, dite_eq_left h]

theorem labelOf_of_ge {p B : ℕ} {k : Fin (mStar p B)} (h : p + 1 + B ≤ k.1) :
    labelOf k = .indep := by
  have h1 : ¬ k.1 < p := by omega
  have h2 : ¬ k.1 = p := by omega
  have h3 : ¬ k.1 < p + 1 + B := by omega
  unfold labelOf
  rw [dite_eq_right h1, dite_eq_right h2, dite_eq_right h3]

theorem toRevLabel_labelOf_posOf {p B : ℕ} (ℓ : RevCore.StepLabel p B) :
    toRevLabel (labelOf (posOf p B ℓ)) = ℓ := by
  cases ℓ with
  | gibbs j =>
    rw [labelOf_of_lt (k := posOf p B (.gibbs j)) j.isLt]
    rfl
  | uswap =>
    rw [labelOf_of_eq (k := posOf p B .uswap) rfl]
    rfl
  | nswap b =>
    have hb := b.isLt
    rw [labelOf_of_nbr (k := posOf p B (.nswap b)) (show p < p + 1 + b.1 by omega)
      (show p + 1 + b.1 < p + 1 + B by omega)]
    show RevCore.StepLabel.nswap _ = _
    congr 1
    ext
    show p + 1 + b.1 - (p + 1) = b.1
    omega
  | indep =>
    rw [labelOf_of_ge (k := posOf p B .indep) (le_refl (p + 1 + B))]
    rfl

theorem posOf_labelOf {p B : ℕ} (k : Fin (mStar p B)) : posOf p B (toRevLabel (labelOf k)) = k := by
  have hk : k.1 < p + B + 2 := k.isLt
  by_cases h1 : k.1 < p
  · rw [labelOf_of_lt h1]
    exact Fin.ext rfl
  by_cases h2 : k.1 = p
  · rw [labelOf_of_eq h2]
    exact Fin.ext h2.symm
  by_cases h3 : k.1 < p + 1 + B
  · rw [labelOf_of_nbr (by omega) h3]
    apply Fin.ext
    show p + 1 + (k.1 - (p + 1)) = k.1
    omega
  · rw [labelOf_of_ge (by omega)]
    apply Fin.ext
    show p + 1 + B = k.1
    omega

/-- The numbering of the labels as an equivalence with the `RevCore` labels. -/
def labelEquiv (p B : ℕ) : Fin (mStar p B) ≃ RevCore.StepLabel p B where
  toFun k := toRevLabel (labelOf k)
  invFun := posOf p B
  left_inv := posOf_labelOf
  right_inv := toRevLabel_labelOf_posOf

theorem labelEquiv_apply {p B : ℕ} (k : Fin (mStar p B)) :
    labelEquiv p B k = toRevLabel (labelOf k) := rfl

theorem labelEquiv_symm_apply {p B : ℕ} (ℓ : RevCore.StepLabel p B) :
    (labelEquiv p B).symm ℓ = posOf p B ℓ := rfl

theorem labelEquiv_symm_gibbs {p B : ℕ} (j : Fin p) :
    (labelEquiv p B).symm (.gibbs j) = gibbsPos j := rfl

theorem labelOf_posOf_indep (p B : ℕ) : labelOf (posOf p B .indep) = .indep :=
  labelOf_of_ge (k := posOf p B .indep) (le_refl (p + 1 + B))

/-- The `RevCore` order of a bijective `Statement.lean` order `σ` (position ↦ label number). -/
def σToEquiv {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)) (hσ : Function.Bijective σ) :
    (toModelSpec D hD ss).Order :=
  (Equiv.ofBijective σ hσ).trans (labelEquiv p ss.B)

theorem σToEquiv_apply {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)) (hσ : Function.Bijective σ)
    (k : Fin (mStar p ss.B)) : σToEquiv D hD ss σ hσ k = toRevLabel (labelOf (σ k)) := rfl

theorem σToEquiv_symm_comp {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (τ : (toModelSpec D hD ss).Order)
    (h : Function.Bijective (fun k : Fin (mStar p ss.B) => (labelEquiv p ss.B).symm (τ k))) :
    σToEquiv D hD ss (fun k : Fin (mStar p ss.B) => (labelEquiv p ss.B).symm (τ k)) h = τ := by
  ext k
  show labelEquiv p ss.B ((labelEquiv p ss.B).symm (τ k)) = τ k
  exact Equiv.apply_symm_apply _ _

theorem comp_σToEquiv {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)) (hσ : Function.Bijective σ) :
    (fun k => (labelEquiv p ss.B).symm (σToEquiv D hD ss σ hσ k)) = σ := by
  funext k
  show (labelEquiv p ss.B).symm (labelEquiv p ss.B (σ k)) = σ k
  exact Equiv.symm_apply_apply _ _

/-- Sums over the orders: the non-bijective `σ` carry no mass, the bijective ones are the `RevCore`
orders. -/
theorem sum_order_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (F : (Fin (mStar p ss.B) → Fin (mStar p ss.B)) → ℝ)
    (hF : ∀ σ, ¬ Function.Bijective σ → F σ = 0) :
    ∑ τ : (toModelSpec D hD ss).Order, F (fun k => (labelEquiv p ss.B).symm (τ k)) = ∑ σ, F σ := by
  apply Finset.sum_bij_ne_zero (fun τ _ _ => fun k => (labelEquiv p ss.B).symm (τ k))
  · intros; exact mem_univ _
  · intro τ₁ _ _ τ₂ _ _ h
    ext k
    exact (labelEquiv p ss.B).symm.injective (congrFun h k)
  · intro σ _ hσ
    have hb : Function.Bijective σ := by
      by_contra hb
      exact hσ (hF σ hb)
    have he := comp_σToEquiv D hD ss σ hb
    refine ⟨σToEquiv D hD ss σ hb, mem_univ _, ?_, he⟩
    exact fun h0 => hσ ((congrArg F he).symm.trans h0)
  · intros; rfl

/-! ## 4. The elementary steps -/

theorem stepProb_gibbs_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) (j : Fin p) (S S' ξ : Finset (Fin p)) :
    stepProb D ss φ (.gibbs j) S S' ξ = (toModelSpec D hD ss).stepKer φ (.gibbs j) S S' := by
  have eR : (toModelSpec D hD ss).stepKer φ (.gibbs j) S S' =
      oProb D ss φ j S * (if S' = insert j S then (1 : ℝ) else 0) +
        (1 - oProb D ss φ j S) * (if S' = S.erase j then (1 : ℝ) else 0) := by
    rewrite [oProb_eq D hD ss φ j S]
    exact rfl
  refine Eq.trans ?_ eR.symm
  show (if S' = insert j S then oProb D ss φ j S else 0) +
      (if S' = S.erase j then 1 - oProb D ss φ j S else 0) = _
  split_ifs <;> ring

theorem stepProb_unifSwap_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) (S S' ξ : Finset (Fin p)) :
    stepProb D ss φ .unifSwap S S' ξ = (toModelSpec D hD ss).stepKer φ .uswap S S' := by
  have eR : (toModelSpec D hD ss).stepKer φ .uswap S S' =
      (if S.card = 0 ∨ S.card = p then (1 : ℝ) else 0) * (if S' = S then (1 : ℝ) else 0) +
        ∑ c : Fin p × Fin p,
          (if c.1 ∈ S ∧ c.2 ∉ S then 1 / ((S.card : ℝ) * ((p - S.card : ℕ) : ℝ)) else 0) *
            (min 1 (gammaPhi D ss φ (insert c.2 (S.erase c.1)) / gammaPhi D ss φ S) *
                (if S' = insert c.2 (S.erase c.1) then (1 : ℝ) else 0) +
              (1 - min 1 (gammaPhi D ss φ (insert c.2 (S.erase c.1)) / gammaPhi D ss φ S)) *
                (if S' = S then (1 : ℝ) else 0)) := by
    simp only [gammaPhi_eq D hD ss φ]
    rfl
  refine Eq.trans ?_ eR.symm
  show (if S.card = 0 ∨ S.card = p then (if S' = S then (1 : ℝ) else 0) else
      ∑ j ∈ S, ∑ l ∈ univ \ S, (1 / ((S.card : ℝ) * ((p : ℝ) - S.card))) *
        ((if S' = insert l (S.erase j) then
            min 1 (gammaPhi D ss φ (insert l (S.erase j)) / gammaPhi D ss φ S) else 0) +
          (if S' = S then
            1 - min 1 (gammaPhi D ss φ (insert l (S.erase j)) / gammaPhi D ss φ S) else 0))) = _
  have hle : S.card ≤ p := by simpa using Finset.card_le_univ S
  by_cases hst : S.card = 0 ∨ S.card = p
  · have hz : ∀ c : Fin p × Fin p, ¬ (c.1 ∈ S ∧ c.2 ∉ S) := by
      rintro c ⟨h1, h2⟩
      rcases hst with h | h
      · rw [Finset.card_eq_zero] at h
        rw [h] at h1
        exact Finset.notMem_empty _ h1
      · have hS : S = univ := Finset.eq_univ_of_card S (by simpa using h)
        rw [hS] at h2
        exact h2 (mem_univ _)
    simp only [hst, hz, ↓reduceIte, one_mul, zero_mul, Finset.sum_const_zero, add_zero]
  · rw [ite_eq_right hst, ite_eq_right hst, zero_mul, zero_add, Fintype.sum_prod_type,
      ← Finset.sum_subset (subset_univ S)]
    · refine Finset.sum_congr rfl fun j hj => ?_
      rw [← Finset.sum_subset (subset_univ (univ \ S))]
      · refine Finset.sum_congr rfl fun l hl => ?_
        have hl' : l ∉ S := (Finset.mem_sdiff.mp hl).2
        dsimp only
        rw [ite_eq_left (show j ∈ S ∧ l ∉ S from ⟨hj, hl'⟩), Nat.cast_sub hle]
        split_ifs <;> ring
      · intro l _ hl
        have hlS : l ∈ S := by simpa using hl
        dsimp only
        rw [ite_eq_right (fun h : j ∈ S ∧ l ∉ S => h.2 hlS), zero_mul]
    · intro j _ hj
      refine Finset.sum_eq_zero fun l _ => ?_
      dsimp only
      rw [ite_eq_right (fun h : j ∈ S ∧ l ∉ S => hj h.1), zero_mul]

theorem stepProb_nbrSwap_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) (b : Fin ss.B) (S S' ξ : Finset (Fin p)) :
    stepProb D ss φ (.nbrSwap b) S S' ξ = (toModelSpec D hD ss).stepKer φ (.nswap b) S S' := by
  have eR : (toModelSpec D hD ss).stepKer φ (.nswap b) S S' =
      ((if S = ∅ then (1 : ℝ) else 0) +
          ∑ j ∈ S, if ss.graph.nbr j \ S = ∅ then 1 / (S.card : ℝ) else 0) *
          (if S' = S then (1 : ℝ) else 0) +
        ∑ c : Fin p × Fin p,
          (if c.1 ∈ S ∧ c.2 ∈ ss.graph.nbr c.1 \ S then
              1 / ((S.card : ℝ) * ((ss.graph.nbr c.1 \ S).card : ℝ)) else 0) *
            (min 1 (gammaPhi D ss φ (insert c.2 (S.erase c.1)) / gammaPhi D ss φ S *
                (((ss.graph.nbr c.1 \ S).card : ℝ) /
                  ((ss.graph.nbr c.2 \ insert c.2 (S.erase c.1)).card : ℝ))) *
                (if S' = insert c.2 (S.erase c.1) then (1 : ℝ) else 0) +
              (1 - min 1 (gammaPhi D ss φ (insert c.2 (S.erase c.1)) / gammaPhi D ss φ S *
                (((ss.graph.nbr c.1 \ S).card : ℝ) /
                  ((ss.graph.nbr c.2 \ insert c.2 (S.erase c.1)).card : ℝ)))) *
                (if S' = S then (1 : ℝ) else 0)) := by
    simp only [gammaPhi_eq D hD ss φ]
    rfl
  refine Eq.trans ?_ eR.symm
  show (if S = ∅ then (if S' = S then (1 : ℝ) else 0) else
      ∑ j ∈ S, (1 / (S.card : ℝ)) *
        (if ss.graph.nbr j \ S = ∅ then (if S' = S then (1 : ℝ) else 0) else
          ∑ l ∈ ss.graph.nbr j \ S, (1 / ((ss.graph.nbr j \ S).card : ℝ)) *
            ((if S' = insert l (S.erase j) then
                min 1 (gammaPhi D ss φ (insert l (S.erase j)) / gammaPhi D ss φ S *
                  (((ss.graph.nbr j \ S).card : ℝ) /
                    ((ss.graph.nbr l \ insert l (S.erase j)).card : ℝ))) else 0) +
              (if S' = S then
                1 - min 1 (gammaPhi D ss φ (insert l (S.erase j)) / gammaPhi D ss φ S *
                  (((ss.graph.nbr j \ S).card : ℝ) /
                    ((ss.graph.nbr l \ insert l (S.erase j)).card : ℝ))) else 0)))) = _
  by_cases hS : S = ∅
  · have hP : ∀ c : Fin p × Fin p, ¬ (c.1 ∈ S ∧ c.2 ∈ ss.graph.nbr c.1 \ S) := by
      rintro c ⟨h1, -⟩
      rw [hS] at h1
      exact Finset.notMem_empty _ h1
    have hsum0 : ∑ j ∈ S, (if ss.graph.nbr j \ S = ∅ then 1 / (S.card : ℝ) else 0) = 0 := by
      rw [hS, Finset.sum_empty]
    rw [ite_eq_left hS, ite_eq_left hS, hsum0, add_zero, one_mul]
    simp only [hP, ↓reduceIte, zero_mul, Finset.sum_const_zero, add_zero]
  · rw [ite_eq_right hS, ite_eq_right hS, zero_add, Finset.sum_mul, Fintype.sum_prod_type,
      ← Finset.sum_subset (subset_univ S), ← Finset.sum_add_distrib]
    · refine Finset.sum_congr rfl fun j hj => ?_
      dsimp only
      by_cases hN : ss.graph.nbr j \ S = ∅
      · rw [ite_eq_left hN, ite_eq_left hN]
        have hP : ∀ l : Fin p, ¬ (j ∈ S ∧ l ∈ ss.graph.nbr j \ S) := fun l h => by
          rw [hN] at h
          exact Finset.notMem_empty _ h.2
        simp only [hP, ↓reduceIte, zero_mul, Finset.sum_const_zero, add_zero]
      · rw [ite_eq_right hN, ite_eq_right hN, zero_mul, zero_add, Finset.mul_sum,
          ← Finset.sum_subset (subset_univ (ss.graph.nbr j \ S))]
        · refine Finset.sum_congr rfl fun l hl => ?_
          rw [ite_eq_left (show j ∈ S ∧ l ∈ ss.graph.nbr j \ S from ⟨hj, hl⟩)]
          split_ifs <;> ring
        · intro l _ hl
          rw [ite_eq_right (fun h : j ∈ S ∧ l ∈ ss.graph.nbr j \ S => hl h.2), zero_mul]
    · intro j _ hj
      refine Finset.sum_eq_zero fun l _ => ?_
      dsimp only
      rw [ite_eq_right (fun h : j ∈ S ∧ l ∈ ss.graph.nbr j \ S => hj h.1), zero_mul]

/-- **`ξ`-marginalisation of the independence step.** -/
theorem sum_stepProb_indep {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) (S S' : Finset (Fin p)) :
    ∑ ξ, stepProb D ss φ .indep S S' ξ = (toModelSpec D hD ss).stepKer φ .indep S S' := by
  have eR : (toModelSpec D hD ss).stepKer φ .indep S S' =
      (0 : ℝ) * (if S' = S then (1 : ℝ) else 0) +
        ∑ ξ : Finset (Fin p), pi0 D ss ξ *
          (min 1 (Real.exp (φ * (dFunc D ss ξ - dFunc D ss S))) * (if S' = ξ then (1 : ℝ) else 0) +
            (1 - min 1 (Real.exp (φ * (dFunc D ss ξ - dFunc D ss S)))) *
              (if S' = S then (1 : ℝ) else 0)) := by
    simp only [pi0_eq D hD ss]
    rfl
  refine Eq.trans ?_ eR.symm
  rw [zero_mul, zero_add]
  refine Finset.sum_congr rfl fun ξ _ => ?_
  show pi0 D ss ξ *
      ((if S' = ξ then min 1 (Real.exp (φ * (dFunc D ss ξ - dFunc D ss S))) else 0) +
        (if S' = S then 1 - min 1 (Real.exp (φ * (dFunc D ss ξ - dFunc D ss S))) else 0)) = _
  split_ifs <;> ring

theorem stepProb_eq_stepKer {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) (ℓ : SmcBvs.StepLabel p ss.B) (hℓ : toRevLabel ℓ ≠ .indep) (S S' ξ : Finset (Fin p)) :
    stepProb D ss φ ℓ S S' ξ = (toModelSpec D hD ss).stepKer φ (toRevLabel ℓ) S S' := by
  cases ℓ with
  | gibbs j => exact stepProb_gibbs_eq D hD ss φ j S S' ξ
  | unifSwap => exact stepProb_unifSwap_eq D hD ss φ S S' ξ
  | nbrSwap b => exact stepProb_nbrSwap_eq D hD ss φ b S S' ξ
  | indep => exact absurd rfl hℓ

/-- **Lemma 3 (nonnegativity of the steps).** -/
theorem stepProb_nonneg {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) (ℓ : SmcBvs.StepLabel p ss.B) (S S' ξ : Finset (Fin p)) :
    0 ≤ stepProb D ss φ ℓ S S' ξ := by
  cases ℓ with
  | indep =>
    simp only [stepProb]
    refine mul_nonneg (Positive.pi0_nonneg D ss hD ξ) (add_nonneg ?_ ?_)
    · split_ifs
      · exact le_min zero_le_one (Real.exp_pos _).le
      · exact le_rfl
    · split_ifs
      · exact sub_nonneg.mpr (min_le_left _ _)
      · exact le_rfl
  | gibbs j =>
    rw [stepProb_eq_stepKer D hD ss φ _ (by simp [toRevLabel])]
    exact ((toModelSpec D hD ss).stepKer_rev φ _).nonneg S S'
  | unifSwap =>
    rw [stepProb_eq_stepKer D hD ss φ _ (by simp [toRevLabel])]
    exact ((toModelSpec D hD ss).stepKer_rev φ _).nonneg S S'
  | nbrSwap b =>
    rw [stepProb_eq_stepKer D hD ss φ _ (by simp [toRevLabel])]
    exact ((toModelSpec D hD ss).stepKer_rev φ _).nonneg S S'

/-- **Lemma 3 (the steps stay in `Ω`).** -/
theorem stepProb_eq_zero_of_not_mem {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (φ : ℝ) (ℓ : SmcBvs.StepLabel p ss.B) {S S' : Finset (Fin p)}
    (hS : S ∈ Omega D) (hS' : S' ∉ Omega D) (ξ : Finset (Fin p)) :
    stepProb D ss φ ℓ S S' ξ = 0 := by
  have hS1 : S ∈ (toModelSpec D hD ss).Omega := mem_Omega_of_mem D hD ss hS
  have hS2 : S' ∉ (toModelSpec D hD ss).Omega := notMem_Omega_of_notMem D hD ss hS'
  have hne : S' ≠ S := fun h => hS' (h ▸ hS)
  cases ℓ with
  | indep =>
    simp only [stepProb]
    by_cases hξ : S' = ξ
    · subst hξ
      rw [Positive.pi0_eq_zero_of_not_mem D ss hS', zero_mul]
    · rw [ite_eq_right hξ, ite_eq_right hne]
      ring
  | gibbs j =>
    rw [stepProb_eq_stepKer D hD ss φ _ (by simp [toRevLabel])]
    exact ((toModelSpec D hD ss).stepKer_rev φ _).zero_out S hS1 S' hS2
  | unifSwap =>
    rw [stepProb_eq_stepKer D hD ss φ _ (by simp [toRevLabel])]
    exact ((toModelSpec D hD ss).stepKer_rev φ _).zero_out S hS1 S' hS2
  | nbrSwap b =>
    rw [stepProb_eq_stepKer D hD ss φ _ (by simp [toRevLabel])]
    exact ((toModelSpec D hD ss).stepKer_rev φ _).zero_out S hS1 S' hS2

/-! ## 5. Round records: the `ξ`-marginal is the `RevCore` record kernel -/

theorem chainProb_id_eq_prod {X : Type*} :
    ∀ (n : ℕ) (Rs : Fin n → X → X → ℝ) (xs : Fin (n + 1) → X),
      RevCore.chainProb id n Rs (xs 0) (Fin.tail xs) = ∏ k : Fin n, Rs k (xs k.castSucc) (xs k.succ)
  | 0, _, _ => by simp [RevCore.chainProb]
  | n + 1, Rs, xs => by
    show Rs 0 (xs 0) (Fin.tail xs 0) *
      RevCore.chainProb id n (fun s => Rs s.succ) (Fin.tail xs 0) (Fin.tail (Fin.tail xs)) = _
    rw [chainProb_id_eq_prod n (fun s => Rs s.succ) (Fin.tail xs), Fin.prod_univ_succ]
    rfl

theorem sum_prod_single {ι α : Type*} [Fintype ι] [DecidableEq ι] [Fintype α]
    (f : ι → α → ℝ) (g : ι → ℝ) (k₀ : ι) (hf : ∀ k ≠ k₀, ∀ a, f k a = g k)
    (hk₀ : ∑ a, f k₀ a = g k₀) : ∑ a, ∏ k, f k a = ∏ k, g k := by
  calc ∑ a, ∏ k, f k a = ∑ a, f k₀ a * ∏ k ∈ univ.erase k₀, g k :=
        Finset.sum_congr rfl fun a _ => by
          rw [← Finset.mul_prod_erase univ (fun k => f k a) (mem_univ k₀)]
          congr 1
          exact Finset.prod_congr rfl fun k hk => hf k (Finset.ne_of_mem_erase hk) a
    _ = (∑ a, f k₀ a) * ∏ k ∈ univ.erase k₀, g k := by rw [Finset.sum_mul]
    _ = ∏ k, g k := by rw [hk₀, Finset.mul_prod_erase univ g (mem_univ k₀)]

theorem Rker_of_bij {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ)
    (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)) (xs : Fin (mStar p ss.B + 1) → Finset (Fin p))
    (ξ : Finset (Fin p)) (hσ : Function.Bijective σ) :
    Rker D ss φ (xs 0) (σ, xs, ξ) = (1 / ((mStar p ss.B).factorial : ℝ)) *
      ∏ k : Fin (mStar p ss.B), stepProb D ss φ (labelOf (σ k)) (xs k.castSucc) (xs k.succ) ξ := by
  unfold Rker
  exact ite_eq_left ⟨hσ, rfl⟩

theorem Rker_of_not {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (φ : ℝ)
    (x : Finset (Fin p)) (ρ : RoundRecord p (mStar p ss.B))
    (h : ¬ (Function.Bijective ρ.1 ∧ ρ.2.1 0 = x)) : Rker D ss φ x ρ = 0 := by
  unfold Rker
  exact ite_eq_right h

/-- **`ξ`-marginalisation of a round record.** For a bijective order `σ`, summing the independence
proposal out of `𝐑_φ(x, (σ, path, ξ))` gives the `RevCore` record kernel. -/
theorem sum_Rker_xi {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (φ : ℝ)
    (x : Finset (Fin p)) (σ : Fin (mStar p ss.B) → Fin (mStar p ss.B)) (hσ : Function.Bijective σ)
    (xs : Fin (mStar p ss.B + 1) → Finset (Fin p)) :
    ∑ ξ, Rker D ss φ x (σ, xs, ξ) =
      (toModelSpec D hD ss).Rker φ x (σToEquiv D hD ss σ hσ, xs) := by
  have hc : (Fintype.card (toModelSpec D hD ss).Order : ℝ)⁻¹ =
      1 / ((mStar p ss.B).factorial : ℝ) := by
    rewrite [RevCore.ModelSpec.card_Order, one_div]
    exact rfl
  by_cases h0 : xs 0 = x
  · subst h0
    obtain ⟨k₀, hσk₀⟩ := hσ.2 (posOf p ss.B .indep)
    have hprod : ∑ ξ : Finset (Fin p), ∏ k : Fin (mStar p ss.B),
          stepProb D ss φ (labelOf (σ k)) (xs k.castSucc) (xs k.succ) ξ =
        ∏ k : Fin (mStar p ss.B),
          (toModelSpec D hD ss).stepKer φ (σToEquiv D hD ss σ hσ k) (xs k.castSucc) (xs k.succ) := by
      refine sum_prod_single _ _ k₀ ?_ ?_
      · intro k hk ξ
        have hne : toRevLabel (labelOf (σ k)) ≠ .indep := fun h =>
          hk (hσ.1 ((posOf_labelOf (σ k)).symm.trans ((congrArg (posOf p ss.B) h).trans hσk₀.symm)))
        exact stepProb_eq_stepKer D hD ss φ _ hne _ _ ξ
      · have hl : labelOf (σ k₀) = .indep :=
          (congrArg labelOf hσk₀).trans (labelOf_posOf_indep p ss.B)
        show ∑ ξ : Finset (Fin p), stepProb D ss φ (labelOf (σ k₀)) (xs k₀.castSucc) (xs k₀.succ) ξ =
          (toModelSpec D hD ss).stepKer φ (toRevLabel (labelOf (σ k₀))) (xs k₀.castSucc) (xs k₀.succ)
        rw [hl]
        exact sum_stepProb_indep D hD ss φ _ _
    have h1 : RevCore.chainProb id (toModelSpec D hD ss).mstar
        (fun k => (toModelSpec D hD ss).stepKer φ (σToEquiv D hD ss σ hσ k)) (xs 0) (Fin.tail xs) =
        ∏ k : Fin (mStar p ss.B),
          (toModelSpec D hD ss).stepKer φ (σToEquiv D hD ss σ hσ k) (xs k.castSucc) (xs k.succ) :=
      chainProb_id_eq_prod (mStar p ss.B)
        (fun k => (toModelSpec D hD ss).stepKer φ (σToEquiv D hD ss σ hσ k)) xs
    have hR : (toModelSpec D hD ss).Rker φ (xs 0) (σToEquiv D hD ss σ hσ, xs) =
        (1 / ((mStar p ss.B).factorial : ℝ)) * ∏ k : Fin (mStar p ss.B),
          (toModelSpec D hD ss).stepKer φ (σToEquiv D hD ss σ hσ k) (xs k.castSucc) (xs k.succ) := by
      show (Fintype.card (toModelSpec D hD ss).Order : ℝ)⁻¹ *
          (if xs 0 = xs 0 then RevCore.chainProb id (toModelSpec D hD ss).mstar
            (fun k => (toModelSpec D hD ss).stepKer φ (σToEquiv D hD ss σ hσ k)) (xs 0) (Fin.tail xs)
          else 0) = _
      rw [ite_eq_left (rfl : xs 0 = xs 0), h1, hc]
    calc ∑ ξ, Rker D ss φ (xs 0) (σ, xs, ξ)
        = ∑ ξ : Finset (Fin p), (1 / ((mStar p ss.B).factorial : ℝ)) * ∏ k : Fin (mStar p ss.B),
            stepProb D ss φ (labelOf (σ k)) (xs k.castSucc) (xs k.succ) ξ :=
          Finset.sum_congr rfl fun ξ _ => Rker_of_bij D ss φ σ xs ξ hσ
      _ = (1 / ((mStar p ss.B).factorial : ℝ)) * ∑ ξ : Finset (Fin p), ∏ k : Fin (mStar p ss.B),
            stepProb D ss φ (labelOf (σ k)) (xs k.castSucc) (xs k.succ) ξ :=
          (Finset.mul_sum _ _ _).symm
      _ = (1 / ((mStar p ss.B).factorial : ℝ)) * ∏ k : Fin (mStar p ss.B),
            (toModelSpec D hD ss).stepKer φ (σToEquiv D hD ss σ hσ k) (xs k.castSucc) (xs k.succ) :=
          congrArg ((1 / ((mStar p ss.B).factorial : ℝ)) * ·) hprod
      _ = (toModelSpec D hD ss).Rker φ (xs 0) (σToEquiv D hD ss σ hσ, xs) := hR.symm
  · have hL : ∑ ξ, Rker D ss φ x (σ, xs, ξ) = 0 :=
      Finset.sum_eq_zero fun ξ _ => Rker_of_not D ss φ x (σ, xs, ξ) (fun h => h0 h.2)
    have hR : (toModelSpec D hD ss).Rker φ x (σToEquiv D hD ss σ hσ, xs) = 0 := by
      show (Fintype.card (toModelSpec D hD ss).Order : ℝ)⁻¹ *
          (if xs 0 = x then RevCore.chainProb id (toModelSpec D hD ss).mstar
            (fun k => (toModelSpec D hD ss).stepKer φ (σToEquiv D hD ss σ hσ k)) x (Fin.tail xs)
          else 0) = 0
      rw [ite_eq_right h0, mul_zero]
    exact hL.trans hR.symm

/-- One order and one path: the `ξ`-marginal times a constant. -/
theorem sum_Rker_mul_aux {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) (x : Finset (Fin p)) (τ : (toModelSpec D hD ss).Order)
    (xs : Fin (mStar p ss.B + 1) → Finset (Fin p)) (c : ℝ) :
    ∑ ξ, Rker D ss φ x ((fun k : Fin (mStar p ss.B) => (labelEquiv p ss.B).symm (τ k)), xs, ξ) * c =
      (toModelSpec D hD ss).Rker φ x (τ, xs) * c := by
  have hb : Function.Bijective (fun k : Fin (mStar p ss.B) => (labelEquiv p ss.B).symm (τ k)) :=
    (τ.trans (labelEquiv p ss.B).symm).bijective
  rw [← Finset.sum_mul]
  exact (congrArg (· * c) (sum_Rker_xi D hD ss φ x _ hb xs)).trans
    (congrArg (fun τ' : (toModelSpec D hD ss).Order => (toModelSpec D hD ss).Rker φ x (τ', xs) * c)
      (σToEquiv_symm_comp D hD ss τ hb))

/-- **The record-kernel bridge.** For any function of the order and the path (not of `ξ`), the law
of the round record of `Statement.lean` and the `RevCore` record kernel give the same mean. -/
theorem sum_Rker_mul {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (φ : ℝ)
    (x : Finset (Fin p))
    (G : (Fin (mStar p ss.B) → Fin (mStar p ss.B)) → (Fin (mStar p ss.B + 1) → Finset (Fin p)) → ℝ) :
    ∑ ρ : RoundRecord p (mStar p ss.B), Rker D ss φ x ρ * G ρ.1 ρ.2.1 =
      ∑ ρ' : (toModelSpec D hD ss).RoundRec, (toModelSpec D hD ss).Rker φ x ρ' *
        G (fun k => (labelEquiv p ss.B).symm (ρ'.1 k)) ρ'.2 := by
  simp only [Fintype.sum_prod_type]
  rw [← sum_order_eq D hD ss]
  · refine Finset.sum_congr rfl fun τ _ => Finset.sum_congr rfl fun xs _ => ?_
    exact sum_Rker_mul_aux D hD ss φ x τ xs _
  · intro σ hσ
    exact Finset.sum_eq_zero fun xs _ => Finset.sum_eq_zero fun ξ _ =>
      mul_eq_zero_of_left (Rker_of_not D ss φ x (σ, xs, ξ) (fun h => hσ h.1)) _

/-! ## 6. Lemma 3 for `Rker`, `Kker`, `KTker` -/

theorem Rker_nonneg {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (φ : ℝ)
    (x : Finset (Fin p)) (ρ : RoundRecord p (mStar p ss.B)) : 0 ≤ Rker D ss φ x ρ := by
  unfold Rker
  split_ifs
  · exact mul_nonneg (by positivity)
      (Finset.prod_nonneg fun _ _ => stepProb_nonneg D hD ss φ _ _ _ _)
  · exact le_rfl

theorem Rker_sum_eq_one {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) (x : Finset (Fin p)) : ∑ ρ, Rker D ss φ x ρ = 1 := by
  have h := sum_Rker_mul D hD ss φ x (fun _ _ => 1)
  simp only [mul_one] at h
  rw [h]
  exact (toModelSpec D hD ss).Rker_sum_one φ x

/-- A record of positive probability started in `Ω` stays in `Ω`. -/
theorem Rker_eq_zero_of_path_not_mem {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (φ : ℝ) {x : Finset (Fin p)} (hx : x ∈ Omega D)
    (ρ : RoundRecord p (mStar p ss.B)) (i : Fin (mStar p ss.B + 1)) (hi : ρ.2.1 i ∉ Omega D) :
    Rker D ss φ x ρ = 0 := by
  by_contra hne
  unfold Rker at hne
  split_ifs at hne with hc
  · have hprod := Finset.prod_ne_zero_iff.mp (right_ne_zero_of_mul hne)
    have hall : ∀ i : ℕ, (hi : i < mStar p ss.B + 1) → ρ.2.1 ⟨i, hi⟩ ∈ Omega D := by
      intro i
      induction i with
      | zero =>
        intro h
        rw [show (⟨0, h⟩ : Fin (mStar p ss.B + 1)) = 0 from Fin.ext (by simp), hc.2]
        exact hx
      | succ i ih =>
        intro h
        by_contra hno
        exact hprod ⟨i, by omega⟩ (mem_univ _)
          (stepProb_eq_zero_of_not_mem D hD ss φ _ (ih (by omega)) hno _)
    exact hi (hall i.1 i.2)
  · exact hne rfl

theorem Rker_path_mem {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) {x : Finset (Fin p)} (hx : x ∈ Omega D) {ρ : RoundRecord p (mStar p ss.B)}
    (h : Rker D ss φ x ρ ≠ 0) (i : Fin (mStar p ss.B + 1)) : ρ.2.1 i ∈ Omega D := by
  by_contra hi
  exact h (Rker_eq_zero_of_path_not_mem D hD ss φ hx ρ i hi)

/-- The indicator `1{z = y}` on the models of `Statement.lean`. -/
def indic {p : ℕ} (y z : Finset (Fin p)) : ℝ := if z = y then 1 else 0

theorem Kker_eq {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (φ : ℝ)
    (x y : Finset (Fin p)) :
    Kker D ss φ x y = ∑ ρ' : (toModelSpec D hD ss).RoundRec, (toModelSpec D hD ss).Rker φ x ρ' *
      indic y ((toModelSpec D hD ss).recEnd ρ') := by
  have h1 : Kker D ss φ x y = ∑ ρ : RoundRecord p (mStar p ss.B),
      Rker D ss φ x ρ * indic y (ρ.2.1 (Fin.last (mStar p ss.B))) := by
    unfold Kker
    refine Finset.sum_congr rfl fun ρ _ => ?_
    unfold endState indic
    split_ifs <;> simp
  rw [h1]
  exact sum_Rker_mul D hD ss φ x (fun _ xs => indic y (xs (Fin.last (mStar p ss.B))))

theorem Kker_nonneg {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (φ : ℝ)
    (x y : Finset (Fin p)) : 0 ≤ Kker D ss φ x y :=
  Finset.sum_nonneg fun ρ _ => by
    split_ifs
    · exact Rker_nonneg D hD ss φ x ρ
    · exact le_rfl

theorem Kker_sum_eq_one {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) (x : Finset (Fin p)) : ∑ y, Kker D ss φ x y = 1 := by
  simp only [Kker]
  rw [Finset.sum_comm]
  simp only [Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte]
  exact Rker_sum_eq_one D hD ss φ x

theorem Kker_eq_zero_of_not_mem {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (φ : ℝ) {x y : Finset (Fin p)} (hx : x ∈ Omega D) (hy : y ∉ Omega D) :
    Kker D ss φ x y = 0 := by
  unfold Kker
  refine Finset.sum_eq_zero fun ρ _ => ?_
  split_ifs with he
  · exact Rker_eq_zero_of_path_not_mem D hD ss φ hx ρ (Fin.last _) (by rw [← he] at hy; exact hy)
  · rfl

theorem Kker_sum_Omega_eq_one {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) {x : Finset (Fin p)} (hx : x ∈ Omega D) : ∑ y ∈ Omega D, Kker D ss φ x y = 1 := by
  rw [Finset.sum_subset (subset_univ (Omega D))
    (fun y _ hy => Kker_eq_zero_of_not_mem D hD ss φ hx hy)]
  exact Kker_sum_eq_one D hD ss φ x

/-- The end state of a round started from `q_φ` has law `q_φ` (functional form). -/
theorem Rker_funInvariant {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) (h : Finset (Fin p) → ℝ) :
    ∑ x, qPhi D ss φ x * ∑ ρ, Rker D ss φ x ρ * h (endState ρ) = ∑ x, qPhi D ss φ x * h x := by
  have e : ∀ x : Finset (Fin p), ∑ ρ, Rker D ss φ x ρ * h (endState ρ) =
      ∑ ρ' : (toModelSpec D hD ss).RoundRec,
        (toModelSpec D hD ss).Rker φ x ρ' * h ((toModelSpec D hD ss).recEnd ρ') :=
    fun x => sum_Rker_mul D hD ss φ x (fun _ xs => h (xs (Fin.last (mStar p ss.B))))
  calc ∑ x, qPhi D ss φ x * ∑ ρ, Rker D ss φ x ρ * h (endState ρ)
      = ∑ x : Finset (Fin p), (toModelSpec D hD ss).qPhi φ x *
          ∑ ρ' : (toModelSpec D hD ss).RoundRec,
            (toModelSpec D hD ss).Rker φ x ρ' * h ((toModelSpec D hD ss).recEnd ρ') :=
        Finset.sum_congr rfl fun x _ => mul_congr_br (qPhi_eq D hD ss φ x) (e x)
    _ = ∑ x : Finset (Fin p), (toModelSpec D hD ss).qPhi φ x * h x :=
        (toModelSpec D hD ss).Rker_funInvariant φ h
    _ = ∑ x, qPhi D ss φ x * h x :=
        Finset.sum_congr rfl fun x _ => mul_congr_br (qPhi_eq D hD ss φ x).symm rfl

/-- **Lemma 3 (`q_φ K_φ = q_φ`)**, summing over all models. -/
theorem Kker_qPhi_invariant_univ {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (φ : ℝ) (S' : Finset (Fin p)) :
    ∑ S, qPhi D ss φ S * Kker D ss φ S S' = qPhi D ss φ S' := by
  have h := (toModelSpec D hD ss).Rker_funInvariant φ (indic S')
  calc ∑ S, qPhi D ss φ S * Kker D ss φ S S'
      = ∑ S : Finset (Fin p), (toModelSpec D hD ss).qPhi φ S *
          ∑ ρ : (toModelSpec D hD ss).RoundRec,
            (toModelSpec D hD ss).Rker φ S ρ * indic S' ((toModelSpec D hD ss).recEnd ρ) :=
        Finset.sum_congr rfl fun S _ => mul_congr_br (qPhi_eq D hD ss φ S) (Kker_eq D hD ss φ S S')
    _ = ∑ S : Finset (Fin p), (toModelSpec D hD ss).qPhi φ S * indic S' S := h
    _ = (toModelSpec D hD ss).qPhi φ S' := by
        simp only [indic, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ,
          ↓reduceIte]
    _ = qPhi D ss φ S' := (qPhi_eq D hD ss φ S').symm

/-- **Lemma 3 (`q_φ K_φ = q_φ`)**, summing over `Ω`. -/
theorem Kker_qPhi_invariant {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) (S' : Finset (Fin p)) :
    ∑ S ∈ Omega D, qPhi D ss φ S * Kker D ss φ S S' = qPhi D ss φ S' := by
  rw [Finset.sum_subset (subset_univ (Omega D)) (fun S _ hS => by
    rw [qPhi_eq_zero_of_not_mem D hD ss φ hS, zero_mul])]
  exact Kker_qPhi_invariant_univ D hD ss φ S'

/-- **Lemma 3 at `φ = 1`: the posterior is invariant for a round at temperature one.** -/
theorem Kker_piPost_invariant {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (S' : Finset (Fin p)) : ∑ S, piPost D S * Kker D ss 1 S S' = piPost D S' := by
  simp only [← Positive.qPhi_one_eq_piPost D ss hD]
  exact Kker_qPhi_invariant_univ D hD ss 1 S'

/-! ### Terminal records -/

/-- The start of record `s` of a chain started at `x` (generic form of `prevEnd`). -/
def prevG {X R : Type*} {n : ℕ} (endS : R → X) (x : X) (recs : Fin n → R) (s : Fin n) : X :=
  if s.1 = 0 then x else endS (recs ⟨s.1 - 1, by have := s.isLt; omega⟩)

theorem chainProb_const_eq_prod {X R : Type*} (endS : R → X) (Rk : X → R → ℝ) :
    ∀ (n : ℕ) (x : X) (recs : Fin n → R),
      RevCore.chainProb endS n (fun _ => Rk) x recs = ∏ s : Fin n, Rk (prevG endS x recs s) (recs s)
  | 0, _, _ => by simp [RevCore.chainProb]
  | n + 1, x, recs => by
    have hs : ∀ s : Fin n,
        prevG endS (endS (recs 0)) (fun s => recs s.succ) s = prevG endS x recs s.succ := by
      intro s
      have hne : (Fin.succ s).1 ≠ 0 := by rw [Fin.val_succ]; omega
      unfold prevG
      rw [ite_eq_right hne]
      by_cases hs0 : s.1 = 0
      · rw [ite_eq_left hs0]
        exact congrArg (fun i => endS (recs i)) (Fin.ext (by simpa using hs0.symm))
      · rw [ite_eq_right hs0]
        exact congrArg (fun i => endS (recs i)) (Fin.ext (by simp only [Fin.val_succ]; omega))
    have h0 : prevG endS x recs 0 = x := by
      unfold prevG
      exact ite_eq_left (by simp)
    rw [Fin.prod_univ_succ]
    show Rk x (recs 0) * RevCore.chainProb endS n (fun _ => Rk) (endS (recs 0)) (fun s => recs s.succ) = _
    rw [chainProb_const_eq_prod endS Rk n (endS (recs 0)) (fun s => recs s.succ)]
    exact mul_congr_br (congrArg (fun y => Rk y (recs 0)) h0.symm)
      (Finset.prod_congr rfl fun s _ => congrArg (fun y => Rk y (recs s.succ)) (hs s))

theorem KTker_eq_chain {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (L : ℕ)
    (x : Finset (Fin p)) (ρs : TerminalRecord p (mStar p ss.B) L) :
    KTker D ss L x ρs = RevCore.chainProb endState (L + 5) (fun _ => Rker D ss 1) x ρs := by
  rw [chainProb_const_eq_prod]
  rfl

theorem KTker_nonneg {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (L : ℕ)
    (x : Finset (Fin p)) (ρs : TerminalRecord p (mStar p ss.B) L) : 0 ≤ KTker D ss L x ρs :=
  Finset.prod_nonneg fun _ _ => Rker_nonneg D hD ss 1 _ _

theorem KTker_sum_eq_one {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (L : ℕ) (x : Finset (Fin p)) : ∑ ρs, KTker D ss L x ρs = 1 := by
  simp only [KTker_eq_chain D ss L x]
  exact RevCore.chainProb_sum_one endState (L + 5) _ (fun _ y => Rker_sum_eq_one D hD ss 1 y) x

/-- Terminal records of positive probability started in `Ω` stay in `Ω`. -/
theorem KTker_eq_zero_of_not_mem {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (L : ℕ) {x : Finset (Fin p)} (hx : x ∈ Omega D)
    (ρs : TerminalRecord p (mStar p ss.B) L) (s : Fin (L + 5)) (i : Fin (mStar p ss.B + 1))
    (hi : (ρs s).2.1 i ∉ Omega D) : KTker D ss L x ρs = 0 := by
  by_contra hne
  have hall : ∀ t, Rker D ss 1 (prevEnd x ρs t) (ρs t) ≠ 0 :=
    fun t => Finset.prod_ne_zero_iff.mp hne t (mem_univ _)
  have hprev : ∀ k (hk : k < L + 5), prevEnd x ρs ⟨k, hk⟩ ∈ Omega D := by
    intro k
    induction k with
    | zero => intro hk; simpa [prevEnd] using hx
    | succ k ih =>
      intro hk
      simp only [prevEnd, Nat.add_one_ne_zero, ↓reduceIte, Nat.add_sub_cancel]
      exact Rker_path_mem D hD ss 1 (ih (by omega)) (hall ⟨k, by omega⟩) (Fin.last _)
  exact hi (Rker_path_mem D hD ss 1 (hprev s.1 s.2) (hall s) i)

/-! ## 7. Lemma 4 for `piBar`, `hRec`, `fVec` -/

theorem piBar_nonneg {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (ρs : TerminalRecord p (mStar p ss.B) (glL g)) : 0 ≤ piBar D ss g ρs :=
  Finset.sum_nonneg fun x _ => mul_nonneg (Positive.piPost_nonneg D hD x) (KTker_nonneg D hD ss _ x ρs)

/-- `π̄` is a probability on the terminal records. -/
theorem piBar_sum_eq_one {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) : ∑ ρs, piBar D ss g ρs = 1 := by
  unfold piBar
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum, KTker_sum_eq_one D hD ss (glL g), mul_one]
  exact Positive.piPost_sum_eq_one D hD

theorem piPost_funInvariant {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (h : Finset (Fin p) → ℝ) :
    ∑ x, piPost D x * ∑ ρ, Rker D ss 1 x ρ * h (endState ρ) = ∑ x, piPost D x * h x := by
  simp only [← Positive.qPhi_one_eq_piPost D ss hD]
  exact Rker_funInvariant D hD ss 1 h

theorem enterState_eq {p m : ℕ} {ρ : RoundRecord p m} {ℓ k : Fin m} (hk : ρ.1 k = ℓ)
    (hinj : Function.Injective ρ.1) : enterState ρ ℓ = ρ.2.1 k.castSucc := by
  have hex : ∃ k, ρ.1 k = ℓ := ⟨k, hk⟩
  rw [enterState, dite_eq_left hex, hinj ((Classical.choose_spec hex).trans hk.symm)]

/-- **Lemma 4(a) for the Gibbs entering states.** Under `π̄`, the state entering Gibbs `j` in any round
of a terminal record has law `π`. -/
theorem piBar_enter_gibbs {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (s : Fin (glL g + 5)) (j : Fin p) (f : Finset (Fin p) → ℝ) :
    ∑ ρs, piBar D ss g ρs * f (enterState (ρs s) (gibbsPos j)) = ∑ S ∈ Omega D, piPost D S * f S := by
  have hstep1 : ∑ ρs, piBar D ss g ρs * f (enterState (ρs s) (gibbsPos j)) =
      ∑ x, piPost D x * ∑ ρs, RevCore.chainProb endState (glL g + 5) (fun _ => Rker D ss 1) x ρs *
        f (enterState (ρs s) (gibbsPos j)) := by
    simp only [piBar, Finset.sum_mul]
    rw [Finset.sum_comm]
    refine (Finset.sum_subset (subset_univ (Omega D)) fun x _ hx => Finset.sum_eq_zero fun ρs _ => by
      rw [piPost_eq_zero_of_not_mem D hD hx]; ring).trans (Finset.sum_congr rfl fun x _ => ?_)
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun ρs _ => ?_
    rw [KTker_eq_chain]
    ring
  have hstep2 := RevCore.chainProb_marginal endState (piPost D) (glL g + 5) (fun _ => Rker D ss 1)
    (fun _ y => Rker_sum_eq_one D hD ss 1 y) (fun _ h => piPost_funInvariant D hD ss h) s
    (fun ρ => f (enterState ρ (gibbsPos j)))
  have hstep3 : ∀ x, ∑ ρ, Rker D ss 1 x ρ * f (enterState ρ (gibbsPos j)) =
      ∑ ρ' : (toModelSpec D hD ss).RoundRec, (toModelSpec D hD ss).Rker 1 x ρ' *
        f (ρ'.2 (ρ'.1.symm (.gibbs j)).castSucc) := by
    intro x
    rw [show (∑ ρ, Rker D ss 1 x ρ * f (enterState ρ (gibbsPos j))) =
        ∑ ρ : RoundRecord p (mStar p ss.B), Rker D ss 1 x ρ *
          f (enterState (ρ.1, ρ.2.1, ∅) (gibbsPos j)) from rfl,
      sum_Rker_mul D hD ss 1 x (fun σ xs => f (enterState (σ, xs, ∅) (gibbsPos j)))]
    refine Finset.sum_congr rfl fun ρ' _ => ?_
    congr 2
    refine enterState_eq (k := ρ'.1.symm (.gibbs j)) ?_ ?_
    · show (labelEquiv p ss.B).symm (ρ'.1 (ρ'.1.symm (.gibbs j))) = gibbsPos j
      rw [Equiv.apply_symm_apply]
      rfl
    · exact (ρ'.1.trans (labelEquiv p ss.B).symm).injective
  rw [hstep1, hstep2]
  simp only [hstep3, piPost_eq_qPhi D hD ss]
  rw [Omega_eq D hD ss]
  exact ((toModelSpec D hD ss).round_marginal 1 (fun σ => (σ.symm (.gibbs j)).castSucc) f).trans
    ((toModelSpec D hD ss).sum_qPhi_mul_univ 1 f).symm

/-- **Lemma 4(b).** `π(o_j(·, 1)) = PIP_j`. -/
theorem piPost_oProb_sum {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (j : Fin p) : ∑ S ∈ Omega D, piPost D S * oProb D ss 1 j S = pipPost D j := by
  rw [Positive.pipPost_eq_sum D hD j, ← Finset.sum_filter, Omega_eq D hD ss]
  calc ∑ S ∈ (toModelSpec D hD ss).Omega, piPost D S * oProb D ss 1 j S
      = ∑ S ∈ (toModelSpec D hD ss).Omega, (toModelSpec D hD ss).qPhi 1 S *
          (toModelSpec D hD ss).oProb 1 S j :=
        Finset.sum_congr rfl fun S _ =>
          mul_congr_br (piPost_eq_qPhi D hD ss S) (oProb_eq D hD ss 1 j S)
    _ = (toModelSpec D hD ss).PIP j := (toModelSpec D hD ss).lem4b j
    _ = ∑ S ∈ (toModelSpec D hD ss).Omega.filter (fun S => j ∈ S), piPost D S :=
        Finset.sum_congr rfl fun S _ => (piPost_eq_qPhi D hD ss S).symm

/-- **Lemma 4(c).** `π̄(h_j) = PIP_j`. -/
theorem piBar_hRec_eq_pipPost {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (j : Fin p) :
    ∑ ρs, piBar D ss g ρs * hRec D ss (glL g) j ρs = pipPost D j := by
  have hv : ∀ v : Fin 4, ∑ ρs, piBar D ss g ρs *
      oProb D ss 1 j (enterState (ρs ⟨glL g + 1 + v.1, by have := v.isLt; omega⟩) (gibbsPos j)) =
        pipPost D j := fun v =>
    (piBar_enter_gibbs D hD ss g _ j (fun S => oProb D ss 1 j S)).trans (piPost_oProb_sum D hD ss j)
  calc ∑ ρs, piBar D ss g ρs * hRec D ss (glL g) j ρs
      = ∑ v : Fin 4, (1 / 4 : ℝ) * ∑ ρs, piBar D ss g ρs *
          oProb D ss 1 j (enterState (ρs ⟨glL g + 1 + v.1, by have := v.isLt; omega⟩) (gibbsPos j)) := by
        simp only [hRec, Finset.mul_sum]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun v _ => Finset.sum_congr rfl fun ρs _ => by ring
    _ = ∑ v : Fin 4, (1 / 4 : ℝ) * pipPost D j := Finset.sum_congr rfl fun v _ => by rw [hv v]
    _ = pipPost D j := by
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
        ring

theorem oProb_mem_Icc {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (φ : ℝ) (j : Fin p) (S : Finset (Fin p)) : oProb D ss φ j S ∈ Set.Icc (0 : ℝ) 1 := by
  rw [oProb_eq D hD ss]
  exact ⟨(toModelSpec D hD ss).oProb_nonneg φ S j, (toModelSpec D hD ss).oProb_le_one φ S j⟩

theorem hRec_mem_Icc {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (L : ℕ) (j : Fin p) (ρs : TerminalRecord p (mStar p ss.B) L) :
    hRec D ss L j ρs ∈ Set.Icc (0 : ℝ) 1 := by
  unfold hRec
  have h0 : 0 ≤ ∑ v : Fin 4, oProb D ss 1 j
      (enterState (ρs ⟨L + 1 + v.1, by have := v.isLt; omega⟩) (gibbsPos j)) :=
    Finset.sum_nonneg fun v _ => (oProb_mem_Icc D hD ss 1 j _).1
  have h1 : ∑ v : Fin 4, oProb D ss 1 j
      (enterState (ρs ⟨L + 1 + v.1, by have := v.isLt; omega⟩) (gibbsPos j)) ≤ ∑ _v : Fin 4, (1 : ℝ) :=
    Finset.sum_le_sum fun v _ => (oProb_mem_Icc D hD ss 1 j _).2
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h1
  constructor
  · positivity
  · norm_num at h1
    linarith

/-- `π̄(f_0) = 1`. -/
theorem piBar_fVec_zero {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) : ∑ ρs, piBar D ss g ρs * fVec D ss (glL g) 0 ρs = 1 := by
  simp only [fVec, Matrix.cons_val_zero, mul_one]
  exact piBar_sum_eq_one D hD ss g

/-- `π̄(f_{j+1}) = π̄(h_j) - PIP_j = 0`. -/
theorem piBar_fVec_succ {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (j : Fin p) : ∑ ρs, piBar D ss g ρs * fVec D ss (glL g) (Fin.succ j) ρs = 0 := by
  simp only [fVec, Matrix.cons_val_succ, mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul,
    piBar_hRec_eq_pipPost D hD ss g j, piBar_sum_eq_one D hD ss g, one_mul, sub_self]

/-- `|f_k| ≤ 1`. -/
theorem abs_fVec_le_one {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (L : ℕ) (k : Fin (p + 1)) (ρs : TerminalRecord p (mStar p ss.B) L) :
    |fVec D ss L k ρs| ≤ 1 := by
  refine Fin.cases ?_ (fun j => ?_) k
  · simp [fVec]
  · simp only [fVec, Matrix.cons_val_succ]
    have h1 := hRec_mem_Icc D hD ss L j ρs
    have h2 := Positive.pipPost_mem_Icc D hD j
    rw [abs_le]
    constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

end SmcBvs.Thm4.Invariance
