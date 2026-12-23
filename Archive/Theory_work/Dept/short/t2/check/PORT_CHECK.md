**Verdict: PASS WITH FIXES.** The LaTeX says what the frozen markdown says. No sentence of the proof is missing or changed in meaning. Every cross-reference points to the right item. Seven small findings, all MINOR; four of them ask for a one-line edit.

# Port check: THM2_SHORT.md v1.1 against A0t_tools.tex and A2_thm2.tex

- Reference: `Theory_work/Dept/short/t2/THM2_SHORT.md` (last commit 98db3b49, "v1.1 FROZEN"), sections 3, 4 and 5.
- Text under check: `Manuscript/jrssb_draft/appendix/A0t_tools.tex` (263 lines) and `A2_thm2.tex` (500 lines) in the checkout `t2-a1-integration`, HEAD ab7a4a37, working tree clean. The checked-out branch there is named `t2/a1-cut`, not `dept/theory-a1-short`; the commit is the one named in the brief.
- Checker: independent; wrote none of the text. Nothing was edited in either checkout except this file.

## Method

1. Both tex files and section 4 of the markdown were read in full, side by side.
2. A script turned both texts into word streams (each formula one token, labels replaced by the markdown numbers through the label map) and compared them piece by piece in proof order. Every difference it printed is listed below; there are no others.
3. A second script checked that every `\ref` and `\cite` of the two files has a target in the draft tree, and that no `A2:` label is defined twice.

## Findings

| id | severity | tex file : line | md line | markdown | tex | what to change |
|---|---|---|---|---|---|---|
| P1 | MINOR | A0t_tools.tex : 50 | 178–179 | "`$m(S)=\iint … d\beta\,d\sigma^2$. By Tonelli and`" (inline) | "`\[m(S)=\iint … d\beta\,d\sigma^2\]. By Tonelli and`" | Not in the list of known differences (a third inline formula was displayed, this one in Part A). The full stop is left after the display and will start the next line. Move it inside: `…d\sigma^2.\]` then `By Tonelli and`. |
| P2 | MINOR | A2_thm2.tex : 400 and 423 | 644 and 666 | "`\text{ if A7′(b) holds at }n`"; "`\text{ under A7′(b)}`" | "`\text{ if A7'(b) holds at }n`"; "`\text{ under A7'(b)}`" | Inside `\text` the prime is a typed apostrophe; it prints as a closing quote, not as the prime used everywhere else. Write `A7$'$(b)` in both places. |
| P3 | MINOR | A2_thm2.tex : 5 | none (added sentence) | — | "The statements are in Section~\ref{sec:res-select}; the working model, the constants … and the indices $n_{C_q+1}$, $n_\beta$ are those defined there." | Two of the items are not defined in that section. The working model is in Section 2 (`sec:set-post`, `02_model_method.tex` l.72). $n_\beta$ is defined in A7′ (`03_assumptions.tex` l.120). The constants and $n_{C_q+1}$ are there (`04_main_results.tex` l.47–56). Reword, for example: "the working model is that of Section~\ref{sec:set-post}; the constants … and the index $n_{C_q+1}$ are defined there; $n_\beta$ is the index of A7$'$(b)". |
| P4 | MINOR | A0t_tools.tex : 237; A2_thm2.tex : 380 | 303; 626 | "Moore–Penrose"; "A1–A6" | the same, with a raw non-ASCII dash | The only two non-ASCII characters in the two files. Elsewhere the tex writes `--` (A2 l.388 "A1--A6", l.499 "Moore--Penrose"). Replace by `--`. |
| P5 | MINOR | A0t_tools.tex : 41 | 175 | "**Lemma A.2 (closed form of the posterior; this is Δ0).**" | "`\begin{lemma}[closed form of the posterior]`" | Not in the list of known differences. "this is Δ0" is dropped. Harmless: Δ0 is a tag of the signed proof and is used nowhere else in section 4. No change needed. |
| P6 | MINOR | A2_thm2.tex : 487 | 717 (and 104–107) | "*Note 5.* The first claim is Lemma A.6(1). Let $q\in(0,1)$ and …" | "For every data set with a defined posterior and every set $B$ of models, …: this is Lemma A.6(1). Under (b), the rule ``$\mathrm{PIP}_j>q$'' returns $S_0$ with probability at least … For the second claim let $q\in(0,1)$ and …" | The tex writes out both claims of the note, not only the first. Both are word for word note 5 of section 1.4 of the markdown (l.104–107). Harmless. No change needed. |
| P7 | MINOR | A2_thm2.tex : 492 | 721 | "*Note 7.* It is (M) as used in Step 6 ("In probability")." | "\emph{In-probability form.} It is (M) as used in Step 6 (``In probability'')." | "It" pointed at note 7 of the statement. In the tex it has only the heading to point at. The content of the note ($K_\varepsilon=C_E/\varepsilon$, $n'_\varepsilon$) is in (M), l.426–427, so nothing is lost. Optional: "The in-probability form of (b) is (M) as used in Step 6". |

No finding of severity ERROR, MISSING or ALTERED.

## Check 1: sentences

Word-level result, piece by piece (markdown lines → tex lines):

| piece | md | tex | differences |
|---|---|---|---|
| Organisation (md section 3) | 127–138 | A2 7–18 | none (after "Theorem FD" → "Proposition") |
| Standing notation | 149–157 | tools 10–17, A2 28–29 | the split of the "$p$ stands for $p_{\rm ret}$" sentence only |
| Part A, Lemmas A.1–A.6 | 161–254 | tools 21–157 | P1, P5; list numbers "1. 2. 3." of Lemma A.6 are produced by `enumerate` |
| Row setting, Lemmas B.1–B.3 | 258–327 | tools 176–263 | "In this part" → "In Lemmas B.2 and B.3 and in Part B of Section …" |
| Lemma B.5 | 329–390 | A2 36–107 | none |
| Setting of Part C to $\tau_j$ | 394–430 | A2 110–151 | none |
| Lemma C.1 | 432–441 | tools 159–174 | the citation is written with `\citet[\S4.1, p.~1325]`; the journal name and volume go to the bibliography |
| Lemma C.2 to the end of Part C | 443–622 | A2 155–374 | two inline formulas displayed (A2 l.167, l.173), punctuation moved inside the display |
| Part D | 624–724 | A2 378–496 | P2, P6, P7 and the listed changes of headings and of "∎ (a)", "∎ (b)", "∎ (Corollary 1)" |
| Facts used without proof | 728–739 | A2 498–500 | the listed rewording; the bracket on the list of the signed proof is dropped; "decision D6 of CP-A" is dropped |

Inside every lemma, proof and step the order of the sentences is the same.

Sentences added in the tex and not in the markdown (all harmless, all part of the move, except P3):
- tools l.7–8: "This section is self-contained. Its notation is fixed in the next paragraph and is the notation of Section~\ref{app:thm2}; it does not use the notation of Sections …".
- A2 l.5: see P3.
- A2 l.33–34: the opening of Part B that points to the tools section.
- A2 l.153: "Lemma~\ref{A2:chisq} (chi-square facts) is in Section~\ref{sec:B-posttools}."
- A2 l.25: "elementary **and standard**" (markdown l.144: "elementary").
- A2 l.130: the proposition has the title "fixed-design bound" (the markdown gives Theorem FD no title).
- A2 l.500: "The only cited result is the pair of tail bounds in Lemma C.1(a)." (listed).
- Labels with no printed text: `A2:partA`–`A2:partD`, `A2:snr` (proof of B.5(ii)), `A2:superset` (proof of C.6(a)), `A2:signal` (Signal step of C.7), `A2:assemble` (first step of the proof of FD), `A2:eq:B.1`.

## Check 2: cross-references

- Each lemma label sits on the right lemma: A.1 `A2:slab` (tools 21), A.2 `A2:closedform` (41), A.3 `A2:invariance` (63), A.4 `A2:smoother` (77), A.5 `A2:weights` (111), A.6 `A2:summaries` (140), C.1 `A2:chisq` (159), B.1 `A2:scalar` (180), B.2 `A2:sampvar` (199), B.3 `A2:isometry` (218); B.5 `A2:design` (A2 36), FD `A2:FD` (130), C.2 `A2:sizetail` (155), C.3 `A2:goodprob` (218), C.4 `A2:ongood` (239), C.6 `A2:supersums` (269), C.7 `A2:sagainst` (301), A.7 `A2:ratelb` (464).
- Each display label sits on the display with the same tag: (B.1) l.85, (C.1) l.148, (C.2) l.171, (C.3) l.177, (C.4) l.195, (C.5) l.305, (C.6) l.348, (C.7) l.349, (D.1) l.423. `A2:M` prints "M" (l.425).
- With the labels replaced by the markdown numbers, every reference in the tex is the same as in the markdown, at the same place, with the same item letter. This covers every use of every `A2:` label in the two files.
- "§1.1" became `sec:model` in the tools file (the working model and the prior: Section 2, which contains them) and `sec:set-post` in Part D (the convention for data sets without a defined posterior: that subsection contains the paragraph, `02_model_method.tex` l.156). Both are right.
- No undefined `\ref`. No `A2:` label defined twice in the draft tree. `LaurentMassart2000` is in `refs.bib`.
- Lists: the items (a)–(e) of A.4, (a)–(d) of A.5, (o), (i)–(iv), (vi), (vii) of B.5 and (a)–(d) of C.4 are typed by hand, so they print as in the markdown. Lemma A.6 uses `enumerate`; `main.tex` does not change its labels, so it prints 1, 2, 3, as the proof and the citations "(1)", "(2)", "(3)" need.

## Check 3: the known differences

Each one is confirmed and harmless.
- The move of Part A, Lemma C.1 and Lemmas B.1–B.3 to `A0t_tools.tex`. Order there: Part A, C.1, B.1–B.3. C.1 uses nothing of Part B, so the change of order is harmless. The head of A2 (l.20–22), the opening of Part B (l.33–34) and a line in Part C (l.153) point there.
- Standing notation: in the tools file; "In Parts A and C, $p$ stands for $p_{\rm ret}$" is "In Lemmas A.1–A.6 …" in the tools file and "In Part C …; in Part D, on the design event, $p_{\rm ret}=p$" in A2. Same content. "Throughout $n\ge3$" is in both.
- Plan: reworded; the note on the numbers of the signed proof is reduced to "there is no item (v)".
- Part D: headings in place of "Note 3/5/7/8"; "This proves part (a)/(b)"; "This proves Corollary 1". See P6 for the note on the rule.
- Facts: last paragraph of A2, with the added sentence on the only citation.
- Displays: the two inline formulas of Part C (l.167, l.173); displays broken over lines with `gathered` (Lemma A.1, B.5, setting of Part C, (C.1), C.2, (C.2), C.6, the threshold, Step 4, (D.1)). The formulas are unchanged.

Differences not in the list: P1 (a third inline formula displayed, in Part A), P2, P3, P4, P5, and the small additions listed under check 1.

## Check 4: the tools file on its own

No lemma of `A0t_tools.tex` uses a symbol that is defined only in `A2_thm2.tex`. The list is empty.

What the tools file takes from the main text (not from A2): "data set with a defined posterior" (l.10, 42, 142; Section 2); the working model and the prior of Section 2 (l.43, 55, 60); $\Pi(\cdot\mid D_n)$ (l.44, 64, 143); assumption A4 and its constant $L$ (l.177, 200–202, 220–221); $\beta^*_j$ (l.203, Lemma B.2, last sentence). So "self-contained" (l.7) is true inside the appendix, with these items read from Sections 2 and 3.

## Check 5: hypotheses and quantifiers of the statements

Identical word for word and formula for formula in: Lemmas A.1–A.6, B.1–B.3, B.5 (all items), the proposition FD, C.1, C.2, C.3, C.4, C.6, C.7, A.7. In particular: "integer $d\ge1$" (C.1); "for $n\ge3$" (B.2); "$q\ge1$ be an integer" (B.3); "Fix $n\ge\max\{3,2s,n_B\}$ at which A4 and A5 hold on every set of at most $q_n$ predictors" (B.5); "for every $n\ge n_{\rm FD}$ and every $p$ with $2\le p\le n^A$" (FD); "$n\ge16$" (C.2); "for $n\ge n_0$" (C.3); "For $n\ge n_0$, on $\mathcal G_n$" (C.4); "For $n\ge n_0$ and every integer $j_1\ge0$", "on $\mathcal G_n$" in (a) only (C.6); "For every data set with $Cy^r\ne0$" in (a), "For $n\ge n_0$, on $\mathcal G_n$, if …" in (b) (C.7). The only change in a statement head is P5 (the title of A.2).

## What was read in full

- Standing notation and Plan: md 142–157; tools 1–17; A2 1–29.
- Part A: md 159–254; tools 19–157.
- Part B: md 256–390; tools 175–263; A2 31–107.
- Part C: md 392–622; tools 158–174; A2 108–374.
- Part D: md 624–724; A2 376–496.
- Facts and citation: md 726–742; A2 498–500.
- Also md sections 1–3 (l.1–138), for the statement, note 5 and the organisation.

## What was not checked

- The mathematics. This check compares two texts; it does not re-verify the proof.
- The formulas, symbol by symbol, by eye. The script compared them after removing spaces, `\quad`, line breaks, `gathered`, `\tag` and `\label`; it found them identical except P2. This agrees with the earlier formula check.
- Compilation. The files were not compiled. The `\phantomsection … \@currentlabel` lines and `\ref*` were not tested.
- The printed lemma numbers. The tex numbers lemmas by its own counter; the names A.1, B.5, C.6 exist only as labels.
- Whether the statement and its notes in `sections/04_main_results.tex` agree with sections 1–2 of the markdown.
- Bold against italic emphasis.
- Two points that are the same in both texts and so are not port differences: the letter $K$ is the size cap in the standing notation and a sub-Gaussian constant in Lemma B.1(iv); the paper's Section 2 writes the working model with $(\theta_S,v)$ while the proof of Lemma A.2 integrates over $(\beta,\sigma^2)$.
