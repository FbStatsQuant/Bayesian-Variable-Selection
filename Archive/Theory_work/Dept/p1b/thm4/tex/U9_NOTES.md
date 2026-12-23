# U9-F1 notes (base A6 l.765–862 → `tex/U9.tex`, commit A-F1)

**Line count: 98 → 34 (−64).** Target was −85..−92. That target cannot be reached under the F1 MUST-STAY list: the
paragraph, Lemma `A6:lemG` with (G1), (G3) and their proofs, the byte-identical `A6:lemGauss` statement and the
separator take about 28 lines by themselves. FABLE_THM4's −92..−97 assumed `A6:lemG` is deleted entirely. The only further
saving would be removing the 4 blank lines between environments, which goes against the paper's layout.

## Changes (base line → what changed, lines saved)
- l.765–771 (paragraph): kept $\Rightarrow$, $\phi_d$, $G$, $\mathcal N_d(0,\Gamma)$ as the law of $\Gamma^{1/2}G$ with $\E F(Y)=\int F(\Gamma^{1/2}g)\phi_d$, and "This definition covers a singular $\Gamma$." Dropped the moments of $\phi_d$ (used only by the (G3) trace clause and Step D), the Lebesgue-measure convention, and the $\Gamma$-vs-$\Gamma_s$ symbol note (Z2, l.771). 7 → 5, −2.
- l.773–787 (`A6:lemG` statement, F1 exception): dropped "and $\sigma>0$", (G2), (G4), and the trace and Lipschitz clauses of (G3). Those clauses were used only in Steps B, D and E (grep of the whole A6: no other use of `\operatorname{tr}`, $u_\sigma$, (G2), (G4)). The (G1) line and the locked (G3) prefix are byte-identical; " for every $t\in\mathbb R^d$." closes the (G3) line. Item letters kept as (G1), (G3), with no renumbering. 15 → 7, −8.
- l.789–813 (proof of `A6:lemG`): kept (G1) (Durrett Example 3.3.5) and the (G3) first-identity proof (Fubini and (G1)). Deleted the proofs of (G2), (G4) and the other (G3) clauses. The Fubini citation `\citep[Theorem~1.7.2]{Durrett2019}`, first given in the deleted (G2) proof, moves to the (G3) proof. The (G1) and (G3) parts now form one paragraph. 25 → 6, −19.
- l.815–819 (`A6:lemGauss` statement): byte-identical, hypotheses included. 0.
- l.821–860 (proof, Steps A–E): replaced by Lévy's continuity theorem. The definition of $\mathcal N_d(0,\Gamma)$ (applied to cos and sin) and (G3) give $\E e^{it\cdot Y}=\chi(t)$, so the limit is the ch.f. of the law of $Y$. Then `\citep[Theorem~3.10.5, p.~200]{Durrett2019}` gives $Y_N\Rightarrow Y$, and Durrett's $\Rightarrow$ (p.196: bounded continuous $f$) matches ours. Continuity at 0 is not stated because the cited main form takes the limit as a given ch.f. (CITE_VERIFY_P1B.md C1, point 3). 40 → 5, −35.
- l.861–862 (blank and `% ===` separator): unchanged.

## Citation
CITE_VERIFY_P1B.md item C1 is **VERIFIED**. I used its "Main" string verbatim: `\citep[Theorem~3.10.5, p.~200]{Durrett2019}`.
The other Durrett cites in A6 carry no page numbers. If the manager wants them consistent, the verifier says `\citep[Theorem~3.10.5]{Durrett2019}` is enough.
There is no CITEPENDING.

## Checks
- `A6:lemGauss` statement diff vs base: identical. `\label` count 2 = 2, lemma environments 2 = 2, same order.
- I spliced U9 alone into the base, in scratch, and ran stepstable's env/label/display logic. The environment sequence is unchanged, the only changed body is `A6:lemG` (in stepstable_exceptions.txt), no label was lost, and no labelled display changed. Every lean_cited.txt and lockspans.txt string is present.
- LF line ends.

## Cites outside the range (reported, not fixed)
- Nothing outside l.765–862 cites `A6:lemG`, (G1)–(G4), Steps A–E, $u_\sigma$ or $\operatorname{tr}\Gamma$.
- `A6:lemGauss` is cited at l.17, 759 and 763. The statement is unchanged, so these cites stay valid.
- **l.14–17 (intro) is now inaccurate.** It says Durrett is used only for Theorems 1.7.1 and 1.7.2 and Example 3.3.5, and that the Gaussian limit criterion is "proved here (Lemmas~\ref{A6:lemHoeff} and~\ref{A6:lemGauss})". After F1, Durrett Theorem 3.10.5 is also used and `A6:lemGauss` is proved by citation. The FABLE F1 row already lists l.16–17.
- l.757–758 (second-moment bound in Step 5) is still needed while the `A6:lemGauss` hypotheses stay. Dropping it belongs to commit B, with the hypotheses.
