# R1 fallback for the fixed-design proof

The seven replacements in [R1_fallback.tex](R1_fallback.tex) use inclusive line numbers from the Git blob at a504edfa, Manuscript/jrssb_draft/appendix/A1_thm1.tex. Copy each block body into its old range, working from the bottom up. The fixed-design definition (50–65), lemma statement (119–129), four-class partition (196–198), and theorem and corollary statements are outside the blocks. The separate ridge lemma (67–87) still has callers in the base manuscript, including Appendix A.4. The fallback proof uses only the ordinary smoother and column projections.

## Step map and measured length

| Base lines | Part | Replacement | Old → new lines |
|---|---|---|---:|
| 94–96, 98 | Witnesses | One small-support projection constant controls both the cross term and the projected noise. The moment pays one signal penalty. | 4 → 4 |
| 142–195 | Notation and Steps 1–2 | Evaluate the true-model objective at the truth. Bound the superset objective from below by its least-squares residual. Keep (G1) and (G2). Project off the true support for (2a) and onto the union support for (2c). | 54 → 34 |
| 200–226 | Step 3 | The large-model mixture and Markov bound use the same $b_\pm$ and $\mathsf Q_{S_0}\le\|\mathsf e\|^2+\bar{\mathsf B}$. If $m=K$, the sum defining $\mathsf H_t$ is empty. | retained |
| 228–271 | Step 4 | Keep $S\mapsto S\cup S_0$, its multiplicity, the fractional power, Jensen on (ND), and the geometric tail. Use the chi-square moment for each fixed union. | 44 → 30 |
| 273–281 | Step 5 | Use (2c) in the quadratic expansion. The likelihood gain and the sum over far models (282–294) then apply verbatim. | 9 → 9 |
| 303–308 | Step 6 | Use (2c) again for the scale. The conditional centre bound, inverse-gamma and Gaussian tails give the same error budget. | 6 → 6 |
| 335 | Step 7 | The three exceptional probabilities now sum to $5e^{-t}$. | 1 → 1 |

Across the replacement ranges, 118 source lines become 84, saving **34 lines**. This includes internal blank lines and excludes draft markers. It falls below the plan's estimate of 45–75 lines. The externally cited ridge lemma, the full Jensen argument and (2a)–(2c) all remain. The count measures source lines only.

## Constants and thresholds

Here $N=n-1$, $\mathsf e=Ce$, $B=\bar{\mathsf B}=\mathsf B+\mathsf B'$, and $\rho=(\|\mu\|^2+\|\theta^*\|^2)/n\le B$. In the next table $C_i=C_{X,i}$ is an internal constant. The theorem's $C_1$ is given separately below.

| Quantity | Base | Fallback |
|---|---|---|
| $C_1,C_2,C_3$ (internal) | $3A+5,\ 2\bar s+1+[\bar s(A+2)+5]/\log 2,\ 34C_1+3$ | Same. $C_3t$ now bounds the projection energy on $S\cup S_0$ as well as on $S$. |
| $C_4$, $x_k$ | $34(A+1)+2,\ k(\log p+1)+t+1$ | Both removed with the scalar Gaussian event. The (G2) union retains its own level $k(\log p+1)+t$. |
| $C_5$ | $\max(32C_4,8C_3,8B,48/\log 2)$ | $\max(16C_3,8B,48/\log 2)$ |
| $C_6$ | $C_3+2\sqrt{2C_4C_5}+C_5$ | $C_3+2\sqrt{C_3C_5}+C_5$ |
| $C_7,\ C_X$ | $2(2b_++C_6+11),\ \max(4(71+C_3+C_5),C_7)$ | Same formulas evaluated at the new $C_5,C_6$. |
| $C_8$ | $4^{\bar s+1}(8A+4)^{\bar s/2}e^{3B/2}$ | $4^{\bar s+1}(8A+4)^{\bar s/2}e^{B/2}$. The pointwise signal cost falls from $3B$ to $\rho$. Its fractional exponential costs at most $e^{\rho/2}\le e^{B/2}$. |
| Probability budget | $4e^{-t}$ for (G1)–(G3), $6e^{-t}$ in Step 7 | $3e^{-t}$ for (G1)–(G2), $5e^{-t}$ in Step 7. The large-, medium- and far-model masses are each at most $e^{-t}$ on their respective events. The good-model conditional bound is $4e^{-t}$, giving $7e^{-t}$ posterior mass on the intersection. |

The size bound for (2c) is $\lvert S\cup S_0\rvert\log n\le32t+(2s_0+1)\log n\le34t$. Here $2s_0\log n\le(A+1)\bar s\log n\le t$ and $\log n\le t$. The cap gives $\lvert S\rvert\le m$, so (G2) covers the union even when $m=K$ or the union lies outside $\Omega$. Empty supports have projection zero. Rank-deficient designs use the actual rank in the chi-square moment. The determinant bound in Step 4 is (ND) averaged over the entire layer at fixed $j$.

| Threshold or witness | Dependence and checks |
|---|---|
| $b_-,b_+,\eta_1,\eta_2,\mathsf u_{n,t},\mathsf c_A$ | Original formulas. In (2a), the loss from projecting off $S_0$ is budgeted in $N\eta_2$. The original sandwich $\eta_2\le1/11$ suffices. |
| $M_X$ | $\max(16,(A+1)\bar s,\log C_8,5+B)$, using the new $C_8$. It depends only on $(\bar s,A,\mathsf B,\mathsf B')$. In particular $4\cdot2^{\bar s}\le C_8$ still pays for Step 5, and $5+B$ still pays for Step 3. |
| $n_X$ | As at base lines 103–109, use the least integer at least $\max(e^8,2\bar s,4(B+1))$ from which all three conditions hold. They are $n^{1/8}\ge e^{\bar s}\sqrt{8A+4}/\sqrt{c_D}$, $\sqrt n\ge C_7^2$ with the new $C_7$, and $\eta_2<1,\ \mathsf u_{n,t}\le1+1/(8A+2)$ at $t=\sqrt n$. They hold eventually since $\eta_2(n,\sqrt n)\to0$ and $\mathsf u_{n,\sqrt n}\to1$. Monotonicity covers all $M_X\log n\le t\le\sqrt n$. Dependence is only on $(\bar s,A,\mathsf B,\mathsf B',c_D)$. |
| $m_n(t),j_t$ | Original minimum with $K$ and $j_t=\lceil32t/\log n\rceil$. Neither changes the onset. The rank bound $s_0+j$ gives the same geometric factor $n^{-j/8}$ and tail $2e^{-4t}$. |
| $C_\star,M_{0\star},n_{0\star}$ | In the base contraction witnesses take $\bar s=s,\ \mathsf B=2\bar\kappa,\ \mathsf B'=16\bar\kappa/c_\psi,\ c_D=(c_\psi/8)/(1+c_\psi/8)$. Then $C_\star=(C_X^2+C_X/2+1+C_T)^{1/2}$ with $C_T=4[34(A+7)+8]$, $M_{0\star}=M_X$ and $n_{0\star}=n_X$. Maximizing over $0\le s_0\le s$ is valid because $C_X$ is independent of $\bar s$ and $M_X,n_X$ are nondecreasing in $\bar s$. Both $C_X$ and $C_\star$ are independent of $L$. |
| Theorem witnesses | $C_\star\ge1,\ M_{0\star}\ge16,\ c_H=1/(4C_\star^2),\ M_0=\max(1,C_\star^2M_{0\star}),\ C_1=33/C_\star^2$. In particular $C_1/c_H=132$, $C_1\le33$, $C_1M_0\ge528$, and $c_HM_0\ge4$. The factor $33$ uses $j_t\le33t/\log n$. The theorem's $C_1$ depends only on $(s,A,c_\psi,\bar\kappa)$. |
| $n_0^{\rm A}$ | Original maximum of $n_{0\star},3,2s,n_B(s,A,L),\lceil6^{1/c_H}\rceil,n_R(A,L,c_H)$. The index $n_B$ ensures the design window bound, and $n_R$ absorbs the exponential design error uniformly for $t\le\sqrt n$. Only these two terms introduce $L$. |
| $n_0(M)$ | Original maximum of $n_0^{\rm A},n_M,n_{C_qM+1}$. Here $n_M$ depends only on $M$ and ensures $M\log n\le\sqrt n$. The only sequence-dependent term is the A4/A5 onset at $C_qM+1$. Corollary 2(i) uses $s_{\mathcal C}$, its own candidate onset and the actual target size as centre. |

## Lean handoff

The table covers the frozen modules under Lean/SmcBvs/Dist/LemmaX. Lean uses some looser numerical witnesses. Its projection event has $4t$ and $\mathtt{CAp}=4A+6$, so $\mathtt{CP}=34\,\mathtt{CAp}+4$ also pays for the union with the same $34t$ size bound.

| Module(s) | Impact |
|---|---|
| Defs | Keep noiseData, suppF and badX. |
| Constants, Asymp | In Constants, bypass Cx, use $16\,\mathtt{CP}$ in Lam and $2\sqrt{\mathtt{CP}\,\mathtt{Lam}}$ in CQ. Propagate through Cbeta, Cv, C and the onset inequalities. The existing Asymp lemmas give the same limits. |
| Core | Keep Setting, projSq_eq, oneSub_sq_le, le_mn and mn_add_le. The proof no longer calls xk or tail_N3. In Par.C5 the sharper exponential is $e^{B/2}$. Lean's other prefactors and M0 convention can still be used. |
| Noise, NoiseAux, NoiseAux2 | Drop NoiseEv.N3. In noise_prob sum the N2 failure over nonempty sizes (the current sum_card_le includes size zero), or keep the looser formal failure bound. Factor the projection calculation in noise_E3 to cover all $T\supseteq S_0$, including $S_0$. To retain noise_E2's sharper upper scale $2(\mathsf B+1)$, use $2\lvert\mu^\top e\rvert\le\|\mu\|^2/2+2\|P_{S_0}e\|^2$, $\|P_{S_0}e\|^2\le N(\eta_2-\eta_1)$, $n\ge4$ and $\eta_2\le1/11$ with Lean's epsilons. Replace the second field of NoiseCons.E4 by the union-projection estimate. Reuse muVec_mem and colProj_eC from NoiseAux2. |
| Moment | In BF_pointwise use P1Aux's Qc_le_den and the projected lower residual. Replace Dp in Hfun by the union's column projector and $3B$ by $B$. In lintegral_Hfun use lintegral_exp_le_proj with both matrices equal to that projector, and colProj_colSub_trace for the rank. This bypasses lemV_upper, the two modified smoothers and their comparison. Update the exponent in the layer prefactor and the measurability proof. Keep mid_det, Jensen, the layer sum, geometric tail and mid_prob interface. |
| FarAux, Far | Keep Qc_ge_far. Derive the shared cross-term estimate via membership of $(I-M_S)\mu$ in the union's column space, projected Cauchy–Schwarz and oneSub_sq_le. Use it in far_gap and replace the N3 call in far_det. The likelihood gain and mass sum still apply. |
| Good, CondLaw | In Good.good_Qc_sub use the same cross-term estimate. Carry the revised CQ through good_scale and good_v. The conditional centre, IG and Gaussian tail arguments still apply. CondLaw needs no new tail lemma. |
| P1Aux, P1, Ell, SizeAux, SizeTail | Reuse the true-model denominator bound, model ratios and large-model tail. E2's scale conclusions still supply their old hypotheses. |
| Contrast, ContrastMarg, DenAux, GaussDens, NumAux | Contrast coordinates, densities, denominator and integration are used as before. |
| ModelMass, Retained | The same retained sets, model partition and posterior mass identities apply. |

In the parent module Dist/LemmaX.lean retain the four slices in postProb_bad_le and the conclusions of lemmaX_setting and lemmaX. Use the new noise bound in the final union or weaken it to the old upper bound. Formal re-verification remains with the Lean department.
