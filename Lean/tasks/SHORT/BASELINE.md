# Lean length baseline for the proof-shortening campaign (2026-12-08)

Measured at the frozen tag **`lean-thm2-original` (cbcc3a41)** with
`Lean/scripts/lean_length.py --ref lean-thm2-original` (stdlib Python, no Lean needed). `lean-thm1-original`
(92625225) gives the same Thm 1 rows (Thm 2 only adds files). Both short branches start with identical Lean code,
so this is the "before" column of every SHORT ledger.

**Definitions.** A main's length = the lines of every `SmcBvs` module in the transitive `import` closure of the
module that proves it (Mathlib excluded). "lines" = raw lines; "code lines" = lines with code after removing
comments, doc comments (`/-- -/`, `/-! -/`, nested `/- -/`) and blank lines. A theorem's length = the union of its
mains' closures (a module counts once). Re-measure any time with
`Lean/scripts/lean_length.py --compare lean-thm2-original` (working tree vs. baseline, with the delta).

## Headline

| theorem | modules | lines | code lines |
|---|---:|---:|---:|
| **Thm 1 (+ Cor 2(i))**: 4 mains | 65 | 17694 | **14298** |
| **Thm 2 (+ Cor 1)**: 2 mains | 75 | 20122 | **16104** |
| shared by both | 50 | 13830 | 11009 |
| all six mains | 90 | 23986 | 19393 |

Caveat: the closure is per module, so a lemma that nothing downstream uses still counts while its module is
imported. Deleting dead lemmas shrinks the count; deleting a whole module only if no main imports it any more.

### Lean length ledger: lean-thm2-original

| main | defining module | modules in closure | lines | code lines |
|---|---|---:|---:|---:|
| `thm_th_dist` | `SmcBvs.ThmD.Proof` | 65 | 17694 | 14298 |
| `thm_th_dist_window` | `SmcBvs.ThmD.Proof` | 65 | 17694 | 14298 |
| `thm_th_dist_density` | `SmcBvs.ThmD.Proof` | 65 | 17694 | 14298 |
| `thm_th_dist_window_density` | `SmcBvs.ThmD.Proof` | 65 | 17694 | 14298 |
| `thm_th_select` | `SmcBvs.ThmS.Proof` | 75 | 20122 | 16104 |
| `cor_fixed_effects` | `SmcBvs.ThmS.Proof` | 75 | 20122 | 16104 |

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

## Per module at lean-thm2-original

used_by: T1 = under a Thm 1 main only, T2 = Thm 2 only, T1+T2 = both, - = no main (SmcBvs root, Design.Basic, Size.Tail, ThmD.NonVacuity).

| module | lines | code | used_by |
|---|---:|---:|---|
| `SmcBvs` | 34 | 33 | - |
| `SmcBvs.Assumptions.Basic` | 69 | 29 | T1+T2 |
| `SmcBvs.Design.B1` | 282 | 203 | T1+T2 |
| `SmcBvs.Design.B2` | 823 | 660 | T1+T2 |
| `SmcBvs.Design.BR` | 526 | 409 | T1+T2 |
| `SmcBvs.Design.Basic` | 23 | 2 | - |
| `SmcBvs.Design.LDes` | 711 | 573 | T1+T2 |
| `SmcBvs.Dist.Dist1` | 292 | 239 | T1 |
| `SmcBvs.Dist.Dist1.Meas` | 270 | 224 | T1+T2 |
| `SmcBvs.Dist.Dist1.Noise` | 113 | 97 | T1+T2 |
| `SmcBvs.Dist.Dist1.Numeric` | 166 | 143 | T1 |
| `SmcBvs.Dist.Dist1.Pointwise` | 151 | 132 | T1 |
| `SmcBvs.Dist.Dist1.Prod` | 90 | 70 | T1+T2 |
| `SmcBvs.Dist.LemmaX` | 251 | 195 | T1 |
| `SmcBvs.Dist.LemmaX.Asymp` | 48 | 34 | T1+T2 |
| `SmcBvs.Dist.LemmaX.CondLaw` | 337 | 295 | T1+T2 |
| `SmcBvs.Dist.LemmaX.Constants` | 398 | 313 | T1+T2 |
| `SmcBvs.Dist.LemmaX.Contrast` | 180 | 139 | T1+T2 |
| `SmcBvs.Dist.LemmaX.ContrastMarg` | 221 | 197 | T1+T2 |
| `SmcBvs.Dist.LemmaX.Defs` | 36 | 17 | T1+T2 |
| `SmcBvs.Dist.LemmaX.DenAux` | 230 | 206 | T1+T2 |
| `SmcBvs.Dist.LemmaX.Far` | 218 | 194 | T1 |
| `SmcBvs.Dist.LemmaX.FarAux` | 282 | 245 | T1 |
| `SmcBvs.Dist.LemmaX.GaussDens` | 85 | 72 | T1+T2 |
| `SmcBvs.Dist.LemmaX.Good` | 621 | 547 | T1 |
| `SmcBvs.Dist.LemmaX.Moment` | 1369 | 1236 | T1+T2 |
| `SmcBvs.Dist.LemmaX.Noise` | 428 | 375 | T1+T2 |
| `SmcBvs.Dist.LemmaX.NoiseAux` | 249 | 197 | T1+T2 |
| `SmcBvs.Dist.LemmaX.NoiseAux2` | 277 | 225 | T1+T2 |
| `SmcBvs.Dist.LemmaX.NumAux` | 149 | 126 | T1+T2 |
| `SmcBvs.Dist.LemmaX.P1` | 351 | 302 | T1+T2 |
| `SmcBvs.Dist.LemmaX.P1Aux` | 98 | 81 | T1+T2 |
| `SmcBvs.Dist.LemmaX.SizeAux` | 239 | 209 | T1+T2 |
| `SmcBvs.Dist.LemmaX.SizeTail` | 234 | 202 | T1 |
| `SmcBvs.Dist.Transfer` | 186 | 139 | T1 |
| `SmcBvs.Dist.Transfer.Comb` | 236 | 201 | T1 |
| `SmcBvs.Dist.Transfer.Extend` | 292 | 251 | T1 |
| `SmcBvs.Dist.Transfer.Ghost` | 163 | 143 | T1 |
| `SmcBvs.Dist.Transfer.PropR` | 271 | 238 | T1 |
| `SmcBvs.Dist.Transfer.Rad` | 158 | 136 | T1 |
| `SmcBvs.Hellinger.Basic` | 34 | 15 | T1+T2 |
| `SmcBvs.Hellinger.Reduction` | 397 | 317 | T1+T2 |
| `SmcBvs.LinAlg.LambdaMin` | 21 | 7 | T1+T2 |
| `SmcBvs.LinAlg.LambdaMinEig` | 125 | 96 | T1+T2 |
| `SmcBvs.LinAlg.Net` | 272 | 228 | T1+T2 |
| `SmcBvs.LinAlg.Proj` | 217 | 159 | T1+T2 |
| `SmcBvs.LinAlg.Ridge` | 216 | 149 | T1+T2 |
| `SmcBvs.LinAlg.Spectral` | 35 | 3 | T1+T2 |
| `SmcBvs.LinAlg.SpectralCore` | 676 | 494 | T1+T2 |
| `SmcBvs.LinAlg.SpectralDet` | 508 | 406 | T1+T2 |
| `SmcBvs.Model.Data` | 72 | 23 | T1+T2 |
| `SmcBvs.Model.Truth` | 78 | 30 | T1+T2 |
| `SmcBvs.Posterior.Basic` | 63 | 25 | T1+T2 |
| `SmcBvs.Posterior.ClosedForm` | 457 | 349 | T1+T2 |
| `SmcBvs.Posterior.Conjugacy` | 71 | 50 | T1+T2 |
| `SmcBvs.Posterior.GaussInt` | 168 | 137 | T1+T2 |
| `SmcBvs.Prior.Lemmas` | 392 | 332 | T1+T2 |
| `SmcBvs.Prior.ModelPrior` | 40 | 15 | T1+T2 |
| `SmcBvs.Prior.Slab` | 42 | 17 | T1+T2 |
| `SmcBvs.Probability.ChiSquare` | 400 | 319 | T1+T2 |
| `SmcBvs.Probability.Gaussian` | 552 | 454 | T1+T2 |
| `SmcBvs.Probability.SubExp` | 867 | 714 | T1+T2 |
| `SmcBvs.Scale.Basic` | 349 | 255 | T1+T2 |
| `SmcBvs.Size.Tail` | 9 | 0 | - |
| `SmcBvs.ThmD.Companion` | 44 | 14 | T1+T2 |
| `SmcBvs.ThmD.NonVacuity` | 308 | 229 | - |
| `SmcBvs.ThmD.Numeric` | 130 | 110 | T1+T2 |
| `SmcBvs.ThmD.Proof` | 343 | 284 | T1 |
| `SmcBvs.ThmD.Statement` | 25 | 2 | T1+T2 |
| `SmcBvs.ThmS.Consts` | 140 | 112 | T2 |
| `SmcBvs.ThmS.Design` | 320 | 284 | T2 |
| `SmcBvs.ThmS.FD.Assembly` | 296 | 264 | T2 |
| `SmcBvs.ThmS.FD.Chi` | 276 | 209 | T2 |
| `SmcBvs.ThmS.FD.Defs` | 79 | 34 | T2 |
| `SmcBvs.ThmS.FD.Frame` | 388 | 265 | T2 |
| `SmcBvs.ThmS.FD.Good` | 57 | 44 | T2 |
| `SmcBvs.ThmS.FD.GoodDefs` | 89 | 62 | T2 |
| `SmcBvs.ThmS.FD.GoodG12` | 185 | 147 | T2 |
| `SmcBvs.ThmS.FD.GoodG34` | 195 | 163 | T2 |
| `SmcBvs.ThmS.FD.Main` | 373 | 322 | T2 |
| `SmcBvs.ThmS.FD.OnGood` | 354 | 294 | T2 |
| `SmcBvs.ThmS.FD.SizeDen` | 344 | 292 | T2 |
| `SmcBvs.ThmS.FD.SizeScale` | 180 | 147 | T2 |
| `SmcBvs.ThmS.FD.SizeTail` | 352 | 312 | T2 |
| `SmcBvs.ThmS.FD.Super` | 401 | 328 | T2 |
| `SmcBvs.ThmS.FD.SuperExp` | 248 | 220 | T2 |
| `SmcBvs.ThmS.FD.Threshold` | 299 | 261 | T2 |
| `SmcBvs.ThmS.FD.Under` | 396 | 336 | T2 |
| `SmcBvs.ThmS.FD.UnderMass` | 232 | 195 | T2 |
| `SmcBvs.ThmS.Integrate` | 363 | 306 | T2 |
| `SmcBvs.ThmS.Proof` | 224 | 167 | T2 |
| `SmcBvs.ThmS.Reduce` | 190 | 148 | T2 |
| `SmcBvs.ThmS.Statement` | 137 | 48 | T2 |
| `SmcBvs.ThmS.Summaries` | 174 | 135 | T2 |
