# O1a port: the single O1a paper commit on top of D5 — report of agent O1a-PORT, Team T1

2026-12-09. Branch `port/o1a-final`, one commit directly on `port/d5-final` @ `eaed4e1d`. Not pushed.
Inputs: `tex_wp/O1a/T1_contraction.tex` and `tex_wp/O1a/T1_thm1.tex` at `origin/dept/theory-t1-short` @ `a6112f36`
(`tex_wp/` itself is unchanged between `a820422c`, the D5 input, and `a6112f36`, so O1a is a diff against exactly the
units D5 ported).

## 1. What this commit contains

1. **Contraction block of `A1_thm1.tex`** (under `\subsubsection{...}\label{T1s:sec-contract}`): `lem:B-aux-transfer` +
   paragraph + `prop:B-contract` + proof replaced by `O1a/T1_contraction.tex`, with its 2-line unit header stripped,
   `T1s:mn` → `eq:B-mnt` (2 occurrences, both `\eqref`), and `port/d5_cites.py --apply` run on it (3 citations, the same
   three as in D5: `lem:B-score`(e),(h) → `A2:invariance`, `A0t:condlaw`(b); `lem:B-score`(a) → `A2:closedform`;
   `lem:B-score`(h) → `A0t:condlaw`(b)). Remark `T1s:rem-sm` comes with the unit (placed after the proof).
   Check: the block in `A1_thm1.tex` equals the unit after these two mechanical steps, byte for byte.
2. **Theorem 1 passages**: the 4 hunks of `diff tex_wp/T1_thm1.tex tex_wp/O1a/T1_thm1.tex` (Events item; Steps 2–3;
   Step 5 $\mathcal G$; Step 5 union bound) applied with `patch`. Check (script, `difflib`): the changed lines of
   `A1_thm1.tex` outside the contraction block and the header comment are identical, line for line, to the changed
   lines of the `wp → O1a` diff (31 = 31). So no bridge, no roadmap sentence; the D5 cuts, the `A3:R`(o),(a)–(d)
   Cor 2(i) cut and "(trivial if $S=S^+$)" are untouched.
3. **Header comment** (l.2–4): "(fixed-design lemma; transfer lemma and contraction bound)" → "(fixed-design lemma;
   contraction bound)", plus one line saying the O1a units come from `tex_wp/O1a` (`a6112f36`).
   **Heading**: `\subsubsection{From the sample to the population, and the contraction bound}` →
   `\subsubsection{The contraction bound}` (label `T1s:sec-contract` kept; it is not cited anywhere).
4. **`d5_cites.py`** on the whole of `A1_thm1.tex` after the port: 0 changes (dry run prints nothing).
5. **`eq:B-mnt`**: defined once (`A1_thm1.tex` l.62, the $m_n(t)$ display in Definition `def:B-fd`); cited by
   `\eqref{eq:B-mnt}` in `A0b_notation.tex` l.89 and twice in the new contraction block (l.359, l.418). `T1s:mn`: 0 hits.
6. **`A0b_notation.tex` l.109**: `$G_t$, $\mathcal T_{1,t}$, …` → `$G_t$, $\mathcal E_{\rm des}(q)$, $\mathcal I_t$,
   $\mathcal H_t$, $\mathcal G$`. Every other row of `A0b_notation.tex`, `A0_preliminaries.tex`, `A0a_setting.tex`
   checked: no other mention of the transfer lemma, $\mathcal T_{1,t}$, $\mathcal E^{\rm tr}$, $d_{\rm tr}$, the
   transfer $\eta_n^2$, Sauer, VC or BBL. Row l.113 ($\bar s$; $C_X$, $M_X$, $n_X$; $C_T$, "$C_T=4[34(A+7)+8]$") kept:
   $C_T$ stays in $C_{\rm ct}$ as slack.
7. **`refs.bib`**: `BoucheronBousquetLugosi2005`, `AnthonyShaweTaylor1993`, `Sauer1972` removed (29 lines), after
   `git grep` showed 0 citations of each in `Manuscript/jrssb_draft/**/*.tex`. BibTeX: 0 warnings before and after.

## 2. Greps (`git grep -F`, all `.tex` in `Manuscript/jrssb_draft/`, and `refs.bib`)

| Pattern | `.tex` hits | `refs.bib` hits |
|---|---|---|
| `lem:B-aux-transfer` | 0 | 0 |
| `T_{1,t}` | 0 | 0 |
| `E^{\rm tr}`, `E^{\mathrm{tr}}` | 0, 0 | 0, 0 |
| `d_{\rm tr}`, `d_{\mathrm{tr}}` | 0, 0 | 0, 0 |
| `Sauer1972`, `BoucheronBousquetLugosi2005`, `AnthonyShaweTaylor1993` | 0, 0, 0 | 0, 0, 0 |
| `def:B-msharp` | 0 | 0 |
| also: `T1s:mn}`, `eta_n^2(`, `Sauer`, `Vapnik`, `Chervonenkis` | 0 each | 0 each |

(`$\eta_n$` still occurs in `A2_thm2.tex` and `A4_cor2g_part1.tex`; that is the unrelated ridge quantity
$1/((n+1)N\varphi_0^2)$ of those proofs. "transfer lemma" in `A4_cor2g_part2.tex` is Corollary 2G's own Part II.)

## 3. Build (`port/build_paper.sh`: pdflatex, bibtex, pdflatex ×3; clean copies in a scratch directory)

| | `eaed4e1d` | this commit |
|---|---|---|
| LaTeX errors | 0 | 0 |
| undefined references / citations | 0 / 0 | 0 / 0 |
| multiply defined labels | 0 | 0 |
| Overfull `\hbox` | 3 | the same 3, none in T1 text: 19.1pt `A3_thm3.tex` l.138–141; 1.6pt `A4_cor2g_part2.tex` l.479–484; 15.9pt `A7_thm5.tex` l.767–774 |
| BibTeX warnings | 0 | 0 |
| pdfTeX "destination with the same identifier" | 54 (42× `equation.A.29`, 4× `A.49`, 8× `A.53`) | 60 (48× `equation.A.29`, same others) |
| hyperref "Token not allowed" | 6 | 6 |

The +6 duplicate-destination warnings are all `equation.A.29` and all fall inside `A4_cor2g_part1.tex` (14 → 20;
`A4_cor2g_part2`, `A5`, `A6` zones unchanged at 24, 4, 12); none is emitted in `A1_thm1.tex`. They are the pre-existing
kind and move with page breaks in that file (the D5 build saw 60 → 54 the other way). Pre-existing, unchanged: the 4
rendered "[TODO: import: THM2 Part A …]" strings in §A.4. The tracked `Manuscript/jrssb_draft/main.pdf` was not rebuilt
or committed.

### Pages (start pages from `main.aux`; a section ends on the page where the next one starts)

| | `eaed4e1d` | this commit | change |
|---|---|---|---|
| whole paper | 191 | **190** | −1 |
| §A.1 (`app:prelim` → `app:thm1`) | pp. 47–63 (16) | pp. 47–63 (16) | 0 |
| §A.2 (`app:thm1` → `app:thm2`) | pp. 63–74 (11) | pp. 63–73 (10) | −1 |
| A.2.3 contraction (`T1s:sec-contract` → `A1:sec:const`) | pp. 68–71 | pp. 68–70 | — |
| `prop:B-contract` | Proposition A.32, p. 69 | Proposition A.31, p. 69 | (lemma removed) |
| `T1s:rem-sm` | — | Remark A.32, p. 70 | new |
| Theorem 1's proof (A.2.5 → A.2.6) | pp. 71–73 | pp. 71–72 | — |
| §A.3 start (`app:thm2`) | p. 74 | p. 73 | layout only |
| §A.4 start (`app:thm3`) | p. 84 | p. 84 | 0 |

Non-empty `pdftotext -layout` lines (approximate; display math splits lines): §A.2 482 → 460; A.2.3 (contraction)
114 → 91; A.2.5 (proof of Theorem 1) 60 → 59.

### Source lines (`wc -l`)

| File | `eaed4e1d` | this commit |
|---|---|---|
| `A1_thm1.tex` | 647 | **628** (−19) |
| `A0b_notation.tex` | 155 | 155 |
| `refs.bib` | 952 | 923 |

`git diff --stat`: `A1_thm1.tex` +69/−88, `A0b_notation.tex` +1/−1, `refs.bib` −29.

## 4. Files touched (vs `eaed4e1d`)

`Manuscript/jrssb_draft/appendix/A1_thm1.tex`, `Manuscript/jrssb_draft/appendix/A0b_notation.tex`,
`Manuscript/jrssb_draft/refs.bib`, `Theory_work/Dept/short/t1/O1a_PORT_REPORT.md` (this file, new).

## 5. Open notes

1. The O1a unit files and `O1a.notes.md` stay on `dept/theory-t1-short`; this commit does not add `tex_wp/O1a/` to the
   D5 line.
2. `O1a.notes.md` §6 doubts 2 ($m_n(t)$ read for the full vs the retained design) and 3 (Step 4's (W) could cite Step 2)
   are carried over unchanged, as ordered.
