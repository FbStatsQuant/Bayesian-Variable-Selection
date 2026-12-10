# Card A4 notes (Sonnet 5.5): `A5_cor3.tex`, base lines 794–884 (Remarks 5 and 7)

Counts for the range 794–end: base 91 lines → new 79 lines (file 884 → 872). Cuts alone: 91 → 77 (−14, target −14 to −17).
O5 adds +2 (own hunk, below). `lockcheck.sh`: LOCKCHECK PASS (STEPSTABLE PASS). No `\label`, environment body, `\paragraph`
title or `\emph{…}` head changed; statements of `A5:N4` and `A5:N5` are byte-identical (diff hunks start at base line 811).
`grep '\ref{A5:N5}'` finds no reference anywhere (the one at base l.882 went with the parenthesis). Braces balanced; 6 `\end{…}`
in the range, none added or removed.

## Cuts

| id | base lines | what went | why the remaining text still proves the step |
|---|---|---|---|
| Z14a | 811 | "(so $S\neq\emptyset$)" | $S\supseteq T\ne\emptyset$ is in the hypothesis of (i); the parenthesis only restated it |
| Z14b | 815–817 | the middle term $\Pi(\abs{\beta_j-\bC_j}>M/\sqrt n\mid v,S,\Dn)$ of the displayed chain; its content is now the clause "and $\norm{\beta_S-\bC_S}_2\ge\abs{\beta_j-\bC_j}$" next to the symmetric-interval fact | the chain is the same two inequalities: norm ≥ coordinate; symmetric-interval fact gives $2\bar\Phi(M/\{\sqrt{nv}\,\varsigma_n\})$. Named facts kept: variance of $\beta_j$ given $(v,S)$, Cauchy–Schwarz line, symmetric-interval fact, $v$-tail by Chebyshev |
| Z14c | 821–827 | line re-wrapping of (ii), no words dropped | all named facts of (ii) kept: $\chi^2_{n-1-\abs T}$ law and the bound $v/(ns_{\Cc})$. Net of Z14: −2 lines (card said about −3; no named fact could go) |
| Afterword N4 | 830–833 | "No impossibility is claimed in the statement, and none is proved here."; "On A8(a):"; the clause "$(x_S-m_S)u$ is integrable but need not be square-integrable" | kept: "a fixed multiplier cannot give convergence to $0$ when the target is not empty"; Step 3 of Section `A5:Ib` is the only use of A8(b); under A8(a) alone only $\hat c_{Su}\to0$ (Lemma `A5:SL`(b)) with no rate. −2 lines |
| Z15(d) | 863–870 | "$\alpha_\Cc=0$"; "(the only model containing the target is $\Cc$ itself)"; the display step "$=\ind{j=l}+\tfrac12\E[x_jx_lx_1x_2x_3]$"; "$\Xi_\Cc=I_3$" (now "$\Xi_\Cc=\sigC^2\Sigma$"); the words "A8(a) and A8(b) hold;" kept in shortened form | kept: $\E(y\mid x)$, $u$, $\sigC^2=1$, $\Sigma=I_3$, $\E(u^2\mid x)$, and the parity argument in one sentence ($x_jx_lx_1x_2x_3$ is $x_1x_2x_3$ for $j=l$, a single $x_r$ for $j\ne l$, each of mean $0$), which gives $\E[x_jx_l(1+\tfrac12x_1x_2x_3)]=\ind{j=l}$. Also kept: $\bC=(1,1,1)$, $\SzC=\Cc$, $m=0$ (needed for $\tilde x=x$), the parenthesis $\in\{\tfrac12,\tfrac32\}$ (square root well defined). Result: 6 lines, not the 5 of the card; any further cut would drop a step used in the line |
| Z15(e) | 871–876 | the printed example ($x_1$ Student with 3 d.f., $x_2$, $\varsigma$, $\E y^2=3$, $\Cov(x,y)=0$, $\bC=0$, $u=y$, $\sigC^2=3$, $\Sigma=\operatorname{diag}(3,1)$, $\E x_1^4=\infty$) | replaced by "Proposition `prop:B-A8b`(1), (2) with $\gamma=3$ is a law with A8(a) and without A8(b)". Check below. The first sentence of (e) is unchanged |
| Afterword N5 | 878–884 | the parenthesis on the central limit theorem (incl. `\ref{A5:N5}(b)`); the sentence "The remark's parenthesis on $\SzC=\emptyset$ …"; the quotation sentence reduced to one | the one sentence reads: "Location and rate, not coverage" states what is proved, (I-a) and (I-b), and nothing on credible sets. B2 245–246 prints the dropped $\SzC=\emptyset$ sentence |

## Added clause (the card's one named addition)

Z15(e), proof only: "the same argument on $S$ gives $\Xi_S$ finite if and only if $\E(x_j^2u^2)<\infty$ for $j\in S$", appended to the
first sentence of (e) (after "…by the Cauchy–Schwarz inequality;"). It follows from the same two-sided bound on $(x_j-m_j)^2$ and Cauchy–Schwarz
applied to the principal submatrix indexed by $S$. B2 remark 7 speaks of $j\in S$; the frozen statement of (e) is about $\Xi_\Cc$ (scout C6).

## O5 (addition, approved)

Own hunk, after the afterword of N4 (new base-free lines 830–831 of the file):
"If $T=\emptyset$, A8(a), A8(b) and Theorem `thm:mis`(iii) give $\Pin{\emptyset}\to1$ almost surely, and $\beta=0=\bC$ on the empty
model, so $\Pi\{\norm{\beta-\bC}_2>t\mid\Dn\}\le1-\Pin{\emptyset}\to0$ for every $t\ge0$. Unlike the corollary's proof, this uses part (iii)."
Source: `Theory_work/Dept/cor3/COR3.md` Part F, F-1 (l.1100–1104). Macros checked: `\Pin` (macros.tex l.69, $\Pi(\cdot\mid\Dn)$), `\Dn`, `\bC`
(main.tex l.76), `\norm`; label `thm:mis` is already cited in this file. No new `\emph{…}` head. (The remark says "the corollary's proof"
for the proof of Corollary 3 in A5; it uses part (iii) nowhere else.) Two lines, about 139–141 columns each.

## `prop:B-A8b` check

`B_assumptions.tex` l.401–416: "Fix $\gamma\in(2,4)$; $\Cc=\{1,2\}$; $x_1$ Student $t_\gamma$; $x_2\sim\Normal(0,1)$; $\xi$ a fair random sign; independent;
$y:=\xi\abs{x_1}$." (1): A8(a) holds, $\SzC=\emptyset$, $\epsC=y$; (2): the score of $x_1$ has infinite variance, so A8(b) fails.
This is the law printed in the replaced example ($\varsigma=\xi$), and $\gamma=3\in(2,4)$. **Matches; the example was replaced.**

## Other

* Net effect on references: the replaced example had no `\ref`; the new text adds `prop:B-A8b` (locked file, read-only dependency).
* My first edit pass converted the file to CRLF (Python on Windows); restored to LF before the final lockcheck (`git ls-files --eol`: i/lf w/lf).
* `tools/stepstable.py` shows as modified in `git status`; I did not touch it.
