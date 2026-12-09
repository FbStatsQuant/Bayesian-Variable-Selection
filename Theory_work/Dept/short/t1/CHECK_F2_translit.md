# CHECK_F2_translit — independent check of the transliteration to the working proofs' notation

Checker: F2 (Fable 5.2), 2026-12-09, branch `dept/theory-t1-short`. I wrote none of the four units checked here;
`T1_thm1.tex` is mine and is used only as the reference for (d).

**What I read.** `SYMBOLS_FINAL.md` in full; `tex_wp/TR1.notes.md` and `TR2.notes.md` (tables and open points);
`diff tex/X tex_wp/X` for `T1_core` (53 changed lines), `T1_contraction` (52), `T1_alt_E2` (6), `T1_design` (30),
`T1_scale_hell` (47): all 188 changed lines, one by one; `tex_wp/T1_scale_hell.tex` in full; the statement and proof of
`prop:B-contract` in `tex/`; `tex_wp/J3_additions.tex` l.1–40 and `J3_crosswalk.tex` l.1–30 (only to see how
`lem:B-score`(g), (h) reads after the change); `A1_thm1.tex` l.21–46, 98–112; `A2_thm2.tex` l.33–40;
`A0b_notation.tex` l.144–171; `sections/02_model_method.tex` l.72–119 (by grep); `macros.tex`; `main.tex` l.70–80.
Scans over the five units of `tex_wp/` for: leftover legacy symbols; every `\sigma`-type token; every bare `C`; every
italic `v`; `\tau`; `q_n`; `\mathsf q`; `\mathcal G`, `\mathcal H`, `\mathcal Z`, `\mathcal L`.
**Not done:** no compile of `tex_wp/` (the notes report it); I did not run the four scripts; I did not check
`J3_additions.tex` beyond the lines named, nor Theorem 2's tools file.

## Verdicts

| | Question | Verdict |
|---|---|---|
| (a) | The dictionary C1–C17 | **PASS**, with one sentence to add outside the four units (fix F6) |
| (b) | No symbol means two things | **PASS WITH FIXES** (F1 required; F2, F3 recommended; F5 optional) |
| (c) | Context-dependent substitutions | **PASS**; one line departs from the dictionary's own rule C4 (F4, recommended) |
| (d) | Consistency with `T1_thm1.tex` | **PASS WITH FIXES** (F2: $q_n$) |
| (e) | Names another result reads | **PASS** |

## (a) The dictionary

Every row identifies the same object in the two notations. Checked against the sources:

| Rows | Check | Result |
|---|---|---|
| C1 | `A1_thm1.tex` l.24 and `A2_thm2.tex` l.33: $C:=I_n-\mathbf 1\mathbf 1^\top/n$ | right |
| C2 | A1 l.35, l.80: $\theta^*=D_x\beta^*$ on the retained columns, $\theta^*_j=\hat s_j\beta^*_j$ | right |
| C3–C6 | A1 l.28–29: "a draw of the working model is $(S,\vartheta_S,\tau^2)$; $\theta:=s_y\vartheta$, $v:=s_y^2\tau^2$; $\sigma^2=v$". THM1.md C.0 says the same | right |
| C7, C8 | A2 l.34–35: $\hat s_j^2=\lVert Cx^r_j\rVert^2/(n-1)$, $D_x=\operatorname{diag}(\hat s_j)$ | right |
| C9 | A1 l.26, A2 l.36: $\tilde y=Cy^r/s_y$ | right; see F5 |
| C10, C13 | A1 and my unit write $D_n$, $P^*$ | right; see the remark on $\mathcal D_n$ below |
| C11, C12 | A2 l.38: $D_S=\det H_S/\det(G_S+I)$, $Q_S=\tilde y^\top\tilde y-n\tilde y^\top X_SH_S^{-1}X_S^\top\tilde y$ (the legacy $\mathrm{SS}_S$) | right |
| C14 | A1 (I-4)(a)–(d): $G_t$ interfaces, $\mathcal H_t$ posterior, $\mathcal T_{1,t}$ transfer, $\mathcal I_t$ intercept. In the proposition's order (if, tr, int, post) this is $G_t,\mathcal T_{1,t},\mathcal I_t,\mathcal H_t$ | right |
| C15 | A1 l.33: $s_0^{\rm ret}$ | right |
| C16, C17 | new local names $\mathcal Z_t$, $\mathcal L_1$, $\mathcal L_2$; neither occurs anywhere else in the paper's tex (grep) | acceptable |

**Scales in the target.** $\vartheta_S,\tau^2$ = standardised scale (the working model on $(X,\tilde y)$);
$\theta_S,v$ = response scale ($s_y\vartheta_S$, $s_y^2\tau^2$); $(S,\beta,\sigma^2)$ = original units, with $\sigma^2=v$.
This is what `A1_thm1.tex` l.28–29 uses. My unit uses only $(S,\beta,\sigma^2)$, so it agrees with both. The shared
item `A0t:condlaw` (J3) states the two scales the same way, and the crosswalk sends `lem:B-score`(g), (h) to its (a),
(b), so the citations in `T1_contraction.tex` l.90 and `T1_scale_hell.tex` l.38 read correctly.

**One thing the dictionary cannot settle (F6).** The paper's Section 2 (`sections/02_model_method.tex` l.72–76, 102,
111, 119; `macros.tex` l.13–19) writes the standardised working model with $\theta_S$ and $v$. In the target those two
letters mean the response-scale draw. `A1_thm1.tex` already had this (it refers to Section 2 and then writes
$(\vartheta_S,\tau^2)$), so the transliteration did not create it, but it now covers the whole chain and the shared
tools lemma. The bullet of A1 l.28–31 that explained the appendix's letters is no longer in `T1_thm1.tex` (my unit
does not use the draw coordinates), so nothing in `tex_wp/` ties the appendix's letters to Section 2.
Similarly, Section 4 prints the data set as $\mathcal D_n$ (`\Dn`), and the target prints $D_n$ (C10), as A1 does.

**The four open points of `SYMBOLS_FINAL.md` §4.**
1. *$S_0$, $s_0$ inside the core.* Keep. The core defines them for an abstract fixed design (`T1_core.tex` l.3–4), and
   `T1_contraction.tex` l.47–50, 84–86, 91 says each time that the design it feeds in has true model
   $\operatorname{supp}\theta^*$ of size $s_0^{\rm ret}$. `T1_thm1.tex` l.29–31 says where $s_0^{\rm ret}$ lives.
2. *$\bar a_n$ or $\nu$.* Keep $\bar a_n$. In the main text $\nu$ is the signal-to-noise ratio of Section 2
   (`macros.tex` l.17), so $\nu$ for the shape would be a second meaning there.
3. *$D_n$ beside $D_S$, $D_x$.* Accept for tonight: it is A1's and A2's own usage, and the subscripts are of three
   kinds. `T1_contraction.tex` has all three within fifty lines (l.47, 61, 97). If the editor wants to remove the
   near-clash and match Section 4, the one-token alternative is to print the data set with `\Dn` throughout the
   appendix, including my unit.
4. *$r$, $k$ of WRITER_RULES rule 7.* Settled by HQ's final ruling: $s_0$ and $s_0^{\rm ret}$.

## (b) No symbol means two things

Checked pairs, with the result:

| Pair | Result |
|---|---|
| $C$ centring matrix vs constants | Every bare italic $C$ in the five units is the centring matrix (core l.4, 7, 95; contraction l.47, 87; design 14 places; scale/Hellinger 11 places). All constants carry a subscript. The item name "(C; $\mathsf B'$)" is upright text. **But $C$ is defined in none of the units (F1).** |
| $\mathcal G$, $G_t$, $\mathcal Z_t$ | $\mathcal G$ occurs only in my unit (good event). $G_t$ (event) and the Gram matrices $G_T$, $G_S$ never meet in one unit. $\mathcal Z_t$ is only the core's noise event. The item labels (G1)–(G3) now label conditions of $\mathcal Z_t$: kept by rule; harmless |
| $\mathcal H_t$ vs $\mathcal L_1$, $\mathcal L_2$ | no clash. The core's statistic $\mathsf H_t$ (sans-serif, l.166) and the event $\mathcal H_t$ share a letter and the index $t$ in different fonts and different proofs: acceptable. Theorem 5's launch event is $\mathcal L_n$ (`\Ln`): another appendix, another index |
| $M$ level vs $M_E$, $M_C$, $M_X$, $M_{\rm ct}$, $M_0$, $M_{0\star}$, $\mathsf M_S$, $\mathcal M_i$ | distinct by subscript or font; no bare $M$ other than the level |
| $s_0$, $s_0^{\rm ret}$ | open point 1 above |
| $D_x$, $D_S$, $D_n$ | open point 3 above |
| $\tilde y$ vs $\tilde y^{\mathrm r}$ | both defined; they meet once, in `T1_scale_hell.tex` l.36–37. Clear enough, clearer with F5 |
| $\mathsf Q_S$ vs $Q_S$ | they meet in `T1_core.tex` l.98, where the identity $\mathsf Q_S=s_y^2Q_S$ is stated. Fine |
| $\mathsf a_\sigma$ | a name (the factor of the affinity that comes from the two variances); it now contains $v$ and $\sigma_\dagger^2$. Keep |
| $v$ | every italic $v$ in the five units is the response-scale variance of a draw (all occurrences listed by scan). Design uses sans-serif $\mathsf v$ for net vectors |
| **$q_n$** | **two meanings (F2):** `T1_design.tex` l.263–264 puts $q_n:=q_n(1)$; `T1_thm1.tex` l.79 puts $q_n:=q_n(M)$ |
| **$\tau$** | **two meanings (F3):** the threshold of the sets $W_{a,u,\tau}$ in the transfer lemma (`T1_contraction.tex` l.16–40, 17 tokens) and the standardised variance $\tau^2$ (`T1_scale_hell.tex` l.37, 39; `A0t:condlaw`; the signed statement) |
| $\mathsf q$ | `T1_core.tex`: the weight $\mathsf q(S)$ (10 places); `T1_scale_hell.tex` l.115, 118: the ratio $\mathsf q=v/\sigma_\dagger^2$. Same font. This is in the legacy text too (A0c l.259, A0i l.465), not made by the transliteration; local to two proofs. No fix asked |
| $\mathbb P$ and $P^*$ | the design unit keeps `\P` for probabilities of design events (C13 says so); my Step 4 writes $P^*$ for the same event. Same law on those events; A1 wrote $P^*$, A0d wrote $\mathbb P$. A matter for the final pass, not an error |

## (c) Context-dependent substitutions

All 188 changed lines are dictionary symbols and nothing else, except `T1_contraction.tex` l.101
($\sigma\mathsf M_S^{1/2}e'\to\sqrt v\,\mathsf M_S^{1/2}e'$), which is forced and correct.

- **$\sigma^2\to v$.** Changed exactly where it is the variance of a response-scale draw: the core's bad set, IG law,
  $\lvert v-1\rvert$, $v\mathsf M_S$ (l.84–85, 261–293); the contraction's draw and $(v-1)^2$ (l.90, 101, 109–127); E2
  (l.16–30); the scale map, the fitted density and the Hellinger lemma (`T1_scale_hell.tex` l.4–11, 20–21, 48–58, 76–119).
  Untouched, as they should be: $\sigma_*$ (`\sigs`), $\sigma_\circ$, $\sigma_\dagger$, $\tilde\sigma$, $\varsigma$ (design), and the
  original-units draw $(S,\beta,\sigma^2)$ at `T1_contraction.tex` l.130 and `T1_scale_hell.tex` l.28.
- **One departure from rule C4 (F4).** `T1_scale_hell.tex` l.65: the legacy $(S,\vartheta,\sigma^2)\mapsto(S,\beta(\vartheta),\sigma^2)$
  became $(S,\theta,v)\mapsto(S,\beta(\theta),v)$. The image is the original-units draw, whose variance the dictionary
  keeps as $\sigma^2$ (and item (f), l.28, writes $(S,\beta,\sigma^2)$). The line is mathematically right, since
  $\sigma^2=v$; it only breaks the notation rule.
- **$\vartheta\leftrightarrow\theta$.** $\vartheta$ survives only in `T1_scale_hell.tex` l.37, 39 (the standardised draw, with
  $\tau^2$), which is correct: "one standardised draw gives the response-scale draw $(S,s_y\vartheta_S,s_y^2\tau^2)$". Every
  other occurrence is the response scale or the coded truth and is $\theta$.
- **$r\to s_0^{\rm ret}$** only in the contraction and E2; the design's $r$ (the number of elements of $J$, l.222, 227) is
  untouched, correctly. **$C_{a,u,\tau}\to W_{a,u,\tau}$** throughout the transfer lemma, consistently.
- No leftover `P^\perp_{\one}`, `\vartheta^*`, `\mathsf D`, `\SSq`, `\DX`, `\Dn`, `\P^*`, `d_j`, $\mathcal E^{\rm if/tr/int/post}_t$,
  $\mathcal G_t$, $\mathcal H_1$, $\mathcal H_2$ in the five units.

## (d) Consistency with `T1_thm1.tex`

| Object my unit takes | Name in `tex_wp/` | Same? |
|---|---|---|
| the four events, in order | $G_t$, $\mathcal T_{1,t}$, $\mathcal I_t$, $\mathcal H_t$ (`T1_contraction.tex` l.67–71) | yes |
| $\mathcal N$, $\mathcal G$, $\mathcal E^+$ | defined only in my unit; the contraction writes "$y^{\mathrm r}$ is not constant" in words; $\mathcal E^+_{\rm des}(q)$ in design | yes |
| $c_{\rm ct},C_{\rm ct},C'_{\rm ct},M_{\rm ct},n_{\rm ct}$; $C_X,M_X,n_X$, `eq:B-aux-CX`, `eq:B-aux-nX`; $C_T$; $\bar s$; $\mathsf B,\mathsf B'$ | contraction l.54–57; core l.52, 66 | yes |
| bad set of `eq:B-contract`, centre $s_0$; $s_0^{\rm ret}$ inside the proof | contraction l.61, 48, 126 | yes |
| $g_0$, $M_E$, $M_C$, $c_D$, $c_1$, $c_2$, $n_B$, $n_M$ | design l.266–267, 66, 249 | yes |
| (E; $M_E$), (C; $M_C$), (ND; $c_D,m_n(t)$), $m_n(t)$ | core l.11–24 | yes |
| `lem:B-des` (P), (P$^+$), (i), (iv), (v)(W) | design l.269–303 | yes |
| `lem:B-scale` (d), (e), (f); $(a_\circ,\sigma_\circ)$; $\mathsf E$, $\mathcal S$ | scale/Hellinger l.13–33 | yes |
| `lem:B-window` (a), (b) | design l.241–260 | yes |
| $q_n(M)$ | design writes $q_n(M)$, and $q_n$ for $q_n(1)$; my unit abbreviates $q_n:=q_n(M)$ | **no: F2** |

## (e) Names another result reads

Unchanged in `tex_wp/`: $\mathcal E_0$, $\mathcal E_1$, $\mathcal E_2(q)$, $\mathcal E_{\rm des}(q)$, $\mathcal E^+_{\rm des}(q)$; $g_0$, $c_D$,
$M_E$, $M_C$; (P), (P$^+$), (DG), (ND), (W), (E), (C); $p_{\rm ret}$ (as `p_{\mathrm{ret}}`). No diff line touches a
`\label` or an item letter. Corollary 2G (`A4_cor2g_part2.tex` l.508–514) already writes $\theta^*$, $M_E$, $M_C$,
$\mathcal E^+_{\rm des}(q_n(1))$, (P$^+$), (i), (iv)$'$: it reads the transliterated design lemma without change.

## Fixes

**F1 (required, at integration).** $C$ must be defined before `T1_core.tex` l.4. If the tools file opens with
Theorem 2's standing notation (`A2_thm2.tex` l.33), nothing is needed. Otherwise, `tex_wp/T1_core.tex` l.4:
replace `$CX=X$,` by `$CX=X$ for the centring matrix $C:=I_n-\one\one^\top/n$,`.

**F2 (recommended; my own unit, in `tex/` and `tex_wp/`).** `T1_thm1.tex` l.78–79: replace
`and put` / `$t:=M\log n/C_\star^2$ and $q_n:=q_n(M)$.` by `and put $t:=M\log n/C_\star^2$. The window is $q_n(M)$ throughout.`;
and replace `$q_n$` by `$q_n(M)$` at l.82, 104, 105, 106, 112, 113. (The design unit's $q_n:=q_n(1)$, l.263–264, is
Theorem 2's window and stays.)

**F3 (recommended).** `tex_wp/T1_contraction.tex` l.16, 17, 24, 33, 35, 36, 37, 40: in the transfer lemma replace the
threshold `\tau` by `r` and `\tau_k` by `r_k` (13 + 4 tokens). These are the source's own letters (A0i l.699–729);
`r` is free again in this unit since C15.

**F4 (recommended).** `tex_wp/T1_scale_hell.tex` l.65: replace
`$(S,\theta,v)\mapsto(S,\beta(\theta),v)$` by `$(S,\theta,v)\mapsto(S,\beta(\theta),\sigma^2)$, $\sigma^2=v$,`.

**F5 (optional).** `tex_wp/T1_scale_hell.tex` l.37: replace `the same standardised vector $\tilde y$` by
`the same standardised vector $\tilde y=C\yr/s_y$`.

**F6 (required somewhere outside the four units).** Add one sentence where the appendix's conventions are set (the
tools setting before `A0t:condlaw`, or `A1:sec:conv`): "The working parameters written $(\theta_S,v)$ in
Section~\ref{sec:model} are written $(\vartheta_S,\tau^2)$ in this appendix; here $(\theta_S,v):=(s_y\vartheta_S,s_y^2\tau^2)$
denotes the same draw on the response scale." And decide once whether the appendix prints the data set as $D_n$ (now)
or $\mathcal D_n$ (Section 4).

## My own notes against `SYMBOLS_FINAL.md`

The symbol table in `tex/T1_thm1.notes.md` (d) agrees with `SYMBOLS_FINAL.md` on every object both list: $P^*$ (C13),
$D_n$ (C10), the four events in the same order (C14), $s_0$ and $s_0^{\rm ret}$ (C15), $p_{\rm ret}$, $X^{\mathrm r}$,
$y^{\mathrm r}$. My table has rows the dictionary does not need because the objects are only in my unit
($\mathcal N$, $\mathcal E^+$, $\mathfrak F_n$, $n_0^{\rm A}$ for A0f's $\bar n_0$, "defined posterior" for the proof domain); the
dictionary lists $\mathcal N$, $\mathcal E^+$, $\mathcal G$ for reference, with the same meaning. It has no row for
C1–C9, C11, C12, C16, C17, because my unit does not use those objects. **No disagreement.** One addition my table
needs after F2: $q_n(M)$ is written in full.
