# TR2 notes: transliteration of `T1_design.tex` and `T1_scale_hell.tex` to the working proofs' notation

Agent TR2, Team T1, 2026-12-08, about 23:36 CST. This is a pure change of symbols. No mathematics changed, nothing was
reordered or cut, and no wording changed. Line counts are unchanged: 328 lines in design and 138 in scale/Hellinger.

## Sources used, and how to re-apply

| source | size (bytes) | mtime (CST) | sha1 |
|---|---|---|---|
| `tex/T1_design.tex` | 25419 | 2026-12-08 23:02:51 | `4fb789c8…` |
| `tex/T1_scale_hell.tex` | 11499 | 2026-12-08 22:54:18 | `f5171ce5…` |
| `SYMBOLS_FINAL.md` (binding) | 13581 | 2026-12-08 23:28:39 | — |

At the end, both sources were re-checked: same size, same mtime, same sha1. If a checker changes a source, re-apply
from `Theory_work/Dept/short/t1`:
`python tex_wp/tr2_apply.py tex tex_wp`, then `python tex_wp/tr2_diffcheck.py tex/<f>.tex tex_wp/<f>.tex` and
`measure.py`. Every rule is an anchored regex. If a source edit touches a hand-rule context, that rule's count drops
(see the counts below), so the change is easy to spot.

Timeline: `SYMBOLS_FINAL.md` appeared at 23:28, about 11 minutes after I started. My draft mapping (built from
`A1_thm1.tex` l.21–46, `A2_thm2.tex` Part B, `THM1.md` C.0 and W5's `SYMBOLS.md`) agreed with it on every symbol both
covered. The dictionary added two changes my draft did not have: **C11** ($\mathsf D_S\to D_S$) and **C10** ($\Dn\to D_n$,
which reaches this unit only through the `\Pin` macro). Both are applied.

## T1_design.tex: symbol changes (30 lines changed)

| dict | change | count |
|---|---|---|
| C7 | `d_j` → `\hat s_j` (column s.d.) | 14 |
| C1 | `P^\perp_{\one}` → `C` (centring matrix) | 14 |
| C8 | `\DX` → `D_x` | 9 |
| C2 | `\vartheta^*` → `\theta^*` (coded truth; includes `\vartheta^*_j`) | 4 |
| C11 | `\mathsf D_{…}` → `D_{…}` (`D_S`, `D_{S\cup J}`, `D_{T_l}`, `D_{T_{l-1}}`, `D_{\Sz}`, `D_{\Sz\cup J}`) | 10 |

There are no θ/ϑ draw symbols, no $v$ or $\sigma^2$ draw variance, no `\Dn`, no `\P^*` and no standardised-response $y$ in
this unit. The bare $C$ is the centring matrix only: every constant keeps its subscript ($C_q$). The item names
"(C; $M_C$)" are text, so they are unchanged.

## T1_scale_hell.tex: symbol changes (47 lines changed)

The θ/ϑ/v/σ²/τ² swap (dictionary §3) was done at the same time for all symbols, through placeholders, never one after another.

| dict | change | count |
|---|---|---|
| C5 | standardised coefficients `\theta_S` → `\vartheta_S` (proof (a): l.37, l.39 ×2) | 3 |
| C6 | standardised variance `v` → `\tau^2` (same three places) | 3 |
| C3 | response-scale coefficients `\vartheta` → `\theta` (incl. `\beta(\cdot)`, `\hat\alpha(\cdot;\cdot)`, `f_{S,\cdot,\cdot}`, `\vartheta_j`, `\vartheta\in\R^S`, `X_S\vartheta`) | 49 |
| C2 | coded truth `\vartheta^*` → `\theta^*` (remark after the scale lemma; included in the 49) | 1 |
| C4 | response-scale draw variance `\sigma^2` → `v` (by hand, 18 context rules; list below) | 29 |
| C9 | standardised response `$y$` → `$\tilde y$` ("the same standardised vector", proof (a)) | 1 |
| C7 | `d_j` → `\hat s_j` | 6 |
| C1 | `P^\perp_{\one}` → `C` | 10 |
| C10 | `\Pin{\cdot}` → `\Pi(\cdot\mid D_n)` (lemma item (f); the macro expands to `\Dn`=$\mathcal D_n$, so it has to be expanded to give $D_n$, the form `T1_thm1.tex` uses) | 1 |

Where $\sigma^2\to v$ was applied (C4 rule: the variance of a response-scale draw):
- the map $\mathsf T$;
- the draws $(S,\vartheta,\sigma^2)$ (5 places), the subscripts $f_{S,\vartheta,\sigma^2}$ and $f^{\yr}_{\mathsf T(S,\vartheta,\sigma^2)}$ (8), and the posterior of $(S,\vartheta_S,\sigma^2)$;
- the fitted density $\phi\{\cdot,\sigma^2\}$, and "for every draw with $\sigma^2>0$";
- the law of the draw given $x$: $\Normal\{\dots,\sigma_\circ^2\sigma^2\}$ and $\Normal(\tilde a+x^\top\tilde b,\sigma^2)$, which are the draw's conditional law;
- the map $(S,\vartheta,\sigma^2)\mapsto(S,\beta(\vartheta),\sigma^2)$ in (f), which becomes $(S,\theta,v)\mapsto(S,\beta(\theta),v)$ (in the working notation $\sigma^2=v$ by definition);
- in the Hellinger lemma: "every $\sigma^2>0$", $(\sigma^2/\sigma_\dagger^2-1)^2$, $(m_1,w_1)$, $\mathsf a_\sigma$, $4(\sigma^2+\sigma_\dagger^2)$ (×2), $\mathsf q$.

$\sigma^2$ is **kept** in 7 places: the six $\tilde\sigma^2$ (truth of the transformed problem) and the original-units
posterior of $(S,\beta,\sigma^2)$ in item (f). $\sigs$, $\sigma_\circ$, $\sigma_\dagger$ and $\tilde\sigma$ are untouched.
The count check is consistent: there were 36 occurrences of `sigma^2` before, 29 were mapped to $v$, and 7 remain. `\vartheta`
went from 49 occurrences to 3 (the standardised ones). Plain $v$ went from 3 (standardised) to 29 (response scale).

## Diff check (`tr2_diffcheck.py`)

The check strips the mapped symbols from the old and the new line, maps every spelling of one dictionary symbol to the
same token, and compares what is left:

```
T1_design.tex      lines: old 328, new 328   changed lines: 30; lines differing beyond mapped symbols: 0
T1_scale_hell.tex  lines: old 138, new 138   changed lines: 47; lines differing beyond mapped symbols: 0
```

## Compilation (`measure.py`)

```
tex_wp/T1_design.tex      pages: 6   errors: 0 | undefined references: 3   (source: 6 pages, 0 errors, 3)
tex_wp/T1_scale_hell.tex  pages: 3   errors: 0 | undefined references: 6   (source: 3 pages, 0 errors, 6)
both together             pages: 8   errors: 0 | undefined references: 8
```

The undefined references are the same as in the sources. They are cross-unit labels such as `lem:B-score`,
`rem:th-thresholds` and `eq:th-dens`.

## Wording edits forced by the change

None. The `\Pin` expansion (C10) changes markup but not wording. The one-line header comment of each file still names
its source notes and is not printed, so it is unchanged.

## Not in the dictionary, kept

- `\Corr(x_T)`, `\Corr(x)`: the dictionary lists $\Gamma$ among the kept design objects, but these units never write
  $\Gamma=\Corr(x)$. The only $\Gamma$ here is the Gamma function $\Gamma(k)$ in `lem:B-aux-subg`(ii). I kept `\Corr`.
  `A2_thm2.tex` Part B writes both forms.
- `\mathsf c` (sub-Gaussian constant of `lem:B-aux-subg`). A2 calls it $\kappa$, which would sit beside $\bar\kappa$, so I kept `\mathsf c`.
- Design internals: $\hat\Sigma^\zeta$, $\hat\Sigma^\zeta_T$, $\check\zeta_i$, $\mathsf R_T$, $\hat{\mathsf R}_T$, $\mathsf v$, $\mathsf v_0$,
  $\mathcal K_T$, $\mathcal A_T$, $\rho_T$, $\mathcal V_T$, $\mathsf k$, $\mathsf s$, $h_i$, $Y_i$, $\xi_i$, $\varsigma$, $\mathsf u_i$,
  $\mathsf w_\xi$, $\mathsf N(t)$, $r$ (local: $\abs J$ in (f), the rank in Step 3; it is *not* C15's $r$, which concerns
  ct/E2 only), $T_l$.
- Scale/Hellinger internals: $a_\circ$, $\sigma_\circ$, $\mathsf T$, $\tilde y^{\mathrm r}$, $\bar{\tilde y}^{\mathrm r}$, $\tilde a$, $\tilde b$,
  $F$, $\tilde F$, $\mathsf E$, $\mathsf p_1,\mathsf p_2$, $m_{1,2}$, $w_{1,2}$, $\bar m$, $\bar w$, $\mathsf a_\sigma$, $\mathsf a_\mu$, $\mathsf q$.
  (The dictionary's §2 lists $a_\circ,\sigma_\circ,\mathsf T,\tilde y^{\mathrm r}$ as kept explicitly.)

## Ambiguities for the checker

1. **$\mathsf a_\sigma$** (Hellinger proof). Its subscript names the variance factor after $\sigma$, but the variance is now
   called $v$. It is a label only, so I kept it. Renaming it $\mathsf a_v$ would be a one-token change if wanted.
2. **$\Normal(\tilde a+x^\top\tilde b,v)$** in proof (c) of `lem:B-scale`. C4 keeps "generic Normal variances". I read this
   one as the conditional law of the (transformed) draw given $x$, so it maps to $v$, consistent with
   $\Normal\{\dots,\sigma_\circ^2v\}$ two lines above, which is the image under $\mathsf T$. The other $\Normal(m,w)$ and
   $\Normal(0,\tilde\sigma^2)$ are generic or truth, and they are unchanged.
3. **$\tilde y$ next to $\tilde y^{\mathrm r}$** (proof (a)). This follows C9: without superscript it is the standardised
   response, and $\tilde y^{\mathrm r}$ is the transformed raw response.
4. **Font neighbours introduced by the change.** These are distinct by font or subscript, and none of them gives one
   symbol two meanings:
   - $D_x$ (diagonal) and $D_S$ (determinant) are both in design: $D_x$ in proof (b), $D_S$ in (f) and (DG). Both are
     WP-A2's own symbols (dictionary C8/C11).
   - $\hat s_j$ vs $\mathsf s$ (design Step 2) and $s$ (sparsity bound).
   - $\mathsf v$ (design net vectors, sans-serif) vs $v$ (response-scale variance, scale unit only).
   - $\mathcal A_T$ (local null event, design (c)) vs Theorem 2's $\mathcal A_n$ in A2. This one is pre-existing.
5. **Names the brief requires unchanged** have all been checked unchanged by the diff check: the events $\mathcal E_0,\mathcal E_1,\mathcal E_2(q),
   \mathcal E_{\rm des}(q),\mathcal E^+_{\rm des}(q)$, the constants $g_0,c_D,M_E,M_C,c_1,c_2,n_B,C_q,L,A,c_\psi,\bar\kappa$,
   $p_{\mathrm{ret}}$, the items (P), (P$^+$), (DG), (ND), (W), (E), (C), every `\label` and every item letter.

Scripts: `tex_wp/tr2_apply.py` (rules and counts) and `tex_wp/tr2_diffcheck.py`.
