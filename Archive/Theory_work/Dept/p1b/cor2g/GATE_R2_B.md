# GATE R2-B: Corollary 2G, paper ↔ Lean correspondence check

Independent gate reviewer (non-author, Fable 5.2), 2026-12-09. Read-only review; this file is the only output.
No Lean build was run (per the brief). Compile and axiom status are taken from the Lean pod's record, not re-run.

**Verdict: CORRESPONDS-WITH-NOTES.** 0 blocking findings, 6 non-blocking notes.

## 0. Objects compared

| Object | Revision |
|---|---|
| Paper | `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex` (706 lines), `A4_cor2g_part2.tex` (427 lines) at HEAD `54d9797c5` of `theory/p1b-cor2g-r2`; `git diff 7e1dbf97 HEAD` on both files is empty |
| Lean | `origin/lean/p1b-cor2g` tip `43efa33c6` ("FINAL gate PASS"). The tag `lean-cor2g-short` does **not** exist on origin, so the branch tip was used |
| Gated Lean tree | `89e152702` (Lean pod's cold FINAL job `3168302`). `git diff 89e152702 43efa33c6` touches only `Lean/tasks/P1B_COR2G/**` (3 files); `Lean/SmcBvs` is identical |
| Lock reference | tag `lean-cor2g-original` (tag object `5fcdf3d9`, commit `b15a0370`) |

Line numbers below are in the Lean files at `43efa33c6`, under `Lean/SmcBvs/Cor2G/`.

## 1. Statement lock: PASS

| Check | Result |
|---|---|
| `Statement.lean` vs tag | identical, blob `ec25595fce70…` on both sides (empty diff) |
| `Proof.lean` vs tag | identical, blob `4e0aec1b620f…` on both sides (as the note §9 and `HANDOFF.md` §2 require) |
| `CapPosterior`, `DetFacts`, `GenericProb`, `RefAndTransfer` vs tag | empty diff |
| Public endpoints called by `Proof.lean` 51, 101 | signatures of `cor2g_part1_dist_uncond` (`Part1/PostResid.lean:1282`) and `cor2g_part1_select_uncond` (`Part1/SelResid.lean:90`) are textually identical to the tag (29 and 46 lines, `diff` empty) |
| Diff vs tag inside `Cor2G/` | only `Part1/**` (14 files, +6,867 / −9,767) |
| Same three objects vs `origin/main` (`70c94d05`) | `Statement.lean`, `Proof.lean`, `Part2/**` empty diff |

Closure caveat raised by the Lean pod (4 closure modules differ from the tag as files: `Design.B2`,
`Probability.Gaussian`, `ThmD.Companion`, `ThmS.Statement`). I diffed the four files against the tag:
`ThmD/Companion.lean` and `ThmS/Statement.lean` change one docstring line each; `Design/B2.lean` adds `log_ge_one`,
splits `gram_floor` into `gram_floor_one` + wrapper and removes `corrMat_eq_submatrix`; `Probability/Gaussian.lean`
removes unused lemmas. No definition that the eight Cor 2G statements unfold to (`Cq`, `Csel`, `Cstar`, `c0sel`,
`j0sel`, `Jsel`, `BetaMinAt`, `SmallSetFloor`, `IsHPM`, `mpm`, `pip`, `postModel`, `rN`, `tNp`, `nWindow`,
`NoNearCollinearityAt`, `SubGaussianAt`, `stdGaussPi`) is in a changed hunk. Source-level check only.

## 2. Part I: paper step → Lean declaration

"Same" = same claim, constants and ranges. "Stronger" = Lean proves more than the paper states.

### 2.1 Tools (§1)

| Paper step | Lean declaration (file:line) | Match |
|---|---|---|
| (1.1) `A4:eqOrth`, orthogonal change of whitening | `scoreSum_orth_eq` `Part1/Tools.lean:2694`; `scoreSum_sq_eq_add_cond` `:2732`; `scoreSum_union_sq_eq` `:2747`; `scoreSum_cond_sq_le_union` `:2757`. Concrete: `WTF_union_eq_add_WJF` `Part1/RowInst.lean:558`, `WJF_le_WTF_union` `:563` | Same (every data set, empty `A` included) |
| Lemma E3 (probability, (i), (ii), consequences (WF), (DG), (E), (C)) | `lemE3_prob` `Tools.lean:779`, `lemE3_i` `:319`, `lemE3_ii` `:572`, `lemE3_ii_consequences` `:584`; `mkRow_E0` `RowInst.lean:683` | Same (unchanged from the frozen tree) |
| Lemma SC(a), cumulant | `lemSC_cumulant` `Tools.lean:1292` | Stronger: needs only `0 ≤ ϰ` |
| Lemma SC(b), net tail: `P{‖W‖² > 8ϰx} ≤ 5^d exp(−x + 9b³x^{3/2}/√n)`, `x > 0`, `√(2x) ≤ √n/(4b)` | `lemSC_net_tail` `Tools.lean:1748`; instance `SCnetT_of` `RowInst.lean:568`; input field `SCnetT` `Part1/Core.lean:178` | Same constants (8, 5^d, 9) and range; `1 ≤ ϰ`, `1 ≤ d` |
| Lemma SC(c), critical moment: `E[e^{‖W‖²/(2ϰ)} 1{‖W‖ ≤ R}] ≤ 2 e^{24b³R³/√n}(4eR²/d)^{d/2}`, `R² ≥ 4d`, `16bR ≤ √n` | `lemSC_crit_mgf` `Tools.lean:1641`; instance `SCcritJ_of` `RowInst.lean:580` (block `u_{S₀∪J∣S₀}`, dimension `|J|`, in `S₀ ∪ J`); input field `SCcritJ` `Core.lean:182` | Same statement and constants (2, 24, 4e). Different proof: note N1 |
| Lemma PR, both displays | `lemPR` `Tools.lean:2572`, `lemPR_full` `:2493`; `PRJ_of` `RowInst.lean:670`, `PRT_of` `:661`; fields `DesFacts.PRT/PRJ` `Core.lean:156–160` | Same (`1+5δ`, `3δ`, `2δ`, `δ`) |

### 2.2 Constants, sequences, thresholds (§2.1, §2.2, §3.1)

| Paper item | Lean declaration | Match |
|---|---|---|
| `M_E, M_C, B, g_0, c_D, ρ_w, C_j, C_N, C_d, C_P, C_x, Λ, C_Q, b̄, C_β′, C_v, C_X, C_⋆, C_5, M_{0⋆}, c_H, M_0` | `Part1/Defs.lean:23–55` | Same values |
| `C_W = 12[(s+1)(A+1)+1]`, `C_R = {C_W(c_w+s+1)}^{1/2}`, `C_𝔮 = (4eC_W)^{ϰ/2}/(2√c_D)`, `ρ_u = 2(1+1/g_0)(M_E+1)` | `p1_CW` `Defs.lean:76`, `p1_CR` `:79`, `p1_Cq` `:82`, `p1_rhou` `:86` | Same |
| `q`, `δ_n(q,t)`, `δ_n`, `𝖻 = 4LK` | `p1_q` `Defs.lean:60`, `deltaE3` `:63`, `p1_delta` `:68`, `bSC` `:73` | Same |
| `j_1, ϱ_n, ε_1, ε_2, ε_1^*, ε_2^*, ε_3, Δ_n, h_n, ς_n, 𝔮_n` | `Part1/Base.lean:91–115` (`j1, rho, eps1, eps2, eps1Star, eps2Star, eps3Star, Del, hn, sig, qSup`) | Same formulas (`N = n − 1`) |
| `n_I`, conditions (a)–(e) | `CondI` `Base.lean:122–141`; `exists_nI` `Part1/Thresholds.lean:972, 1085`; consequence in (c), `16 b C_R log n ≤ √n`: `radius_16b` `Thresholds.lean:1107`, `radius_4b` `:1132` | Same, field by field |
| `j_*`, `C_*`, `c_0^ϰ`, `C_sel`, `c = C_β²/16` | `j0kappa` (Statement), `p1_CstarSel` `Defs.lean:90`, `p1_c0Sel` `:94`, `p1_CselKappa` `:97`, `cc` `Part1/Select.lean:24`; margins `four_vk_Cst_lt_cc` `Thresholds.lean:385`, `thirtytwo_margin_lt_cc` `:389` | Same |
| `n_II` (n ≥ n_I; `log n ≥ 9`; `ρ_u ≤ 48 log n`; `n/4 ≥ {s(A+1)+2} log n`; `2^{1.5s}C_𝔮^{j_*+1}(log n)^{ϰj_*/2}n^{−ϑ} ≤ 1` for each `1 ≤ s_0 ≤ s`) | `NII` `Select.lean:45–52`; `exists_nII` `:78` | Same five conditions |
| `K_{s_0,k}` | `Ksel` `Base.lean:199`; `sum_tail_le_Ksel` `:252` | Same |

### 2.3 Good event, Lemmas 2.1, 2.2 (§2.3)

| Paper step | Lean declaration | Match |
|---|---|---|
| `x_d = d{log(5p)+1}+t`; (D), (N1′), (S) one family; `ℰ_t` | `xd` `Core.lean:110`, `N1` `:129`, `ST` `:133`, `good` `:137` (level-specific `ℰ_3(q,t)` tolerance) | Same |
| Lemma 2.1: `P(ℰ_t^c) ≤ 7e^{−t}`, `1 ≤ t ≤ (log n)²` | `RowSetting.lem2_1` `Core.lean:549` | Same constant and range |
| Lemma 2.2 (E0): `p_ret = p`, `S_0 ∈ Ω^w`, (WF), (DG), (E), (C); `‖W_T‖² ≤ C_R²(log n)²` | `Lem22.E0_E3, E0_des, E0_S0, E0_W` `Core.lean:234–237`; `DesFacts` `:146–160`; `mkRow_E0` `RowInst.lean:683` | Same |
| (E1′) `29K²√(nt) ≤ Nε_1`, `ε̄² ≤ 2K²t/n` | `E1a, E1b, E1c` `Core.lean:239–241` | Same |
| (N2′), first link `‖P_Te‖² ≤ ‖W_T‖² + h_n` | `N2a` `Core.lean:243` | Same |
| (N2′), second link `… ≤ C_N(|T| log n + t)` | `N2b` `Core.lean:244`; composition `Lem22.N2` `:272` | Same |
| (2.3) `A4:eq2.3` | inside the proof of `lem2_2` (`Core.lean:769`); `hn_eq` `Thresholds.lean:594` | Proof-internal, not a separate declaration |
| (N3′) | `N3` `Core.lean:247` (input `P1CoreInputs.N3` `:201`) | Stronger: every `S`, no `|S ∪ S_0| ≤ q` restriction |
| (E2′) `½ ≤ s_y² ≤ 2(M_E+1)`, `0 < 2b ≤ b̄`, full range | `E2a, E2b, E2c` `Core.lean:249–251` | Same |
| (E3′) `Q_S ≥ N(1−ε_2) ≥ N/2`, `S ⊇ S_0`, `|S| ≤ q` | `E3a, E3b` `Core.lean:253–255`; plus `E3c` `:256` (the bound `ν/(2b+Q_S) ≤ (1+ε_3)/2` used in Sup(a)) | Same |
| (E4′), `t` in (2.1) | `Lem22E4` `Core.lean:263`; `lem2_2_E4` `:1093` | Same |
| (E5′): `‖W_{J∣S_0}‖² ≤ 8ϰ x_{s_0+j}`, `χ²_J ≤ ‖W_{J∣S_0}‖² + h_n` | `E5` `Core.lean:259`; residual score `WJF` `RowInst.lean:92` | Same (`J` disjoint from `S_0`, `1 ≤ |J| ≤ m̄`, which is the paper's `min(m̄, p−s_0)`) |
| Lemma 2.2 as a whole | `RowSetting.lem2_2` `Core.lean:769` | Same range `1 ≤ t ≤ (log n)²` |

### 2.4 Superset lemma, sizes, far, good, Hellinger (§2.4–§2.8)

| Paper step | Lean declaration | Match |
|---|---|---|
| `j̄`, `Υ_k` (factor `2e^{ρ_w}`, cut `C_W j log n`) | `jbar` `Core.lean:117`, `Jbig` `:114`, `aSup` `:121`, `UpsK` `:124`; `UpsK_measurable` `:1161` | Same; defined for every data set, independent of `t` |
| Sup(a): `1 ≤ t ≤ (log n)²`, `t ≤ (k+1) log n`, on `ℰ_t`: `Σ_{j>k} Ξ_j ≤ Υ_k` | `lemSup_a` `Core.lean:1350` | Same hypotheses |
| Sup(b), first bound `16e^{ρ_w} Σ_{j>k}(j+1)^{s_0} 𝔮_n^j` | `lemSup_b` `Core.lean:1486` | Same |
| Sup(b), base: `𝔮_n^ϰ ≤ C_𝔮 r_{n,ϰ}`; `e^s 𝔮_n ≤ n^{−ϑ/(4ϰ)} ≤ ½` | `qSup_rpow_vk_le` `Thresholds.lean:1237`; `exp_s_mul_qSup_le` `:1266`; `exp_s_mul_qSup_le_half` `:1285`; `qSup_le_half` `:1293` | Same |
| Sup(b), `≤ 16e^{ρ_w}K_{s_0,k}𝔮_n^{k+1}` and `≤ 32e^{ρ_w}n^{−ϑ(k+1)/(4ϰ)}` | `lemSup_b'` `Core.lean:1570`; `lemSup_b''` `:1583` | Same |
| Sup(c): `P{Υ_k > Θ(C_𝔮 r_{n,ϰ})^{k+1}} ≤ 16e^{ρ_w}K_{s_0,k}Θ^{−2/3}`, `Θ ≥ 1` | `lemSup_c` `Core.lean:1631` | Same |
| (D11) | `RowSetting.D11` `Core.lean:755` (ratio form), `D11_mul` `:761` | Same |
| Sizes in `(d_t, m̄]`: `π^w(|S|>d_t) ≤ A_n Υ_{j_1}`, `A_n ≤ 2·4^{s_0}e^t` | `step4` `Part1/Dist.lean:459`; `An` `:423`; `An_le` `:565`; `lemSup_a` at `k = j_1` in `propXw` | Same |
| Markov at `1/ϰ`: `ℱ_2 = {A_nΥ_{j_1} ≤ e^{−t}}`, `P(ℱ_2^c) ≤ e^{−t}` | `F2` `Dist.lean:594`; `step5` `:599` | Same; `ℱ_2` is an event of the rows alone |
| §2.5 far models `π^w(Far) ≤ e^{−t}` | `far_core` `Dist.lean:696`; `far` `:799` | Same |
| §2.6 (D9) tails (i)–(iii), good models `≤ 3e^{−t}` | `gamma_upper` `Dist.lean:125`, `gamma_lower` `:166`, `chi_tail` `:203`; `good_slice` `:887` | Same |
| Prop. 2.7 `A4:propXw`: `5e^{−t}`, `10e^{−t}` (`7+1 ≤ 10`) | `BadX` `Dist.lean:1067`; `propXw` `:1073` | Same |
| §2.8 (D8), window inequality `d_H ≤ C_⋆√(t/n)` | `P1DistInputs.D8` `Dist.lean:372`; `window` `:1204` | Same |
| Proof of I(i): `n_0(M) = max{n_*, ⌈e^{M/C_⋆²}⌉, ⌈10^{1/(3c_H)}⌉}` | `cor2g_part1_dist_reduced` `Dist.lean:1239` (onset at `:1254`); `cor2g_part1_dist_impl_of_inst` `Part1/Bridge.lean:96`; `cor2g_part1_dist_uncond` `PostResid.lean:1282` | Same |

### 2.5 Selection (§3)

| Paper step | Lean declaration | Match |
|---|---|---|
| Lemma 3.1: `P(𝒢_n^c) ≤ 7/n`; consequences at `t = log n`; `J_n = S_0` under A7′(b) | `P1SelAt.Gn` `Select.lean:153` (`good (log n)`); first step of `bad_prob` `:623` (`lem2_1` at `log n`); `sum_BF_le` `:363` (Sup(a) for every `k`); `BetaMinAt` branch of `cor2g_part1_select_reduced` `:742–` | Same |
| Lemma U `A4:lemU`: `|S| ≤ m̄`, `J(S) ∩ J_n ≠ ∅`, `|J′(S)| ≤ j_*` ⇒ `ℓ(S)/ℓ(S′) ≤ n^{−2}` on `𝒢_n` | `lemU` `Select.lean:294` | Same hypotheses and bound |
| Lemma U, signal `Δ_S ≥ (n/2)(φ b_j)² ≥ 4c log n` (population floor, `ℰ_2(q)`) | field `signal` `Select.lean:141`; `signal_of` `Part1/SelInst.lean:361` (uses `floor_of` `:261` = A7′^ϰ(a) on `S_0 ∪ J′(S)`, and `EdesPlus`); `signal_le` `Select.lean:214` | Same |
| Lemma U, noise `N_S ≤ ‖P_De‖² ≤ 4ϰC_* log n ≤ c log n` | `NS_le_Pe_of` `SelInst.lean:432`; `noise_le` `Select.lean:166` | Same |
| Lemma U, fit with the weak floor `g_0` (`ρ_u`), `2b + Q_D ≤ 2N`, rate `{s_0(A+1)+2} log n` | `Q_ge_RS_of` `SelInst.lean:392`; `ridge_up_of` `:402`; `NII.lemU_rate_min_ge` `Select.lean:85`; `log_penalty` `:239`; `log_model_cost` `:255` | Same |
| Lemma 3.5, sum bound `2^{s_0}n^{−2}(1+Υ_0) + 2^{s_0}Z_n`, `Z_n = (2p)^{s_0}(n+1)^{s_0/2}Υ_{j_*}` | `Zn` `Select.lean:368`; `under_bound` `:371` | Stronger: any family inside `{|S| ≤ m̄}` (size-only), which contains the paper's `Ω^w` |
| Lemma 3.5, tail `P{Z_n > Θ r_{n,ϰ}} ≤ 16e^{ρ_w}K_{s_0,j_*}Θ^{−2/3}` | `large_increment_rate` `Select.lean:497`; `lem3_5_tail` `:553` | Same |
| §3.5: `Θ_ε` with `16e^{ρ_w}K_maxΘ_ε^{−2/3} ≤ ε/3`; `n_ε = max{n_II, n_c, ⌈21/ε⌉}`; `P(ℬ_ε) ≤ ε` | `KselMax` `Select.lean:568`; `ThetaEps` `:578`; `tail_le_third_ThetaEps` `:614`; `tailEv` `:619`; `bad_prob` `:623` (`21/ε ≤ n`) | Same |
| One common `K_ε = 2^s(1+Θ_εC_𝔮+Θ_ε) + Θ_εC_𝔮`, free of `c_w` | `Keps` `Select.lean:582` (arguments `ε, s, A, c_ψ, κ̄, ϰ`); `good_bound` `:652`; `super_bound` `:468`; bound before `c_w` in `cor2g_part1_select_impl_of_inst` `Bridge.lean:192` (`∃ Kε, ∀ cw`) | Same; one witness for (a) and (b) |
| (a), (b), PIP bound, HPM/MPM | `cor2g_part1_select_reduced` `Select.lean:682`; `cor2g_part1_pip_det` (CapPosterior, unchanged); `cor2g_part1_select_uncond` `SelResid.lean:90` | Same |
| Assembly: every abstract input is discharged | `coreInputs_mkRow` `RowInst.lean:761`; `selResid_at` `SelResid.lean:16`; `p1SelInstantiation_holds` `:78`; `inputs_mkRed` `Part1/DistInst.lean:102` | No residual hypothesis in the public endpoints |

Every Part I paper step listed in the brief has a Lean counterpart. No Lean counterpart has a weaker conclusion,
a larger constant or a narrower range than the paper's statement.

## 3. Part II: PASS

- `git diff lean-cor2g-original 43efa33c6 -- Lean/SmcBvs/Cor2G/Part2` is empty (tree hash `df04d43f…` on both
  sides). `RefAndTransfer.lean` is also unchanged.
- The six Part II mains (`Proof.lean:107, 132, 156, 182, 222, 260`) are existential in the transfer exponent
  (`∃ γ, 0 < γ ≤ 1`, depending only on the family parameters) and in `K_ε`, `n_ε`. No internal constant of the
  family proofs appears in a signed statement.
- `C_p^FJ`: the paper bounds the density of `(t,v)` by `4√2·e·M_3` through Bobkov–Chistyakov (2014) Cor. 2
  (`A4_cor2g_part2.tex` 247–253). Lean keeps the Fourier bound `I_FJ/(2π)²` (`Part2/FamilyFJ.lean:1562–1661`,
  `prop_family_fj_implies_K` `:1846`). The constant feeds only `C_K` in (K), which is existential in
  `TransferIneqK` (`Part2/Defs.lean:33`). `c_t^FJ = min{1/(2c_U²), 9/(8c_U⁴)}` is the same in both (`ctFJ`
  `FamilyFJ.lean:254`). Acceptable.
- (FG) Steps 2–5: the paper states the bounds with generic `C, c` in `(k, C_0, c_0, a_0)`; Lean fixes one instance
  (`lemLow` `Part2/FamilyFG.lean:380`, `comparison_A41` `:399`, `step5_clip` `:444`,
  `prop_family_fg_implies_K_of_steps` `:592`). Acceptable for the same reason.
- (FG-0), (FG-H) reductions use the paper's constants: `a_0 = (1+C_0²/4)^{−1/2}` (`fgA0`
  `Part2/FGReductions.lean:752`), bound `max{1, C_0/(2√π_min)}` (`fg0C0` `:879`), `c_0 = Var(W)/2` (`fg0c0` `:885`).
- Prop. Transfer: `transfer_part2_dist` `RefAndTransfer.lean:859` (`η < γ`, `c_H = η c_H^ref`),
  `transfer_part2_select` `:934` (`ε′ = (ε/2C_K)^{1/γ}`). Same as the paper's (i), (ii).

## 4. sorry / admit / axiom

`git grep` at `43efa33c6` over `Lean/SmcBvs/Cor2G` for `sorry`, `admit`, a line-initial `axiom`, `native_decide`,
`sorryAx`, `implemented_by`, `unsafe`, `opaque`, `partial`, `#exit`, `@[extern`: four hits, all inside docstrings
that say the file has none (`Part1/Tools.lean:16`, `Part2/FGKernelStep.lean:12`, `Part2/FGStepRep.lean:10`,
`Part2/FamilyFG.lean:10`). No use in code.

Not re-verified here: the build and the axiom audit. The Lean pod records cold job `3168302` on `89e152702`:
`guard=PASS check=PASS closure=PASS`, 9070 jobs, 0 errors, 18 mains on `[propext, Classical.choice, Quot.sound]`.

## 5. Findings

### BLOCKING
None.

### NON-BLOCKING
- **N1. SC(c) is proved by another route.** The paper proves SC(c) by a Gaussian shift, Tonelli and SC(a). Lean
  derives the same statement from the older subcritical moment `lemSC_trunc_mgf` (`Tools.lean:1467`, called at
  `:1675`; "Route B" of the Lean note §2.1). Statement and constants are identical, so the paper claim is
  covered. The paper's proof text of SC(c) is not what Lean checks line by line.
- **N2. Window onset constant.** The paper takes `n_c` at `c = c_w + s`. Lean's `exists_nA`
  (`RowInst.lean:698`) uses `c_w + s + 1`, as in the frozen tree. Only the onset changes; the Lean note §3
  already records it.
- **N3. HPM/MPM onset.** The paper asks for `K_ε r_{n,ϰ} < ½`; Lean takes the index where `K_ε r_{n,ϰ} ≤ ¼`
  (`Select.lean:750`). Onset only.
- **N4. Tag missing.** `lean-cor2g-short` is not on origin. If the merge procedure expects it, it should be
  placed on `89e152702` or `43efa33c6` (same Lean sources).
- **N5. Evidence file not in the tree.** `Lean/tasks/P1B_COR2G/STATUS.md` cites `evidence/FINAL_3168302.out` as in
  the repo. The tree at `43efa33c6` has only `CONSUMER_SCAN.txt`, `FINAL_3168302_cor2g_closure.txt` and
  `PRUNE_LIST.txt` there. The full job log is on NOTS only.
- **N6. Stale pointers in the pod's guides.** `STEP_MAP.md` and `HANDOFF.md` still name earlier heads
  (`a6019c13`, `4308c8df`, note v3.1/v4). `LEAN_SKETCH_PART1.md` v5 cites frozen-tree line spans and says `lemSC_tail`
  may stay; the Lean pod removed it as dead code (`2bb144ca8`). None of this affects the correspondence.

## 6. Limits of this check

Statements, hypotheses, constants and ranges were compared by reading; proofs were not re-derived and nothing was
compiled. "Same" in the tables is a claim about the declaration's statement at the cited line.
