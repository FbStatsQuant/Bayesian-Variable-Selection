# D5 part 1 (parts A, B, F of `D5_PLAN.md`): report of agent TOOLS, Team T1

2026-12-09. Branch `d5/tools`, from `origin/dept/theory-a1-short` @ `c1ee9f97`. One local commit, not pushed.
Sources read: `D5_PLAN.md`, `JOINT_CELL.md` §7, §9–§12, `tex_wp/J3_additions.tex`, `J3_crosswalk.tex`, `J3.notes.md`,
`SYMBOLS_FINAL.md`, `tex_wp/T1_bridge.tex` (all at `origin/dept/theory-t1-short` e75dcfe4); the manuscript files at
`c1ee9f97`. No statement, label or item letter of Team T2 (`A2:*`) was changed. No mathematics was added: every
statement below already existed in one of the two copies.

## 1. What moved where

| Object | Before (c1ee9f97) | After |
|---|---|---|
| Tools file `A0t_tools.tex` | last in §A.1 (A.1.6), "self-contained … does not use the notation of Sections A.1.2–A.1.5" | right after the notation (A.1.3); opening reworded: it gives once the tools that the proofs of Theorems 1, 2 and later results share, in the notation of Section A.1.2 |
| Setting of the added lemmas ($\mathsf M_S$, $P_{X_S}$) | `A0c` setting paragraph of `lem:B-score` | `A0t`, paragraph "Setting of the next lemmas", after `A2:smoother` |
| `lem:B-score`(g), (h) | `A0c`, with proof | `A0t:condlaw`(a), (b), with proof (J3 item 1) |
| `lem:B-score`(f) | `A0c`, with its own proof | `A0t:ridgefit`, proof from `A2:smoother`(a)–(c) (J3 item 2) |
| `lem:B-aux-det`(a), (c) | `A0i`, with proof | `A0t:det`(a), (b) (J3 item 3) |
| `lem:B-aux-mix` | `A0i`, with proof | `A0t:mix` (J3 item 6) |
| `lem:B-aux-tail`(a), (b), `lem:B-aux-prior`(b) | `A0i`, with proof | `A0t:weights`(a), (b), (c), after `A2:weights` (J3 item 4) |
| `lem:B-post`, `lem:B-score` | `A0c`: statements, settings, proofs, remarks | `A0c`: thin crosswalk lemmas, old labels and letters, no proof (`lem:B-post`(c) and its remark gone: no consumer) |
| `lem:B-aux-det`, `-chi`, `-prior`, `-tail`, `-mix` | `A0i`: statements and proofs | `A0i`: thin crosswalk lemmas, old labels and letters, no proof |
| `lem:B-aux-ridge` | `A1_thm1.tex` | unchanged there (J4); the J3 copy was not added |
| Bridge paragraph + Table `T1s:tab-bridge` | `A1_thm1.tex`, conventions | removed |
| Tie to the main text's letters | bridge paragraph | two sentences in `A0b_notation.tex`, paragraph "Coded quantities and the three scales", under the scale table (the only place) |
| `\input` order in `A0_preliminaries.tex` | a, b, c, e, i, t | a, b, **t**, c, e, i; roadmap rewritten |

Section numbers after the move: A.1.1 setting, A.1.2 notation, A.1.3 tools (`sec:B-posttools`), A.1.4 deterministic
tools (`sec:B-tools`: crosswalks `lem:B-post`, `lem:B-score`; scale reduction; Hellinger bound), A.1.5 random design,
A.1.6 auxiliary lemmas (`sec:B-cited-proofs`: five crosswalks). All labels kept.

## 2. Old lettered items → surviving items

Every lettered citation of the seven old labels in the whole manuscript (grep, all `*.tex`) uses only: post (a), (b),
(d); score (a)–(h); det (b), (c); chi (a); prior (a); tail (a), (b), (c); mix (whole); plus unlettered citations. Each
of these letters is in its crosswalk lemma. `lem:B-post`(c): no citation anywhere (grep), dropped as `JOINT_CELL` §11
says. Every match below was verified by reading both statements (old text at `c1ee9f97`, new text in `A0t_tools.tex`).

| Old item | Surviving item | Verified | Remark |
|---|---|---|---|
| post (a), (b), (d) | `A2:summaries` 1, 2, 3 | read both | (b): HPM $=S_0$ for any tie rule follows from "unique maximiser"; the crosswalk says so |
| score (a) | `A2:closedform` | read both | $\varpi\propto w$ on $\Omega$ |
| score (b) | `A2:smoother`(e) | read both | "$\upsilon_n$ increasing, $\upsilon_n(0)=1$, $\sup=n+1$" is not in (e)'s statement; the crosswalk gives $f(\lambda)=n+1-n/(\lambda+1)$, from which all three are read off |
| score (c) | `A2:smoother`(d) | read both | |
| score (d) | `A2:smoother`(e) | read both | $j=1$, floor $g=\lambda$ on the larger set; $\lambda=0$: (e)'s unconditional $1\le D'/D$ (T2's (e) states it, so `J3.notes.md` D3 is void) |
| score (e) | `A2:invariance`(i), (ii) | read both | |
| score (f) | `A0t:ridgefit` | identical statement | proof now from `A2:smoother`(a)–(c) (J3) |
| score (g), (h) | `A0t:condlaw`(a), (b) | identical statements | |
| det (a), (c) | `A0t:det`(a), (b) | identical statements | |
| det (b) | `A2:smoother`(e) | read both | $\mathsf A=X_S$, $\mathsf A'=X_{S'}$; column order covered by the sentence after the lemma ("(d), (e) apply to $S\subseteq T$"); $S'=S$ trivial |
| chi (a), (b) | `A2:chisq`(a), (b) | read both | the event bound $\P(\chi^2_d>2d+3x)\le e^{-x}$ is one inclusion away; the crosswalk writes it. (a) also has the monotonicity in $d$ T2 needs |
| prior (a) | `A2:weights`(a) | read both | (a) is for $k<k'$; $k=k'$ trivial (crosswalk says so) |
| prior (b) | `A0t:weights`(c) | identical statement | no consumer |
| tail (a), (b) | `A0t:weights`(a), (b) | identical statements | |
| tail (c) | `A2:weights`(c) | read both | stronger, allows $s_0=0$; for $j\ge1$, $j=0$ trivial |
| mix | `A0t:mix` | identical statement | |

Crosswalk wording checked against the items as they stand. Changes to `J3_crosswalk.tex`: (i) `lem:B-score`(d) and
`lem:B-aux-det`(b) now cite `A2:smoother`(e) itself for $1\le D'/D$ (T2's (e) states it unconditionally; J3 pointed at
the sentence after the lemma); (ii) (d) rewritten with "one column adjoined" to avoid the clash of the item's $j$ with
(e)'s $j$. Nothing was kept with its proof: every cited letter is delivered.

## 3. Lines and pages

| File | Lines before | Lines after |
|---|---|---|
| `A0_preliminaries.tex` | 40 | 42 |
| `A0a_setting.tex` | 68 | 68 |
| `A0b_notation.tex` | 156 | 155 |
| `A0t_tools.tex` | 263 | 388 |
| `A0c_tools.tex` | 266 | 168 |
| `A0i_cited_proofs.tex` | 130 | 31 |
| §A.1 files together (with `A0e` 333, unchanged) | 1256 | 1185 |
| `A1_thm1.tex` | 705 | 675 |

Pages (`port/build_paper.sh`, full paper): **195 → 193**. §A.1 (`app:prelim` to `app:thm1`): **pp. 47–67 (20 pp) →
pp. 47–65 (18 pp)**. The A0t file alone: 4 pp (63–67) → 8 pp (49–57). Build: 0 undefined references, 0 undefined
citations, 0 multiply defined labels, 0 errors. Overfull boxes: the same three as at `c1ee9f97` (19.1pt, 1.6pt,
15.9pt, none in text written here). Every old label resolves (`lem:B-post` A.16, `lem:B-score` A.17,
`lem:B-aux-det`–`-mix` A.24–A.28, `lem:B-aux-ridge` A.30). With `d5_cites.py` applied to a scratch copy: same figures,
193 pp.

## 4. Notation (part B)

`port/d5_translit.py <src> <out>` (style of `tr2_apply.py`): rules M (macro for macro: C1, C7, C8, C10–C13), S (the
θ/ϑ/v/σ²/τ² swap, through placeholders, only on a file still in the legacy notation), H (exact-context edits, each must
match once). Run on `A0a`, `A0b` (all rules) and `A0c`, `A0i` (M only: no-ops there, a check). Re-running it on its own
output changes nothing (checked).

Hand edits (H rules, listed in the script):
- H-a1 `A0a`: "$\Pin{S}$ is the posterior probability $\pis{S}$ of Section 2.2" → "… is the posterior probability of $S$ in Section 2.2" ($\pi(S\mid y)$ has no counterpart).
- H-b1, H-b2 `A0b` rows $C$; $\hat s_j$, $D_x$, $s_y$: "Defined in" now also names §A.1.3, where those symbols are defined.
- H-b3–H-b5 rows $X$, $\tilde y$; $z_S=X_S^\top\tilde y$; $Q_S$ with $\tilde y$ (C9 is context-dependent).
- H-b6 row $D_S$: defined in §A.1.3 (was `lem:B-score`). H-b9 row $\upsilon_n$, $\mathsf M_S$, $P_{X_S}$, $\mathsf r_g$: "the $f$ of Lemma `A2:smoother`", defined in §A.1.3 and `A0t:ridgefit`. H-b10: two rows → `A0t:mix`.
- H-b7 row $\pi(S)$, $\Pi(S\mid D_n)$ ($\pis{S}$ goes). H-b8 row $\mathcal P_n$ deleted; H-b11 the proof-domain paragraph says "data sets with a defined posterior (Section 2.2)" instead of $\mathcal P_n$ (dictionary §5 row 4).
- H-b12 scale table: original-units variance "$\sigma^2=v$" (dictionary §3); the tie sentences (below).
- Outside the script: A0t (opening sentence; lemma titles of the additions in T2's lower-case style; the proof of `A0t:weights`(b) reworded: "For $k\ge1$ it is Lemma A2:weights(a) with $(0,k)$ in place of $(k,k')$, since $w(0)=\frac12$; and $1/w(0)=2$" — J3's "with $k=0$" was ambiguous); the crosswalk lemmas; the A0c/A0i introductions; A0_preliminaries roadmap; A1_thm1 bridge removal (and its header comment).

**The seam with Section 2.** Sections 2 and 4 (not edited) write $(\theta_S,v)$ for the standardised working
parameters, $\mathcal D_n$ for the data, and $d_j$, $D_X$, $P^\perp_{\mathbf 1}$. The appendix writes $(\vartheta_S,\tau^2)$
for the standardised draw, $(\theta_S,v)=(s_y\vartheta_S,s_y^2\tau^2)$ for the response scale, $D_n$, $\hat s_j$, $D_x$, $C$.
This is said once, in `A0b_notation.tex` under the scale table ("Coded quantities and the three scales"):
"Sections 2 and 4 write $(\theta_S,v)$ for the standardised working parameters, $\mathcal D_n$ for the data, and $d_j$,
$D_X$, $P^\perp_{\mathbf 1}$ for $\hat s_j$, $D_x$, $C$. This appendix writes $(\vartheta_S,\tau^2)$ for the standardised draw,
$(\theta_S,v)=(s_y\vartheta_S,s_y^2\tau^2)$ for the response scale and $D_n$ for the data." I added $d_j$, $D_X$, $P^\perp_{\mathbf 1}$
to the brief's list because the notation table's "Defined in" column points at (2.4), which writes those letters.
The standardised response is $\tilde y$ in both (main text macro `\ty`), and $Q_S$ is the main text's own letter.

Extension of the dictionary (silent there): `\E^*` → `\Es` ($E^*$, the companion of C13 `\P^*` → `\Ps`; `A2_thm2` writes $E^*$).

Old-notation symbols left in `A0*.tex` outside comments (`git grep`): (1) the tie sentence in `A0b` (quotes the main
text's $d_j$, $P^\perp_{\mathbf 1}$, $\mathcal D_n$ on purpose); (2) `A0_preliminaries.tex` l.21, 23: `\providecommand` of
`\Pin`, `\SSq` (no-ops in the paper; `A4_cor2g_part1`, `A7`, `B*`, `sections/` still use these macros). `A0e_design.tex`
has none.

## 5. Citations (part F)

`port/d5_cites.py` and `port/D5_CITES.md` (letter map; every citation in `A1_thm1.tex`, the design block of
`A0e_design.tex`, the scale lemma of `A0c_tools.tex`; and in the units `tex_wp/T1_*.tex`, `tex_wp/O1a/*.tex`). Not
applied in this commit (those blocks are W1–W4's; PORT applies it to their final units). Idempotent; comments untouched;
"(2c)" after `lem:B-aux-chi`(a) is recognised as a local item and left.

## 6. Unresolved / for the lead

1. `A0t:weights`(c) (= `lem:B-aux-prior`(b)) has no consumer (J3 D7). It is kept, as the brief adds all J3 items; dropping
   it and the crosswalk letter saves about 6 lines.
2. `A0t:condlaw`(a)'s first sentence and its "integrating out … Sylvester" proof lines duplicate `A2:closedform` (J3 D5);
   kept (pure extraction). About 5 lines if the lead accepts citing `A2:closedform`.
3. After `d5_cites.py`, Theorem 1 cites `A2:weights`(a) at one place with $k=k'$ possible (T1_core l.198, $S^+=S$) and
   `A2:weights`(c) for $j\ge1$ only (fine). The $k=k'$ case is $1\le1$; the gate may want "(trivially for $k=k'$)" in W1's text.
4. `A0t:mix` keeps J3's local $\bar a_n:=a_0+\frac n2$, which equals the standing $\nu$ (dictionary §4 item 2).
5. The tools file now runs 8 pp. inside §A.1 before Theorem 1's design lemmas; the crosswalk lemmas cost about 1 page.
