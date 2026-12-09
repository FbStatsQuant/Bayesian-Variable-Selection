# T1_design.tex, D5 (one-copy merge, R6, Astra rows 11–14): notes

Writer W3, 2026-12-09. Base: `tex_wp/T1_design.tex` at commit `e75dcfe4` (330 lines, 6 pp). New: the same file in place
(**214 lines, 4 pp**). `tex/measure.py tex_wp/_shim.tex tex_wp/T1_design.tex`: 0 errors, **no overfull or underfull
box**, 11 undefined references, all to labels outside the unit: `A2:scalar`, `A2:sampvar`, `A2:isometry` (tools file),
`eq:csel`, `lem:B-score`, `lem:B-scale`. Tools file compared: `origin/dept/theory-a1-short:Manuscript/jrssb_draft/appendix/A0t_tools.tex`
(at `c1ee9f97`), lines 175–263.

No constant, event, hypothesis or item letter changed. Nothing came back to HQ.

## 1. Change 1: clause-by-clause comparison with the tools file

A4 as printed (`03_assumptions.tex` l.63) is already written in $\zeta$: $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\Var(w^\top\zeta)/2\}$ for
$w$ on at most $c\log n$ predictors. So the tools' hypotheses are A4 restricted to the relevant $w$, literally.

| Our clause | Tools clause | Same? |
|---|---|---|
| subg setting: $\E e^{\lambda Y}\le e^{\mathsf c^2\lambda^2/2}$ $\forall\lambda$ | `A2:scalar` setting, $\kappa$ | yes ($\kappa=\mathsf c$) |
| subg (i) $\P(\abs Y>t)\le2e^{-t^2/(2\mathsf c^2)}$, $t\ge0$ | `A2:scalar`(i) | yes |
| subg (ii) $\E Y^{2k}\le2\,k!(2\mathsf c^2)^k$ | `A2:scalar`(ii) | yes |
| subg (iii) $\E Y^2\le\mathsf c^2$ | `A2:scalar`(iii) | yes |
| subg (iv) if $\E Y^2=1$: $\mathsf c\ge1$; $16\lambda^2\mathsf c^4$ for $0\le\lambda\le1/(4\mathsf c^2)$; $8\lambda^2\mathsf c^4$ for $\lambda\ge0$ | `A2:scalar`(iv) with $Z=Y$, $K=\mathsf c$ (its extra hypothesis on $Z$ is then ours) | yes |
| (a) hypothesis: A4 for every $w$ with one nonzero coordinate | `A2:sampvar`: $\E e^{\lambda\zeta_j}\le e^{L^2\lambda^2/2}$ $\forall j,\lambda$ | yes (A4 at $w=e_j$, $\Var(\zeta_j)=1$) |
| (a) event $\mathcal E_1=\{\frac12\le\hat s_j^2/\Var(x_j)\le2\ \forall j\}$ | `A2:sampvar` $\mathcal E_1$ | yes, same $\hat s_j^2=\lVert Cx^r_j\rVert^2/(n-1)$ |
| (a) $\P(\mathcal E_1^c)\le4p\,e^{-c_1n/L^4}$, $c_1=1/576$, $n\ge3$ | `A2:sampvar`, `c_1:=1/576` (l.178) | yes. The tools lemma also gives $L\ge1$ and retention, which (i) uses |
| (c) hypothesis: A4 for every $w$ supported on at most $q'$ predictors | `A2:isometry`: for every $u$ with at most $q$ nonzero entries | yes (at most $q$ nonzero entries ⇔ support of size at most $q'=\min(q,p)$) |
| (c) $\mathcal E_2(q)$ ($\forall a$, $\forall w$, $\lvert\supp w\rvert\le q$, factor $\frac12$) | `A2:isometry` $\mathcal E_2(q)$ ($u$ for $w$) | yes |
| (c) condition $q'\log(ep/q')\le c_2n/L^4$, $c_2=10^{-5}$ | `A2:isometry`, `c_2:=10^{-5}` | yes |
| (c) $\P\{\mathcal E_2(q)^c\}\le e^{-c_2n/L^4}$; measurability | `A2:isometry` | yes |
| setting: i.i.d. rows, $\Var(x_j)\in(0,\infty)$ (ours adds $2\le p\le n^A$, $n\ge3$) | tools paragraph l.175–178 | ours is a special case |

**Result:** every clause matches. Our proofs of subg (i)–(iv), (a) and (c) go, and the items cite the tools file. Kept
copies: none.

**What later steps took from inside the removed proofs, and where it is now:**
- `eq:B-aux-zeta` (the identity $C\Xr_j=\sd(x_j)C\mathsf Z_j$): used by (e). Kept as a short display inside (e)'s proof,
  under the same label (l.159–162). Its second half ($\hat s_j^2/\Var=\frac n{n-1}(\mathsf w_j-\bar\zeta_j^2)$) served only
  (a). It is gone; `A2:sampvar`'s proof has it.
- (b) used "the second bound of (a)" (the upper tail). That bound is now written once, as a one-line display with
  Chernoff's bound and the statement `A2:scalar`(iv) at $\lambda=1/(96L^4)$ (l.131–137). The pointer to the same
  computation in `A2:sampvar`'s proof is orientation only (Astra row 14).
- (e) and (b) use $\hat s_j>0$ on $\mathcal E_1$: this is the definition of $\mathcal E_1$, as before.
- The finite-intersection form `eq:B-aux-E2`, the degenerate directions `eq:B-aux-dom` and `eq:B-aux-onedir` were used
  only inside the proof of (c). They are now inside `A2:isometry`'s proof ("$\mathcal E_2(q)=\bigcap_{|T|=q'}\{\hat W_T-\frac12\Gamma^w_T\succeq0\}$",
  kernel $\mathcal N$, net, union bound). So the kernel step, the net and the union order survive in the one copy
  (Astra's retain list). These labels are dropped. Grep of `tex_wp/*.tex` and of the integration branch's
  `Manuscript/`: no use outside the unit.

## 2. Change 2 (R6) and change 3 (Astra rows 11–14)

`lem:B-des` and `prop:B-conc` are **one lemma** carrying both labels (`\label{lem:B-des}\label{prop:B-conc}`, l.53). The
two groups are labelled in the text:
- "Estimates", (a)–(g): l.59–81, cited as `prop:B-conc`(a)–(g).
- "Design event", (P), (P$^+$), (i)–(v), (DG), (ND), (W): l.83–116, cited as `lem:B-des`.

The opening sentence (l.56–58) says the implications on events need none of the probabilistic hypotheses of (a)–(d),
(P), (P$^+$). Each implication item carries only its own design hypothesis (A2, A5, A6), as before. The proof runs
(a)–(g), then (P), (P$^+$), (i)–(iv), (v)(W) (l.119–210), so the union bounds and (W) come after the constituent
estimates, in the present order.

**Note for PORT:** later sections write "Proposition~\ref{prop:B-conc}(e)". This now prints "Proposition N(e)" for an
environment titled Lemma. The letters resolve correctly, and HQ's condition allows an alias. If a fully consistent
word is wanted, the redirect list should change the word "Proposition" to "Lemma" in the citing sentences, an edit to
other sections that I did not make.

## 3. Old (e75dcfe4) ↔ new

| Old item / step (e75dcfe4 lines) | New (lines) | Status |
|---|---|---|
| Design events paragraph (3–20) | 4–23 | kept. It now names $\mathcal E_1$, $\mathcal E_2(q)$ as the events of `A2:sampvar`, `A2:isometry` and takes $c_1,c_2$ from the tools section. $M_E$, $M_C$ moved in from the old "Design lemma" paragraph (269–270) |
| `lem:B-aux-subg` statement (22–33) | 25–29 | thin: label kept; (i)–(iii) = `A2:scalar`(i)–(iii) with $\kappa=\mathsf c$; (iv) = `A2:scalar`(iv) with $Z=Y$, $K=\mathsf c$ |
| subg proof (35–51) | — | cited from `A2:scalar` |
| `prop:B-conc` statement (a)–(g) (53–77) | 59–81 | kept verbatim, merged into the one lemma (group "Estimates") |
| proof preamble, `eq:B-aux-zeta` (79–86) | 157–163 | merged into (e) (the part (e) uses) |
| (a) proof (88–102) | 120–121 | cited from `A2:sampvar` |
| (b) setting, `eq:B-aux-signal` (104–108) | 123–127 | kept |
| (b) Probability (109–118) | 128–144 | kept; the upper tail is written once, citing `A2:scalar`(iv) (row 14) |
| (b) Energy, Coefficients (119–125) | 145–151 | kept |
| (c) Steps 0–4 (127–205) | 149–151 | cited from `A2:isometry` (kernel step, net and union order are in its proof) |
| (d) (207–209) | 153–155 | kept |
| (e) (211–222), `eq:B-aux-centred` | 157–171 | kept (plus the identity from the preamble) |
| (f) (224–233) | 173–182 | kept |
| (g) (235–241) | 184–191 | kept |
| `lem:B-window` (a), (b) and proof (244–264) | 31–51 | kept. It moved in front of the design lemma, which uses $q_n(M)$ |
| $M=1$ sentence after the window lemma (266–267) | 212–215 | merged with the second $M=1$ remark (row 13); both conclusions kept: $M=1$ admissible with $q=q_n(1)$; A4–A5 hold on every set of at most $q_n$ predictors for $n\ge n_{C_q+1}$, at the window $c=C_q+1$ |
| "Design lemma" paragraph: $M_E$, $M_C$, $c_D$, $\theta^*=D_x\bstar$ (269–270) | 18–19, 23; $c_D$ in (f) l.75 | merged into the design events paragraph |
| `lem:B-des` statement (272–308) | 53–58, 83–116 | merged into the one lemma (group "Design event") |
| (P) (275–278) | 85–88 | kept; "by (d)" in place of the pointer in parentheses |
| (P$^+$) (279–283) | 89–93 | kept: "(b) gives $\P(\mathcal E_0^c)\le e^{-c_1n/L^4}$" points to (b) for the $\mathcal E_0$ bound; the union bound and $\sz\le q'$ are stated as before |
| (i) (295–298) | 96–98 | kept verbatim |
| (ii) (299–300) | 99–100 | kept verbatim (Cor 3 cites it) |
| (iii) (301–302) | 101–102 | kept: points to the Gram floor of (e) (row 12); both values $c_\psi/4\ge g_0$ stay |
| (iv)/(iv)$'$ (303–308) | 103–108 | kept: "the energy and coefficient bounds of (b) read …" (row 12). Same chain $\lVert\mu\rVert^2\le2\bar\kappa\sigs^2(n-1)\le nM_E\sigs^2$ and $\lVert\theta^*\rVert^2\le\lVert\mu\rVert^2/g_0\le nM_C\sigs^2$ in units of $\sigs^2$, the alias and the unit-noise translation |
| (v) (DG), (ND), (W) (299–306) | 109–115 | (DG), (ND): point to the two claims of (f), with their ranges ($\lvert S\cup J\rvert\le q'$; $\min\{p,\sz+m\}\le q'$) (row 12); (W) kept verbatim |
| proof of (P) (311–312) | 193–194 | kept |
| proof of (P$^+$) (313–316) | 195–198 | kept; the $\mathcal E_0$ bound cited from (b) |
| proofs of (i), (ii) (317–320) | 199–202 | kept |
| proof of (iii) (in the statement) | 203 | "(iii) is (e), $c_\psi/4\ge c_\psi/8=g_0$; the hypothesis of (e) is A5 at this $n$" |
| proof of (iv) (321–324) | 204–207 | kept |
| proof of (v) (325–326) | 208–209 | kept |
| $M=1$ remark (329–330) | 212–215 | merged (see above) |

**Lines before → after:** 330 → 214 (pages 6 → 4).

| Block | Before | After |
|---|---|---|
| Design events | 18 | 20 |
| `lem:B-aux-subg` (statement + proof) | 30 | 5 |
| `lem:B-window` + proof | 21 | 21 |
| Statements: `prop:B-conc` + "Design lemma" paragraph + `lem:B-des` | 25 + 2 + 37 = 64 | 64 (one lemma, with the group headings) |
| Proofs of `prop:B-conc` + `lem:B-des` | 163 + 18 = 181 | 92 |
| $M=1$ remarks | 2 + 2 | 4 |

## 4. Consumers, by letter (all still resolve)
- **Cor 2G** (A4 part 1 l.238, 267; part 2 l.510–514): `lem:B-des` (i) l.96, (ii) l.99, (iii) l.101, (iv)/(iv)$'$ l.103,
  (v)(DG) l.109. The four events by name are at l.9–21, the general integer $q\ge1$ at l.54, deterministic $\bstar$ at
  l.17 and l.89. There is no response law in the statement. $M=1$ is at l.212.
- **Cor 3** (A5 l.517–521): (P$^+$) l.89, (i), (ii), (iv), the second sentence of (P) l.87–88, $M=1$ l.212.
- **Theorem 1** (`tex_wp/T1_thm1.tex` l.10, 39, 60, 82, 93, 106–115): (P) and $n_B$ l.85–88, (P$^+$), (i), (iv), (v)(W),
  `prop:B-conc`(g) l.79, `lem:B-window`(a), (b) l.34–40. $g_0$, $M_E$, $M_C$ are at l.18–19 and $c_D$ at l.75, so l.39's
  "as in Lemma `lem:B-des`" still resolves.
- **A0b** l.98 (`prop:B-conc`(f), $c_D$): l.75. **B-floor block** (if it survives): (a), (c), (d), (e) and the
  measurability of (c) are all still stated.
- **Theorem 2's tools:** untouched.

## 5. Doubts
1. The word "Proposition" in later citations of `prop:B-conc` (§2 note for PORT).
2. My (f) proof still cites `lem:B-score`(d), (b) (now a crosswalk to `A2:smoother`(e)). Part F's citation map may
   rewrite it to `A2:smoother`(e) directly. I left it for the map.
3. Inside `A2:isometry`'s proof, "$a^4+16L^4\sigma^4\le16L^4(a^2+\sigma^2)$" is correct because $a^2,\sigma^2\le1$. Its
   union-bound arithmetic ($(\log2+2+2\log21)c_2<8.79\cdot10^{-5}\le1/6400$) gives the same conclusion as our removed
   Step 4. I did not review T2's proofs beyond this.
