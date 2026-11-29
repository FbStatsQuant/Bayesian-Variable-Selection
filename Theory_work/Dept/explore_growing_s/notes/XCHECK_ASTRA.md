# Astra cross-check for Lead-G

Exploration review. Write $s=s_0$, $N=n-1$, $r_n=\sqrt{\log n/n}$, and measure response energy in true noise units.
Percentages below are judgments about completing proof routes. The numerical rates are prospective upper bounds unless identified as lower bounds.

## 1. Result-by-result verdicts — AGREE-WITH-CHANGES

| Result | Decision | Growth, rate and confidence |
|---|---|---|
| D | AGREE | PARTLY. At $U=O((1+s)\log n)$, squared radius $(1+s)\log n/n$ through $s\log(p\vee n)=o(n)$. Under A6 alone use the larger radius and window in §3. Accept 80% for the natural route, 75% for the A6 route and 95% for the worst-case obstruction. |
| S(a) | AGREE-WITH-CHANGES | PARTLY for inclusion. Keep $r_n$ and a sufficiently large threshold multiplier of order $\sqrt s$. I give 70% under the natural energy budget with the corrections below, 50% for the printed Markov route under only $U=o(n)$ in (I). The masking example computes population cancellation. Posterior exclusion in the presence of noise and intermediate subsets still needs proof before calling this threshold necessary. |
| S(b) | AGREE-WITH-CHANGES | PARTLY. $s r_n$ for $s=o(\sqrt{n/\log n})$ is a sensible target. 75% under A6 as written, 85% conditional on the sieve and expectation repairs below. Retain 65% as a conjectural assessment of fixed beta-min multiplier for $s\le n^a, a<1/2$. |
| S1 | AGREE-WITH-CHANGES | Same target and confidence as S(b). Its extra deterministic threshold check is valid since $s\log n=o(n)$. |
| M1 | AGREE-WITH-CHANGES | 80% for the conditional reduction. Check the actual candidate energy, windows and thresholds in candidate noise units for each imported conclusion. |
| Overall | AGREE-WITH-CHANGES | PARTLY, 80% for feasibility in the qualified sense above. Density has a natural-rate route to the target. Inclusion has a route under comparable energy. Exact posterior selection has a worst-case obstruction. |

O1 gives $x/(1+x)$ with $x=(p-s)(s+1)/[(2p-1-s)\sqrt{n+1}]$, provided a one-column extension is admissible.
For $p\ge2s-1$ this refutes a uniform $O_P(r_n)$ bound on classes allowing $s/\sqrt{\log n}\to\infty$.
For example, $s=\lfloor\log\log n\rfloor$ makes the deterministic lower bound smaller than $r_n$.
For $p=s$ the sum over one-column extensions is empty. Qualify both “as soon as $s\to\infty$” and “for every design” accordingly.
The bound proves failure of uniform exact concentration on classes allowing $s\asymp\sqrt n$ and plentiful nulls.
The finite-sample bound saturates at a constant for $s\gg\sqrt n$. The supplied HPM calculation is a separate asymptotic sketch and gives no MPM obstruction.
Rossell's BB(1,1) upper bound has an exponential remainder (literature L5, L7). It does not close the logarithmic gap for this prior.
For M1, $U_{\mathcal C}\le U$ transfers an absolute energy budget, but the natural rate uses $U_{\mathcal C}=O((1+s_{\mathcal C})\log n)$.
A full-design budget indexed by a larger $s$ need not give that inequality. Few candidate nulls remove O1 as a barrier, leaving the upper bound open.

## 2. Break-point audit — AGREE-WITH-CHANGES

- Shared 1, 7 correctly replace fixed envelopes and onsets. Shared 2–3 require the actual clipped sizes. A fixed $c\log n$ may already suffice for a slow or clipped sequence. Include energy in both windows. Shared 4 is an attainable worst-case upper envelope. Shared 5 needs a sufficiently small constant at the displayed big-O boundary. Shared 6 identifies a gap in the fixed-class uniformity argument, rather than a counterexample to uniformity.
- D1–D5 and D12–D13 match the original register with the displayed A6 envelopes. D4's order refers to the final maximum. D5 is the literal minimum-level sufficient radius subject to the printed onsets.
- D6 correctly records the alternative count for $s\ge1$. At the empty anchor use $H_j\le2\,2^{-j}$. The truncated-numerator proof bypasses this count altogether. D7 holds at the worst-case envelope.
- D8's large-window noise restriction belongs to the earlier blueprint. In the final route, $m\log n\ll n$ is unnecessary. It suffices that $m=O(t)=o(n)$, hence $\log(1/r)=o(\log n)$.
- D9 cites ROUTE step **4** (step 3 in my original note). D10 reuses the geometric-tail argument with a new cutoff rather than the literal X cutoff. D11 correctly quotes the old dimension $2s+d$; the new comparison uses $s+d$, clipped at $p$. D14 also fails in the boundary example $U/n\to a^2/2>0$.
- S1 needs the qualifications on O1 above. S2's final linear bound uses small $(s+1)q_n$; retain the full negative-binomial expression outside (E). S5–S7 must recompute $C_* =2s+3[Aj'_0+s+\log(j'_0+1)+1]$ at the **enlarged** strong window, then recompute $c_0,C_{\rm sel}$. Its leading coefficient is $6A^2+6A+5$, giving 41 at $A=2$. S8 still needs room for the deleted-set sum. Fixed slack in beta-min can pay an additional $s\log2$ in the exponent.
- S10–S14 and shared 3 must propagate R5's shift. In noise units $M=O(1+U)$ by the scalar design bound. Before clipping, the Markov cutoff costs $O((1+s)\log n+M)$, and its entropy must be tested at that size. Merely assuming $U=o(n)$ does not give the stated $O(s\log n)$ cutoff. The simplified entropy product is sufficient, not equivalent to the clipped test.
- S15 and S18 are substantive. At the shifted window the printed error includes $O(M\log^2 n/n)$ in $\epsilon_n$, which (E) with $M=O(s^2)$ need not bound. For example $s\asymp\sqrt n/(\log n)^{3/4}$ gives a diverging envelope. The truncated sieve in §5 gives a smaller cutoff even for this A6 case.
- R7's written $n^{-1/2}e^{C_M M}$ does not certify the expectation rate. In ER Lemma C2 retain the compensating $e^{-\omega_n}$ after shifting the cutoff, or use the exponential posterior tail in §5. For an expectation conclusion control the bracket failure at the claimed rate, e.g. by X:E2, not merely by an (o(1)) Chebyshev bound. Record $\delta''_n$ and $\rho_n$ separately (P3 lines 197–203). For an in-probability result exceptional probability (o(1)) suffices.
- Beyond these qualifications I agree with S3–S4, S8–S9, S13 and S16–S17 as descriptions of local proof steps. S4's counting improvement must be applied before taking the maximum over deletions.

## 3. D′ statement and step 4 — AGREE-WITH-CHANGES

Take $t=D[(1+s)\log n+1+\bar U]$, $d=\lceil32t/\log n\rceil$, $q=\min(p,s+d)$ at the deterministic row.
Use raw dimensions for design probabilities. The proof targets posterior mass beyond $d$ and Hellinger radius $C\sqrt{t/n}$,
with both posterior and sampling failure $e^{-ct}$. The stated $s+C't/\log n$ is a valid weaker size certificate.
Use $O(1+s)$ at natural energy, including $s=0$. The weak floor alone suffices on these windows.
For A6 alone use $\bar U=s^2\bar b^2$, $q=O(1+s+s^2/\log n)$, and squared radius $[(1+s)\log n+s^2]/n$.
Then $q\log(ep/q)=O_A(t)=o(n)$ for $s=o(\sqrt n)$. The boundary example proves a worst-case consistency frontier conditional on the positive route. Optimal squared radius below it remains open.

Set $m=\min(K,\lceil8t/\log2\rceil)$. Skip the intermediate test if $d>m$.
The event $F$, $H$, and $r$ in ROUTE §2 are correctly transcribed. Conditional on the design, the first test costs $O(e^{-t})$ by the central chi-square upper tail.
The second uses a noncentral residual of rank $l\ge N-m\ge N/2$ eventually. Its lower tail is at most $(2er)^{N/4}$ per set.
Under the fixed-$b_-$ predictive, $v<r/4$ forces a central residual chi-square above (4N) on $F$, costing $e^{-cN}$.
For $v\ge r/4$, use $X_S X_S^\top\succeq X_T X_T^\top$ for contrast columns and operator monotonicity of $B(I+B)^{-1}$.
The projected covariance on the chosen $d$-space is at least $nvc_D I_d$. The ball-volume bound gives
$[4eH/(dc_Dnr)]^{d/2}\le e^{-8t}$, since $H/d=O_A(\log n)$ and $\log(1/r)=o(\log n)$.
Specifically $E_0[1_F m^c_{b_-}(S)/f_0]=P_{S,b_-}(F)$, integrating the proper contrast mixture (P1, numerator lemma).
Sum prior weights, apply Markov at $e^{-3t}$, and divide by the certificate $\kappa^{-2}\varpi(S_0)m^c_{b_+}(S_0)/f_0\ge e^{-t}$.
This gives $e^{-2t}$ posterior mass plus $O(e^{-ct})$ sampling failure. The separate outer tail covers sizes above $m$.
In step 5 the residuals attributable to the fitted mean and the variance bounds concern posterior draws with the stated conditional failure.
The signal term in the X:154 bracket is $B/t$. The revised proof uses $B=o(n)$ in the score denominator and $2b/n=O(t/n)$ in Gamma inversion.

## 4. IG rider — AGREE-WITH-CHANGES

For a fitted model with standardised residual score $Q>0$, deletion increasing it by $\Delta$ gives loss
$\nu\log(1+\Delta/(2b_0+Q))$. Relative to the same score at $b_0=0$, the derivative ratio at $\Delta=0$ is $Q/(2b_0+Q)$.
For a finite deletion the two log losses differ by an integral with a varying derivative ratio.
There is also a deterministic floor overlooked in §3.4. P3 smoother (b) gives $I-M_S\succeq I/(n+1)$,
so $Q_S\ge N/(n+1)$ since the standardised contrast has squared length $N$.
Thus the IG factor alone attenuates the local gain by at most about 2% for $b_0=.01$, even at arbitrarily high energy.
In original units the ridge residual includes at least $Ns_y^2/(n+1)$. Hence $Q_S\approx n/s_y^2$ cannot be extrapolated when $s_y^2\gg n$.
Both ridge shrinkage and $2b_0s_y^2$ enter an $O(n+U)$ upper certificate for the original-unit denominator near truth.
$U=o(n)$ recovers the noise-scale leading constants; $U=O(n)$ permits a bounded denominator multiple and recalibrated beta-min in this comparison.
Keep little-o as a sufficient signal-gain hypothesis. Neither necessity for inclusion nor the advertised Markov window follows from this calculation.

## 5. Selection window upgrade — AGREE-WITH-CHANGES

Yes at natural energy, conditional on D′ steps 1–4. Replace T03R (C9) by the tail on $|S|\ge d$, combining both size bands.
For $|S|<d$, write $J=S\setminus S_0$, $S'=S_0\cup J$. These comparison supersets can exceed $d$, but have size at most $s+d$.
T03R (C2) uses the weak floor for full rank and hence the exact $\chi^2_{|J|}$ increment in (G3) and the truncated moment in (C5).
(C4) uses it for the determinant ratio $[(n+1)/(1+1/g_0)]^{|J|}$. Its one-sided smoother comparison uses only the anchor floor.
(G2) and the lower bound on $Q^c_{S'}$ use ranks bounded by dimension. (C3), (C6b), (C7) and (G4) need the strong floor for $|J|\le j'_0$.
(C8) groups by (S'); sum only $j<d$ and retain the true posterior denominator in R8. Eventual $s+d=o(n)$ keeps the completed models admissible when clipped at $p$.
No rank or score statement is needed beyond this window. A posterior tail cannot replace an individual completed-model likelihood ratio.

Under $U=O((1+s)\log n)$, the cut is $d=O(1+s)$. Under only $U=o(n)$ the current proof gives $O(1+s+U/\log n)$.
For (E) under A6, this latter cut gives $(s+d)\log^2 n/n=o(1)$, enough for the printed per-variable $q_n=O(r_n)$.
For (I) at the target the natural cut only gives $\delta_n=o(1)$; $\epsilon_n=O(\delta_n\log n)$ may diverge.
There is a repair for R3: $q_n=n^{-1/2+o(1)}$ suffices for its *far* tail. In Fable R1 take $j'_0=(2A+2)s+O(1)$.
The binomial prefactor costs $e^{O_A(s)}$, the series remainder $e^{O_A(sq_n)}$, and the deletion prefactor at most $n^{(A+1/2)s}e^{O(s)}$.
Together the far term is at most $n^{-(1/2-o(1))s-1+o(1)}$. R8 handles small $j$ directly with beta-min slack.
This gives a prospective $O_P(r_n)$ inclusion proof even though the full superset mass can be large.

An alternative with one stronger assumption avoids the selection sums entirely. Require the strong anchored floor through $s+d$.
Then for every $|S|<d$ omitting a strong $j$, $L_S\ge\|(I-P_S)\mu_c\|^2\ge N\varphi_0^2\theta_j^{*2}$ by minimising over the retained coefficients.
Choose the beta-min constant so this exceeds $\Lambda t$. D′ step 5 discards every such model as far, and step 4 discards the rest by size.
This reaches $s\log p=o(n)$ at natural energy with an explicit larger constant in the strong floor window and beta-min.
Confidence 85% for the sieve substitution conditional on D′, 75% for this stronger-floor inclusion route, 65% for R3/R8 with the original strong window, and 50% or less for the same (O(s)) cut at only $U=o(n)$.
