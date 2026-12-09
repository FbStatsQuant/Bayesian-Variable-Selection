# Route scout — Theorem 2 and Corollary 1

**Recommendation.** Condition on Theorem 1's design event at level **one**. Split models according to whether their completion \(D=S\cup S_0\) fits the existing design window. This removes the separate size cutoff. On the window, one full-block Gaussian event, one truncated first moment and one population lower bound suffice. Both expectations follow from the same partition. Every constant and starting index in the statements survives.

Locations below use A2 for Manuscript/jrssb_draft/appendix/A2_thm2.tex, A1 for A1_thm1.tex, A0e for A0e_design.tex and A0t for A0t_tools.tex. Estimates refer to the **current 500 physical lines of A2**, with comparable wrapping and 57 lines/page. The locked sources are sections/04_main_results.tex 45–95, 108–112, sections/03_assumptions.tex (A1–A7′) and the corresponding Appendix B remarks.

## Ranked candidates

| Rank | Current paper lines → proposed route | A2 lines saved | Lean impact and risk |
|---|---|---:|---|
| 1 | A2 31–107, 395–409 → cite A0e 33–42, 55–116, 213–215 at \(M=1\), then condition on the raw design. | 48–62 | Zero new concentration. ThmS/Design.lean already uses this event and energy constant. Changes to its signal output are costed in 2. Low risk. |
| 2 | A2 52–61, 98–128, 242–262, 301–335 → derive lost signal from A7′(a) in population coordinates. Use the weak floor in the fit comparison. Remove \(J^{\rm samp}\), sample BM, \(\varphi_0,\eta_n,E_n\) and the strong sample floor. | 32–47 incremental to 1 | ThmS/FD/{Defs,Frame,OnGood,Under}, ThmS/{Design,Integrate}. About 400–700 lines touched, 150–350 net removed. Low mathematical risk, medium interface risk. |
| 3 | A2 155–204, 87–96 → split at \(\lvert S\cup S_0\rvert>q\), using the existing \(q=q_n(1)\). Apply the density comparison from A1 Step 3. An \(O(n)\) denominator cost now suffices. | 32–40 | FD/{SizeScale,SizeDen,SizeTail} contain 874 physical lines. About 180–320 new/reworked, 350–600 net removed if callers migrate. Retain shared Dist/LemmaX/{ContrastMarg,NumAux,DenAux,SizeTail} for T1. Low mathematical risk, medium Lean risk. |
| 4 | A2 206–240, 265–299, 337–341 → use G1 and the size-dependent full-block event proved in A1 162–173. One Gaussian exact-power bound handles both \(j>0\) and \(j>j_0\). | 30–43 incremental to 2 | FD/{GoodDefs,GoodG12,GoodG34,Good,Super,SuperExp,Threshold}. About 400–750 lines touched, 200–450 net removed. Low risk if the increment dimension is retained in the moment bound. |
| 5 | A2 5–29, 376–395, 425–500 → one opening, one failure convention, one Markov step and compressed complements. Keep the rate lower bound and strict PIP threshold complement. | 32–49 | Zero Lean for prose alone. Low risk. |
| 6 | A2 343–374, 411–424 → sum once over models missing any member of \(J_n\), then add strict supersets for (b). Integrate and maximise over support sizes once. | 17–26 | FD/{UnderMass,Assembly,Main}, ThmS/Integrate. About 150–350 lines touched, 60–160 net removed. Low risk. |

Combined allowance **190–255 A2 lines (3.3–4.5 pages)** after overlap, leaving about 245–310 including complements. No shared-tool deletion is needed for this estimate. Approximate net Lean saving 750–1,450 physical lines, conditional on re-verification. Keeping legacy internal lemmas as adapters reduces that saving. Every ranked item has **zero statement/assumption impact**. Ranks weigh incremental saving, risk and dependencies. The derivation below gives one compatible package.

## 1. Condition on one design event

Use A2:invariance (or lem:B-scale for the joint transformation) to put \(\alpha^*=0,\sigma_*=1\). The rescaling preserves \(S_0,b_j,J_n\), A6's ratio, A7′ and its onset. Put \(N=n-1,\ k=s_0,\ L_n=\log n,\ q=\min(p,\lceil C_q L_n\rceil)\). For \(n\ge\max(3,2s,n_B,n_{C_q+1})\), let \(\mathcal D=\mathcal E^+_{\rm des}(q)\). A0e (P+), (i)–(v) give

\[
 P(\mathcal D^c)\le5p e^{-c_2 n/L^4},\quad p_{\rm ret}=p,\quad S_0\in\Omega,\quad
 \|\mu\|^2\le 2\bar\kappa n,\quad
 \lambda_{\min}(G_T)\ge g_0=c_\psi/8\quad(1\le |T|\le q).
\]

In particular \(D_{T\cup J}/D_T\ge[c_D(n+1)]^{|J|}\) for disjoint \(T,J\) in the window, \(c_D=g_0/(1+g_0)\). Conditional on this raw design, \(z=Ce\) is standard Gaussian on \({\bf1}^\perp\), \(y=\mu+z,\ b=b_0\|y\|^2/N\); a constant response has probability zero. A1 132–144 gives \(Q_T=y^\top(I-\mathsf M_T)y\) **on the response scale** and scores \(\ell(T)=w(|T|)D_T^{-1/2}(2b+Q_T)^{-\nu}\) for every subset, including completions above \(K\). Finite posterior sums are Borel on the retention/defined stratum. There is no need to construct another posterior on synthetic observations.

## 2. Population separation and the underfit likelihood ratio (Pod 1 R2)

Fix \(S\) missing \(j\in J_n\), with \(|S\setminus S_0|\le j_0(k)\) and \(|D|\le q\). The sample-standardised columns span the same space as the centred raw columns, so the lost signal satisfies

\[
 \Delta_S=\|(I-P_S)\mu\|^2=\inf_{a,v}\sum_i(x_i^\top\beta^*-a-x_{i,S}^\top v)^2
 \ge \tfrac n2\inf_v {\rm Var}(x^\top\beta^*-x_S^\top v)
 \ge \tfrac n2\varphi^2 b_j^2
 \ge \tfrac{C_\beta^2}{2}\log(p\sqrt n)\ge4c L_n,\qquad c=C_\beta^2/16 .
\]

A0e(ii) applies with \(w_l={\rm sd}(x_l)(\beta_l^*-v_l{\bf1}_{l\in S})\), extending \(v\) by zero, and an intercept absorbing the population means. A7′(a) applies on exactly \(D=S_0\cup(S\setminus S_0)\); \(|w_j|=b_j\) for every \(v\). This covers \(S=\emptyset\) and allows arbitrarily small other effects. A7′(b) enters only when identifying \(J_n=S_0\) from \(n_\beta\) onwards.

Write \(a_D=2b+\|(I-P_D)z\|^2\). On the Gaussian event of §4, uniformly for completions in the window,

\[
 N/2\le a_D\le2n,\qquad
 0\le Q_D-\|(I-P_D)z\|^2\le h,\qquad
 h=(1+1/g_0)\|y\|^2/(n+1)=O_{\bar\kappa,c_\psi}(1).
\]

This uses A0t:ridgefit at the weak floor, multiplied by \(s_y^2\). For arbitrary \(S\), the lower RSS bound and nested projections give \(2b+Q_S\ge a_D+V_S\), with \(V_S=\|(P_D-P_S)y\|^2\). At \(d=|D|\le k+j_0\), §4 gives

\[
 \|(P_D-P_S)z\|^2\le \|P_Dz\|^2
 \le[(3A+5)(k+j_0)+3]L_n\le4C_*(k,A)L_n<cL_n.
\]

Indeed \(3A+5\le8A,\ k\le j_0/3\) and \((32/3)Aj_0+3\le4C_*(k,A)\). Hence \(\sqrt{V_S}\ge\sqrt{\Delta_S}-\sqrt{cL_n}\ge\sqrt{cL_n}\). A2:weights(a) and A2:smoother(e) bound the prior and determinant price by \(B_n=(2p)^k(n+1)^{k/2}\le C_s n^{(A+1/2)k}\). For sufficiently large \(n\),

\[
 \ell(S)/\ell(D)\le B_n\, (1+h/a_D)^\nu(1+cL_n/a_D)^{-\nu}
 \le C B_n (1+cL_n/(2n))^{-\nu}\le C B_n n^{-c/8}\le Cn^{-2}.
\]

Use \(\log(1+x)\ge x/2\) at \(x=cL_n/(2n)\le1\) and \(\nu\ge n/2\). The last step uses the printed \(c>c_0(s,A)\ge32[k(A+1)+2]\); the other printed branch \(c_0\ge4C_*\) paid for the noise. This verifies sufficiency of **exactly** \(C_{\rm sel}=4\sqrt{c_0(s,A)}\), with the printed \(C_*,j_0,C_q\). Publishing a smaller constant (ST-1) is a separate statement-changing **OPTION**. No bound on the size of \(V_S\) is required.

## 3. Size tail without another cutoff or a sharp Gamma estimate

Let \(\mathcal L=\{S\in\Omega:|S\cup S_0|>q\}\). If \(q=p\) it is empty. Otherwise \(q=\lceil C_q L_n\rceil\) and \(\mathcal L\subseteq\{|S|>q-k\}\), with \(q\ge k\). A0t:weights gives \(\sum_{\mathcal L}w(|S|)\le2^{k-q}\), \(w(k)^{-1}\le2(2p)^k\). This split enforces A5 on every small completion, even ones outside \(\Omega\), at the original \(n_{C_q+1}\).

On the event \(H\) of §4, \(0<b_-\le b\le b_+\) for constants depending only on \(\bar\kappa,b_0\). Let \(f_0\) be the true density on the contrast space and \(m_u(T;\cdot)\) the density of A0t:mix at fixed scale \(u\). The score is proportional to \(w(|T|)m_b(T;y)\). The IG envelope (A2 174–177) bounds the numerator by a constant times the mixture at \(b_-\) and the denominator below by a constant times the mixture at \(b_+\). A2:slab evaluated at the true coefficient gives \(Q_{S_0}\le\|z\|^2+\rho\), where \(\rho=(\|\mu\|^2+\|\theta^*\|^2)/n\le2\bar\kappa(1+1/g_0)\).

For a short denominator proof, integrate the A0t:mix representation for \(m_{b_+}(S_0;y)/f_0(y)\) on \(1\le v\le1+1/n\). There \(v^{-N/2}\ge e^{-1/2}\), \(\|z\|^2/2-Q_{S_0}/(2v)\ge-\rho/2\), and the fixed IG density has a positive infimum on \([1,2]\). The ratio is at least \(C^{-1}D_{S_0}^{-1/2}/n\) for every \(z\). For each \(S\), \(E_e[m_{b_-}(S;y)/f_0(y)]=1\). Positivity and \(D_{S_0}\le(n+1)^k\) give, when \(\mathcal L\ne\emptyset\),

\[
 E_e[{\bf1}_H\pi(\mathcal L)]\le C n(n+1)^{k/2}\sum_{\mathcal L}w(|S|)/w(k)
 \le C n^{1+(A+1/2)k}2^{-q}
 \le C n^{-7},
\]

since \(C_q\log2=2s(A+2)+8\). Only the fixed-scale numerator is integrated; the random \(b\) cannot be substituted into the unit-expectation identity.

**Variants and ST-2.** A1 200–225 already proves the same \(O(n)\) density comparison using \(x^\nu e^{-x}/\Gamma(\nu)\le\nu\). Theorems 1 and 2 could share that numerator/denominator inequality. Alternatively use the existing \(m=m_n(\log n)\) (A1 62–64, A0e(g)). If \(m<K\), its defining \(3\log n\) gives \(E_e[{\bf1}_H\pi(|S|>m)]\le Cn^{-3}\) by substituting \(2^{-m}\) for the prior mass in the first display bound. This alternative may cost less in Lean because mcut and window_min_le already exist. Both routes use the algebra of A1 Step 3. The full fixed-design lemma (A1 119–128) requires \(t\ge M_X\log n\); invoking it at \(t=\log n\) would be invalid.

If keeping the old \(m^\sharp\), the \(O(n)\) factor loses the rate. The dossier's RC-1 then supplies a valid stronger denominator: integrate \(t^\nu e^{-t}\) on \([\nu,\nu+\sqrt\nu]\) and use the second derivative of \(\nu\log t-t\) to get \(\Gamma(\nu+1)\ge e^{-1/2}\sqrt\nu\,\nu^\nu e^{-\nu}\). Hence \(x^\nu e^{-x}/\Gamma(\nu)\le e^{1/2}\sqrt\nu\), sufficient with A2:weights(d). Standalone fallback saving 16–25 A2 lines with RC-11 and A0t:mix, roughly 180–320 Lean lines touched in SizeDen/SizeScale, medium formalisation risk. Its saving overlaps rank 3.

## 4. Full-block concentration and Gaussian power one (Pod 1 R3 and R1)

Use \(H\) given by \(|\|z\|^2-N|\le3\sqrt{N L_n}\) and \(\|P_Tz\|^2\le[(3A+5)d+3]L_n\) for every \(1\le |T|=d\le q\). Conditional on the design, A2:chisq(a) at \(x=L_n\) gives the first with failure \(2/n\) eventually. For the second use \(x=d(\log p+1)+L_n\), rank at most \(d\), the bound \(2d+3x\), and sum \(p^de^{-x}\) over \(d\) to get \(<1/n\) (A1 162–173, independent of its subsequent restrictions on \(t\)). The full-block envelope must retain its dependence on \(d\): replacing \(d\) by \(q\) throughout loses the fixed \(C_*\) scale.

As \(q=O_{s,A}(L_n)\), for every completion in the window \(\|(I-P_D)z\|^2=N+O(\sqrt{N L_n}+L_n^2)\). Also \(\|y\|^2\ge\|(I-P_{S_0})z\|^2\ge N/2\) and \(\|y\|^2\le2\|\mu\|^2+2\|z\|^2\le Cn\). These give the bounds on \(a_D,h,b\) in §§2–3. Uniformly on \(H\), \(\nu/a_D\le(1+\delta_n)/2\) with \(\delta_n=C_{s,A}(\sqrt{L_n/N}+L_n^2/N+1/N)\) for a sufficiently large fixed \(C_{s,A}\). Its only role is \(\delta_n L_n^2\to0\).

For \(D=S_0\cup J,\ 1\le j=|J|,\ |D|\le q,\ J\cap S_0=\emptyset\), put \(U_J=\|(P_D-P_{S_0})z\|^2\). The weak floor gives rank exactly \(j\), hence \(U_J\sim\chi^2_j\) before restricting to \(H\). On \(H\), \(U_J\le B j L_n\), \(B=(3A+5)(s+1)+3\), and also \(U_J=O_{s,A}(L_n^2)\). The RSS bounds and nested projections give \(Q_{S_0}-Q_D\le U_J+h\); therefore on \(H\)

\[
 \ell(D)/\ell(S_0)\le C\,\frac{w(k+j)}{w(k)}
 [c_D(n+1)]^{-j/2}\exp(U_J/2).
\]

The positive exponent error is at most \(\delta_n U_J/2+O(h)=O(1)\) uniformly. Take expectation with the indicator of \(H\). A2:chisq(b) at \(BjL_n\) bounds the truncated moment by \((e B L_n)^{j/2}\). A2:weights(c) gives, for \(a=0,j_0(k)\),

\[
 E_e\!\left[{\bf1}_H\!\sum_{\substack{D\supseteq S_0,\ |D|\le q\\ |D\setminus S_0|>a}}
 \ell(D)/\ell(S_0)\right]
 \le C\sum_{j>a}(j+1)^k(C' r_n)^j
 \le C_{s,A,c_\psi,\bar\kappa,a}(C'r_n)^{a+1}.
\]

Here \(r_n=\sqrt{L_n/n}\). Use \(C'r_n\le1/2\) and summability of a polynomial times \(2^{-i}\). A2 already has one superset lemma; the Pod 1 saving from merging its density and selection lemmas does not transfer twice. The Gaussian saving is a direct first moment at the weak floor, without the separate \(\Upsilon,\upsilon,\epsilon,q_n\) in A2 265–297. No independence between \(H\) and \(U_J\) is required. An untruncated moment at power one diverges. The actual RC-8 workaround also works here: for \(2t=1-1/(B L_n)\) the excess \((1/2-t)U_J\le j/2\) on \(H\); then \(E e^{tU_J}=(B L_n)^{j/2}\). Same counting and bounds. It buys essentially zero A2 lines over citing A2:chisq(b), which Pod 1 retains.

## 5–6. One assembly and the locked conclusions

Let \(\mathcal U=\{S\in\Omega:J_n\not\subseteq S\}\). Charge \(H^c\) once using \(\pi\le1\), and large completions once by §3. For the rest, factor \(\ell(S)/\ell(S_0)\) through \(D\). At most \(2^k\) models have one completion. For \(j\le j_0\), §2 gives \(Cn^{-2}\) on the first factor, and the second factors sum to at most one plus the superset sum in §4. For \(j>j_0\), nested ridge monotonicity, the determinant upper bound and the prior give \(\ell(S)/\ell(D)\le B_n\) for all data. This remains valid for \(D\notin\Omega\). Thus

\[
 E_e\pi(\mathcal U)\le C\{n^{-1}+n^{-7}+n^{-2}(1+r_n)+
 n^{(A+1/2)k}r_n^{j_0+1}\}\le C r_n .
\]

Indeed \((j_0+1)/2\ge(A+1/2)k+1\), so the final term is \(O_{s,A}(n^{-1}L_n^{(j_0+1)/2})=O_{s,A}(n^{-1/2})\). If \(J_n=S_0\), the only additional wrong models are strict supersets: §4 at \(a=0\) adds \(O(r_n)\) on the window. When \(J_n=\emptyset\) its inclusion loss is zero on every defined data set.

Set both losses to one on undefined data. Integration adds at most \(5n^Ae^{-c_2n/L^4}\le r_n\) eventually. Maximise the local constants and thresholds over \(1\le k\le s\). This gives \(E^* Z_a\le C_E r_n\) from \(\max(n_{C_q+1},n_E)\), and \(E^* Z_b\le C_E r_n\) from \(\max(n_{C_q+1},n_\beta,n_E)\). Every threshold contributing to \(n_E\) is deterministic in \((s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)\). Keep \(K_\varepsilon=C_E/\varepsilon\) and the least \(n\ge n_E\) with \(C_Er_n<\varepsilon\) as in the locked remark. Excluded data then have loss \(1>K_\varepsilon r_n\). Markov and A2:summaries give both PIP claims, and \(P^*(Z_b\ge1/2)\le2C_Er_n\) bounds failure of HPM/MPM recovery for any HPM tie rule. Corollary 1 uses \(\log(p\sqrt n)\le(A+1/2)\log n\), the decrease of \(\log n/n\) for \(n\ge3\), \(C_\beta=C_{\rm sel}+1\) and \(n_\beta\le n^*\).

**Zero-Lean wording pass.** A2 5–29 gives three roadmaps and an assumption index, 425–451 repeats the same tail implication, and 460–500 repeats remarks and lists elementary results. Keep the single-addition odds and \((p-k)(k+1)\ge2p-1-k\) at 464–485 (B2_result_remarks 49–52), and the \(Z_b<\min(u,1-u)\) argument at 487–490 for strict PIP threshold \(u\). Preserve the all-defined-data PIP inequality, empty-set and excluded-data conventions, tie rule, explicit \(\varepsilon\)-threshold and Corollary 1 dependence (B2_result_remarks 35–41, 62–66). A1's contrast notation and T1s:null supply the existing null-set calculation.

## Shared labels and Phase 1A options

I searched the current manuscript TeX sources for the labels, their crosswalks, and literal Part A import notes, and cross-checked the resulting dependencies against the pod's USAGE_MAP_NOW.md. No other TeX file references the A2-local design, FD, sizetail, goodprob, ongood, supersums, sagainst, signal, assemble, local C/D equation or ratelb labels. Keep the externally cited app:thm2 anchor. A0t 291 refers in prose to “Part B”; retain that heading or coordinate a one-line redirect.

| §A.1 items used or bypassed | Other consumers and disposition |
|---|---|
| Rank 1 — lem:B-des = prop:B-conc, lem:B-window, A2:sampvar, A2:isometry, A2:scalar, lem:B-scale, A2:invariance | A0e imports the three A2 row tools. A1 and A0b cite design/window, A4 Part I and A5 517–521 cite design; A1 also cites isometry and invariance. A0c/e, A1 and both A4 parts use scale. Retain the two existing design labels including (P+) and (i)–(v), and their probabilistic hypotheses. |
| Ranks 2/4/6 — A0t:ridgefit, A2:smoother(a)–(e), A2:weights(a),(c), A2:chisq(a),(b), A2:closedform | A1 uses these tools; A0b/c/e/i carry references or crosswalks. A3 89–111 has explicit Part A import notes. A5 uses lem:B-score and A3 imports; A4 uses the score crosswalks. B_assumptions 14 cites closedform. Pod 1 reserves ridgefit, smoother, weights, chisq and closedform as stated. |
| Rank 3 — A0t:mix, A2:slab, A0t:weights, A2:weights(d) | A1 Step 3 and A0i use the contrast mixture. A0t's closed form and conditional law use slab. A1, A0i and B_assumptions 234 use prior sums. Pod 1 needs slab and A0t:weights. The new split bypasses (d); its only direct users are in A2. Leave the complete A2:weights statement untouched: the current pod lock checks the entire environment, including (d), even though Pod 1 specifically cites (a),(c). No shared deletion is budgeted. |
| Ranks 5/6 — A2:summaries, closedform, smoother, weights | A0c's lem:B-post points A3, A4 and later users to summaries. Pod 1 reserves summaries. The lower-bound complement still needs the one-addition weight and determinant bounds. |
| Remaining Pod 1 reservations | Keep A0t:condlaw (A1 and the score crosswalk), A2:scalar(iv), and lem:B-hell(a) (A1, A4, A5), with all other reserved items already listed. Theorem 4/5 need no edits for this package. |

RC-1 and RC-11 correspond to the old-cutoff fallback and joint scale event. RC-2/4/5/9 are folded into ranks 2, 4 and 6. The A0i fixed-design lemma in RC-3's historical dossier was removed in Phase 1A; A0t:ridgefit supplies the current comparison. RC-6's alternate Cor 2G net is unnecessary here. RC-7 would strengthen a shared hypothesis and RC-10 would alter the shared scalar probability constant; neither is needed. RC-8 and ST-2 are resolved in §§4 and 3. The historical LATER proposals for other results and the improved public ST-1 threshold are outside this package.

## Gap audit and Lean handoff

* **No theorem-level gap found in the current proof.** The tempting deletion of the strong floor alone leaves three actual dependencies: the true-coefficient penalty at A2 186–188, the superset numerator at 283–286, and the fit/lost-signal estimates at 314–328. The weak floor controls the penalty and the ridge/RSS error; the population floor controls lost signal. These are three distinct substitutions.
* Two invalid shortcuts are the \(O(n)\) denominator with the *old* cutoff (yields \(O(1)\)), and the untruncated first moment at the critical chi-square exponent (infinite). Also, \(P_D-P_{S_0}\) has rank \(j\); using the rank \(k+j\) of the full-block projection in the moment upper bound would introduce an extra \((\log n)^{k/2}\). The full block is for truncation only.
* Use scores for completions outside \(\Omega\). A bound that divided by their posterior probability would divide by zero. No implication \(s_0+m\le p\) is available when \(q=p\).
* For a matched Lean proof, give the internal conditional lemma a deterministic target \(J\subseteq S_0\), a weak floor on window completions, and separation \(\Delta_S\ge4c\log n\) on small omissions. Instantiate at the population Jsel in ThmS/Design and Integrate. Its old FDClass, Jsamp, BM, Ziv and PD.FDConclusion are internal to the previous route; the stronger separation cannot be deduced from the old FDClass alone. Preserve the measurable majorant for OuterExpLE, the public ThmS/Statement definitions, and the main declaration headers. Reuse Design/{B2,BR,LDes}, LinAlg, Probability, Posterior, Prior, Size/Tail and Dist/LemmaX/{ContrastMarg,NumAux}. Frozen Lean implements the truncated moment by a trace/MGF argument, and determinants by rank-one updates. Both avoid new distribution or interlacing infrastructure. The pure concentration part of ThmS/Design already uses the same EdesPlus convention (PAPER_DELTA_thm2, R1); its current msharp uses T1's mcut at zero (R4).
* Lean touched/net counts are rough and overlap. No Lean or TeX edits or builds were made. The later statement-lock and clean Lean checks are the verification gate.
