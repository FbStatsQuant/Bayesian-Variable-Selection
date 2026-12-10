# Card A1 notes (range: base l.1–592 of `Manuscript/jrssb_draft/appendix/A5_cor3.tex`)

Line counts: lines before `\subsubsection{The readings in words, and the remarks}` were 592 (base), are now **552**: **−40**.
Whole file 823 → 783. `lockcheck.sh`: LOCKCHECK PASS (33 labels, 15 theorem-like envs, 7 labelled displays, 65 skeleton marks,
20 locked spans). Braces and environments balanced in the range; LF only (edits by Edit tool).
Target was −48 to −54: **short by about 8–14 lines.** Where the card says "→ half a line" or "one sentence" I cut only what is
audit prose; I kept every sentence that carries a step. Candidates not cut: see the last section.

Base line numbers below. "Why still proved" names the text that remains.

| Id | Base lines | What went | Why the step is still proved |
|---|---|---|---|
| Z1 | 9–23 | The five-item list became one paragraph with the same inputs, the same `\ref`s and the same page pointers (Thm `thm:mis`(i),(ii); Cor `cor:many`(i), `eq:cor2i`; Cor `cor:many`(ii)(b); Lemmas `lem:B-score`, `lem:B-hell`, `lem:B-des`, `A3:M0`, `A3:R`). "Nothing inside the proofs of these results is used." kept once, here. | Nothing is removed from the list; only the itemize frame and the "used for" repetition of the "(I-a)/(I-b)/(II-a)/(II-b)" tags is kept inline as "for (I-a) and (I-b)" etc. |
| Z1 | 36 | Parenthesis "(Under A9$'$ this is also immediate: $u$ is centred and independent of $x$.)" | `A5:normal` is proved by Lemma `A3:M0`(a),(b) in the preceding sentence; the parenthesis was a second proof. |
| Z1 | 77–79 | Classical tools: same list, reordered, two lines; IG mean and variance kept with their conditions. | Same tools, same conditions. Title kept. |
| Z2 | 103–110 | Proof of N(b) 8 → 7 lines: "multiplied by" → "$\mapsto$", the two "unchanged" sentences merged. Every rule kept: $X_j$, $\hat s_j$, $G_S$, $H_S$, $X_S^\top\ty$, $\Afivedet_S$, $Q_S$, (P1), (P2), (P4), $\bC_j$; then $s_y$, $\ty$, $Q_S$, $\bar\theta_S$, $B_S$, $(c\beta,c^2v)$, $\bC$, $\sigC$. | Reworded, no step dropped (less than the −3 of the card; I did not shorten further without dropping a rule). |
| Z3 | 129–138 | Proof of A: the printed normal-affinity formula replaced by "The inner integral is $\mathsf a_\sigma\mathsf a_\mu(x)$ of~\eqref{A5:aff} (Lemma `lem:B-hell`(a), which has no condition on the law of $x$)." | The formula is the displayed `A5:aff` of the same lemma; `lem:B-hell`(a) cited as before. |
| Z3 | 140 | "For the draws of the posterior, $g=f$ with $a=\hat a$, and $\Delta_g=\Delta$." | Checked: l.352 (I-a) says "applied to $(a,b,v)=(\hat a,\beta,v)$, for which $g=f$", and l.455 (II-a) Step 2 says "Lemma `A5:HL` applies with $(a,b,v)=(\hat a,\beta,v)$, $g=f$". $\Delta_g=\Delta$ then holds by the definitions of $\Delta$ (conventions, "Posterior") and $\Delta_g$ (Lemma `A5:A`). |
| Z3 | 245–246 | Comment after Lemma ID ("bounds the intercept as well … not explicit in the moments"). | Not a step of any proof; the lemma statement says the same (`(a-\alpha_{\Cc})^2` and the intercept clause). |
| Z4 | 258–264 | Proof of Q replaced by: first display is Lemma `A0t:ridgefit` for $\ty$ ($P_S=P_{X_S}$, $\mathsf r_g=(1+1/g)/(n+1)$; $Q_S=\ty^\top(I-\mathsf M_S)\ty$, $\mathsf M_S=nX_SH_S^{-1}X_S^\top$); "multiply by $s_y^2$" for the second ($Q^c_S=s_y^2Q_S$). | **Applied.** The setting of `A0t:ridgefit` (`A0t_tools.tex` 113–115: "a data set with a defined posterior, in the standing notation", "for a model $S$", $\mathsf M_S=nX_SH_S^{-1}X_S^\top$) covers every nonempty set of retained columns with $\lmin(G_S)\ge g>0$; the lemma has exactly these hypotheses ("If $S\ne\emptyset$ and $\lmin(G_S)\ge g>0$") and the same $\mathsf r_g=(1+1/g)/(n+1)$. Lower bound: its first line. Upper bound: $I-\mathsf M_S\preceq(I-P)+\mathsf r_gP$, and $P_S\ty$, $(I-P_S)\ty$ are orthogonal, so $\ty^\top\{(I-P)+\mathsf r_gP\}\ty=\norm{(I-P)\ty}^2+\mathsf r_g\norm{P\ty}^2$. Saving 1 line only (the lemma's operator form needs its sentence). Statement and labels of `A5:Q` untouched; the lemma has no other new dependence than `A0t:ridgefit` (read-only, §A.1). |
| Z5 | 359–360 | "Nothing inside the proof of Theorem~\ref{thm:mis} is used." | Said once in the introduction (Z1). The remaining sentences (convention; right side $\to0$ on $\mathcal O_M$; complement independent of $\epsilon$; $T=\emptyset$) are kept. |
| X1 | 362–369 | Remark `A5:conv-rem` ("The converse; not needed for (I-a)"), whole, label included. | Granted. Title says it is not needed; nothing refers to it (grep of `Manuscript/` and `Lean/`: no `\ref` of `A5:conv-rem`). (I-a) is proved without it. |
| Z6 | 396 | "(Only the posterior formulas, the strong law and A8(a) are used.)" | Step 2 names each tool where it is used (`A5:C`(i), `A5:SL`(c)). |
| Z6 | 398–405 | Step 3 no longer prints the second display of `A5:C`(iv): "In its second display the last two terms are $O(1/n)$ on $\mathcal O_0$, because $A_n^{-1}\to\Sigma_S^{-1}$ and $\hat D_S^2\to\operatorname{diag}(\Sigma_{jj})$ (Lemma `A5:SL`(a), (e)). For the first term, which is $\frac n{n+1}A_n^{-1}\hat c_{Su}$, …" | The display is `A5:C`(iv), second line, with $b^\circ=\bC_S$ (`A5:exact` gives the hypothesis). $\hat D_S^2\to\operatorname{diag}(\Sigma_{jj})$ is `A5:SL`(a) ($\hat\Sigma\to\Sigma$); $A_n^{-1}\to\Sigma_S^{-1}$ is `A5:SL`(e). The first term's decomposition and the rest of Step 3 are unchanged. |
| Z6 | 424–425 | "Part (iii) of Theorem~\ref{thm:mis} is not used, and nothing inside the proof of Theorem~\ref{thm:mis} is used." | Input sentence at the head of (I-b) names only parts (ii); the introduction says nothing inside is used. |
| Z7 | 439–440 | "The display is used as a conclusion; nothing inside its proof is used." and "The posterior, the fitted law $f$ and the distance $d_H$ are those of Section~\ref{A5:conv}." → "The posterior, $f$ and $d_H$ are those of that section." | Kept word for word: "Here $n_0(M)$ is the threshold … $C_q$ computed at $s_{\Cc}$" (apart from F1) and "On a data set with a constant response … convention of Section~\ref{A5:conv}". The pointer to the conventions stays. |
| Z7 | 476 | "No lower bound independent of $n$ is used." | The sentence before gives $\phi_n(M)>0$ for each $n$; the bound used is $\sqrt{\phi_n(M)}$ in the next display. |
| X2 | 486–490 | Unlabelled remark "What the size clause says", whole. | Granted. Not a step of (II-a); the clause is stated in the corollary and its remarks. |
| Z8 | 581–582 | End of Step 2: "Only the first two moments of the residual and its independence of the design are used in this step; its normality is used by the input." | Audit prose; Step 2 (a)–(f) uses the two moments and independence where needed (A9$'$ is named in (c) and (e)). The preceding sentence "The constant $C_R$ depends only on $(s_{\Cc},\bar\kappa,\varphi)$." and the lock spans of Step 2 are untouched. **Check this one:** the manager text allows a Z8 deletion at the very end of Step 2; the plan's Z8 row lists 580–582. If the manager meant only the Step 3 sentence, restore these two lines. |
| Z8 | 590–591 | "Only $\delta_n\to0$ in probability is needed for the two limits; the rate $\OP(r_n)$ is used in the total-variation line." | Its second half is wrong (the total-variation line holds on every data set). The starting-index sentence before it is kept. |

## F1 hunk (own hunk, cleared by the Lean lead)

Labels exist: `A1:sec:const` (`A1_thm1.tex` l.329, `\subsubsection{Constants and what they depend on}`), `app:rem-thm1`
(`B2_result_remarks.tex` l.8).

Before (base l.436–437):

> Here $n_0(M)$ is the threshold of Theorem~\ref{thm:dist} for the candidate problem, which depends on the candidate
> problem's index $n_{C_qM+1}$, with $C_q$ computed at $s_{\Cc}$.

After:

> Here $n_0(M)$ is the threshold of Theorem~\ref{thm:dist} for the candidate problem, which is at least the candidate
> problem's index $n_{C_qM+1}$, with $C_q$ computed at $s_{\Cc}$.

Before (base l.447–448):

> \emph{Step 1 (A4 holds on the sets that occur).} $n\ge n_0(M)$ implies $n\ge n_{C_qM+1}$, the onset of the candidate A4
> at the window $c=C_qM+1$ (Theorem~\ref{thm:dist}, Remark~2, applied to the candidate problem). So at this $n$ the

After:

> \emph{Step 1 (A4 holds on the sets that occur).} $n\ge n_0(M)$ implies $n\ge n_{C_qM+1}$, the onset of the candidate A4
> at the window $c=C_qM+1$ (by the definition of $n_0(M)$ in Section~\ref{A1:sec:const}, applied to the candidate problem through
> Corollary~\ref{cor:many}(i); see also remark~2 in Appendix~\ref{app:rem-thm1}). So at this $n$ the

Unchanged and byte-identical (lock spans): the implication "$n\ge n_0(M)$ implies $n\ge n_{C_qM+1}$, the onset of the candidate A4",
the window $c=C_qM+1$, and the paragraph "Fix $M\ge M_0$ and $n\ge n_1(M)$ …". Net lines for F1: +1.

## Untouched by decision

Step 2 of (II-b) except the end (Z8 above); the paragraphs "Constants." and "Where the hypotheses enter."; every `\emph{….}`
head, `\noindent(a)`–`(f)`, every `\item[…]` tag, every constant, every labelled display, all lemma and remark bodies.

## Where the −48 to −54 target was missed (for the manager)

Card target counts −34 to −40 for Z1–Z8 and −14 for X1, X2: I reached −26 plus −14. Differences: Z1 (card 8–10, got 7),
Z2 (3, got 1), Z4 (4, got 1), Z5 (2, got 1), Z6 (6–7, got 5), Z7 (3–4, got 3), Z8 (3–4, got 3 with the Step 2 sentence).
More saving would need rewording a step, which the card forbids. Candidates if the manager wants more: the Step 4 aside
in (I-b) ("on the event $\{n<N_0\}$ … does not affect $\OP$"), the "``In particular''" paragraph of (II-a), and the
Z4 proof by moving $\mathsf M_S$ into a pointer to `A0t:ridgefit`'s setting (one line).
