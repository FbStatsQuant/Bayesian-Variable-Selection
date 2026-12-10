import SmcBvs.Thm5.Round

/-!
# Theorem 5, part T: the kernel-level facts behind T(1) and T(3) (first visit)

Paper: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`, T(1) l.221–227, T(3) l.265–295 (the "Claim", its proof,
the "Second claim"), with Lemmas `A7:stay`, `A7:dom`, `A7:round` (l.172–209; module `Thm5/Round.lean`) and
inputs (In-1)–(In-3) (l.144–158).

Everything is at fixed valid data `D`, settings `ss`, `L`, a model `z ∈ Ω`, `B = ss.B`, for the concrete terminal
kernel `KTker D ss L x` (the law of the `L + 5` successive rounds at temperature one from `x`) and
`piBar D ss g = π K_T` of `Thm4/Statement.lean` §9. All results are finite sums.

* **T(1)** `piBar_eRec_le`: `π̄(e) ≤ (B+5) δ_z` (under `π̄` every round starts from `π` and is a fresh round:
  `piBar_round_marginal`; then `A7:round`, `Round.round_avg_piPost_le`).
* **The Claim of T(3)** `KT_visit_claim`: for every `x`, `K_T(x, V e) ≤ v K_T(x, V)`, `v = min{1, (B+5) ρ_z}`.
  Per measured round `KT_visit_mark_le`: `K_T(x, V m_u) ≤ (B+5) ρ_z K_T(x, V)`.
* **Second claim** `piBar_nonvisit_le`: `π̄(1 - V) ≤ δ_z`.
* **Ranges** `markRound_mem_Icc`, `eRec_mem_Icc`: everywhere (under `ValidData`).

## Structure of the proof of the Claim (paper l.273–286)
The visit window `{0, 1, …, L m_*}` is the end state of round `0` and every state after an elementary step of the
burn-in rounds `1, …, L` (`visitRec`, `visitRec_iff`: round `i` "hits" through `hitAt z i`). The decomposition of
`{V = 1}` by the first visit time is carried out as a finite recursion over the deterministic times, at two levels:
* **inside a round** with a fixed order (`chain_hit_end_le`, generic finite chains, by recursion on the elementary
  steps): on `{first hit at step s}` the Markov property at the fixed time `s` and `A7:dom` for the scheduled
  kernels after `s` (empty product allowed) give the factor `π(h)/π(z)`; `round_hit_end_le` averages over the orders
  (`Round.sum_Rker_eq_orders`);
* **over the rounds** (`chain_visit_le`, generic chains of records, by recursion on the rounds): on `{first visiting
  round = r}` the Markov property at the end of round `r` passes the rest of the record to a test function `h` of the
  state, the conditional mean of the mark of measured round `u`, with `π(h) = π(G) ≤ (B+5) δ_z` (the rounds in
  between are `π`-invariant: `Invariance.piPost_funInvariant`; `G` the order-averaged `G_σ`, `A7:round`).
The two levels compose to the paper's single first-visit decomposition at the elementary times of the window.
-/

noncomputable section
open scoped BigOperators
open Finset

namespace SmcBvs.T5.FirstVisit

open SmcBvs.Thm4 SmcBvs.T5.Round

/-! ## 0. Small helpers -/

theorem ind_congr {P Q : Prop} [Decidable P] [Decidable Q] (h : P ↔ Q) :
    (if P then (1 : ℝ) else 0) = if Q then (1 : ℝ) else 0 := by
  by_cases hp : P
  · rw [ite_eq_left hp, ite_eq_left (h.1 hp)]
  · rw [ite_eq_right hp, ite_eq_right (fun hq => hp (h.2 hq))]

theorem ind_nonneg {P : Prop} [Decidable P] : 0 ≤ (if P then (1 : ℝ) else 0) := by
  split_ifs <;> norm_num

theorem chainProb_id_cons {X : Type*} (n : ℕ) (Ps : Fin (n + 1) → X → X → ℝ) (x w : X)
    (rest : Fin n → X) :
    RevCore.chainProb id (n + 1) Ps x (Fin.cons w rest) =
      Ps 0 x w * RevCore.chainProb id n (fun s => Ps s.succ) w rest := by
  simp only [RevCore.chainProb, Fin.cons_zero, Fin.cons_succ, id_eq]

theorem exists_cons_eq_iff {X : Type*} {n : ℕ} (w : X) (rest : Fin n → X) (z : X) :
    (∃ i, (Fin.cons w rest : Fin (n + 1) → X) i = z) ↔ (w = z ∨ ∃ i, rest i = z) := by
  rw [Fin.exists_fin_succ]
  simp only [Fin.cons_zero, Fin.cons_succ]

theorem cons_cons_last {X : Type*} {n : ℕ} (x w : X) (rest : Fin n → X) :
    (Fin.cons x (Fin.cons w rest : Fin (n + 1) → X) : Fin (n + 2) → X) (Fin.last (n + 1)) =
      (Fin.cons w rest : Fin (n + 1) → X) (Fin.last n) := by
  rw [← Fin.succ_last, Fin.cons_succ]

/-! ## 1. First hit inside a chain of elementary steps (generic; Markov property at a fixed time + `A7:dom`) -/

/-- **First hit, one chain of `π`-invariant kernels.** For a test function `h ≥ 0` with `π(h) ≤ c π(z)`:
`E_x[1{X_t = z for some 1 ≤ t ≤ n} h(X_n)] ≤ c P_x(X_t = z for some 1 ≤ t ≤ n)`. On `{first hit at s}` the Markov
property at the fixed time `s` gives the factor `(Dirac(z) P_{s+1} ⋯ P_n)(h) ≤ π(h)/π(z) ≤ c` (`A7:dom`). -/
theorem chain_hit_end_le {X : Type*} [Fintype X] [DecidableEq X] (π : X → ℝ)
    (hπ : ∀ x, 0 ≤ π x) {z : X} (hz : 0 < π z) (c : ℝ) (h : X → ℝ) (hh : ∀ y, 0 ≤ h y)
    (hπh : ∑ y, π y * h y ≤ c * π z) :
    ∀ (n : ℕ) (Ps : Fin n → X → X → ℝ), (∀ k a b, 0 ≤ Ps k a b) → (∀ k a, ∑ b, Ps k a b = 1) →
      (∀ k y, ∑ x, π x * Ps k x y = π y) → ∀ x : X,
      ∑ rest : Fin n → X, RevCore.chainProb id n Ps x rest *
          ((if ∃ i, rest i = z then (1 : ℝ) else 0) *
            h ((Fin.cons x rest : Fin (n + 1) → X) (Fin.last n))) ≤
        c * ∑ rest : Fin n → X, RevCore.chainProb id n Ps x rest *
          (if ∃ i, rest i = z then (1 : ℝ) else 0)
  | 0, _, _, _, _, x => by
    simp
  | n + 1, Ps, hP, hrow, hinv, x => by
    have key : ∀ w, ∑ rest : Fin n → X, RevCore.chainProb id n (fun s => Ps s.succ) w rest *
          ((if w = z ∨ ∃ i, rest i = z then (1 : ℝ) else 0) *
            h ((Fin.cons w rest : Fin (n + 1) → X) (Fin.last n))) ≤
        c * ∑ rest : Fin n → X, RevCore.chainProb id n (fun s => Ps s.succ) w rest *
          (if w = z ∨ ∃ i, rest i = z then (1 : ℝ) else 0) := by
      intro w
      by_cases hw : w = z
      · simp only [hw, true_or, ↓reduceIte, one_mul, mul_one]
        rw [RevCore.chainProb_sum_one id n (fun s => Ps s.succ) (fun k a => hrow k.succ a) z, mul_one,
          sum_chain_last n (fun s => Ps s.succ) z h]
        refine (dirac_compU_mean_le π hπ hz (List.ofFn fun s => Ps s.succ) ?_ h hh).trans ?_
        · intro P hPm
          rw [List.mem_ofFn] at hPm
          obtain ⟨k, rfl⟩ := hPm
          exact ⟨hP k.succ, hinv k.succ⟩
        · rw [div_le_iff₀ hz]
          exact hπh
      · simp only [hw, false_or]
        exact chain_hit_end_le π hπ hz c h hh hπh n (fun s => Ps s.succ) (fun k => hP k.succ)
          (fun k => hrow k.succ) (fun k => hinv k.succ) w
    rw [RevCore.sum_pi_fin_succ, RevCore.sum_pi_fin_succ]
    simp only [chainProb_id_cons, exists_cons_eq_iff, cons_cons_last]
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun w _ => ?_
    calc ∑ rest : Fin n → X, Ps 0 x w * RevCore.chainProb id n (fun s => Ps s.succ) w rest *
          ((if w = z ∨ ∃ i, rest i = z then (1 : ℝ) else 0) *
            h ((Fin.cons w rest : Fin (n + 1) → X) (Fin.last n)))
        = Ps 0 x w * ∑ rest : Fin n → X, RevCore.chainProb id n (fun s => Ps s.succ) w rest *
          ((if w = z ∨ ∃ i, rest i = z then (1 : ℝ) else 0) *
            h ((Fin.cons w rest : Fin (n + 1) → X) (Fin.last n))) := by
          rw [Finset.mul_sum]
          exact Finset.sum_congr rfl fun rest _ => by ring
      _ ≤ Ps 0 x w * (c * ∑ rest : Fin n → X, RevCore.chainProb id n (fun s => Ps s.succ) w rest *
          (if w = z ∨ ∃ i, rest i = z then (1 : ℝ) else 0)) :=
          mul_le_mul_of_nonneg_left (key w) (hP 0 x w)
      _ = c * ∑ rest : Fin n → X, Ps 0 x w * RevCore.chainProb id n (fun s => Ps s.succ) w rest *
          (if w = z ∨ ∃ i, rest i = z then (1 : ℝ) else 0) := by
          simp only [Finset.mul_sum]
          exact Finset.sum_congr rfl fun rest _ => by ring

/-! ## 2. First hit inside one round at temperature one (orders averaged) -/

/-- **First hit inside a round.** For `z ∈ Ω`, a test function `h ≥ 0` with `π(h) ≤ c π(z)` and any start `y`:
`E_y[1{the round path visits z after some step} h(end state)] ≤ c P_y(the round path visits z after some step)`. -/
theorem round_hit_end_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (c : ℝ) (h : Finset (Fin p) → ℝ) (hh : ∀ y, 0 ≤ h y)
    (hπh : ∑ y, piPost D y * h y ≤ c * piPost D z) (y : Finset (Fin p)) :
    ∑ ρ : RoundRecord p (mStar p ss.B), Rker D ss 1 y ρ *
        ((if ∃ k : Fin (mStar p ss.B), ρ.2.1 k.succ = z then (1 : ℝ) else 0) * h (endState ρ)) ≤
      c * ∑ ρ : RoundRecord p (mStar p ss.B), Rker D ss 1 y ρ *
        (if ∃ k : Fin (mStar p ss.B), ρ.2.1 k.succ = z then (1 : ℝ) else 0) := by
  have eL := sum_Rker_eq_orders D ss 1 y (fun _ xs =>
    (if ∃ k : Fin (mStar p ss.B), xs k.succ = z then (1 : ℝ) else 0) * h (xs (Fin.last _)))
  have eR := sum_Rker_eq_orders D ss 1 y (fun _ xs =>
    if ∃ k : Fin (mStar p ss.B), xs k.succ = z then (1 : ℝ) else 0)
  have hfix : ∀ σ : Fin (mStar p ss.B) → Fin (mStar p ss.B),
      ∑ xs, pathLaw D ss 1 σ y xs *
          ((if ∃ k : Fin (mStar p ss.B), xs k.succ = z then (1 : ℝ) else 0) * h (xs (Fin.last _))) ≤
        c * ∑ xs, pathLaw D ss 1 σ y xs *
          (if ∃ k : Fin (mStar p ss.B), xs k.succ = z then (1 : ℝ) else 0) := by
    intro σ
    unfold pathLaw
    rw [sum_pathL_mul, sum_pathL_mul]
    simp only [Fin.cons_succ]
    exact chain_hit_end_le (piPost D) (Positive.piPost_nonneg D hD)
      (Positive.piPost_pos_of_mem_Omega D hD hz) c h hh hπh (mStar p ss.B)
      (fun k => stepMarg D ss 1 (labelOf (σ k)))
      (fun k a b => stepMarg_nonneg D hD ss 1 (labelOf (σ k)) a b)
      (fun k a => stepMarg_sum_eq_one D hD ss 1 (labelOf (σ k)) a)
      (fun k w => piPost_stepMarg_invariant D hD ss (labelOf (σ k)) w) y
  calc ∑ ρ : RoundRecord p (mStar p ss.B), Rker D ss 1 y ρ *
        ((if ∃ k : Fin (mStar p ss.B), ρ.2.1 k.succ = z then (1 : ℝ) else 0) * h (endState ρ))
      = ∑ σ, ordW ss σ * ∑ xs, pathLaw D ss 1 σ y xs *
          ((if ∃ k : Fin (mStar p ss.B), xs k.succ = z then (1 : ℝ) else 0) * h (xs (Fin.last _))) := eL
    _ ≤ ∑ σ, ordW ss σ * (c * ∑ xs, pathLaw D ss 1 σ y xs *
          (if ∃ k : Fin (mStar p ss.B), xs k.succ = z then (1 : ℝ) else 0)) :=
        Finset.sum_le_sum fun σ _ => mul_le_mul_of_nonneg_left (hfix σ) (ordW_nonneg ss σ)
    _ = c * ∑ σ, ordW ss σ * ∑ xs, pathLaw D ss 1 σ y xs *
          (if ∃ k : Fin (mStar p ss.B), xs k.succ = z then (1 : ℝ) else 0) := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun σ _ => by ring
    _ = c * ∑ ρ : RoundRecord p (mStar p ss.B), Rker D ss 1 y ρ *
          (if ∃ k : Fin (mStar p ss.B), ρ.2.1 k.succ = z then (1 : ℝ) else 0) :=
        congrArg (c * ·) eR.symm

/-! ## 3. First visit over a chain of records (generic; Markov property at the end of a round) -/

section Generic

variable {X R : Type*} [Fintype R]

/-- `h_M(y)`: the mean of `g` of record `M` of a chain of `n` records started at `y`. -/
def hfun (endS : R → X) (Rk : X → R → ℝ) (g : R → ℝ) (n : ℕ) (M : Fin n) (y : X) : ℝ :=
  ∑ recs, RevCore.chainProb endS n (fun _ => Rk) y recs * g (recs M)

/-- The visit indicator of a chain of `n` records: some record `r < w` hits (`hit r`). -/
def visI (hit : ℕ → R → Prop) [∀ i r, Decidable (hit i r)] (n w : ℕ) (recs : Fin n → R) : ℝ :=
  if ∃ r : Fin n, r.val < w ∧ hit r.val (recs r) then 1 else 0

theorem sum_chain_cons (endS : R → X) (Rk : X → R → ℝ) (n : ℕ) (y : X)
    (F : (Fin (n + 1) → R) → ℝ) :
    ∑ recs, RevCore.chainProb endS (n + 1) (fun _ => Rk) y recs * F recs =
      ∑ r, Rk y r * ∑ rest, RevCore.chainProb endS n (fun _ => Rk) (endS r) rest *
        F (Fin.cons r rest) := by
  rw [RevCore.sum_pi_fin_succ]
  refine Finset.sum_congr rfl fun r _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun rest _ => ?_
  simp only [RevCore.chainProb, Fin.cons_zero, Fin.cons_succ]
  ring

omit [Fintype R] in
theorem vis_cons_iff {n : ℕ} (hit : ℕ → R → Prop) (r : R) (rest : Fin n → R) (w' : ℕ) :
    (∃ r' : Fin (n + 1), r'.val < w' + 1 ∧ hit r'.val ((Fin.cons r rest : Fin (n + 1) → R) r')) ↔
      (hit 0 r ∨ ∃ r' : Fin n, r'.val < w' ∧ hit (r'.val + 1) (rest r')) := by
  rw [Fin.exists_fin_succ]
  simp

/-- The class of test functions is closed under "one more round before": `h_M` is admissible. -/
theorem adm_hfun (endS : R → X) (Rk : X → R → ℝ) (hRk1 : ∀ x, ∑ r, Rk x r = 1)
    (Adm : (X → ℝ) → Prop) (g : R → ℝ) (hbase : Adm fun y => ∑ r, Rk y r * g r)
    (hstep : ∀ h, Adm h → Adm fun y => ∑ r, Rk y r * h (endS r)) :
    ∀ (n : ℕ) (M : Fin n), Adm (hfun endS Rk g n M)
  | 0, M => M.elim0
  | n + 1, M => by
    rcases Fin.eq_zero_or_eq_succ M with rfl | ⟨M', rfl⟩
    · have e : hfun endS Rk g (n + 1) 0 = fun y => ∑ r, Rk y r * g r := by
        funext y
        unfold hfun
        rw [sum_chain_cons endS Rk n y]
        refine Finset.sum_congr rfl fun r _ => ?_
        simp only [Fin.cons_zero]
        rw [← Finset.sum_mul, RevCore.chainProb_sum_one endS n _ (fun _ x => hRk1 x) (endS r), one_mul]
      rw [e]
      exact hbase
    · have e : hfun endS Rk g (n + 1) M'.succ = fun y => ∑ r, Rk y r * hfun endS Rk g n M' (endS r) := by
        funext y
        unfold hfun
        rw [sum_chain_cons endS Rk n y]
        simp only [Fin.cons_succ]
      rw [e]
      exact hstep _ (adm_hfun endS Rk hRk1 Adm g hbase hstep n M')

/-- **First visit over the rounds.** Records `0, …, w-1` form the window (record `r` hits through `hit r`),
record `M ≥ w` is measured by `g`. If every round satisfies the one-round first-hit bound `hround` against every
admissible test function, and `g`'s conditional means are admissible (`hbase`, `hstep`), then
`E_y[V g(rec M)] ≤ c E_y[V]`. On `{first visiting record = r}` the Markov property at the end of record `r` replaces
the rest of the chain by the admissible `h_{M-r-1}` of the end state. -/
theorem chain_visit_le (endS : R → X) (Rk : X → R → ℝ) (hRk : ∀ x r, 0 ≤ Rk x r)
    (hRk1 : ∀ x, ∑ r, Rk x r = 1) (Adm : (X → ℝ) → Prop) (g : R → ℝ)
    (hbase : Adm fun y => ∑ r, Rk y r * g r)
    (hstep : ∀ h, Adm h → Adm fun y => ∑ r, Rk y r * h (endS r)) (c : ℝ) :
    ∀ (n : ℕ) (hit : ℕ → R → Prop) [∀ i r, Decidable (hit i r)],
      (∀ i y h, Adm h → ∑ r, Rk y r * ((if hit i r then (1 : ℝ) else 0) * h (endS r)) ≤
        c * ∑ r, Rk y r * (if hit i r then (1 : ℝ) else 0)) →
      ∀ (M : Fin n) (w : ℕ), w ≤ M.val → ∀ y : X,
        ∑ recs, RevCore.chainProb endS n (fun _ => Rk) y recs * (visI hit n w recs * g (recs M)) ≤
          c * ∑ recs, RevCore.chainProb endS n (fun _ => Rk) y recs * visI hit n w recs
  | 0, _, _, _, M, _, _, _ => M.elim0
  | n + 1, hit, _, hround, M, w, hw, y => by
    rcases Nat.eq_zero_or_pos w with rfl | hwpos
    · simp [visI]
    obtain ⟨w', rfl⟩ : ∃ w', w = w' + 1 := ⟨w - 1, by omega⟩
    rcases Fin.eq_zero_or_eq_succ M with rfl | ⟨M', rfl⟩
    · exact absurd hw (by simp)
    have hw' : w' ≤ M'.val := by rw [Fin.val_succ] at hw; omega
    have IH : ∀ y', ∑ rest, RevCore.chainProb endS n (fun _ => Rk) y' rest *
          (visI (fun i => hit (i + 1)) n w' rest * g (rest M')) ≤
        c * ∑ rest, RevCore.chainProb endS n (fun _ => Rk) y' rest * visI (fun i => hit (i + 1)) n w' rest :=
      fun y' => chain_visit_le endS Rk hRk hRk1 Adm g hbase hstep c n (fun i => hit (i + 1))
        (fun i => hround (i + 1)) M' w' hw' y'
    have hAdm := adm_hfun endS Rk hRk1 Adm g hbase hstep n M'
    have hvis : ∀ r (rest : Fin n → R), visI hit (n + 1) (w' + 1) (Fin.cons r rest) =
        (if hit 0 r then 1 else 0) + (if hit 0 r then 0 else 1) * visI (fun i => hit (i + 1)) n w' rest := by
      intro r rest
      unfold visI
      rw [ind_congr (vis_cons_iff hit r rest w')]
      by_cases h0 : hit 0 r
      · simp [h0]
      · simp [h0]
    have eL : ∀ r, ∑ rest, RevCore.chainProb endS n (fun _ => Rk) (endS r) rest *
          (visI hit (n + 1) (w' + 1) (Fin.cons r rest) * g ((Fin.cons r rest : Fin (n + 1) → R) M'.succ)) =
        (if hit 0 r then 1 else 0) * hfun endS Rk g n M' (endS r) +
          (if hit 0 r then 0 else 1) * ∑ rest, RevCore.chainProb endS n (fun _ => Rk) (endS r) rest *
            (visI (fun i => hit (i + 1)) n w' rest * g (rest M')) := by
      intro r
      unfold hfun
      rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun rest _ => ?_
      rw [Fin.cons_succ, hvis]
      ring
    have eR : ∀ r, ∑ rest, RevCore.chainProb endS n (fun _ => Rk) (endS r) rest *
          visI hit (n + 1) (w' + 1) (Fin.cons r rest) =
        (if hit 0 r then 1 else 0) +
          (if hit 0 r then 0 else 1) * ∑ rest, RevCore.chainProb endS n (fun _ => Rk) (endS r) rest *
            visI (fun i => hit (i + 1)) n w' rest := by
      intro r
      have h1 := RevCore.chainProb_sum_one endS n (fun _ => Rk) (fun _ x => hRk1 x) (endS r)
      calc ∑ rest, RevCore.chainProb endS n (fun _ => Rk) (endS r) rest *
            visI hit (n + 1) (w' + 1) (Fin.cons r rest)
          = ∑ rest, ((if hit 0 r then 1 else 0) * RevCore.chainProb endS n (fun _ => Rk) (endS r) rest +
              (if hit 0 r then 0 else 1) * (RevCore.chainProb endS n (fun _ => Rk) (endS r) rest *
                visI (fun i => hit (i + 1)) n w' rest)) :=
            Finset.sum_congr rfl fun rest _ => by rw [hvis]; ring
        _ = _ := by rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, h1, mul_one]
    rw [sum_chain_cons endS Rk n y, sum_chain_cons endS Rk n y]
    calc ∑ r, Rk y r * ∑ rest, RevCore.chainProb endS n (fun _ => Rk) (endS r) rest *
          (visI hit (n + 1) (w' + 1) (Fin.cons r rest) * g ((Fin.cons r rest : Fin (n + 1) → R) M'.succ))
        = ∑ r, Rk y r * ((if hit 0 r then (1 : ℝ) else 0) * hfun endS Rk g n M' (endS r)) +
          ∑ r, Rk y r * ((if hit 0 r then (0 : ℝ) else 1) *
            ∑ rest, RevCore.chainProb endS n (fun _ => Rk) (endS r) rest *
              (visI (fun i => hit (i + 1)) n w' rest * g (rest M'))) := by
          rw [← Finset.sum_add_distrib]
          exact Finset.sum_congr rfl fun r _ => by rw [eL r]; ring
      _ ≤ c * ∑ r, Rk y r * (if hit 0 r then (1 : ℝ) else 0) +
          ∑ r, Rk y r * ((if hit 0 r then (0 : ℝ) else 1) *
            (c * ∑ rest, RevCore.chainProb endS n (fun _ => Rk) (endS r) rest *
              visI (fun i => hit (i + 1)) n w' rest)) :=
          add_le_add (hround 0 y _ hAdm) (Finset.sum_le_sum fun r _ =>
            mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (IH (endS r))
              (by split_ifs <;> norm_num)) (hRk y r))
      _ = c * ∑ r, Rk y r * ∑ rest, RevCore.chainProb endS n (fun _ => Rk) (endS r) rest *
            visI hit (n + 1) (w' + 1) (Fin.cons r rest) := by
          rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
          exact Finset.sum_congr rfl fun r _ => by rw [eR r]; ring

end Generic

/-! ## 4. The concrete terminal kernel: visits, admissible test functions -/

/-- Round `i` of a terminal record **hits** `z` in the visit window: round `0` through its end state (time `0`),
a burn-in round `i ≥ 1` through a state after one of its elementary steps. -/
def hitAt {p m : ℕ} (z : Finset (Fin p)) (i : ℕ) (ρ : RoundRecord p m) : Prop :=
  (i = 0 ∧ endState ρ = z) ∨ (i ≠ 0 ∧ ∃ k : Fin m, ρ.2.1 k.succ = z)

theorem hitAt_zero_iff {p m : ℕ} (z : Finset (Fin p)) (ρ : RoundRecord p m) :
    hitAt z 0 ρ ↔ endState ρ = z := by
  unfold hitAt
  simp

theorem hitAt_pos_iff {p m : ℕ} (z : Finset (Fin p)) {i : ℕ} (hi : i ≠ 0) (ρ : RoundRecord p m) :
    hitAt z i ρ ↔ ∃ k : Fin m, ρ.2.1 k.succ = z := by
  unfold hitAt
  simp [hi]

/-- The visit of `Thm5/Statement.lean` is "some round `r ≤ L` hits". -/
theorem visitRec_iff {p m L : ℕ} (z : Finset (Fin p)) (ρs : TerminalRecord p m L) :
    visitRec z ρs ↔ ∃ r : Fin (L + 5), r.val < L + 1 ∧ hitAt z r.val (ρs r) := by
  constructor
  · rintro (h | ⟨s, hs1, hsL, k, hk⟩)
    · exact ⟨⟨0, by omega⟩, Nat.succ_pos L, Or.inl ⟨rfl, h⟩⟩
    · exact ⟨s, by omega, Or.inr ⟨by omega, k, hk⟩⟩
  · rintro ⟨r, hr, ⟨h0, he⟩ | ⟨h0, k, hk⟩⟩
    · left
      rw [show r = ⟨0, by omega⟩ from Fin.ext h0] at he
      exact he
    · right
      exact ⟨r, by omega, by omega, k, hk⟩

/-- Admissible test functions: nonnegative with `π(h) ≤ c π(z)`. -/
def AdmZ {n p : ℕ} (D : Data n p) (z : Finset (Fin p)) (c : ℝ) (h : Finset (Fin p) → ℝ) : Prop :=
  (∀ y, 0 ≤ h y) ∧ ∑ y, piPost D y * h y ≤ c * piPost D z

theorem AdmZ.le_at {n p : ℕ} {D : Data n p} (hD : ValidData D) {z : Finset (Fin p)} (hz : z ∈ Omega D)
    {c : ℝ} {h : Finset (Fin p) → ℝ} (hA : AdmZ D z c h) : h z ≤ c := by
  have hπz := Positive.piPost_pos_of_mem_Omega D hD hz
  have h1 : piPost D z * h z ≤ ∑ y, piPost D y * h y :=
    Finset.single_le_sum (f := fun y => piPost D y * h y)
      (fun y _ => mul_nonneg (Positive.piPost_nonneg D hD y) (hA.1 y)) (mem_univ z)
  exact le_of_mul_le_mul_left (by linarith [hA.2, mul_comm c (piPost D z)]) hπz

/-- `c π(z) = (B+5) δ_z` for `c = (B+5) ρ_z`. -/
theorem cB_mul_piPost {n p : ℕ} (D : Data n p) (hD : ValidData D) (B : ℕ) {z : Finset (Fin p)}
    (hz : z ∈ Omega D) : ((B : ℝ) + 5) * rhoZ D z * piPost D z = ((B : ℝ) + 5) * deltaZ D z := by
  rw [mul_assoc, mul_comm (rhoZ D z), piPost_mul_rhoZ D hD hz]

/-- The order-averaged mean mark `G` of a round is admissible (`A7:round`, paper l.284–285). -/
theorem admZ_base {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) :
    AdmZ D z (((ss.B : ℝ) + 5) * rhoZ D z) fun y => ∑ ρ, Rker D ss 1 y ρ * markRound D ss z ρ :=
  ⟨fun y => round_avg_nonneg D hD ss z y,
    (round_avg_piPost_le D hD ss hz).trans (cB_mul_piPost D hD ss.B hz).ge⟩

/-- One more `π`-invariant round before keeps a test function admissible (In-1, In-2). -/
theorem admZ_step {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (z : Finset (Fin p)) (c : ℝ) (h : Finset (Fin p) → ℝ) (hA : AdmZ D z c h) :
    AdmZ D z c fun y => ∑ ρ, Rker D ss 1 y ρ * h (endState ρ) :=
  ⟨fun y => Finset.sum_nonneg fun ρ _ => mul_nonneg (Invariance.Rker_nonneg D hD ss 1 y ρ) (hA.1 _),
    (Invariance.piPost_funInvariant D hD ss h).le.trans hA.2⟩

open Classical in
/-- The one-round bound for every round of the window (round `0`: end state; round `i ≥ 1`: `round_hit_end_le`). -/
theorem hround_concrete {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (c : ℝ) (i : ℕ) (y : Finset (Fin p))
    (h : Finset (Fin p) → ℝ) (hA : AdmZ D z c h) :
    ∑ ρ : RoundRecord p (mStar p ss.B), Rker D ss 1 y ρ * ((if hitAt z i ρ then (1 : ℝ) else 0) * h (endState ρ)) ≤
      c * ∑ ρ : RoundRecord p (mStar p ss.B), Rker D ss 1 y ρ * (if hitAt z i ρ then (1 : ℝ) else 0) := by
  rcases Nat.eq_zero_or_pos i with rfl | hi
  · have hzc := hA.le_at hD hz
    calc ∑ ρ : RoundRecord p (mStar p ss.B), Rker D ss 1 y ρ *
          ((if hitAt z 0 ρ then (1 : ℝ) else 0) * h (endState ρ))
        ≤ ∑ ρ : RoundRecord p (mStar p ss.B), Rker D ss 1 y ρ * ((if hitAt z 0 ρ then (1 : ℝ) else 0) * c) :=
          Finset.sum_le_sum fun ρ _ => mul_le_mul_of_nonneg_left (by
            split_ifs with hh
            · rw [one_mul, one_mul, (hitAt_zero_iff z ρ).1 hh]
              exact hzc
            · rw [zero_mul, zero_mul]) (Invariance.Rker_nonneg D hD ss 1 y ρ)
      _ = c * ∑ ρ : RoundRecord p (mStar p ss.B), Rker D ss 1 y ρ * (if hitAt z 0 ρ then (1 : ℝ) else 0) := by
          rw [Finset.mul_sum]
          exact Finset.sum_congr rfl fun ρ _ => by ring
  · have e1 : ∀ ρ : RoundRecord p (mStar p ss.B), (if hitAt z i ρ then (1 : ℝ) else 0) =
        if ∃ k : Fin (mStar p ss.B), ρ.2.1 k.succ = z then (1 : ℝ) else 0 :=
      fun ρ => ind_congr (hitAt_pos_iff z hi.ne' ρ)
    simp only [e1]
    exact round_hit_end_le D hD ss hz c h hA.1 hA.2 y

/-! ## 5. The Claim of T(3) -/

open Classical in
/-- **The Claim of T(3), one measured round** (paper l.275–285). For every start `x` and every round `M ≥ L + 1`
(a measured round): `K_T(x, V m_M) ≤ (B+5) ρ_z K_T(x, V)`. -/
theorem KT_visit_mark_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (L : ℕ) (M : Fin (L + 5)) (hM : L + 1 ≤ M.val)
    (x : Finset (Fin p)) :
    ∑ ρs, KTker D ss L x ρs * ((if visitRec z ρs then (1 : ℝ) else 0) * markRound D ss z (ρs M)) ≤
      ((ss.B : ℝ) + 5) * rhoZ D z * ∑ ρs, KTker D ss L x ρs * (if visitRec z ρs then (1 : ℝ) else 0) := by
  have key := chain_visit_le endState (Rker D ss 1) (Invariance.Rker_nonneg D hD ss 1)
    (Invariance.Rker_sum_eq_one D hD ss 1) (AdmZ D z (((ss.B : ℝ) + 5) * rhoZ D z)) (markRound D ss z)
    (admZ_base D hD ss hz) (admZ_step D hD ss z _) (((ss.B : ℝ) + 5) * rhoZ D z) (L + 5) (hitAt z)
    (fun i y h hA => hround_concrete D hD ss hz _ i y h hA) M (L + 1) hM x
  have eV : ∀ ρs : TerminalRecord p (mStar p ss.B) L,
      (if visitRec z ρs then (1 : ℝ) else 0) = visI (hitAt z) (L + 5) (L + 1) ρs :=
    fun ρs => ind_congr (visitRec_iff z ρs)
  simp only [eV, Invariance.KTker_eq_chain]
  exact key

open Classical in
/-- **The Claim of T(3)** (paper l.273–286). For every start `x`, with `v = min{1, (B+5) ρ_z}`:
`K_T(x, V e) ≤ v K_T(x, V)`. -/
theorem KT_visit_claim {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (L : ℕ) (x : Finset (Fin p)) :
    ∑ ρs, KTker D ss L x ρs * ((if visitRec z ρs then (1 : ℝ) else 0) * eRec D ss L z ρs) ≤
      min 1 (((ss.B : ℝ) + 5) * rhoZ D z) *
        ∑ ρs, KTker D ss L x ρs * (if visitRec z ρs then (1 : ℝ) else 0) := by
  have hS0 : 0 ≤ ∑ ρs, KTker D ss L x ρs * (if visitRec z ρs then (1 : ℝ) else 0) :=
    Finset.sum_nonneg fun ρs _ => mul_nonneg (Invariance.KTker_nonneg D hD ss L x ρs) ind_nonneg
  have hv : ∀ v : Fin 4,
      ∑ ρs, KTker D ss L x ρs * ((if visitRec z ρs then (1 : ℝ) else 0) *
          markRound D ss z (ρs ⟨L + 1 + v.1, by have := v.isLt; omega⟩)) ≤
        min 1 (((ss.B : ℝ) + 5) * rhoZ D z) *
          ∑ ρs, KTker D ss L x ρs * (if visitRec z ρs then (1 : ℝ) else 0) := by
    intro v
    rw [min_mul_of_nonneg _ _ hS0, one_mul]
    refine le_min ?_ ?_
    · refine Finset.sum_le_sum fun ρs _ =>
        mul_le_mul_of_nonneg_left ?_ (Invariance.KTker_nonneg D hD ss L x ρs)
      split_ifs
      · rw [one_mul]
        exact markRound_le_one D hD ss z _
      · rw [zero_mul]
    · exact KT_visit_mark_le D hD ss hz L _ (by show L + 1 ≤ L + 1 + v.1; omega) x
  calc ∑ ρs, KTker D ss L x ρs * ((if visitRec z ρs then (1 : ℝ) else 0) * eRec D ss L z ρs)
      = ∑ v : Fin 4, (1 / 4 : ℝ) * ∑ ρs, KTker D ss L x ρs * ((if visitRec z ρs then (1 : ℝ) else 0) *
          markRound D ss z (ρs ⟨L + 1 + v.1, by have := v.isLt; omega⟩)) := by
        unfold eRec
        simp only [Finset.mul_sum]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun v _ => Finset.sum_congr rfl fun ρs _ => by ring
    _ ≤ ∑ _v : Fin 4, (1 / 4 : ℝ) * (min 1 (((ss.B : ℝ) + 5) * rhoZ D z) *
          ∑ ρs, KTker D ss L x ρs * (if visitRec z ρs then (1 : ℝ) else 0)) :=
        Finset.sum_le_sum fun v _ => mul_le_mul_of_nonneg_left (hv v) (by norm_num)
    _ = min 1 (((ss.B : ℝ) + 5) * rhoZ D z) *
          ∑ ρs, KTker D ss L x ρs * (if visitRec z ρs then (1 : ℝ) else 0) := by
        simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
        push_cast
        ring

open Classical in
/-- The Claim in the form of `Uvis` (`if V then e else 0`). -/
theorem KT_visit_claim_ite {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (L : ℕ) (x : Finset (Fin p)) :
    ∑ ρs, KTker D ss L x ρs * (if visitRec z ρs then eRec D ss L z ρs else 0) ≤
      min 1 (((ss.B : ℝ) + 5) * rhoZ D z) *
        ∑ ρs, KTker D ss L x ρs * (if visitRec z ρs then (1 : ℝ) else 0) := by
  refine le_of_eq_of_le (Finset.sum_congr rfl fun ρs _ => ?_) (KT_visit_claim D hD ss hz L x)
  split_ifs <;> ring

/-! ## 6. Under `π̄`: T(1) and the second claim of T(3) -/

/-- **(In-2), (In-3) at the round level.** Under `π̄ = π K_T` every round of a terminal record is a fresh round
started from `π`: `π̄(f(ρ_s)) = ∑_x π(x) R_1(x, f)`. -/
theorem piBar_round_marginal {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (s : Fin (glL g + 5)) (f : RoundRecord p (mStar p ss.B) → ℝ) :
    ∑ ρs, piBar D ss g ρs * f (ρs s) = ∑ x, piPost D x * ∑ ρ, Rker D ss 1 x ρ * f ρ := by
  have hstep1 : ∑ ρs, piBar D ss g ρs * f (ρs s) =
      ∑ x, piPost D x * ∑ ρs, RevCore.chainProb endState (glL g + 5) (fun _ => Rker D ss 1) x ρs *
        f (ρs s) := by
    simp only [piBar, Finset.sum_mul]
    rw [Finset.sum_comm]
    refine (Finset.sum_subset (subset_univ (Omega D)) fun x _ hx => Finset.sum_eq_zero fun ρs _ => by
      rw [Invariance.piPost_eq_zero_of_not_mem D hD hx]; ring).trans (Finset.sum_congr rfl fun x _ => ?_)
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun ρs _ => ?_
    rw [Invariance.KTker_eq_chain]
    ring
  rw [hstep1]
  exact RevCore.chainProb_marginal endState (piPost D) (glL g + 5) (fun _ => Rker D ss 1)
    (fun _ y => Invariance.Rker_sum_eq_one D hD ss 1 y)
    (fun _ h => Invariance.piPost_funInvariant D hD ss h) s f

/-- **T(1)** (paper l.221–226): `π̄(e) ≤ (B+5) δ_z`. -/
theorem piBar_eRec_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {z : Finset (Fin p)} (hz : z ∈ Omega D) (g : GridL) :
    ∑ ρs, piBar D ss g ρs * eRec D ss (glL g) z ρs ≤ ((ss.B : ℝ) + 5) * deltaZ D z := by
  have hm : ∀ v : Fin 4, ∑ ρs, piBar D ss g ρs *
      markRound D ss z (ρs ⟨glL g + 1 + v.1, by have := v.isLt; omega⟩) ≤ ((ss.B : ℝ) + 5) * deltaZ D z := by
    intro v
    rw [piBar_round_marginal D hD ss g _ (markRound D ss z)]
    exact round_avg_piPost_le D hD ss hz
  calc ∑ ρs, piBar D ss g ρs * eRec D ss (glL g) z ρs
      = ∑ v : Fin 4, (1 / 4 : ℝ) * ∑ ρs, piBar D ss g ρs *
          markRound D ss z (ρs ⟨glL g + 1 + v.1, by have := v.isLt; omega⟩) := by
        unfold eRec
        simp only [Finset.mul_sum]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun v _ => Finset.sum_congr rfl fun ρs _ => by ring
    _ ≤ ∑ _v : Fin 4, (1 / 4 : ℝ) * (((ss.B : ℝ) + 5) * deltaZ D z) :=
        Finset.sum_le_sum fun v _ => mul_le_mul_of_nonneg_left (hm v) (by norm_num)
    _ = ((ss.B : ℝ) + 5) * deltaZ D z := by
        simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
        push_cast
        ring

open Classical in
/-- **Second claim of T(3)** (paper l.293–295): `π̄(1 - V) ≤ δ_z` (under `π̄` the entry state, the end state of
round `0`, has law `π`; a path with `V = 0` has entry state `≠ z`). -/
theorem piBar_nonvisit_le {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (z : Finset (Fin p)) (g : GridL) :
    ∑ ρs, piBar D ss g ρs * (1 - (if visitRec z ρs then (1 : ℝ) else 0)) ≤ deltaZ D z := by
  have hpt : ∀ ρs : TerminalRecord p (mStar p ss.B) (glL g),
      1 - (if visitRec z ρs then (1 : ℝ) else 0) ≤
        if endState (ρs ⟨0, by omega⟩) = z then (0 : ℝ) else 1 := by
    intro ρs
    by_cases he : endState (ρs ⟨0, by omega⟩) = z
    · have hv : visitRec z ρs := Or.inl he
      rw [ite_eq_left he, ite_eq_left hv]
      norm_num
    · rw [ite_eq_right he]
      split_ifs <;> norm_num
  have hmarg := piBar_round_marginal D hD ss g ⟨0, by omega⟩
    (fun ρ => if endState ρ = z then (0 : ℝ) else 1)
  have hinv := Invariance.piPost_funInvariant D hD ss (fun y => if y = z then (0 : ℝ) else 1)
  have e : ∀ x, piPost D x * (if x = z then (0 : ℝ) else 1) =
      piPost D x - (if x = z then piPost D x else 0) := fun x => by
    split_ifs <;> ring
  calc ∑ ρs, piBar D ss g ρs * (1 - (if visitRec z ρs then (1 : ℝ) else 0))
      ≤ ∑ ρs, piBar D ss g ρs * (if endState (ρs ⟨0, by omega⟩) = z then (0 : ℝ) else 1) :=
        Finset.sum_le_sum fun ρs _ =>
          mul_le_mul_of_nonneg_left (hpt ρs) (Invariance.piBar_nonneg D hD ss g ρs)
    _ = ∑ x, piPost D x * ∑ ρ, Rker D ss 1 x ρ * (if endState ρ = z then (0 : ℝ) else 1) := hmarg
    _ = ∑ x, piPost D x * (if x = z then (0 : ℝ) else 1) := hinv
    _ = ∑ x, (piPost D x - (if x = z then piPost D x else 0)) := Finset.sum_congr rfl fun x _ => e x
    _ = deltaZ D z := by
        rw [Finset.sum_sub_distrib, piPost_sum_univ D hD, Finset.sum_ite_eq' univ z (piPost D)]
        simp [deltaZ]

open Classical in
/-- The second claim in the form of `nuIsland` (`if V then 0 else 1`). -/
theorem piBar_nonvisit_le' {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (z : Finset (Fin p)) (g : GridL) :
    ∑ ρs, piBar D ss g ρs * (if visitRec z ρs then (0 : ℝ) else 1) ≤ deltaZ D z := by
  refine le_of_eq_of_le (Finset.sum_congr rfl fun ρs _ => ?_) (piBar_nonvisit_le D hD ss z g)
  split_ifs <;> ring

/-! ## 7. Ranges -/

/-- `0 ≤ m ≤ 1` for every round record (under `ValidData`). -/
theorem markRound_mem_Icc {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (z : Finset (Fin p)) (ρ : RoundRecord p (mStar p ss.B)) : markRound D ss z ρ ∈ Set.Icc (0 : ℝ) 1 :=
  ⟨markRound_nonneg D ss z ρ, markRound_le_one D hD ss z ρ⟩

/-- `0 ≤ e ≤ 1` for every terminal record (under `ValidData`). -/
theorem eRec_mem_Icc {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (L : ℕ)
    (z : Finset (Fin p)) (ρs : TerminalRecord p (mStar p ss.B) L) : eRec D ss L z ρs ∈ Set.Icc (0 : ℝ) 1 := by
  unfold eRec
  constructor
  · exact mul_nonneg (by norm_num) (Finset.sum_nonneg fun v _ => markRound_nonneg D ss z _)
  · calc (1 / 4 : ℝ) * ∑ v : Fin 4, markRound D ss z (ρs ⟨L + 1 + v.1, by have := v.isLt; omega⟩)
        ≤ (1 / 4 : ℝ) * ∑ _v : Fin 4, (1 : ℝ) :=
          mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun v _ => markRound_le_one D hD ss z _)
            (by norm_num)
      _ = 1 := by norm_num

end SmcBvs.T5.FirstVisit
