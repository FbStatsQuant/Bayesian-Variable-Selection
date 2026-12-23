# Corollary 2G Part I — independent v4 interface review

**Verdict — NOT READY for the parallel interface freeze.** Track T can continue the score proofs and Track B can continue the parameter, threshold and adapter work. The row/draw split and the single selection record are sound choices. Three corrections affect what other tracks can import or prove from a frozen signature. They concern declaration placement, the exported N2′ inequality, and the hypotheses of the concrete design theorem.

I compared the sketch at `4b16f4f7` with the appendix at `d4a8c039`, both earlier reviews, and declarations, imports and uses at `lean-cor2g-original`. Line numbers below refer to those pins. The Cor2G Lean source diff between the sketch pin and the tag is empty. This is a static review. No Lean build or elaboration test was run.

## Dispositions

| Prior finding | Status | Evidence |
|---|---|---|
| B1 — standing row bounds | **RESOLVED** | V4 172–178 retains all five bounds from Dist 970–974. V4 247–263 passes `CondI` and `P1CoreInputs` to both shared lemmas. Dist 1199 uses `hpA`. Dist 1536–1539 uses `hmbar2` and `hS0` for the union. Dist 1757–1765 uses `hS0`, `hmbar1` and `2s ≤ n` for the cap. |
| B2 — event-conditional D8 | **RESOLVED** | V4 217–225 matches DistInst 209–210, including δ, dataset, tolerance bound, design event, draw and membership. DistInst 907 supplies the proof. Dist 1501 supplies the envelope event, condition (b) supplies its tolerance bound, and Dist 3166–3171 supplies the draw and cap proof. `piw` and `GS` remain draw definitions (Dist 1019–1021). |
| B3 — imports and ownership | **PARTLY** | Moving `P1Par`, `SelPar.Valid` and `toP1Par` together works (Dist 43, Select 37–62, SelResid 379–395). Both instance files point toward RowInst. The printed graph is acyclic. Several named declarations remain unreachable from their proposed consumers. See blocking finding 1. |
| B4 — single selection representation | **RESOLVED** | V4 332–350 ties the measure, dimension, support, cap and common weights to one row record. Its extra fields use the already available row event. The size-only domination and `notExc` match Select 1078–1084, 3162–3166, 3224–3242. Validity can reach every constructor. The necessary file moves are under B3. |
| N1 — concrete E0 and Lemma 3.1 projections | **PARTLY** | V4 237–243 names all three conclusions. Tools 592–599 returns them, but the displayed inputs omit the sample/design hypotheses needed for the weak floor. See blocking finding 3. |
| N2 — whitening, κ binder and real scale | **RESOLVED** for the mathematical changes | V4 158–164 gives the exact squared-norm sum, including the empty convention. V4 §2.1 replaces the old binder at Tools 1487 with one `1 ≤ varkappa`. V4 345 uses real subtraction. The file and positive-definiteness premise for the concrete whitening corollary are specified below. |
| N3 — rate, margins and radius inventory | **RESOLVED** | Select 1939 defines `log_rN`; 2886 and 2913 use it. The second caller is `rN_le_env`. Select 383 and 399–409 support retargeting both margins to `cc` via `c0_le_c0max`. V4 503–505 agrees with paper 305–310, 354–355, 381–389 and the superset radius check. |
| Earlier 1 — row/draw boundary | **RESOLVED** | V4 replaces Dist 964–999 and splits Dist 1034–1050 and 1054–1125 at their actual draw dependencies. `coreInputs_mkRow` and `PostFacts` provide the two pieces. The dummy draw in SelResid 398–402 can disappear. |
| Earlier 2 — parallel split and selection adapter | **PARTLY** | The common measure, `ell`, BF, event and whole-space `UpsK` close the representation gap. The declaration and integration dependencies in finding 1 still prevent the proposed independent imports. |
| Earlier 5 — event, quantifiers and paper consequences | **PARTLY** | The level-specific event matches Dist 1149–1150 and paper 326–333. The superset and nonempty ranges, empty-set helpers, positive scale, conditional E4′ and the density probability budgets are covered. V4 266–267 exports two upper bounds on `Pe`; the paper requires an upper bound on `WT + h_n` itself. |
| Earlier 9 — names and dispositions | **PARTLY** | The three outstanding N3 items are settled. The inventory still calls for shared row facts in §8 while §4.1 puts D11 in Dist. It also refers to a membership lemma for `Jbig` that must be supplied on the row side. See finding 1 and the source notes. |

## Blocking findings

### 1. Make the declarations reachable from the files that use them

The printed §4.1 graph is below. Arrows point from a file to its imports. The last line shows the existing public consumer.

```text
Defs       → Statement
Base       → Defs
Thresholds → Base
Tools      → Defs, Probability.Gaussian, Design.LDes, Design.BR
Adapters   → Tools, GenericProb, DetFacts
Core       → Base
Dist       → Core, Hellinger.Reduction, Posterior.ClosedForm
Select     → Core, Posterior.ClosedForm
Bridge     → Adapters, Thresholds, Dist, Select, CapPosterior, DetFacts, GenericProb
RowInst    → Core, Adapters, Tools, DetFacts, LinAlg.Spectral
DistInst   → Bridge, RowInst
SelInst    → Bridge, RowInst
PostResid  → DistInst, Posterior.GaussInt
SelResid   → SelInst
Proof      → Statement, PostResid, SelResid, Part2.Bridge
```

With the external imports available, one topological order is Defs, Base, Thresholds, Tools, Adapters, Core, RowInst, Dist, Select, Bridge, DistInst, SelInst, PostResid, SelResid, Proof. The following assignments make that order work for the specified declarations.

| Consumer | Frozen evidence and correction |
|---|---|
| Core, Dist, Select and RowInst need threshold results | Make **Core import Thresholds and Posterior.ClosedForm**. Thresholds already imports Base. V4 assigns constant positivity, sequence envelopes and `exists_nI` to Thresholds. Dist 3210 invokes `P.exists_nI`, Select's new `exists_nII` needs its onset, and RowInst needs the scalar lemmas (DistInst 809, 896). Bridge's import cannot supply these to its dependencies. Independently, Core's `nu` is `nuPost n` (Dist 1011), defined in Posterior.ClosedForm 218. The frozen transitive imports of Defs through Statement do not include ClosedForm. |
| Select and Dist both need D11 | Give **Core** the row versions of `K11`, `ell_pos`, `log_ell`, `nu_eq`, `D11` and `BF_pos` (Dist 1920, 1931–1998). D11 uses the row proofs of D2, D3, positivity and Q monotonicity. Export its ratio form, identifying the exponential `K11` with the power product in Select 2701. Select 2716–2731 uses that ratio for large increments, exactly as paper 675–680 does. Dist's posterior `step4` can consume the same result. This removes the conflict between v4 354–357 and 465–467. |
| Tools needs to state (1.1) before RowInst | Publish the equality in **Tools** using explicit squared `scoreSum` expressions for `uBlock` and `uCondBlock`, with `hPD : CorrPosDefHyp tr`, disjointness and arbitrary dataset. Tools 685 and 2105–2110 show where positive definiteness enters. Give **RowInst** the one-line `WTF/WJF` corollary by unfolding DistInst 126–132, then derive `WJ_le_WT` by nonnegativity. V4 162–163 asks Tools to state the corollary with names owned by RowInst at v4 469. Adding that import to Tools would introduce a cycle. |
| RowInst needs the Bridge adapters | Move the entire **WaveOne** section (Bridge 56–192) to **Adapters**, retaining the `P1Bridge` namespace. `sphereNetHyp_holds` uses four local lemmas at 85, 91, 98 and 102, including calls at 120, 132 and 180–185. Moving only the three headline theorems strands those helpers. The full section uses Tools, GenericProb and DetFacts. DistInst 881–887 and the row probability constructors can then use the same qualified names. |
| SelInst needs selection-specific concrete helpers | Give **SelInst** the dependency chain used by its transport and signal constructors. It includes `NSF`, `DelF`, `ycV_eq_smul`, `Qscore_smul`, `QSr_eq_QF`, `RSr_eq` and the helpers through `sqrtV_of` (SelResid 359, 366, 410–484), plus the reused coordinate and E₂ arguments at 546–684. Keep elimination of the residual/onset and the public theorem in **SelResid**. Leaving the helpers there while SelInst consumes them would reverse the final import. |

Complete the ownership list with `j1` in Base (Dist 265, used by E4′ and density), and `N1`, `ST`, `jbar`, the `Jbig` membership lemma, `UpsK_nonneg` and `UpsK_measurable` in Core. RowInst needs the surviving prior, noise and design helpers beyond the listed 238–560 span, including `wF_D3b/c/d` (562–580), `Bb_conc/Bc_conc` (604, 625) and `delta_nonneg_of_E3` (643). Base owns the parameter **types**. Bridge owns their theorem-specific constructors `mkP1Par` and `mkSelPar` (197, 343). The corrected graph still has DistInst and SelInst importing RowInst, with no path back from RowInst to either.

### 2. Export both links of the N2′ chain

Paper 358–359 states `Pe ≤ WT + h_n ≤ C_N (d log n + t)`. V4 266–267 gives `Pe ≤ WT + h_n` and `Pe ≤ C_N (d log n + t)`. They allow `WT + h_n` to exceed the second right-hand side. This matters at freeze because B explicitly owns the `Lem22` signature, and the old `N2` at Dist 1507–1508 has callers.

Keep `N2a`. Add a field with the same block and level binders proving `X.WT ω T + P.hn n ≤ P.CN * ((T.card : ℝ) * Real.log n + t)`. Provide the familiar `N2` projection by transitivity. Paper 386–389 proves the new field from the single-family score event, `h_n ≤ 1 ≤ t`, and the bound on `log(5p)+1`. This also makes v4's response to earlier finding 5 true literally.

### 3. Bind the concrete premises of `mkRow_E0`

The three advertised outputs are available. The displayed `mkRow` in v4 227–230 takes five size bounds and a measure. Those arguments plus `δ ≤ 1/8` and `EventE3` do not provide A5, which relates the freely supplied `cψ` to the population Gram floor. An ellipsis at v4 239 leaves R and I without a common callable signature.

Publish the concrete lemma with `3 ≤ n`, `1 ≤ P.q n`, `(tr.S0 n).card ≤ P.q n`, the coordinate second moments and positive variances (or `SubGaussian tr P.L` producing both), A5 on nonempty sets through `P.q n`, and `BoundedSNR tr P.κbar` for the proposed call to Tools 592. Keep `δ ≤ 1/8` and the event. Instance proofs can derive `0 ≤ δ` with DistInst 643–650 and the parameter signs from `P`. DistInst 862–892 already assembles precisely these premises, and SelResid 1023–1033 obtains the concrete window hypotheses. Project components 1, 2 and 4 of Tools 597–599. The E₂ component of `EdesPlus` then feeds the explicit-vector argument, and `FW` feeds the ridge bound.

## Frozen consumers and elaboration

**Selection.** Use `∀ (pp : SelPar) (hv : pp.Valid), … Nonempty (P1SelAt pp hv …)` in Bridge 222–232. Bind the same `hv` in `selInputsOf` and its `at_n` result, `NII`, `Stand`, `P1SelInputs` and the reduced theorem. Bridge 403 constructs the proof and can pass it at 410, 416 and 418. The old `varw` index disappears. At construction time take an onset covering `CondI` and the concrete windows as at SelResid 1023–1033. This supplies the level bounds for Lemma 2.2 at `log n`. Pass the small-set floor through to `signal` (Bridge 415, SelInst 535–539).

On `Gn`, row `noexc` (Dist 1036) and positive `sy2` imply `¬ excF D`. DistInst 135 then gives `¬ Exceptional D`. Retain D7 at Select 1179–1181 and its concrete constructor at Bridge 245–247. Select 3162, 3224, 3233 and 3242 have the required event and HPM/MPM evidence once the old intersection projections are replaced with membership in the new `Gn`.

For `post_le`, the size-only family is exactly Select 989 and SelInst 252–256. On good data, E0 supplies full retention and the cap for `S0`, and E2′ supplies positive response scale. Recover `S0 ∈ Omega D` as in SelInst 121–126 and 686–688. The size weights `wtp/wF` and determinants agree by unfolding. SelInst 150 and SelResid 422 identify the scale and quadratic score in `ellr` (SelInst 64–65) with `mkRow.ell`. Thus the ratios agree for every summand. Paper 670 uses a smaller family. The size-only proof works because each increment lies in the common increment window, the fibres have at most `2^s₀` members (Select 2732–2749), and D11 covers the large-extra case. For strict supersets use the injection at Select 3066–3082 and BF positivity, then Sup(a). The empty increment contributes one in the underfit sum. The `7/n` event budget and both `Θ^(-2/3)` tails yield the common witness of paper 692–718. Bridge 396–399 binds all its parameters before `cw`.

**Density and indices.** Name the owner of the density half of Bridge. Specialize the existential at Bridge 214 to `X : RedSetting P n (Data n (tr.p n)) Dr (Pd n) (tr.p n) (tr.S0 n) (mbar n)`. Drop the redundant measure equality and its rewrite at 295–297. Update the tuple at DistInst 975–979 accordingly. In the generic reduced theorem (Dist 3200–3207) quantify the four indices *inside* the per-sample obligation and preferably make them implicit so `X` determines them. This preserves uniformity of `n0` and the call from Bridge. Keep the explicit measurable-space instance for the existential draw type.

There is no apparent dependent-type obstruction to the row indices. For example, with implicit parameters in scope, `abbrev RowSetting.S0 (_X : RowSetting P n Ω μ p S0 mbar) : Finset (Fin p) := S0` has an explicit receiver even though the body uses only an index. Use the same pattern for `μ, p, mbar`. Then `Fin X.p` reduces to `Fin p`, and `I.X.μ` reduces to the measure in `P1SelAt`. An index accessor is an ordinary definition. Use `X.toRowSetting` explicitly in migrated density lemmas where parent dot notation fails, and `I.core` for proof fields of the nested input record. The existing explicit unused receiver of `nu` at Dist 1011 is a precedent. B's first elaboration check should cover one dependent finset, one measure expression, and both the row and extended constructors.

**Public lock.** Proof 51 and 101 call `P1PostResid.cor2g_part1_dist_uncond` (PostResid 1277) and `P1SelResid.cor2g_part1_select_uncond` (SelResid 1040). Their types quantify the probability witnesses and expose no internal row record or validity proof. Both signatures can be retained verbatim, including the deterministic PIP clause and the HPM tie-rule quantifier. The frozen Git blobs are `4e0aec1b620f6a9dc11d3eaddddae00eed43a2c9` for Proof and `ec25595fce70dc5b695651ae826190a602bf1f3e` for Statement. Future byte comparison and the final axiom audit belong to F.

## Non-blocking notes and track release

- **Source pointers.** Dist 1026 is the docstring for `Jbig`, declared at 1027. Dist 1034 declares `DesFacts`, 1039–1041 is its D10 field, and 3166 declares `window`, with D8 used at 3171. The last field of frozen `P1SelAt` is `WJ_meas` at Select 1172. Dist unfolds `Jbig` at 2211 and 2358. Export a membership equivalence in Core when retiring `mem_supJ`.
- **Window onset.** V4 §3 describes the paper's window constant `cw+s` as the existing one. DistInst 797–812 actually takes `cw+s+1`. Its existential conclusion already suffices for the signed theorems. To match the paper's specified A4/A5/R2 onset, use `c := P.cw + P.s` and the floor inequality at DistInst 835–838.
- **Parallel release.** T can prove SC(b), SC(c) and raw (1.1). B can extract WaveOne and finish Base and Thresholds now. After B publishes the corrected `Lem22`, row inputs and constructor signatures, C owns the shared D11 and Sup proofs. D and S can consume C's statements independently. R can implement the concrete row proofs from B, T and Adapters with the concrete E0 premises above. Assign the density Bridge edits to D and the selection Bridge edits to S, and integrate Bridge after both abstract modules export their declarations. S's Bridge work has this extra prerequisite even though its Select work can start earlier. D′ then consumes R, D and Bridge. I consumes R, S and Bridge. F checks the two public wrappers after D′ and I. The three blocking corrections are sufficient to resubmit the interface without revising the signed claims.
