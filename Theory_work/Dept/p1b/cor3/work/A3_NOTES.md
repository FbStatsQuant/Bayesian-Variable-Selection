# Card A3 notes (Opus 5.5): `A5_cor3.tex`, Remark 4 and Proposition SH (Z13)

Range: from `\paragraph{Remark 4 (the rate of (II-a) cannot be improved for this posterior).}` up to, not including,
`\paragraph{Remark 5 …}`. Both boundaries were confirmed by grep before editing: HEAD l.715 and l.795, the same in the
working file after card A4 (lines 1–794 were unedited).

## Counts

| part | base (HEAD) lines | count | new lines | count |
|---|---|---:|---|---:|
| whole range (head to the blank before Remark 5) | 715–794 | 80 | 715–784 | 70 |
| statement `A5:SH` (untouched) | 717–728 | 12 | 717–728 | 12 |
| comment | 730–737 | 8 | 730–736 | 7 |
| proof (`\begin{proof}`…`\end{proof}`) | 739–793 | 55 | 738–783 | 46 |

Net −10 (target −10 to −12). The proof is at 46, one line above the card's 45; the comment gives the other line. File 872 → 862.

Checks: `bash Theory_work/Dept/p1b/cor3/tools/lockcheck.sh` → `STEPSTABLE PASS`, `LOCKCHECK PASS (base 8701b9401f…)`.
In the new range, braces 78/78, `\[`/`\]` 2/2, `$` even (214), environments nested and closed (proposition, itemize ×2,
proof, equation). No CR bytes, no non-ASCII bytes (`file`: "LaTeX document, ASCII text"). `git diff -U0` hunks all lie in
base 731–792. No `\label`, no environment body, no labelled display (`A5:fitted` byte-identical), no `\paragraph` title
changed. The eight heads stay, in order: `Notation.`, `Facts.`, `Step 1 (the fitted part).`,
`Step 2 (the odds against the empty model).`, `Prior.`, `Determinant.`, `Fit.`, `Conclusion.`; no new `\emph{…}`. New
symbol: only $P$ (a generic orthogonal projection), which the card allows.

## Cuts

| id | base lines | what went | why the remaining text still proves the step |
|---|---|---|---|
| Z13-c | 736–737 | Final sentence of the comment, "This is a statement about this posterior on this class; no minimax bound for other procedures is claimed." Comment reflowed 8 → 7 | A disclaimer, not a claim; printed at B2 remark 4 (last sentence, B2 230–231) and `B_assumptions` 349–350. Kept: (i) the diverging-multiplier sentence with its parenthesis; (ii) "the first bullet holds for every $c<1$ … the constant $C$ of (II-a) cannot be below $1$" with its whole parenthesis, word for word |
| Z13-1 | 743–744 | "The argument compares each model containing $1$ with the empty model; it treats $\{1\}$ and $\{1,2\}$ at once." → "…, which we now prove." | Road map only. Step 2 (head: "the odds against the empty model") does the comparison for every $S\ni1$, and the Conclusion sums over both models |
| Z13-2 | 747–748 | In Notation, "with $\varpi(S)\propto1/\binom3{\abs S}$, that is, weights $1,\tfrac13,\tfrac13$ for sizes $0,1,2$"; the formula $\varpi(S)\propto1/\binom3{\abs S}$ moves into the Prior bullet (new 766) | Prior now reads "$\varpi(S)\propto1/\binom3{\abs S}$, so $\varpi(S)/\varpi(\emptyset)=\tfrac13$ for $k'\in\{1,2\}$": $\binom30=1$, $\binom31=\binom32=3$, ratio $\tfrac13$. The weight list repeated that ratio |
| Z13-3 | 751–753, 755–761 | The expansion is now stated once in Facts, for an orthogonal projection $P$ with $Pa_1=a_1$ and $P\AfiveCen=P$ (card's allowed move). Gone: the separate inline expansion of $\norm{Y_c}^2$ with "because $\beta_n^2\norm{a_1}^2=\OP(\ell_n)$"; the Step 1 display of $\norm{P_SY_c}^2$; the repetition "$P_SY_c=\beta_na_1+P_S\varepsilon$" and "the cross term is $\OP(\sqrt{\ell_n})$" in Step 1 | Facts (new 748–751): $PY_c=\beta_na_1+P\varepsilon$ (as $Y_c=\beta_na_1+\AfiveCen\varepsilon$ and $P\AfiveCen=P$, $Pa_1=a_1$); the cross term $2\beta_na_1^\top P\varepsilon=2\beta_n\norm{a_1}h_1^\top\varepsilon$ since $P$ is symmetric with $Pa_1=a_1$; $\beta_n^2\norm{a_1}^2/\ell_n\to C_\beta^2$; cross term $\OP(\sqrt{\ell_n})$. With $P=\AfiveCen$: $\OP(\ell_n)+\OP(\sqrt{\ell_n})+n(1+o_P(1))=n(1+o_P(1))$ by $\norm{\AfiveCen\varepsilon}^2/n\to1$. Step 1 (new 753–754): $a_1\in\operatorname{span}X_S$ and $P_S\AfiveCen=P_S$ put $P=P_S$ in the expansion; last term $\chi^2_{k'}=\OP(1)$ (Facts); dividing by $\ell_n\to\infty$ gives `A5:fitted` |
| Z13-4 | 773 | "for $k'=1$ and for $k'=2$" → "for $k'\in\{1,2\}$" | same content |
| Z13-5 | 774–777 | Determinant reworded, same line count: "(definition of $\Afivedet_S$ and the spectral theorem). They are …, all at least … with probability tending to one; then …" → "over the eigenvalues $\lambda_l$ of $G_S$ (definition of $\Afivedet_S$; spectral theorem), which are …. With probability tending to one all are at least $(n-1)/2\ge1$; then …" | Every fact kept: the product formula, eigenvalues $n-1$ and $(n-1)(1\pm r_{12})$, the floor $(n-1)/2\ge1$ w.p.→1 (from $r_{12}\to0$ in Facts), factor $\ge(n+1)\lambda_l/(\lambda_l+1)\ge(n+1)/2$ (as $\lambda_l\ge1$), the bound $-\tfrac{k'}2\log\tfrac{n+1}2$. Shorter sentences |
| Z13-6 | 778–782 | Fit: "$(2b_0+Q_\emptyset)/(2b_0+Q_S)\le1/(1-t_S)$" → "the ratio in the last term is at most $1/(1-t_S)$"; "For $u'\in[0,\tfrac12]$, $-\log(1-u')\le u'+u'^2$. So … $\nu\log\{(2b_0+Q_\emptyset)/(2b_0+Q_S)\}\le$" → "As $-\log(1-u')\le u'+u'^2$ on $[0,\tfrac12]$, … the last term is at most"; "where, by~\eqref{A5:fitted}," → "Here … by~\eqref{A5:fitted} and Facts". 5 → 4 lines | Lemma `A5:Q` (lower bound) and $Q_\emptyset=n-1$ (Step 2 display) give the ratio bound ($b_0\ge0$); $t_S\to0$ (Step 1) puts $t_S\le\tfrac12$ w.p.→1, so the log inequality applies. "and Facts" names the source of $\norm{Y_c}^2=n(1+o_P(1))$, used in $\nu t_S$ (it was used silently before) |
| Z13-7 | 784–789 | `\quad\text{in probability,}` moved out of the final display into the next line: "in probability, because $C_\beta^2/2<1\le k'$." 6 → 5 lines | The display and its conclusion are unchanged in content; recomputed below |
| Z13-8 | 791–792 | Conclusion: "$\le\pi(\{1\})/\pi(\emptyset)+\pi(\{1,2\})/\pi(\emptyset)$" → "$\le\sum_{S\ni1}\pi(S)/\pi(\emptyset)$". 2 → 1 line | Same bound ($\pi(\emptyset)\le1$), and each of the two ratios $\to0$ by the final display |

## Extra acceptance: what proves each sentence

New line numbers (file after this card).

`prop:B-Cbeta` (`B_assumptions` 334–342):

| sentence | proved at |
|---|---|
| "Fix $C_\beta\in(0,\sqrt2)$. For $n\ge4$ let $\Cc=\{1,2\}$ …, $x\sim\Normal_2(0,I_2)$, $y=\beta_nx_1+\varepsilon$ …, $\beta_n=C_\beta\sqrt{\log(2\sqrt n)/n}$." | the setting of the statement, 718–720 ($\ell_n=\log(2\sqrt n)$) |
| "The hypotheses of Theorem `thm:select`(b), and of Corollary `cor:many`(ii)(b), other than the size of $C_\beta$ hold, with $s=A=L=1$, $c_\psi=1$, $\bar\kappa=1$ (for $n$ large) and $\varphi=1$, and $\varphi\,\bbmin=C_\beta\sqrt{\log(p\sqrt n)/n}$ exactly." | 739–740 check A9$'$, A4 ($L=1$), A5 ($c_\psi=1$), A6 ($\beta_n^2\le1$), A10 ($s=1$); the comment 734–736 covers A3, A4, A5, A6 for every admissible constant. $\varphi\,\bbmin=\beta_n=C_\beta\sqrt{\log(2\sqrt n)/n}$ with $p=2$, $\varphi=1$ is the setting (719). **Not checked in this range (pre-existing, unchanged by this card):** the restricted-eigenvalue hypothesis A7$'$ with $\varphi=1$ that Theorem `thm:select`(b) adds. It holds (population correlation $I_2$), but SH's proof checks only the hypotheses of (II-a). Flag for the gating read / card B; not fixed here (no new claim allowed) |
| "Yet $\Pin{1\in S}=\Pin{\{1\}}+\Pin{\{1,2\}}\to0$ in probability;" | Step 1 (753–758), Step 2 (760–780), Conclusion (782) |
| "in particular the posterior probability of the true model $\{1\}$ tends to zero in probability." | Conclusion 782: $\pi(\{1\})$ is one summand of $\Pi(1\in S\mid\Dn)$ |

`B_assumptions` 349–350 ("also shows that the rate … of (II-a) cannot be improved for this posterior without a signal
condition"): second bullet of the statement (726), proved at 741–742; said in words at 730–731. Its disclaimer
("statement about this posterior on this class; no minimax bound") is the sentence cut in Z13-c.

B2 remark 4 (`app:rem-cor3`, item 4, B2 224–231):

| sentence | proved at |
|---|---|
| "The rate in (II-a) cannot be improved for this posterior without a signal condition." | 730–731 (comment), from the second bullet (726) proved at 741–742 |
| "In the two-predictor example … ($C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$), on every model that omits the active candidate $\norm{\beta-\bC}_{\rm pr}$ is at least that effect, and the posterior probability of the models that contain the active candidate tends to $0$ in probability." | setting 718–720; "at least that effect": 741 ($\delta=(-\beta_n,\beta_2)$, $\norm\delta_{\rm pr}^2\ge\beta_n^2$); "tends to $0$": 744–782, Conclusion 782 |
| "So $\Pi\{\norm{\beta-\bC}_{\rm pr}>c\,\sigC\sqrt{\log n/n}\mid\DnC\}\to1$ … for every $c<C_\beta/\sqrt2$, and for classes with $s_{\Cc}\ge1$ the constant $C$ of (II-a) cannot be below $1$." | first bullet 724–725, proved at 741–742 ($\beta_n\ge C_\beta\sqrt{\log n/(2n)}>c\sqrt{\log n/n}$, $\sigC=1$); the constant $C$: comment 732–736 with its parenthesis (kept whole) |
| "This concerns this posterior; no minimax bound over procedures is claimed." | a disclaimer, nothing to prove; its A5 copy was cut (Z13-c) |

## Recomputation of the final display of SH

For $S\ni1$, $k'=\abs S\in\{1,2\}$, with probability tending to one, adding the three bullets of Step 2:

- Prior: $\log\tfrac13=-\log3$ (as $\binom30=1$, $\binom31=\binom32=3$).
- Determinant: each eigenvalue $\lambda_l\ge(n-1)/2\ge1$ for $n\ge4$ once $\abs{r_{12}}\le\tfrac12$; then
  $\{(n+1)\lambda_l+1\}/(\lambda_l+1)\ge(n+1)\lambda_l/(\lambda_l+1)\ge(n+1)/2$ since $\lambda/(\lambda+1)\ge\tfrac12$ iff
  $\lambda\ge1$. So $-\tfrac12\log\Afivedet_S\le-\tfrac{k'}2\log\tfrac{n+1}2=-\tfrac{k'}2\log n+\tfrac{k'}2\log\tfrac{2n}{n+1}
  \le-\tfrac{k'}2\log n+\tfrac{k'}2\log2$.
- Fit: $f(u)=u+u^2+\log(1-u)$ has $f(0)=0$ and $f'(u)=u(1-2u)/(1-u)\ge0$ on $[0,\tfrac12]$, so
  $-\log(1-u)\le u+u^2$ there. $\nu=(n+2a_0)/2$ (read off $\nu t_S=\norm{P_SY_c}^2(n+2a_0)/(2\norm{Y_c}^2)$ and
  $t_S=\norm{P_SY_c}^2/\norm{Y_c}^2$). With `A5:fitted` and $\norm{Y_c}^2=n(1+o_P(1))$:
  $\nu t_S=\tfrac{n}{2}(1+O(1/n))\cdot C_\beta^2\ell_n(1+o_P(1))/\{n(1+o_P(1))\}=\tfrac12C_\beta^2\ell_n(1+o_P(1))$;
  $\nu t_S^2=O(n)\,\OP(\ell_n^2/n^2)=\OP(\ell_n^2/n)\to0$.

With $\ell_n=\log2+\tfrac12\log n$: $\tfrac12C_\beta^2\ell_n=\tfrac{C_\beta^2}4\log n+\tfrac{C_\beta^2}2\log2$, and
$\tfrac12C_\beta^2\ell_n\,o_P(1)=o_P(\log n)$. Summing,
$$\log\frac{\pi(S)}{\pi(\emptyset)}\le-\log3-\frac{k'}2\log n+\frac{k'}2\log2+\frac{C_\beta^2}4\log n+\frac{C_\beta^2}2\log2
+o_P(\log n)=-\tfrac12\log n\Big(k'-\frac{C_\beta^2}2\Big)+o_P(\log n),$$
the constants being $o(\log n)$. Since $C_\beta<\sqrt2$, $C_\beta^2/2<1\le k'$, so the coefficient
$-\tfrac12(k'-C_\beta^2/2)$ is negative (at most $-\tfrac12(1-C_\beta^2/2)<0$) and the right side $\to-\infty$ in
probability. This matches the printed display (new 778) and its conclusion (780). Also checked: the step
$\norm\delta_{\rm pr}^2\ge\beta_n^2=C_\beta^2\ell_n/n\ge C_\beta^2\log n/(2n)$ uses $\ell_n\ge\tfrac12\log n$; it gives the
first bullet for $c<C_\beta/\sqrt2$ and the second because $h_n<C_\beta\sqrt{\log n/(2n)}$ eventually.

## Issues

1. Pre-existing gap (not introduced here): SH's proof checks the hypotheses of Cor 3 (II-a), not the A7$'$ ($\varphi=1$)
   hypothesis of Theorem `thm:select`(b) that `prop:B-Cbeta` asserts and cites SH for. True for this design; a
   one-clause check would be an addition, which this card may not make. For the gating read or card B.
2. Proof at 46 lines, not 45; range target (−10) met through the comment.
