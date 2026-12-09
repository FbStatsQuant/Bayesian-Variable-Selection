# D5 wave 2: the single D5 commit on `origin/main` — report of agent D5-PORT, Team T1

2026-12-09. Branch `port/d5-final`, one commit directly on `origin/main` @ `7d8444f3`. Not pushed.
Inputs: `d5/tools` @ `75555925` (D5-TOOLS, built on `c1ee9f97`, an ancestor of `7d8444f3`); the five Wave-1 units at
`origin/dept/theory-t1-short` @ `a820422c` (`tex_wp/T1_{design,scale_hell,thm1,core,contraction}.tex`).

## 1. What this commit contains

1. **D5-TOOLS (`75555925`).** `git diff c1ee9f97 75555925` applied to `7d8444f3`. No `Manuscript/` file differs between
   `c1ee9f97` and `7d8444f3`, so it applied without conflict; after it, `Manuscript/` was byte-identical to `75555925`. The four
   `Theory_work/Dept/short/t1/` files (`D5_TOOLS_REPORT.md`, `port/d5_cites.py`, `port/d5_translit.py`, `port/D5_CITES.md`) were
   added unchanged. No other file of `7d8444f3` was touched.
2. **The four lead refinements.**
   1. `A0t:weights`(c) dropped. `git grep` over `Manuscript/jrssb_draft/` before the change: no citation of `A0t:weights`(c)
      or of `lem:B-aux-prior`(b) (the only lettered citations are `lem:B-aux-prior`(a): `A1_thm1` and `A4_cor2g_part1` l.87;
      the Wave-1 units cite (a) only). Item (c) and its proof removed; title now `[prior weights: sums and tails]`;
      the provenance comment updated. `A0i` crosswalk `lem:B-aux-prior`: "(a) is Lemma A2:weights(a) (for $k=k'$ both sides
      equal $1$; the ratio $w(k+1)/w(k)=(k+1)/(2p-1-k)$ is proved in Lemma A0t:weights)." Consequent tool edits: in
      `port/d5_cites.py` the map entry `lem:B-aux-prior`(b) → `A0t:weights`(c) is removed; in `port/D5_CITES.md` that row is
      marked dropped.
   2. `A0t:condlaw`(a): every statement clause of (a) and (b) kept; the statement of (a) now cites Lemma A2:closedform for the
      model marginal. Proof of (a): the marginal is Lemma A2:closedform; the two conditional laws are read off the square
      completed in the proof of Lemma A2:slab ($a=n$, $\mathsf A=X_S$, $Y=\tilde y$, $v=\tau^2$), with the inverse-gamma step in one
      line. The marginal-likelihood display and Sylvester's identity are gone. Proof of (b) unchanged.
   3. `A0b_notation.tex` row $c_D$: `Proposition~\ref{prop:B-conc}(f)` / `Proposition~\ref{prop:B-conc}` →
      `Lemma~\ref{lem:B-des}(f)` / `Lemma~\ref{lem:B-des}`.
   4. `B_assumptions.tex` (proof of `A1:lem:super`): `(proof of Lemma~\ref{lem:B-aux-prior})` → `(proof of Lemma~\ref{A0t:weights})`.
3. **The five Wave-1 units (`a820422c`)**, assembled by a script that follows `port_t1.py` at `c1ee9f97` (unit headers stripped;
   `T1s:mn` → `eq:B-mnt`):
   - `A1_thm1.tex` = header comment + `T1_thm1` up to `\subsubsection{Constants and what they depend on}` +
     `\subsubsection{The fixed-design lemma}\label{T1s:sec-core}` + `T1_core` +
     `\subsubsection{From the sample to the population, and the contraction bound}\label{T1s:sec-contract}` + `T1_contraction` +
     the rest of `T1_thm1`. **No** bridge paragraph, **no** Table `T1s:tab-bridge`, **no** two-line roadmap sentence after the
     `T1s:sec-core` heading (heading kept). The Cor 2(i) `A3:R`(o),(a)–(d) cut and "(trivial if $S=S^+$)" come with the units.
   - `A0e_design.tex`: everything after `\subsubsection{Random design}\label{sec:B-design}` replaced by `T1_design`.
   - `A0c_tools.tex`: the block from `\paragraph{Setting of the next lemma.}` to EOF (scale reduction, Hellinger bound)
     replaced by `T1_scale_hell`; the crosswalk lemmas `lem:B-post`, `lem:B-score` before it untouched.
   - I read the word diff of the three files against the D5-TOOLS state: every change is a Wave-1 edit (Astra cuts, the R6
     design lemma, the Cor 2(i) cut, the $S=S^+$ note, the dropped roadmap). Header comments of `A1_thm1.tex` and
     `A0e_design.tex` updated to say how they were assembled.
4. **`d5_cites.py --apply`** on Theorem 1's blocks only: `A1_thm1.tex` (21 citations), `A0e_design.tex` (1), and the scale/Hellinger
   block of `A0c_tools.tex` (2; run on that block cut out to a scratch file and pasted back, so the crosswalk lemmas were not
   seen by the script). Not run on `B_assumptions.tex`, `A0i_cited_proofs.tex`, `A2`–`A7`. A second (dry) run finds nothing.
   `A0e_design.tex` l.176: `Lemma~\ref{lem:B-score}(d) and~(b)` → `Lemma~\ref{A2:smoother}(e)`; the following verb made
   singular ("which concerns the design alone").
   After the run, `A1_thm1.tex`, `A0e_design.tex` and `A0c_tools.tex` cite none of `lem:B-post`, `lem:B-score`,
   `lem:B-aux-det/-chi/-prior/-tail/-mix` (only `lem:B-aux-ridge`, `-core`, `-transfer`, `-subg`, which are their own lemmas).
5. **Section 3 edits.**
   1. `A4_cor2g_part1.tex` Inputs: "… \ref{lem:B-aux-tail} of Section~\ref{app:prelim} and Lemma~\ref{lem:B-aux-ridge} of
      Section~\ref{app:thm1} are used as stated, …".
   2. `A5_cor3.tex` Step 2: the `\todo` replaced by "(the response is constant with probability $0$ under A9$'$, by
      Lemma~\ref{A3:R}(a) and~\eqref{T1s:null})". (`A5_cor3.tex` l.623 has another, pre-existing `\todo`, out of scope.)

## 2. Checks

| Check | Result |
|---|---|
| T2 untouched | `A2_thm2.tex` identical to `7d8444f3`. In `A0t_tools.tex`, the 10 lemma+proof blocks labelled `A2:*` (slab, closedform, invariance, smoother, weights, summaries, chisq, scalar, sampvar, isometry) are byte-identical to `7d8444f3`; the 11 `A2:*` labels are the same set. Only the file's opening comment/sentence (D5-TOOLS) and the `A0t:*` additions differ. |
| `prop:B-conc` | one occurrence in `Manuscript/jrssb_draft/`: `\begin{lemma}[Design events]\label{lem:B-des}\label{prop:B-conc}` (`A0e_design.tex:55`). `Proposition~\ref{prop:B-conc}`: 0 hits. Both labels resolve to Lemma A.22. |
| `def:B-msharp` | 0 hits. |
| `eq:B-mnt` | defined once, `\begin{equation}\label{eq:B-mnt}` on the $m_n(t)$ display inside Definition `def:B-fd` (`A1_thm1.tex:59`); cited once, `\eqref{eq:B-mnt}` in the `A0b` row $m_n(t)$. `A1_thm1.tex` refers to $m_n(t)$ by name and does not `\eqref` it. |
| `T1s:tab-bridge` | gone from the text (one mention left, in the `A1_thm1.tex` header comment saying it was removed). |
| Scale seam | `A0b_notation.tex` l.136–138 (paragraph "Coded quantities and the three scales", under the scale table): "Sections~\ref{sec:model} and~\ref{sec:results} write $(\theta_S,v)$ for the standardised working parameters, $\mathcal D_n$ for the data, and $d_j$, $D_X$, $P^\perp_{\one}$ for $\hat s_j$, $D_x$, $C$. This appendix writes $(\vartheta_S,\tau^2)$ for the standardised draw, $(\theta_S,v)=(s_y\vartheta_S,s_y^2\tau^2)$ for the response scale and $D_n$ for the data." |

## 3. Build (`port/build_paper.sh`: pdflatex, bibtex, pdflatex ×3; clean copy in a scratch directory)

| | `7d8444f3` | this commit |
|---|---|---|
| LaTeX errors | 0 | 0 |
| undefined references / citations | 0 / 0 | 0 / 0 |
| multiply defined labels | 0 | 0 |
| Overfull `\hbox` | 3 | the same 3, none in D5 text: 19.1pt `A3_thm3.tex` l.138–141; 1.6pt `A4_cor2g_part2.tex` l.479–484; 15.9pt `A7_thm5.tex` l.767–774 |
| other warnings | 60 pdfTeX "destination with the same identifier (equation.A.n)", 6 hyperref "Token not allowed" | 54 and 6 (both pre-existing kinds) |

Also pre-existing and unchanged: 4 rendered "[TODO: import: THM2 Part A …]" strings in §A.4 (same count before and after).
The tracked `Manuscript/jrssb_draft/main.pdf` was not rebuilt or committed.

### Pages (start pages from `main.aux`; a section ends on the page where the next one starts)

| | `7d8444f3` | this commit | change |
|---|---|---|---|
| whole paper | 195 | **191** | −4 |
| §A.1 (`app:prelim` → `app:thm1`) | pp. 47–67 (20) | pp. 47–63 (16) | −4 |
| §A.2 (`app:thm1` → `app:thm2`) | pp. 67–78 (11) | pp. 63–74 (11) | 0 |
| §A.3 (`app:thm2` → `app:thm3`) | pp. 78–89 (11) | pp. 74–84 (10) | −1 (layout only; T2 text unchanged) |
| Theorem 1's printed proof (A.2.5 → A.2.6) | pp. 76–77 | pp. 71–73 | — (straddles a page break) |

Non-empty `pdftotext -layout` lines (approximate; display math splits lines, ±3 noise, cf. the unchanged §A.3):
§A.1 1018 → 835; §A.2 516 → 482; §A.3 504 → 501; A.2.5 (proof of Theorem 1) 58 → 60.

### Source lines (`wc -l`)

| File | `7d8444f3` | this commit |
|---|---|---|
| `A0_preliminaries.tex` | 40 | 42 |
| `A0a_setting.tex` | 68 | 68 |
| `A0b_notation.tex` | 156 | 155 |
| `A0t_tools.tex` | 263 | 378 |
| `A0c_tools.tex` | 266 | 155 |
| `A0e_design.tex` | 333 | 215 |
| `A0i_cited_proofs.tex` | 130 | 32 |
| §A.1 files together | 1256 | 1045 |
| `A1_thm1.tex` | 705 | 647 |
| `A4_cor2g_part1.tex`, `A5_cor3.tex`, `B_assumptions.tex` | 810, 884, 725 | 810, 884, 725 |

### Rendered text at the gate items (`pdftotext`)

- `eq:B-mnt`, display in Definition A.28 (p. 64): "The size cutoff of the fixed-design lemma is
  $m_n(t):=\min\{K, s_0+\lceil\ldots\rceil\}$ ($t\in\R$). **(A.10)**" — an equation number.
- `eq:B-mnt`, citation in the `A0b` notation table (p. 50): row "$m_n(t)$ | size bound of the contraction result | **(A.10)**".
  (Same table, row $c_D$: "positive parameter of (ND); $c_D=g_0/(1+g_0)$ in Lemma A.22(f) | Definition A.28; Lemma A.22".)
- `A4_cor2g_part1` Inputs: "Inputs. Lemmas A.16, A.17, A.18, A.19, A.23, A.25, A.26 of Section A.1 and Lemma A.29 of
  Section A.2 are used as stated, only as deterministic facts or for the conditional law of a posterior draw; every step
  using the law of the data is proved here."
- `A5_cor3` Step 2: "Work on E with a non-constant response (the response is constant with probability 0 under A9′, by
  Lemma A.49(a) and (A.17)). The posterior is defined, …" — no `\todo` box.
- `A0b` scale tie (p. 48): "Sections 2 and 4 write $(\theta_S,v)$ for the standardised working parameters, $\mathcal D_n$ for the data,
  and $d_j$, $D_X$, $P^\perp_{\mathbf 1}$ for $\hat s_j$, $D_x$, $C$. This appendix writes $(\vartheta_S,\tau^2)$ for the standardised
  draw, $(\theta_S,v)=(s_y\vartheta_S,s_y^2\tau^2)$ for the response scale and $D_n$ for the data."

## 4. Files touched (vs `7d8444f3`)

`Manuscript/jrssb_draft/appendix/`: `A0_preliminaries`, `A0a_setting` (D5-TOOLS only), `A0b_notation`, `A0t_tools`,
`A0c_tools`, `A0e_design`, `A0i_cited_proofs`, `A1_thm1`, `A4_cor2g_part1`, `A5_cor3`, `B_assumptions` (`.tex`).
`Theory_work/Dept/short/t1/`: `D5_TOOLS_REPORT.md` (new, as in `75555925`), `D5_PORT_REPORT.md` (this file),
`port/d5_cites.py` (new; prior-(b) map entry removed), `port/d5_translit.py` (new, as in `75555925`), `port/D5_CITES.md`
(new; prior-(b) row marked dropped).

## 5. Open notes

1. `D5_TOOLS_REPORT.md` is committed as written at `75555925`; its §2 row "prior (b) → `A0t:weights`(c)" and §6 items 1–3
   are superseded by refinements 1–2 here and by the Wave-1 "$S=S^+$" note.
2. `T1_design.tex`'s header comment is stripped in the port (as `port_t1.py` does); its notes file stays on `dept/theory-t1-short`.
3. Fast-forward: `origin/dept/theory-a1-short` is at `c1ee9f97`, an ancestor of `7d8444f3`, so `port/d5-final` fast-forwards it.
