import SmcBvs.LinAlg.SpectralCore
import SmcBvs.LinAlg.SpectralDet
import SmcBvs.LinAlg.Net

/-!
# Linear algebra of the score ([P1] lem:spec; L-SCORE(1)) — umbrella module

This module only re-exports the files that make up the linear algebra of the score.

* `LinAlg/Ridge.lean`: ridge least squares (`ridgeObj`, `ridgeSmoother`, completing the square),
  Loewner order via quadratic forms, zero-padding along an injection.
* `LinAlg/Proj.lean`: `colSub A S`, the orthogonal projection `colProj A` with its characterisation.
* `LinAlg/LambdaMinEig.lean`: `lambdaMin C` = least eigenvalue; Rayleigh iff `le_lambdaMin_iff` (G-c).
* `LinAlg/SpectralCore.lean`: `Qscore`, `Msmooth`, `QcScore`, `McSmooth`; lem:slab (deterministic part),
  lem:spec (a), (b), (c), (d) and X.md §1(ii).
* `LinAlg/SpectralDet.lean`: lem:spec (e), the determinant factor `Dfac`.
* `LinAlg/Net.lean`: the `1/10`-net of a sphere (`exists_net`, `≤ 21^d` points) and the net-to-sphere
  lemma of B2-core (`net_lower`, `quad_lower_of_net`, `exists_net_linear`); used by `Design/B2.lean`.

Name map (`n ≥ 1` throughout; `c`-versions have `c > 0`):

* lem:slab, min representation and `Q ≥ 0`: `QcScore_eq_Jc_min`, `QcScore_le_Jc`, `QcScore_nonneg`,
  `Qscore_le_J`, `Qscore_nonneg`.
* lem:spec (a), `Q = Yᵀ(I−M)Y`: `Qscore_eq_dot`; `M = n((n+1)AAᵀ+I)⁻¹AAᵀ`: `Msmooth_eq_resolvent`.
* lem:spec (b): `Msmooth_posSemidef`, `Msmooth_le_scaled_proj`, `Qscore_ge_proj`, `Qscore_ge_norm`;
  `McSmooth_posSemidef`, `McSmooth_le_proj`, `McSmooth_eigenvalues` (eigenvalues in `[0, n/(n+c)]`).
* lem:spec (d) / X.md §1(ii): `QcScore_antitone_cols`, `QcScore_mono_c`, `McSmooth_mono_cols`,
  `McSmooth_anti_c`, `Msmooth_mono_cols`, `Qscore_antitone_cols`.
* lem:spec (c): `Msmooth_ge_proj_of_lambdaMin`, `one_sub_Msmooth_le_of_lambdaMin`
  (and the Gram form `…_of_gram`).
* G-c: `lambdaMin_eq_min_eigenvalues`, `le_lambdaMin_iff`.
* lem:spec (e): `Dfac_eq_prod`, `one_le_Dfac`, `Dfac_le_pow_card`, `Dfac_ratio_le`, `Dfac_ratio_ge`,
  `Dfac_ratio_ge'`, `Dfac_ratio_ge_lambdaMin`.  The ratio bounds are proved by adjoining one column
  at a time (matrix determinant lemma on `W = AAᵀ`), not by Cauchy interlacing.
-/
