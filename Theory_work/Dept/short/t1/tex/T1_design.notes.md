# T1_design.tex: notes (Team T1, writer W3, 2026-12-08 night)

Unit: random-design block. Sources: `A0d_cited.tex` l.75–122, `A0i_cited_proofs.tex` l.18–48 and l.203–401,
`A0e_design.tex` l.1–89, `A0c_tools.tex` l.292–315. Out of scope and untouched: `lem:B-floor`, `lem:B-unif`, "Classes of
fixed designs", `rem:B-csel` (A0e l.89–288, including the paragraph "Setting of the next lemma" at A0e l.89).

**Result.** 388 source lines (A0d 48 + A0i 31 + 199 + A0e 86 + A0c 24) → **327** lines. Printed: **7 → 6 pp**
(`measure.py` on both: the new file 6 pp, 0 errors, 3 undefined references, all to labels outside the unit:
`lem:B-scale`, `lem:B-score`, `rem:th-thresholds`; the concatenated source block 7 pp).
**Target 300–320 not reached** (327). The rest of the material is statements that consumers cite by letter, and every
proof step is kept. Going lower would mean narrowing a statement, dropping a kept step (the kernel step, the
proof of `lem:B-aux-subg`) or merging lettered items, so I stopped here.

Rulings applied: R6 with its conditions. Brief items 1–4. Lead's corrections 1–2: the $M=1$ remark is kept, and so are
`lem:B-aux-subg`(iii) and the $q_n:=q_n(1)$ window sentence. Cor 2G constraints: see table (f). Notation is that of
§A.1 throughout ($d_j$, $\vartheta^*$, $\mathsf D_S$, `\DX`, `\Xr`, `\bstar`, `\sigs`, `\Sz`, `\sz`); nothing was taken
from `A1_thm1.tex`, so no symbol was mapped.

## (a) Old ↔ new correspondence

Kinds: TANGENT / DUPLICATE / INLINE / BOOKKEEPING / WRITING / EXACT-CITATION / UNCHANGED.

| Item / step | Old (file:lines) | New (T1_design.tex:lines) | Kind | Why the mathematics is unchanged |
|---|---|---|---|---|
| Design events: $\mathcal E_1$, $\mathcal E_2(q)$, $\mathcal E_{\rm des}(q)$, $\bar\zeta$, $\hat\Sigma^\zeta$, $\Theta_T$, $G_T$ identity, $c_1,c_2,g_0$, $\mathcal E_0$, $\mathcal E^+_{\rm des}(q)$ | A0d:75–95 | 3–20 | WRITING | Same definitions, same constants $c_1=1/576$, $c_2=10^{-5}$, $g_0=c_\psi/8$, same band $[\frac12,2]$, same factor $\frac12$. The two displays for $\mathcal E_1$, $\mathcal E_2$ are now one `gather*`. The repeated "function of $x_1,\dots,x_n$ only" is said once |
| `lem:B-aux-subg` (i)–(iv), statement | A0i:18–31 | 22–33 | UNCHANGED | Verbatim |
| subg proof (i)–(iv) | A0i:33–47 | 35–51 | WRITING | Same steps. (i): "do the same for $-Y$, and add". No citation (see (e) doubt 2) |
| `prop:B-conc` statement (a)–(g) | A0d:97–121 | 53–77 | UNCHANGED | Verbatim, except "In this setting" → "In the setting of the design events". All hypotheses item by item, arbitrary $q$, the measurability clause of (c) |
| Proof preamble, \eqref{eq:B-aux-zeta} | A0i:203–211 | 79–86 | UNCHANGED | Verbatim |
| (a) three tails | A0i:212–232 | 88–101 | WRITING | The three tail bounds are now one `align*` display, with the same $\lambda=1/(64L^4)$, $1/(96L^4)$, the same use of subg(i) with $\mathsf c^2=L^2/n$, and the same exponents $512,576,8$. Same conclusion $4e^{-n/(576L^4)}$ and union bound over $j$ |
| (b) Probability | A0i:233–255 | 103–117 | DUPLICATE | The upper-tail Chernoff display for $\xi$ is replaced by "the hypotheses of the second bound of (a) … the same computation with $\xi_i$ in place of $\zeta_{ij}$". This is exactly the same computation, with the same $\lambda=1/(96L^4)$. Same inclusion $\mathcal E_0^c\subseteq\{\mathsf w_\xi\ge\frac43\}$, same $\varsigma=0$ case |
| (b) Energy, Coefficients | A0i:256–266 | 118–124 | WRITING | Same steps. The coefficient bound applies (e) (it cites it, as the source does) |
| (c) Step 0 (finite reduction, \eqref{eq:B-aux-E2}, measurability) | A0i:268–284 | 126–141 | WRITING | Same reduction, same block-diagonal $\mathsf R_T$, same measurability argument |
| (c) Step 1 (kernel / degenerate directions, $\mathcal A_T$, $\rho_T<\infty$) | A0i:285–296 | 142–152 | UNCHANGED (wording) | **Kept in full** (ZC-9 rejected; J7) |
| (c) Step 2 (one direction; moments; lower and upper tail) | A0i:297–321 | 154–175 | WRITING | Same moment bounds $128L^4$, $\frac32(8L^2)^k$, same $\lambda=1/(640L^4)$, $1/(384L^4)$, exponents $6400$, $768$. The two tail displays are now one `align*` |
| (c) Step 3 (net, $21^{1+q'}$, $\rho_T\le10\sqrt2/9$, $0.736$, $0.54$) | A0i:323–339 | 177–192 | WRITING | Same net, same constants |
| (c) Step 4 (union bound, $7.79$, $8.79c_2\le1/6400$) | A0i:341–351 | 194–204 | UNCHANGED | Verbatim |
| (d) $n_B$ | A0i:353–355 | 206–208 | UNCHANGED | Verbatim |
| (e) Gram floor | A0i:357–372 | 210–219 | WRITING | The source's chain \eqref{eq:B-aux-centred} is written as one identity-and-chain display: $u^\top G_Tu=n\,w^\top\hat\Sigma^\zeta w=\sum_i(a+w^\top\zeta_i)^2$ at $a=-w^\top\bar\zeta$, then the same inequalities $\ge\frac n2\{a^2+\Var\}\ge\frac n2w_T^\top\Corr(x_T)w_T\ge\frac{c_\psi}2\lVert w\rVert^2\ge\frac{c_\psi}4\lVert u\rVert^2$. I used the source's specific $a=-w^\top\bar\zeta$, not $\min_a$. This is exactly what the source computes, and it needs no minimisation claim |
| (f) DG, ND | A0i:374–383 | 221–230 | WRITING | Same telescoping, same $\upsilon_n(g_0)$ bound, same averaging |
| (g) window for $m_n(t)$ | A0i:385–399 | 232–238 | WRITING | The two-line display is inlined as text. Same inequalities, same "iff" and the same bracket bound $sA+3s+3$ |
| `lem:B-window` (a), (b) statement | A0c:292–303 | 241–251 | WRITING | Same statement, reflowed |
| `lem:B-window` proof | A0c:305–312 | 253–261 | WRITING | Same steps |
| Closing remark of the window lemma | A0c:314–315 | 263–264 | TANGENT (part) | Keeps "With $M=1$, part (a) gives the window $q_n:=q_n(1)$: for $n\ge n_{C_q+1}$, A4–A5 hold on every set of at most $q_n$ predictors". Drops "used in the proof of Proposition `thm:th-select`" |
| Section opening: $M_E$, $M_C$, $c_D$, $\vartheta^*=\DX\bstar$ | A0e:3–16 | 266–267 | TANGENT | Same values $M_E=2\bar\kappa$, $M_C=M_E/g_0=16\bar\kappa/c_\psi$, $c_D=g_0/(1+g_0)$. Dropped: the roadmap sentences and $M^{\rm sel}_E$ (see (c)) |
| `lem:B-des` hypotheses line | A0e:19–21 | 270 | DUPLICATE | "In the setting of the design events" instead of restating i.i.d. rows, $2\le p\le n^A$, $\Var(x_j)\in(0,\infty)$, $n\ge3$. Those are word for word the setting at l.3–4 |
| (P) | A0e:23–26 | 272–275 | WRITING | Same statement, plus the pointer "(Proposition (d))" for the $n_B$ sentence |
| (P$^+$) | A0e:27–31 | 276–279 | UNCHANGED | Verbatim |
| (i) | A0e:34–36 | 283–285 | UNCHANGED | Verbatim |
| (ii) | A0e:37–39 | 286–287 | WRITING | "The inequality defining $\mathcal E_2(q)$ holds for every $a$ and every $w$ with $\lvert\supp w\rvert\le q'$" replaces the restated display. The "in particular" claim is kept verbatim (A5_cor3 l.521 cites (ii)) |
| (iii) | A0e:40–41 | 288–289 | UNCHANGED + pointer | Verbatim (both values $c_\psi/4\ge g_0$), plus "(Proposition (e))" |
| (iv) [alias (iv)$'$] | A0e:42–48 | 290–294 | UNCHANGED + alias | Verbatim, in units of $\sigs^2$, plus "(also cited as (iv)$'$)" for A4 part 1 l.267 and part 2 l.512 |
| (v) (DG), (ND), (W) | A0e:49–55 | 296–302 | UNCHANGED + pointer | Verbatim, plus "(the two claims of Proposition (f), and the window)" |
| Proof of (P) | A0e:58–62 | 307–308 | DUPLICATE | The re-derivation of (d)'s window arithmetic ($q_n(M)\le C_q\sqrt n+1$, $\log\{ep/q_n\}\le1+A\log n$) goes; it is in the proof of (d), l.206–207 (ZC-12). Same union bound, same $c_2<c_1$ |
| Proof of (P$^+$) | A0e:63–67 | 309–312 | UNCHANGED | Union bound and $\sz\le q'$, verbatim |
| Proof of (i) | A0e:68 | 313 | UNCHANGED | |
| Proof of (ii) | A0e:69–71 | 314–316 | WRITING | Same two steps |
| Proof of (iii) | A0e:72 | — | DUPLICATE | The pointer moved into the statement |
| Proof of (iv) | A0e:73–76 | 317–320 | UNCHANGED | Units and the unit-noise invariance, verbatim |
| Proof of (v) | A0e:77–79 | 321–322 | WRITING | (DG), (ND) cite (f). The source line "for $1\le j\le\min(m,p-\sz)$, …" repeats (f)'s proof (l.228–229). (W): the same three facts from (g) |
| Remark 1 (clipping at $p$; unions outside $\Om$) | A0e:82–85 | — | TANGENT / DUPLICATE | Repeats (ND)'s condition $\min\{p,\sz+m\}\le q'$ in the statement; nothing cites it (A1 Step 4 says it itself) |
| Remark 2 (events are design-only; non-constant response) | A0e:85–86 | — | DUPLICATE | "functions of $x_1,\dots,x_n$ only" is at l.19. The non-constant response is the posterior-definition step of the Theorem 1 proof, not a design fact |
| Remark 3 ($M=1$ admissible) | A0e:86–88 | 326–327 | UNCHANGED | **Kept** (lead's correction 1) |

## (b) Lines before → after, per item

| Item | Before | After |
|---|---|---|
| Design events | 21 | 18 |
| `lem:B-aux-subg` | 30 | 30 |
| `prop:B-conc` statement | 25 | 25 |
| `prop:B-conc` proof: preamble / (a) / (b) / (c) / (d) / (e) / (f) / (g) | 9 / 21 / 34 / 85 / 4 / 17 / 11 / 17 = 198 | 8 / 14 / 22 / 79 / 4 / 11 / 10 / 8 = 161 (incl. blank lines) |
| `lem:B-window` + remark | 24 | 24 |
| Section opening ($M_E$, $M_C$) | 17 | 2 |
| `lem:B-des` statement | 38 | 37 |
| `lem:B-des` proof | 24 | 18 |
| Remarks after `lem:B-des` | 7 | 2 |
| **Total** (with blank lines and the header comment) | **388** | **327** |

## (c) Removed, with the reason
1. The roadmap of the A0e opening: "This section turns the assumptions … of Section `sec:B-cited`" (A0e:5–7), and "The constants $M_E$ and $M_C$ serve Proposition `thm:th-dist`, through `lem:B-des`. The constant $M^{\rm sel}_E$ serves Proposition `thm:th-select`, through `lem:B-floor`; there $\varphi$ is the constant of A7$'$(a)" (A0e:14–16). TANGENT.
2. **$M^{\rm sel}_E:=2s^2\bar\kappa/\varphi^2$** (A0e:11). Its only consumer is `lem:B-floor`/`thm:th-select`, which are being removed tonight. **If `lem:B-floor` survives, the assembler must restore this definition.**
3. The proof of (P)'s re-derivation of the window arithmetic (A0e:61–62). DUPLICATE of the proof of (d).
4. The restated display in (ii) (A0e:37–38). DUPLICATE of the definition of $\mathcal E_2(q)$. The "in particular" claim stays.
5. The proof of (iii) (A0e:72). Moved as a pointer into the statement.
6. Remarks 1 and 2 after `lem:B-des` (A0e:82–86). TANGENT/DUPLICATE. None carries a `\label`. Grep of A1–A7, B* for `rem:` labels from A0e l.1–89: none exist.
7. In (b): "Only one upper tail is needed, so no factor $p$ appears" (A0i:255). Commentary. Also the re-displayed Chernoff bound for $\xi$ (A0i:247–249). DUPLICATE (ZC-8).
8. The A0c:314–315 reference to `thm:th-select` (the sentence itself is kept).

## (d) Labels
- **Kept:** `lem:B-aux-subg`, `prop:B-conc`, `lem:B-window`, `lem:B-des`, `eq:B-aux-zeta`, `eq:B-aux-signal`,
  `eq:B-aux-E2`, `eq:B-aux-dom`, `eq:B-aux-onedir`, `eq:B-aux-centred` (the `eq:` labels are used only inside the proof;
  grep finds no outside use). All item letters are kept: subg (i)–(iv); B-conc (a)–(g); window (a), (b); B-des (P), (P$^+$),
  (i)–(v), (DG), (ND), (W), and the alias (iv)$'$ in words.
- **Not placed by this unit:** `sec:B-design` (A0e:3). It is cited by `A0_preliminaries` l.27, `A0b` l.69, 95, 99, 124,
  `A0d` l.6, 11, `A0g` l.47, 85, 182, `A0i` l.7. The assembler must put it on the heading of the section that holds
  `lem:B-des`.
- **Dropped / created:** none.

## (e) Doubts and findings (not fixed silently)
1. **Target.** 327 lines against 300–320. The remaining text is the statements other sections cite by letter, plus every
   proof step. See the result note at the top.
2. **BLM (2013) citation for subg (i)–(ii): not adopted.** CITA item 1a: Theorem 2.1 assumes $EX=0$ and a two-sided tail
   bound. So the citation needs our centring step (Jensen) plus the §2.3 tail bound, which is text and not a numbered
   theorem. That is not "the published statement is exactly the claim". Also, BLM 2013 is not in `refs.bib`, and the
   saving is about 3 lines. The proof is kept.
3. **Pre-existing, minor.** (a) applies subg(i), which bounds $\P(\abs Y>t)$, to the event $\{\abs{\bar\zeta_j}\ge\frac12\}$.
   The bound for "$\ge$" holds by the same Markov step ($\P(Y\ge t)\le e^{-\lambda t}\E e^{\lambda Y}$). Text left as in
   the source.
4. **Pointer imprecision (pre-existing).** `A4_cor2g_part1` l.238 says the events are defined "in Lemma `lem:B-des`". They
   are defined in the design-events paragraph (as before, in A0d), which here sits just before the lemmas of the block.
   Nothing changes for the reader.
5. **`A4_cor2g_part1` l.267 todo** ("reconcile $c_\psi/4\ge g_0$ with $g_0=c_\psi/8$"): the two are consistent. (iii)
   proves $c_\psi/4$, and $c_\psi/4\ge c_\psi/8=g_0$. Both values are kept in (iii).
6. **(W) range.** `lem:B-des`(W) is stated for $0\le t\le M\log n$, while A1's restatement (I-3)(v)(W) says "every real
   $t\le M\log n$". The source form is kept; for $t<0$ the proof also works ($m_n$ nondecreasing), but (ND) needs
   $m\ge0$. Flag for the assembly writer (Z-A).
7. **Remark 2 content.** "The non-constant response holds $\P^*$-a.s. under A1" was in the removed remark. Theorem 1's
   proof must carry it where the posterior is defined (Thm 1 assembly; A1 Step 5 already has $\mathcal N$).

## (f) Cor 2G team constraints → where they are met

| Constraint | T1_design.tex line |
|---|---|
| `lem:B-des` for a general integer window $q\ge1$ | 270 ("let $q\ge1$ be an integer and $q'=\min(q,p)$"); $q=q_n(M)$ appears only in the extra sentences of (P), (P$^+$), (W), as in the source |
| Events $\mathcal E_0,\mathcal E_1,\mathcal E_2(q),\mathcal E^+_{\rm des}(q)$ by name; deterministic $\beta^*$; no response law | 6–17 (definitions, deterministic $\bstar$ at 14); 276 (deterministic $\bstar$ in (P$^+$)); the statement 269–305 contains no law of $y$ |
| (i), (iii), (iv), (v)(DG) lettered as now, present content | 283–285, 288–289, 290–294 (units of $\sigs^2$), 298–299 |
| (P$^+$) usable at $q_n(1)$ with $n_B$ and $c_2$ | 276–279 with (P) 272–275 ($n_B$, $c_2$) and the $M=1$ remark 326–327 |
| $g_0=c_\psi/8$, $c_D=g_0/(1+g_0)$, $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$ | 13; 70 and 266; 266; 266 |
| Items stated in units of $\sigma_*^2$ keep that form | (iv) 290–294 |
| `prop:B-conc` (a)–(g), present hypotheses, arbitrary $q$ | 56, 58, 63, 65, 68, 70, 74 |
| `lem:B-aux-subg` (i)–(iv) all kept | 26–31 |
| Remark "$M=1$ is always admissible" | 326–327 |

## (g) Every citation of `lem:B-des`, `prop:B-conc` (and `lem:B-window`) by letter in later files

Found by grep over `Manuscript/jrssb_draft/appendix/*.tex`, `sections/*.tex` and the draft root.

| File:line | Cites | Exists with same letter and content? |
|---|---|---|
| A1_thm1 l.62 | `lem:B-window` (I-2): $q_n(M)\le(C_qM+1)\log n$, A4/A5 at the window, $n_M$ | yes: (a) 245–248, (b) 249 |
| A1_thm1 l.68 | `prop:B-conc` + `lem:B-des` (I-3): $c_1$, $c_2$, $n_B$, $\mathcal E^+_{\rm des}(q)=\mathcal E_1\cap\mathcal E_2(q)\cap\mathcal E_0$ | yes: 13, 65–67, 16–17 |
| A1_thm1 l.77 | `lem:B-des`(P$^+$), uses $\sz\le q$ under A2 | yes: 276–279 |
| A1_thm1 l.79–88 | "(numbering of `lem:B-des`)": (i), (iii), (iv)$'$, (v)(W) | yes: 283, 288, 290 (alias in words), 301 |
| A1_thm1 l.148 | `lem:B-des`(v)(W), (P$^+$) | yes |
| A1_thm1 l.308 | `lem:B-des`(v)(DG) | yes: 298–299 |
| A4_cor2g_part1 l.238 | definitions of $\mathcal E_0,\mathcal E_1,\mathcal E_2(q),\mathcal E^+_{\rm des}(q)$ "in `lem:B-des`" | the events are in the design-events paragraph, 6–17 (pre-existing; doubt 4) |
| A4_cor2g_part1 l.267 | `lem:B-des` items (i), (iii), (iv)$'$, (v) | yes: 283, 288, 290 (alias), 296 |
| A4_cor2g_part2 l.510–514 | `lem:B-des` at $q=q_n(1)$ ("$M=1$ admissible"), $n_B$; (P$^+$); (i), (iv)$'$ | yes: remark 326–327; 272–279; 283; 290 |
| A5_cor3 l.21 | `lem:B-des` (label) | yes: 269 |
| A5_cor3 l.517–521 | `lem:B-des` at $q_n(1)$; "the condition of its part (P) applied with $M=1$"; (P$^+$), (i), (ii), (iv) | yes: 272–275 (second sentence of (P)), 276, 283, 286 (both claims of (ii) kept), 290 |
| A0f l.37 | `prop:B-conc`(d) ($n_B$) | yes: 65–67 |
| A0f l.44, 141, 144 | `lem:B-window`(a), (b) | yes |
| A0f l.99, 167–173, 191 | `lem:B-des`(i), (P), (P$^+$), (iv), (v)(W) | yes |
| A0b l.98 | `prop:B-conc`(f) ($c_D$) | yes: 70 |
| A0b l.124 | (P), (DG), (W) as conclusions of `lem:B-des` | yes |
| A0b l.69, 119 | `lem:B-window` ($q_n(M)$, $n_M$) | yes |
| A0e l.109, 133, 136, 140, 141, 192, 207 (B-floor block, other team; being removed) | `lem:B-window`(a); `prop:B-conc`(a), (c), (d), (e), measurability of (c) | yes: all kept with present hypotheses |
| A0g l.38 (older selection proof; being removed) | `lem:B-window`(a) with $M=1$ | yes: 245, and the $q_n(1)$ sentence 263–264 |

No surviving proof outside this unit cites an `eq:B-aux-*` label of the unit (grep).

## (h) Source sentences mentioning the labels being removed tonight
(`thm:th-select`, `thm:th-mis`, `cor:th-many`, `cor:th-fixed`, `lem:B-floor`, `lem:B-unif`, `sec:B-proof-S`, `sec:B-proof-M`)

| Source | Sentence | Done |
|---|---|---|
| A0e:11 | $M^{\rm sel}_E:=2s^2\bar\kappa/\varphi^2$ (in the display) | removed (only consumer `lem:B-floor`; see (c) 2) |
| A0e:14–16 | "The constant $M^{\rm sel}_E$ serves Proposition `thm:th-select`, through Lemma `lem:B-floor`; there $\varphi$ is the constant of Assumption A7$'$(a)." | removed |
| A0c:314–315 | "… the window $q_n:=q_n(1)$ used in the proof of Proposition `thm:th-select`: …" | kept without the `thm:th-select` clause (263–264) |
| A0d:75–122, A0i:18–48, 203–401, A0e:17–88 | none of these labels occur | — |

The new file cites none of these labels (checked by grep).
