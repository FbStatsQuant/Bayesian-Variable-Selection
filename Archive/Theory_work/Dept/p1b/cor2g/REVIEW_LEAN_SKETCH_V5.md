# Corollary 2G Part I — independent v5 freeze review

**Verdict — READY-WITH-NOTES.** All three v4 blockers are resolved. Tracks T and B can start. B’s first elaboration check in §7 remains the handoff to the tracks that consume the Lean declarations.

I reviewed the sketch at `17d0720a`, its diff from `4b16f4f7`, and the appendix at `d4a8c039`. Lean line references below use `lean-cor2g-original`. I checked source declarations, call sites, Git blobs and import reachability. This was a static review with no Lean build.

## Dispositions

| V4 blocker | Status | Evidence |
|---|---|---|
| 1. Declaration reachability | **RESOLVED** | V5 §4.1 assigns the shared row results to Core, imports Thresholds and ClosedForm there, and puts concrete row, adapter and selection proofs below their callers. The audited paths appear below. |
| 2. Missing second inequality of N2′ | **RESOLVED** | V5 297–306 quantifies both fields over the same dataset, level and block. For every `1 ≤ T.card ≤ P.q n`, `N2a` gives `Pe ≤ WT + P.hn n` and `N2b` bounds that middle expression by `P.CN * ((T.card : ℝ) * Real.log n + t)`. These are exactly appendix 350–359, including the level range. The first link uses PR and (2.3). The second uses ST and `h_n ≤ 1 ≤ t` (appendix 381–389). Composing at the same `T` recovers Dist 1507–1508 for callers such as Dist 1823. |
| 3. Missing premises of `mkRow_E0` | **RESOLVED** | V5 266–273 supplies every hypothesis of Tools 592–596. In frozen argument order the application is `lemE3_ii_consequences hn hq hδ0 hδ1 P.hcψ P.hκbar.le hE hL2 hvar hA5 hs0q hSNR`. For its result `h`, the requested tuple is `⟨h.1, h.2.1, h.2.2.2.1⟩`. The fourth component is precisely `FW (Xmat D) (P.q n) (p1_g0 P.cψ)`. |

The design call is also constructible. Dist 54–55 gives the two parameter signs. DistInst 879–892 obtains the coordinate second moments and positive variances from the sub-Gaussian hypothesis, bounds the support size, and calls the frozen theorem with the window A5 hypothesis. Its derivation of `0 ≤ δ` uses `1 ≤ tr.p n`, available from the standing dimension bound. SelResid 1023–1033 already obtains the window and onset data. The selection constructor additionally receives the small-set floor from Bridge. The floor at SelInst 535–539 applies to the padded vector on the missing-coordinate support, while `EdesPlus` supplies the sample inequality used at SelResid 651–684.

## Import and ownership audit

I substituted the fifteen §4.1 import lists into the frozen project import graph and followed the project imports from Proof. The graph is acyclic, including paths through the external project modules. The printed order **Defs, Base, Thresholds, Tools, Adapters, Core, RowInst, Dist, Select, Bridge, DistInst, SelInst, PostResid, SelResid, Proof** respects every internal edge. RowInst can reach Core, Tools and Adapters. Its dependencies require none of Bridge, DistInst, Select or SelInst.

In the table, an arrow runs from a consumer to a proposed owner. Grouped names have the same owner. New names are checked against the signature in v5 and the nearest frozen definition or use.

| Import path or local use | Declaration and call-site check |
|---|---|
| Core → Posterior.ClosedForm | `RowSetting.nu` unfolds to `nuPost n` (Dist 1011, ClosedForm 218). The same import supports `nu_eq` at Dist 1948. |
| Core → Thresholds → Base | `CondI` and the scalar sequences live in Base. Thresholds proves their bounds and `exists_nI`. Dist → Core and Select → Core both reach that onset (Dist 3210, v5 498–501). |
| Core → Base, Dist → Core → Base | `j1` is the parameter-level ceiling at Dist 265. Both E4′ (Dist 1523–1524) and the density cutoff (v5 367–370) use it. |
| Dist and Select → Core | `N1`, the revised `ST`, and `good` are row definitions. Compare Dist 1135–1150 with v5 287–293. Both branches can specialize the event, including selection at `log n`. |
| Dist and Select → Core | `K11`, `ell_pos`, `log_ell`, `nu_eq`, `BF_pos` and `D11` have a single row owner. Dist 1931–1998 uses only row positivity, D2, D3 and Q monotonicity. The ratio form is exactly the factor needed at Select 2716–2731. Positive denominator and the exponential identity for `K11` recover the multiplicative form for Dist 2365 onward. |
| Select and Dist → Core | `Jbig` at Dist 1027–1028 is the same filtered powerset as Select 992–993. `mem_Jbig` can reuse Select 999–1005 with strict lower cutoff and inclusive cap. Core’s `jbar := min mbar (p - s0)` is the upper endpoint in the finite moment sum (v5 334, 352). |
| Select and Dist → Core | `UpsK_nonneg` and `UpsK_measurable` apply on the whole row space. Frozen precedents are Select 1743, 2159–2165 and the moment use at 2407. The needed measurability field is already in the retained row inputs (Dist 1073). |
| Core and Select → Base | `Ksel`, `sum_tail_le_Ksel` and the shared `rpow_sum_le` support the Core moment bound and the selection witness (Select 151–253, 1870, 2927–2928 and Dist 920). `KselMax` stays selection-specific. |
| Adapters → Tools, GenericProb, DetFacts | The entire `WaveOne` section moves together within namespace `P1Bridge` (Bridge 56–192). It contains the three adapter theorems and all four supporting lemmas, `dot_comp_equiv`, `submatrix_mulVec_comp`, `quad_reindex`, `comp_symm_comp`. The net proof uses them at Bridge 120–185. The positive-definiteness adapter calls `h.corrMat_posDef`. |
| RowInst → Adapters, Tools | DistInst 881–887 uses all three adapters. Raw (1.1) uses explicit score sums, `uBlock`, `uCondBlock` and `CorrPosDefHyp` in Tools (658, 1926, 2105–2110). RowInst unfolds its own `WTF/WJF` (DistInst 126–132) for the corollary. Dropping the nonnegative full-support term yields `WJ_le_WT`, including empty support. |
| DistInst and SelInst → RowInst | Both constructors get `mkRow`, `coreInputs_mkRow`, `exists_nA` and the concrete row quantities from one file. RowInst also owns the D3 prior bounds (DistInst 562–580), noise bounds (604, 625) and tolerance-sign lemma (643). |
| SelInst → RowInst, via RowInst to DetFacts | SelInst owns `NSF`, `DelF`, `ycV_eq_smul`, `Qscore_smul`, `QSr_eq_QF`, `RSr_eq`, `VSr_eq` and `sqrtV_of` (SelResid 359–366, 410–484). For example, `QSr_eq_QF` uses SelInst’s `QSr`, RowInst’s `QF` and DetFacts 634. SelInst can use that equality to transport its own `post_le_of` (252–256) to the row weights. |
| SelResid → SelInst → RowInst | The residual closure and onset see the concrete selection constructors and `exists_nA` (SelResid 1022–1037). The shared measure and parameters remove the dummy draw and its `mkRed` dependency (SelResid 398–402). |
| Bridge → Dist and Select → Core → Base | `mkP1Par` and `mkSelPar` stay in Bridge (197, 343). Their parameter types, validity and `toP1Par` live in Base (Dist 43, Select 37–62, SelResid 379–395). Bridge 277–285 and 403–418 can construct those parameters and invoke the corresponding reduced theorems. |
| DistInst and SelInst → Bridge | Bridge owns `P1DistInstantiation`, `P1SelInstantiation` and `selInputsOf` (206, 222, 237). The density existential fixes the row measure and indices. Selection passes the same `hv` into the per-sample record and its assembly (v5 255–258, 417–422). |
| PostResid → DistInst and Proof → both residual modules | Draw-specific `PostFacts.D8` (DistInst 209–210, 907) feeds the density window with `E0_E3` at the envelope tolerance (Dist 1501, 3166–3171). Proof 51 and 101 reach the two unconditional wrappers in their original namespaces. |

## Public lock and release

`git diff --exit-code lean-cor2g-original 17d0720a -- Lean/SmcBvs/Cor2G` is empty. At both pins, Statement has blob `ec25595fce70dc5b695651ae826190a602bf1f3e` and Proof has blob `4e0aec1b620f6a9dc11d3eaddddae00eed43a2c9`. The two wrapper signatures match verbatim, including density’s witness order (PostResid 1277–1299), selection’s common `Kε` before `cw`, the universal HPM tie rule and the deterministic PIP clause (SelResid 1040–1080). The new witness can use `κbar` at Bridge 396–398. The five standing row bounds, the draw-specific D8 and the size-only `post_le` premise also survive in v5.

The §4.2 release order is coherent. T and B start independently. C takes B’s published interfaces. R takes the row interfaces, T’s statements and Adapters. D and S can work on the two abstract branches as soon as C publishes its statements. Both abstract exports precede integration of the two Bridge edits. D′ and I then have Bridge and RowInst available. F checks both public calls after those closures. The byte comparison above verifies the review pin. B’s elaboration check and F’s final axiom audit apply to the future implementation.

## New findings

**BLOCKING — none.**

- **NON-BLOCKING — optional SC(c) proof import.** The §4.2 route B uses `lemSC_trunc_mgf` in Tools itself (1486–1497). If T elects the alternative route A in §2.1, add `import SmcBvs.ThmS.FD.Chi` to Tools for `TS.chi_trunc` (Chi 83). The printed Tools closure lacks that module. Its frozen dependencies allow the additional edge without a cycle.
- **NON-BLOCKING — private proof ownership.** The §4.1 table covers the shared interfaces. When extracting RowInst, take `candRes_mgf`, `candRes_sq_int`, `E3_mono` and `noexc_of` with their row callers (DistInst 591, 599, 634, 736, used at 621–631 and 888–894). They can move together without an import or signature change. The same principle puts the scalar `P1D.ev_log_ge` used by `exists_nA` (DistInst 809) among Thresholds’ rate helpers.
- **NON-BLOCKING — normalize the window spelling.** In the displayed `ridge_up` field (v5 390), spell `qw pp n` as `(toP1Par pp hv).q n` when merging the old alias per §8. Select 106 and Dist 259 both unfold to `p1_q` on the same parameters.
