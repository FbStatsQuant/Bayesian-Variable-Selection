# U4 notes (base A6 l.296-351: Lemma 3 `A6:lem3`, Lemma 4 `A6:lem4`, subsection `A6:inv`)

Lines: 56 -> 55 (-1; target -3..-5, stopped short). LF line ends.
Stopped short on purpose: the text is already near minimal and its order mirrors the Lean (`gibbsKer_rev`, `uswapKer_rev`, `nswapKer_rev`, `indepKer_rev`, `stepKer_rev`, `Kphi_invariant`, `lem4a/b/c`). Every further cut would drop a ratio, the capped Gibbs case, or a step of (a)/(b).
Check: `grep -c '\label'` = 5 in base and in U4.tex. Lemma 3 and Lemma 4 environments (statements, items (a)-(c), `[nosep]`), the subsubsection head, the final `% ===` line: byte-identical. Diff against base touches proof lines only.

Changes (all wording, Z4):
- l.10: "summing over $S$ then gives" -> "summing over $S$ gives". 0 lines.
- l.13 (Gibbs): "the step connects only" -> "it connects only". 0 lines. The capped case ($S^+\notin\Omega$, $o_j=0$, stays) is verbatim.
- l.22-25 (neighbour swap): "The reverse move from $S'$ picks $l$ with probability $1/k$ and then $j$ in $N(l)\setminus S'$" -> "The reverse move picks $l$ (probability $1/k$), then $j$ in $N(l)\setminus S'$"; the two sentences "If $l\in N(j)$ then $j\in N(l)$ ... If $l\notin N(j)$ then ..." are joined: "The graph is symmetric, so $l\in N(j)$ iff $j\in N(l)$, and $j\notin S'$; hence $\kappa(S',S)=\ldots>0$ if $l\in N(j)$, and both are zero otherwise." Both directions of the symmetry stay explicit; the ratio formula is verbatim. 4 -> 3 source lines, -1. The 3 lines are 190-200 characters wide (the rest of the file is at most 156); the rendered text is not longer. At 150 columns the item takes 4 lines and the net saving is 0.
- l.43-46 ((a)): "which is a function of $\sigma$" -> ", a function of $\sigma$"; "the order of the next round" -> "the next order"; reflowed. 5 lines, unchanged count. The independence of $\sigma$ and $x_0$, the Markov-chain step, the averaging over $\sigma$ and the induction are all kept.
- l.49-50 ((b)): ". If" -> "; if" and ". So" -> ", so". 0 lines.
- Lemma 3 and Lemma 4 (c), the uniform-swap and independence items, the MH paragraph, the mixture sentence: unchanged.

A7 consumers: Lemma 3 and Lemma 4(a) ("for every round and every label") statements unchanged.
Unsure: nothing about steps.
