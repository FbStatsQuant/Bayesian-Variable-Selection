# Fable-1 — R1 fix T7 (R1-NEON-3): joint measurability in the B.10 assembly

Target: `tex/05h_cited_proofs.tex` l.726–728 (paragraph "The posterior event" of "Assembly: unit noise").
Action: replace OLD by NEW. Nothing else changes; no new label, symbol, package or citation.

## OLD (l.726–728, occurs exactly once in the file)

```latex
On $\mathcal E^{\rm if}_t$ the hypotheses of Lemma~\ref{lem:B-aux-core} hold for this design. Applying the lemma
conditionally on the design and integrating over $\mathcal E^{\rm if}_t$,
$\P^*\{\mathcal E^{\rm if}_t\cap(\mathcal E^{\rm post}_t)^c\}\le2e^{-t/2}$.
```

## NEW

```latex
On $\mathcal E^{\rm if}_t$ the hypotheses of Lemma~\ref{lem:B-aux-core} hold for this design. To condition on the
design we need joint measurability; we check it on each of the finitely many Borel sets of raw designs whose
non-constant columns are exactly those of a given set $R$ of at least two column indices. On such a set, $X$,
$\vartheta^*$ and $\mu$ are continuous functions of $\Xr$, while $\supp\vartheta^*=R\cap\supp\bstar$ and $m_n(t)$ do not
vary; so (E; $\mathsf B$), (C; $\mathsf B'$) and (ND; $c_D,m_n(t)$) are finitely many closed conditions on $\Xr$, each
$\mathsf D_S$ being continuous in $X$, and $\mathcal E^{\rm if}_t$ is a Borel event of the design. On the same set and off the
closed set $\{\yr\text{ is constant}\}$, the model probabilities of Lemma~\ref{lem:B-score}(a) are continuous in
$(\Xr,\varepsilon)$, and by Lemma~\ref{lem:B-score}(h) a draw given $S$ can be written as
$X_S\vartheta_S=\mathsf M_SP^\perp_{\one}\yr+\sigma\mathsf M_S^{1/2}e'$ and
$\sigma^2=(b_0s_y^2+s_y^2\SSq_S/2)/\mathsf G$, where $(e',\mathsf G)$ has a fixed law and the coefficients are continuous
in $(\Xr,\varepsilon)$; hence, by Tonelli's theorem, $\Pi(\mathcal U_t\mid\Dn)$ is a Borel function of $(\Xr,\varepsilon)$
there, and $\mathcal E^{\rm post}_t$ is an event. Since $\varepsilon$ is independent of $\Xr$, Fubini's theorem and
Lemma~\ref{lem:B-aux-core}, applied for each fixed design in $\mathcal E^{\rm if}_t$, give
$\P^*\{\mathcal E^{\rm if}_t\cap(\mathcal E^{\rm post}_t)^c\}\le2e^{-t/2}$.
```

The fix adds three sentences and rewords the last one.

## Why the text says "Borel", not "continuous", for the posterior mass

The reviewer's sketch says the posterior kernel is continuous in `(X^r, eps)`. That is true for the model weights and
for the parameters of the conditional laws, but the mass of `U_t` itself need not be continuous in the design: the rank
of `M_S` can drop as the design varies (for `S` empty the conditional mass is the indicator of `||mu||^2 > C_X t`).
So the NEW text writes a draw as a continuous function of `(X^r, eps)` and of auxiliary variables `(e', G)` with a fixed
law (`e' ~ N_n(0, I_n)`, `G ~ Gamma(a_0 + n/2, 1)`, independent). The indicator of `U_t` is then jointly Borel, and
Tonelli gives a Borel function of `(X^r, eps)`. The sentence in `lem:B-aux-core` (l.437, continuity in `e` for a fixed
design) stays correct and is not touched.

## Verified

- OLD matches `tex/05h_cited_proofs.tex` exactly once, starting at l.726.
- Each claim in NEW was checked against the closed forms: `X = P_1^perp X^r_R D_R^{-1}` with `d_j > 0` on `R`;
  `supp(theta*) = R ∩ supp(beta*)`, so `m_n(t)` is a function of `(n, |R|, |supp theta*|)` only; (ND) is a finite list
  of inequalities between the continuous `D_S`; Lemma B.2(h) gives `X_S theta_S | sigma^2 ~ N(M_S P_1^perp y^r, sigma^2 M_S)`
  and `sigma^2 | S ~ IG(a_0 + n/2, b_0 s_y^2 + s_y^2 SS_S / 2)`, with a positive scale off `{y^r constant}`; the
  positive semidefinite square root is continuous.
- Compile check: NEW applied to a copy of `tex/05h_cited_proofs.tex` in `ROOT/.rc_tmp/fable1/build/`; `pdflatex`
  twice, no errors, no undefined references, no overfull lines.
