LEDGER CHECK: FAIL (1)

Judge ruling (`phase2/HAIKU_RULING.md`): item 30 is notation only ($\beta^*_O=\beta^*_k$ when $O=\{k\}$); accepted, no edit. Check CLEAN.

Checked: Corollary 3, phase 2, round 2 (ledger check of JUDGE_RULINGS §6, plus §5 and §7 mapping). Mechanical; no mathematics.

- Ledger: `Theory_work/LEDGER.md` on origin/main, commit **f70f7863** (read with `git show origin/main:Theory_work/LEDGER.md`).
- File: `Theory_work/Dept/cor3/COR3.md` on `dept/theory-cor3` `5ca94bbd`, sha256(16) 607739c11f4d4721.
- Comparators: `phase2/round2/MERGED.md` sha256(16) fd3c1aa8635294f8; `phase1/PROPOSAL_FINAL.md` sha256(16) cdfc5d6d542bb733; `phase2/round2/JUDGE_RULINGS.md` sha256(16) 642a8b0c129fa47a.
- Checked: 2026-12-06 12:49.

## Normalisation (only these; nothing else)

1. Outer spaces stripped; `\|` read as `|`; table cells split on ` | ` only.
2. Line wraps inside a quoted passage joined with one space; a leading `> ` of block quotes stripped. Line breaks elsewhere are markup, reported as such.
3. A trailing period of a bold header line dropped (`**Headline.**` = `**Headline**`).
4. Bold/italic markers around a whole status word ignored.
5. Abbreviation vs full word (`cand.` vs `candidate form`) is a FLAG, not a FAIL.
6. Heading levels in PROPOSAL_FINAL shifted by one (`##` to `###`); list marker `2. ` of Lemma D⁺ in PF §3.4 ignored as markup.

## Results

| # | item | PASS/FAIL/FLAG | detail |
|---|---|---|---|
| 1 | 6.1 L-01 text, Part B = ledger | PASS | identical after removing table escapes (276 chars) |
| 2 | 6.1 L-02 text, Part B = ledger | PASS | identical after removing table escapes (144 chars) |
| 3 | 6.1 L-03 text, Part B = ledger | PASS | identical after removing table escapes (56 chars) |
| 4 | 6.1 L-04 text, Part B = ledger | PASS | identical after removing table escapes (354 chars) |
| 5 | 6.1 L-05 text, Part B = ledger | PASS | identical after removing table escapes (255 chars) |
| 6 | 6.1 L-06 text, Part B = ledger | PASS | identical after removing table escapes (138 chars) |
| 7 | 6.1 L-07 text, Part B = ledger | PASS | identical after removing table escapes (913 chars) |
| 8 | 6.1 L-08 text, Part B = ledger | PASS | identical after removing table escapes (609 chars) |
| 9 | 6.1 L-09 text, Part B = ledger | PASS | identical after removing table escapes (470 chars) |
| 10 | 6.1 L-10 text, Part B = ledger | PASS | identical after removing table escapes (116 chars) |
| 11 | 6.1 statuses (all ten 'passed'; L-08 'passed; Thm M REVISIT (wording only)') | PASS | ledger Status column: L-01..L-07, L-09, L-10 = 'passed'; L-08 = 'passed; Thm M REVISIT (wording only)' |
| 12 | 6.2 every tag is L-01..L-10 or 'L-28 onward' in the header; no removed row cited | PASS | tags seen: L-01 x2, L-02 x2, L-03 x2, L-04 x2, L-05 x2, L-06 x2, L-07 x5, L-08 x4, L-09 x2, L-10 x4, L-28 x1; 'L-28 onward' only on line 20 (header, before Part A) |
| 13 | 6.2 aliases; 'Ledger ID' column of Part B agrees | PASS | A8(a) -> L-08, part (a); A8(b) -> L-08, part (b); A9′ -> L-09; A10 -> L-10; A3 -> L-03; A4 -> L-04; A5 -> L-05; A6 -> L-06; A7′(a) -> L-07, part (a); A7′(b) -> L-07, part (b) |
| 14 | 6.3 L-01 names Corollary 3 with qualifier | PASS | ledger: 'via A9′'; expected 'via A9′' |
| 15 | 6.3 L-02 names Corollary 3 with qualifier | PASS | ledger: 'via A10'; expected 'via A10' |
| 16 | 6.3 L-03 names Corollary 3 with qualifier | FLAG | ledger: 'Part II, cand.'; expected 'Part II, candidate form'. Same substance; 'cand.' is an abbreviation of 'candidate form' (FLAG, not FAIL) |
| 17 | 6.3 L-04 names Corollary 3 with qualifier | FLAG | ledger: 'Part II, cand.'; expected 'Part II, candidate form'. Same substance; 'cand.' is an abbreviation of 'candidate form' (FLAG, not FAIL) |
| 18 | 6.3 L-05 names Corollary 3 with qualifier | FLAG | ledger: 'Part II, cand.'; expected 'Part II, candidate form'. Same substance; 'cand.' is an abbreviation of 'candidate form' (FLAG, not FAIL) |
| 19 | 6.3 L-06 names Corollary 3 with qualifier | FLAG | ledger: 'Part II, cand.'; expected 'Part II, candidate form'. Same substance; 'cand.' is an abbreviation of 'candidate form' (FLAG, not FAIL) |
| 20 | 6.3 L-07 names Corollary 3 with qualifier | FLAG | ledger: '(II-b), cand., (a) and (b)'; expected '(II-b), parts (a) and (b)'. Both (II-b) and (a) and (b) present; 'cand.' abbreviates 'candidate form' and 'parts' is not written (FLAG, not FAIL) |
| 21 | 6.3 L-08 names Corollary 3 with qualifier | PASS | ledger: '(a) Part I, (b) (I-b)'; expected '(a) Part I, (b) (I-b)' |
| 22 | 6.3 L-09 names Corollary 3 with qualifier | PASS | ledger: 'Part II'; expected 'Part II' |
| 23 | 6.3 L-10 names Corollary 3 with qualifier | PASS | ledger: 'Part II'; expected 'Part II' |
| 24 | 6.3 no other active row names Corollary 3 | PASS | rows naming Corollary 3 outside L-01..L-10: none (all inactive) |
| 25 | 6.3 name reads 'Corollary 3 (phase 1, proposed)' before the signature | PASS | file status is 'awaiting signature'; the ledger name is the pre-signature form in all ten rows |
| 26 | 6.4 Part A = PROPOSAL_FINAL §0, §1.1–§1.7 (heading levels +1); note 3 = §7 text | PASS | the only difference is note 3 of §1.5 (COR3 vs PROPOSAL_FINAL §1.5 note 3); COR3 note 3 = §7 replacement text (normalised, exact); 47 blocks compared (headings, paragraphs, list items, quotes); headings shifted by one level; 0 equal blocks differ only in line breaks (markup, not a failure) |
| 27 | 6.5 Lemma D⁺ block in C.6 = PROPOSAL_FINAL §3.4 (word for word) | PASS | block of 8 lines in COR3 (C.6, line 565) vs 8 lines in PF §3.4 (item 2, line 403); the list marker '2. ' of PF and line breaks are markup |
| 28 | 6.6 count 1: two nearest candidates, ρ^{\|j−k\|} in C.10 and in the ledger note | PASS | same formula in both (markup normalised) |
| 29 | 6.6 count 2: independent blocks, b−1 in C.10 and in the ledger note | PASS | same formula in both (markup normalised) |
| 30 | 6.6 count 3: equal correlation, γ_j in C.10 and in the ledger note | FAIL | C.10 has the ruled form β^*_k; the ledger Note 4 has β^*_O (a different symbol, not markup). The ruling's own text also reads β^*_k, so C.10 agrees with the ruling and the ledger note is the odd one out. Left for HQ: the ledger note is on main and is not edited here. |
| 31 | §5/§7 diff: every hunk of COR3 vs MERGED maps to an edit | PASS | 12 hunks, all mapped; 12 edit rules matched |
| 32 | §5 and §7 exact strings (replacement texts present; removed texts absent; kept texts present) | PASS | 10 exact-text checks passed |
| 33 | 6.1 rows L-01..L-10 at the header commit 1e31c2b6 = at current main f70f7863 | PASS | statement, theorems and status cells of L-01..L-10 are identical at 1e31c2b6 and f70f7863; the commits differ only by Note 6 and a change-log line (git diff: 3 insertions in Theory_work/LEDGER.md) |
| 34 | Provenance: commit named for the Part B row texts | FLAG | file header names main 1e31c2b6 (the commit checked here is f70f7863); the Part B note names main 2d20f754. Both are stated in the file; the rows are compared to f70f7863 above. Stale provenance, not a text change. |

## Per-row detail (ledger rows, Part B, tags, users)

- **L-01** — ledger status `passed`; Theorems column: `Thm D (density) ✓; Thm S(a) (inclusion) ✓; Thm S(b), Cor S1 ✓; Cor M1 (many candidates) via A9′; Theorem 5; Corollary 3 (phase 1, proposed) via A9′`
- **L-02** — ledger status `passed`; Theorems column: `Thm D (density) ✓; Thm S(a) (inclusion) ✓ ($s_0\ge1$); Thm S(b), Cor S1 ✓ ($s_0\ge1$); Cor M1 (many candidates) via A10; Theorem 5; Corollary 3 (phase 1, proposed) via A10`
- **L-03** — ledger status `passed`; Theorems column: `Thm D (density) ✓; Thm S(a) (inclusion) ✓; Thm S(b), Cor S1 ✓; Cor M1 (many candidates) cand.; Theorem 5; Corollary 3 (phase 1, proposed): Part II, cand.; Corollary 2G (B1, proposed): cand.`
- **L-04** — ledger status `passed`; Theorems column: `Thm D (density) ✓; Thm S(a) (inclusion) ✓; Thm S(b), Cor S1 ✓; Cor M1 (many candidates) cand.; Theorem 5; Corollary 3 (phase 1, proposed): Part II, cand.; Corollary 2G (B1, proposed): cand.`
- **L-05** — ledger status `passed`; Theorems column: `Thm D (density) ✓; Thm S(a) (inclusion) ✓; Thm S(b), Cor S1 ✓; Cor M1 (many candidates) cand.; Theorem 5; Corollary 3 (phase 1, proposed): Part II, cand.; Corollary 2G (B1, proposed): cand.`
- **L-06** — ledger status `passed`; Theorems column: `Thm D (density) ✓ (with A4, A5); Thm S(a) (inclusion) ✓ (with A7′(a)); Thm S(b), Cor S1 ✓ (with A7′(a)); Cor M1 (many candidates) cand.; Theorem 5; Corollary 3 (phase 1, proposed): Part II, cand.; Corollary 2G (B1, proposed): cand.`
- **L-07** — ledger status `passed`; Theorems column: `Thm S(a) (inclusion) ✓ for (a), per strong $j$ for (b); Thm S(b), Cor S1 ✓ (both parts); Cor M1 (many candidates) cand. (selection) for (a) and (b); Theorem 5; Corollary 3 (phase 1, proposed): (II-b), cand., (a) and (b); Corollary 2G (B1, proposed): cand., (a) and (b) in Part II, (b) in Part I, and (a) in Part I when $\varkappa=1$ (L-31 when $\varkappa>1$)`
- **L-08** — ledger status `passed; Thm M REVISIT (wording only)`; Theorems column: `Thm M (any law) ✓; Corollary 3 (phase 1, proposed): (a) Part I, (b) (I-b)`
- **L-09** — ledger status `passed`; Theorems column: `Cor M1 (many candidates) ✓; Corollary 3 (phase 1, proposed): Part II`
- **L-10** — ledger status `passed`; Theorems column: `Cor M1 (many candidates) ✓; Corollary 2G (B1, proposed); Corollary 3 (phase 1, proposed): Part II`

Part B rows (assumption | Ledger ID | Used by):
- A8(a) | L-08, part (a) | (I-a), (I-b)
- A8(b) | L-08, part (b) | (I-b)
- A9′ | L-09 | (II-a), (II-b)
- A10 | L-10 | (II-a), (II-b)
- A3, candidate form | L-03 | (II-a), (II-b)
- A4, candidate form | L-04 | (II-a), (II-b)
- A5, candidate form | L-05 | (II-a), (II-b)
- A6, candidate form | L-06 | (II-a), (II-b)
- A7′(a), candidate form | L-07, part (a) | (II-b)
- A7′(b), candidate form, $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$ | L-07, part (b) | (II-b)

## Diff hunks, COR3 vs MERGED (line ranges: MERGED → COR3)

| MERGED lines | COR3 lines | edit mapped to |
|---|---|---|
| 1–1 | 1–1 | §5.1 title |
| 3–10 | 3–12 | §5.2 header: status paragraph (replaces MERGED lines 3–10) |
| 12–29 | none | §5.3 'Merge notes' section deleted |
| 49–49 | 33–33 | §5.5 contents line: '· H script of the numerical check' deleted |
| 51–51 | 35–35 | §5.3 'Round-2 changes' heading removed; §5.4 readings line kept in header |
| 53–74 | 37–37 | §5.3 'Round-2 changes' table and closing paragraph removed; §7 header line added |
| 205–209 | 168–174 | §7 note 3 replaced (whole note; Part A) |
| 1142–1143 | 1107–1108 | §5.5 Part E, numerical check, first sentence |
| 1145–1145 | 1110–1110 | §5.5 'My run reproduces the judge's table:' → 'Output:' |
| 1157–1157 | 1122–1122 | §5.5 enumeration check: '(same script, last lines; …Part H)' |
| 1190–1191 | 1155–1156 | §7 F-4 last sentence |
| 1236–1287 | none | §5.5 Part H (script of the numerical check) dropped |

## Part A note-3 exception

- COR3 note 3 (normalised) = §7 text: yes

## FAIL details: first differing character (60 characters of context each side)

### FAIL 30: 6.6 count 3: equal correlation, γ_j in C.10 and in the ledger note

- detail: C.10 has the ruled form β^*_k; the ledger Note 4 has β^*_O (a different symbol, not markup). The ruling's own text also reads β^*_k, so C.10 agrees with the ruling and the ledger note is the odd one out. Left for HQ: the ledger note is on main and is not edited here.
- first differing character: position 17 (0-based, within the normalised strings)
- side A: `\gamma_j=\beta^*_O\rho/\{1+(|\mathcalC|-1)\rho\}`
- side B: `\gamma_j=\beta^*_k\rho/\{1+(|\mathcalC|-1)\rho\}`

