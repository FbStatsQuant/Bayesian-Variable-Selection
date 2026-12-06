Overall: The signed corollary and the reference size bound check out, but Lemma 6.2 must restrict its transfer parameter to $0<\eta<\gamma$.

| Item | Verdict | Reason and location |
|---|---|---|
| J7-1 | FIXED | The (FG) definition and its two closing sentences match signed §2.3 by script and precede Proposition 5.1. §5.1 identifies $m$, and §B and Remarks 5(b)–(c) point to the definition. |
| J7-2 | FIXED | Lemma 4.2 reconstructs the retained set and sufficient statistics from $H_n$, uses $p_{\rm ret}$ in both the weights and the cap, and maps a response-scale draw to slopes $\theta_j/\hat s_j$ and variance $v$ in both experiments. |
| J7-3 | FIXED | §2.2 requires (a)–(c) at every $n\ge n_{\rm I}$, including $c_w\log n\ge s$, $q\ge1$ and (b) at $(\log n)^2$. Lemma 2.1 and §3.1 may therefore use $t=\log n$ independently of the density-level interval. |
| J7-4 | NOT FIXED | Lemma 6.1 verifies L-SIZE-S after L-SCALE reduction, L-DES design control and the [P1] prior bound. Proposition 6.3 gives the correct levels and Remark 2(a) covers the full cap. Lemma 6.2 includes $\eta=0$ and $\eta<0$. |
| J7-5 | FIXED | §§0.4 and 3.2–3.4 derive (D11)/(U1), the anchored Rayleigh bound, (S5), (S6), equation (3.1) and (U2). The (U2) denominator comparison handles both signs of its numerator and gives the stated minimum. |
| N7-1 | FIXED | Lemma 3.1 derives $\|y_c\|^2\ge Q_{S_0}\ge N/2$ at the selection level, establishing $b>0$ and the proof domain used in §3.5. |
| N7-2 | FIXED | The §5.1 reflector maps every $\tau$ to $\|\tau\|e_1$, including zero and negative multiples of $e_1$. |
| N7-3 | FIXED | §5.4 derives the Hoeffding bounds, §5.7(2e) extends the smoothed density bound to Borel sets, and §§5.8 and 7 identify the weak-law and Chebyshev steps. |
| N7-4 | FIXED | §5.7 derives the $t_3$ lower bound from a single large observation and compares it with the exponential Gaussian bound on the same $H_n$ event. |
| N7-5 | FIXED | §10 item 1 gives $\mathcal E_3\subseteq\mathcal E^+_{\rm des}$, and §3.1 gives $\upsilon_n\to1$. |
| N7-6 | FIXED | The reading note appears under §A, outside the frozen text, and in §10 item 4. |
| N7-7 | FIXED | (D8) cites the general-target (H-pop) of L-HELL@1.0 and derives the in-sample identity from the projection equation. §§8 and 11 record that dependency. |
| N7-8 | FIXED | §§A and B distinguish proposal section numbers from proof section numbers. Script comparison confirms exact agreement for signed §3, all 16 ledger statement cells and Notes 3, 5 and 6. |
| N7-9 | FIXED | §0 explains the notation. Lemma PR uses $\mathsf A,\mathsf D$, §3 uses $\Theta$ for the tail level, and §7 uses $\mathsf{sg}$ for the fair sign. |
| N7-10 | FIXED | Proposition 4.3(ii) states the maximum PIP deficit on $J_n$ and derives it from (D7), including the empty-set case. |
| N7-11 | FIXED | §3.1 quantifies over $1\le s_0\le s$ before defining the onset and takes the maximum of the full product $(1+\iota_n(s_0))4\varkappa C_*(s_0)$. |
| Reading note | FIXED | At $\varkappa=1.24$ the unenlarged window gives $1.24C_*(5,2,26)\simeq240.4$. The note also identifies $193.9$ at $\varkappa=1$. |

CA2-1 [important] — J7-4, Lemma 6.2 (lines 1569–1578). The quantifier “for every fixed $\eta<\gamma$” admits $\eta=0$, where both $C_{\rm sz}/\eta$ and the reference level $M'/\eta$ are undefined. It also admits $\eta=-1$. Even under the Gaussian reference, that choice makes the size cutoff negative, so every model exceeds it. The posterior tail mass is then one, and the asserted failure probability at level $M'=1$ is one for $n>1$. Restrict this auxiliary lemma to $0<\eta<\gamma$. Then $M'/\eta\ge1$ is admissible in Lemma 6.1, $\gamma/\eta>1$ gives the required slack, and choosing $\eta=\gamma/2$ suffices for the existence claim in signed Remark 2.
