# Gating review of the tight R0 frame and R2

| Draft | Verdict | Required before integration |
|---|---|---|
| R0, 78-line version | **PASS-WITH-FIXES** | Specify the domain of the scores and the contrast-space smoother. The evidence and testing inequalities pass. |
| R2, Part C and snippets II–V | **PASS-WITH-FIXES** | Correct the event passed to the testing lemma, remove the surviving cutoff paragraph, and reconcile the integration instructions and notes with HEAD. The selection proof and its printed constants pass. |

Independent paper review against manuscript commit 0b012df7, including its Part D and frozen statements and remarks. Line numbers below refer to the drafts unless a manuscript file is named. This is a mathematical and source-reference review. It does not certify an integrated PDF or a Lean build.

## Findings and exact replacements

1. **Fix — R0_frame_tight.tex:6–8, 26, 29.** The shared tools define the smoother on the original \(n\)-dimensional space. The quadratic form here needs its \(N\)-dimensional restriction. At zero response the quadratic form exists, while the score ratio in (a) is undefined. Replace lines 7–8 with

   ~~~tex
   Write $\mathsf M_S=nX_{c,S}H_S^{-1}X_{c,S}^\top$ and $Q^c_S=y_c^\top(I_N-\mathsf M_S)y_c$.
   Put $b=b_0\norm{y_c}^2/N$. For $y_c\ne0$, $Q^c_S=s_y^2Q_S$ and
   $\ell(S)=w(|S|)D_S^{-1/2}(2b+Q^c_S)^{-\nu}$ for every $S\subseteq\set p$.
   ~~~

   At line 26 replace “For $D=S\cup\Sz$” with “For $y_c\ne0$ and $D=S\cup\Sz$”. At line 29 replace “For $D=\emptyset$” with “If $D=\Sz=\emptyset$”. This last qualification makes the asserted equality of the response and noise norms immediate.

2. **Fix — R2_partC.tex:172–173.** Line 64 defines \(H\) as a set of full noise vectors \(e\in\mathbb R^n\). The expression \(\mu_c+H\) does not define a response event in \(\mathbb R^N\). Replace the two lines with

   ~~~tex
   Let $\mathcal G\subseteq\mathbb R^N$ consist of the $x$ for which (N1) and (N2) hold with $e_c=x-\mu_c$.
   This set is closed, $\{y_c\in\mathcal G\}=H$, and $b_-\le b_0\|x\|^2/N\le b_+$ throughout $\mathcal G$.
   Apply Lemma~\ref{A0r:test}(c) to $\mathcal L,\mathcal G$ and use $(2p)^{s_0}(n+1)^{s_0/2}\le n^{s_0(A+1)}$:
   ~~~

   In R2_NOTES.md:138 replace “with $\mathcal G=\mu_c+H$” with “with $\mathcal G=\{x\in\mathbb R^N:\text{(N1), (N2) hold at }x-\mu_c\}$”.

3. **Fix — R2_partC.tex:119, 181.** The assertion “for every \(e\)” includes \(y_c=0\), where the fraction in (C.3) has no value. The right side and the expectation are valid, and line 75 shows that this point lies outside \(H\). Replace line 119 with “Hence, taking the left side to be zero off $H$, for every $e$,”. At line 181 replace “for every data set” with “for $y_c\ne0$”. Indicator-restricted ratios and their sums then have the required extension.

4. **Fix — R2_partC.tex:328–349 and R2_NOTES.md:51–56.** Snippets III and I eliminate the uses of \(m_n^\sharp\) in Parts B and C. Snippet V leaves its definition, its proof and its reference to the old Theorem 1 cutoff in the opening. Add the following integration instruction after O-1. The manuscript replacement is the empty string.

   ~~~tex
   % Delete the entire paragraph beginning "\textbf{The size cutoff.}" and ending immediately
   % before "\subsubsection{Part B. The design event}". This also removes \label{A2:eq:cut}.
   ~~~

   Add this row to the notes' removed-label table: “| A2:eq:cut (C.0) | Only A2_thm2.tex uses this label. Removing the cutoff paragraph and replacing Parts B and C removes its definition and all uses. |”

5. **Fix — R2_partC.tex:222–232.** The proof of the Gram comparison is valid. HEAD already contains the entire proof, including the definition of \(\mathsf Z\), the labelled identity for \(X_T\), the intermediate quadratic form and the floor. Pasting A-2 “before the floor” duplicates the derivation. Replacing the entire proof with A-2 would lose the equation it cites. Replace the A-2 instruction and snippet with

   ~~~tex
   % A-2. Retain the proof of lem:B-gram in A0e_design.tex verbatim, including eq:B-aux-zeta.
   % Its displayed chain already proves both inequalities in the new statement (A-1).
   ~~~

6. **Fix — R2_NOTES.md:99–102, 216–217.** “Their maximum” can put the law-dependent \(n_{C_q+1}\) inside \(n_E\). Part D itself keeps these indices separate. Replace lines 101–102 with

   > Thus \(n^\circ\) depends only on \((s,A,\bar\kappa,c_\psi,C_\beta)\). Choose \(n_{A,L}\) so \(5n^Ae^{-c_2n/L^4}\le r_n\) for all \(n\ge n_{A,L}\). Put \(n_E=\max\{3,2s,n_B(s,A,L),n^\circ,n_{A,L}\}\). Part (a) uses the separate onset \(n_{C_q+1}\), and part (b) also uses \(n_\beta\).

   The phrase “larger than before by the factor” compares two unspecified existence constants. Replace the text of item 6 with

   > The proof bound for \(C_E\) includes a term proportional to \(e^{3\bar{\mathsf h}}\), where \(\bar{\mathsf h}=3(2\bar\kappa+1)(1+8/c_\psi)\). The product comes from the small-underfit comparison and the superset sum in (C.3).

7. **Nit — R2_partC.tex:21–27, 192.** The opening repeats the frame, while the location of the posterior normalization has moved to its joint-posterior lemma. Replace lines 21–25 up to the display with

   ~~~tex
   Use the fixed design and contrasts of Section~\ref{A0r:sec}, and write $\pi(S)$ for the model posterior.
   On $y_c\ne0$, the score definition and Lemma~\ref{A0r:joint} give, for $S,T\subseteq[p]$,
   ~~~

   Keep (C.1) and the loss convention at lines 40–43. At line 192 replace the sentence about “the only one of order $r_n$” with “The superset term is $O(r_n)$ and every other contribution is $O(n^{-1/2})$.” The proof gives upper bounds, and the superset sum can be empty. With the new direct citation, replace R2_NOTES.md:156 with “Part C cites A0r:joint for the posterior normalization. Its use of A0r:test(c) also uses A0r:comp(d) and A0r:test(a,b) through the proof of the testing lemma.”

## Pass 1 — correctness checks

| Draft lines | Verification |
|---|---|
| R0 2–41 | The contrast map is an isometry on centred columns. Integrating the zero coordinate of the working likelihood into the variance prior gives shape \(h_0=a_0+1/2\). Rescaling its contrast likelihood gives the common factor \(s_y^N\). The slab integral and inverse-gamma mixture recover the model marginal on \(\Omega\). For nested sets the prior and determinant factors cost at most \((2p)^j\) and \((n+1)^{j/2}\), and the fit ratio is at most one. The ridge upper bound needs the floor on the nonempty completion. Evaluating the slab minimum at the true coefficients gives \(\rho\le\mathsf B(1+1/g_0)\). The same floor gives rank \(\vert J\vert \) and the determinant increment on the window. Empty additions have rank zero and determinant ratio one. |
| R0 43–54 | At size \(k\), rank is at most \(k\). The upper chi-square tail at \(z=x+k(1+\log p)\) costs at most \(p^ke^{-z}\) after the union bound. The total failure probability is at most \((2+\sum_{k\ge1}e^{-k})e^{-x}<3e^{-x}\). Projecting off \(S_0\) gives the lower scale bound, also for \(S_0=\emptyset\). The threshold gives \(\Vert e_c\Vert ^2\le3N/2\), and \(2n\le3N\) gives the upper scale bound. Thus \(\mathsf h\le3(\mathsf B+1)(1+1/g_0)\) on this event. |
| R0 55–77 | For every \(x\), use the true coefficient vector in the slab objective to get \(Q^c_{S_0}(x)\le\Vert x-\mu_c\Vert ^2+\rho\). At \(z=b_++(\Vert x-\mu_c\Vert ^2+\rho)/2>0\), the Gaussian normalization and the powers of two cancel. Maximization of \(\nu\log z-z\) and integration over \([\nu,\nu+\sqrt\nu]\) give exactly \(c_{\rm den}D_{S_0}^{-1/2}\nu^{-1/2}\), including at \(x=0\). On \(\mathcal G\) the two inverse-gamma envelopes cost \(\kappa^2\). The truth belongs to \(\Omega\), \(D_{S_0}\le(n+1)^{s_0}\) and \(\nu\le n\). At fixed design the draw set and the kernel \(K_{b_-,S}\) are independent of the integration variable \(x\). Tonelli therefore leaves \(\int_{\mathcal G}\mathsf q(x)\,dx=Q_{S,\theta,v}(\mathcal G)\). Since \(b_->0\), the posterior is defined wherever this calculation evaluates it. |
| R2 28–97 | (W), (E), (F) give all tight-frame hypotheses and \(S_0\in\Omega\). (SIG) is vacuous for an empty target. The single event \(H\) suffices at \(x=\log n,\bar d=q\). Using \(s_0\le q\le C_w\log n\) in (N1),(N2) gives the residual lower bound \(N(1-\delta_n)\) and the frame's scale condition. With \(n\ge M+1\), \(N/2\le a_D\le2n\). The projection caps follow from \(s_0+j\le(s_0+1)j\) for \(j\ge1\), and \(3As_0\le Aj_0,\ 5j_0\le5Aj_0\). |
| R2 99–129 | \(D=S_0\cup J\) can lie outside \(\Omega\), but \(\vert D\vert \le q\) gives full column rank and \(\chi_J^2\sim\chi_j^2\). We have \(1\le\upsilon_n\le2\) under the thresholds. The factor involving the random remainder is bounded by \(e^{\bar{\mathsf h}}\) before integration. The truncated first moment is \((\tau_j/2)^{j/2}/\Gamma(j/2+1)\le(e\tau_j/j)^{j/2}\). Together with the determinant and prior count it gives exactly the displayed \(\varrho_n^j\). The geometric tail uses \(\varrho_n\le1/2\), with the empty sum allowed. |
| R2 131–159 | Pythagoras gives \(2b+Q^c_S\ge a_D+V_S\). The signal norm is at least \(2\sqrt{c\log n}\), the noise norm at most \(\sqrt{4C_*\log n}<\sqrt{c\log n}\). Thus \(V_S\ge c\log n\). Since \(\nu/a_D\le2\) and \(c\log n/(2n)\le1\), the fit costs at most \(e^{2\bar{\mathsf h}}n^{-c/8}\). The prior and determinant cost at most \(n^{s_0(A+1)}\) for \(n\ge5\), giving the claimed \(n^{-2}\) bound. All threshold conditions are eventually true for fixed \((s_0,A,M,g_0,c,C_w)\), independently of \(p,q,J^\circ,X\). |
| R2 161–195 | The model set in the size test depends only on fixed \(q,S_0,\Omega\). The prior tail at the nonnegative integer \(q-s_0\) and (W) give \(O(n^{-1/2})\), sufficient for \(r_n\). PLAN §6.6 obtains \(O(n^{-7})\) at the particular theorem window, a stronger hypothesis than the class requires. If \(q=p\), the tail is empty. For each completion its intersection with \(S_0\) leaves at most \(2^{s_0}\) choices of the original model. The far-completion sum uses \((j_0+1)/2\ge s_0(A+1/2)+1\), hence contributes \(O(n^{-1}(\log n)^{(j_0+1)/2})=O(n^{-1/2})\). The exact loss adds only the positive-size superset sum. The argument covers \(q=s_0\), \(s_0=K\), and \(J^\circ=\emptyset\). |
| R2 213–282 | After padding \(w=\Theta_Tu\) by zeros, \(\vert \operatorname{supp}w\vert \le q\), and \(a=-w^\top\bar\zeta\) is admissible because the event quantifies simultaneously over \(a,w\). The centred sum of squares equals \(u^\top G_Tu\) and bounds \(n w_T^\top\Gamma_Tw_T/2\). The upper sample variance bound gives the second inequality with \(n/4\). For the missed \(j\), \((\Theta_Du)_j=\beta_j^*\operatorname{sd}(x_j)\), whose square is \(b_j^2\) in the unit-noise problem. A7′(a) applies to this exact \(D\) because \(\vert D\setminus S_0\vert \le j_0\). It yields \(n\varphi^2b_j^2/2\ge C_\beta^2\log(p\sqrt n)/2\ge4c\log n\) for every candidate coefficient vector. This step needs the first Gram inequality. |

**Part D and the frozen results.** Lines 250–279 and 293–324 use the printed \(j_0(k)=\lceil(2A+1)k\rceil+1\), \(C_*(k,A)=2k+3[Aj_0(k)+k+\log(j_0(k)+1)+1]\), and \(c_0(s,A)=\max_{1\le k\le s}\max\{4C_*(k,A),32[k(A+1)+2]\}\). The first branch controls projected noise and the second the prior and determinant penalty. The strict \(C_\beta>C_{\rm sel}=4\sqrt{c_0}\) supplies \(c=C_\beta^2/16>c_0\). With \(C_q=2\{s(A+2)+4\}/\log2\), the theorem window satisfies (W), including its clipped case, and A4–A5 apply from \(n_{C_q+1}\).

The Borel losses at fixed \(J^\circ=J_n\), independence of the noise and the design, and the failure bound \(5n^Ae^{-c_2n/L^4}\) give (D.1) by integration. The maximum over \(1\le s_0'\le s\) is finite. The largest explicit power from the ridge comparisons is \(e^{2\bar{\mathsf h}}e^{\bar{\mathsf h}}=e^{3\bar{\mathsf h}}\), with \(\bar{\mathsf h}=3(2\bar\kappa+1)(1+8/c_\psi)\). Both \(C_E=C^\circ+1\) and \(n_E\) respect the printed dependence \((s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)\). No numeric \(C_E\) is printed. Markov's step retains \(K_\varepsilon=C_E/\varepsilon\), the separate failure convention and the index \(n'_\varepsilon\). The posterior summary inequalities then give the PIP and HPM/MPM claims with \(1-2C_Er_n\). For Corollary 1, \(C_\beta=C_{\rm sel}+1\) and \(\log(p\sqrt n)\le(A+1/2)\log n\) give precisely \(n_\beta\le n^*\) by monotonicity from \(n=3\). Both bounds in part (b) follow, with the dependence stated in the frozen remarks. The lower-bound complement uses only the unchanged weight, determinant and score comparisons.

**Frame and label audit.** The tight frame retains A0r:sec, A0r:joint, A0r:comp(a–e), A0r:noise with (N1),(N2), and A0r:test(a–c). R2 uses comparisons (a),(b),(c),(e), the noise bound and scale criterion, and test (c) with its actual \(\mathsf D_n,\kappa,c_{\rm den}\). The model normalization appears in A0r:joint. I differenced the old and new Part C label definitions, including the phantom anchors, and searched the manuscript outside A2_thm2.tex at HEAD and in the working tree. Zero outside hits for A2:sizetail, A2:goodprob, A2:superset, A2:signal, A2:assemble, A2:eq:C.4 through A2:eq:C.7, or the additional cutoff label A2:eq:cut. The reused labels A2:eq:C.1–C.3 also have no outside consumer.

## Pass 2 — clarity and length

The four short R0 lemmas retain the proof of the evidence bound and the direction of both density comparisons. R2 explicitly derives its signal, tail and count bounds. There is no deferred “it can be shown” step. The authors report 1.30 pages for tight R0 and about 3.5 pages for Part C, compared with the plan's 100–115-line Part C target and the actual 177 lines. The duplicate setting in finding 7, the obsolete cutoff in finding 4 and the duplicate Gram proof in finding 5 are the cuts to make first. The rank, scale-envelope, and sample-standard-deviation cancellation arguments justify their space.

## Applied

- **Finding 1 (R0).** The frame defines the smoother using the contrast design $X_{c,S}$ and the identity $I_N$ in the quadratic form. The empty-support identity explicitly assumes $D=S_0=\emptyset$.
- **Finding 3 (R0).** The score definition and the ratio in comparison (a) now require $y_c\ne0$. The quadratic form and the evidence lower bound still apply at zero response.

The private manuscript rebuild completed with 0 errors and 0 undefined references or citations. All five R0 labels were retained, and all 14 distinct labels defined or referenced by R0 resolved.

### Applied — R2 side (F-R2, drafter, 2026-12-09)

Files: `draft/R2_partC.tex` (v2), `draft/R2_NOTES.md` (v2). Nothing in `Manuscript/` or `Lean/` was edited; no commit.

- **Finding 2.** "Sizes" in the proof of `A2:FD` now defines $\mathcal G\subseteq\mathbb R^N$ as the set of the $x$ for which (N1), (N2) hold with $e_c=x-\mu_c$, states that it is closed, that $\{y_c\in\mathcal G\}=H$ and that $b_-\le b_0\|x\|^2/N\le b_+$ on it, and applies `A0r:test`(c) to $\mathcal L,\mathcal G$ (the reviewer's three lines, verbatim). The notes' chain (§4, item 5) uses the same set.
- **Finding 3 (R2 side).** Before (C.3): "Hence, taking the left side to be zero off $H$, for every $e$,". In "Underfitting": "(Lemma `A0r:comp`(a), for $y_c\ne0$)"; the bound is written $(2p\sqrt{n+1})^{s_0}=(2p)^{s_0}(n+1)^{s_0/2}$ to match the tight frame.
- **Finding 4.** Snippet O-2 carries the reviewer's instruction verbatim (delete the paragraph "The size cutoff." up to the Part B heading; this removes `A2:eq:cut`); the notes' removed-label table has the row for `A2:eq:cut` (C.0). By the manager's later ruling, `A2:weights`(d) is removed too: new section VI (snippets W-1, W-2: item (d), `A0t_tools.tex` 215–219, and its proof, 229–234; label, title, opening sentence and (a)–(c) verbatim, as `lock_check.py` "NOTE 2d" requires). The last paper mention of `A2:weights`(d), `A2_thm2.tex` 49, goes with the cutoff paragraph. The notes' step map records "A2:weights(d) removed; cited only by the superseded signed THM2.md Part C".
- **Finding 5.** The duplicate proof is dropped. A-2 is now the reviewer's two comment lines (retain the proof of `lem:B-gram` verbatim, including `eq:B-aux-zeta`). A-1 replaces only the display `eq:B-aux-centred` (HEAD: floor form) by the two-inequality display, keeping the floor as "in particular", so the existing citations of the floor are unaffected.
- **Finding 6.** Notes §3: the reviewer's paragraph on $n^\circ$, $n_{A,L}$, $n_E$ and the separate onsets $n_{C_q+1}$, $n_\beta$ replaces "their maximum". Notes §6 item 6 is the reviewer's text on the term proportional to $e^{3\bar{\mathsf h}}$. The same wording is used in snippet D-3.
- **Finding 7.** The setting of Part C opens with the reviewer's two lines (frame and `A0r:joint`), with one clause added: "and $P_e$, $E_e$ for the law of the noise $e$" (Part C and Part D write $P_e$, $E_e$; the frame writes $\P_e$, $\E_e$). (C.1) and the loss convention are kept; the convention now reads "both set to 1 on the $P_e$-null event $\{y_c=0\}$; all bounds of Part C are for $y_c\ne0$". The last sentence of the proof is "The superset term is $O(r_n)$ and every other contribution is $O(n^{-1/2})$." The notes carry the reviewer's sentence on `A0r:joint` and `A0r:test`(c).
- **Anchors.** Every OLD anchor in sections I–VI now quotes HEAD (manuscript as of commit 1b, 7c63018d; unchanged by the merge of main): Part C = `A2_thm2.tex` 116–382; `lem:B-gram` display = `A0e_design.tex` 51–54; Part B 61, 73–82, 96–99, 101–113; Part D 404–410, 415–417, 421, 423, 427–428; opening 14–21, 32–49. The v1 snippet for "Where each assumption enters" is void (commit 1b merged that paragraph into the Plan).
- **Checks.** Part C is 174 lines (old 267). Private build of HEAD + `R0_frame_tight.tex` + new Part C: 0 errors, 0 undefined references, no overfull box in the frame or in Part C. Snippets II–VI are not yet applied or built (integration is commit 2a).
