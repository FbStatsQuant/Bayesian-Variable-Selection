# TRANSCRIPTION CHECKLIST (Wave 2 proofs → paper and supplement) — Lead-A v1.0 LOCKED, 2026-11-28 (R1–R3 findings ruled; Plan Council PASSED at R3)

Every Wave 2 proof file and every Writing transcription is ticked against this list before council review. T-1 to T-5
are the packet's §4 (they must survive transcription); T-6 onwards are added by Lead-A from the proof plan.

| ID | Item | Applies to | Where it is checked |
|---|---|---|---|
| T-1 | The capped comparison window covers $\min(p,m+s_0)$; comparison unions $S_0\cup J$ are **clipped at $p$** (the false inequality $s+m^\sharp_n\le q_n$ when $q_n=p$: [B3] Amendment A-1) | D, S | D-2(1); S-1 |
| T-2 | (Thm D only) The sample-mean (intercept) term $\bar\varepsilon^2$ appears in the population distance via (H-id). For Thm M(i), check instead the plug-in intercept convergence and the cross term with $\bar x-Ex$ at a fresh $x$ | D; M(i) separately | D-2(2); M-3 |
| T-3 | The starting $n$ may depend on $M$: "for every fixed $M\ge M_0$ and all $n\ge n_0(M)$" | D, M1(i) | D-2(3) |
| T-4 | Selection assumes $s_0\ge1$ ($s_0^{\mathcal C}\ge1$ in Cor M1(ii)); $s_0=0$ is not claimed | S, M1 | S-0 |
| T-5 | No response-dependent scaling before conditioning on the design: the scale reduction uses deterministic $(\alpha^*,\sigma_*)$, and $\theta^*$, $J^{\rm samp}_n$ are design-measurable | S, D | S-5; L-SCALE |
| T-6 | The beta-min constant is strict: $C_\beta>C_{\rm sel}=4\sqrt{c_0}$ (A7′(b) is $\varphi b_{\min}\ge C_\beta\sqrt{\cdot}$) gives a common $c=C_\beta^2/16>c_0$ for all $p\ge2$; $c_0$ is maxed over $1\le s_0\le s$ | S | S-2 |
| T-7 | $s_0$ may vary with $n$ in $\{1,\dots,s\}$: the subsequence argument (R1 assumes $s_0$ fixed) | S, M1 | S-0 |
| T-8 | Population strong set $J_n$ (defined by $b_j$) vs sample $J^{\rm samp}_n(c)$ (defined by $\theta^*_j$): $J_n\subseteq J^{\rm samp}_n(c)$ on the design event | S(a) | S-2 |
| T-9 | The candidate set $\mathcal C$ is fixed before the data. A data-split $\mathcal C$ (chosen on independent data) is only a remark: conditional on $\mathcal C$, with the hypotheses and constants (including $n_c$) uniform over the admissible realisations; it is not part of Cor M1 | M, M1 | M-5; [LS] A9′ remark |
| T-10 | $p$ = raw dimension; $p_{\rm ret}=p$ on the design event. The proof domain is $p_{\rm ret}\ge2$ and non-constant $y$ (the engine itself runs with one retained column; that case is outside the proof domain); data sets outside the domain count as failures | all | D-3; S-4 |
| T-11 | Units: $b_j=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*$ uses **population** sd and $\sigma_*$; coded $\theta^*_j=\hat s_j\beta^*_j/\sigma_*$; $\hat s^2_j\ge\operatorname{Var}(x_j)/2$ on L-DES | S, M1 | S-2 |
| T-12 | Hellinger normalisation: $d_H$ = SL's distance divided by $\sqrt2$; the conversion of SL's $\exp(-c_1n\epsilon^2)$ to $n^{-c_1M}$ | D | statement |
| T-13 | A7′(a) is anchored ($S_0\cup J$, $|J|\le j_0$), window $\le\min\{p,s_0+j_0\}$, $j_0=\lceil(2A+1)s_0\rceil+1$; A5 on the logarithmic window $q_n(1)$; the two floors are not conflated | S | S-3 |
| T-14 | Constants: with the coded hyperparameters fixed at $a_0=b_0=0.01$, $c_H,M_0$ depend only on $(s,A,L,c_\psi,\bar b)$; $C_{\rm sel}$ only on $(s,A)$ ($\varphi$ is inside A7′(b)); the $O_P$ constants $K_\varepsilon$ depend on $(\varepsilon,s,A,L,c_\psi,\bar b,\varphi,C_\beta)$; the paper states which constants are explicit. (LOCK v1.1: read $\bar\kappa$ for $\bar b$ in both lists) | D, S | statements |
| T-15 | Under A8 nothing uses a Gaussian-likelihood identity of the truth (e.g. $E^*[m_b/f_0]=1$, exact $\chi^2$ laws) | M | M-3, M-4 |
| T-16 | Thm M(ii) is a.s. (stronger than SL's in-probability Cor 2); (iii)'s moment hypothesis is $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ for $j\in\mathcal C$ (the intercept needs only $E\varepsilon^2_{\mathcal C}<\infty$) | M | M-2, M-4 |
| T-17 | Terminology: "high-dimensional", $p\le n^A$; never "ultrahigh" | all text | Writing |
| T-18 | Status words in headers: only DRAFT / PROMISING / DEFINITIVE with a check record; reconcile old headers (`RECONCILIATION.md`) before the supplement cites them | all | §5 of the plan |
| T-19 | The old draft Thm 3.2 is not claimed as a special case of Cor S1 (non-nesting note in [LS]) | S, Writing | [LS] Cor S1 |
| T-20 | $C_{\rm sel}$ labelled "not sharp"; the numerical values with their units only in the supplement: ≈111.4 is the uniform multiplier (all $2\le p\le n^A$); ≈49.8 is a separate sufficient multiplier for $p=n^2$ only, same units ($\varphi b_{\min}$) | S, Writing | [LS] Thm S note 1 |
| T-21 | $f_0$ is defined by the expected Gaussian log score; "KL projection" is used only when some Gaussian working law has finite KL divergence from the truth (it fails, e.g., for discrete $y$) | M | [LS] Thm M note 3 |
| T-22 | A8 is one fixed law and one i.i.d. sequence; no $n$-dependent law in Thm M | M | [LS] A8 |
| T-23 | Theorem thresholds inherit $n_c$ from A4–A5 at $c=C_qM+1$ (Thm D) and $c=C_q+1$ (Thm S) (the ceiling: $\lceil C_qM\log n\rceil\le(C_qM+1)\log n$, $n\ge3$) | D, S | [LS] §0, Thm D note 2 |
| T-24 | (Only on the primary route S-4.) Outside $\{p_{\rm ret}=p\}$, the design-only replacement of [B3] Amendment A-2 is kept, and the bound is stated for $\Pi_{\rm repl}$ | S | S-4 |
| T-25 | Label crosswalk: paper A4/A5/A6 = [DIST] (A3)/(A4)/(A5); paper A2+A3 = [DIST] (A2); [B3]'s "(A4)", "(A6)(a)" are DIST labels; L-DES uses paper numbering. (LOCK v1.1: the new A6, bounded signal-to-noise ratio, has no [DIST] label; [DIST] (A5) is the old A6 and is not assumed on the density route) | D, S | D-1 |
| T-26 | Thm D uses the A4–A5 onset at $c=C_qM+1$ and requires $\sqrt n/\log n\ge M$. Thm S(a) uses the A4–A5 onset at $c=C_q+1$; Thm S(b), Cor S1 and Cor M1(ii)(b) additionally use $n_\beta$, the onset of A7′(b). Distinguish these sequence-specific onsets from constants in the bounds | D, S | [LS] §0 threshold convention; S-1; D-1 |
| T-27 | Prop. LB and the sharpness sentence carry $1\le s_0<p$ and $s_0+1\le K$ | S | [LS] Thm S note 6 |
| T-28 | Thm M: one $P^*$-null set for all $\epsilon$ (rational $\epsilon$ plus monotonicity); "for all large $n$" depends on $\omega$ | M | M-3, M-4 |
| T-29 | Cor M1 units: $b^{\mathcal C}_j$ uses $\sigma_{\mathcal C}$, not $\sigma_*$; $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$; candidate A6/A7′ are not inherited from the full problem. (LOCK v1.1: the candidate A7′ is not inherited; the candidate A6 is inherited from the full-model A1 and A6) | M1 | M-5; [LS] Cor M1 |
| T-30 | Scale conventions: $Q_S$ standardised, $Q^c_S=s_y^2Q_S$ response scale; IG rate $b_0s_y^2$ on the response scale vs $b_0$ on the standardised scale; $a_0=b_0=0.01$ fixed in every constant | all | L-SCORE; M-3, M-4 |
| T-31 | The identity $E[m_b/f_0]=1$ ([T03R] T02(i♯)) is used only with a data-free $b$, never with $b_0s_y^2$ | S, D | S-4; D-4 |
| T-32 | M-2 keeps $2b_0$ in the score ratio (dropping it reverses the inequality; the difference is $O(1)$); M-4 uses the raw uncentred $Z_S$ for the LIL and $Q^c_S-\mathrm{RSS}_S=O_{\rm a.s.}(1)$ | M | M-2, M-4 |
| T-33 | A comparison union outside the cap $K$ (or outside $\Omega$) is used only through its score, never assigned a posterior probability | S, D | S-1; D-2(1) |
| T-34 | Cor M1 prose: stand-in and cancellation are properties of the target $S_0^{\mathcal C}$. "The method keeps a stand-in" carries candidate A7′(a) and a strong projected effect; "drops a cancelled predictor" carries candidate A7′(a)+(b). Part (i) is a statement about the fitted law only (no coefficient or support claim) | M1, Writing | [LS] Cor M1 plain English; M-5 |
