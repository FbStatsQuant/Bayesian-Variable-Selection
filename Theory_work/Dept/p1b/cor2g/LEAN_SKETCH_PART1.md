# Corollary 2G, Part I: Lean delta and Lean sketch for commit 2 (R1–R3)

Lead theorist, 2026-12-09, **v3.1** (v3 + the review response of §0). Paper text: `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex` in the working
tree (commit 2 = commit 1 + R1–R3 + the fixes of `REVIEW_C1_PART1.md` and `REVIEW_C2_LINECHECK.md`); `R_draft.tex`
is the earlier unit form. Lean names and spans are those of `LEAN_MAP.md` (tree at tag `lean-cor2g-original`).
This pod edits nothing under `Lean/`. Lean signatures are sketches in the style of the present files; they have
not been compiled.

v3 answers `REVIEW_LEAN_SKETCH.md` (Astra, on v1: six blocking findings on the module split, the selection
interface and the witness arities). Its facts about the frozen tree that I spot-checked myself: `RedSetting`
takes the draw type `Dr` and `DesFacts.D8` quantifies over draws (Dist 964, 1049, 3171); `good` uses the
level-specific `deltaE3 … t` (Dist 1149); `ThetaEps`/`Keps` take `(ε s A ϰ)`/`(ε s A cψ ϰ)` (Select 2931–2937);
`TS.chi_trunc`, `floor_of`, `D6_of`, `gramE2_of`, `D1_upper`, `D1_lower`, `proj_nested_pyth` exist; the import
order is Defs → {Tools, Thresholds, Dist, Select} → Bridge → {DistInst, SelInst} → {PostResid, SelResid}. The
rest of that review's inventory (§8) is taken over as reported, not re-verified by me.

Order: §0 review response; §1 LEAN-DELTA; §2 the new lemmas, as Lean should prove them; §3 the `n ≥ n_*`
conditions; §4 layering and parallel work split; §5 what does not change; §6 existing lemmas that stay; §7 points
to check; §8 inventory by frozen location; §9 budget and final verification.

## 0. Review response (`REVIEW_LEAN_SKETCH.md`, on v1 at `0ef12105`)

Every blocking finding is resolved by a change of this note; none is dismissed as inapplicable. Nothing here has
been compiled, so "resolved" means the note now states an interface that does not have the reported defect.

| # | Finding | Status | Where, and what changed |
|---|---|---|---|
| 1 | BLOCKING. A core record cut at `sy2_eq` still needs posterior draws: `RedSetting` takes `Dr`, `des` returns `DesFacts` with `D8` over draws | Resolved | §2.2. The data and the proofs are both split: `RowSetting`/`RowDesFacts`/`P1CoreInputs` (no `Dr`, no `D8`) and a draw layer (`RedSetting`, `DesFacts` = row facts + `D8`, `P1DistInputs`). One concrete row constructor and one proof of its inputs; `inputs_mkRed` = that proof + `PostFacts`; `window` takes `D8` from the draw layer. |
| 2 | BLOCKING. Import cycles in the split; no link from the core Bayes factors to `P1SelAt` | Resolved | §4: a Base layer below Core holds `P1Par`, `toP1Par`, the row definitions, `supJ`, the `Ksel` family, `sum_tail_le_Ksel`, one `rpow_sum_le`; a RowInst layer sits below DistInst and SelInst; the shared signatures are frozen first (track B). §2.5 "Interface": `P1SelAt` is rebuilt on the row setting, or an explicit adapter supplies the BF identity, equality of measures, the good event at `log n`, the same `UpsK` and the cap inclusion of `post_le`. |
| 3 | BLOCKING. The selection witness changes arity (`exp ρ_w` needs `κbar`; `C_𝔮` needs `s`), and Bridge hard-codes the call | Resolved | §2.5 "Witnesses": new `ThetaEps (ε s A cψ κbar ϰ)`, `Keps (ε s A cψ κbar ϰ)`, one `Keps` for both clauses, chosen after `κbar` and before `c_w`; the declarations to update are listed (`tail_le_third`, `bad_prob`, `good_bound`, `cor2g_part1_select_reduced`, Bridge 397 and 431–505). §1.3, row "§3.5", is marked RESTATED for this reason. |
| 4 | BLOCKING. Lemma U: `Jn` was free; `signal` must be instantiable and keep the missing coordinate | Resolved | §2.5: `Jn` is the explicit filter of `S0` (or the scalar inequality, as in the stated `lemU`); every field is `∀ D ∈ Gn I`; `(n : ℝ)/2`; both `S.card ≤ m` and `(S \ S0).card ≤ js …` are kept. "Proving `signal`" follows the reviewer's recipe (projection witness and coordinate identity of `D6_of`, explicit `w` and the `E₂(q)` step of `gramE2_of`, then `floor_of`); `ridge_up` from `D1_lower` with (WF), `Q_ge_RS` from `D1_upper`, `NS_le_Pe` from `proj_nested_pyth`; `under_bound`, `super_bound` reworked for the sum form; `BetaMinAt` identifies `Jn = S0`. |
| 5 | BLOCKING. The good event must keep the level-specific design tolerance; quantifiers of Lemma 2.2 to be pinned | Resolved | §2.3: `good t` uses `deltaE3 … t` (the v1 text had `δ_n`; that was my error, the paper has $\mathcal E_3(q,t)$); (E3′) only for `S0 ⊆ S`, `S.card ≤ q`; ranges bound in (N2′), (E5′); the chain `Pe ≤ WT + h_n ≤ C_N(…)`; `0 < b`, `2b ≤ b̄`; empty sets; the consequence `nu/(2b+Q) ≤ (1+eps3Star)/2`; the density consumers to migrate; `propXw` inserts `V ≤ UpsK` and adds the two complements. |
| 6 | BLOCKING. The optional two-family route gives `9e^{-t}`, `9/n`, `27/ε`, not the paper's bounds | Resolved | §6: the option is withdrawn. `lemSC_tail` may stay only as an unused theorem. |
| 7 | Non-blocking. SC(c) from `lemSC_trunc_mgf` is valid | Taken | §2.1: binder `hvk : 1 ≤ ϰ`; `SphereNetHyp.half`; Route A helper `TS.chi_trunc`; hints for (1.1). Track T can start at once. |
| 8 | Non-blocking. Complete the superset signatures and the threshold table | Taken | §2.4: common binders, `jbar`, count by `card_powersetCard`, exported measurability, nonnegativity and both moment forms, `C_𝔮 r ≤ 1` from (e). §3: `eps3Star`, the form of `NII`, radius from (c) and (a). |
| 9 | Non-blocking. Declaration inventory and labels | Taken | §1 rows corrected (`lem3_1_prob` RESTATED, `lemSC_trunc_mgf` KEPT under Route B, qualified names); §8 reproduces the reviewer's inventory by frozen location. |
| 10 | Non-blocking. Line budget and final verification | Taken | §9: relocation separated from new proof (about 1,700–2,400 new, 1,200–1,600 relocated); compare `Statement.lean` and `Proof.lean` with the tag directly; `check.sh` FINAL. |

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
| (D3), (D4), (D7), (D11) | `sum_wPrior_subsets_eq_one`, `wPrior_div_le_pow`; D4 at DistInst 495–516; `hpmCap_mpmCap_of_half`, `cor2g_part1_pip_det`; `D11` | DetFacts, DistInst, CapPosterior, Dist | KEPT | same labels |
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
| Lemma 3.3(b) | `log_rN`, `log_qn`, `log_Cq`, `log_CqrN_le`, `lem3_3b`, `CqrN_le` | Select 1939–2158 | REMOVED: replaced by $\mathfrak q_n^{ϰ}\le C_𝔮r_{n,ϰ}$ (two lines). `rN_pos`, `rN_le_one`, `inv_sq_le_rN` KEPT (re-proved from (e)) | Sup(b), "The base" |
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

(c) NEW `lemSC_crit_mgf`. Hypotheses as `lemSC_trunc_mgf` up to `hDq`, then
```
(hd : 1 ≤ d) (hvk : 1 ≤ varkappa) {R : ℝ} (hR0 : 0 ≤ R) (hRd : 4 * (d : ℝ) ≤ R ^ 2)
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

(1.1) NEW, small. For `IsWhitenedBlock tr n Dset.card Dset Λ` and `… Λ'` on the same `Dset`:
`scoreSum … Λ' D = O *ᵥ scoreSum … Λ D` with `O` orthogonal (`O = Λ' Λ⁻¹`, `O Oᵀ = Λ' Corr(x_D) Λ'ᵀ = 1`). Form
used: for disjoint `J`, `S₀`: `‖W_{S₀∪J ∣ S₀}‖² ≤ ‖W_{S₀∪J}‖²`, because `(u_{S₀}, u_{S₀∪J∣S₀})` is a whitened block of
full dimension in `S₀ ∪ J` (`stackBlock_dim`, `stackBlock_whitened`; reindex the square map by `Dset.equivFin`;
`eval_stack_left/right` and the componentwise score equalities are in `lemPR`). It must hold for every data
set, empty components included.

### 2.2 Settings and inputs: a row layer and a draw layer

`RedSetting` takes the draw type and `DesFacts` contains (D8), a statement about draws, so the shared part cannot
be a prefix of `P1DistInputs`. Split both the data and the proofs:

- **Row layer** (no `Dr`): `RowSetting P n Ω` with `μ, p, S0, mbar, hp2`, the row quantities (`w, Dd, Q, sy2, sE,
  eb, e2, mu2, th2, Pe, Lk, cr, eMe, ctr, WT, WJ, chi2, E3, exc`), and the derived `s0, b, nu, ell, BF, Omw, Jbig`.
  `RowDesFacts` = `DesFacts` without `D8` (`noexc`, `DG`, `D10`, `E`, `C`, `PRT`, `PRJ` and the cap fact).
  `P1CoreInputs` = the fields of `P1DistInputs` from `E3prob` to `sy2_eq`, with `des` returning `RowDesFacts` and
  with the three changes below.
- **Draw layer** (density only): `RedSetting` extends `RowSetting` by `Dr`, `post`, `mdl, vD, chiD, GS, muErr, dH`;
  `DesFacts` = `RowDesFacts` + `D8`; `P1DistInputs` = `P1CoreInputs` + `post_out … dH_nn`. `window` (Dist 3171) takes
  `D8` from this projection.
- One concrete constructor of the row setting on `Ω = Data n p` and one proof of `P1CoreInputs` for it (from the
  design, residual and score hypotheses); `inputs_mkRed` = that proof + `PostFacts` (`postFacts_holds` unchanged).
  Selection uses the same concrete row setting, so `CoreIn`, `good_unfold`, `good_compl_le`, `tier1_part`,
  `coreIn_Xr` and the `Unit` draw space of SelResid go.

In `P1CoreInputs`, replace `SCbT`, `SCbJ`, `SCcJ` by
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
$\mathsf W_{J\mid S_0}$ in the paper, not the full score `WT ω J`.) The concrete side replaces `SCbT_of`, `SCcJ_of`,
drops `SCbJ_of`, and adds the comparison; `WJF_meas`, `WTF_empty`, `D10F`, `PRT_of`, `PRJ_of`, `exists_nA` stay.

### 2.3 Good event, Lemmas 2.1 and 2.2

- The event keeps the **level-specific** design clause, as in the paper ($\mathcal E_3(q,t)$) and in the present
  `good`: `good t ω := X.E3 (deltaE3 P.L n X.p (P.q n) t) ω ∧ X.N1 t ω ∧ X.ST t ω`, with
  `ST t ω := ∀ T, 1 ≤ T.card → T.card ≤ P.q n → X.WT ω T ≤ 8 * P.vk * xd T.card t` and
  `xd d t := d * (Real.log (5 * X.p) + 1) + t`. `SJ` leaves the event. Uniform design consequences come from
  `deltaE3_le` and `E3mono`, as now.
- `lem2_1 : 1 ≤ t → t ≤ (Real.log n)^2 → X.μ {ω | ¬ X.good t ω} ≤ ENNReal.ofReal (7 * Real.exp (-t))`.
  Count `1 + 4 + 2/(e−1)`: the `5^d` of `SCnetT` cancels against `exp(−d log(5p))`, and the factor 2 is
  `e^{ϱ_n} ≤ 2` (condition (c)); `xd d t ≤ C_R²(log n)²/12`, so `√(2 xd) ≤ C_R log n ≤ √n/(4b)` and
  `9b³ xd^{3/2}/√n ≤ ϱ_n`.
- `lem2_2`, on `good t`, for **all** `1 ≤ t ≤ (log n)²`:
  - (E0): `RowDesFacts`, and `∀ T, 1 ≤ T.card → T.card ≤ q → WT ω T ≤ C_R²(log n)²`;
  - (E1′): as now;
  - (N2′): `∀ T, 1 ≤ T.card → T.card ≤ q → Pe ω T ≤ WT ω T + h_n ∧ WT ω T + h_n ≤ C_N (T.card * log n + t)`;
  - (N3′): as now;
  - (E2′): `1/2 ≤ sy2 ω ∧ sy2 ω ≤ 2(M_E+1)`, hence `0 < b ω ∧ 2 * b ω ≤ b̄`;
  - (E3′): `∀ S, X.S0 ⊆ S → S.card ≤ q → N(1 − ε₂ t) ≤ Q ω S`, `ε₂ t ≤ 1/2`, and the consequence
    `nu / (2 * b ω + Q ω S) ≤ (1 + eps3Star n) / 2`;
  - (E5′): `∀ J, Disjoint J S0 → 1 ≤ J.card → J.card ≤ mbar → WJ ω J ≤ 8ϰ xd (s0 + J.card) t ∧
    chi2 ω J ≤ WJ ω J + h_n`.
  Empty sets use `WT_empty`, `Pe_empty` (density with `S0 = ∅`). The scalar inequality behind (N2′), (E5′) is the
  paper's (2.3): `0 ≤ w → w ≤ C_R log n → 0 ≤ a → a ≤ Δ_n → (1 + 5δ_n)(w + a)² ≤ w² + h_n`. (E2′) uses
  `2|μ_cᵀe| ≤ 2‖μ‖√((s+1)C_N) log n` in place of `2‖μ‖√(2C_N t)`.
- (E4′) for `t` in (2.1) only, as now.
- Downstream density lemmas (`Lem22T1`, `Lem22`, `far_core`, `far`, `good_slice`, `propXw`, `window`, `An_le`)
  consume the old threshold predicates; either migrate their arguments to `CondI` or publish compatibility
  projections for the inequalities that survive ((d5), (d6), `log n ≥ 8`, `ε₂ ≤ 1/2`).

### 2.4 The superset lemma

```
def jbar (X) : ℕ := min X.mbar (X.p - X.s0)
def aSup (X) (j : ℕ) : ℝ := X.w (X.s0 + j) / X.w X.s0 * (P.cD * (n + 1)) ^ (-(j : ℝ) / 2)
def UpsK (X) (k : ℕ) (ω : Ω) : ℝ :=
  2 * Real.exp P.rhow * ∑ J ∈ X.Jbig k,                    -- Disjoint J S₀, k < J.card ≤ jbar X  (= supJ … k)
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

**Interface.** `P1SelAt` now has its own `ell, wt, DS, QS, bb, Ecal` and no `Pe`. Either rebuild it on the row
setting of §2.2 (recommended: `P1SelAt` = `RowSetting` + `P1CoreInputs` + the selection fields below), or keep it
and add an adapter giving, on the good event, `I.ell D (S0 ∪ J) / I.ell D S0 = X.BF D J`, equality of the
measures, `I.Ecal = {D | X.good (log n) D}`, the same `UpsK`, and the cap inclusion used by `post_le`
(density's `Omw` is `min mbar (capK n p)`, selection's filters by `m` alone). The concrete identifications
(`QSr_eq_QF`, `bbr_eq_mul`) need the positive response scale of (E2′).

**Strong set.** Do not leave `Jn` free: define it per sample as
`Jn := S0.filter fun j => pp.Cβ * Real.sqrt (Real.log (p * Real.sqrt n) / n) ≤ pp.φ * bj j`, identified with
`Jsel tr pp.φ pp.Cβ n` in the instantiation (or pass the scalar inequality next to `j ∈ S0 \ S`). Under
`BetaMinAt` after `nβ`, `Jn = S0`; this replaces the `Jsamp`/`S6` step at Select 3136–3148.

**Fields read by Lemma U**, each stated `∀ D ∈ Gn I, …` (they replace `floor`, `gram_E2`, `th2_ge`, `D5`, `D6`,
`D1Q` at `g = 1` and the conditional-block score `WGF`):
```
signal   : ∀ S j, j ∈ S0 \ S → S.card ≤ m → (S \ S0).card ≤ js pp S0.card →
             (n : ℝ) / 2 * (pp.φ * bj j) ^ 2 ≤ Delta D S
Q_ge_RS  : ∀ S, RS D S ≤ Q D S                                 -- `D1_upper`, no floor
ridge_up : ∀ T, T.Nonempty → T.card ≤ qw → Q D T ≤ RS D T + (1 + 1/g₀) * yc2 D / (n + 1)
                                                               -- `D1_lower` at g₀ with (WF) of `lemE3_ii_consequences`
pyth     : ∀ S, RS D S - RS D (S ∪ S0) = VS D S                -- exists (`proj_nested_pyth`)
sqrtV    : ∀ S, Real.sqrt (Delta D S) - Real.sqrt (NS D S) ≤ Real.sqrt (VS D S)   -- exists (`sqrtV_of`)
NS_le_Pe : ∀ S, NS D S ≤ Pe D (S ∪ S0)                         -- `proj_nested_pyth`
```
with `yc2 = (n − 1) sy2`, plus from the core at `t = log n`: (N2′), `ST`, (E1′), (E2′), `Q D S0 ≤ e2 + B`, `Qmono`,
(D2), (D3a), `ell_def`. `S.card ≤ m` gives `|S ∪ S0| ≤ q`; the old `NII.sj_le` is not needed.

**Proving `signal`** (no minimiser theorem needed). Take the projection witness, the padded coefficient
difference `u` and the coordinate identity of `D6_of` (SelResid 553–563, 570–581), so that
`Delta D S = ‖X u‖²` with `u_j = θ*_j` at the missing index. Keep the explicit `w = pad (sd/dcol * u)` and the
`E₂(q)` inequality of `gramE2_of` (615–629, 651–684): `‖X u‖² ≥ (n/2) Var(wᵀζ)`. Since the fitted coefficient at
`j` vanishes and `dcol > 0`, `|w_j| = |β_j| sd_j = bj j`. Apply `floor_of` (SelInst 535–570) at `J = S \ S0` to get
`Var(wᵀζ) ≥ φ² w_j²`. The code that builds `signal` must receive the `SmallSetFloorKappa` hypothesis
(`selResid_at` does not take it now).

```
lemma lemU (hv : pp.Valid) (hS : Stand pp n p S0 m) (I) {D} (hD : D ∈ Gn I) {S : Finset (Fin p)}
    (hSm : S.card ≤ m) {j : Fin p} (hj : j ∈ S0 \ S)
    (hjJ : pp.Cβ * Real.sqrt (Real.log (p * Real.sqrt n) / n) ≤ pp.φ * bj j)
    (hJ' : (S \ S0).card ≤ js pp S0.card) :
    I.ell D S / I.ell D (S ∪ S0) ≤ (n : ℝ) ^ (-(2 : ℝ))
```
Scalar steps: `Delta ≥ 4c log n` (`c = C_β²/16`; `log(p√n) ≥ ½ log n`);
`NS ≤ Pe ≤ 8ϰ(A(s₀+j_*)+1) log n + 32(s₀+j_*) + 1 ≤ 4ϰC_* log n ≤ c log n`
(`4C_* − 8(A(s₀+j_*)+1) = 20s₀ + 4A(j_*−2s₀) + 12 log(j_*+1) + 4 ≥ 4(s₀+j_*)` from `js_ge`; `log n ≥ 9`);
`VS ≥ c log n`; `Q S − Q (S∪S₀) ≥ c log n − ρ_u ≥ 0`; `2b + Q (S∪S₀) ≤ 2N`;
`ν log(1 + x) ≥ (n/4) min(x, 1)`; `min((c log n − ρ_u)/8, n/4) ≥ (s₀(A+1)+2) log n`; weights and determinants
`≤ n^{s₀(A+1)}`.

**Assembly.** `under_bound`: for `𝒰 := {S ∈ Ω^w : (S₀ \ S) ∩ J_n ≠ ∅}`, on `Gn`,
`∑_{S∈𝒰} ell S / ell S₀ ≤ 2^{s₀} n^{-2} (1 + UpsK 0) + 2^{s₀} (2p)^{s₀}(n+1)^{s₀/2} UpsK j_*`. `super_bound` now uses
the pointwise `lem3_2` (Select 3083); with the sum-form `lemSup_a`, first inject the filtered models into the
increments `Jbig 0`, enlarge the `BF` sum by nonnegativity, then apply `lemSup_a`; keep the empty-increment term
(the 1) separate. Tail of `Zn`: `lemSup_c` at `k = j_*` and the present exponent computation of `lem3_5_tail`.

**Witnesses (arity changes).** The tail constant contains `exp ρ_w`, `ρ_w = 2(M_E+1)/g₀`, `M_E = 2κbar`, and
`C_𝔮` contains `s`. So `ThetaEps` and `Keps` take `κbar` (and `cψ`), e.g.
```
def ThetaEps (ε : ℝ) (s : ℕ) (A cψ κbar varkappa : ℝ) : ℝ :=
  max 1 ((48 * Real.exp (p1_rhow cψ κbar) * KselMax s A varkappa / ε) ^ (3/2 : ℝ))
def Keps (ε : ℝ) (s : ℕ) (A cψ κbar varkappa : ℝ) : ℝ :=
  2 ^ s * (1 + Θ * C_𝔮 + Θ) + Θ * C_𝔮          -- Θ := ThetaEps …, C_𝔮 := p1_Cq s A cψ varkappa
```
One `Keps` serves both clauses (the paper now does the same). It is chosen after `κbar` and before `c_w`, as the
header allows (`∀ L cψ κbar K φ Cβ …, ∀ ε, ∃ Kε, ∀ cw …`). Update `tail_le_third`, `bad_prob`, `good_bound`,
`cor2g_part1_select_reduced`, and every use in `Bridge.cor2g_part1_select_impl_of_inst` (397; 431–505). The
`s = 0` branch (Bridge 345–346) and the full range `ε > 0` stay; the two public wrappers called at Proof 51, 101
keep their types. `Gn` has probability `≥ 1 − 7/n`, so the onset uses `⌈21/ε⌉`.

## 3. The `n ≥ n_*` conditions

All are inequalities in `n` alone, with parameters `(s, A, L, c_ψ, κ̄, K, ϰ, c_w)`. None contains `p`, `s₀`, `m̄` or
`t`: uniformity over `2 ≤ p ≤ n^A`, `s₀ ≤ s`, `s ≤ m̄ ≤ c_w log n`, `1 ≤ t ≤ (log n)²` is built into the sequences
(`δ_n` uses `log(9n^A)`; `ε_1^*`, `ε_2^*` are the values at `t = (log n)²`, and `ε_i ≤ ε_i^*`). The onset `n_c` of A4,
A5, (R2) at the window `c_w + s` is separate and depends on the sequence of laws, as now.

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
with `eps2 n ((log n)^2)` (the present `eps3` is level-dependent, Dist 271). `NII` carries `CondI`, the three
scalar bounds (II-1), and (II-2) stated `∀ s0 ∈ Finset.Icc 1 s`; it no longer depends on `φ` or `C_β`. Level facts used with (2.1)
only: `t ≥ 16`, `s log n ≤ t`, `(s₀+1) log n ≤ 2t`, `n^{(A+1)s₀} ≤ e^t`, `t ≥ 8 log C_5`.

## 4. Layering and parallel work split

Import order today: Defs → {Tools, Thresholds, Dist, Select} → Bridge → {DistInst, SelInst} → {PostResid,
SelResid}. A shared core cannot import Dist or Select, and it needs things that now live in them. Proposed layers:

1. **Base** (in Defs or a new `Part1/Base`, below everything): `P1Par` and `toP1Par`; the row definitions;
   `supJ`, `mem_supJ`; the `Ksel` family and `sum_tail_le_Ksel`; one `rpow_sum_le`; the new constants and sequences.
2. **Core** (new `Part1/Core`, imports Base and Thresholds): `RowSetting`, `RowDesFacts`, `P1CoreInputs`, `CondI`,
   `exists_nI`, `good`, `lem2_1`, `lem2_2`, the superset lemma.
3. **Dist** (draw layer) and **Select**, both on Core. Then Bridge.
4. **RowInst** (new, below DistInst and SelInst): the concrete row setting and the proof of `P1CoreInputs`.
5. DistInst/PostResid (draw fields) and SelInst/SelResid (selection fields), then Proof.

| Track | Module area | Work | Can start | Rough size |
|---|---|---|---|---|
| **T** | Tools | `lemSC_net_tail`, `lemSC_crit_mgf` (Route B), (1.1) | at once | +250–350 new |
| **B** | Defs, Thresholds, Base | move the shared definitions down; new constants; `CondI` and its existence; signatures of `RowSetting`, `RowDesFacts`, `P1CoreInputs` **frozen first** | at once; everything else waits for its signatures | mostly relocation; +150–250 new threshold proofs |
| **C** | Core | `good`, `lem2_1`, `lem2_2`, `lemSup_a/b/c` and scalar facts | after B's signatures | 500–700 relocated from Dist 1127–1916 and adapted; +450–600 for the superset lemma |
| **D** | Dist, PostResid | draw layer; new `step5`; `propXw`, `window` migration; removal of Steps 2–3 | after the statements of C | net about −450 |
| **S** | Select, Bridge | `P1SelAt` on the row setting (or adapter); `NII`; `lemU`; `under_bound`, `super_bound`; witnesses and the Bridge call | after the statements of C | +700–900 for about −2,300 |
| **R** | RowInst, DistInst | concrete row setting; `SCnetT`, `SCcritJ`, `WJ_le_WT`; split of `inputs_mkRed` | after B's signatures and T's statements | +250–400, partly relocated |
| **I** | SelInst, SelResid | `signal`, `ridge_up`, `NS_le_Pe`; removal of the old residual interface and the rerun | after S's field statements and R | +250–350 for about −800 |
| **F** | Proof, scripts | wrappers; statement comparison; `check.sh` FINAL | last | ≈ 0 |

T and B are independent. D and S are independent of each other once the statements of C are fixed, but the
concrete closures (R, I) need the shared row instantiation, so its signature must be frozen with B.

## 5. What does not change

- The eight headers of `Cor2G/Proof.lean`, `Statement.lean`, and every witness a header binds: `p1_cH`, `p1_M0`
  (Part I(i)); `p1_CselKappa`, `p1_c0Sel`, `p1_CstarSel`, `j0kappa` (Part I(ii)).
- All density constants keep their values: `C_j, C_N, C_d, C_P, C_x, Λ, C_Q, b̄, C_β', C_v, C_X, C_⋆, C_5, M_{0⋆},
  ρ_w, g_0, c_D, M_E, M_C, B`.
- Part II and its Lean. Lemma B(b) keeps 640.

New constants: `C_W := 12((s+1)(A+1)+1)`; `C_𝔮 := (4eC_W)^{ϰ/2}/(2√c_D)` (replaces `p1_CqSel`);
`ρ_u := 2(1+1/g₀)(M_E+1)`. Changed: `C_R := (C_W(c_w+s+1))^{1/2}` (was `(48((c_w+s)(A+2)+1))^{1/2}`); it occurs in
thresholds only.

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
- `K_ε`, `Θ_ε` are built before `c_w`; `C_R` (which contains `c_w`) occurs in thresholds only.
- `ϰ = 1`: the power is 1, `rpow_sum_le` is an equality, and `Θ^{-1} ≤ Θ^{-2/3}`.
- The paper's (D9)(i) now has a direct proof; `gamma_upper` needs no change.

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
| Select 34–1046, 1047–1721 | Keep `js, Cst, c0max, cc, js_ge`, the signed constant comparisons, the `Ksel` family. Replace the moving-power and perturbation definitions and envelopes, `ccp` and its margins. Merge `qw, del, xd, aj, qn` with the core quantities. Restate `NII, ev_NII, exists_nII, Stand, Gn, P1SelAt, P1SelInputs`. Keep `supJ`, `mem_supJ`, cap and multiplicity facts; `undJ`, `card_undJ`, `card_small_sets` may stay as library facts. |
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
