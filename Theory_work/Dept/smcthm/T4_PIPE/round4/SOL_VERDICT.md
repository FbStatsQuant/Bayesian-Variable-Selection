Verdict: NOT DIVERGENT

## Comparison

The two diffs against Round 3 A each contain a change record and the same replacement paragraph for Check 8. The change records differ in detail. The Check 8 text is identical and follows the judge's J3-1 wording. Parts 1–4, the remarks, and the proofs are identical to the common base. [Round 3 base](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/T4_PIPE/round3/DRAFT_A.md:502), [Round 4 A](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/T4_PIPE/round4/DRAFT_A.md:508), [Round 4 F](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/T4_PIPE/round4/DRAFT_F.md:510), [J3-1 ruling](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/T4_PIPE/round3/JUDGE_RULINGS.md)

## Check 8 and the boundary cases

- **Terminal evidence and PIP noise.** At $t=T$, the terminal test in Lemma 6 gives
  $$
  \operatorname{Var}(U_T(f)\mid\mathcal F_{T-1})
   =\frac{z_T^2}{N}\bigl[\Phi_T(f^2)-\Phi_T(f)^2\bigr].
  $$
  For evidence $f=1$, so $U_T(1)=0$ identically. For a PIP the terminal term vanishes when $h_j$ is constant. Positive conditional variance is possible. For example, if $K<p$, the pre-Gibbs probability for $j$ is positive at the empty model and zero at a size-$K$ model omitting $j$. With positive probability an independence move at the end of each preceding round puts the particle at either prescribed state, and the Gibbs-$j$ move comes first in every measured round. Thus the two distinct mark values are possible from any preceding population. [Definition 1](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/T4_PIPE/round4/DRAFT_A.md:101), [Lemma 6](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/T4_PIPE/round4/DRAFT_A.md:311)
- **$p=1$ and constant marks.** The Gibbs pair is always $\{\emptyset,\{1\}\}$, so each measured recording equals $\pi(\{1\})=\mathrm{PIP}_1$. The recordings are constants and therefore independent in the probabilistic sense. The revised warning about within-path independence is appropriate as a general restriction on the proof. It allows such degenerate cases.
- **$N=1$, $T=1$, and $R=1$.** At $N=1$ there is one terminal path with four recordings. The variance identity still applies. At $T=1$ the evidence uses only the start sample, and the one terminal resampling and the subsequent rounds can still contribute PIP noise. At $R=1$ the proof applies directly to the single island and needs no assumption about other islands.
- **Shared ancestry.** Both leave the phrase “paths share ancestors” unqualified. It is accurate as a description of a possibility, but fails as a universal assertion. At $N=1$ there is no pair of distinct paths. At $N\ge2$ and $T=1$, all $N$ resampling labels can be distinct with positive probability because every weight is positive. Even when ancestor labels coincide, the terminal records are iid conditional on $\mathcal F_{T-1}$ by Lemma 2. The proof uses one bounded mark per terminal path and makes no general independence assumption on its four component recordings. [Lemma 2](C:/Users/felip/BVS-wt/T4/Theory_work/Dept/smcthm/T4_PIPE/round4/DRAFT_A.md:246)

## Reasons for the verdict

Both drafts make exactly the same mathematical claims and implement J3-1 with identical wording. Their qualifications about terminal noise and within-path dependence cover the listed boundary cases. The remaining ambiguity about shared ancestry occurs in both drafts and leaves the conditional sampling proof intact.
