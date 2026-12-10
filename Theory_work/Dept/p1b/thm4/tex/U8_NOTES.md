# U8 notes (base A6 l.677–764 → `tex/U8.tex`)

Lines: **88 → 80 (−8)**. All Z4 wording; no step, event, constant or display dropped.

## Changes (base line → change, lines saved)
- l.677–679 (rule, `\subsubsection`, blank): unchanged. 0.
- l.680–682 (definition of $\mathcal A_N$, union bound) → "the largest island error, $\lvert W_r-1\rvert$ or $\lvert\widehat{\mathrm{PIP}}_{r,j}-\PIP_j\rvert$, of the run with $N$ particles; the pooled errors are at most $\mathcal A_N$"; "the union bound" → "a union bound"; "for every $s>0$ and every $N$" → "for all $s>0$ and $N$". Lemma 10, the count $2R(p+1)$ and "one-sided" kept. −1.
- l.683–686 `A6:e-tail`: byte-identical (both lock spans). 0.
- l.688–692 (a) → Lean head `\paragraph{(a)} \emph{Rate.}` verbatim. "Put $s=x/\sqrt N$ in …: the two bounds become" → "At $s=x/\sqrt N$ the bounds of … are"; "does not depend on $N$" → "is free of $N$"; the last sentence → "With $s=1/i$, $i=1,2,\dots$, and a countable intersection, $\mathcal A_N\to0$ almost surely." **Borel–Cantelli kept in full and findable** (same `\emph{Almost sure convergence.}` head, $F_N:=\{\mathcal A_N>s\}$ on the common probability space, summability "whatever the joint law of the runs", $\P(\bigcap_n\bigcup_{N\ge n}F_N)\le\sum_{N\ge n}\P(F_N)\to0$, "almost surely $\mathcal A_N\le s$ for all large $N$"). −1.
- l.694–695 (b) → "The argument of (a) gives:" → "By the argument of (a),". 0.
- l.697–698 (c) → Lean head verbatim; "By (a), almost surely" joined to the previous sentence by ", and by (a)". 0.
- l.700–701 (d) head → Lean head `\paragraph{(d) Central limit theorem.} Let $f_0:=1$ and $f_j:=h_j-\PIP_j$` verbatim; "for $j=1,\dots,p$, functions on $\mathfrak P$ with $\lVert f_k\rVert_\infty\le1$" → "($1\le j\le p$), so $\lVert f_k\rVert_\infty\le1$" (symbol note "functions on $\mathfrak P$" dropped: they are terminal functions, "horizon $T$" stays). −1.
- l.702–704 `A6:e-Sigma`: byte-identical. 0.
- l.705–706 → "As a sum of covariance matrices with factors $\zeta_t^2\ge0$, $\Sigma$ is symmetric and positive semidefinite; it depends on the data, the grid and $L$, not on $N$." Same claims. 0.
- l.708–711 Step 1 head and `A6:e-ms`: byte-identical. 0.
- l.712–714 → "Hence, in probability as $N\to\infty$, for …:" (was "Consequences as $N\to\infty$, …, both in probability:"); "applied to the function $g$ at horizon $t$" → "for $g$ at horizon $t$". Both limits ($z_t\to\zeta_t$, $z_t\Phi_t(g)\to\zeta_t\mu_t(g)$) with every intermediate equality, and $z_T\to c$, kept. −1.
- l.716–721 Step 2: head, display, $\kappa$, $v_t^N$, $v_t$ unchanged; "so" → "and since … converge in probability," (reflow only). 0.
- l.723–728 Step 3 → "Three elementary inequalities" → "Three elementary bounds" (all three kept, with the Taylor justification "(Taylor's remainder in integral form)"); "Let $Y$ be centred with …, and $w$ real. The first two give" → "If $Y$ is centred, $\lvert Y\rvert\le\kappa$, $\Var Y=\sigma^2\le\kappa^2$ and $w$ is real, the first two give"; "With the third inequality" → "With the third". The conditional iid representation with $w=\theta z_t/\sqrt N$, $Y_i$, Lemma 6(b), and $z_t\le1$ kept. −1.
- l.729–731 `A6:e-cf` (with $\varrho_N$): byte-identical. 0.
- l.733–738 Step 4: unchanged (one line break shifted). 0.
- l.740–741 Step 5 opening → one line (reflow only). −1.
- l.745–746 → "for every $a$" dropped after the limit of $\E e^{ia\cdot V_N}$ ($a$ is the arbitrary vector fixed at the start of Step 5); "The vector of the theorem is" → "The theorem's vector is". −1.
- l.747–752 → display unchanged, ending with "," and the next sentence starts "so $\lvert a\cdot\tilde V_N-\dots\rvert\le\dots$"; "applied to each $f_k$" → "for each $f_k$"; "hence $1/z_T\to1/c$ in probability" → "hence $1/z_T\to1/c$". −1.
- l.756–759 (incl. the second-moment sentence, **route untouched, wording only**): "tends to zero" → "vanishes"; "for every $a\in\mathbb R^{p+1}$" → "for every $a$"; "At a fixed $N$ the vector $\tilde V_N$" → "At fixed $N$, $\tilde V_N$". The finitely-many-values claim, the bound $T(M-1)+8p(T+1)M$ via Parts 2 and 3, and the call of `A6:lemGauss` are verbatim. 0 (still 4 lines).
- l.761–763 Pooled: text verbatim (reflowed). 0.

## Self-check
- `\label` count 5 = 5, same labels in the same order (`A6:part5`, `A6:e-tail`, `A6:e-Sigma`, `A6:e-ms`, `A6:e-cf`); all 4 labelled `equation` environments byte-identical (script comparison).
- Every `lean_cited.txt` / `lockspans.txt` string present in the base range is present verbatim (paragraph heads (a)–(d), Step 1–5 heads, `A6:e-Sigma`, the two `e-tail` lines, the `\Sigma_{kl}` line).
- `splice.py 757c3eab --check`: "U8.tex: base l.677-764 (88) -> 80".
- LF line ends; prose lines ≤ 178 characters, no line break inside `$…$`; the longest line (190) is the unchanged `A6:e-cf` display.
- Nothing beyond base l.764 touched; Step 5 still invokes `A6:lemGauss` as before (statement unchanged in A).
