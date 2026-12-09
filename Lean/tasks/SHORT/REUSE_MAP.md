# SHORT reuse map: SmcBvs modules, lemmas and sharing (baseline `lean-thm2-original`, cbcc3a41)

**Purpose.** When a CP-B Lean handoff note arrives, map each delta (lemma removed, merged, restated, new skeleton
step) onto files within minutes: find the paper label in §3 (module → paper step) or in `INVENTORY.tsv` (every
declaration), read its users in §1 (imported_by) and §2 (Thm 1 / Thm 2 sharing), and check its survival guess.
Line counts are code lines (comments and blanks removed) unless marked; totals and method in `BASELINE.md`.
Regenerate the mechanical parts with `Lean/scripts/lean_length.py --modules | --graph | --decls`.

**Who else uses these modules.** In the repo, only the six mains and three non-main modules import `SmcBvs`
(`ThmD.NonVacuity`, `Design.Basic`, `Size.Tail`, plus the root `SmcBvs.lean`); `Lean/archive/` is frozen and outside
the build. No other Lean exists for Thm 3–5 or Cor 2/2G/3. Their **paper** proofs cite §A.1–A.3 lemmas, so every
removed/merged lemma still needs the paper-side usage check of the brief (§3 rule 2); the Lean side is fully
covered by `imported_by` below.

## 1. Module graph (SmcBvs edges only)

One row per module: code lines, raw lines, which theorem's mains depend on it (T1 = Thm 1 only, T2 = Thm 2 only,
T1+T2 = both, - = none), its SmcBvs imports, and the modules that import it. The mains live in `ThmD.Proof`
(Thm 1: `thm_th_dist`, `thm_th_dist_window`, `thm_th_dist_density`, `thm_th_dist_window_density`) and `ThmS.Proof`
(Thm 2: `thm_th_select`, `cor_fixed_effects`).

| module | code | lines | used_by | imports | imported_by |
|---|---:|---:|---|---|---|
| `SmcBvs` (root) | 33 | 34 | - | Model.Data Model.Truth Prior.ModelPrior Prior.Slab Prior.Lemmas Posterior.Basic Hellinger.Basic LinAlg.LambdaMin Assumptions.Basic ThmD.Statement ThmD.NonVacuity ThmD.Companion ThmD.Numeric Scale.Basic Design.Basic Design.B1 Design.B2 Design.LDes Design.BR Hellinger.Reduction Dist.Transfer Dist.LemmaX Dist.Dist1 Size.Tail Posterior.Conjugacy Posterior.GaussInt Posterior.ClosedForm Probability.Gaussian Probability.ChiSquare Probability.SubExp LinAlg.Spectral ThmD.Proof ThmS.Proof |  |
| `Assumptions.Basic` | 29 | 69 | T1+T2 | Model.Truth LinAlg.LambdaMin | SmcBvs Design.B2 Design.LDes ThmD.NonVacuity ThmD.Statement |
| `Design.B1` | 203 | 282 | T1+T2 | Probability.SubExp Model.Data | SmcBvs Design.LDes |
| `Design.B2` | 660 | 823 | T1+T2 | LinAlg.Spectral LinAlg.Net Model.Truth Model.Data Assumptions.Basic | SmcBvs Design.LDes ThmD.Companion ThmD.Numeric ThmS.Statement |
| `Design.BR` | 409 | 526 | T1+T2 | Design.LDes | SmcBvs Design.Basic ThmD.Proof ThmS.Design |
| `Design.Basic` | 2 | 23 | - | Design.LDes Design.BR | SmcBvs |
| `Design.LDes` | 573 | 711 | T1+T2 | Design.B1 Design.B2 Probability.SubExp Assumptions.Basic | SmcBvs Design.BR Design.Basic Dist.LemmaX.Defs ThmD.Proof |
| `Dist.Dist1` | 239 | 292 | T1 | Dist.LemmaX Dist.Transfer Dist.Dist1.Prod Dist.Dist1.Meas Dist.Dist1.Noise Dist.Dist1.Numeric Dist.Dist1.Pointwise | SmcBvs ThmD.Proof |
| `Dist.Dist1.Meas` | 224 | 270 | T1+T2 | Dist.LemmaX.Defs | Dist.Dist1 ThmS.Integrate |
| `Dist.Dist1.Noise` | 97 | 113 | T1+T2 | Dist.LemmaX.Defs | Dist.Dist1 ThmS.FD.Frame |
| `Dist.Dist1.Numeric` | 143 | 166 | T1 | Dist.LemmaX.Defs Dist.Transfer | Dist.Dist1 Dist.Dist1.Pointwise |
| `Dist.Dist1.Pointwise` | 132 | 151 | T1 | Dist.Dist1.Numeric | Dist.Dist1 |
| `Dist.Dist1.Prod` | 70 | 90 | T1+T2 | Dist.LemmaX.Defs | Dist.Dist1 ThmS.Integrate |
| `Dist.LemmaX` | 195 | 251 | T1 | Dist.LemmaX.Defs Dist.LemmaX.Good | SmcBvs Dist.Dist1 |
| `Dist.LemmaX.Asymp` | 34 | 48 | T1+T2 | Dist.LemmaX.Defs | Dist.LemmaX.Constants |
| `Dist.LemmaX.CondLaw` | 295 | 337 | T1+T2 | Dist.LemmaX.Noise | Dist.LemmaX.P1 Dist.LemmaX.P1Aux |
| `Dist.LemmaX.Constants` | 313 | 398 | T1+T2 | Dist.LemmaX.Defs Dist.LemmaX.Asymp | Dist.LemmaX.Contrast Dist.LemmaX.DenAux |
| `Dist.LemmaX.Contrast` | 139 | 180 | T1+T2 | Dist.LemmaX.Constants | Dist.LemmaX.NoiseAux |
| `Dist.LemmaX.ContrastMarg` | 197 | 221 | T1+T2 | Posterior.ClosedForm | Dist.LemmaX.DenAux Dist.LemmaX.NumAux |
| `Dist.LemmaX.Defs` | 17 | 36 | T1+T2 | Design.LDes Hellinger.Reduction Posterior.ClosedForm Probability.Gaussian | Dist.Dist1.Meas Dist.Dist1.Noise Dist.Dist1.Numeric Dist.Dist1.Prod Dist.LemmaX Dist.LemmaX.Asymp Dist.LemmaX.Constants ThmS.FD.Defs |
| `Dist.LemmaX.DenAux` | 206 | 230 | T1+T2 | Dist.LemmaX.ContrastMarg Dist.LemmaX.Constants | Dist.LemmaX.P1 |
| `Dist.LemmaX.Far` | 194 | 218 | T1 | Dist.LemmaX.SizeTail Dist.LemmaX.FarAux | Dist.LemmaX.Good |
| `Dist.LemmaX.FarAux` | 245 | 282 | T1 | Dist.LemmaX.SizeAux | Dist.LemmaX.Far |
| `Dist.LemmaX.GaussDens` | 72 | 85 | T1+T2 | Probability.Gaussian | Dist.LemmaX.NumAux |
| `Dist.LemmaX.Good` | 547 | 621 | T1 | Dist.LemmaX.Far | Dist.LemmaX |
| `Dist.LemmaX.Moment` | 1236 | 1369 | T1+T2 | Dist.LemmaX.P1 | Dist.LemmaX.SizeTail ThmS.FD.Frame |
| `Dist.LemmaX.Noise` | 375 | 428 | T1+T2 | Dist.LemmaX.NoiseAux2 | Dist.LemmaX.CondLaw Dist.LemmaX.SizeAux |
| `Dist.LemmaX.NoiseAux` | 197 | 249 | T1+T2 | Dist.LemmaX.Contrast | Dist.LemmaX.NoiseAux2 ThmS.FD.Frame |
| `Dist.LemmaX.NoiseAux2` | 225 | 277 | T1+T2 | Dist.LemmaX.NoiseAux | Dist.LemmaX.Noise Dist.LemmaX.NumAux ThmS.FD.Frame |
| `Dist.LemmaX.NumAux` | 126 | 149 | T1+T2 | Dist.LemmaX.ContrastMarg Dist.LemmaX.GaussDens Dist.LemmaX.NoiseAux2 | Dist.LemmaX.P1 |
| `Dist.LemmaX.P1` | 302 | 351 | T1+T2 | Dist.LemmaX.CondLaw Dist.LemmaX.P1Aux Dist.LemmaX.NumAux Dist.LemmaX.DenAux | Dist.LemmaX.Moment Dist.LemmaX.SizeAux ThmS.FD.Defs |
| `Dist.LemmaX.P1Aux` | 81 | 98 | T1+T2 | Dist.LemmaX.CondLaw | Dist.LemmaX.P1 |
| `Dist.LemmaX.SizeAux` | 209 | 239 | T1+T2 | Dist.LemmaX.P1 Dist.LemmaX.Noise Prior.Lemmas | Dist.LemmaX.FarAux Dist.LemmaX.SizeTail ThmS.FD.Frame |
| `Dist.LemmaX.SizeTail` | 202 | 234 | T1 | Dist.LemmaX.Moment Dist.LemmaX.SizeAux | Dist.LemmaX.Far |
| `Dist.Transfer` | 139 | 186 | T1 | Dist.Transfer.Comb Dist.Transfer.PropR Dist.Transfer.Extend | SmcBvs Dist.Dist1 Dist.Dist1.Numeric |
| `Dist.Transfer.Comb` | 201 | 236 | T1 |  | Dist.Transfer |
| `Dist.Transfer.Extend` | 251 | 292 | T1 | Dist.Transfer.Ghost | Dist.Transfer |
| `Dist.Transfer.Ghost` | 143 | 163 | T1 |  | Dist.Transfer.Extend Dist.Transfer.PropR |
| `Dist.Transfer.PropR` | 238 | 271 | T1 | Dist.Transfer.Ghost Dist.Transfer.Rad | Dist.Transfer |
| `Dist.Transfer.Rad` | 136 | 158 | T1 |  | Dist.Transfer.PropR |
| `Hellinger.Basic` | 15 | 34 | T1+T2 | Model.Truth Posterior.Basic | SmcBvs Hellinger.Reduction ThmD.Statement |
| `Hellinger.Reduction` | 317 | 397 | T1+T2 | Hellinger.Basic | SmcBvs Dist.LemmaX.Defs Scale.Basic |
| `LinAlg.LambdaMin` | 7 | 21 | T1+T2 |  | SmcBvs Assumptions.Basic LinAlg.LambdaMinEig |
| `LinAlg.LambdaMinEig` | 96 | 125 | T1+T2 | LinAlg.LambdaMin | LinAlg.SpectralCore ThmD.NonVacuity |
| `LinAlg.Net` | 228 | 272 | T1+T2 |  | Design.B2 LinAlg.Spectral |
| `LinAlg.Proj` | 159 | 217 | T1+T2 |  | LinAlg.SpectralCore |
| `LinAlg.Ridge` | 149 | 216 | T1+T2 |  | LinAlg.SpectralCore |
| `LinAlg.Spectral` | 3 | 35 | T1+T2 | LinAlg.SpectralCore LinAlg.SpectralDet LinAlg.Net | SmcBvs Design.B2 Posterior.ClosedForm |
| `LinAlg.SpectralCore` | 494 | 676 | T1+T2 | LinAlg.Ridge LinAlg.Proj LinAlg.LambdaMinEig | LinAlg.Spectral LinAlg.SpectralDet |
| `LinAlg.SpectralDet` | 406 | 508 | T1+T2 | LinAlg.SpectralCore | LinAlg.Spectral ThmS.FD.Frame |
| `Model.Data` | 23 | 72 | T1+T2 |  | SmcBvs Design.B1 Design.B2 Model.Truth Prior.ModelPrior Prior.Slab |
| `Model.Truth` | 30 | 78 | T1+T2 | Model.Data | SmcBvs Assumptions.Basic Design.B2 Hellinger.Basic |
| `Posterior.Basic` | 25 | 63 | T1+T2 | Prior.ModelPrior Prior.Slab | SmcBvs Hellinger.Basic Posterior.ClosedForm ThmS.Statement |
| `Posterior.ClosedForm` | 349 | 457 | T1+T2 | Posterior.Basic Prior.Lemmas Posterior.Conjugacy Posterior.GaussInt LinAlg.Spectral | SmcBvs Dist.LemmaX.ContrastMarg Dist.LemmaX.Defs |
| `Posterior.Conjugacy` | 50 | 71 | T1+T2 | Prior.Slab | SmcBvs Posterior.ClosedForm |
| `Posterior.GaussInt` | 137 | 168 | T1+T2 |  | SmcBvs Posterior.ClosedForm |
| `Prior.Lemmas` | 332 | 392 | T1+T2 | Prior.ModelPrior | SmcBvs Dist.LemmaX.SizeAux Posterior.ClosedForm ThmS.FD.Frame |
| `Prior.ModelPrior` | 15 | 40 | T1+T2 | Model.Data | SmcBvs Posterior.Basic Prior.Lemmas |
| `Prior.Slab` | 17 | 42 | T1+T2 | Model.Data | SmcBvs Posterior.Basic Posterior.Conjugacy |
| `Probability.ChiSquare` | 319 | 400 | T1+T2 |  | SmcBvs Probability.Gaussian |
| `Probability.Gaussian` | 454 | 552 | T1+T2 | Probability.ChiSquare | SmcBvs Dist.LemmaX.Defs Dist.LemmaX.GaussDens ThmD.NonVacuity |
| `Probability.SubExp` | 714 | 867 | T1+T2 |  | SmcBvs Design.B1 Design.LDes |
| `Scale.Basic` | 255 | 349 | T1+T2 | Hellinger.Reduction | SmcBvs ThmD.Proof ThmS.Reduce |
| `Size.Tail` | 0 | 9 | - |  | SmcBvs |
| `ThmD.Companion` | 14 | 44 | T1+T2 | ThmD.Statement Design.B2 | SmcBvs ThmD.Proof ThmS.Statement |
| `ThmD.NonVacuity` | 229 | 308 | - | Assumptions.Basic Probability.Gaussian LinAlg.LambdaMinEig | SmcBvs |
| `ThmD.Numeric` | 110 | 130 | T1+T2 | Design.B2 | SmcBvs ThmD.Proof ThmS.Integrate |
| `ThmD.Proof` | 284 | 343 | T1 | ThmD.Companion ThmD.Numeric Dist.Dist1 Design.LDes Design.BR Scale.Basic | SmcBvs |
| `ThmD.Statement` | 2 | 25 | T1+T2 | Assumptions.Basic Hellinger.Basic | SmcBvs ThmD.Companion |
| `ThmS.Consts` | 112 | 140 | T2 | ThmS.FD.Defs | ThmS.Integrate |
| `ThmS.Design` | 284 | 320 | T2 | ThmS.FD.Defs Design.BR | ThmS.Integrate |
| `ThmS.FD.Assembly` | 264 | 296 | T2 | ThmS.FD.UnderMass ThmS.FD.SizeTail ThmS.FD.Good | ThmS.FD.Main |
| `ThmS.FD.Chi` | 209 | 276 | T2 | ThmS.FD.Frame | ThmS.FD.GoodDefs |
| `ThmS.FD.Defs` | 34 | 79 | T2 | ThmS.Statement Dist.LemmaX.Defs Dist.LemmaX.P1 | ThmS.Consts ThmS.Design ThmS.FD.Frame ThmS.Summaries |
| `ThmS.FD.Frame` | 265 | 388 | T2 | ThmS.FD.Defs Dist.LemmaX.Moment Dist.LemmaX.SizeAux Dist.LemmaX.NoiseAux Dist.LemmaX.NoiseAux2 LinAlg.SpectralDet Prior.Lemmas Dist.Dist1.Noise | ThmS.FD.Chi ThmS.FD.SizeDen ThmS.FD.SizeScale ThmS.FD.Threshold |
| `ThmS.FD.Good` | 44 | 57 | T2 | ThmS.FD.GoodG12 ThmS.FD.GoodG34 | ThmS.FD.Assembly |
| `ThmS.FD.GoodDefs` | 62 | 89 | T2 | ThmS.FD.Chi | ThmS.FD.GoodG12 ThmS.FD.OnGood |
| `ThmS.FD.GoodG12` | 147 | 185 | T2 | ThmS.FD.GoodDefs | ThmS.FD.Good ThmS.FD.GoodG34 |
| `ThmS.FD.GoodG34` | 163 | 195 | T2 | ThmS.FD.GoodG12 | ThmS.FD.Good |
| `ThmS.FD.Main` | 322 | 373 | T2 | ThmS.FD.Assembly ThmS.FD.Threshold | ThmS.Proof |
| `ThmS.FD.OnGood` | 294 | 354 | T2 | ThmS.FD.GoodDefs | ThmS.FD.Super |
| `ThmS.FD.SizeDen` | 292 | 344 | T2 | ThmS.FD.Frame | ThmS.FD.SizeTail |
| `ThmS.FD.SizeScale` | 147 | 180 | T2 | ThmS.FD.Frame | ThmS.FD.SizeTail |
| `ThmS.FD.SizeTail` | 312 | 352 | T2 | ThmS.FD.SizeDen ThmS.FD.SizeScale | ThmS.FD.Assembly |
| `ThmS.FD.Super` | 328 | 401 | T2 | ThmS.FD.OnGood | ThmS.FD.SuperExp ThmS.FD.Under |
| `ThmS.FD.SuperExp` | 220 | 248 | T2 | ThmS.FD.Super | ThmS.FD.UnderMass |
| `ThmS.FD.Threshold` | 261 | 299 | T2 | ThmS.FD.Frame | ThmS.FD.Main |
| `ThmS.FD.Under` | 336 | 396 | T2 | ThmS.FD.Super | ThmS.FD.UnderMass |
| `ThmS.FD.UnderMass` | 195 | 232 | T2 | ThmS.FD.SuperExp ThmS.FD.Under | ThmS.FD.Assembly |
| `ThmS.Integrate` | 306 | 363 | T2 | ThmS.Reduce ThmS.Design ThmS.Summaries ThmS.Consts Dist.Dist1.Prod Dist.Dist1.Meas ThmD.Numeric | ThmS.Proof |
| `ThmS.Proof` | 167 | 224 | T2 | ThmS.Integrate ThmS.FD.Main | SmcBvs |
| `ThmS.Reduce` | 148 | 190 | T2 | ThmS.Statement Scale.Basic | ThmS.Integrate |
| `ThmS.Statement` | 48 | 137 | T2 | ThmD.Companion Design.B2 Posterior.Basic | ThmS.FD.Defs ThmS.Reduce |
| `ThmS.Summaries` | 135 | 174 | T2 | ThmS.FD.Defs | ThmS.Integrate |

## 2. Sharing between Thm 1 and Thm 2

| theorem (union of its mains' closures) | modules | lines | code lines |
|---|---:|---:|---:|
| Thm 1 (+ Cor 2(i)) | 65 | 17694 | 14298 |
| Thm 2 (+ Cor 1) | 75 | 20122 | 16104 |
| shared by Thm 1 and Thm 2 | 50 | 13830 | 11009 |
| Thm 1 only | 15 | 3864 | 3289 |
| Thm 2 only | 25 | 6292 | 5095 |
| all six mains | 90 | 23986 | 19393 |
| library modules not under any main | 3 | 340 | 231 |
| whole library (SmcBvs/ + SmcBvs.lean) | 94 | 24360 | 19657 |

- **Shared by both theorems** (50 modules): `Assumptions.Basic` (29), `Design.B1` (203), `Design.B2` (660), `Design.BR` (409), `Design.LDes` (573), `Dist.Dist1.Meas` (224), `Dist.Dist1.Noise` (97), `Dist.Dist1.Prod` (70), `Dist.LemmaX.Asymp` (34), `Dist.LemmaX.CondLaw` (295), `Dist.LemmaX.Constants` (313), `Dist.LemmaX.Contrast` (139), `Dist.LemmaX.ContrastMarg` (197), `Dist.LemmaX.Defs` (17), `Dist.LemmaX.DenAux` (206), `Dist.LemmaX.GaussDens` (72), `Dist.LemmaX.Moment` (1236), `Dist.LemmaX.Noise` (375), `Dist.LemmaX.NoiseAux` (197), `Dist.LemmaX.NoiseAux2` (225), `Dist.LemmaX.NumAux` (126), `Dist.LemmaX.P1` (302), `Dist.LemmaX.P1Aux` (81), `Dist.LemmaX.SizeAux` (209), `Hellinger.Basic` (15), `Hellinger.Reduction` (317), `LinAlg.LambdaMin` (7), `LinAlg.LambdaMinEig` (96), `LinAlg.Net` (228), `LinAlg.Proj` (159), `LinAlg.Ridge` (149), `LinAlg.Spectral` (3), `LinAlg.SpectralCore` (494), `LinAlg.SpectralDet` (406), `Model.Data` (23), `Model.Truth` (30), `Posterior.Basic` (25), `Posterior.ClosedForm` (349), `Posterior.Conjugacy` (50), `Posterior.GaussInt` (137), `Prior.Lemmas` (332), `Prior.ModelPrior` (15), `Prior.Slab` (17), `Probability.ChiSquare` (319), `Probability.Gaussian` (454), `Probability.SubExp` (714), `Scale.Basic` (255), `ThmD.Companion` (14), `ThmD.Numeric` (110), `ThmD.Statement` (2).
- **Thm 1 only** (15 modules): `Dist.Dist1` (239), `Dist.Dist1.Numeric` (143), `Dist.Dist1.Pointwise` (132), `Dist.LemmaX` (195), `Dist.LemmaX.Far` (194), `Dist.LemmaX.FarAux` (245), `Dist.LemmaX.Good` (547), `Dist.LemmaX.SizeTail` (202), `Dist.Transfer` (139), `Dist.Transfer.Comb` (201), `Dist.Transfer.Extend` (251), `Dist.Transfer.Ghost` (143), `Dist.Transfer.PropR` (238), `Dist.Transfer.Rad` (136), `ThmD.Proof` (284).
- **Thm 2 only** (25 modules): `ThmS.Consts` (112), `ThmS.Design` (284), `ThmS.FD.Assembly` (264), `ThmS.FD.Chi` (209), `ThmS.FD.Defs` (34), `ThmS.FD.Frame` (265), `ThmS.FD.Good` (44), `ThmS.FD.GoodDefs` (62), `ThmS.FD.GoodG12` (147), `ThmS.FD.GoodG34` (163), `ThmS.FD.Main` (322), `ThmS.FD.OnGood` (294), `ThmS.FD.SizeDen` (292), `ThmS.FD.SizeScale` (147), `ThmS.FD.SizeTail` (312), `ThmS.FD.Super` (328), `ThmS.FD.SuperExp` (220), `ThmS.FD.Threshold` (261), `ThmS.FD.Under` (336), `ThmS.FD.UnderMass` (195), `ThmS.Integrate` (306), `ThmS.Proof` (167), `ThmS.Reduce` (148), `ThmS.Statement` (48), `ThmS.Summaries` (135).
- **Under no main** (4 modules): `` (33), `Design.Basic` (2), `Size.Tail` (0), `ThmD.NonVacuity` (229).

Reading: Thm 2 imports almost all of the Thm 1 machinery (the whole `Dist.LemmaX` tree, `Dist.Transfer`, the
designs) because `ThmS` reuses Lemma X and the design event; so a Thm 1 shortening that restates a shared lemma
touches Thm 2's build, and vice versa. Edits to a T1+T2 module are coordinated by the manager (COMMON §2).
The used_by column is the import closure, so it can overstate use: a module that Thm 2 imports may contribute only
one lemma to it. Check the declaration-level users with `grep -rn <name> Lean/SmcBvs` before deleting.

## 3. Lemma inventory

- **Every declaration:** `Lean/tasks/SHORT/INVENTORY.tsv` (1388 rows: module, line, kind, name, lines, code lines,
  paper references quoted in its doc comment). Generated by `lean_length.py --decls --ref lean-thm2-original`.
  Most declaration docstrings cite working-note sources (W3-DIST, PROOF.md, X.md, LOCK); the paper-step mapping is
  therefore given per module in §3.1 and for the largest declarations in §3.2.
- Counts at baseline: 593 theorem, 494 lemma, 277 def, 18 structure, 4 abbrev, 2 instance.

### Conventions for §3.1–§4 (drafted by a Sonnet worker from the Lean docstrings and the paper files; labels were found in the files named, "—" = not traceable; survival guesses are hypotheses)

- Appendix labels are written without `\label{}`: `lem:B-*`, `prop:B-*` (A0*), `A1:*`, `A2:*`. THM2 Lemma numbers A.1–A.7, B.1–B.5, C.1–C.9 map to
  `A2:slab, closedform, invariance, smoother, weights, summaries, ratelb`; `A2:scalar, sampvar, isometry, snr, design`;
  `A2:chisq, sizetail, goodprob, ongood, superset, supersums, sagainst, signal, assemble`; Theorem FD = `A2:FD`.
- THM1 (I-1)…(I-7) = "Results used" of THM1.md C.1 (= A1 `A1:sec:inputs`): (I-1) scale `lem:B-scale`; (I-2) window `lem:B-window`;
  (I-3) design event `prop:B-conc` + `lem:B-des`; (I-4) fixed-design core + transfer (`lem:B-aux-core`, `lem:B-aux-transfer`, `lem:B-hell`).
- "by content" / "by title" = matched by the statement or title, not by an explicit citation in the Lean docstring.
- `used_by` is the import-closure column of `modules.tsv`; it overstates actual use (e.g. `ThmS` imports most of `LemmaX`).
- Survival guess: **GENERIC** (infrastructure, definitions), **SHARED-TOOL** (a §A.1 lemma / reused by both theorems),
  **ROUTE** (specific to the present proof route: step assemblies, good-event bookkeeping, constants, onsets).
  Excluded (used_by "-", 4 modules): `SmcBvs` (root), `Design.Basic` (umbrella, 2 code lines), `Size.Tail` (0 code lines),
  `ThmD.NonVacuity` (229 code lines, non-vacuity check only).

### 3.1 Module → paper map (90 modules used by a main)

#### Model / Assumptions

| module | code | used_by | paper step(s) | largest declarations (code lines) | guess |
|---|---|---|---|---|---|
| Model.Data | 23 | T1+T2 | THM1 §1.1 (data, standardisation); A0a `sec:theory-setting`, A0b `sec:B-notation` | ystd(1), yraw(1), ybar(1) | **GENERIC**: definitions |
| Model.Truth | 30 | T1+T2 | THM1 §1.1 (truth, Pₓ, A1); A0a `sec:theory-setting` | TruthSeq(7), TruthSeq.rowLaw(2), TruthSeq.corr(2) | **GENERIC**: definitions |
| Assumptions.Basic | 29 | T1+T2 | THM1 §B (ledger A1–A6), THM2 §2 (L-01…L-07); A0a `sec:theory-setting` | SubGaussian(7), NoNearCollinearity(3), GaussianLinearModel(3) | **GENERIC**: hypothesis structures; change only if the assumptions are restated |

#### Prior

| module | code | used_by | paper step(s) | largest declarations (code lines) | guess |
|---|---|---|---|---|---|
| Prior.ModelPrior | 15 | T1+T2 | THM1 §1.1 (model space Ω, capped BB prior; eq. `space`, `modelprior`) | varpi(2), Omega(2), wPrior(1) | **GENERIC**: definitions |
| Prior.Slab | 17 | T1+T2 | THM1 §1.1 (slab, IG(a₀,b₀)) | slabDens(4), igDens(2), gram(2) | **GENERIC**: definitions |
| Prior.Lemmas | 332 | T1+T2 | [P1] `lem:prior`(a)–(e); THM2 Lemma A.5 (`A2:weights`); A0i `lem:B-aux-prior`, `lem:B-aux-tail` | RPrior_le(62), qPrior_le_pow(29), RPrior_succ(27) | **SHARED-TOOL**: weight/tail combinatorics used by LemmaX §4 and THM2 C.2/C.7 |

#### Posterior

| module | code | used_by | paper step(s) | largest declarations (code lines) | guess |
|---|---|---|---|---|---|
| Posterior.Basic | 25 | T1+T2 | THM1 §1.1 (posterior, eq. `posterior`) | postNum(3), postProb(2), lik(2) | **GENERIC**: definitions |
| Posterior.Conjugacy | 50 | T1+T2 | THM2 Lemma A.2 (`A2:closedform`); [P1] `lem:IGint` | lem_IGint(21), igDens_integral(12), lem_IGint_lintegral(11) | **GENERIC**: conjugacy integrals |
| Posterior.GaussInt | 137 | T1+T2 | — (Mathlib gap: Gaussian integral with PD matrix) | lintegral_exp_neg_quad(40), lintegral_exp_neg_orthDiag(26), lintegral_exp_neg_diag(24) | **GENERIC**: pure analysis |
| Posterior.ClosedForm | 349 | T1+T2 | THM2 Lemma A.1 (`A2:slab`), A.2 (`A2:closedform`); [P1] `lem:slab`, `prop:closed`; A0c `lem:B-score`(a) | lem_slab_lintegral(70), inner_u(44), slab_const(22) | **GENERIC**: closed forms of the posterior |

#### Hellinger

| module | code | used_by | paper step(s) | largest declarations (code lines) | guess |
|---|---|---|---|---|---|
| Hellinger.Basic | 15 | T1+T2 | THM1 §1.1 (d_H, eq. `th-hell`) | hellinger(4), dH(2), phi(1) | **GENERIC**: definitions |
| Hellinger.Reduction | 317 | T1+T2 | THM1 (I-4)(e), D12 D.3; A0c `lem:B-hell` | sqrt_phi_mul_phi(45), pointwise_bound(36), H_id(32) | **SHARED-TOOL**: Lemma H: normal affinity, (H-pop), (H-id); also an input of Cor 2G (D8) |

#### LinAlg

| module | code | used_by | paper step(s) | largest declarations (code lines) | guess |
|---|---|---|---|---|---|
| LinAlg.LambdaMin | 7 | T1+T2 | THM1 A5 (λ_min definition) | lambdaMin(2) | **GENERIC**: definition |
| LinAlg.LambdaMinEig | 96 | T1+T2 | — (guard G-c: lambdaMin = min eigenvalue) | rayleigh_ge_of_eigenvalues(29), lambdaMin_eq_min_eigenvalues(20), le_lambdaMin_iff(10) | **GENERIC**: pure linear algebra |
| LinAlg.Net | 228 | T1+T2 | B2-core Step 3 (1/10-net); THM2 Lemma B.3 (`A2:isometry`), by content | quad_lower_of_net(55), net_lower(50), card_separated_le(50) | **GENERIC**: volumetric net |
| LinAlg.Proj | 159 | T1+T2 | A0i `lem:B-aux-det` (projections), by title | exists_proj(34), colProj_trace_eq_rank(21), colProj_unique(17) | **GENERIC**: projection basics |
| LinAlg.Ridge | 149 | T1+T2 | A0i `lem:B-aux-ridge`; [P1] `lem:slab` deterministic core | ridgeObj_expand(10), sum_pad(9), ridgeSmoother_quad_nonneg(9) | **GENERIC**: ridge least squares |
| LinAlg.Spectral | 3 | T1+T2 | — (umbrella re-export) | — | **GENERIC**: umbrella |
| LinAlg.SpectralCore | 494 | T1+T2 | [P1] `lem:spec`, `lem:slab`; THM2 Lemma A.4 (`A2:smoother`); A0c `lem:B-score`(b)–(d) | QcScore_le_split(41), Msmooth_ge_proj_of_gram(27), one_sub_Msmooth_le_of_gram(26) | **GENERIC**: smoother/score algebra (Msmooth, Qscore, Loewner bounds) |
| LinAlg.SpectralDet | 406 | T1+T2 | [P1] `lem:spec`(e); THM2 Lemma A.4 determinant part; A0c `lem:B-score`(b),(d); A0i `lem:B-aux-det` | Dfac_ge_of_subset(30), DW_step_ge(30), gap_step(27) | **GENERIC**: determinant factor D_S |

#### Probability

| module | code | used_by | paper step(s) | largest declarations (code lines) | guess |
|---|---|---|---|---|---|
| Probability.ChiSquare | 319 | T1+T2 | A0i `lem:B-aux-chi`; [P1] `lem:chi`(a) | mgf_gammaMeasure(33), log_one_add_ge(29), neg_log_one_sub_le(24) | **GENERIC**: chi-square/Gamma tails |
| Probability.Gaussian | 454 | T1+T2 | — (Gaussian tools: stdGaussPi, quad mgf (F4), (F3)) | stdGaussPi_map_mulVec_of_mul_transpose(34), stdGaussPi_map_dotProduct(33), lintegral_exp_quad(31) | **GENERIC**: Gaussian infrastructure |
| Probability.SubExp | 714 | T1+T2 | A0i `lem:B-aux-subg`; THM2 Lemma B.1 (`A2:scalar`), by content | B2_shifted_moments(87), SubG.lintegral_sq_le(63), lintegral_exp_sq_le(60) | **GENERIC**: sub-Gaussian ⇒ sub-exponential Chernoff/Bernstein |

#### Design (L-DES)

| module | code | used_by | paper step(s) | largest declarations (code lines) | guess |
|---|---|---|---|---|---|
| Design.B1 | 203 | T1+T2 | THM1 (I-3) E₁, (b); A0e `lem:B-des`, A0d `prop:B-conc`; THM2 Lemma B.1–B.2 (`A2:scalar`, `A2:sampvar`), by content | B1a_col(51), sum_sq_centered(19), B1a_prob(17) | **SHARED-TOOL**: design event E₁ (sample variances); used by both |
| Design.B2 | 660 | T1+T2 | THM1 (I-2),(I-3)(iii),(v); A0c `lem:B-window`; A0e `lem:B-des`; THM2 Lemma B.3 (`A2:isometry`), by content | gram_floor(96), window_arith(88), window_entropy_le(48) | **SHARED-TOOL**: deterministic design facts: Gram floor, window arithmetic, n_B |
| Design.BR | 409 | T1+T2 | THM1 (I-3)(iv)′; THM2 Lemma B.4 (`A2:snr`), B.5 (`A2:design`), by content; A0e `lem:B-des`(P⁺) | ldes_window(89), E0_prob_sample(70), BR_C_floor(26) | **SHARED-TOOL**: Lemma BR + L-DES assembly (E₀, 𝓔⁺_des) |
| Design.LDes | 573 | T1+T2 | THM1 (I-3) (P); A0e `lem:B-des`; THM2 Lemma B.3, B.5 (`A2:isometry`, `A2:design`) | tail_dir(58), hbd_prob(46), numeric_union(37) | **SHARED-TOOL**: L-DES probability assembly (B2-core, union bound) |

#### Scale

| module | code | used_by | paper step(s) | largest declarations (code lines) | guess |
|---|---|---|---|---|---|
| Scale.Basic | 255 | T1+T2 | THM1 (I-1) / C.4 Step 1; A0c `lem:B-scale`; THM2 Part D Step 1, A.3 (`A2:invariance`) | hellinger_affine(38), rowLaw_affine(28), phi_affine(12) | **SHARED-TOOL**: L-SCALE affine reduction; used by both |

#### Dist/Transfer (Lemma T)

| module | code | used_by | paper step(s) | largest declarations (code lines) | guess |
|---|---|---|---|---|---|
| Dist.Transfer | 139 | T1 | THM1 (I-4)(c), D12 D.4; A0i `lem:B-aux-transfer` | lemmaT(62), Lval_ge(26), pattern_cover(17) | **SHARED-TOOL**: Lemma T statement; T1 only; Cor 2G does not use it (COR2G §2.8) |
| Dist.Transfer.Comb | 201 | T1 | A0i `lem:B-aux-transfer` (internal; T.md, not in THM1) | Transfer.halfFam_shatters_card_le(60), Transfer.trace_cover(59), Transfer.sum_choose_le_pow(38) | **GENERIC**: generic empirical-process machinery: VC/Sauer-Shelah counting (T.md §T.1–T.2) |
| Dist.Transfer.Ghost | 143 | T1 | A0i `lem:B-aux-transfer` (internal; T.md, not in THM1) | Transfer.cantelli(52), Transfer.binom_lower(26), Transfer.variance_cnt_le(21) | **GENERIC**: generic empirical-process machinery: Cantelli + ghost sample (T.md (T1)) |
| Dist.Transfer.Extend | 251 | T1 | A0i `lem:B-aux-transfer` (internal; T.md, not in THM1) | Transfer.step3(66), Transfer.step4(33), Transfer.step2(30) | **GENERIC**: generic empirical-process machinery: rational→real extension (T.md §T.4) |
| Dist.Transfer.PropR | 238 | T1 | A0i `lem:B-aux-transfer` (internal; T.md, not in THM1) | Transfer.ghost_step(72), Transfer.swap_step(50), Transfer.swap_card_le(35) | **GENERIC**: generic empirical-process machinery: Proposition R (T.md §T.3) |
| Dist.Transfer.Rad | 136 | T1 | A0i `lem:B-aux-transfer` (internal; T.md, not in THM1) | Transfer.swap_count(63), Transfer.rad_count(61), Transfer.K2(2) | **GENERIC**: generic empirical-process machinery: Rademacher counting (T.md (T2)) |

#### Dist/LemmaX (fixed-design core)

| module | code | used_by | paper step(s) | largest declarations (code lines) | guess |
|---|---|---|---|---|---|
| Dist.LemmaX | 195 | T1 | X.md §0–§7; A0i `lem:B-aux-core`; THM1 (I-4)(b) | LX.lemmaX_setting(69), LX.postProb_bad_le(54), LX.postProb_le_of_slices(28) | **ROUTE**: Lemma X assembly (lemmaX, slice bookkeeping) |
| Dist.LemmaX.Defs | 17 | T1+T2 | X.md setting; A0i `lem:B-aux-core`; THM1 (I-4)(b) (noiseData, suppF, badX) | badX(4), noiseData(2), suppF(1) | **ROUTE**: definitions for the Lemma X route |
| Dist.LemmaX.Asymp | 34 | T1+T2 | X.md l.62 (n₀ existence); A0i `lem:B-aux-core`; THM1 (I-4)(b) | LX.t_div_N_le(13), LX.tendsto_log_div_sqrt_nat(6), LX.tendsto_rpow_neg_nat(3) | **ROUTE**: n→∞ facts for n₀ |
| Dist.LemmaX.Constants | 313 | T1+T2 | X.md §0 (constants, n₀ (a)–(g)); A0i `lem:B-aux-core`; THM1 (I-4)(b) | LX.exists_n0(105), LX.Setting.suppF_mem_Omega(48), LX.eps2_le(18) | **ROUTE**: constants and onsets |
| Dist.LemmaX.Contrast | 139 | T1+T2 | [P1] §1 contrast coordinates, `thm:T01i`; reused in ThmS/FD/Frame | LX.exists_contrastBasis(54), LX.ycen_eq_zero_of_sy(22), LX.ycen_noise(19) | **GENERIC**: contrast-coordinate identities (no U) |
| Dist.LemmaX.ContrastMarg | 197 | T1+T2 | [P1] `lem:num` core; A0i `lem:B-aux-mix` | LX.inner_gen(67), LX.lintegral_mgen(39), LX.lintegral_likG(35) | **GENERIC**: contrast marginal is a density |
| Dist.LemmaX.GaussDens | 72 | T1+T2 | — (density of stdGaussPi) | LX.stdGaussPi_eq_withDensity(37), LX.prod_gaussPDF(21), LX.lintegral_stdGaussPi(8) | **GENERIC**: measure theory |
| Dist.LemmaX.NumAux | 126 | T1+T2 | [P1] `lem:num` (E[m/f₀]=1); A0i `lem:B-aux-mix` | LX.lintegral_num_model(66), LX.U_mat(11), LX.eC_eq_U(9) | **GENERIC**: numerator identity (Gaussian) |
| Dist.LemmaX.DenAux | 206 | T1+T2 | [P1] `lem:den`; reused by THM2 Lemma C.2 denominator | LX.den_analytic(83), LX.lintegral_ig_gauss(59), LX.window_ineq(56) | **GENERIC**: denominator analytic bound |
| Dist.LemmaX.P1 | 302 | T1+T2 | [P1] `thm:T01i`, `prop:closed`, `thm:Ta`, `lem:num`, `lem:den` | LX.thmTa(94), LX.post_model_eq(56), LX.lemNum(44) | **GENERIC**: locked [P1] results at model level |
| Dist.LemmaX.P1Aux | 81 | T1+T2 | [P1] scaling (2b₀+Q_S) vs (2b₀s_y²+Q^c_S) | LX.Qc_le_den(28), LX.muVec_eq_theta(21), LX.rpow_scale(9) | **GENERIC**: helper |
| Dist.LemmaX.CondLaw | 295 | T1+T2 | X.md §6 inputs; (F1) Gamma tail; Cor 2G (D9) | LX.gauss_tail_generic(108), LX.igMeasure_tail(65), LX.cond_theta(36) | **GENERIC**: conditional laws of v, θ; generic tails |
| Dist.LemmaX.NoiseAux | 197 | T1+T2 | X.md §2 (F1)–(F3); `tail_N1` reused by THM2 Lemma C.3 (G1) | LX.tail_N1(34), LX.sum_card_le(32), LX.tail_N3(30) | **GENERIC**: χ² tails, union bounds |
| Dist.LemmaX.NoiseAux2 | 225 | T1+T2 | X.md §2 helpers; X.md §0 l.60 (window size) | LX.mn_add_le(58), LX.le_mn(30), LX.muVec_mem(21) | **GENERIC**: deterministic helpers for (E1)–(E4) |
| Dist.LemmaX.Noise | 375 | T1+T2 | X.md §1–§2 (X1), event 𝓔_t, (E1)–(E4); A0i `lem:B-aux-core`; THM1 (I-4)(b) | LX.noise_prob(114), LX.noise_E2(83), LX.noise_E3(67) | **SHARED-TOOL**: noise event; reused by THM2 Part C frame |
| Dist.LemmaX.Moment | 1236 | T1+T2 | X.md §3 (X4(b),(c)); A0i `lem:B-aux-core`; THM1 (I-4)(b); THM2 C.2 reuse | LX.mid_prob(144), LX.mid_det(125), LX.layer_sum(107) | **SHARED-TOOL**: mid-size fractional moment; reused by THM2 FD.Frame |
| Dist.LemmaX.SizeAux | 209 | T1+T2 | X.md §4/§5 helpers; `lem:prior`(c); THM2 Lemma A.5(d) reuse | LX.tail_arith(78), LX.prior_tail_le(44), LX.sum_Omega_filter_card(30) | **SHARED-TOOL**: prior ratio, D_{S₀} |
| Dist.LemmaX.SizeTail | 202 | T1 | X.md §4 (X4(a)); A0i `lem:B-aux-core`; THM1 (I-4)(b) | LX.sizeTail_det(147), LX.F1_prob(42), LX.F1ev(4) | **ROUTE**: T1-only size-tail step |
| Dist.LemmaX.Far | 194 | T1 | X.md §5 (X3); A0i `lem:B-aux-core`; THM1 (I-4)(b) | LX.far_det(186) | **ROUTE**: T1-only far-model step |
| Dist.LemmaX.FarAux | 245 | T1 | X.md §5 (X3) first display | LX.gain_arith(40), LX.Qc_ge_far(32), LX.sum_Omega_card(28) | **ROUTE**: T1-only helper |
| Dist.LemmaX.Good | 547 | T1 | X.md §6 (X2); A0i `lem:B-aux-core`; THM1 (I-4)(b) | LX.good_v(92), LX.good_cond(79), LX.good_notbad(72) | **ROUTE**: T1-only good-model step |

#### Dist/Dist1

| module | code | used_by | paper step(s) | largest declarations (code lines) | guess |
|---|---|---|---|---|---|
| Dist.Dist1 | 239 | T1 | THM1 Lemma C.3a (`A1:lem:joint`), (I-4); THM1 (I-4), D12 D.0–D.5 | dist1_good(206), D1.not_size_of_not_badX(17), D1.supSize_eq_S0_card(4) | **ROUTE**: good-event assembly, constants C_T, C⋆ |
| Dist.Dist1.Prod | 70 | T1+T2 | D12 D.0 (design × noise product law) | D1.iidLaw_eq_map(29), D1.noiseEquiv(25), D1.iidLaw_apply(5) | **GENERIC**: measure-theoretic plumbing; reused by THM2 Integrate |
| Dist.Dist1.Meas | 224 | T1+T2 | D12 D.0 (measurability of D↦Π(badX|D)) | D1.meas_badX(31), D1.meas_slabDens(29), D1.meas_postNum(22) | **GENERIC**: Borel measurability; reused by THM2 Integrate |
| Dist.Dist1.Noise | 97 | T1+T2 | THM1 (I-4)(d), (I-5)(b); A0f `lem:B-D-exc` | D1.const_y_null(46), D1.noise_mean_tail(40), D1.meas_dot(3) | **GENERIC**: ε̄ tail, constant y is null |
| Dist.Dist1.Numeric | 143 | T1 | D12 D.4 (η²≤C_T t/n), N2 | D1.etaSq_le(80), D1.d_succ_le(22), D1.ssd_pos_of_not_const(12) | **ROUTE**: numeric constants of the Thm 1 route |
| Dist.Dist1.Pointwise | 132 | T1 | D12 D.3; THM1 (I-4)(e) | D1.dH_sq_good(88), D1.supp_card_le(16), D1.diff_eq(15) | **ROUTE**: pointwise d_H bound on the good event |

#### ThmD (Thm 1)

| module | code | used_by | paper step(s) | largest declarations (code lines) | guess |
|---|---|---|---|---|---|
| ThmD.Statement | 2 | T1+T2 | THM1 §1.2 (signed statement) | — | **ROUTE**: statement; changes only if Thm 1 is restated |
| ThmD.Companion | 14 | T1+T2 | THM1 C.2 (constants), n₀(M) companion; A0f `prop:B-D-explicit`, by content | SubGaussianAt(4), NoNearCollinearityAt(3) | **ROUTE**: n₀(M) statement forms |
| ThmD.Numeric | 110 | T1+T2 | THM1 C.4 Step 0/5, (I-2); A1 `A1:sec:const`; A0c `lem:B-window` | exists_onset_design(51), exists_window_onset(30), exists_onset_six(20) | **ROUTE**: explicit numeric onsets |
| ThmD.Proof | 284 | T1 | THM1 C.4 Steps 0–5 (`A1:sec:proof`); A0f `prop:B-D-explicit` | thm_th_dist_window(206), thm_th_dist(28), thm_th_dist_window_density(17) | **ROUTE**: Thm 1 assembly |

#### ThmS (Thm 2 / Cor 1), top level

| module | code | used_by | paper step(s) | largest declarations (code lines) | guess |
|---|---|---|---|---|---|
| ThmS.Statement | 48 | T2 | THM2 §1.2–1.3 (signed statement) | SelAssumptions(10), nWindow(3), SmallSetFloor(3) | **ROUTE**: statement |
| ThmS.Reduce | 148 | T2 | THM2 Part D Step 1 (`A2:partD`) | TS.PD.selAssumptions_red(30), TS.PD.red_Jsel(15), TS.PD.outerExpLE_of_red(15) | **ROUTE**: reduction to unit noise |
| ThmS.Summaries | 135 | T2 | THM2 Lemma A.6 (`A2:summaries`); A0c `lem:B-post` | TS.hpm_mpm_of_half(24), TS.postProb_model_add_le(20), TS.postProb_model_mono(18) | **SHARED-TOOL**: PIP/HPM/MPM bounds; Cor 2G (D7) |
| ThmS.Consts | 112 | T2 | THM2 Part D Step 5, 7; Cor 1(i) | TS.cor_item1(43), TS.log_p_sqrt_le(10), TS.logdiv_antitone(9) | **ROUTE**: constants, rate r_n |
| ThmS.Design | 284 | T2 | THM2 Part D Step 2, Lemma B.5 (`A2:design`) | TS.PD.design_step(123), TS.PD.gram_floor_one(93), TS.PD.card_union_le_qwin(28) | **ROUTE**: design step; gram_floor_one is a copy of B2.gram_floor |
| ThmS.Integrate | 306 | T2 | THM2 Part D Steps 3–4, (D.1); A0g `prop:B-S-exp` | TS.PD.expectation_bound(117), TS.PD.lintegral_le_good(37), TS.PD.exists_onset_rN(23) | **ROUTE**: integration over the design |
| ThmS.Proof | 167 | T2 | THM2 Part D Steps 5–7; Thm 2, Cor 1 | thm_th_select(111), cor_fixed_effects(30), TS.PD.exists_rate_index(8) | **ROUTE**: Thm 2 / Cor 1 assembly |

#### ThmS/FD (Theorem FD, Part C)

| module | code | used_by | paper step(s) | largest declarations (code lines) | guess |
|---|---|---|---|---|---|
| ThmS.FD.Defs | 34 | T2 | THM2 Theorem FD statement (`A2:FD`) | TS.FDClass(9), TS.Ziv(3), TS.Zi(3) | **ROUTE**: lead-fixed definitions |
| ThmS.FD.Frame | 265 | T2 | THM2 Part C frame (`A2:partC`); Lemma A.4 reuse | TS.msharp_add_le(55), TS.postProb_le_sum_lr(19), TS.postProb_mono(15) | **ROUTE**: frame, n₀ conditions NCond |
| ThmS.FD.Chi | 209 | T2 | THM2 Lemma C.1 (`A2:chisq`) | TS.chi_trunc(55), TS.projDiff_trace(33), TS.chi_upper(18) | **ROUTE**: χ² facts, projection differences |
| ThmS.FD.SizeDen | 292 | T2 | reused by THM2 Lemma C.2 denominator (`A2:sizetail`) | TS.den_win(81), TS.win_pt(79), TS.den_sign(57) | **ROUTE**: sign-adapted window |
| ThmS.FD.SizeScale | 147 | T2 | THM2 Lemma C.2 scale event (`A2:sizetail`) | TS.SG_bad_le(91), TS.SG_imp(23), TS.sy_sq_eq(20) | **ROUTE**: scale event, route R2 |
| ThmS.FD.SizeTail | 312 | T2 | THM2 Lemma C.2 (`A2:sizetail`); Lemma A.5(d) | TS.sizeTail_general(125), TS.sizeTail_msharp(66), TS.prior_tail_msharp(51) | **ROUTE**: size tail in expectation |
| ThmS.FD.GoodDefs | 62 | T2 | THM2 Part C "good event" 𝒢_n | TS.measurableSet_good(36), TS.Good(5), TS.G4(3) | **ROUTE**: good-event definitions |
| ThmS.FD.GoodG12 | 147 | T2 | THM2 Lemma C.3 (G1),(G2) (`A2:goodprob`) | TS.union_chi_le(66), TS.g2_bad_le(28), TS.g1_bad_le(22) | **ROUTE**: good-event bookkeeping |
| ThmS.FD.GoodG34 | 163 | T2 | THM2 Lemma C.3 (G3),(G4) (`A2:goodprob`) | TS.g4_bad_le(75), TS.card_sdiff_le_filter(31), TS.g3_bad_le(30) | **ROUTE**: good-event bookkeeping |
| ThmS.FD.Good | 44 | T2 | THM2 Lemma C.3 (`A2:goodprob`) | TS.good_bad_le(34) | **ROUTE**: P(𝒢ᶜ) ≤ 5/n |
| ThmS.FD.OnGood | 294 | T2 | THM2 Lemma C.4 (`A2:ongood`) | TS.onGood_c(53), TS.onGood_d(39), TS.onGood_b(31) | **ROUTE**: deterministic consequences of 𝒢_n |
| ThmS.FD.Super | 328 | T2 | THM2 Lemma C.5 (`A2:superset`), C.6(a) (`A2:supersums`) | TS.superset_ratio(68), TS.superset_sum_le(36), TS.fd_upsN_ge_one(29) | **ROUTE**: superset ratio and sums |
| ThmS.FD.SuperExp | 220 | T2 | THM2 Lemma C.6(b) (`A2:supersums`) | TS.ups_expect(88), TS.fd_prior_count(70), TS.qN_le_rN(21) | **ROUTE**: expectation of superset sums |
| ThmS.FD.Under | 336 | T2 | THM2 Lemma C.7 (`A2:sagainst`), C.8 (`A2:signal`) | TS.under_ratio_good(81), TS.u_score(46), TS.signal_lower(41) | **ROUTE**: underfitting ratio, signal |
| ThmS.FD.UnderMass | 195 | T2 | THM2 Lemma C.9 (`A2:assemble`) | TS.under_mass_le(93), TS.under_tail_expect(54), TS.u_C_le(21) | **ROUTE**: underfitting mass |
| ThmS.FD.Assembly | 264 | T2 | THM2 Proof of Theorem FD, (C.1),(C.5) (`A2:FD`) | TS.Zi_pointwise(51), TS.signal_kappa(44), TS.Ziv_pointwise(41) | **ROUTE**: pointwise bounds |
| ThmS.FD.Threshold | 261 | T2 | THM2 "The threshold n₀" (`A2:partC`) | TS.m_eps_le(70), TS.m_ev_q(20), TS.m_ev_delta2(20) | **ROUTE**: numeric onsets |
| ThmS.FD.Main | 322 | T2 | THM2 Theorem FD (`A2:FD`) | TS.m_H_expect(87), TS.Zi_expect(41), TS.Ziv_expect(40) | **ROUTE**: FD assembly, n₀ |

Counts of guesses over the 90 rows: GENERIC 39, ROUTE 39, SHARED-TOOL 12.

#### Observations for the shorteners (not verified by diff).
- `ThmS.Design.gram_floor_one` (93 code lines) is documented as a "copy of `gram_floor`" (`Design/B2.lean`, 96 lines) with the A5 hypothesis only at `T`: a redundancy candidate.
- `TS.postProb_mono` (`ThmS/FD/Frame`, 15 lines) and `D1.postProb_mono` (`Dist/Dist1/Numeric`, 10 lines) share a name and purpose (monotonicity of Π in the event): check for a duplicate.
- `LemmaX.Far`, `Good`, `SizeTail` (and `FarAux`) are used by Thm 1 only; Cor 2G (COR2G §2.5–2.6) re-derives the same steps "on 𝓔_t", so a shortening of them is worth coordinating with Cor 2G.
- Appendix A.7 / `A2:ratelb` (rate lower bound, THM2 Lemma A.7) has no Lean counterpart under the mains (grep of `Lean/SmcBvs` found no hit).

### 3.2 Hot spots: the 26 largest declarations under the mains (code lines; 25 plus a tie at 88)

| # | declaration | module | kind | code | paper step | class |
|---|---|---|---|---|---|---|
| 1 | thm_th_dist_window | ThmD.Proof | theorem | 206 | THM1 C.4 Steps 0–5 (`A1:sec:proof`), companion with explicit constants | ROUTE |
| 2 | dist1_good | Dist.Dist1 | theorem | 206 | THM1 Lemma C.3a (`A1:lem:joint`); (I-4) D12 D.0–D.5, event inclusion with C′=33 | ROUTE |
| 3 | LX.far_det | Dist.LemmaX.Far | theorem | 186 | X.md §5 (X3) small far models; `lem:B-aux-core` | ROUTE (T1-only; Cor 2G re-derives) |
| 4 | LX.sizeTail_det | Dist.LemmaX.SizeTail | theorem | 147 | X.md §4 (X4(a)) size above m_n(t) | ROUTE (T1-only) |
| 5 | LX.mid_prob | Dist.LemmaX.Moment | theorem | 144 | X.md §3 Steps 1–3, 5 (fractional moment) | SHARED-TOOL |
| 6 | TS.sizeTail_general | ThmS.FD.SizeTail | theorem | 125 | THM2 Lemma C.2 (`A2:sizetail`) | ROUTE |
| 7 | LX.mid_det | Dist.LemmaX.Moment | theorem | 125 | X.md §3 Step 4 (deterministic union device) | SHARED-TOOL |
| 8 | TS.PD.design_step | ThmS.Design | theorem | 123 | THM2 Part D Step 2, Lemma B.5 (`A2:design`) | ROUTE |
| 9 | TS.PD.expectation_bound | ThmS.Integrate | theorem | 117 | THM2 Part D Steps 3–4, (D.1) (A0g `prop:B-S-exp`) | ROUTE |
| 10 | LX.noise_prob | Dist.LemmaX.Noise | theorem | 114 | X.md §2 (X1), probability of 𝓔_t | SHARED-TOOL |
| 11 | thm_th_select | ThmS.Proof | theorem | 111 | THM2 Part D Steps 5–6 (Theorem 2) | ROUTE |
| 12 | LX.gauss_tail_generic | Dist.LemmaX.CondLaw | theorem | 108 | X.md §6 inputs (generic Gaussian tail) | GENERIC |
| 13 | LX.layer_sum | Dist.LemmaX.Moment | theorem | 107 | X.md §3 (layer/geometric sum; no docstring, from file docstring) | SHARED-TOOL |
| 14 | LX.exists_n0 | Dist.LemmaX.Constants | theorem | 105 | X.md §0 n₀ conditions (a)–(g) | ROUTE |
| 15 | LX.tau_sum | Dist.LemmaX.Moment | theorem | 97 | X.md §3 (no docstring; sum over layers, from file docstring) | SHARED-TOOL |
| 16 | LX.BF_pointwise | Dist.LemmaX.Moment | theorem | 96 | X.md §3 Step 1 (pointwise Bayes-factor bound on 𝓔_t) | SHARED-TOOL |
| 17 | gram_floor | Design.B2 | theorem | 96 | B2(a) Gram floor; `lem:B-des`(iii) | SHARED-TOOL |
| 18 | LX.thmTa | Dist.LemmaX.P1 | theorem | 94 | [P1] `thm:Ta` (model events) | GENERIC |
| 19 | TS.under_mass_le | ThmS.FD.UnderMass | theorem | 93 | THM2 Lemma C.9 (`A2:assemble`) | ROUTE |
| 20 | TS.PD.gram_floor_one | ThmS.Design | theorem | 93 | B2(a) for one set T (copy of `gram_floor`) | ROUTE (duplicate candidate) |
| 21 | LX.good_v | Dist.LemmaX.Good | theorem | 92 | X.md §6 (X2), conditional v | ROUTE (T1-only) |
| 22 | TS.SG_bad_le | ThmS.FD.SizeScale | theorem | 91 | THM2 Lemma C.2 scale event, route R2 | ROUTE |
| 23 | ldes_window | Design.BR | theorem | 89 | L-DES v1.1 at q = q_n(M) (`lem:B-des`; THM1 C.4 Step 4) | SHARED-TOOL |
| 24 | TS.ups_expect | ThmS.FD.SuperExp | theorem | 88 | THM2 Lemma C.6(b) (`A2:supersums`) | ROUTE |
| 25 | D1.dH_sq_good | Dist.Dist1.Pointwise | theorem | 88 | D12 D.3 pointwise bound; (I-4)(e) (no docstring) | ROUTE |
| 26 | window_arith | Design.B2 | theorem | 88 | B2(d) window arithmetic; `lem:B-window`, (I-2) | SHARED-TOOL |

Reading: of the 26, 15 are ROUTE (rows 3, 4, 20, 21 are T1-only or duplicate candidates), 9 SHARED-TOOL, 2 GENERIC. The two largest ROUTE hot spots
(1, 2) are the assemblies; 3–4, 21 are T1-only steps of Lemma X; 6, 8, 9, 11, 19, 22, 24 are THM2 Part C/D steps.

## 4. Cor 2G: What Cor 2G likely needs (COR2G.md) vs. existing SmcBvs

Cor 2G (candidate-problem form, non-Gaussian residuals, size-capped posterior Π^w; Part I(i), I(ii), Part II) is not formalised.
Items cited by its proof (labels as in COR2G.md; "[X]" = Lemma X, "[D]"/"[S]" = Thm 1/Thm 2 files):

| # | COR2G item | existing Lean (module: declarations) or nearest | status |
|---|---|---|---|
| 1 | §0.1 L-SCALE items 1–4,6 (reduction to unit variance) | Scale.Basic: `postProb_affineY`, `dH_affine`, `S0_affine`, `hellinger_affine` | exists (Gaussian truth); item 5 replaced by (P0): none yet |
| 2 | §0.2 contrast identities, [P1] `thm:T01i`; Π^w as capped posterior | LemmaX.P1 `post_model_eq`; LemmaX.Contrast `Qc_eq_Qscore`; Posterior.Conjugacy | exists for Ω; capped space {\|S\|≤m̄_n}: none yet |
| 3 | (D1) [P1] `lem:spec`, [P3] `lem:smoother`: M_S ⪯ n/(n+1) P_S, monotone, lower bound | LinAlg.SpectralCore: `Msmooth_le_scaled_proj`, `Msmooth_mono_cols`, `Msmooth_ge_proj_of_lambdaMin` | exists |
| 4 | (D2) [P3] `lem:det`: 1 ≤ D_S ≤ (n+1)^\|S\|, ratio bound | LinAlg.SpectralDet: `Dfac_le_pow_card`, `Dfac_ratio_le` | exists |
| 5 | (D3) [P1] `lem:prior`, `lem:prior`(c),(d) | Prior.Lemmas: `lem_prior_*`, `wPrior_ratio_le`, `RPrior_le`; TS.FD.SizeTail `prior_tail_msharp` | exists for Ω; restriction to \|S\|≤m̄_n (renormalised π^w): none yet |
| 6 | (D4) [P1] `lem:slab` ridge minimum; Q_{S₀} ≤ ‖e‖²+ρ′ | SpectralCore `Qscore_le_J`, `QcScore_le_split`; LemmaX.P1Aux `Qc_le_den` | exists |
| 7 | (D5) [P3] `cor:diff` (M_T−M_S sandwich) | SpectralCore `Msmooth_ge_proj_of_gram`, `one_sub_Msmooth_le_of_gram`; FD.Super `superset_ratio` (nearest) | nearest only (sandwich form not found by name) |
| 8 | (D6) [P3] `lem:signal` | ThmS.FD.Under `signal_lower` | exists (T2 form) |
| 9 | (D7) L-POST items 1,2,4 for π^w | ThmS.Summaries: `one_sub_pip_le`, `hpm_mpm_of_half`, `postProb_model_*` | exists for the Ω-posterior; "any probability vector" form for π^w: check |
| 10 | (D8) L-HELL (H-pop), general target, and (H-id) | Hellinger.Reduction: `hellinger_sq_le`, `pointwise_bound`, `H_id`, `dH_sq_le` | exists; H_id stated under the model equation (not checked whether it needs Gaussian ε) |
| 11 | (D9) conditional laws, Gamma and χ² tails ([X] (F1), [P1] `lem:chi`(a)) | LemmaX.CondLaw: `igMeasure_tail`, `cond_theta`, `gauss_tail_generic`; Probability.ChiSquare: `lem_chi_a`, `gamma_upper`, `gamma_lower` | exists |
| 12 | (D10), (D11) deterministic superset / S-vs-S′ bounds | FD.Under `under_ratio_crude`, `u_pd_le`; FD.Super; SpectralDet `Dfac_ratio_le`; SpectralCore `Qscore_antitone_cols` | nearest only (statement forms differ) |
| 13 | §1.1 Lemma B (squares and means of sub-Gaussian), net facts | Probability.SubExp `SubG.lintegral_sq_le`, `lintegral_exp_sq_le`, `B2_shifted_moments`; LinAlg.Net | partial infrastructure; Lemma B itself: none yet |
| 14 | §1.2 Lemma E3 (sparse design event ⊆ 𝓔⁺_des), L-DES (i),(iii),(iv)′,(v) | Design.B1, B2, LDes, BR: `Edes`, `EdesPlus`, `ldes_window`, `BR_C_floor`, `gram_floor` | event and floors exist (sub-Gaussian x); E3 under A9″ (non-Gaussian residual): none yet |
| 15 | §1.3 Lemma SC (score sums, sub-Gaussian) | nearest: LemmaX.NoiseAux `tail_N1`, `tail_N3`; Probability.Gaussian `lintegral_exp_quad` (Gaussian only) | **missing** (non-Gaussian version) |
| 16 | §1.4 Lemma PR (sample projections via population-whitened scores) | — | **missing** |
| 17 | §2.3 Lemmas 2.1, 2.2: good event 𝓔_t | LemmaX.Noise: `noise_prob`, `noise_E2`, `noise_E3`, `noise_E4` (Gaussian ε) | nearest; non-Gaussian version missing |
| 18 | §2.4 sizes in (d_t, m̄_n], fractional moment w/o Gaussianity (Steps 1–5) | LemmaX.Moment: `mid_det` (Step 4, deterministic), `mid_prob`, `BF_pointwise` | `mid_det` reusable; Steps 1–3,5 need new (Gaussian-free) proof |
| 19 | §2.5 far models, §2.6 good models ([X] §5, §6; deterministic on 𝓔_t + conditional laws) | LemmaX.Far `far_det`, FarAux; LemmaX.Good `good_cond`, `good_v`, `good_notbad` | exists (Gaussian 𝓔_t); reuse likely |
| 20 | §2.7 Prop X^w (in-sample core for Π^w) | LemmaX `lemmaX`, `postProb_bad_le` | nearest (uncapped Ω) |
| 21 | §2.8 Part I(i): from sample to d_H via (H-pop), no Lemma T | Dist.Dist1.Pointwise `dH_sq_good`; Hellinger.Reduction `H_id`; ThmD.Proof (assembly) | nearest; Lemma T (Dist.Transfer) not needed |
| 22 | §3 Part I(ii): Lemmas 3.1–3.5 (good event, supersets, underfitting, proof) | ThmS.FD.*: GoodG12/G34, OnGood, Super, SuperExp, Under, UnderMass, SizeTail, Main | nearest (Gaussian ε, Ω not Π^w); L-FLOOR (F_λ),(S6) steps not found |
| 23 | §4 Part II: Lemmas 4.1, 4.2, Prop 4.3 (transfer to the family), Thm D, Thm S as inputs | ThmD.Proof `thm_th_dist_window`; ThmS.Proof `thm_th_select` (usable as black boxes) | inputs exist; the transfer argument: none yet |
| 24 | §5 family proposition ((FG), (FJ), (K): kernel, Hoeffding, Fourier bound) | — | **missing** (no Fourier/characteristic-function infrastructure found) |
| 25 | §6 Remarks (Remark 2: L-SIZE-S, L-DES (P⁺), `lem:prior`(c),(d)); §7 counterexample | Design.BR (`E0_prob_sample`, `EdesPlus_prob_sample5`); Prior.Lemmas `lem_prior_c`, `lem_prior_d` | partial; (SZ) lemmas 6.1–6.3 and the §7 counterexample: none yet |

**Clearly missing for Cor 2G:** the non-Gaussian-residual layer (Assumptions A9″, A10; Lemmas B, E3, SC, PR), the size-capped model space / posterior Π^w, the Gaussian-free fractional-moment step of §2.4, the Part II transfer and family proposition (Fourier part), and the §7 counterexample. The deterministic matrix/prior layer (D1–D6, D11) and the Hellinger/posterior-summary tools already exist. Note A9″ and A10 are assumptions of the corollary: `Assumptions.Basic` has the Gaussian `GaussianLinearModel` only.
