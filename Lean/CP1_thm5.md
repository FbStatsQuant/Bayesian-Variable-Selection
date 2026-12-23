# Checkpoint 1: Theorem 5 statement (Lean)

**Status: FROZEN WITH CHANGES by HQ (2026-12-09 18:29 CT; both consultants, Opus CP and Fable CT: FREEZE WITH
CHANGES; D-T5-1 and D-T5-8 ACCEPTED). The frozen headers are `Thm5/Statement.lean` and the 17 main headers of
`Thm5/Proof.lean` at `lean/thm5 @ 4eb51d473`** (revisions R1 and R2, §5; NOTS `check.sh --allow-sorry` PASS on that
commit, §4). Changes to these headers from here on need an HQ ruling. Independent non-author fidelity read (Opus CP)
done: summary in §5. The non-vacuity witness truth (`SelAssumptions`, `WindowFloor`)
is done: `Thm5/NonVacuity.lean` (see §3 for what is formalised). All 17 mains are proved.

Task THM5. Manuscript statement: `Manuscript/jrssb_draft/sections/04_main_results.tex` (`\label{sec:res-t5}`
l.547–608, `\label{thm:bridge}` l.610–744, `\label{cor:visit}` l.765–781, `\label{rem:search}` l.790–819), conditions
`sections/03_assumptions.tex` (Table `tab:smc-rows` l.311–356, §`sec:asm-bridge` l.358–433: check (H), AM, Table
`tab:bridge-rows`), proof `appendix/A7_thm5.tex` (label prefix `A7:`).
Lean files:
- `Lean/SmcBvs/Thm5/Statement.lean` — sorry-free definitions and structures (imports `SmcBvs.Thm4.Statement`,
  `SmcBvs.ThmS.Statement`), plus three short proved lemmas (`islandRun_pipHat_eq` by `rfl`,
  `ScoredSpec.isBestScored`, `Ccert_eq : Ccert = 5 * √2`).
- `Lean/SmcBvs/Thm5/Proof.lean` — 17 main declarations, all proved.

## 0. The Lean statements (17 main declarations in `SmcBvs/Thm5/Proof.lean`)

No `variable` blocks, no `[Fact …]`, no new instances, no `axiom`; every hypothesis is an explicit argument of every
main. Typeclass binders: `[MeasurableSpace Ω']`, `[∀ n, MeasurableSpace (Ω' n)]` (probability spaces) only.
`Proof.lean` declares `universe u` (used where the run experiment is quantified inside `∃ C_E n_E`).

1. `SmcBvs.thm_bridge_T1` — T(1) with Step 0 (pointwise `D_r ≤ ē_r ∈ [0,1]`, `D ≤ R⁻¹∑D_r`, `D ≤ (aR)⁻¹∑W_rē_r` on
   `{min W_r ≥ a}`), `E[W_r ē_r] ≤ (B+5)δ_z`, `E D_r`, tail, `E D`, pooled tail.
2. `SmcBvs.thm_bridge_T2` — T(2): `E(1−W_r)⁺ ≤ π(z)max{o₀(z),ρ_z}`, `E|W_r−1| ≤ 2π(z)max{…}`.
3. `SmcBvs.thm_bridge_T3` — T(3) with explicit `U = Uvis`: `0 ≤ U ≤ 1`, `D ≤ ν + U`, `E U ≤ (1−Eν)min{1,(B+5)ρ_z}`,
   `E[W_r ν_r] ≤ δ_z`.
4. `SmcBvs.thm_bridge_T4` — T(4) (deterministic).
5. `SmcBvs.thm_bridge_T5` — T(5) (deterministic).
6. `SmcBvs.thm_bridge_T_large` — the four large-sample bullets (l.649–660), under P4 **or** the general-`B_n` condition.
7. `SmcBvs.thm_bridge_S0` — at `z_n = S₀`: (IN) tie to Theorem 2, concentration with rate, `P(S₀∈Sc, HPM̂≠S₀) ≤
   2C_Er_n`, C1(b) (three bounds), converse of C2(ii).
8. `SmcBvs.thm_bridge_C1a` — C1(a) (deterministic).
9. `SmcBvs.thm_bridge_C2i` — C2(i): the data-law display, the "every list" and "`u < s₀`" consequences.
10. `SmcBvs.thm_bridge_C2i_search` — C2(i′) (P5).
11. `SmcBvs.thm_bridge_C2ii` — C2(ii) (augmented method, AM) with the three C1(b)-type bounds.
12. `SmcBvs.thm_bridge_guarded` — guarded delivery (generic event form; released and augmented outputs).
13. `SmcBvs.cor_visit` — Corollary 4.
14. `SmcBvs.rem_search` — Remark `rem:search` (display, `K_ε r_n` forms, C1(b) without `{S₀ ∈ Sc}`);
15. `SmcBvs.rem_search_P2` — its P2 clause (deterministic).
16. `SmcBvs.thm_bridge_retained` — a constant column has probability at most `4/n` (D-T5-1).
17. `SmcBvs.rem_search_SP` — (SP) for `s₀ = 1`.

## 1. Clause-by-clause fidelity map

`St` = `Thm5/Statement.lean`, `Pf` = `Thm5/Proof.lean`. Line numbers: `04` = `04_main_results.tex`, `03` =
`03_assumptions.tex`, `A7` = `A7_thm5.tex`.

### 1.1 Setting, notation and conditions

| # | Clause | Lean form | Dev. |
|---|---|---|---|
| S-1 | `04` l.556–557, `03` row D: valid data, `p` = retained predictors | `ValidData` (Thm 4) in `RunSetup.launch` and in every fixed-data main | **D-T5-1** |
| S-2 | `04` l.557–564: released method = uninterrupted final run; augmented = released + check (H) + closure (AM); `Sc` scored set of the method in question, `HPM̂` its `≻`-largest element | one output record `RunOut` per method (`Sc`, `hpm`, `Tlist`, `CH`, primary `Zr`, `pipr`); `RunOutSpec` (S5 on `𝓛_n`: `best : IsBestScored`); the augmented method = the same record type with `AMSpec`; T(4) phrased with `IsBestScored` so it covers both | **D-T5-3** |
| S-3 | `04` l.565–567: `E₀`, `P₀` over the final streams at fixed data and calibration | fixed-data mains: `(P : Measure Ω')`, `IsIIDUniformStream` for each island, any dependence (as `thm_smc_part1`) | none |
| S-4 | `04` l.567–576: `P*` joint law of data, calibration, streams; launch event `𝓛_n` (valid data ∧ sampler branch ∧ calibration delivered); `P*(E)` means `P*(𝓛_n ∩ E)` | `RunSetup n p R Ω'` (`Dat`, `ssOf`, `Cal`, `Deliv`, `U`, `branch`), `RunLaw Ps E`; `RunSetup.launch = {ValidData ∧ Dat ∈ branch ∧ Deliv = true}`; every run event is written `Ps {ω ∣ ω ∈ E.launch ∧ …}` (outer measure) | **D-T5-1, D-T5-2, D-T5-8, D-T5-16** |
| S-5 | `04` l.576: no statement that a launched run succeeds w.p. → 1 | nothing on `Ps(launch)` | none |
| S-6 | `04` l.578–581: `δ_z = 1 − π(z)`, `ρ_z = δ_z/π(z)`, `o₀(z) = (1−π₀(z))/π₀(z)` | `deltaZ`, `rhoZ`, `o0Z` (real division) | **D-T5-5** |
| S-7 | `04` l.582–589: `S^i_{k,j}` state entering Gibbs-`j` in measured round `k`; `e_i = ¼∑_k max_j |o_j(S^i_{k,j},1) − 1{j∈z}|`; `ē_r = N⁻¹∑e_i` | `markRound` (`⨆ j`, `enterState ρ (gibbsPos j)` as in `hRec`), `eRec` (rounds `L+1+v`, `v < 4`, as in `hRec`), `eBar`, over `islandTerms` (= the `terms` of `islandRun`, link lemma `islandRun_pipHat_eq : … := rfl`) | none |
| S-8 | `04` l.590–593: `D_r := max_j |PIP̂_{r,j} − 1{j∈z}|`, `D := max_j |PIP̂_j − 1{j∈z}|` (the `≤` are part of T(1) Step 0) | `errIsland`, `errPool` (`⨆ j`); the inequalities are conjuncts of `thm_bridge_T1` | none |
| S-9 | `04` l.594–596, `A7` l.266–269: non-visit share `ν_r` (never occupy `z` from the end of the last bridge round through burn-in, after every elementary step), `ν = R⁻¹∑ν_r` | `visitRec z ρs` (end state of round 0, or a state `x_k`, `k ≥ 1`, of a burn-in round `1…L`), `nuIsland`, `nuPool` | none |
| S-10 | `04` l.596–599: in large samples everything depends on `n` | sequences `p R : ℕ → ℕ`, `Ω' : ℕ → Type*`, `Ps n`, `E n`, `out n`, target `zOf n` | none |
| S-11 | `04` l.600–607: hypotheses of Thm 2(b) = A1–A6, `1 ≤ s₀ ≤ s`, A7′(a), A7′(b) with fixed `C_β > C_sel(s,A)`; used in T, C1, Cor. 4 only via `δ_{S₀} = O_P(r_n)` and `P*(π(S₀) ≤ ½) ≤ 2C_Er_n`; bounds for `n ≥ max{n_{C_q+1}, n_β, n_E}`; raw vs retained `p` | `SelAssumptions tr P s A L cψ κbar φ`, `BetaMinAt` from `nβ`, `Csel s A < Cβ`; `thm_bridge_S0` restates Thm 2(b)'s expectation bound (`OuterExpLE … (CE * rN n)`) inside the same `∃ CE nE` (chosen before the law); index `max (nWindow …) (max nβ nE)` | **D-T5-7, D-T5-1** |
| S-12 | `03` rows I1–I5, S1–S4 (standing) | inherited: `islandRun` is the uninterrupted exact run (I1, I3, I5, S1–S4); I2 = `IsIIDUniformStream` (fixed data) / `RunLaw.iid` (joint); I4 = fixed `c` / `Cal` independent of each stream (`RunLaw.indep`) | **D-T5-8** |
| S-13 | `04` l.611–612: "the independence clause of I2 is never used" | no main assumes `iIndepFun` of the islands; `RunLaw` constrains each stream separately | none |
| S-14 | `03` S5: every start draw / independence proposal scored, scored models in `Ω`, `HPM̂` `≻`-largest | `RunOutSpec.draws_mem`, `.best` (`IsBestScored = Sc ⊆ Ω ∧ H ∈ Sc ∧ ∀ S ∈ Sc, S ≠ H → modelGt D H S`), on `𝓛_n`; link to Thm 4: `ScoredSpec.isBestScored` | **D-T5-3** |
| S-15 | `03` S6 | `RunGuardedSpec E Cev out outG` (on `𝓛_n ∩ Cev`, `outG = out`) | **D-T5-12** |
| S-16 | `03` l.384–394: add-stationary; check (H) on a list `CH ⊆ Ω`; passes at `Ŝ` iff (H1) `|Ŝ| ≤ u` and (H2) add-stationary; `u = 16` | `AddStationary`, `PassH`, `uCap = 16`; `RunOutSpec.ch_omega` (`CH ⊆ Ω` on `𝓛_n`) | none |
| S-17 | `03` AM (l.396–405) | `AMSpec` (closure: every subset of every passing candidate is in the enlarged `Sc`) + `RunOutSpec` for the augmented outputs (S5 for the enlarged scored set; primary estimates unchanged) | **D-T5-3** |
| S-18 | `03` P1 | `IsTopStore D Sc T` (`T ⊆ Sc`, `|T| = min{|Sc|, 40p+1}`, every `S ∈ T` `≻` every `S' ∈ Sc \ T`); `StoreSpec`; list outputs `pipList`, `mpmList`, `zList` (exact renormalisation of `γ = gammaPost` on `T`) | none |
| S-19 | `03` P2 | `BlocksScored D ss Sc` (`V ⊆ C_b`, `|V| ≤ K` ⇒ `V ∈ Sc`) | none |
| S-20 | `03` P3 | `OccupiedScored` (every state in `Ω` of every round `0…L+4` of every final terminal record is scored) | **D-T5-3** |
| S-21 | `03` P4: `B_n ≤ 16` | hypothesis `∀ ω ∈ launch, ((E n).ss ω).B ≤ 16` | **D-T5-6** |
| S-22 | `03` P5 | `NoImprovementAt D LS` (endpoints in `Ω`; `|S̃| < K` ⇒ no single addition raises `γ`) | **D-T5-3** |
| S-23 | `03` A7′ᵘ(a), C2(i) window | `WindowFloor tr φ w` with `w = fun _ => 16` (C2(i), (i′)) and `w n = max (j0sel A s₀) 16` (C2(ii)) | none |
| S-24 | `04` l.698–699: `C_cert = √(2u) + √2 = 5√2` | `Ccert = √(2·16) + √2`; `Ccert_eq : Ccert = 5 * Real.sqrt 2` (proved) | none |
| S-25 | target "fixed before the final streams" (`04` l.616–617, `A7` l.165–167) | fixed `z` at fixed data; in sequences `zOf n : Data → Calib → Finset`, `TargetMeasurable (zOf n)` | **D-T5-16** |

### 1.2 The theorem, Corollary 4, Remark `rem:search`

| # | Clause | Lean form | Dev. |
|---|---|---|---|
| T-0 | l.615–617: every valid data set, frozen calibration, `N,R ≥ 1`, `T ≥ 1`, `L ≥ 0`, every `B ≥ 0`, `z ∈ Ω` fixed before the streams, uninterrupted run | `thm_bridge_T1–T3`: `hD`, any `ss` (any `B`), any `c : Calib` (`N ≥ 1`, `T ≥ 1` by type), `hR`, `hU`, `hz : z ∈ Omega D`; any dependence between islands | **D-T5-17** |
| T1-a | l.620: `E₀[W_r ē_r] ≤ (B+5)δ_z` | `Integrable ∧ ∫ ≤ ((ss.B:ℝ)+5) * deltaZ D z` | none |
| T1-b | l.621–624: `E₀D_r ≤ (B+5)δ_z + E₀(1−W_r)⁺`; `P₀(D_r > θ, W_r ≥ a) ≤ (B+5)δ_z/(aθ)` for all `a, θ > 0` | `Integrable` of both sides' integrands ∧ `∫`-bound; `P {θ < errIsland ∧ a ≤ Wr} ≤ ofReal(…)` | none |
| T1-c | l.625: `E₀D ≤ (B+5)δ_z + R⁻¹∑_r E₀(1−W_r)⁺` | conjunct 7 | none |
| T1-d | l.590–593 (`≤ ē_r`, `≤ R⁻¹∑D_r`), l.653–655 and `A7` l.232–234 (pooled form; `D ≤ (aR)⁻¹∑W_rē_r` on `{min W_r ≥ a}`) | conjuncts 1–3 (every outcome), conjunct 8 (`P {θ < errPool ∧ ∀ r, a ≤ Wr} ≤ …`) | none |
| T2 | l.626–630: `E₀(1−W_r)⁺ ≤ π(z)max{o₀(z),ρ_z}`, `E₀|W_r−1| ≤ 2π(z)max{…}`, every grid and `N` | `thm_bridge_T2` | none |
| T3 | l.631–636: ∃ `U ∈ [0,1]`, `D ≤ ν + U`, `E₀U ≤ (1−E₀ν)min{1,(B+5)ρ_z}`; `E₀[W_rν_r] ≤ δ_z` | `thm_bridge_T3` with `U := Uvis` (explicit) | **D-T5-4** |
| T4 | l.637: `π(z) > ½` ⇒ `HPM = MPM = z`, and `HPM̂ = z` iff `z ∈ Sc` | `thm_bridge_T4`: `hpmPost D = z ∧ mpmPost D = z ∧ ∀ Sc H, IsBestScored D Sc H → (H = z ↔ z ∈ Sc)` | none |
| T5 | l.638–644: (P1) `z ∈ Tlist` ⇒ three displays; `+π(z) > ½` ⇒ `MPM^list = z`; `z ∈ Sc`, `π(z) > ½` ⇒ `z ∈ Tlist` | `thm_bridge_T5`: first conjunct for every `T ⊆ Ω` with `z ∈ T` (`piSet`, `pipList`, `zList`, `mpmList`); second with `Sc ⊆ Ω`, `IsTopStore D Sc T` | none (hyp. `T ⊆ Ω` is implied by P1+S5) |
| TL-0 | l.645–648: `B_n ≤ 16` (P4); `Π(z_n∣D_n) → 1` in probability; `D, D_r, ν` at `z_n` | `thm_bridge_T_large`: `hLaw`, `hR`, `hOut` (S5), `hzm`, `hconc : LaunchConc Ps E zOf`, `hmove` (P4 ∨ general-`B_n`); P1 (`StoreSpec`) is a hypothesis of the list conclusion only (R1) | **D-T5-5, D-T5-6** |
| TL-1 | l.649–651: `P*(z_n ∈ Sc, HPM̂ ≠ z_n) → 0`; on `{z_n ∈ Tlist}` list errors `≤ δ_{z_n}` | conjunct 1 (`LaunchNull`); conjunct 2 (every `ω ∈ launch`) | none |
| TL-2 | l.651: for `z_n = S₀`: `≤ 2C_Er_n` | `thm_bridge_S0`, conjunct "T(4) at `S₀`" | **D-T5-7** |
| TL-3 | l.652–655: `P*(D_r > θ, W_r ≥ a) → 0`; `P*(D > θ, min_rW_r ≥ a) → 0` also for growing `R`; `P*(min W_r ≥ a, MPM̂ ≠ z_n) → 0`; "nothing is said about the accuracy of the evidence" | conjuncts 3–5 (island claim for every island-index sequence `rs n`); last sentence: non-claim | **D-T5-9** |
| TL-4 | l.656–657: `P*(D > ν+ε) → 0`, `P*(ν ≤ ½−ε, MPM̂ ≠ z_n) → 0` | conjuncts 6–7 | none |
| TL-5 | l.658–659: `o₀(z_n) → 0` in prob. ⇒ `P*(|W_r−1| > ε) → 0`, `P*(D > ε) → 0` | conjunct 8 (hypothesis on `𝓛_n`) | **D-T5-5, D-T5-6, D-T5-9** |
| TL-6 | l.661–663: general `B_n`: replace `B_n ≤ 16` by `(B_n+5)ρ_{z_n} = o_P(1)`; the rest is commentary | `hmove` right disjunct: `∀ ε > 0, LaunchNull (ε < (B+5)·rho)` | **D-T5-5** |
| TL-7 | l.663–666: Thm 2(b) + Cor. 1 supply concentration at `S₀`; a candidate-problem target (App. remark) | `thm_bridge_S0` conjuncts `LaunchConc … S₀` and the `O_P(r_n)` rate; feeding them into `thm_bridge_T_large` (with `zOf n := fun _ _ => S₀ n`, `TargetMeasurable` trivial) gives Part T at `S₀`. The Cor. 1 / App. remark pointers are commentary | none |
| C-0 | l.667–676: checks on the outputs of the uninterrupted run of the method in question; `Ĥ := HPM̂` (augmented: after closure); (AG-M), (AG-P)_t, (EV)_t, (H) | `passAGM`, `passAGP` (`D̂` = `errPool` at `Ĥ`), `passEV` (`|Ẑ/γ(Ĥ) − 1| ≤ t`), `PassH`; `Ĥ = (out n ω).hpm` | none |
| C1a | l.683–685: on `{Ĥ = z}`: (AG-M) ⇒ `MPM̂ = z`; (AG-P)_t ⇒ `D ≤ t`; (EV)_t ⇒ `π(z)(1−t) ≤ Ẑ/Z ≤ π(z)(1+t)`, `|Ẑ/Z−1| ≤ t + δ_z` | `thm_bridge_C1a` at `Ĥ := z` | **D-T5-15** |
| C1b | l.686–696: under Thm 2(b), every calibration, all `N,R,T,L`, every `t_n ≥ 0`: three bounds `≤ 2C_Er_n`; "consistency … needs `t_n → 0`" (commentary) | `thm_bridge_S0`, three conjuncts, `∀ t ≥ 0` at each `n` | **D-T5-7, D-T5-10** |
| C2i-a | l.701–708: A1–A4, A6, `1 ≤ s₀ ≤ s`, floor on window 16, A7′(b) with `C_β > C_cert/φ`: `P*(∃ S ∈ Ω, |S| ≤ 16, S ⊉ S₀, add-stationary) → 0` | `thm_bridge_C2i` conjunct 1 under the data law `P n` (no `A5`, no `cψ`) | **D-T5-11** |
| C2i-b | l.709–711: every list `CH`: `P*((H) passes at some Ŝ ∈ CH with Ŝ ⊉ S₀) → 0`; for `u < s₀`, `P*((H) passes) → 0` | conjunct 2: any `E`, any `CH` with `CH ⊆ Ω` on `𝓛_n`; the `u < s₀` claim as `LaunchNull (16 < s₀ ∧ ∃ S ∈ CH, PassH)` | **D-T5-11** |
| C2i′ | l.712–714: (P5) `P*(a final local search ends with no_improvement at S̃, |S̃| ≤ 16, S̃ ⊉ S₀) → 0` | `thm_bridge_C2i_search`: `LS n ω` = set of such endpoints, `NoImprovementAt` on `𝓛_n` | **D-T5-3** |
| C2ii-a | l.715–717: "Statement about the augmented method …; certifies no fit until … release check" | the main is about outputs with `AMSpec`; the release-check sentence is a non-claim (§1.5) | none |
| C2ii-b | l.718–725: Thm 2(b), floor on `max{j₀,16}`, `C_β > max{C_sel, C_cert/φ}`; every calibration, all `N,R,T,L`: `P*((H) passes at some Ŝ ∈ CH, Ĥ ≠ S₀) → 0` | `thm_bridge_C2ii` conjunct 1 | none |
| C2ii-c | l.726–727: the three C1(b) bounds with "(H) passes" for "`S₀ ∈ Sc`", `o(1)` for `2C_Er_n` | conjuncts 2–4 (every sequence `t_n ≥ 0`) | none |
| C2ii-d | l.729: converse `P*(S₀ ∈ CH, s₀ ≤ u, (H) fails at S₀) ≤ 2C_Er_n` | `thm_bridge_S0`, last conjunct (needs only Thm 2(b) and `CH ⊆ Ω`; stated under fewer hypotheses than C2(ii)) | **D-T5-7** |
| GD | l.732–743: on `C_n` the guarded call delivers the uninterrupted outputs; `P*(C_n ∩ E^g) ≤ P*(E)` for every error event of Thm 5 / Cor. 4 / Remark; hence joint statements; nothing conditional on completion; no claim on `P*(C_n)` | `thm_bridge_guarded`: `∀ Φ : Ω' → α → Prop`, any output type `α`, `Ps{launch ∧ Cev ∧ Φ ω (outG ω)} ≤ Ps{launch ∧ Φ ω (out ω)}`; and the same for `aug (Dat ω) (·)` (augmented outputs as deterministic post-processing, AM); explicit `C_n` forms in `cor_visit` | **D-T5-12** |
| CV-0 | l.766–767: standing conditions, P3; `Π(z_n∣D_n) → 1`; `B_n ≤ 16`; `D, ν` at `z_n` | `cor_visit`: `hLaw`, `hR`, `hOut`, `hP3`, `hzm`, `hconc`, `hP4` | **D-T5-3, D-T5-6** |
| CV-1 | l.767: `D ≤ ν + U` with `U = O_P(ρ_{z_n})` | conjunct 1 (on `𝓛_n`, `U = Uv`), conjunct 2 (`∀ ε ∃ K n₀ ∀ n ≥ n₀, Ps(launch ∧ Kρ < U) ≤ ε`) | **D-T5-4, D-T5-5** |
| CV-2 | l.768–770: `P*(ν ≤ ½−ε, {MPM̂ ≠ z_n} ∪ {HPM̂ ≠ z_n}) → 0` | conjunct 3 | none |
| CV-3 | l.773–778: (V½) ⇒ `P*(C_n, MPM̂ or HPM̂ ≠ z_n) → 0`; (V0) ⇒ `P*(C_n, D > ε) → 0` | conjunct 4 for **every** sequence of events `C n` (uninterrupted quantities); conjunct 5 with the completion events `Cev n` and the **delivered** outputs `outG` (`RunOut.mpmOf`, `.hpm`, `.errOf`) under `RunGuardedSpec` | **D-T5-13** |
| CV-4 | l.780: `C_n` may be replaced by the whole uninterrupted experiment | conjunct 4 with `C n = Set.univ` | none |
| RS-0 | l.791: (SP) `P*(S₀ ∉ Sc) → 0` | `hSP : LaunchNull Ps E (S₀ ∉ Sc)` | none |
| RS-1 | l.793–800: Thm 2(b), P1, (SP), every calibration, all `N,R,T,L`: the four-way display `→ 0` | `rem_search` conjunct 1 | none |
| RS-2 | l.801–803: `K_ε r_n` forms | conjunct 2 (`∃ K n₀` per `ε`) | none |
| RS-3 | l.803–804: C1(b) without `{S₀ ∈ Sc}`, `o(1)` | conjuncts 3–5 | **D-T5-10** |
| RS-4 | l.804: "Not covered: `PIP̂_j`, `MPM̂`, `Ẑ`" | non-claim (no conclusion about them in `rem_search` beyond C1(b)) | none |
| RS-5 | l.815–818: (P2) `S₀` inside one block ⇒ `S₀ ∈ Sc`; `s₀ = 1` ⇒ (SP); nothing claimed for `s₀ ≥ 2` | `rem_search_P2` (deterministic: block containment and `2|S| ≤ n` ⇒ scored; `|S| = 1`, `n ≥ 2` ⇒ scored) | **D-T5-14** |

### 1.3 Deviations, complete list

None of these weakens the manuscript statement except possibly **D-T5-1** and **D-T5-8**, which need a ruling; the
others are encodings forced by Lean or strengthenings.

- **D-T5-1 (launch event uses `ValidData`; ACCEPTED by HQ 2026-12-09).** The launch event requires Thm 4's `ValidData (Dat ω)`:
  every column of the raw data non-constant, so `Data n p` is the retained design and `pret = p` (D-T4-1;
  `04` l.605–607). The paper's condition D only asks for one non-constant predictor and lets the sampler run on the
  retained sub-design. **Data sets with a constant column are outside the Lean launch event**, so every probability
  bound of Thm 5 is proved for `P*(𝓛'_n ∩ E)` with `𝓛'_n ⊆ 𝓛_n` the sub-event "no constant column". For the
  sequence (T, C, Cor. 4, Remark) statements this is a genuine restriction of the claim (the constant-column part of
  `𝓛_n` is not covered), even though under A3–A4 its probability is `≤ 4/n` (Lemma `A7:design`(i)), so every
  `→ 0` statement at `S₀` would transfer by adding `o(1)` — but the finite-`n` bounds `≤ 2C_Er_n` would not. The
  fix (a retained-design view of the data: run on `retained D`) needs a re-indexing of Thm 4's `islandRun` and is out of
  CP1 scope. Accepted as a declared restriction; disclosed in the paper,
  `A7`, "Scope of the Lean formalisation".
- **D-T5-2 (outer measure).** Events that involve `Sc`, `HPM̂`, `Tlist`, `CH`, search endpoints, checks or delivered
  outputs are not assumed measurable; `Ps n {…}` is the outer measure (stronger; as D-T4-6). The large-sample claims
  `→ 0` are `Tendsto` of outer measures.
- **D-T5-3 (implementation conditions as hypotheses on arbitrary outputs, on `𝓛_n`, in the form used).** S5
  (`RunOutSpec`), P1 (`StoreSpec`), P2 (`BlocksScored`), P3 (`OccupiedScored`), P5 (`NoImprovementAt`), AM
  (`AMSpec`), S6 (`RunGuardedSpec`) are hypotheses on arbitrary functions of the outcome, required only on the launch
  event (weaker hypotheses). Where a condition has a part the proof does not use, the Lean hypothesis keeps only the
  used part: P3 only for the states of the terminal records (not bridge stages, not "feasible candidates formed by a
  move"); P5 without "has scored every `S̃ ∪ {j}`" but with `S̃ ∈ Ω` (an endpoint is a scored search model, S5);
  AM only through the subset closure for an **arbitrary** candidate list `CH ⊆ Ω` (the AM list of three candidates
  is a special case); the augmented method's S5 (enlarged scored set, `≻`-largest element) is `RunOutSpec` of the
  augmented output record. `RunOutSpec` also records that the output's primary estimates are the run's (S4; AM leaves
  them unchanged) and that `CH ⊆ Ω` (definition of check (H), `03` l.388).
- **D-T5-4 (explicit `U`).** T(3) and Cor. 4 state the bounds for the explicit `U := Uvis = (RN)⁻¹∑_{r,i} V_i e_i` of
  `A7` l.270–272 (stronger than "there is a random variable `U`").
- **D-T5-5 (`ρ_z`, `o₀(z)` real-valued).** Lean division by zero gives `rhoZ = 0` when `π(z) = 0` and `o0Z = 0` when
  `π₀(z) = 0`, where the paper sets `ρ_z = ∞` (`A7` l.166–171). Inside `Ω` both are the paper's (`π(z) > 0`,
  `π₀(z) > 0` on `Ω`; fixed-data mains assume `z ∈ Ω`). Outside `Ω`: `π(z) = 0` (`postProb` sums over `Ω`), so
  `δ_z = 1` and `{z_n ∉ Ω} ∩ 𝓛_n ⊆ {δ_{z_n} > ½}`, an event of vanishing probability under `LaunchConc`. Clause by
  clause: (i) TL-6, the general-`B_n` hypothesis `Ps(𝓛_n, (B+5)ρ > ε) → 0`: the Lean event and the paper's differ only
  inside `{z_n ∉ Ω}`, so with `LaunchConc` (kept in that variant, as in the paper) the two hypotheses are equivalent;
  (ii) TL-5, `o₀(z_n) → 0`: same argument; (iii) CV-1, `U = O_P(ρ)`: `{Kρ < U}` differs only inside `{z_n ∉ Ω}`,
  absorbed by `n₀`; (iv) every conclusion is about `D, D_r, ν, W_r, MPM̂, HPM̂` or lists, none involves `ρ, o₀`.
  Hence each large-sample claim is exactly the paper's. No switch to `ℝ≥0∞` is needed. In the large-sample mains the
  run quantities at `z_n ∉ Ω` are those computed by the definitions (not the paper's conventions `e ≡ 1, ν ≡ 1, U ≡ 0`),
  which is immaterial for the same reason.
- **D-T5-6 (hypotheses on the launch event only).** `Π(z_n ∣ D_n) → 1`, `o₀(z_n) → 0`, `(B_n+5)ρ_{z_n} = o_P(1)`
  and P4 are required on `𝓛_n` only (`LaunchConc`, `LaunchNull`, `∀ ω ∈ launch, B ≤ 16`): weaker hypotheses,
  stronger theorem.
- **D-T5-7 (`C_E`, `n_E` are Theorem 2's).** In `thm_bridge_S0` the constants are chosen by `∃ CE nE` **before** the
  truth, the law, `n_β` and the experiment, and the first conjunct restates Theorem 2(b)'s expectation bound
  (`thm_th_select` item 4) with them, so they are constants of Theorem 2(b) in the sense of l.603–605. The
  experiment is quantified inside, `Ω' : ℕ → Type u` (`universe u`).
- **D-T5-8 ((R-C) on the whole space; ACCEPTED by HQ 2026-12-09).** `RunLaw` asks each stream to be i.i.d. `U[0,1)` and
  independent of `(Dat, Cal, Deliv)` under `Ps` on the whole space, while `A7` (R-C) reads I2/I4 at each **valid**
  data set (and Lemma `A7:lemM`: "work on valid data, or equivalently restrict its law to that measurable set"). The
  Lean hypothesis is therefore stronger off valid data (a model of the experiment whose streams misbehave only on
  invalid data is not covered directly). Proposed alternative (stronger theorem, more proof work): state (R-C) as
  `Ps({X ∈ B} ∩ {valid} ∩ {U^r ∈ A}) = λ(A) Ps({X ∈ B} ∩ {valid})` with `λ` the uniform product law. Current choice
  follows the lead's design spec.
  *Lead note (recommendation: accept as an encoding).* Every probability of Thm 5 that involves the run is
  intersected with `𝓛_n ⊆ {valid data}`, and no statement reads a stream off `𝓛_n`. An experiment that satisfies
  (R-C) only on valid data can be replaced, without changing the joint law of anything on `𝓛_n`, by one that
  satisfies `RunLaw` (re-draw each island stream independently on invalid data, on an enlarged space). So the Lean
  hypothesis loses no case of the paper; it only fixes a convention off the launch event.
- **D-T5-9 (island-indexed limits).** "For each island, `P*(D_r > θ, W_r ≥ a) → 0`" with `R_n` possibly growing is
  stated for every sequence of island indices `rs n : Fin (R n)` (equivalent to the uniform-over-islands statement;
  stronger than a fixed island when `R` is fixed). Same for `|W_r − 1|` (TL-5).
- **D-T5-10 (tolerances).** Finite-`n` bounds (C1(b) in `thm_bridge_S0`) hold for every `t ≥ 0` at each `n`
  (equivalent to "every sequence `t_n ≥ 0`"); `o(1)` statements (C2(ii), `rem_search`) quantify over sequences
  `t : ℕ → ℝ`, `t n ≥ 0`.
- **D-T5-11 (C2(i) display under the data law).** The first display of C2(i) is an event of the data alone; it is
  stated under `P n` with no launch event (`04` l.574–575: the intersection only makes it smaller), so it is stronger.
  The list consequences quantify over **any** experiment with data law `P n` (`Measurable Dat`, `Ps.map Dat = P n`)
  and any `CH ⊆ Ω` on `𝓛_n`; no sampler condition is assumed (`04` l.613: "C2(i) uses none of the sampler
  conditions"). "For `u < s₀`" is stated as `LaunchNull (16 < s₀ ∧ (H) passes somewhere)` (covers `s₀` varying with
  `n`). Likewise `thm_bridge_S0`, `thm_bridge_C2i_search`, `thm_bridge_C2ii`, `rem_search` assume only the data
  marginal, not the full `RunLaw` (they use no stream law).
- **D-T5-12 (guarded delivery, generic form).** S6 is `RunGuardedSpec` (on `𝓛_n ∩ Cev`, delivered = uninterrupted
  outputs; `Cev` need not be measurable). "Every error event of the uninterrupted run that appears in this theorem,
  in Cor. 4 or in the Remark" is formalised as **every** predicate `Φ ω o` of the outcome and an output record (so
  events that also involve data, calibration, targets, `ν` or any other quantity of the uninterrupted run are
  covered), for the released outputs and for augmented outputs `aug (Dat ω) o` (AM: deterministic function of the
  data and the run's outputs). The `O_P`-tail / `→ 0` consequences follow by monotonicity; the explicit `C_n` forms of
  Cor. 4 are in `cor_visit`.
- **D-T5-13 ((V½), (V0) for arbitrary `C_n`).** The implications of Cor. 4 hold for every sequence of events `C n`
  (the proof is an inclusion of events), which covers both the completion events and the whole experiment; the
  delivered-output version is stated separately under `RunGuardedSpec`.
- **D-T5-14 (rem:search, P2 clause).** Stated deterministically at one valid data set: `S ⊆ C_b` and `2|S| ≤ n` ⇒
  `S ∈ Sc` (the paper's "`n ≥ 2s` under A2" gives `2s₀ ≤ n`), and `|S| = 1`, `n ≥ 2` ⇒ `S ∈ Sc`. Under D-T5-1 every
  column is retained on `𝓛_n`, so for `s₀ = 1` the paper's event "the true column is retained" is the whole launch
  event and (SP) holds surely on `𝓛_n` for `n ≥ 2` (the paper's `4/n` bound for non-retention is not needed). The
  "largest block size 16" remark is commentary about the implementation's partition (not formalised).
- **D-T5-15 (C1(a) at `Ĥ = z`).** "On `{Ĥ = z}`, (AG-M) gives …" is stated with `Ĥ` replaced by `z` in the check
  predicates (`passAGM … z`, `passAGP … z t`, `passEV … z t`), which is the same statement.
- **D-T5-16 (joint-experiment encoding, (R-B)).** Blocks, graph and `B` are a function `ssOf` of the data with
  measurable fibres (`SamplerSettings p` is countable); the calibration outcome `c ∈ 𝔆 ∪ {∂}` is the pair
  `(Cal, Deliv)`; the branch decision is a measurable set of data sets; a target is a measurable `zOf : Data → Calib →
  Finset`. "Fixed before the final streams" is encoded by `zOf` depending on `(Dat, Cal)` only.
- **D-T5-17 (quantifiers "every grid and every `N`", "all `N,R,T,L`", "every calibration").** Encoded by arbitrary
  `c : Calib` (fixed data) or arbitrary `Cal` (joint law, delivered on `𝓛_n`), any `R ≥ 1` (`R n` any sequence), any
  `B` (any `ss` / `ssOf`).

### 1.4 Proof-prose notes (statement unaffected)

- **PD-T5-1 (`A7` l.166–171, target outside `Ω`).** The proof's convention `e ≡ 1, ν ≡ 1, U ≡ 0` for `z ∉ Ω` is not a
  definition in Lean; the Lean quantities are the formulas. Large-sample proofs should first restrict to
  `{z_n ∈ Ω} ⊇ {δ_{z_n} ≤ ½} ∩ 𝓛_n` (see D-T5-5).
- **PD-T5-2 (`A7` l.53–55, Lemma `A7:lemM`).** The lemma needs measurability of `g(d, c, y)` jointly in data,
  calibration and one stream, including `ssOf` and the target: `RunLaw.meas_ss` and `TargetMeasurable` are there for
  this; the measurability induction is Thm 4's Lemma 12 on each fibre (`A7` l.96–118).
- **PD-T5-3 (C2(i′) proof, `A7` l.645–648).** "When `|S̃| = K` no `S̃ ∪ {j}` is in `Ω`" uses `Ω = {|S| ≤ K}`; with
  D-T5-1 every column is retained, so for `|S̃| < K` every `S̃ ∪ {j}` is in `Ω`. No change.
- **PD-T5-4 (`A7` l.476–481, (C.2)).** `log 2 + ½ log(1 + 1/n) ≤ 1` holds for `n ≥ 2` (it fails at `n = 1`); the paper
  states (C.2) for valid data (`n ≥ 3`), and `S ∪ {j} ∈ Ω` already forces `n ≥ 2`. Lean: `T5.priceIns_le_ell` for `n ≥ 2`.
- **PD-T5-5 (`A7:design`, Steps 2–3).** Lean follows the current text (A4 for single predictors only) but derives the
  sub-exponential step for the products `ζ_jζ_k − ρ_jk` from the library's MGF lemmas (`T5.DesignAux.subg_prod_mean_tail`)
  instead of citing Vershynin 2.5.2, 2.7.7, 2.8.3: same lemma, same role, explicit constants (`C_D = 528`, thresholds
  `t_n = 61 L² r_n`, `x_n = 2|L| r_n`); the failure bound `4/n` and the row-sum floor `(s+w)ε_n` are the paper's. Step 5
  uses (E3) in quadratic-form form. `|L| ≥ 1` is derived from the unit variance.
- **PD-T5-6 ((C.1), fit step) — superseded by paper B r2 (merged `aad950c7`): the paper's (C.1) now uses the same rank-one update; no deviation.** Historical text: `Q_{S⁺} = Q_S − Δ_j` is proved by the rank-one (Sherman–Morrison) update of
  `B_S = ((n+1)X_SX_Sᵀ + I)⁻¹` instead of the augmented least-squares projection (E4), which the paper no longer has: same identity, same role.

### 1.5 Non-claims and deferred items (explicitly absent)

- **Declared restriction (D-T5-1, HQ ruling 2026-12-09):** the formal claim covers only data sets with no constant raw
  column (the launch event requires Thm 4's `ValidData`). At `S₀`, under A3–A4, the excluded mass is at most `4/n`
  (`A7:design`(i); Lean `T5.design_fixed_windows` with `designEvent_retained`), which is `o(r_n)`. The same line goes
  into the manuscript's Lean-correspondence note.
- **Onset indices `n_D`, `n_C` (F8; documented difference, HQ ruling 2026-12-09):** the paper records what the onsets
  depend on: `n_D` on `(A, L)` and the A4 onset `n_1`; `n_C` on `(s, u, A, L, φ, κ̄, C_β)`, `n_1` and `n_β` (`A7`
  l.380–381, l.598–602). Lean states them existentially per truth sequence: `∃ nD` in `thm_bridge_retained` after
  `tr` and `P` are fixed, and `Tendsto`/`Eventually` in C2(i). So the index is deterministic (chosen before the data
  and before `S`), but Lean makes no claim that it is the same for all truth sequences with the same constants.
- Nothing conditional on completion; no bound on `P*(C_n)` or `P*(𝓛_n)` (`04` l.576, l.741–743).
- "Nothing is said about the accuracy of the evidence" (`04` l.655): no evidence claim beyond T(1)/T(2).
- The release-check sentence of C2(ii) (`04` l.716–717, `03` l.372–375): not formalised (a statement about software
  conformity).
- In-words paragraphs (`04` l.746–762, l.783–787, l.806–813 "In words", "Mechanism and scope"), the Cor. 1 /
  App. `rem-cor2g` pointers (l.663–666), and "consistency … needs `t_n → 0`" (l.695–696): commentary.
- `A7` Proposition `A7:propX`, the constants comparison §`A7:s-const`, the paragraph "Sufficient conditions for (V0)"
  (`A7` l.700–711) and the three consequences of C2(ii) (`A7` l.664–668): not part of the statement; not formalised.
- `rem:search`: the remark that `MPM^list = S₀` is the best-model statement relabelled, and "for `s₀ ≥ 2` no probability
  is claimed": commentary.

## 3. Non-vacuity witnesses (sketch, concrete)

**Proved in Lean on 2026-12-23:** the output conditions, in `SmcBvs/Thm5/NonVacuityOutput.lean` (O2 of `REVISION_2026-12.md`).
`thm5_outputs_nonvacuous`: the assumptions on the data, `RunLaw`, S5, S6, P1 to P5, (AM) for the augmented method of C2(ii), and
`LaunchConc` at `S₀` hold together. Differences from the sketch below: `Sc` is not defined as all of `Ω`, but as the models that
the run draws or occupies and the block submodels (`runModels`), and for C2(ii) also the subsets of the candidates that pass (H);
the local-search endpoints are not empty; `C_n` is the whole experiment; and any `R_n ≥ 1`, calibrations and settings with
`B_n ≤ 16` are allowed. `thm_bridge_T_large`, `cor_visit`, `C2ii`, `C2i_search`, `rem_search` and `guarded` are applied to it;
`S0` is used inside `launchConc_W`, `C2i` through `C2i_search`; `retained` has its hypotheses shown (`hyps_retained`) but is not
applied. `one_block_closed` has no free parameter.
Limits: (1) the antecedents of T(2), (V½) and (V0) are shown only for one block (`J = 1`), where `π₀ = π` and `W_r = 1`;
(2) in the example for C2(ii) (H) passes with probability tending to one, but `p = 2`, so the enlargement of `Sc` adds no model,
and `CH = {HPM̂}` leaves out the end points of the local searches;
(3) `B_n > 16` is not covered. The list below is the CP1 record.

Fixed data (as CP1_thm4 §3): `n = 3`, `p = 1`, `D` with `x = (0,1,2)`, `y = (0,1,0)` (`ValidData`, `K = 1`,
`Ω = {∅, {0}}`); `ss`: `J = 1`, `blockOf = 0`, `nbr = ∅`, `B = 0`; grid `T = 1`, `ξ = (0,1)`, `N = 1`, `L = 0`;
`R = 1`; `Ω' = ℕ → ℝ`, `P = Measure.infinitePi (fun _ => volume.restrict (Ico 0 1))`, `U ω 0 = ω`.
- **T1–T3**: `z = ∅ ∈ Ω` (or `{0}`). **T4**: `z = hpmPost D` when `π(z) > ½` (with `p = 1`, `|Ω| = 2`, one of the two
  models has `π > ½` unless they tie at `½`; the implication is then non-vacuous). **T5**: `T = Ω`, `z ∈ Ω`; `Sc = Ω`,
  `T = Ω` is a top store (`|Ω| = 2 ≤ 41`). **C1(a)**: `z = ∅`, any `t ≥ 0`. **rem_search_P2**: `Sc = Ω`
  (`BlocksScored` holds: every `V ⊆ C_1 = {0}` is in `Ω`).
- **Joint experiment, one `n`**: `Ω' = Data 3 1 × (ℕ → ℝ)`, `Ps = Dirac D ⊗ λ` (or any data law), `Dat = fst`,
  `U ω 0 = snd ω`, constant `ssOf`, `Cal`, `Deliv = true`, `branch = univ` (`RunLaw`: product law gives `iid` and
  `indep`); `out ω`: `Sc = Ω` (all subsets of `Fin 1` lie in `Ω`, so S5, P2, P3 hold), `hpm = hpmPost D`,
  `Tlist = Ω` (P1), `CH = {hpm}`, `Zr`, `pipr` from `islandRun` (`RunOutSpec`); `Cev = univ`, `outG = out`
  (`RunGuardedSpec`). **thm_bridge_guarded**: this setup.
- **Sequences at `S₀` (`thm_bridge_S0`, `thm_bridge_T_large` at `zOf n = S₀`, `cor_visit`, `rem_search`,
  `thm_bridge_C2i`, `C2i_search`, `C2ii`)**: the truth `nvTruthB` of `ThmD/NonVacuity.lean` (`p = 2`,
  `Pₓ = N(0, I₂)`, `β* = (√κ̄, 0)`, `σ* = 1`, so `s₀ = 1`, `Corr = I`, A1–A6 hold) satisfies `SelAssumptions` and
  `WindowFloor tr φ w` for every window (`λ_min(I) = 1 ≥ φ²`); A7′(b) holds from some `n_β` for every `C_β` (fixed
  `b_1 = √κ̄ > 0`, `t_{n,p} → 0`). Experiments: `Ω' n = Data n 2 × (Fin 1 → ℕ → ℝ)`, `Ps n = P n ⊗ λ^{⊗1}`,
  `Dat = fst` (law `P n`), `R n = 1`, constant settings with `B = 0` (P4), constant calibration, `Deliv = true`,
  `branch = univ`; `out n ω`: `Sc = Ω(D)`, `hpm` = `≻`-largest of `Ω(D)`, `Tlist` = top `min{|Ω|, 81}` models,
  `CH = {hpm}` (S5, P1, P2, P3 hold since `Sc = Ω`; AM's closure holds since `Sc = Ω` is downward closed; (SP) holds
  since `S₀ ∈ Ω(D)` on `𝓛_n`); `LS n ω = ∅` (P5). `LaunchConc` at `S₀` is the first conclusion of `thm_bridge_S0`
  (Thm 2(b)). For `cor_visit`'s (V½)/(V0) implications, `C n = ∅` makes the antecedents true.
  (The C2 mains additionally need `C_β > C_cert/φ` and `C_β > max{C_sel, C_cert/φ}`: any large `C_β`.)

## 4. Build record

- 2026-12-09 18:31–18:33 CT, **frozen headers, NOTS `check.sh --allow-sorry`: PASS** (warm job `3167772`, request
  `lead-005`, commit `4eb51d473`): `Build completed successfully (9090 jobs)`; `sorry` total 26 (17 Thm 5 mains + 9
  inherited Thm 4 mains), `admit` 0, `native_decide` 0, `axiom` keyword 0; axiom audit read for all 44 MAINS;
  `CHECK PASSED (checkpoint mode)`. Cold staged job for the same commit: `3168548 smclean-thm5-chk` (label
  `cp1frozen`): **PASS** (`SUMMARY cp1frozen 4eb51d473… mode=checkpoint check=PASS`, log
  `/scratch/fb31/smc_lean/logs/thm5-cp1frozen-3168548.out`).
- Cold staged job `3168274` (label `cp1`, commit `3f4cde391`, the statements as first submitted): **PASS**
  (`SUMMARY cp1 3f4cde391… mode=checkpoint check=PASS`, log `/scratch/fb31/smc_lean/logs/thm5-cp1-3168274.out`).
- 2026-12-09 18:14–18:20 CT, **NOTS `check.sh --allow-sorry`: PASS** (warm job `3167772 smclean-thm5-iter`, request
  `lead-003`, commit `3f4cde391` = statement files of `08f3af121`/`7348a66f9` wired into `SmcBvs.lean` and `check.sh`
  MAINS): `Build completed successfully (9086 jobs)`; source audit `sorry` total 24 (15 = the Thm 5 mains in
  `Thm5/Proof.lean`, 9 = Thm 4's own mains in `Thm4/Proof.lean`, work in progress on `lean/thm4`), `admit` 0,
  `native_decide` 0, `axiom` keyword 0; axiom audit read for all 42 MAINS: the 18 verified mains of main
  `[propext, Classical.choice, Quot.sound]`, the 9 `thm_smc_*` and the 15 Thm 5 mains additionally `sorryAx`
  (reported, checkpoint mode); `CHECK PASSED (checkpoint mode: sorries reported above)`. Log on the desktop relay:
  `Lean/.lake/thm5q/out/lead-003.log`; on NOTS `/scratch/fb31/smc_lean/thm5_iter/out/lead-003.log`.
- Cold staged CP1 evidence job: `3168274 smclean-thm5-chk` (`thm5_stage_job.sh 3f4cde391 cp1 checkpoint`), log
  `/scratch/fb31/smc_lean/logs/thm5-cp1-3168274.out`; result appended when it ends.
- 2026-12-09, **warm NOTS relay build** (lead's `thm5q` relay, request `stmt-001`, overlay
  `SmcBvs/Thm5/Statement.lean`, `SmcBvs/Thm5/Proof.lean` on remote HEAD `34d9661a5`, target `SmcBvs.Thm5.Proof`,
  real imports, no concatenation), files as in commit `08f3af121`; rc `0`. Last log lines:
  ```
  ✔ [8957/8958] Built SmcBvs.Thm5.Statement (3.4s)
  ⚠ [8958/8958] Built SmcBvs.Thm5.Proof (3.7s)
  warning: SmcBvs/Thm5/Proof.lean:33:8: declaration uses `sorry`   … (15 such warnings: l.33, 67, 79, 94, 104, 125,
           164, 212, 226, 244, 263, 293, 311, 349, 380; no other Thm5 warning)
  Build completed successfully (8958 jobs).
  build exit 0 in 10 s
  ```
  `Statement.lean`: 0 errors, 0 warnings, 0 `sorry` (the word occurs only in its module docstring).
- Earlier desktop single-file checks of a concatenation (`desktop_build.sh lean SmcBvs/Thm5/_check_cp1.lean`,
  17:33 and a bare-import control at 17:46) timed out at 600 s / 900 s with no output (desktop CPU saturated, Idle
  priority); no result. Not a NOTS `check.sh` pass; the cold `check.sh --allow-sorry` job is the lead's.

## 5. Revision R1 (after HQ's first ruling and the independent fidelity read), commit `162bbadb3`

Statement changes (all three make a hypothesis weaker or a conclusion more general; no claim is weakened):
1. **`thm_bridge_T_large` (HQ required change).** The global hypothesis `hP1 : ∀ n, StoreSpec …` is dropped; the
   list-error conjunct (TL-1, second part) now reads `(∀ n, StoreSpec (E n) (out n)) → ∀ n, ∀ ω ∈ launch, z_n ∈ Tlist
   → …`. P1 is used only for T(5) (and in `rem_search`), as in Table `tab:bridge-rows`. P4 (`hmove`) stays global.
2. **`OccupiedScored` (P3), fidelity finding B1.** The conclusion is guarded by `∈ Omega (Dat ω)`: every model **of `Ω`**
   occupied in the terminal rounds is scored. Reason: on the null set of streams with an entry outside `[0,1)` the
   deterministic machine can select a zero-probability outcome and leave `Ω` (D-T4-8), while S5 forces `Sc ⊆ Ω`; the
   unguarded form was unsatisfiable on the natural experiment whenever `⌊n/2⌋ < p`, i.e. an undeclared extra
   hypothesis. The guarded form is implied by the paper's P3 and suffices for the proof (`z_n ∉ Ω` lies in
   `{δ_{z_n} > ½}`). With it the §3 witness for `cor_visit` works as written.
3. **`RunGuardedSpec`, `thm_bridge_guarded`, fidelity finding B3.** The delivered/uninterrupted outputs have an
   arbitrary type `α` (and the post-processing `aug : Data → α → β`), so events read on search endpoints (C2(i′)),
   lists or checks are covered, not only events read on a `RunOut` record. `cor_visit` uses it at `α = RunOut`.

Notes added:
- **D-T5-8 (accepted).** The coupling off valid data needs the valid-data set to be measurable: it is
  (`T5.measurableSet_validData`, `Thm5/Measurable.lean`, proved; finitely many coordinate conditions).
- **PD-T5-7 (paper side, `04` l.815–816; fidelity finding B5).** "On the event that `S₀` lies inside one block, `S₀ ∈
  Sc`" needs `|S₀| ≤ K` (P2 scores block submodels of size at most `K`); the proof has it ("`s₀ ≤ s ≤ ⌊n/2⌋` for
  `n ≥ 2s`"). Lean states `2|S| ≤ n` explicitly (`rem_search_P2`, D-T5-14). Reported to Theory Pod 6.
- Fidelity finding B4 (P1 global in `thm_bridge_T_large`) is item 1. Finding B2 is D-T5-1 (ruled).
- Independent fidelity read, summary: verdict per main FAITHFUL (with the declared deviations) for 14 mains,
  PROBLEM for `cor_visit` (B1, fixed above); declared deviations D-T5-2…17 AGREE, D-T5-1 "a real restriction, accept
  only as declared" (ruled by HQ), D-T5-8 AGREE with the coupling argument written out; junk-value traps (real
  division by zero, `⨆` over `Fin p`, `ofReal`), round indexing of `islandTerms`/`visitRec`/`eRec`, quantifier order
  and inequality directions checked clean; non-vacuity witnesses work (T4 witness: `π(∅) > ½` strictly).

## 6. Revision R2 (HQ freeze changes), commit `4eb51d473`

1. HQ change 1 (`hP1` local to the list conjunct of `thm_bridge_T_large`): done in R1.
2. HQ change 2: the docstring of `RunSetup.launch` states that `ValidData` means every column non-constant, so data
   sets with a constant raw column are outside every joint claim.
3. HQ change 3: new main **`thm_bridge_retained`** (after `thm_bridge_C2i`): under A1, A3, A4 there is `n_D` such
   that for `n ≥ n_D`, `P n {D | ∃ j, IsConstVec (xcol D j)} ≤ 4/n` (Lemma `A7:design`(i); proved from
   `T5.Design`). It quantifies D-T5-1 inside Lean: for `n ≥ n_D` the data sets excluded from the launch event by
   `ValidData` have probability at most `4/n` (`= o(r_n)`). D-T5-1 above is to be read with this qualifier
   (`n ≥ n_D`, A1, A3, A4); for a general target or a law without A3–A4 the excluded mass is not controlled.
4. HQ change 4 (addendum): new main **`rem_search_SP`**: P2 on `𝓛_n` (`BlocksScored`) and `s₀ = 1` give
   `LaunchNull Ps E (S₀ ∉ Sc)`, the signed "(SP) holds" in joint form.
`check.sh` MAINS now lists 17 Thm 5 mains (44 in total on this branch).

## 7. Proof-stage notes (statement unaffected; `lean/thm5 @ a62adb884`, 0 sorry)

- **PD-T5-8 (`A7` l.710–712, `U = O_P(ρ_{z_n})` in Cor. 4).** The conditional Markov step is proved with a
  data-dependent threshold `K·max(ρ,0) + c`, `c ↓ 0` (continuity from below of the outer measure), which also covers
  `ρ = 0`; same lemma (`A7:lemM`(a) + Markov), same role (`T5.LargeSample`).
- **PD-T5-9 ((C.10)) — after paper B5 no deviation beyond packaging.** The paper's (C.10) only fixes the index `n_C` from
  which the deterministic inequalities that (C.4)–(C.9) use "for `n ≥ n_C`" hold. Lean collects them in `T5.Imp.Tests`:
  `ℓ_n`, `ε_n`, `τ_n` are already deterministic sequences in Lean, so the inequalities are stated on them directly; the
  chain of gain-factor inequalities of (C.8) is merged into one test `t5`; (C.9) compares squares. The onset `n_C` is
  "all of `Tests` holds eventually" (`T5.Imp.tests_eventually`, an `Eventually`, no least index). Historical (pre-B5): the
  entry compared with majorants `E_n^*`, `a_n^*`, `b_n^*` and a three-item (C.10); these are no longer in the paper.
- **PD-T5-10 ((C.4)(c), (C.6), (C.7a)).** (c) uses the library tail bound at `t = log n` (same event, same
  `2/log² n`); (C.6) bounds `R_S` through the smoother sandwich; (C.7a) is the paper's own ℓ₁ chain (the paper was
  aligned); `λ` is the lower bound `φ² − (s+u)ε`.
- **PD-T5-11 (T(3) claim, `A7` l.273–286).** The first-visit split is a two-level finite recursion (steps inside a
  round, then rounds); the order is fixed only for the round that contains the first visit, later rounds use the
  order-averaged `π`-invariant kernel. Same decomposition, same constant `(B+5)ρ_z`.
- **PD-T5-12 (`A7:lemM`).** The lemma is stated for `g ≥ 0`, as in the paper; the fixed-data bounds
  are applied on the joint space at frozen `(D, ss, c, z)`; targets outside `Ω` are charged to `{δ > ½}` (PD-T5-1).
- Reuse of Thm 4: `Structure.islandFlowRun` (the concrete run as an abstract particle system), `Wave4.kernelStepHyp`,
  `Wave4.drawBackwardHyp`, `Invariance`, `ReversibilityCore`, `AbstractFeynmanKac`; of Thm 2: `thm_th_select`
  (expectation bound and `O_P` tail). No verified main and no Thm 4 file was modified.
