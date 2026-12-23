# U2 notes (base A6 l.147-194 -> tex/U2.tex)

Line count: **48 -> 45 (-3)**. Target was -2..-4.

| Base line | Change | Saved |
|---|---|---|
| 154-165 (proof of Lemma P) | wording only: "Valid data (D) make the standardisation and these formulas well defined" -> parenthesis "(the formulas are well defined by (D))"; "$\Omega$ is a set of subsets of $[p]$" folded into "$\Omega\subseteq2^{[p]}$ is finite, so $M_n<\infty$" (the finiteness step is kept); "because $\pi_0>0$ on a finite set" -> "because ..." merged; the two `;`-joined sentences made one; lines reflowed | 0 (absorbed by l.167-171) |
| 167-168 | derivation of $Z$ and $M_n$ made complete, because U1 removed the recalled formulas: $\gamma_0e^d=\varpi r$ and $\varpi m=m(\emptyset)\varpi r$ give $\pi=m(\emptyset)\gamma_0e^d/Z$ ($q_1=\pi$) and $Z=m(\emptyset)\sum_\Omega\gamma_0e^d=m(\emptyset)\bar Z_0\pi_0(e^d)$; dividing by $\pi_0=\gamma_0/\bar Z_0$ and using $M_n=\max_\Omega\pi/\pi_0$ gives `A6:e-pos`. Added the explicit division step and the definition of $M_n$ as max ratio | +1 |
| 169-171 | `A6:e-pos` display byte-identical | 0 |
| 177-181 (Lemma 0 proof) | the unlabelled display of $D_0$ made inline (same formula, same order) and the paragraph reflowed; "of every value $s_b$ that the sampler reaches" reflowed, wording unchanged | 3 |
| 183-191 | reachable-denominator argument, probability display, telescoping/cancellation, $F_0(s_0)=\mathbf 1\{s_0=0\}$ and unique-outcome steps unchanged in order and content; "For it the right side is" -> "for it the probability is" | 0 |

Checks (base = `git show 757c3eab:...A6_thm4.tex | sed -n 147,194p`):
- `\label` list identical and in order (`A6:pos`, `A6:lemP`, `A6:e-pos`, `A6:pf-lem0`); count 4 = 4.
- `lemma` environment and `equation` environment bodies identical after whitespace normalisation.
- no string of `tools/lean_cited.txt` / `tools/lockspans.txt` (single-line entries) that occurs in the base range is lost; no multi-line lock span lies in this range.
- LF line ends, ASCII only. Range starts at `\subsubsection{Positive weights}` and ends at the closing `% ====` comment line, as in the base.

Unsure / for the manager: none on steps. The lines saved depend on the new derivation sentence staying; the displayed $D_0$ is now inline (not labelled, not Lean-cited).
