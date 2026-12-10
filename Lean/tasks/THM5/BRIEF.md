# THM5 — Theorem 5 (`thm:bridge`) + Corollary 4 (`cor:visit`) (+ `rem:search` if cheap): Lean brief

Branch `lean/thm5` (base `lean/thm4 @ 8e1d9766e`). Code in `Lean/SmcBvs/Thm5/`. Lead: THM5 lead thread. Manager:
SMC Lean Department v3. Gates: CP1 (statement, HQ fidelity review) → proof → final `check.sh` on NOTS.

## Sources (read these, in this order)
- Statement: `Manuscript/jrssb_draft/sections/04_main_results.tex` l.547–821 (`sec:res-t5`: paragraphs "The run and
  the two methods", "Probabilities", "Notation", "The input from Theorem 2"; `thm:bridge` l.610–744; `cor:visit`
  l.765–781; `rem:search` l.790–819).
- Conditions: `sections/03_assumptions.tex` l.292–433 (Table `tab:smc-rows` D, I1–I5, S1–S6; `sec:asm-bridge`: check
  (H), add-stationary, condition AM, Table `tab:bridge-rows` P1–P5, AM, A7′ᵘ(a)).
- Proof: `appendix/A7_thm5.tex` (793 lines; label prefix `A7:`).
- Frozen Lean it builds on: `Lean/SmcBvs/Thm4/Statement.lean` (+ the 9 headers in `Thm4/Proof.lean`),
  `Lean/SmcBvs/ThmS/Statement.lean`, `ThmS/Proof.lean` (`thm_th_select`), `Assumptions/Basic.lean`,
  `Model/Data.lean`, `Model/Truth.lean`, `Posterior/Basic.lean`, `Prior/ModelPrior.lean`.
- Style of the CP1 map: `Lean/CP1_thm4.md`.

## Hard rules
- New files only, under `Lean/SmcBvs/Thm5/`. NEVER edit `SmcBvs/Thm4/*`, any verified main, or any file their
  statements unfold to. Never delete or move a shared declaration.
- No `variable` blocks, no `[Fact …]`, no new instances, no `axiom`, no `native_decide`. Every mathematical
  hypothesis is an explicit argument of each main (structure fields that are part of an object's definition are fine).
- Namespace `SmcBvs` (as Thm 4); every new name must be checked against the library for clashes (`grep`).
- Same proof as the paper: same skeleton, same lemmas in the same roles (A7:lemM, A7:stay, A7:dom, A7:round,
  A7:design, A7:improve, inputs (In-1)…(In-4) from Thm 4, (IN) from Thm 2).
- If a clause looks false or unformalisable as written, or needs an extra assumption: STOP, tell the lead.
- Effort high at most. Only the lead submits NOTS jobs and pushes.

## CP1 design (lead's specification for `Thm5/Statement.lean` + `Thm5/Proof.lean`)

Layout as Thm 4: `Statement.lean` = sorry-free definitions and structures (imports `SmcBvs.Thm4.Statement`,
`SmcBvs.ThmS.Statement`); `Proof.lean` = the main theorems, bodies `sorry` at CP1.

### A. Fixed-data objects (`D : Data n p`, `ss : SamplerSettings p`, `c : Calib`, stream `u : ℕ → ℝ`)
- `gammaPost D S := modelPrior D S * mS D S` (`γ = ϖ m`).
- `deltaZ D z := 1 - piPost D z`; `rhoZ D z := deltaZ D z / piPost D z`; `o0Z D ss z := (1 - pi0 D ss z) / pi0 D ss z`.
- `indZ z j : ℝ := if j ∈ z then 1 else 0`.
- `islandTerms D ss c u : List (TerminalRecord p (mStar p ss.B) (calL c))`: the list `terms` inside `islandRun`
  (same `let` chain, copied verbatim), plus a sorry-free lemma (ideally `rfl`) that
  `(islandRun D ss c u).pipHat j = ((islandTerms D ss c u).map (hRec D ss (calL c) j)).sum / calN c`.
- `markRound D ss z ρ := ⨆ j, |oProb D ss 1 j (enterState ρ (gibbsPos j)) - indZ z j|` (the `m` of A7:round).
- `eRec D ss L z ρs := (1/4) * ∑ v : Fin 4, markRound D ss z (ρs ⟨L + 1 + v, _⟩)` (same index as `hRec`).
- `eBar D ss c z u := ((islandTerms D ss c u).map (eRec D ss (calL c) z)).sum / calN c` (`ē_r`).
- `errIsland D ss c z U r := ⨆ j, |pipHatR D ss c U r j - indZ z j|` (`D_r`);
  `errPool D ss c z U := ⨆ j, |pipHatPool D ss c U j - indZ z j|` (`D`).
- `visitRec L z ρs : Prop := endState (ρs 0) = z ∨ ∃ s : Fin (L+5), 1 ≤ s.1 ∧ s.1 ≤ L ∧ ∃ k : Fin m, (ρs s).2.1 k.succ = z`
  (round 0 = last bridge round; its end state is time 0; burn-in rounds 1..L, every elementary step).
- `nuIsland D ss c z u := ((islandTerms D ss c u).map fun ρs => if visitRec … then (0:ℝ) else 1).sum / calN c`;
  `nuPool … U := (∑ r, nuIsland … (U r)) / R`.
- `Uvis D ss c z U := (∑ r, ((islandTerms D ss c (U r)).map fun ρs => if visitRec … then eRec … else 0).sum) / (R * calN c)`.
- Scoring/list predicates on finsets (pure, reusable for the released and the augmented method):
  `IsBestScored D Sc H := Sc ⊆ Omega D ∧ H ∈ Sc ∧ ∀ S ∈ Sc, S ≠ H → modelGt D H S`;
  `IsTopStore D Sc T := T ⊆ Sc ∧ T.card = min Sc.card (40 * p + 1) ∧ ∀ S ∈ T, ∀ S' ∈ Sc, S' ∉ T → modelGt D S S'` (P1);
  `pipList D T j := (∑ S ∈ T with j ∈ S, gammaPost D S) / ∑ S ∈ T, gammaPost D S`; `mpmList D T`; `zList D T`.
- Checks: `AddStationary D S := ∀ j ∉ S, insert j S ∈ Omega D → gammaPost D (insert j S) ≤ gammaPost D S`;
  `uCap : ℕ := 16`; `PassH D S := S.card ≤ uCap ∧ AddStationary D S`; `Ccert : ℝ := √(2·16) + √2`.

### B. Part T at fixed data (mains; hypotheses as in `thm_smc_part1`: `hD : ValidData D`, `ss`, `c`, `hR`, `P`,
`hP`, `U`, `hU : ∀ r, IsIIDUniformStream …`; `z` with `hz : z ∈ Omega D`). Any dependence between islands.
- `thm_bridge_T1`: Step 0 pointwise (`errIsland ≤ eBar`, `0 ≤ eBar ≤ 1`, `errPool ≤ (∑ r errIsland)/R`);
  `E[W_r ē_r] ≤ (B+5) δ_z` (as `Integrable ∧ ∫ ≤`); `E D_r ≤ (B+5)δ_z + E(1-W_r)⁺`;
  `P(D_r > θ, W_r ≥ a) ≤ (B+5)δ_z/(aθ)` for all `a, θ > 0`; `E D ≤ (B+5)δ_z + R⁻¹ ∑_r E(1-W_r)⁺`;
  pooled form `P(D > θ, ∀ r, W_r ≥ a) ≤ (B+5)δ_z/(aθ)` (l.653–654, A7 l.232–234). `B = ss.B`.
- `thm_bridge_T2`: `E(1-W_r)⁺ ≤ π(z) max{o₀(z), ρ_z}` and `E|W_r - 1| ≤ 2 π(z) max{o₀(z), ρ_z}`.
- `thm_bridge_T3`: with the explicit `U = Uvis`: `0 ≤ U ≤ 1`, `D ≤ ν + U` (pointwise);
  `E U ≤ (1 - E ν) min{1, (B+5)ρ_z}`; `E[W_r ν_r] ≤ δ_z`.
- `thm_bridge_T4` (deterministic): `1/2 < piPost D z → hpmPost D = z ∧ mpmPost D = z ∧
  ∀ Sc H, IsBestScored D Sc H → (H = z ↔ z ∈ Sc)`.
- `thm_bridge_T5` (deterministic; `T ⊆ Omega D`, `z ∈ T`): the three displays (with `π(T) = ∑_{S∈T} piPost D S`),
  `π(z) > 1/2 → mpmList D T = z`; and `IsBestScored`/`Sc ⊆ Ω`, `z ∈ Sc`, `π(z) > 1/2`, `IsTopStore D Sc T → z ∈ T`.

### C. The joint experiment (law `P*` of data, calibration and streams; A7 §conv, readings (R-B), (R-C))
- `structure RunSetup (n p R : ℕ) (Ω' : Type*)`: `Dat : Ω' → Data n p`; `ssOf : Data n p → SamplerSettings p`
  (blocks, graph, `B`: functions of the data only); `Cal : Ω' → Calib` with `Deliv : Ω' → Bool` (the calibration
  outcome `c ∈ 𝔆 ∪ {∂}` is the pair; `Deliv = false` is `∂`); `U : Ω' → Fin R → ℕ → ℝ`; `branch : Set (Data n p)`.
- `RunSetup.launch : Set Ω' := {ω | ValidData (Dat ω) ∧ Dat ω ∈ branch ∧ Deliv ω = true}` (the launch event `𝓛_n`).
- `structure RunLaw (Ps : Measure Ω') (E : RunSetup n p R Ω') : Prop`: `IsProbabilityMeasure Ps`; `Dat`, `Cal`,
  `Deliv` measurable; `ssOf` measurable (each fibre a measurable set); `branch` measurable; each island stream
  `IsIIDUniformStream Ps (fun ω => E.U ω r)`; and (R-C), one island at a time:
  `∀ r, IndepFun (fun ω => (E.Dat ω, E.Cal ω, E.Deliv ω)) (fun ω => E.U ω r) Ps`. Nothing on the joint law of
  the `R` streams.
- Run quantities at `ω` (plain defs on `RunSetup`): `E.W ω r`, `E.Wmin`, `E.Zhat ω`, `E.pip ω j`, `E.mpm ω`,
  `E.errIsland z ω r`, `E.err z ω`, `E.nu z ω`, `E.Uvis z ω`, `E.eBar z ω r` — the fixed-data objects at
  `D = Dat ω`, `ss = ssOf (Dat ω)`, `c = Cal ω`, `u = U ω`.
- A target is `z : Ω' → Finset (Fin p)` with `z ω = zOf (Dat ω) (Cal ω)` for a measurable `zOf` ("fixed before the
  final streams").
- Implementation outputs are arbitrary functions of `ω` constrained by hypotheses on the launch event (as
  D-T4-6): `Sc`, `HPMhat` (S5: `Sc ⊆ Ω`, every `π₀`-draw of every island scored, `HPMhat` the `≻`-largest),
  `Tlist` (P1), occupied models (P3), block submodels (P2), `no_improvement` endpoints (P5), candidate list `CH`,
  augmented `ScA`, `HhatA`, `TlistA` (AM), completion event and delivered outputs (S6). Events with them are
  measured by the outer measure.
- Every probability of an event that involves an output of the run is `Ps (launch ∩ event)`.

### D. Large-sample mains (sequences indexed by `n`)
- `thm_bridge_T_large`: general target with `Π(z_n ∣ D_n) → 1` in probability and `B_n ≤ 16` (P4): the four
  bullets of l.648–660; and the general-`B_n` form with `(B_n+5)ρ_{z_n} = o_P(1)`.
- `thm_bridge_S0`: under the hypotheses of Theorem 2(b) (`SelAssumptions` + `BetaMinAt` from `n_β`, `Csel < Cβ`),
  uniform `∃ C_E n_E` (the constants of `thm_th_select`, tied by restating its expectation bound): concentration
  at `z_n = S₀`; `P*(S₀ ∈ Sc, HPM̂ ≠ S₀) ≤ 2C_E r_n`; C1(b) three bounds; converse of C2(ii).
- `thm_bridge_C1a` (deterministic).
- `thm_bridge_C2i` (containment; data law only; A1–A4, A6, window-16 floor, `Cβ > Ccert/φ`) with its two
  corollaries (any list `CH`; `u < s₀`), `thm_bridge_C2i'` (P5), `thm_bridge_C2ii` (AM).
- `thm_bridge_guarded` (generic `P*(C_n ∩ E^g) ≤ P*(E)`).
- `cor_visit`; `rem_search` (cheap parts).

## Deliverables at CP1
`Lean/SmcBvs/Thm5/Statement.lean`, `Lean/SmcBvs/Thm5/Proof.lean`, `Lean/CP1_thm5.md` (clause map, deviations
`D-T5-*`, non-vacuity witnesses, build record), `Lean/tasks/THM5/{PLAN,STATUS,SORRY_LIST,THEORY_LOCKS}.md`.
