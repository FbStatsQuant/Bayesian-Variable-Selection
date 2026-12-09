# Independent route scout for Theorem 1 and Corollary 2(i)

The shortest route I found bounds the joint posterior by changing measure to the Gaussian contrast experiment. A single data event tests variance and prediction. On that event the integrated Gaussian slab of an oversized model has small probability of fitting the observed projections. This bypasses the fractional moment and the four model classes in the existing proof.

The estimates below are net physical TeX lines at approximately the present wrapping, with 57 lines per page. No edited manuscript was typeset. All candidates preserve the four main statements and assumptions. Ranks balance saving against verification risk.

| Rank | Route | Estimated saving | Risk |
|---|---|---:|---|
| 1 | Condition directly on the existing enlarged design event | 130–175 lines in A1, 2.3–3.1 pp | Low, compatible with either core |
| 2 | Bound the joint contrast numerator by projection tests and Gaussian small-ball probabilities | Additional 135–195 lines in A1, 2.4–3.4 pp | Medium paper risk, high Lean rewrite cost |
| 3 | Use the same enlarged design event at levels \(M\) and 1 in T1 and T2 | 30–45 lines across A0e/A2, 0.5–0.8 pp | Low |
| 4 | Oliveira's sparse lower bound with the original \(c_2\) | 23–30 lines in A0t, 0.4–0.5 pp | Low for paper and existing Lean interface |
| 5 | Share the contrast denominator and shorten the scalar and determinant arguments | 15–30 lines across A0e/A2 | Low, count denominator once |
| 6 | Ordinary projections inside the current fixed-design core (O4/O6) | 45–75 lines in A1 **instead of** rank 2 | Low to medium |
| 7 | Two-sided sparse concentration via random signs | 10–20 lines in A0t **instead of** rank 4 | Medium |
| 8 | Remove unused crosswalks and shorten window/complement proofs | 12–25 lines | Low after checking references |

## 1. Condition on the actual design event

**Now.** A1:15–37,338–454,456–570 first handle arbitrary retained sets, then rebuild the proposition's four events for T1. A0a:66–69 already gives the failure convention. The only mathematical caller of the contraction proposition is T1.

**Replacement.** Apply lem:B-scale(d)–(f) with the true location and scale. On \(F=\mathcal E^+_{\rm des}(q_n(M))\) every column is retained, \(p\ge2\), and the coded truth has actual support size \(s_0\). Lemma B-des(P+),(i)–(v) supplies the energy, coefficient, Gram and determinant bounds. Given the design the centred response in \(\mathbf1^\perp\) is \(Y=\mu+e\), with standard Gaussian \(e\) on this space. The conditional law has a density, giving the existing equation T1s:null. For a draw of size \(k\le s_0+33t/\log n\), its slope difference has support of size at most \(\min(p,2s+33M/C_\star^2)\le q_n(M)\) eventually, where \(t=M\log n/C_\star^2\) and \(C_\star\ge1\). The affine lower isometry and B-hell(a),(b) give
\[
 d_H^2\le(v-1)^2+\tfrac14 E_x\Delta^2
 \le(v-1)^2+\tfrac12\{\bar\varepsilon^2+\|X_S\theta-\mu\|^2/n\}.
\]
Use \(P(n\bar\varepsilon^2>2t)\le2e^{-t}\). Joint measurability on \(F\) follows by the finite model sum and integration of Borel functions against the Gaussian/gamma representation at A1:403–407. For route 2 the same holds by its explicit kernels. Variable-rank projectors are Borel via \(P_X=\lim_{h\downarrow0}X(X^\top X+hI)^{-1}X^\top\). Fubini integrates the conditional bound over \(F\). Charge \(F^c\) once, including every design losing a column. Charge the null constant-response event once, or include it in the conditional Gaussian failure. Use \(n_0(M)=\max\{N(M),n_{C_qM+1}\}\), where \(N(M)\) imposes only deterministic eventual inequalities. The proof of Cor 2(i) at A1:615–628 reduces to A3:R(o),(a)–(d), T1 on the candidate rows, and the measurable-preimage bound for their outer probability. Replace \(s\), the law, and the sparse-window onset by their candidate versions.

**Compatibility.** Preserve the equation A1:eq:consts verbatim and the heading A1:sec:const. Set \(C_\star\ge1,\ c_\star=1/2,\ C'_\star=33,\ M_{0\star}\ge16\). Frozen B_assumptions:209–212,294 prints \(C_1/c_H=132,\ C_1\le33,\ C_1M\ge528,\ c_HM\ge4\). The formula and these inequalities survive. Keep the clause-wise, uniqueness, and coupled Borel–Cantelli complements at A1:572–613. The measurable good-event complement suffices for Borel–Cantelli.

**Lean.** ThmD/Proof (346 lines), Dist/Dist1 (266), its Meas, Pointwise, Noise and Prod modules, and ThmD/E2Raw (97). An estimated 120–300 lines of assembly change if the paper is followed literally. A direct adapter to the old core could preserve most of it. Keep the theorem and window companion.

## 2. Test posterior draws in the contrast experiment

**Now.** A1:39–335 uses averaged (ND), eight numerical constants, perturbed ridge matrices, noise and fractional-moment events, signal comparisons, and conditional posterior tails. This replacement uses the actual weak Gram floor on **each** set through \(q=q_n(M)\). It supersedes the internal theorem for designs satisfying only averaged (ND).

**Joint posterior and denominator.** Put \(N=n-1,\ a=a_0+n/2,\ h=a_0+1/2\). Use orthonormal contrast coordinates. For positive \(b'\) let \(K_{b',S}\) be the prior \(v\sim{\rm IG}(h,b'),\ \theta\mid v\sim N(0,nv(G_S+I)^{-1})\); write \(Q_{\theta,v}=N_N(X_S\theta,vI)\). At \(b=b_0\|Y\|^2/N\), the contrast likelihood times \(w(k)K_{b,S}\), normalized over \(S\in\Omega\) and its parameters, is the **joint** response-scale posterior. Indeed \(h+N/2=a\), the updated scale is \(b+Q^c_S/2\), and completing the square gives A0t:condlaw(b). The model weights follow from A0t:mix and A2:closedform. This joint identity lets us bound draw-level errors.

On \(b_-\le b\le b_+\) the IG density ratios give \(\kappa^{-1}K_{b_+,S}\le K_{b,S}\le\kappa K_{b_-,S}\), with \(\kappa=(b_+/b_-)^h\). Write \(f=N_N(\mu,I)\) for the truth density. Substitution of \(\theta^*\) in A2:slab gives \(Q^c_{S_0}\le\|Y-\mu\|^2+\rho\), \(\rho=(\|\mu\|^2+\|\theta^*\|^2)/n\le M_E+M_C\), including \(s_0=0\). Uniformly in \(Y\),
\[
 m_{b_+}(S_0;Y)/f(Y)\ \ge cD_{S_0}^{-1/2}n^{-1/2}.
\]
Indeed set \(x=b_++(\|Y-\mu\|^2+\rho)/2\). The closed form bounds the ratio below by a fixed factor times \(D_{S_0}^{-1/2}\Gamma(a)e^x/x^a\). Integrate the gamma integrand for \(\Gamma(a+1)\) on \([a,a+\sqrt a]\). For \(0\le z\le\sqrt a\), \(a\log(1+z/a)-z\ge-z^2/(2a)\ge-1/2\). Thus \(\Gamma(a)\ge e^{-1/2}a^{a-1/2}e^{-a}\). Maximizing \(x^ae^{-x}\) at \(x=a\) proves the bound.

For a contrast-data acceptance event \(G\subset\{b_-\le b\le b_+\}\) and a parameter set \(U\) fixed given the design, Tonelli and domination of the numerator yield
\[
 E_f[1_G\Pi(U\mid Y)]\le D_n\sum_{S\in\Omega}w(k)\int 1_U Q_{\theta,v}(G)\,dK_{b_-,S},
 \qquad D_n=C\sqrt n\,(n+1)^{s_0/2}/w(s_0).
\]
By A0t:weights(b), \(D_n\le C'n^{1/2+(A+1/2)s}\). Take \(M_{0\star}\ge\max\{16,s,2+(A+1)s\}\), so \(D_n\le e^t\) eventually whenever \(t\ge M_{0\star}\log n\). The integrated prior inside the bound is fixed given the design.

**The data event.** Write \(e=Y-\mu,\ u=\sqrt{t/n}\), and \(R_j^2=2j+3[j(\log p+1)+2t]\). Require \(\big|\|e\|^2-N\big|\le2\sqrt{2Nt}+4t\) and \(\|P_Te\|\le R_{|T|}\) for every nonempty \(T\) with \(|T|\le\min(p,q+s)\). The empty projection vanishes. By A2:chisq(a), rank at most \(j\), and the \(p^j\) count, \(P_f(G^c)\le(2+\sum_{j\ge1}e^{-j})e^{-2t}\le3e^{-2t}\).

For \(k\le q\), put \(T=S\cup S_0,\ d=N-\operatorname{rank}P_T,\ W=\|(I-P_T)Y\|^2=\|e\|^2-\|P_Te\|^2\). At fixed \(M\), \(q+s=O_M(\log n)\) and \(R_{q+s}^2=O_M((\log n)^2)\). Thus \(d\ge n/2,\ R_{q+s}^2+q+s\le\sqrt{nt}\), and \(2\sqrt{2Nt}+4t\le4\sqrt{nt}\) beyond a law-independent \(N(M)\). On \(G\) these give \(|W/d-1|\le10u\). The projection union beyond \(q\) costs **no** A4 or A5 window. Taking \(S=\varnothing\) gives \(W\le\|Y\|^2\) with \(d\ge N-s\), hence \(s_y^2\ge1/2\) eventually on \(G\). Also \(\|Y\|^2\le2\|\mu\|^2+2\|e\|^2\le C(M_E+1)N\). These give fixed positive \(b_\pm\).

**The integral over alternatives.** Let \(\ell=s_0+33t/\log n,\ H=35(3A+5)+6,\ B=(\sqrt H+\sqrt{32})^2\). Take \(U\) to be the union of \(k>\ell,\ |v-1|>50u,\ \|X_S\theta-\mu\|^2>Bt\).

1. At \(k>q\), use \(Q_{\theta,v}(G)\le1\). This range is empty when \(q=p\). Otherwise A0t:weights(a) gives \(2^{-q}\le e^{-8t}\) because \(C_q\log2\ge8,\ C_\star\ge1\). No property of large Gram matrices enters.
2. For every \(k\le q\), under \(Q_{\theta,v}\) one has \(W/v\sim\chi^2_d\). At level \(8t\), except with probability \(2e^{-8t}\), \(|W/(vd)-1|\le2\sqrt{8t/d}+16t/d\le12u\) eventually. On \(G\) the other ratio is within \(10u\) of 1. Dividing gives \(|v-1|\le44u\) for \(12u\le1/2\). Thus parameters with \(|v-1|>50u\) have acceptance probability at most \(2e^{-8t}\). For the rest \(1/2\le v\le2\) eventually. If \(\ell<k\le q\), integrate the whole Gaussian slab at this fixed \(v\). In an eigenbasis of \(\operatorname{col}X_S\), coordinates of \(P_SY\) are independent centred normals with variances \(v[1+n\lambda_i/(1+\lambda_i)]\ge c_g n/2\), \(c_g=g_0/(1+g_0)\), because \(G_S\) has all \(k\) eigenvalues at least \(g_0\). On \(G\) each coordinate is within \(R_k\) of the corresponding coordinate of \(P_S\mu\). The probability is at most \((2R_k/\sqrt{\pi c_g n})^k\le n^{-k/4}\le e^{-8t}\), since \(R_q=O_M(\log n)\). This is the entire medium-size calculation.
3. At \(k\le\ell\) one has \(|T|\log n\le2s\log n+33t\le35t\), hence \(R_{|T|}^2\le Ht\). If \(z=X_S\theta-\mu\) has \(\|z\|>\sqrt{Bt}\), then \(\langle z/\|z\|,Y-\mu\rangle\sim N(\|z\|,v)\) under \(Q_{\theta,v}\). On \(G\) it is at most \(\sqrt{Ht}\), since \(z\in\operatorname{col}X_T\). For \(v\le2\) its probability is at most \(e^{-8t}\). The zero-rank case has no such \(z\).

Use \(\sum_{S}w(k)\le2\) to get \(E_f[1_G\Pi(U)]\le7e^{-7t}\). Markov at \(e^{-t}\) gives \(P_f\{\Pi(U)>e^{-t}\}\le3e^{-2t}+7e^{-6t}\). Take \(C_\star^2\ge 50^2+1+B/2\) in the unchanged witness equation. Off \(U\), on \(n\bar\varepsilon^2\le2t\), §1 gives \(d_H^2\le C_\star^2 t/n\). The design remainder plus \(2e^{-t}+3e^{-2t}+7e^{-6t}\) is eventually at most \(e^{-t/4}=n^{-c_HM}\), and \(e^{-t}\le n^{-c_HM}\) for the posterior tail. \(C_\star,C_1\) are independent of \(L\). The proof includes \(p\) bounded, the empty support, and a binding \(K\). It uses the theorem's fixed-\(M\) quantifier, without claiming the previous generic fixed-design bound uniformly in arbitrary \(t\).

**Lean and retained items.** The main work is the restricted joint numerator identity and measurability on contrasts, followed by the projected Gaussian small-ball lemma. Dist/LemmaX/Moment (1,325 lines), Good (617), Far and FarAux (500 combined), Core (686), and part of Noise (428) have sections bypassed. Projection tails, contrast marginals, and fixed-design representation are reusable. Budget roughly 1,000–2,500 new or rewritten lines until the two new lemmas are prototyped. Existing module size is not a net deletion estimate. ThmS/FD/Frame imports P1, Ell, Retained and NoiseAux2 and uses the existing centred representation. Retain the old definitions of (ND) and \(m_n(t)\) for B-des(f),(g),(v)(W), and retain the general-\(c\) ridge statement read by current Cor 2G. No Lean build was run.

## 3. One design event for both proofs

**Now.** A0e:6–25,55–118,120–211 and A2:31–107 separately derive retention, a Gram floor and an energy bound. In A2:39 the event omits \(\mathcal E_0\), so A2:73–78 bounds the energy using A7′ and pays \(s^2/\varphi^2\).

**Replacement.** Use \(F(q)=\mathcal E^+_{\rm des}(q)\) as already defined, with \(q=q_n(M)\) for T1, \(q=q_n(1)\) for T2. Then B-des(P+) gives \(P(F^c)\le5n^Ae^{-c_2n/L^4}\) at either admissible level, B-des(i) gives retention, and (iv) yields \(\|\mu\|^2\le2n\bar\kappa\) at unit noise. This even implies A2's existing energy constant \(2s^2\bar\kappa/\varphi^2\) since \(s\ge1,\varphi\le1\) in T2. In the proof of B-des(e), A0e:164–172, expose the intermediate inequality
\[
 u^\top G_Tu\ge(n/2)(\Theta_Tu)^\top\Gamma_T\Theta_Tu
 \ge(n/4)\lambda_{\min}(\Gamma_T)\|u\|^2 .
\]
Use it for the \(c_\psi/4\) weak floor and the \(n\varphi^2/4\) anchored floor. Keep A2:87–90's check of \(s_0+j_0,s_0+m_n^\sharp\) within the printed level-one window, and \(\hat s_j^2\ge\operatorname{Var}(x_j)/2\) for the unchanged beta-min constant. Only selection uses the anchored floor. Preserve the definition and all lettered clauses of B-des and put the general inequality in its **proof**. For an absolutely unchanged A2:design internal statement, invoke B-des(P),(i)–(iii) on its current \(\mathcal E_1\cap\mathcal E_2\) and keep its five-line energy proof; the larger saving above uses the enlarged event. No T2 result uses a T1 call with \(M>1\).

**Lean.** Design/BR (501), LDes (658), ThmS/Design (221), ThmS/Reduce (165). About 40–130 lines of wiring might change. Preserve the public design lemmas and reuse the existing general floor argument. This step does not require changing ThmS/FD's selection-rate argument.

## 4. Oliveira gives the existing sparse lower-isometry lemma

**Now.** A0t:333–378 proves A2:isometry by whitening on the range, two fixed-direction estimates, and a net. O5's historical estimate of 60 lines predates the shorter baseline. No exponent change is needed.

**Exact source.** For iid PSD \(d\times d\) matrices \(A_i\) with square-integrable entries, \(\Sigma=EA_i\), and \(h>1\) satisfying \((E(v^\top A_i v)^2)^{1/2}\le h v^\top\Sigma v\) for all \(v\), Oliveira's Theorem 3.1 gives, with probability at least \(1-\delta\), \(0<\delta<1\),
\[
 n^{-1}\sum_i A_i\succeq
 \left[1-7h\sqrt{(d+2\log(2/\delta))/n}\right]\Sigma .
\]
This is Theorem 3.1 in the verified preprint, including the singular case. [Oliveira, Theorem 3.1, p. 5](https://arxiv.org/pdf/1312.2903#page=5)

For each support \(|T|=q'=\min(p,q)\), take \(Z=(1,\zeta_T)\), \(A_i=Z_iZ_i^\top\). For \(X=a+Y\) with \(Y=w^\top\zeta_T,\ \sigma^2=EY^2\), let \(\epsilon\) be an independent fair sign. A4 gives
\[
 E e^{\lambda\epsilon X}\le \cosh(\lambda a)e^{L^2\sigma^2\lambda^2/2}
 \le e^{L^2(a^2+\sigma^2)\lambda^2/2}.
\]
Apply A2:scalar(ii) at \(k=2\) to \(\epsilon X\) to get \(EX^4\le16L^4(EX^2)^2\), hence \(h=4L^2>1\), including degenerate directions by continuity or \(X=0\) a.s. Fourth moments also give square-integrability of the matrix entries. Write \(z=c_2n/L^4\), \(\Lambda=q'\log(ep/q')\le z\), and \(\delta=e^{-z}/\binom{p}{q'}\). Since \(z\ge\Lambda\ge q'\ge1\), \(d=q'+1\le2z\), and
\[
 d+2\log(2/\delta)\le(6+2\log2)z,\qquad
 7h\sqrt{(d+2\log(2/\delta))/n}\le28\sqrt{(6+2\log2)10^{-5}}<0.25 .
\]
A union over the supports gives the frozen lower factor \(1/2\) and failure bound \(e^{-z}\). Keep A0t:343–348's finite-intersection measurability argument. No A5, extra hypothesis, or change to \(c_1,c_2\).

**Lean.** The existing exact lower-isometry theorem in Design/B2 (832 lines, net lemma at 598) and LDes remains a proof of the identical statement. Zero required statement changes. If literal proof parity is required, formally importing Oliveira would be a separate large project with no credible LOC saving; prefer rank 7 or retain the existing Lean proof. The reference should identify the verified preprint version if journal numbering has not separately been checked.

## 5. Local shared proofs that can ship independently

**Contrast denominator.** A1:200–226 and A2:155–204 compare the same contrast mixture to the truth. A0t:mix already states the proper density in dimension \(n-1\). The closed form and the gamma inequality in §2 give the \(\sqrt n\) denominator needed by *both* proofs for all observed contrast vectors. As a stand-alone change in T2, keep the scale event at A2:178–182, use A0t:mix after orthogonal identification, insert the two-line bound for \(m_{b_+}(S_0)/f\), and integrate the prior mass beyond \(m_n^\sharp\) exactly as at A2:196–201. This gives \(C R_{m_n^\sharp}\sqrt{D_0}\sqrt n\) on the scale event and \(O(1/n)\) for its complement. The \(n^{-1/2}\) rate survives. If its internal lemma retains the particular old \(c_{\rm den}\), use the minimum of the two lower-bound constants only in a restated internal lemma or keep the old proof. Its constant never enters a signed selection threshold. The coarse bound \(\Gamma(a)\gtrsim a^{a-1}e^{-a}\) used by T1 alone would lose \(\sqrt n\) here.

**Scale and determinants.** A0e:124–148 repeats the one-dimensional upper tail already calculated at A0t:323–329. State that calculation once for any iid variance-one \(L\)-sub-Gaussian \(Z\). For nonconstant signal, substitute \(Z=(x^\top\beta^*-Ex^\top\beta^*)/\operatorname{sd}(x^\top\beta^*)\); \(n^{-1}\sum Z_i^2\le4/3\) implies the required sample variance because \(4n/3\le2(n-1)\). A zero-variance signal is constant a.s. At A0e:174–183 apply the multiple-column version of A2:smoother(e) directly to \(S\subset S\cup J\) to get \(D_{S\cup J}/D_S\ge[c_D(n+1)]^{|J|}\). The average of the reciprocals has the claimed bound; \(J=\varnothing\) is equality. This shortens the proof of the protected B-des statement.

**Lean.** The existing shared denominator modules are Dist/LemmaX/DenAux (82), P1 (305), and ThmS/FD/SizeDen (344). A faithful gamma comparison could take 80–250 lines of development even though the paper needs only a few. Retaining the verified integral denominator has zero formal impact on the signed result. The two other edits should be about 0–50 lines in Design/BR or LDes if factored there.

## 6. Conservative fixed-design core — O3, O4, O6

**Now.** A1:67–87,146–195,228–295 compares two penalized ridge matrices and adds a scalar noise union (G3). A2:206–232 already uses ordinary projection tails.

**Replacement keeping the moment proof.** With \(\rho=(\|\mu\|^2+\|\theta^*\|^2)/n\), A2:slab gives \(Q_0^c\le\|e\|^2+\rho\). Every \(T\supset S_0\) has \(Q_T^c\ge\|(I-P_T)Y\|^2=\|e\|^2-\|P_Te\|^2\). Hence \(0\le Q_0^c-Q_T^c\le\rho+\|P_Te\|^2\); the ordinary \(\chi^2_{\operatorname{rank}P_T}\) MGF gives A1:245–251 with \(e^{\rho/2}\) replacing \(e^{3\bar{\mathsf B}/2}\). No difference of perturbed ridge smoothers is required. DG supplies the pointwise determinant ratio on \(F\), dropping Jensen if one specializes the fixed-design interface. At small \(k\), \(z=(I-\mathsf M_S)\mu\in\operatorname{col}X_{S\cup S_0}\), \(\|z\|^2\le d_S\). Thus \(|e^\top z|\le\|P_{S\cup S_0}e\|\sqrt{d_S}\). The union already used by (G2) gives \(\|P_{S\cup S_0}e\|^2\lesssim_A t\) for \(k\log n\lesssim t\). This covers both the far and near expansions. For \(S=\varnothing\), a lower bound on \(s_y^2\) follows from \(\|(I-P_{S_0})e\|^2/N\), and the upper bound from (E). Changing the constants in steps 5–6 is legitimate provided the witness relations in §1 survive. Replace the separate coefficient interface by \(\rho\le M_E+M_C\), obtained from the shared design event.

If retaining the fractional step, a further simplification is to bound models **directly by size**. For \(k\le m=O(t)\), \(U=S\cup S_0\), \(Q_S^c\ge\|e\|^2-\|P_Ue\|^2\), while \(D_S\ge[c_D(n+1)]^k\) under the actual weak floor. For \(\lambda=(4A+1)/(4A+2)\), on the noise event the fractional expectation per model is bounded by
\[
 C^{k+s+1}w(s_0)^{-\lambda}(n+1)^{\lambda s_0/2}w(k)^\lambda n^{-\lambda k/2}.
\]
Indeed \(Q_S^c/n\ge1-o(1)\) uniformly, \(\lambda n/(Q_S^c)\) stays bounded below 1, and \(\operatorname{rank}P_U\le k+s\) in the MGF. The prior bound gives \(\binom pk w(k)^\lambda\le2^\lambda\binom pk^{1-\lambda}\le 2^\lambda n^{Ak(1-\lambda)}\); the exponent after the determinant is \(-k/4\). Absorb the prefactor \(w(s_0)^{-\lambda}(n+1)^{\lambda s_0/2}=O(n^{(A+1)s})\) into \(e^t\) by choosing \(M_{0\star}\) sufficiently large. Eventually \(C^k n^{-k/4}\le n^{-k/8}\), whose sum over \(k>s_0+33t/\log n\) is at most \(2e^{-4t}\). Concavity and Markov now give the requisite \(O(e^{-t})\) probability outside the noise event plus the already budgeted noise failure. This avoids the many-to-one comparison \(S\mapsto S\cup S_0\) and A2:weights(c) for T1 only. Keep the large-model prior tail. O6's old page estimate included O1a's transfer saving, which already landed.

**Limit of merging O3.** T2 needs truncated first moments of rank-\(j\) increments at an \(O(\sqrt{\log n/n})\) rate and its sharp small-set underfitting constant. A dimension tail multiplied by \(n^{(A+1)s}\) does not yield that result at \(j=1\). Share the scale denominator and the Gaussian union estimate; do not count T2's superset argument as removable. ST-2 directly invoking T1 at large \(M\) would exceed T2's fixed onset. Lean exposure is Dist/LemmaX/Moment, Noise, Far, Good, Constants and the shared Gaussian and ChiSquare modules. Allow 250–800 rewritten Lean lines for the projection and size-moment route, more if the old abstract fixed-design interface is retained in parallel.

## 7. A single two-sided design concentration proof — O2 alternative

**Now.** A0t:333–378, A0e:6–25,121–152, and A2:31–105. The old net's upper constant exceeds the exact T2 column band.

**Replacement.** On each whitened range for \(T\), keep the existing null-space argument. In a normalized direction, \(X=a+w^\top\zeta\) has \(EX^2=1\). The fair-sign identity in §4 makes \(\epsilon X\) eligible for A2:scalar(iv), with \(K=L\) and the same square. For one direction,
\(P(|n^{-1}\sum X_i^2-1|>1/4)\le2e^{-n/(1024L^4)}\), by Chernoff with \(\lambda=1/(128L^4)\) in both tails. A \(1/8\)-net has at most \(17^{q'+1}\) points. For the symmetric whitened deviation \(D\), \(\|D\|\le(1-2/8)^{-1}\max_{\rm net}|v^\top Dv|\) by expanding against a nearest net point. Thus the full empirical ratio is in \([2/3,4/3]\). With \(\Lambda=q'\log(ep/q')\le z=c_2n/L^4\), the union over supports and directions costs at most \((\log2+1+2\log17)z\) in the exponent, leaving at least \(z\) since \((\log2+2+2\log17)10^{-5}<1/1024\).

The two-sided event implies the existing named \(F(q)\): centring by the empirical mean gives the lower sample variance bound, taking intercept zero gives its upper bound, and \(4n/3\le2(n-1)\) handles divisor \(n-1\). The upper bound also applies to the true signal. Use the two-sided event as a sufficient event or strengthen the probability estimate for \(F(q)\); the printed definitions and conclusions still hold on the original events. Keep the separate \(c_1=1/576\) marginal bounds under their weaker hypotheses. This is an alternative to the Oliveira proof: Oliveira supplies the lower, not the upper, inequality. Lean would reuse the range reduction in Design/B2 and the scalar lemma in Probability/SubExp (838 lines); estimate 100–300 new or rewritten lines. Singular population blocks remain allowed.

## 8. Small deletions and external consumers

A0e:27–31 (lem:B-aux-subg) has zero direct reference hits. A0i:30–32 (lem:B-aux-mix) has only A0i:7's introductory range as a caller; shorten that range if removing the crosswalk. Keep A0t:mix itself. A0e:33–53 (lem:B-window) can retain its statement and replace its proof by the ceiling inequality and monotonicity of \(\sqrt u/\log u\) on \(u\ge8\). A1:574–583 needs only the subset argument. A1:585–605 needs equality of conditional means, positivity of the variance quadratic form on the union of the two supports, and equality of residual variances. Keep the fixed \(2s\) check at the signed window. These have essentially zero Lean impact if the mathematical lemmas survive. A proof stripped of all §A.1 design or posterior tools would break active callers.

**Reference search.** Searched all manuscript TeX for live ref/eqref and related reference commands after removing comments. A0b is the notation table, A0c and A0i contain legacy letter crosswalks. The table lists direct consumers outside A1; same-file mathematical uses are included when they matter. A4-I and A4-II denote the two Cor 2G files. The current checkout and the in-flight Pod 1 interface both matter.

| Label | Consumers besides A1 and action |
|---|---|
| lem:B-des, prop:B-conc | B-des at A0b:87,111, A0e:214, A4-I:171,194 and A5:21,517,518,521. The prop alias has no separate reference. Keep B-des statement, both labels, events, items (P),(P+),(i)–(v), and design-only generality. Keep definitions of (ND) and \(m_n(t)\) for (W). |
| lem:B-window, lem:B-aux-subg | Window at A0b:67,107, A0e:214. Auxiliary scalar alias has no hits. Keep the former and remove the latter only if desired. |
| eq:B-aux-signal, eq:B-aux-zeta, eq:B-aux-centred | Signal has only A0e:129,142. No external hits for the other two. Keep or repurpose the centred-Gram display in the shared proof. |
| A2:sampvar, A2:isometry | Sample variances at A0e:8,121,134, A0t:291, A2:14,16,34,68,71. Isometry at A0e:9,150, A0t:291, A2:14,16,22,34,68,104,500. Preserve statements, including measurability, constants and singular case. |
| A2:scalar | A0e:29,30,135, A0t:324,327,343,357, A2:22. Pod 1 locks (iv). Retain whole lemma. |
| A2:slab, A2:closedform, A2:invariance | Slab at A0t:18,52,79,133 and A2:20,168,186. Closed form at A0c:19,68, A0t:72,123,132, A2:122,147,169,471, B_assumptions:14. Invariance at A0c:26 and A2:7,385,404. All survive. |
| A2:smoother | A0b:103, A0c:18,20,22,23, A0e:176, A0i:12, A0t:115,150 and A2:146,200,253,256,283,284,286,311,312,315,473,474. Pod 1 requires (a)–(e). |
| A0t:condlaw, A0t:ridgefit | Conditional law at A0c:27,68 and A0t:113; ridge fit at A0b:103 and A0c:27. The crosswalk B-score has A4, A5, Appendix B users. Pod 1 requires both direct labels. |
| A0t:mix, A0t:det, lem:B-aux-mix | Mix at A0b:114,116, A0i:31, A0t:113. Its determinant lemma at A0i:11,13 and A0t:197. Only A0i:7 reads the mix alias. The mixture density is reusable in T2 even if T1's old tail proof goes. |
| A0t:weights, A2:weights | A0t weights at A0i:22,26 and B_assumptions:234. A2 weights at A0i:21,26, A0t:252, A2:15,16,55,88,114,158,197,236,296,311,473. Keep both, including (a),(c) for Pod 1 and (d) for T2. |
| A2:chisq, A2:summaries | Chi-square at A0i:17 and A2:21,24,153,201,224,295,500. Summaries at A0c:12, A0t:18, A2:12,20,436,446,450,487. Both locked by Pod 1. |
| lem:B-scale, lem:B-hell | Scale at A0b:49,104,105, A0c:104, A0e:108, A4-I:18,27, A4-II:48. Hellinger at A0b:106,107, A4-I:18,517, A5:20,135. Keep the entire scale statement and both Hellinger items. |
| lem:B-aux-ridge, T1s:null | The ridge lemma is already **in A1**, used at A0b:115 and A4-I:20,82,91. Its \(c=1\) minimum and monotonicity are needed by the current branch; keep the externally cited statement verbatim, with a shorter proof if wanted. T1s:null is cited by A5:530. |
| A1:eq:consts, A1:sec:const, app:thm1 | B_assumptions:209,210 and A0b:68,112 bind the constants; app:thm1 is cited from the main results at 41,232, A0a, A0 preliminaries, A3, A4, A5 and B_assumptions. Keep these labels and the external targets' blocks. |
| def:B-fd, eq:B-mnt, T1s:sec-core | A0b:87,108; A0b:89; A0b:90,91,114,117 respectively. Move the first two definitions next to B-des if needed and update the in-scope notation rows. |
| prop:B-contract, lem:B-aux-core, eq:B-aux-CX, eq:B-aux-nX | Only A0b:109,110,113 outside A1. Update the table if the propositions/witness inventory disappear. A1:eq:arith, eq:B-aux-sandwich and eq:B-contract have only local hits; the second-moment remark T1s:rem-sm has no reference. Preserve its useful affine inequality in the main proof. |

**Errors and limits of the audit.** I found no theorem-invalidating gap in the existing T1/Cor 2(i) proof. A1:500–512 identifies the failure sets of the raw and transformed data: formally the raw event is the **preimage** of the unit-noise event under the deterministic response map. Data-wise posterior equality and preservation of definedness give that identity directly. A2:invariance's proof at A0t:71–74 cites the model marginal; if its opening “posterior” denotes the full standardized draw, append A0t:condlaw(a) or the standardized likelihood/prior. T1 uses the marginal there and the full kernel separately. Neither observation changes a conclusion. The new route is a checked paper derivation; a formal proof and a typeset line/page delta remain for the writing and Lean stages.
