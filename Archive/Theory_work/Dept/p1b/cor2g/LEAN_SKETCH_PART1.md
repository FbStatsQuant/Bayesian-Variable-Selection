# Corollary 2G, Part I: Lean delta and Lean sketch for commit 2 (R1–R3)

*Pointers updated for the r2 rebase (2026-12-09). The paper was rebased from `theory/p1b-cor2g` (base `aedc6e2a`, tip `7e1dbf97`) onto origin/main `70c94d056` as `theory/p1b-cor2g-r2`. SHA map old → new: `b38933d3` → `c8eb639f8`, `dec0a492` → `5aceba002`, `d4a8c039` → `3a5fefe6f`, `133f4bb1` → `facee96c7`, `877ee3ee` → `393c1c6bd`; pod record `54d9797c5`, gate record `bcbf13689`. This note (v5) was written against the text at commit 2; every lemma and proposition statement it uses is byte-identical in the final paper (commit 3 and its fix), and the .tex line numbers it cites, if any, are not maintained here (see `STEP_MAP.md` for current ones). All Lean spans below are in the frozen tree `lean-cor2g-original` and are not those of the rewritten Lean, which is on `origin/lean/p1b-cor2g` tip `43efa33c6` (tag `lean-cor2g-short` pending; "none has been compiled" below is the status at v5; `lemSC_tail`, which §6 and §9 allow to stay, was removed there as dead code in `2bb144ca8`; the correspondence is checked in `GATE_R2_B.md`). Review commit SHAs in §0 (`0ef12105`, `b835c6a6`, `4b16f4f7`, `17d0720a`) are commits of the old branch `theory/p1b-cor2g`.*

Lead theorist, 2026-12-09, **v5**. Paper text: `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex` at commit 2
(`d4a8c039` = `3a5fefe6f` after rebase). Lean names and spans are those of `LEAN_MAP.md` (tree at tag `lean-cor2g-original`). This pod edits
nothing under `Lean/`. Lean signatures are sketches in the style of the present files; **none has been compiled**.

v5 answers `REVIEW_LEAN_SKETCH_V4.md` (three blocking findings: reachability of declarations, the second link of
(N2′), the premises of `mkRow_E0`; plus its release order). v4 answered `REVIEW_LEAN_SKETCH_V3.md`, v3 answered
`REVIEW_LEAN_SKETCH.md`; all three responses are in §0. Checked by grep in the frozen tree for v4 and v5:
`RedSetting` and its standing bounds (Dist 964–999), `Jbig` (1027), `DesFacts` (1034), `N1`, `ST` (1135, 1139),
`Lem22T1.E0_E3` (1501), `K11`, `ell_pos`, `log_ell`, `nu_eq`, `D11`, `BF_pos` (1920–1997), `j1` (265), `window`
(3166, D8 used at 3171); `P1Par` (Dist 43); `nuPost` (Posterior/ClosedForm 218); `SelPar`, `SelPar.Valid` (Select
37–62), `P1SelAt` (1054–1172), `P1SelInputs` (1175), `Stand` (1198), `notExc` uses (3162, 3224, 3233),
`four_vk_Cst_lt`, `signal_const_lt` (403, 407), `log_rN` (1939; callers 2886, 2913); `toP1Par` (SelResid 379), `NSF`,
`DelF`, `ycV_eq_smul`, `Qscore_smul`, `QSr_eq_QF`, `RSr_eq`, `sqrtV_of` (SelResid 359–467); the `WaveOne` section
(Bridge 56–192) with `lemBHyp_holds`, `sphereNetHyp_holds`, `corrPosDefHyp_of_cp` (59, 106, 188), `mkP1Par`,
`mkSelPar` (197, 343), `P1DistInstantiation`, `P1SelInstantiation`, `selInputsOf` (206, 222, 237); `mkRed`, `excF`,
`PostFacts.D8` and its use, `wF_D3b/c/d`, `Bb_conc`, `Bc_conc`, `delta_nonneg_of_E3`, `exists_nA` (DistInst 144, 135,
209, 907, 562–576, 604, 625, 643, 797); `post_le_of` (SelInst 252); `uBlock`, `uCondBlock`, `CorrPosDefHyp`,
`lemE3_ii_consequences` and its full hypothesis list (Tools 658, 1926, 75, 592–599); the import lines of all
`Part1/*.lean`. The inventory of §8 is still the first reviewer's, not re-verified by me.

Order: §0 review responses; §1 LEAN-DELTA; §2 the new lemmas, as Lean should prove them; §3 the `n ≥ n_*`
conditions; §4 files, imports and parallel work split; §5 what does not change; §6 existing lemmas that stay;
§7 points to check; §8 inventory by frozen location; §9 budget and final verification.

## 0. Review responses

### 0.1 `REVIEW_LEAN_SKETCH.md` (on v1 at `0ef12105`); statuses as re-checked in `REVIEW_LEAN_SKETCH_V3.md`

"Resolved" means the note states an interface without the reported defect; nothing has been compiled. The
re-check found findings 3, 4, 6, 7, 8, 10 resolved and 1, 2, 5, 9 partly; the remainders are B1–B4, N1, N3 of §0.2.

| # | Finding | Status | Where, and what changed |
|---|---|---|---|
| 1 | BLOCKING. A core record cut at `sy2_eq` still needs posterior draws: `RedSetting` takes `Dr`, `des` returns `DesFacts` with `D8` over draws | Partly at v3; completed in v4 | §2.2: row layer (`RowSetting`, row-only `DesFacts`, `P1CoreInputs`) and draw layer (`RedSetting`, `P1DistInputs`). v3 lost four standing bounds and gave the density proof no (D8): see B1, B2 in §0.2. |
| 2 | BLOCKING. Import cycles in the split; no link from the core Bayes factors to `P1SelAt` | Partly at v3; completed in v4 | §4.1 (one file per declaration, import lists) and §2.5 (one selection record over the row setting). v3 left `toP1Par`'s argument types in Select and offered two selection representations: see B3, B4. |
| 3 | BLOCKING. The selection witness changes arity (`exp ρ_w` needs `κbar`; `C_𝔮` needs `s`), and Bridge hard-codes the call | Resolved | §2.5 "Witnesses": new `ThetaEps (ε s A cψ κbar ϰ)`, `Keps (ε s A cψ κbar ϰ)`, one `Keps` for both clauses, chosen after `κbar` and before `c_w`; the declarations to update are listed (`tail_le_third`, `bad_prob`, `good_bound`, `cor2g_part1_select_reduced`, Bridge 397 and 431–505). §1.3, row "§3.5", is marked RESTATED for this reason. |
| 4 | BLOCKING. Lemma U: `Jn` was free; `signal` must be instantiable and keep the missing coordinate | Resolved (v3) | §2.5: the strong set is the explicit filter of `S0` (`lemU` takes the scalar inequality); `(n : ℝ)/2`; both `S.card ≤ m` and `(S \ S0).card ≤ js …`; `signal` by the reviewer's recipe (`D6_of`, `gramE2_of`, `floor_of`); `ridge_up`, `Q_ge_RS`, `NS_le_Pe` from `D1_lower`, `D1_upper`, `proj_nested_pyth`; `under_bound`, `super_bound` reworked; `BetaMinAt` gives `Jn = S0`. The placement of the fields in the record is settled by B4. |
| 5 | BLOCKING. The good event must keep the level-specific design tolerance; quantifiers of Lemma 2.2 to be pinned | Partly at v3; completed in v4 | §2.3: `good t` uses `deltaE3 … t` (the v1 text had `δ_n`; my error); ranges bound in every item; the chain `Pe ≤ WT + h_n ≤ C_N(…)`; `0 < b`, `2b ≤ b̄`; `nu/(2b+Q) ≤ (1+eps3Star)/2`; consumers to migrate; `propXw`. v3 omitted the standing inputs of Lemma 2.1 and the concrete (E0) projections: see B1, N1. |
| 6 | BLOCKING. The optional two-family route gives `9e^{-t}`, `9/n`, `27/ε`, not the paper's bounds | Resolved | §6: the option is withdrawn. `lemSC_tail` may stay only as an unused theorem. |
| 7 | Non-blocking. SC(c) from `lemSC_trunc_mgf` is valid | Taken | §2.1: binder `hvk : 1 ≤ ϰ`; `SphereNetHyp.half`; Route A helper `TS.chi_trunc`; hints for (1.1). Track T can start at once. |
| 8 | Non-blocking. Complete the superset signatures and the threshold table | Taken | §2.4: common binders, `jbar`, count by `card_powersetCard`, exported measurability, nonnegativity and both moment forms, `C_𝔮 r ≤ 1` from (e). §3: `eps3Star`, the form of `NII`, radius from (c) and (a). |
| 9 | Non-blocking. Declaration inventory and labels | Partly at v3; completed in v4 | §1 rows corrected; §8 reproduces the reviewer's inventory. The `log_rN` conflict and the margin lemmas are fixed by N3. |
| 10 | Non-blocking. Line budget and final verification | Taken | §9: relocation separated from new proof (about 1,700–2,400 new, 1,200–1,600 relocated); compare `Statement.lean` and `Proof.lean` with the tag directly; `check.sh` FINAL. |

### 0.2 `REVIEW_LEAN_SKETCH_V3.md` (on v3 at `b835c6a6`)

| # | Finding | Status in v4 | Where, and what changed |
|---|---|---|---|
| B1 | Restore `hpA`, `hS0`, `hmbar1`, `hmbar2` in the row record; explicit `CondI`/`P1CoreInputs` arguments for `lem2_1`, `lem2_2`; derive `S0 ∈ Omw` in (E0) | Resolved | §2.2: `RowSetting` lists the five standing bounds of Dist 970–974. §2.3: both lemmas take `(hI : CondI P n) (I : P1CoreInputs P n X)`; `E0_S0` is derived from `hS0`, `hmbar1` and `2s ≤ n` of (a), as at Dist 1757–1765. |
| B2 | No field returned (D8) to the density proof | Resolved | §2.2 "Draw layer": `P1DistInputs` has the field `D8` with the signature of `PostFacts.D8` (DistInst 209), filled by `hPF.D8`; `window` calls it with `E0_E3` at the envelope tolerance. `DesFacts` is row-only; there is no second, richer facts type. `piw`, `GS` stay definitions on the draw data. |
| B3 | Imports not acyclic (`toP1Par`'s argument types live in Select; Bridge adapters needed below Bridge; RowInst against DistInst); declarations assigned to two files | Partly at v4; completed in v5 | §4.1: one file per declaration and the import list of every file. `SelPar`, `SelPar.Valid`, `toP1Par` move to Base with `P1Par`; the three adapters move to a new `Adapters` below Bridge and RowInst; the concrete row quantities move from DistInst to RowInst, and DistInst imports RowInst (never the converse); `CondI` is defined in Base and `exists_nI` proved in Thresholds. §4.2 gives each track its prerequisites, with PostResid after the density constructor. The re-check found declarations unreachable from their consumers: see finding 1 of §0.3. |
| B4 | Two selection representations offered; `notExc`, the model family of `post_le`, validity for `toP1Par` | Resolved | §2.5: **one** representation: `P1SelAt pp hv n p S0 m μ bj` contains a row setting indexed by the same `μ, p, S0, m` and its `P1CoreInputs`; extra fields are premised on `X.good (Real.log n) D` (no reference to the record under construction); `Gn` is derived. `notExc` is kept as a field. `post_le` keeps the size-only family `P1Sel.Omw p m` in its premise and is stated for the common `X.ell`; `under_bound` is proved for all models with `S.card ≤ m`. `hv` is threaded through `NII`, `Stand`, `P1SelInputs`, `P1SelInstantiation`, `selInputsOf`. |
| N1 | Name the concrete (E0) and Lemma 3.1 projections | Partly at v4; completed in v5 | §2.2 "Concrete side": `mkRow_E0` from `lemE3_ii_consequences` gives `EdesPlus`, `pret D = tr.p n` and `FW … (p1_g0 cψ)`; the abstract `Lem22` keeps `E0_E3 : X.E3 (P.dn n) ω`. The displayed `mkRow_E0` lacked its sample and design hypotheses: see finding 3 of §0.3. |
| N2 | Exact whitening equality; a single `ϰ` binder; `(n : ℝ) - 1` | Taken | §2.1: track T publishes `WT (S0 ∪ J) = WT S0 + WJ J` for disjoint `J` and `WJ_le_WT` follows by nonnegativity; `lemSC_crit_mgf` has the one binder `hvk : 1 ≤ varkappa` in place of the old `0 ≤ varkappa`; scale identities use `((n : ℝ) - 1)` (§2.5). |
| N3 | Inventory conflicts: `log_rN`; margin lemmas after deleting `ccp`; where `C_R` occurs | Taken | §1.3 and §8: `log_rN` is KEPT (callers at Select 2886, 2913); `four_vk_Cst_lt`, `signal_const_lt` are retargeted to `cc` through `c0_le_c0max`, `c0max_lt_cc`. §5, §7: `C_R` is absent from the witnesses but occurs in (E0), the projection bound and the radius check, not "in thresholds only". |

### 0.3 `REVIEW_LEAN_SKETCH_V4.md` (on v4 at `4b16f4f7`)

The re-check found B1, B2, B4, N2, N3 resolved and B3, N1 and earlier findings 2, 5, 9 partly; its three blocking
findings below are what remained.

| # | Finding | Status in v5 | Where, and what changed |
|---|---|---|---|
| 1 | BLOCKING. Declarations unreachable from the files that use them: threshold results and `nuPost` from Core; (D11) from Select; (1.1) stated in Tools with names owned by RowInst; the helpers of the Bridge adapters; the concrete selection helpers left in SelResid | Resolved | §4.1: Core imports Base, **Thresholds** and **Posterior.ClosedForm**. Core owns the row versions of `K11`, `ell_pos`, `log_ell`, `nu_eq`, `D11` (ratio form), `BF_pos`, and `N1`, `ST`, `jbar`, `mem_Jbig`, `UpsK_nonneg`, `UpsK_measurable` (§2.3). Tools states (1.1) on explicit `scoreSum` expressions with `hPD : CorrPosDefHyp tr`; RowInst owns the `WTF/WJF` corollary (§2.1). Adapters takes the **whole** `WaveOne` section (Bridge 56–192) with its namespace. SelInst owns `NSF`, `DelF`, `ycV_eq_smul`, `Qscore_smul`, `QSr_eq_QF`, `RSr_eq`, … `sqrtV_of` and the reused arguments of SelResid 546–684; SelResid keeps the elimination of the residual and onset and the public theorem. Base owns `j1` and the parameter types; Bridge keeps `mkP1Par`, `mkSelPar`. RowInst also owns `wF_D3b/c/d`, `Bb_conc`, `Bc_conc`, `delta_nonneg_of_E3`. |
| 2 | BLOCKING. `Lem22` gave two upper bounds on `Pe`, not the paper's chain `Pe ≤ WT + h_n ≤ C_N(d log n + t)` | Resolved | §2.3: `N2a` (first link) and the new `N2b : … X.WT ω T + P.hn n ≤ P.CN * ((T.card : ℝ) * Real.log n + t)`; the familiar `N2` is their composition. |
| 3 | BLOCKING. `mkRow_E0` was displayed with an ellipsis and without A5 | Resolved | §2.2 "Concrete side": full signature with `3 ≤ n`, `1 ≤ P.q n`, `(tr.S0 n).card ≤ P.q n`, second moments and positive variances, A5 through `P.q n`, `BoundedSNR tr P.κbar`, `δ ≤ 1/8` and the event; it projects components 1, 2 and 4 of `lemE3_ii_consequences`. |
| — | Non-blocking: source pointers; window onset; frozen consumers and elaboration; release order | Taken | Pointers corrected (`Jbig` declared at Dist 1027, `DesFacts` at 1034, `window` at 3166, last field of `P1SelAt` at Select 1172). §3: the Lean onset uses the window `cw+s+1` (DistInst 797–812); either constant serves. §2.2, §2.5, §7: the density existential, `∀ pp hv, … Nonempty (P1SelAt pp hv …)`, and the accessor pattern. §4.2 adopts the reviewer's release order, with the Bridge edits split between D and S. |

## 1. LEAN-DELTA

Fate: **KEPT** (statement and proof stand), **RESTATED** (same role, new statement: old → new), **MERGED** (into
the item named), **REMOVED**, **NEW**. Module areas: Tools, GenericProb, Defs, Thresholds, Dist, DistInst,
PostResid, Select, SelInst, SelResid, Bridge (`Part1/Bridge`), CapPosterior, DetFacts. Paper labels are those of
the file before commit 2 (prefix `A4:`); the last column gives the new paper item.

### 1.1 §0 and §1 (tools)

| Paper (old) | Lean name(s) | Module area | Fate | New paper item |
|---|---|---|---|---|
| §0.1 reduction, (P0) | `trRed`, `Qred`, `Pdred`, `*_red` | CapPosterior, Bridge | KEPT | §0.1 |
| §0.2 contrasts, (0.1), (0.2), cap | `postModelCap_le_ratio`, `postProbCap_*` | CapPosterior, DistInst, PostResid, SelInst | KEPT. Paper now defines $y_c$, $M_S$, $Q_S$ for constant responses too and $\ell$ only for $s_y>0$; no Lean change | §0.2 |
| (D1), (D2), (D5), (D10) | smoother and determinant bounds; `DesFacts.D10` | DetFacts, DistInst | KEPT | (D1), (D2), (D5), (D10) |
| (D3), (D4), (D7), (D11) | `sum_wPrior_subsets_eq_one`, `wPrior_div_le_pow`; D4 at DistInst 495–516; `hpmCap_mpmCap_of_half`, `cor2g_part1_pip_det`; `D11` | DetFacts, DistInst, CapPosterior, Dist | KEPT; the row version of `D11` (with `K11`, `ell_pos`, `log_ell`, `nu_eq`, `BF_pos`, Dist 1920–1998) moves to Core in ratio form, for Dist and Select (§2.3) | same labels |
| (D6) | `P1SelResid.D6_of` (546–594) | SelResid | REMOVED as an interface field; its projection witness is reused for `signal` (§2.5) | — |
| Lemma B, nets | `subg_sq_mgf*`, `subg_sq_mean_tail`, `subg_mean_tail`, `exists_sphere_net`, `*_net`; adapters `lemBHyp_holds`, `sphereNetHyp_holds` | GenericProb, Bridge | KEPT (640 stays) | Lemma B |
| Whitened blocks | `IsWhitenedBlock`, `uBlock`, `uCondBlock`, stacked block (Tools 1911–2146) | Tools | KEPT + NEW identity (1.1) | (1.1) |
| Lemma E3, (WF), (DG), (E), (C) | `lemE3_prob`, `lemE3_i`, `lemE3_ii*`, `lemE3_ii_consequences` | Tools | KEPT | Lemma E3 |
| SC(a) cumulant | `lemSC_cumulant` | Tools | KEPT | SC(a) |
| SC(b) sharp tail, (LM) | `lemSC_tail` | Tools | no longer cited; NEW `lemSC_net_tail`: $\|W\|^2\le8ϰx$ w.p. $1-5^de^{-x+9b^3x^{3/2}/\sqrt n}$. The old lemma may stay unused (§6) | SC(b) |
| SC(c) truncated moment | `lemSC_trunc_mgf` | Tools | KEPT under Route B (it proves the new one, §2.1); NEW `lemSC_crit_mgf`: power $1/ϰ$, bound $2e^{24b^3R^3/\sqrt n}(4eR^2/d)^{d/2}$ | SC(c) |
| Lemma PR | `lemPR_full`, `lemPR` | Tools | KEPT | Lemma PR |

### 1.2 §2 (Part I(i))

| Paper (old) | Lean name(s) | Module area | Fate | New paper item |
|---|---|---|---|---|
| §2.1 constants | `p1_*` (Defs 20–57), `Dist` 40–251, `Thresholds` 21–257 | Defs, Dist, Thresholds | KEPT, except: REMOVED `lam`, `Gam`, `lam_id1`, `lam_id2`, `lam_*`, `Gam_*`; NEW `C_W`, `C_𝔮`; RESTATED `p1_CR` (§5) | §2.1 |
| §2.2 sequences; $n_{\rm I}$ (a)–(f) | `dn`, `vkn`, `eps1..3`, `Del`, `om`, `lam2`; `CondABC`, `CondDEF`, `exists_nI`; envelopes | Dist 252–724, Defs 58–82, Thresholds 347–565 | RESTATED: conditions (a)–(e) of §3 below; REMOVED `vkn` ($\barϰ_n$), `om`, `lam2`; NEW `ϱ_n`, `h_n`, `ς_n`, `𝔮_n`; `eps3` now at the endpoint $t=(\log n)^2$ | §2.2 |
| (S), two families | `good`; inputs `SCbT`, `SCbJ` | Dist, DistInst | RESTATED: one family, $\|W_T\|^2\le8ϰx_d$, $x_d=d(\log5p+1)+t$ | (S) |
| Lemma 2.1 | `lem2_1`; copy `good_compl_le` | Dist 1127–1499; SelResid 51–222 | RESTATED: $9e^{-t}$ → $7e^{-t}$; the SelResid copy is MERGED into it | Lemma 2.1 |
| (E0), (E1′), (N3′) | `lem2_2_tier1`; copy `tier1_part` | Dist 1568–; SelResid 223–346 | KEPT; (E0) adds $\|W_T\|^2\le C_R^2(\log n)^2$; copy MERGED | Lemma 2.2 |
| (N2′) | `lem2_2_tier1` (1629–) | Dist | RESTATED: adds the form $\|P_Te\|^2\le\|W_T\|^2+h_n$; the bound $C_N(\cdot)$ is unchanged | (N2′), (2.3) |
| (E2′) | `lem2_2` (1829–) | Dist | RESTATED: same bounds, range (2.1) → $1\le t\le(\log n)^2$ | (E2′) |
| (E3′) | `lem2_2_tier1` (1670–), `lem2_2` (1872–) | Dist | RESTATED: $Q_S\ge N(1-ε_2)\ge N/2$ on the full range; the clause $ν/Q_S\le(1+ε_3)/2$ is MERGED into Sup(a) | (E3′) |
| (E4′) | `lem2_2` (1888–) | Dist | KEPT | (E4′) |
| (E5′) | `lem2_2_tier1` (1692–) | Dist | RESTATED: $χ^2_J\le(1+5δ_n)\|W_J\|^2+ω_n$ → $\|W_J\|^2\le8ϰx_{s_0+j}$ and $χ^2_J\le\|W_J\|^2+h_n$ | (E5′) |
| (2.2), §2.4 Step 1 | `step12` | Dist 2000–2131 | MERGED into `lemSup_a` | Lemma Sup(a) |
| §2.4 Steps 2, 3 | `BF_rpow_le`, `lr_le`, `step3`; integral part of `step5` | Dist 2132–2327, 2544–2647 | REMOVED (replaced by `lemSup_b`) | Lemma Sup(b) |
| §2.4 Step 4 | `piw_*`, `step4`, `An_le` | Dist 2328–2462 | KEPT | "Non-supersets" |
| §2.4 Step 5 | `step5` | Dist 2463–2701 | RESTATED: $\P(\mathcal E_t\cap\mathcal F_2^c)\le e^{-t}$ with $\mathcal F_2=\{A_nV\le e^{-t}\}$ → $\P(\mathcal F_2^c)\le e^{-t}$ with $\mathcal F_2=\{A_nΥ_{j_1}\le e^{-t}\}$ | "Markov" |
| §2.5 far | `far_core`, `far` | Dist | KEPT | §2.5 |
| §2.6 good, (D9) | `good_slice`; `gamma_upper(_arith)`, `gamma_lower`, `chi_tail`; `Gup`, `Glo`, `chiM` | Dist, PostResid | KEPT (statements identical; the paper proves (D9)(i) directly) | §2.6 |
| Proposition 2.7 | `propXw` | Dist | KEPT (count is now $7+1\le10$) | Prop. 2.7 |
| §2.8, (D8), proof of I(i) | `window`, `cor2g_part1_dist_reduced`; domination | Dist, PostResid, Bridge | KEPT | §2.8 |

### 1.3 §3 (Part I(ii))

| Paper (old) | Lean name(s) | Module area | Fate | New paper item |
|---|---|---|---|---|
| §3.1 $j_*$, $C_*$, $c_0^ϰ$, $C_{\rm sel}$, $c$ | `js`, `Cst`, `c0max`, `cc`; `p1_CstarSel`, `p1_c0Sel`, `p1_CselKappa` | Select, Defs, Thresholds | KEPT | §3.1 |
| §3.1 $c'$, $φ_0$, $η_n$, $ρ_n$, $C_A$, $τ_j$, $x_G$ and the sequences $\tildeδ_n$, $δ''_n$, $υ_n$, $Δ^s_n$, $ω^s_n$, $ε'_n$, $ε^♭_n$, $ι_n$, $λ_n$, $\mathfrak q_n$ (old), $C_{\mathfrak q}$ (old) | `ccp`, `φ0`, `eta`, `rho`, `CA`, `tau`, `xG`, `dtil`, `dpp`, `ups`, `Dels`, `oms`, `epr`, `efl`, `iota`, `lam`, `qn`, `Cq`, their envelopes (`*_le_env`) | Select 34–746, Defs 83–100 | REMOVED; NEW `ρ_u`, and `C_𝔮`, `𝔮_n` of §2 | §3.1 |
| $n_{\rm II}$ | `NII`, `ev_NII`, `exists_nII`, `NII.*` | Select 747–985 | RESTATED: 5 conditions (§3) | "Threshold" |
| (G4′) and its probability | `G4`, `Gn`, `lem3_1_prob`, `P1Sel.Stand.xG_*`, `P1Sel.Stand.G4_radius`; conditional-block score `u_{S∪S_0∣S}` (`WGF`, `SCbG_of`) | Select 1183–1377; SelResid | `lem3_1_prob` RESTATED ($12/n$ → $7/n$, `Gn := good (log n)`); its G4 part and the G4 items REMOVED | Lemma 3.1 |
| (S1), (F$_λ$) | `Flam`, `Flam_S0`, `Flam_union`; fields `floor`, `gram_E2` (proofs `floor_of`, `gramE2_of`) | Select 1378–1438; SelInst 520–573; SelResid 595–687 | fields REMOVED, replaced by the input `signal`; `floor_of` and the body of `gramE2_of` are reused to prove it (§2.5) | Lemma U, "Signal" |
| (S2), (3.1), (S3) | `eps1_le_NN`, `eps1_le_dtil`, `S2c`, `eq3_1` | Select 1439–1516 | MERGED into (E2′), (E3′) of Lemma 2.2 | Lemma 3.1 |
| (S4) | `two_xd_le`, `PR_add_le`, `S4` | Select 1517–1622 | MERGED into (E5′) | (E5′) |
| (S5) | `S5` | Select 1623–1675 | REMOVED | — |
| (S6), $J^{\rm samp}_n$ | `Jsamp`, `S6` | Select 1676–1721 | REMOVED, except its last line ($J_n=S_0$ under A7′(b)), KEPT | Lemma 3.1 |
| Lemma 3.2 | `upsTerm`, `Ups`, `lem3_2` | Select 1722–1862 | MERGED into `lemSup_a` | Lemma Sup(a) |
| Lemma 3.3(a) | `term_bound`, `Ups_measurable`, `lem3_3a` | Select 1863–1938, 2159–2381 | MERGED into `lemSup_b` | Lemma Sup(b) |
| Lemma 3.3(b) | `log_qn`, `log_Cq`, `log_CqrN_le`, `lem3_3b`, `CqrN_le` (`log_rN` at 1939 is KEPT: `lem3_5_tail` calls it) | Select 1939–2158 | REMOVED: replaced by $\mathfrak q_n^{ϰ}\le C_𝔮r_{n,ϰ}$ (two lines). `rN_pos`, `rN_le_one`, `inv_sq_le_rN` KEPT (re-proved from (e)) | Sup(b), "The base" |
| Lemma 3.3(c) | `lem3_3c` | Select 2382–2423 | RESTATED: $4eK_{s_0,j_1}Θ^{-1/2}$ → $16e^{ρ_w}K_{s_0,k}Θ^{-2/3}$, at the level $(C_𝔮r_{n,ϰ})^{k+1}$ | Sup(c) |
| (U2), (U3) | `U2`, `U3`; D1/D5 instances | Select 2424–2696; SelInst 383–519 | REMOVED; NEW `lemU` | Lemma U |
| Lemma 3.5 | `lem3_5`, `lem3_5_tail` | Select 2697–2923 | RESTATED: general $κ_n$ → $n^{-2}$ built in, for $\mathcal U=\{S\in Ω^w:J(S)\cap J_n\neq\emptyset\}$; the exponent computation of the tail is unchanged | Lemma 3.5 |
| §3.5 | `KselMax`, `ThetaEps`, `Keps`, `tail_le_third`, `bad_prob`, `good_bound`, `under_bound`, `super_bound`, `cor2g_part1_select_reduced`; `cor2g_part1_select_impl_of_inst` | Select 2924–3252; Bridge 340–537; SelResid 1019–1085 | RESTATED: the witnesses change **arity** (§2.5): `ThetaEps`, `Keps` need `κbar` (through $ρ_w$) and `C_𝔮` needs `s`; constants $16e^{ρ_w}$, $Θ^{-2/3}$, $\lceil21/ε\rceil$ | §3.5 |
| interfaces | `RedSetting`, `P1DistInputs`; `P1SelAt`, `P1SelInputs`, `Stand`; `mkRed`; residual interfaces | Dist 937–1126; Select 1047–1182; DistInst; SelInst 574–794; SelResid 713–1018 | RESTATED as in §2.2 and §2.5 | — |

## 2. The new lemmas, as Lean should prove them

### 2.1 Lemma SC (Tools)

(a) `lemSC_cumulant`: unchanged.

(b) NEW `lemSC_net_tail`. Hypotheses as `lemSC_tail` up to `hd`, then
```
{x : ℝ} (hx : 0 < x) (hxn : Real.sqrt (2 * x) ≤ Real.sqrt n / (4 * bSC L K)) :
P n {D | 8 * varkappa * x < scoreSum tr n d Dset Λ D ⬝ᵥ scoreSum tr n d Dset Λ D}
  ≤ ENNReal.ofReal (5 ^ d * Real.exp (-x + 9 * bSC L K ^ 3 * x ^ (3/2 : ℝ) / Real.sqrt n))
```
Proof: half-net (`SphereNetHyp.half`, as at Tools 1753), `lemSC_cumulant` at `θ = √(2x/ϰ)·a`, Chernoff at level
`√(2ϰx)`: exponent `−2x + x + 3b³(2x/ϰ)^{3/2}/√n`. The "Truncation" paragraph of the present proof of `lemSC_tail`
is the same argument with a cruder exponent and can be adapted.

(c) NEW `lemSC_crit_mgf`. Hypotheses as `lemSC_trunc_mgf` up to `hDq`, with its binder `(hvk : 0 ≤ varkappa)`
(Tools 1487) **replaced** by `(hvk : 1 ≤ varkappa)` (one binder; the old premise is derived locally), then
```
(hd : 1 ≤ d) {R : ℝ} (hR0 : 0 ≤ R) (hRd : 4 * (d : ℝ) ≤ R ^ 2)
(hRn : 16 * bSC L K * R ≤ Real.sqrt n) :
∫⁻ D, (if W D ⬝ᵥ W D ≤ R ^ 2 then ENNReal.ofReal (Real.exp ((W D ⬝ᵥ W D) / (2 * varkappa))) else 0) ∂(P n)
  ≤ ENNReal.ofReal (2 * Real.exp (24 * bSC L K ^ 3 * R ^ 3 / Real.sqrt n)
        * (4 * Real.exp 1 * R ^ 2 / d) ^ ((d : ℝ) / 2))         -- W D := scoreSum tr n d Dset Λ D
```
Two routes; the Lean pod chooses.
- **Route B (recommended, about 60–100 lines).** From the existing `lemSC_trunc_mgf` at
  `lam := (1 - d / R^2) / vkR varkappa b R n`. Its hypotheses hold: `0 < lam` (`d/R² ≤ 1/4`), `lam ≤ 1` and
  `lam * vkR < 1` (`vkR ≥ ϰ ≥ 1`). On `‖W‖² ≤ R²`: `exp(‖W‖²/(2ϰ)) ≤ exp(lam‖W‖²/2) · exp((1/ϰ − lam)R²/2)` and
  `(1/ϰ − lam)R² = R²(vkR − ϰ + ϰd/R²)/(ϰ·vkR) ≤ 24b³R³/√n + d`. With
  `(1 − lam·vkR)^{−d/2} = (R²/d)^{d/2} ≥ 1 ≥ e^{−2R²}` this gives `2e^{12b³R³/√n}(eR²/d)^{d/2}`, below the stated bound.
- **Route A (the paper's proof).** Shifted Gaussian (`e^{‖w‖²/(2ϰ)}1{‖w‖≤R} ≤ 2∫_{‖g‖≤2R} e^{gᵀw/√ϰ} dγ_d`), Tonelli,
  `lemSC_cumulant` inside the ball, then `E[e^{χ²_d/2}; χ²_d ≤ τ] ≤ (eτ/d)^{d/2}` (paper `A2:chisq`(b); in Lean
  `SmcBvs.TS.chi_trunc`, `ThmS/FD/Chi.lean` 83, with the identity projector and `τ = 4R²`).

(1.1) NEW, small, in **Tools**, stated on explicit score sums (no name owned by RowInst). For
`hPD : CorrPosDefHyp tr`, a data set `D`, and `Aset ⊆ Dset` (in the form used: `Aset = tr.S0 n`,
`Dset = tr.S0 n ∪ J`, `Disjoint J (tr.S0 n)`), with `W_D := scoreSum … (uBlock Dset) D`,
`W_A := scoreSum … (uBlock Aset) D`, `W_{D|A} := scoreSum … (uCondBlock Aset Dset) D` (Tools 658, 1926):
`W_D ⬝ᵥ W_D = W_A ⬝ᵥ W_A + W_{D|A} ⬝ᵥ W_{D|A}`, for every data set, empty `Aset` included. Proof: two whitened
blocks of full dimension in `Dset` differ by an orthogonal matrix (`O = Λ' Λ⁻¹`, `O Oᵀ = Λ' Corr(x_D) Λ'ᵀ = 1`;
positive definiteness enters as at Tools 685, 2105–2110), and `(u_A, u_{D|A})` is such a block (`stackBlock_dim`,
`stackBlock_whitened`; reindex by `Dset.equivFin`; `eval_stack_left/right` and the componentwise score equalities
are in `lemPR`). **RowInst** then owns the one-line corollary `WTF D (tr.S0 n ∪ J) = WTF D (tr.S0 n) + WJF D J`
(unfolding DistInst 126–132) and derives the input field `WJ_le_WT` by nonnegativity.

### 2.2 Settings and inputs: a row layer and a draw layer

**Row setting.** The present `RedSetting` (Dist 964–999) carries the draw type, and selection needs the measure,
dimension, support and cap to be those of its own statement. The shared record is therefore indexed by them and
has no draw data:
```
structure RowSetting (P : P1Par) (n : ℕ) (Ω : Type*) [MeasurableSpace Ω]
    (μ : Measure Ω) (p : ℕ) (S0 : Finset (Fin p)) (mbar : ℕ) where
  hp2    : 2 ≤ p
  hpA    : (p : ℝ) ≤ (n : ℝ) ^ P.A
  hS0    : S0.card ≤ P.s
  hmbar1 : P.s ≤ mbar
  hmbar2 : (mbar : ℝ) ≤ P.cw * Real.log n
  w      : ℕ → ℝ
  Dd Q Pe chi2 Lk cr eMe ctr WT WJ : Ω → Finset (Fin p) → ℝ
  sy2 e2 sE eb mu2 th2 : Ω → ℝ
  E3     : ℝ → Ω → Prop
  exc    : Ω → Prop
```
These are the fields of the present `RedSetting` before `post`, in the same order, with `μ, p, S0, mbar` turned
into parameters. The five standing bounds are those of Dist 970–974; `deltaE3_le` (Dist 1199) needs `hpA` and
`card_union_le_q` (Dist 1536) needs `hS0`, `hmbar1`, `hmbar2`. Accessors returning the indices keep the present dot notation, in the pattern
`abbrev RowSetting.S0 (_X : RowSetting P n Ω μ p S0 mbar) : Finset (Fin p) := S0` (likewise `.μ`, `.p`, `.mbar`;
the unused explicit receiver has a precedent in `nu`, Dist 1011), so `Fin X.p` reduces to `Fin p`. The derived definitions `s0, b, nu, ell, Omw,
BF, Jbig` (Dist 1006–1028) and `xd` (restated, §2.3) move with the record (`nu` is `nuPost n`, from
Posterior.ClosedForm 218, which Core therefore imports); `piw` and `GS` (Dist 1019–1021) stay with the draw data.

`DesFacts P n X δ ω` becomes row-only: the present fields `noexc`, `DG`, `D10`, `E`, `C`, `PRT`, `PRJ` (Dist
1034–1048), without `D8`. `P1CoreInputs P n X` (a `Prop`, `X : RowSetting …`) has the fields of the present
`P1DistInputs` from `E3prob` to `sy2_eq` (Dist 1056–1105), with `des` returning the row-only `DesFacts` and
`SCbT`, `SCbJ`, `SCcJ` replaced by
```
SCnetT : ∀ T, 1 ≤ T.card → T.card ≤ P.q n → ∀ x, 0 < x → Real.sqrt (2*x) ≤ Real.sqrt n / (4*P.bS) →
  X.μ {ω | 8 * P.vk * x < X.WT ω T}
    ≤ ENNReal.ofReal (5 ^ T.card * Real.exp (-x + 9*P.bS^3*x^(3/2:ℝ)/Real.sqrt n))
SCcritJ : ∀ J, Disjoint J X.S0 → 1 ≤ J.card → J.card ≤ X.mbar → ∀ R, 0 ≤ R → 4 * (J.card:ℝ) ≤ R^2 →
  16 * P.bS * R ≤ Real.sqrt n →
  ∫⁻ ω, (if X.WJ ω J ≤ R^2 then ENNReal.ofReal (Real.exp (X.WJ ω J / (2*P.vk))) else 0) ∂X.μ
    ≤ ENNReal.ofReal (2 * Real.exp (24*P.bS^3*R^3/Real.sqrt n) * (4*Real.exp 1*R^2/J.card)^((J.card:ℝ)/2))
WJ_le_WT : ∀ ω J, Disjoint J X.S0 → X.WJ ω J ≤ X.WT ω (X.S0 ∪ J)
```
(`WT`, `WJ` are squared norms, as now; `WJ ω J` is the **residual** score $\|W_{S_0∪J∣S_0}\|^2$, written
$\mathsf W_{J\mid S_0}$ in the paper, not the full score `WT ω J`.)

**Draw layer (density only).**
```
structure RedSetting (P : P1Par) (n : ℕ) (Ω : Type*) [MeasurableSpace Ω] (Dr : Type*) [MeasurableSpace Dr]
    (μ : Measure Ω) (p : ℕ) (S0 : Finset (Fin p)) (mbar : ℕ) extends RowSetting P n Ω μ p S0 mbar where
  post : Ω → Measure Dr
  mdl  : Dr → Finset (Fin p)
  vD   : Dr → ℝ
  chiD muErr dH : Ω → Dr → ℝ
structure P1DistInputs (P : P1Par) (n : ℕ) (X : RedSetting P n Ω Dr μ p S0 mbar) : Prop where
  core : P1CoreInputs P n X.toRowSetting
  -- the present fields `post_out` … `dH_nn` (Dist 1107–1126), unchanged
  D8 : ∀ (δ : ℝ) (ω : Ω), δ ≤ 1 / 8 → X.E3 δ ω → ∀ d : Dr, X.mdl d ∈ X.Omw →
         X.dH ω d ^ 2 ≤ (X.vD d - 1) ^ 2 + (X.eb ω ^ 2 + X.muErr ω d / n) / 2
```
`D8` has the signature of `PostFacts.D8` (DistInst 209) and is filled by `hPF.D8`, as `DesFacts.D8` is filled at
DistInst 907. In `window` (Dist 3166; the use is at 3171), `T1.E0_des.D8 d hd` becomes `I.D8 (P.dn n) ω hδ T1.E0_E3 d hd`, with
`E0_E3 : X.E3 (P.dn n) ω` at the envelope tolerance (Dist 1501) and `hδ : P.dn n ≤ 1/8` from (b).

**Concrete side (RowInst, DistInst).** `mkRow P tr n mbar hp2 hpA hS0 hm1 hm2 μ :
RowSetting P n (Data n (tr.p n)) μ (tr.p n) (tr.S0 n) mbar` is the row part of the present `mkRed` (DistInst 144),
built from `QF, DdF, PeF, chi2F, LkF, crF, eMeF, ctrF, WTF, WJF, sy2F, e2F, sEF, mu2F, th2F, excF, wF` (DistInst
66–140). `coreInputs_mkRow : P1CoreInputs P n (mkRow …)` is the row part of `inputs_mkRed` (DistInst 862–960), with
the new `SCnetT`, `SCcritJ`, `WJ_le_WT` in place of `SCbT_of`, `SCbJ_of`, `SCcJ_of`; `WJF_meas`, `WTF_empty`, `D10F`,
`PRT_of`, `PRJ_of`, `exists_nA` move with it. `mkRed := { toRowSetting := mkRow …, post := …, … }`, and
`inputs_mkRed` = `coreInputs_mkRow` + `PostFacts` (including `D8`); `postFacts_holds` is unchanged. In Bridge, the
existential of `P1DistInstantiation` (Bridge 214) is specialised to
`X : RedSetting P n (Data n (tr.p n)) Dr (Pd n) (tr.p n) (tr.S0 n) (mbar n)`; the measure equality and its rewrite
(Bridge 295–297) go, and the tuple at DistInst 975–979 follows. In `cor2g_part1_dist_reduced` (Dist 3200–3207) the
four indices are quantified inside the per-sample obligation, preferably implicit, so that `n0` stays uniform. Selection uses
the same `mkRow`, so `CoreIn`, `good_unfold`, `good_compl_le`, `tier1_part`, `coreIn_Xr` and the `Unit` draw space
of SelResid go.

The concrete design conclusions that the abstract (E0) does not carry are published once, next to `mkRow`, with
their hypotheses explicit (those of `lemE3_ii_consequences`, Tools 596–599; `mkRow`'s own arguments do not
contain A5):
```
theorem mkRow_E0 {P : P1Par} {tr : TruthSeq} {n : ℕ} {δ : ℝ} {D : Data n (tr.p n)}
    (hn : 3 ≤ n) (hq : 1 ≤ P.q n) (hs0q : (tr.S0 n).card ≤ P.q n)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    (hA5 : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → T.card ≤ P.q n →
             P.cψ ≤ n * lambdaMin (corrMat tr n T))
    (hSNR : BoundedSNR tr P.κbar)
    (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 8) (hE : EventE3 tr n (P.q n) δ D) :
    EdesPlus tr (P.q n) n D ∧ pret D = tr.p n ∧ FW (Xmat D) (P.q n) (p1_g0 P.cψ)
```
It projects components 1, 2 and 4 of `lemE3_ii_consequences` (`0 < P.cψ`, `0 ≤ P.κbar` from `P`). Callers get
`hL2`, `hvar` from `SubGaussian tr P.L`, `hδ0` from `delta_nonneg_of_E3` (DistInst 643), and the window
hypotheses as DistInst 862–892 and SelResid 1023–1033 assemble them now. Its `E₂(q)` component feeds the
explicit-vector argument of `signal`, and `FW` feeds `ridge_up` (§2.5), without putting design matrices into the
abstract setting.

### 2.3 Good event, Lemmas 2.1 and 2.2

Throughout, `X : RowSetting P n Ω μ p S0 mbar`; every theorem takes `(hI : CondI P n) (I : P1CoreInputs P n X)`
explicitly (the threshold predicate contains none of the sample quantities; those come from the five standing
bounds of `X`).

- The event keeps the **level-specific** design clause, as in the paper ($\mathcal E_3(q,t)$) and in the present
  `good` (Dist 1149): `X.good t ω := X.E3 (deltaE3 P.L n X.p (P.q n) t) ω ∧ X.N1 t ω ∧ X.ST t ω`, with
  `X.ST t ω := ∀ T, 1 ≤ T.card → T.card ≤ P.q n → X.WT ω T ≤ 8 * P.vk * X.xd T.card t` and
  `X.xd d t := d * (Real.log (5 * X.p) + 1) + t`. `SJ` leaves the event. Uniform design consequences come from
  `deltaE3_le` and `E3mono`, as now.
- `theorem RowSetting.lem2_1 (hI) (I) {t : ℝ} (ht1 : 1 ≤ t) (ht2 : t ≤ (Real.log n)^2) :
  X.μ {ω | ¬ X.good t ω} ≤ ENNReal.ofReal (7 * Real.exp (-t))`.
  Count `1 + 4 + 2/(e−1)`: the `5^d` of `SCnetT` cancels against `exp(−d log(5p))`, and the factor 2 is
  `e^{ϱ_n} ≤ 2` (condition (c)); `X.xd d t ≤ C_R²(log n)²/12` uses `hpA`, so `√(2 xd) ≤ C_R log n ≤ √n/(4b)` and
  `9b³ xd^{3/2}/√n ≤ ϱ_n`.
- `theorem RowSetting.lem2_2 (hI) (I) {t : ℝ} (ht1 : 1 ≤ t) (ht2 : t ≤ (Real.log n)^2) {ω} (hω : X.good t ω) :
  X.Lem22 t ω`, where the structure `Lem22` (replacing `Lem22T1` and the tier-2 part that no longer needs (2.1)) has
  - `E0_E3 : X.E3 (P.dn n) ω`; `E0_des : DesFacts P n X (P.dn n) ω`; `E0_S0 : X.S0 ∈ X.Omw` (from `hS0`, `hmbar1`
    and `2s ≤ n` of (a), as at Dist 1757–1765); `E0_W : ∀ T, 1 ≤ T.card → T.card ≤ P.q n → X.WT ω T ≤ C_R²(log n)²`;
  - (E1′): `E1a`, `E1b`, `E1c`, as now;
  - (N2′), both links of the paper's chain: `N2a : ∀ T, 1 ≤ T.card → T.card ≤ P.q n → X.Pe ω T ≤ X.WT ω T + P.hn n`
    and `N2b : ∀ T, 1 ≤ T.card → T.card ≤ P.q n → X.WT ω T + P.hn n ≤ P.CN * ((T.card : ℝ) * Real.log n + t)`
    (from `ST`, `h_n ≤ 1 ≤ t` and the bound on `log(5p) + 1`); the familiar
    `N2 : … → X.Pe ω T ≤ P.CN * ((T.card : ℝ) * Real.log n + t)` is the projection `N2a.trans N2b`, kept for the
    present callers of Dist 1507–1508;
  - (N3′): `N3`, as now;
  - (E2′): `E2a : 1/2 ≤ X.sy2 ω`, `E2b : X.sy2 ω ≤ 2 * (P.ME + 1)`, hence `E2c : 0 < X.b ω ∧ 2 * X.b ω ≤ P.bbar`;
  - (E3′): `E3a : ∀ S, X.S0 ⊆ S → S.card ≤ P.q n → ((n:ℝ) - 1) * (1 - P.eps2 n t) ≤ X.Q ω S`,
    `E3b : P.eps2 n t ≤ 1/2`, and `E3c : ∀ S, X.S0 ⊆ S → S.card ≤ P.q n →
    X.nu / (2 * X.b ω + X.Q ω S) ≤ (1 + P.eps3Star n) / 2`;
  - (E5′): `E5 : ∀ J, Disjoint J X.S0 → 1 ≤ J.card → J.card ≤ X.mbar →
    X.WJ ω J ≤ 8 * P.vk * X.xd (X.s0 + J.card) t ∧ X.chi2 ω J ≤ X.WJ ω J + h_n` (uses `card_union_le_q`).
  Empty sets use `WT_empty`, `Pe_empty` (density with `S0 = ∅`). The scalar inequality behind (N2′), (E5′) is the
  paper's (2.3): `0 ≤ w → w ≤ C_R log n → 0 ≤ a → a ≤ Δ_n → (1 + 5δ_n)(w + a)² ≤ w² + h_n`. (E2′) uses
  `2|μ_cᵀe| ≤ 2‖μ‖√((s+1)C_N) log n` in place of `2‖μ‖√(2C_N t)`.
- Shared weights, in Core because Dist and Select both use them: the row versions of `K11`, `ell_pos`, `log_ell`,
  `nu_eq`, `BF_pos` and `D11` (Dist 1920–1998), taking `I : P1CoreInputs P n X` in place of `P1DistInputs`. `D11` is
  exported in ratio form, `X.ell ω S / X.ell ω (S ∪ X.S0) ≤ (2 * (X.p : ℝ)) ^ X.s0 * ((n : ℝ) + 1) ^ ((X.s0 : ℝ) / 2)`
  for `0 < X.b ω`, identifying the exponential `K11` with this power product (the form Select 2701, 2716–2731
  uses for large increments; Dist's `step4` consumes the same statement). Core also owns `N1`, `ST`, `jbar`,
  the membership lemma `mem_Jbig` (replacing `mem_supJ`; `Jbig` is unfolded at Dist 2211, 2358), `UpsK_nonneg` and
  `UpsK_measurable`.
- (E4′): `theorem RowSetting.lem2_2_E4 (hI) (I) {t} (ht0 : P.M0s * Real.log n ≤ t) (ht2) {ω} (hω)`, for `t` in (2.1)
  only, as now.
- Downstream density lemmas (`far_core`, `far`, `good_slice`, `propXw`, `window`, `An_le`) consume the old
  threshold predicates `CondABC`, `CondDEF` and the structures `Lem22T1`, `Lem22`; migrate their arguments to
  `CondI` and the new `Lem22`, or publish compatibility projections for the inequalities that survive ((d5), (d6),
  `log n ≥ 8`, `ε₂ ≤ 1/2`).

### 2.4 The superset lemma

```
def jbar (X) : ℕ := min X.mbar (X.p - X.s0)
def aSup (X) (j : ℕ) : ℝ := X.w (X.s0 + j) / X.w X.s0 * (P.cD * (n + 1)) ^ (-(j : ℝ) / 2)
def UpsK (X) (k : ℕ) (ω : Ω) : ℝ :=
  2 * Real.exp P.rhow * ∑ J ∈ X.Jbig k,                    -- J ⊆ univ \ S₀, k < J.card ≤ mbar (Dist 1027)
    aSup X J.card * (if X.WJ ω J ≤ P.CW * J.card * Real.log n then Real.exp (X.WJ ω J / 2) else 0)
def qSup (P) (p n : ℕ) : ℝ :=
  2 ^ (-(1 / P.vk)) * (p : ℝ) ^ (1 - 1 / P.vk) * (P.cD * (n + 1)) ^ (-(1 / (2 * P.vk)))
    * Real.sqrt (4 * Real.exp 1 * P.CW * Real.log n)
```
All four statements below take `(hI : CondI P n) (I : P1CoreInputs P n X) (k : ℕ)`.
- `lemSup_a {t : ℝ} (ht1 : 1 ≤ t) (ht2 : t ≤ (Real.log n)^2) (hk : t ≤ (k + 1) * Real.log n) {ω}
  (hω : X.good t ω) : ∑ J ∈ X.Jbig k, X.BF ω J ≤ UpsK X k ω` (`BF ω J = ell ω (S0 ∪ J) / ell ω S0`; this is the
  present `V` when `k = j₁`).
  Proof: (2.2) (first half of `step12`); `nu/(2b+Q) ≤ (1+eps3Star)/2`; `chi2 ≤ WJ + h_n`; exponent
  `≤ WJ/2 + ρ_w/2 + ς_n ≤ WJ/2 + ρ_w + log 2`; the indicator is 1 by (E5′) and `hk`
  (`WJ ≤ 12((s₀+j)(A+1) log n + t) ≤ C_W j log n`).
- `UpsK_nonneg`, `UpsK_measurable` (as `Ups_measurable`).
- `lemSup_b : ∫⁻ ω, ENNReal.ofReal (UpsK X k ω ^ (1 / P.vk)) ∂X.μ
    ≤ ENNReal.ofReal (16 * Real.exp P.rhow * ∑ j ∈ Finset.Ioc k (jbar X), ((j : ℝ) + 1) ^ X.s0 * qSup P X.p n ^ j)`.
  Proof: one `rpow_sum_le`; `SCcritJ` at `R² = C_W j log n` (`R ≤ C_R log n`, remainder `≤ ϱ_n ≤ log 2`); `D3b`; the
  number of `J` of size `j` is `choose (p − s₀) j` by `card_powersetCard` on `univ \ S0` (as inside `lem3_3a`;
  `card_small_sets` counts all sizes up to `j` and is not the right count).
- Scalar facts: `qSup P p n ^ P.vk ≤ C_𝔮 * rNKappa n p P.vk`; `Real.exp s * qSup P p n ≤ (n:ℝ) ^ (-(ϑ/(4ϰ)))` and
  `≤ 1/2` (condition (e), `p ≤ n^A`); `C_𝔮 * rNKappa n p P.vk ≤ 1` and `rNKappa n p P.vk ≤ 1` **directly from (e)**
  and `C_𝔮 ≥ 1` (the bound on `qSup` alone does not give it); keep `inv_sq_le_rN`, `rN_le_env`.
- `lemSup_b' : … ≤ ENNReal.ofReal (16 * Real.exp P.rhow * Ksel X.s0 k * qSup P X.p n ^ (k + 1))` and
  `lemSup_b'' : … ≤ ENNReal.ofReal (32 * Real.exp P.rhow * (n:ℝ) ^ (-(ϑ (k+1)/(4ϰ))))` (`sum_tail_le_Ksel`; `j+1 ≤ e^j`).
- `lemSup_c (Θ : ℝ) (hΘ : 1 ≤ Θ) :
  X.μ {ω | Θ * (C_𝔮 * rNKappa n X.p P.vk) ^ (k + 1) < UpsK X k ω}
    ≤ ENNReal.ofReal (16 * Real.exp P.rhow * Ksel X.s0 k * Θ ^ (-(2/3 : ℝ)))`.

`UpsK` does not depend on `t` and is defined off the good event. Empty index sets give 0.

Density call (Dist): `F2 t := {ω | A_n * UpsK X (j₁ t) ω ≤ exp (-t)}`; for `t` in (2.1),
`μ (F2 t)ᶜ ≤ exp (-t)` by Markov at power `1/ϰ`, `lemSup_b''`, `Cj_th` and `4 C_5 e^{-2t} ≤ e^{-t}`
(`t ≥ 8 log C_5`). In `propXw` (Dist 3111–3127) insert `V ≤ UpsK X j₁` (`lemSup_a`, `t ≤ (j₁+1) log n`) before
using the new `F2`, and at 3146–3160 add the two complement bounds: `7e^{-t} + e^{-t} ≤ 10e^{-t}`. The external
budgets `5e^{-t}`, `10e^{-t}` are unchanged.

### 2.5 Lemma U and the selection core (Select)

**One representation.** The present `P1SelAt` (Select 1054–1172) has its own `Ecal, ell, wt, DS, QS, bb, …`. It is
replaced by a record over the shared row setting, indexed by the same data as the statement:
```
structure P1SelAt (pp : SelPar) (hv : pp.Valid) (n p : ℕ) (S0 : Finset (Fin p)) (m : ℕ)
    (μ : Measure (Data n p)) (bj : Fin p → ℝ) where
  X     : RowSetting (toP1Par pp hv) n (Data n p) μ p S0 m
  core  : P1CoreInputs (toP1Par pp hv) n X
  RS VS NS DelS : Data n p → Finset (Fin p) → ℝ
  notExc   : ∀ D, X.good (Real.log n) D → ¬ Exceptional D
  post_le  : ∀ D, X.good (Real.log n) D → ∀ (E : Finset (Fin p) → Prop) (U : Finset (Finset (Fin p))),
      (∀ S ∈ Omw p m, ¬ E S → S ∈ U) →
      1 - postProbCap D m (fun S _ _ => E S) ≤ ∑ S ∈ U, X.ell D S / X.ell D S0
  signal   : ∀ D, X.good (Real.log n) D → ∀ S j, j ∈ S0 \ S → S.card ≤ m → (S \ S0).card ≤ js pp S0.card →
      (n : ℝ) / 2 * (pp.φ * bj j) ^ 2 ≤ DelS D S
  Q_ge_RS  : ∀ D, X.good (Real.log n) D → ∀ S, RS D S ≤ X.Q D S
  ridge_up : ∀ D, X.good (Real.log n) D → ∀ T, T.Nonempty → T.card ≤ qw pp n →
      X.Q D T ≤ RS D T + (1 + 1 / p1_g0 pp.cψ) * (((n : ℝ) - 1) * X.sy2 D) / ((n : ℝ) + 1)
  pyth     : ∀ D, X.good (Real.log n) D → ∀ S, RS D S = RS D (S ∪ S0) + VS D S
  sqrtV    : ∀ D, X.good (Real.log n) D → ∀ S, Real.sqrt (DelS D S) - Real.sqrt (NS D S) ≤ Real.sqrt (VS D S)
  NS_le_Pe : ∀ D, X.good (Real.log n) D → ∀ S, NS D S ≤ X.Pe D (S ∪ S0)
  VS_nonneg NS_nonneg DelS_nonneg : ∀ D, X.good (Real.log n) D → ∀ S, 0 ≤ …
def P1SelAt.Gn (I : P1SelAt pp hv n p S0 m μ bj) : Set (Data n p) := {D | I.X.good (Real.log n) D}
```
- The extra fields are premised on `X.good (Real.log n) D`, a predicate of the already supplied `X`; `Gn` is derived
  afterwards. `μ, p, S0, m` are those of the statement by typing, so no identification proofs are carried.
- Everything else the present record lists (`prob_Ecal`, `ell_pos`, `ell_def`, `wt_pos`, `DS_pos`, `QS_nonneg`,
  `D2`, `D3a`, `D3b`, `D11`, `DG`, `E1`, `E_mu`, `yc_le`, `bb_eq`, `bb_pos`, `E3`, `S_T`, `N1`, `PR_J`, `D10`,
  `Q_mono`, `WT_empty`, `WJ_meas`, nonnegativity of the row quantities) now comes from `core` and from
  `lem2_1`, `lem2_2` at `t = log n` (probability `7/n`). `gram_E2`, `floor`, `th2_ge`, `S_J`, `PR_S`, `D1Q`, `RS_le`,
  `D5`, `D6`, `SCb`, `SCc`, `WG`, `th2` and the index `varw` are removed.
- **Defined posterior.** `notExc` stays a field: Select 3162, 3224, 3233 need `¬ Exceptional D`, also for the
  HPM/MPM conclusion. Concretely, on `Gn`, `noexc` of `DesFacts` and the positive `sy2` of (E2′) give `¬ excF D`, and
  `Exceptional D → excF D` (immediate, DistInst 135) gives `¬ Exceptional D`. The concrete (D7) of `P1SelInputs.D7` (from Bridge 237–249) is unchanged.
- **Posterior domination.** `post_le` keeps the premise of the present field and of `post_le_of` (SelInst
  252–256): coverage of every bad model in the **size-only** family `P1Sel.Omw p m`. It is stated for the common
  `X.ell`; the instantiation proves it from `post_le_of` and transports `ellr` (SelInst 64–65) to `X.ell` on the good
  event: (E0) gives full retention and the cap for `S0`, (E2′) the positive response scale, `S0 ∈ Omega D` as at
  SelInst 121–126, 686–688; weights and determinants agree by unfolding, and `bbr_eq_mul` (SelInst 150),
  `QSr_eq_QF` (SelResid 422, moved to SelInst) identify scale and quadratic score, so the ratios agree term by term. Accordingly `under_bound` and the sum bound of
  Lemma 3.5 are proved for **all models with `S.card ≤ m`**, not only the capped family $\Omega^w$ of the paper:
  Lemma U has exactly the hypothesis `S.card ≤ m`, the multiplicity count is unchanged, and the paper's sum is the
  smaller one by nonnegativity.
- **Validity.** `toP1Par pp hv` needs `hv : pp.Valid`, so `hv` is an explicit argument of `NII` (it contains
  `CondI (toP1Par pp hv) n`), `Stand`, `P1SelAt`, `P1SelInputs` (`at_n : ∀ n, nIn ≤ n → P1SelAt pp hv n (tr.p n)
  (tr.S0 n) (mbar n) (P n) (fun j => tr.beff n j)`), `P1SelInstantiation` and `selInputsOf` (Bridge 222, 237). `P1SelInstantiation` takes the form
  `∀ (pp : SelPar) (hv : pp.Valid), … Nonempty (P1SelAt pp hv …)`; Bridge 403 constructs `hv` and passes it at 410,
  416, 418. At construction the onset covers `CondI` and the concrete windows (as SelResid 1023–1033), which gives
  the level bounds for Lemma 2.2 at `log n`; the small-set floor is passed through to `signal` (Bridge 415).

**Strong set.** `Jn` is not free: per sample,
`Jn := S0.filter fun j => pp.Cβ * Real.sqrt (Real.log (p * Real.sqrt n) / n) ≤ pp.φ * bj j`, identified with
`Jsel tr pp.φ pp.Cβ n` in the instantiation; `lemU` below takes the scalar inequality. Under `BetaMinAt` after
`nβ`, `Jn = S0`; this replaces the `Jsamp`/`S6` step at Select 3136–3148.

**Proving `signal`** (SelInst; no minimiser theorem needed). Take the projection witness, the padded coefficient
difference `u` and the coordinate identity of `D6_of` (SelResid 553–563, 570–581), so that `DelF D S = ‖X u‖²` with
`u_j = θ*_j` at the missing index. Keep the explicit `w = pad (sd/dcol * u)` and the `E₂(q)` inequality inside
`gramE2_of` (SelResid 615–629, 651–684), with `E₂(q)` from `mkRow_E0`: `‖X u‖² ≥ (n/2) Var(wᵀζ)`. Since the fitted
coefficient at `j` vanishes and `dcol > 0`, `|w_j| = |β_j| sd_j = bj j`. Apply `floor_of` (SelInst 535–570) at
`J = S \ S0`: `Var(wᵀζ) ≥ φ² w_j²`. The constructor of the record must receive the `SmallSetFloorKappa` hypothesis
(`selResid_at` does not take it now). `ridge_up` is `D1_lower` (DetFacts 433) at `g₀` with `FW` from `mkRow_E0`;
`Q_ge_RS` is `D1_upper` (DetFacts 413); `pyth`, `NS_le_Pe` are `proj_nested_pyth`; `sqrtV` is `sqrtV_of`.

```
lemma lemU (hv : pp.Valid) (hS : Stand pp hv n p S0 m) (I : P1SelAt pp hv n p S0 m μ bj) {D} (hD : D ∈ I.Gn)
    {S : Finset (Fin p)} (hSm : S.card ≤ m) {j : Fin p} (hj : j ∈ S0 \ S)
    (hjJ : pp.Cβ * Real.sqrt (Real.log (p * Real.sqrt n) / n) ≤ pp.φ * bj j)
    (hJ' : (S \ S0).card ≤ js pp S0.card) :
    I.X.ell D S / I.X.ell D (S ∪ S0) ≤ (n : ℝ) ^ (-(2 : ℝ))
```
Scalar steps: `DelS ≥ 4c log n` (`c = cc pp = C_β²/16`; `log(p√n) ≥ ½ log n`);
`NS ≤ Pe ≤ 8ϰ(A(s₀+j_*)+1) log n + 32(s₀+j_*) + 1 ≤ 4ϰC_* log n ≤ c log n`
(`4C_* − 8(A(s₀+j_*)+1) = 20s₀ + 4A(j_*−2s₀) + 12 log(j_*+1) + 4 ≥ 4(s₀+j_*)` from `js_ge`; `log n ≥ 9`);
`VS ≥ c log n`; `Q S − Q (S∪S₀) ≥ c log n − ρ_u ≥ 0`; `2b + Q (S∪S₀) ≤ 2N` (`Qmono`, `D4`, (E1′), (E2′), (d5));
`ν log(1 + x) ≥ (n/4) min(x, 1)`; `min((c log n − ρ_u)/8, n/4) ≥ (s₀(A+1)+2) log n`; weights and determinants
`≤ n^{s₀(A+1)}` (`D2c`, `D3a`). The two margins are the present `four_vk_Cst_lt` and `signal_const_lt` (Select 403,
407), retargeted from `ccp` to `cc` through `c0_le_c0max` and `c0max_lt_cc`.

**Assembly.** `under_bound`: for `𝒰 := {S : S.card ≤ m ∧ (S₀ \ S) ∩ Jn ≠ ∅}`, on `Gn`,
`∑_{S∈𝒰} ell S / ell S₀ ≤ 2^{s₀} n^{-2} (1 + UpsK 0) + 2^{s₀} (2p)^{s₀}(n+1)^{s₀/2} UpsK j_*`. `super_bound` now uses
the pointwise `lem3_2` (Select 3083); with the sum-form `lemSup_a`, first inject the filtered models into the
increments `X.Jbig 0`, enlarge the `BF` sum by nonnegativity, then apply `lemSup_a`; keep the empty-increment term
(the 1) separate. Tail of `Zn`: `lemSup_c` at `k = j_*` and the present exponent computation of `lem3_5_tail`
(which keeps `log_rN`).

**Witnesses (arity changes).** The tail constant contains `exp ρ_w`, `ρ_w = p1_rhow cψ κbar` (Defs 27), and `C_𝔮`
contains `s`. So `ThetaEps` and `Keps` (Select 2931–2937) take `κbar` and `cψ`:
```
def ThetaEps (ε : ℝ) (s : ℕ) (A cψ κbar varkappa : ℝ) : ℝ :=
  max 1 ((48 * Real.exp (p1_rhow cψ κbar) * KselMax s A varkappa / ε) ^ (3/2 : ℝ))
def Keps (ε : ℝ) (s : ℕ) (A cψ κbar varkappa : ℝ) : ℝ :=
  2 ^ s * (1 + Θ * C_𝔮 + Θ) + Θ * C_𝔮          -- Θ := ThetaEps …, C_𝔮 := p1_Cq s A cψ varkappa
```
One `Keps` serves both clauses (the paper does the same). It is chosen after `κbar` and before `c_w` (Bridge
350–356 binds both parameters before the witness and `cw` after it). Update `tail_le_third`, `bad_prob`,
`good_bound`, `cor2g_part1_select_reduced`, and every use in `Bridge.cor2g_part1_select_impl_of_inst` (397;
431–505). The `s = 0` branch (Bridge 345–346) and the full range `ε > 0` stay; the two public wrappers called at
Proof 51, 101 keep their types. `Gn` has probability `≥ 1 − 7/n`, so the onset uses `⌈21/ε⌉`.

## 3. The `n ≥ n_*` conditions

All are inequalities in `n` alone, with parameters `(s, A, L, c_ψ, κ̄, K, ϰ, c_w)`. None contains `p`, `s₀`, `m̄` or
`t`: uniformity over `2 ≤ p ≤ n^A`, `s₀ ≤ s`, `s ≤ m̄ ≤ c_w log n`, `1 ≤ t ≤ (log n)²` is built into the sequences
(`δ_n` uses `log(9n^A)`; `ε_1^*`, `ε_2^*` are the values at `t = (log n)²`, and `ε_i ≤ ε_i^*`). The onset `n_c` of A4,
A5, (R2) at the window `c_w + s` is separate and depends on the sequence of laws, as now. (The frozen `exists_nA`, DistInst 797–812,
takes the window constant `cw + s + 1`; its conclusion already serves the signed theorems. To match the paper's
`c_w + s` literally, use `c := P.cw + P.s` with the floor inequality at DistInst 835–838. Either is acceptable.)

| Condition | Used in | Holds eventually because |
|---|---|---|
| (a) `n ≥ max{e⁸, 2s}`, `c_w log n ≥ s`, `q ≥ max{1, s}` | (E0), cap | — |
| (b) `δ_n ≤ min{1/8, 1/K}`, `640K⁴(log n)² ≤ n` | E3, PR, (N1′), (N2′) | `δ_n ≍ log n/√n` |
| (c) `ϱ_n := 24b³C_R³(log n)³/√n ≤ log 2` (implies `16 b C_R log n ≤ √n`) | SC(b), SC(c) | log power over `√n` |
| (d1) `ε_1^* + 3(s+1)C_N(log n)²/N ≤ 1/2` | (E2′) | same |
| (d2) `ε_2^* ≤ 1/2` | (E3′) | `q ≤ (c_w+s) log n` |
| (d3) `h_n ≤ 1` | (N2′), Lemma U | `δ_n(log n)² → 0` |
| (d4) `ς_n := ½ε₃(ρ_w + C_R²(log n)²) + ½(1+ε₃)h_n ≤ log 2` | Sup(a) | `ε₃(log n)² → 0` |
| (d5) `b̄ + B + N(1+ε_1^*) ≤ 2N` | §2.5, Lemma U | — |
| (d6) `(log n)² ≤ 8n/Λ`, `C_v log n ≤ √n` | §2.5, §2.6 | — |
| (e) `e^s C_𝔮^{1/ϰ}(log n)^{1/2} ≤ n^{3ϑ/(4ϰ)}`, `n^{ϑ/(4ϰ)} ≥ 2` | Sup(b); `r_{n,ϰ} ≤ 1` | `ϑ > 0` |
| (II-1) `log n ≥ 9`, `ρ_u ≤ 48 log n`, `n/4 ≥ (s(A+1)+2) log n` | Lemma U | — |
| (II-2) `2^{1.5s} C_𝔮^{j_*+1}(log n)^{ϰj_*/2} n^{-ϑ} ≤ 1` for each `1 ≤ s₀ ≤ s` | Lemma 3.5 tail | finitely many `j_*(s₀)` |

`n_I` = `CondI`: (a)–(e); the radius bound in (c) uses (c) **and** `n ≥ e⁸` from (a). `eps3Star n` is defined
with `eps2 n ((log n)^2)` (the present `eps3` is level-dependent, Dist 271). `NII pp hv n` carries `CondI (toP1Par pp hv) n`, the three
scalar bounds (II-1), and (II-2) stated `∀ s0 ∈ Finset.Icc 1 pp.s`; it no longer depends on `φ` or `C_β`. Level facts used with (2.1)
only: `t ≥ 16`, `s log n ≤ t`, `(s₀+1) log n ≤ 2t`, `n^{(A+1)s₀} ≤ e^t`, `t ≥ 8 log C_5`.

## 4. Files, imports and parallel work split

### 4.1 One file per declaration

Present imports (checked): Defs ← Statement; Tools, Thresholds, Dist, Select ← Defs; Bridge ← CapPosterior,
DetFacts, GenericProb, Thresholds, Tools, Dist, Select; DistInst, SelInst ← Bridge; PostResid ← DistInst;
SelResid ← SelInst, DistInst. Proposed graph (new files in bold; a file imports what is listed):

```text
Defs       → Statement
Base       → Defs
Thresholds → Base
Tools      → Defs, Probability.Gaussian, Design.LDes, Design.BR
Adapters   → Tools, GenericProb, DetFacts
Core       → Base, Thresholds, Posterior.ClosedForm
Dist       → Core, Hellinger.Reduction, Posterior.ClosedForm
Select     → Core, Posterior.ClosedForm
RowInst    → Core, Adapters, Tools, DetFacts, LinAlg.Spectral
Bridge     → Adapters, Thresholds, Dist, Select, CapPosterior, DetFacts, GenericProb
DistInst   → Bridge, RowInst
SelInst    → Bridge, RowInst
PostResid  → DistInst, Posterior.GaussInt
SelResid   → SelInst
Proof      → Statement, PostResid, SelResid, Part2.Bridge
```
One topological order: Defs, Base, Thresholds, Tools, Adapters, Core, RowInst, Dist, Select, Bridge, DistInst,
SelInst, PostResid, SelResid, Proof. RowInst has no path to Bridge, DistInst, SelInst or Select.

| File | Declarations it owns |
|---|---|
| Defs | scalar constants `p1_*`: NEW `p1_CW`, `p1_Cq` ($C_{\mathfrak q}$), `p1_rhou`; RESTATED `p1_CR`; REMOVED `p1_lam`, `p1_Gamma`, `p1_vkbar`, `p1_CA`, `p1_CqSel` |
| **Base** | the parameter **types** `P1Par` (with its constant accessors, now Dist 43–251, without `lam`, `Gam`), `SelPar`, `SelPar.Valid` (now Select 37–62) and `toP1Par` (now SelResid 379); the sequences `q, dn, j1, eps1, eps2, eps3Star, Del, hn, sig, rho, qSup`; the **definition** of `CondI`; the `Ksel` family and `sum_tail_le_Ksel` (now Select 151–253); one `rpow_sum_le` |
| Thresholds | positivity and identities of the constants; envelopes of the sequences; `exists_nI : ∃ nI, ∀ n ≥ nI, CondI P n` (now `Dist.exists_nI`, used at Dist 3210 and by the new `exists_nII`); rate helpers |
| Tools | NEW `lemSC_net_tail`, `lemSC_crit_mgf`, the orthogonality lemma and the equality (1.1) on explicit score sums; everything it has now |
| **Adapters** | the whole `WaveOne` section of Bridge 56–192, in the namespace `P1Bridge`: `lemBHyp_holds`, `sphereNetHyp_holds` with its four local lemmas (85, 91, 98, 102), `corrPosDefHyp_of_cp` |
| **Core** | `RowSetting`, its accessors and `s0, b, nu, ell, Omw, xd, BF, Jbig, jbar`, `mem_Jbig`; row-only `DesFacts`; `P1CoreInputs`; `N1`, `ST`, `good`, `lem2_1`, `Lem22`, `lem2_2`, `lem2_2_E4`; `K11`, `ell_pos`, `log_ell`, `nu_eq`, `BF_pos`, `D11` (ratio form); `aSup`, `UpsK`, `UpsK_nonneg`, `UpsK_measurable`, `lemSup_a/b/b'/b''/c` |
| Dist | `RedSetting`, `piw`, `GS`, `P1DistInputs` (with `D8`); `step4`, `An_le`, new `step5`; `far*`, `good_slice`, `propXw`, `window`, `cor2g_part1_dist_reduced` |
| Select | `js, Cst, c0max, cc` and their comparisons; `NII`, `exists_nII`; `Stand`; `P1SelAt`, `P1SelInputs`; `lemU`; `under_bound`, `super_bound`, `lem3_5_tail`, `log_rN` and the rate helpers; `KselMax`, `ThetaEps`, `Keps`; `cor2g_part1_select_reduced` |
| **RowInst** | the concrete row quantities (now DistInst 66–140) and their lemmas (238–560), `wF_D3b/c/d` (562–580), `Bb_conc`, `Bc_conc` (604, 625), `delta_nonneg_of_E3` (643), `PRT_of`, `PRJ_of`, `D10F`, `exists_nA` (797); `mkRow`; the `WTF/WJF` corollary of (1.1); `coreInputs_mkRow`; `mkRow_E0` |
| Bridge | the theorem-specific constructors `mkP1Par`, `mkSelPar` (now 197, 343), scale transfers, `P1DistInstantiation`, `P1SelInstantiation`, `selInputsOf`, the two `…_impl_of_inst` |
| DistInst | `mkRed` (extending `mkRow`), `PostFacts`, `P1DistPostResidual`, `inputs_mkRed`, `p1DistInstantiation_of_residual` |
| PostResid | as now (`cor2g_part1_dist_uncond`, PostResid 1277) |
| SelInst | `post_le_of` and its transport to `X.ell`; `floor_of`; the concrete selection helpers now in SelResid: `NSF`, `DelF` (359, 366), `ycV_eq_smul`, `Qscore_smul`, `QSr_eq_QF`, `RSr_eq`, … `sqrtV_of` (410–484), and the coordinate and `E₂` arguments of 546–684; the constructors of `signal`, `ridge_up`, `NS_le_Pe`; the residual interface |
| SelResid | elimination of the residual and onset; `cor2g_part1_select_uncond` (SelResid 1040); no import of DistInst |

### 4.2 Tracks and release order

| Track | Files | Work | Prerequisites | Rough size |
|---|---|---|---|---|
| **T** | Tools | SC(b), SC(c) by Route B, raw (1.1) | none (released) | +250–350 new |
| **B** | Defs, Base, Thresholds, Adapters; the *signatures* of `RowSetting`, `DesFacts`, `P1CoreInputs`, `Lem22`, `mkRow`, `mkRow_E0` | relocation of parameters and shared definitions; new constants and sequences; `CondI`, `exists_nI`; extraction of `WaveOne`; **freeze of the signatures of §2.2–§2.3**, after the elaboration check of §7 | none; can start now | mostly relocation; +150–250 new threshold proofs |
| **C** | Core | `good`, `lem2_1`, `lem2_2`, `lem2_2_E4`; the shared `D11` and weights; the superset lemma | B's published signatures | 500–700 relocated and adapted; +450–600 new |
| **D** | Dist; the **density half of Bridge** | draw layer; new `step5`; migration of `far*`, `good_slice`, `propXw`, `window`; the Bridge existential of §2.2 | the statements of C | net about −450 |
| **S** | Select; the **selection half of Bridge** | `P1SelAt` of §2.5; `NII`; `lemU`; `under_bound`, `super_bound`; witnesses; the Bridge call | the statements of C for Select; for its Bridge edits, also D's exported declarations | +700–900 for about −2,300 |
| **R** | RowInst | `mkRow`, `coreInputs_mkRow`, `mkRow_E0`, the SC instances, the `WTF/WJF` corollary | B's signatures, T's statements, Adapters | +250–400, partly relocated |
| **D′** | DistInst, PostResid | `mkRed` on `mkRow`; `inputs_mkRed`; residual closure | R, D, Bridge | small |
| **I** | SelInst, SelResid | helpers moved from SelResid; `signal`, `ridge_up`, `NS_le_Pe`, `post_le` transport; closure | R, S, Bridge | +250–350 for about −800 |
| **F** | Proof, scripts | the two public wrappers; byte comparison of `Statement.lean` (blob `ec25595f…`) and `Proof.lean` (blob `4e0aec1b…`) with the tag; `check.sh` FINAL | D′, I | ≈ 0 |

Release order (the reviewer's): T and B now. After B publishes the corrected `Lem22`, the row inputs and the
constructor signatures, C. D and S consume C's statements independently; R works from B, T and Adapters. Bridge
is integrated once both abstract modules export their declarations (density edits by D, selection edits by S).
Then D′ and I; then F.

## 5. What does not change

- The eight headers of `Cor2G/Proof.lean`, `Statement.lean`, and every witness a header binds: `p1_cH`, `p1_M0`
  (Part I(i)); `p1_CselKappa`, `p1_c0Sel`, `p1_CstarSel`, `j0kappa` (Part I(ii)).
- All density constants keep their values: `C_j, C_N, C_d, C_P, C_x, Λ, C_Q, b̄, C_β', C_v, C_X, C_⋆, C_5, M_{0⋆},
  ρ_w, g_0, c_D, M_E, M_C, B`.
- Part II and its Lean. Lemma B(b) keeps 640.

New constants: `C_W := 12((s+1)(A+1)+1)`; `C_𝔮 := (4eC_W)^{ϰ/2}/(2√c_D)` (replaces `p1_CqSel`);
`ρ_u := 2(1+1/g₀)(M_E+1)`. Changed: `C_R := (C_W(c_w+s+1))^{1/2}` (was `(48((c_w+s)(A+2)+1))^{1/2}`). It is absent
from the witnesses `c_H, M_0, C_sel, K_ε`; it occurs in the thresholds, in (E0) (`WT ≤ C_R²(log n)²`), in the
projection bound (2.3) through `h_n`, and in the radius check of the superset lemma.

## 6. Existing Lean lemmas that remain valid as stronger statements

- `lemSC_tail`: no longer cited by the paper. It may stay as an unused theorem (it needs its old radius
  hypothesis `R0 ≤ √n/(6b³)` and `lemSC_trunc_mgf`). Do **not** build the event on it: the two-family event gives
  `9e^{-t}`, `9/n`, `27/ε`, not the `7e^{-t}`, `7/n`, `21/ε` of the paper's Lemmas 2.1, 3.1 and §3.5.
- `lemSC_trunc_mgf`: feeds Route B of §2.1 (with the binder `hvk : 1 ≤ ϰ` in the new lemma). `measurable_scoreSum`
  stays in any case (`WJF_meas` uses it).
- `lemPR`, `lemPR_full`: used as stated; the additive forms come from (2.3).
- `gamma_upper`, `gamma_lower`, `chi_tail`: statements unchanged.
- `Ksel`, `Ksel_le`, `sum_tail_le_Ksel`, `rpow_sum_le`, `card_small_sets`, `card_undJ`, `D11`, `step4`, `An_le`.

## 7. Points to check when formalising

- `lemSup_a` needs `t ≤ (k+1) log n`. The calls are `k = j₁(t)` (density) and `t = log n`, `k ∈ {0, j_*}`.
- `ℱ₂` is an event of the rows alone.
- (E2′) on the full range is what makes the posterior defined on `𝒢_n`; it replaces (S2), (S3).
- Lemma U uses the weak floor `g₀` on `D = S ∪ S₀` (nonempty as `s₀ ≥ 1`; `|D| ≤ m̄ + s ≤ q`), never `Nφ₀²`.
- `K_ε`, `Θ_ε` are built before `c_w`; `C_R` (which contains `c_w`) is absent from every witness (it enters (E0),
  `h_n` and the radius check).
- Encoding to confirm at track B's first compile, before the freeze: `μ, p, S0, mbar` as indices of `RowSetting`
  with the accessor pattern of §2.2. The v4 re-check sees no dependent-type obstruction. B's elaboration check
  should cover one dependent finset (`X.S0 : Finset (Fin X.p)`), one measure expression (`I.X.μ`), and both the
  row and the extended constructors. In migrated density lemmas use `X.toRowSetting` explicitly where parent dot
  notation fails, and `I.core` for the proof fields of the nested input record. If the check fails, B reports
  before C, D, S, R start.

## 8. Inventory by frozen location

From `REVIEW_LEAN_SKETCH.md` finding 9 (reported by the reviewer; I spot-checked only the items listed at the top).
Name qualifications: `Dist.lem2_1` is `SmcBvs.Cor2G.RedSetting.lem2_1`; `good_compl_le` is
`SmcBvs.Cor2G.P1SelResid.good_compl_le`; `gram_E2` is a record field (proof `gramE2_of`); `Qmono` is the density
field, `Q_mono` its selection counterpart.

| Frozen location | Disposition |
|---|---|
| Defs 29–31, 74–100; Thresholds 57–105, 289, 515–555 | Remove `p1_lam`, `p1_Gamma`, `p1_vkbar`, `p1_CA` and their identities and limits. Keep `bSC`, `p1_Cj`, the signed witnesses, `j0kappa`, the rate and envelope helpers. Restate `p1_CR`; replace `p1_CqSel` and its positivity. |
| Dist 252–724, 942–1126, 1129–1916 | Keep `q, dn, j1, eps1, eps2` and the uniform-delta arithmetic. Restate `eps3` (→ `eps3Star`), `Dn`, `CR_sq`, onset and level facts. Replace `om, vkn, lam2` and the predicates `SCbTail`, `SCcMom`. Migrate `RedSetting`, `DesFacts`, `P1DistInputs` (§2.2). Restate `xd, ST, good, xd_pos, radius_le, S_block, geom_S, Wbound_le, Lem22T1, Lem22`. Remove `SJ`. Keep `N1` and the union, cap and nonnegativity helpers. |
| Dist 1917–2701, 2702–3306 | Keep `K11, An, V, D11, ell_pos, log_ell, nu_eq, BF_pos`, the normalisation lemmas and Step 4 (moving the row-only ones). Remove `Kj, lr, R0j`, the BF powers and `step3`. Restate `F2`, `step5`. Migrate the consumers named in §2.3. Keep the (D9) lemmas and `BadX`. |
| Select 34–1046, 1047–1721 | Keep `js, Cst, c0max, cc, js_ge`, the signed constant comparisons, the `Ksel` family. Replace the moving-power and perturbation definitions and envelopes and `ccp`; retarget the margin lemmas `four_vk_Cst_lt`, `signal_const_lt` to `cc` (via `c0_le_c0max`, `c0max_lt_cc`). Move `SelPar`, `SelPar.Valid` and the `Ksel` family to Base. Merge `qw, del, xd, aj, qn` with the core quantities. Restate `NII, ev_NII, exists_nII, Stand, Gn, P1SelAt, P1SelInputs`. `supJ`, `mem_supJ` give way to `X.Jbig` (Dist 1027) and its membership lemma; keep the cap and multiplicity facts; `undJ`, `card_undJ`, `card_small_sets` may stay as library facts. |
| Select 1722–3252 | Merge the truncation and power-sum helpers; restate measurability for `UpsK`; keep `log_rN, rN_pos, inv_sq_le_rN, rN_le_env, KselMax, Ksel_le_max`. Retarget `BF, D11c, Zn, tailEv, bad_prob, good_bound, under_bound, super_bound` and the reduced theorem. Keep the exponent argument of `lem3_5_tail`; replace its moving-power premise and tail constant. |
| DistInst, SelInst, SelResid, PostResid, Bridge | Replace `SCbT_of`, `SCcJ_of`; remove `SCbJ_of`; add the score comparison. Keep `WJF_meas, WTF_empty, D10F, PRT_of, PRJ_of, exists_nA`. Split `inputs_mkRed`. Merge `CoreIn, good_unfold, good_compl_le, tier1_part, coreIn_Xr`. Remove `WGF, WGF_nonneg, SCbG_of` and the old conditional PR field. Keep `NSF, DelF, RSr, VSr, QSr_eq_QF, sqrtV_of, post_le_of, D11_of`. Restate `SelResid, p1SelAtOfResid, selResid_at` and their closures. Keep the draw and affine-transfer mathematics and the two public endpoints. |
| CapPosterior, DetFacts, GenericProb, Proof, Part II | Keep. Part II imports no `Part1/*`; it uses shared code (`hCP.memLp_candRes`, `gamma_bounds`). |

## 9. Budget and final verification

- The earlier "1,300–1,900 lines written" did not separate relocation from new proof and did not count the
  layer split. Revised rough picture: new proofs about 1,700–2,400 (T 250–350, thresholds 150–250, superset
  450–600, selection 700–900, `signal` and the other new instances 250–350, minus overlap), plus about 1,200–1,600
  relocated lines (good event, row setting, row instantiation) and the migration of the density consumers.
  Net change in `Part1/` still about −1,200 to −1,900. These are judgments from spans; the Lean pod should
  re-estimate after freezing the signatures of track B.
- Deletions must be reported by surviving callers (e.g. Route A's removal of `lemSC_trunc_mgf` is not −243:
  `measurable_scoreSum` stays, and `lemSC_tail` calls the old moment).
- Final check: `Lean/scripts/statement_guard.sh` lists the six ThmD/ThmS mains against `lean-thm2-original`; for
  this work compare `Cor2G/Statement.lean` and `Cor2G/Proof.lean` directly with the tag `lean-cor2g-original`
  (byte-identical files suffice). `Lean/scripts/check.sh` in FINAL mode audits the axioms of all eight Cor2G
  mains. Neither script has been run for this note.
