# Commit 1 review, design and Theorem 2

**PASS-WITH-FIXES** for `a504edfa..f84be884`. The revised event proves the required bounds, and the fixed-design proposition now uses Lean's cutoff. Two fixes concern what the opening says about the proof. One cross-reference nit concerns (C.0). Line numbers below refer to the reviewed commit.

## Findings and exact replacements

1. **Fix — A2_thm2.tex:22–24.** The assertion that Laurent–Massart is the only cited result conflicts with the proof used by Part B. In this commit A0t_tools.tex:349 applies Oliveira's Theorem 4.1 to obtain the lower isometry. Replace the sentences from “Every lemma” through “elementary and standard.” with the following, retaining the next sentence about item numbering.

   ```tex
   Lemma~\ref{A2:chisq}(a) uses the two chi-square tail bounds of
   \citet{LaurentMassart2000}. Lemma~\ref{A2:isometry} uses the lower bound
   for sample covariance matrices of \citet[Theorem~4.1]{Oliveira2016}.
   ```

2. **Fix — A2_thm2.tex:11–15.** The roadmap gives a finite-sample probability bound under A1–A4 without its window onset or concentration threshold. The onset can depend on the sequence of laws. It also uses the section-specific cutoff and beta-min symbols before defining them. Replace the passage from “Part B: on the design event” through “sample beta-min BM(\(c\)).” with the following.

   ```tex
   Part B specialises the design event of Section~\ref{sec:B-design} to level
   $M=1$. For $n\ge\max\{3,2s,n_B,n_{C_q+1}\}$, where $n_B$ is the
   concentration threshold of Lemma~\ref{lem:B-des}(d), its failure probability
   is at most $5n^Ae^{-c_2n/L^4}$ by A1--A4. On this event, A6 bounds the
   signal energy, A7$'$(a) gives the strong Gram floor on the true support
   augmented by at most $j_0$ null predictors, and A5 gives the weak Gram floor
   up to the size cutoff defined below. Under A7$'$(b) the sample coefficients
   also satisfy the beta-min condition of Lemma~\ref{A2:design}(vi).
   ```

   For continuity, replace “and under BM(\(c\)) of all wrong models” at line 17 with “and under the sample beta-min condition of all wrong models”.

3. **Nit — A2_thm2.tex:31–34.** Three later references to (C.0) direct the reader to \(R_m\) or \(C_m\), while the tagged display defines only \(m^\sharp_n\). The intended formulas follow it. A single tagged group would make the six former proof citations precise and give the longer bounds their own lines. Replace lines 30–34 with the following.

   ```tex
   \textbf{The size cutoff.} Let $1\le s_0\le K=\min(p,\lfloor n/2\rfloor)$
   and $q_k=\binom pkw(k)$ as in Lemma~\ref{A2:weights}. We use the cutoff
   of~\eqref{eq:B-mnt} at $t=0$, which depends only on $(n,p,s_0)$:
   \begin{equation}\tag{C.0}\label{A2:eq:cut}
   \begin{gathered}
   m^\sharp_n:=m_n(0)=\min\Big\{K,\ s_0+
   \Big\lceil\frac{s_0\log(2p)+\frac{s_0+2}{2}\log(n+1)}{\log 2}\Big\rceil\Big\},
   \qquad s_0\le m^\sharp_n\le K,\\
   R_m:=\sum_{k=m+1}^K q_k/w(s_0),\qquad R_{m^\sharp_n}\le n^{-(s_0+2)/2},\\
   m^\sharp_n+s_0\le C_m\log n\quad(p\le n^A),\qquad
   C_m:=3s_0+1+\frac{s_0(A+1)+2}{\log 2}.
   \end{gathered}
   \end{equation}
   ```

## Pass 1 — correctness

| Claim | Independent check |
|---|---|
| Part B (o), (i), (ii) | At \(M=1\), \(\log n\le\sqrt n\), \(q'=q_n\), and (d) verifies the entropy condition from \(n_B\) onward. The final sentence of (P\(^{+}\)) gives \(s_0\le q_n\) from A2. Its union bound gives \(5p e^{-c_2n/L^4}\le5n^A e^{-c_2n/L^4}\). The i.i.d. row convention for Part B is explicit in A0t_tools.tex:291. On the event, item (i) preserves support and \(n\ge2s\) gives \(s_0\le K\). Item (iv)'s energy bound gives \(\lVert\mu\rVert^2\le2\bar\kappa(n-1)\) in unit noise. |
| Part B (iii), (iv) | For \(\lvert J\rvert\le j_0\), \(s_0+j_0\le(2A+2)s_0+2\le C_q\log n\). For \(\lvert J\rvert\le m^\sharp_n\), (g) gives \(s_0+m_n(0)\le s+m_n(\log n)\le\lceil C_q\log n\rceil\). In both cases the union also has at most \(p\) elements, including when \(q_n=p\), and contains the nonempty \(S_0\). A7′(a) and the Gram lemma give \(n\varphi^2/4\ge(n-1)\varphi_0^2\), including \(J=\varnothing\). A5 holds on every eligible set, as required by design item (iii), giving \(c_\psi/4\ge g_0\). |
| Gram lemma and shared proof | A0e_design.tex:62–76 uses the simultaneous lower isometry at \(w_T=\Theta_Tu,\ a=-w^\top\bar\zeta\) and the sample variance upper bound. For \(\lambda=\lambda_{\min}(\Gamma_T)>0\), apply Design/B2.lean:342 with \(c_\psi=n\lambda\). For \(\lambda=0\), \(G_T=X_T^\top X_T\) is positive semidefinite. The Rayleigh form is equivalent to this scalar eigenvalue floor. ThmS/Design.lean:184–192 uses \(c_\psi=n\varphi^2\). The shared design statement and alias survive. Its (b) covers both zero variance and the general unit-variance Chernoff bound in A0t_tools.tex:326. Its (e) now follows by substitution into the Gram lemma. The remaining probability, determinant, window and coefficient arguments still close. |
| Part B (vi), (vii) | Sample variance retention gives \(\theta_j^{*2}\ge b_j^2/2\). Together with \(\varphi_0^2=\varphi^2/4\) and \(\log(p\sqrt n)\ge\frac12\log n\), this gives \(c=C_\beta^2/16\). The added signal event is a closed quadratic inequality in the raw design for fixed truth, including zero signal variance. The lower-isometry event is Borel. Sample standardisation is continuous on the all-retained domain, and thresholding finitely many coordinates there is Borel. The population set is deterministic. |
| Z2 and fixed-design class | Each argument of the minimum defining \(m^\sharp_n\) is at least \(s_0\). At the cap, the tail is empty. Below the cap, the geometric sum from weights (b) gives \(\binom p{s_0}2^{-(m^\sharp_n-s_0)}\le n^{-(s_0+2)/2}\). The ceiling bound gives \(m^\sharp_n+s_0\le3s_0+1+[s_0(A+1)+2]\log n/\log 2\), hence the displayed \(C_m\) since \(\log n\ge1\). The six operative references at base lines 55, 88, 114, 158, 197 and 236 correspond to lines 66, 87–88, 112, 156, 194–195 and 234. The window argument uses (g) directly. Line 39 mentions the least cutoff only to distinguish it. ThmS/FD/Defs.lean:41 and :46–57 and FD/Main.lean:354–360 have the same cutoff, class and parameter ranges. Every paper pair can itself serve as a raw pair in Lean because its columns are centred with sample variance one. |
| Theorem 2, Corollary 1 and Z5 | Taking maxima over \(1\le s_0'\le s\) gives \(C_E=C^\circ+1\) and \(n_E=\max(3,2s,n_B,n^\circ,n_{A,L})\) with the seven printed dependencies. The law-dependent \(n_{C_q+1}\) and beta-min onset remain outside \(n_E\). Substituting \(C_\beta=C_{\rm sel}+1\) removes its separate dependence for the corollary. The strict signal threshold, \(K_\varepsilon=C_E/\varepsilon\), rate lower bound with its cap exceptions, and general model-set inequality all survive. For every \(0<q<1\), the strict PIP rule still recovers \(S_0\) on \(Z_n^{(b)}<\min(q,1-q)\), and Markov gives the printed failure bound at the same onset. |

## Pass 2 — clarity and verification

The opening has one roadmap. The facts list and its pointer are gone, and the Laurent–Massart attribution remains. The edited proofs give the inequalities directly. The revision-specific lock check passed for all 26 protected labels, including the design lemma, and confirmed the frozen statements, assumptions, remarks and Lean files. Lean comparison was by source inspection.

## Applied (S-FX1)

1. A2_thm2.tex attribution: adapted (merged with PART1 #2), see PART1 "Applied" item 2.
2. A2_thm2.tex roadmap (Part B): applied verbatim, plus the line-17 continuity edit ("under the sample beta-min condition of all wrong models"). Adapted in one place: the manager reported that lem:B-des(a)-(g) were dissolved by commit 1b, so the reference "Lemma~ef{lem:B-des}(d)" for the n_B threshold is written as "Lemma~ef{lem:B-des}(P)". `grep -rn "B-des}([a-g])" Manuscript/jrssb_draft` returns nothing. The line ~87 sentence citing lem:B-des(g) at M=1 was not touched (other writer).
3. A2_thm2.tex size cutoff (C.0): applied verbatim as the single tagged `gathered` group; label A2:eq:cut and the tag C.0 are kept, and the "Indeed ..." proof that follows is unchanged.

Gates: lock_check PASS; build_check 0 errors, 0 undefined, 0 multiply defined; LF endings. The build shows many "destination with the same identifier" pdfTeX warnings (equation.A.32 etc.); they are not errors, and I did not check them against the base.
