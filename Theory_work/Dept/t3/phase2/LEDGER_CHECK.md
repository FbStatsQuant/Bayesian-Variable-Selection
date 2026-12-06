LEDGER CHECK: NOT CLEAN (0 FAIL, 1 FLAG). The one FLAG is check 3: the sentence "Rows L-11 onward are not used." in Part B (THM3 l.276) names L-11 to say that it is not used. The judge's ruling exempts such statements of non-use, so the check is CLEAN if the judge applies that exemption. The second point under check 3 (the case condition "1 ≤ |S_0^C|" in §1.3(ii), which has no ledger row) is for the judge too. Checks 1, 2, 4, 5, 6, 7 and 8 are PASS.

## Scope and commits

- Worktree: `C:\Users\felip\BVS-wt\T3`, branch `dept/theory-t3`, HEAD `9ea99037` ("T3 STATE: THM3 final; Haiku launched"). The brief named `969c92d3`, which is an ancestor of HEAD. The only change between them is one line in `Theory_work/Dept/t3/STATE.md`. `Theory_work/Dept/t3/THM3.md` is byte-identical at `969c92d3` and in the worktree.
- Ledger: `git fetch origin` run; `origin/main` = `c494e06d`. `Theory_work/LEDGER.md` at `origin/main` is the blob last changed at `7464b947` (99 lines, 65,447 bytes, LF-normalised sha256 first 16 hex `99babcd17cea9810`, which matches the header of THM3).
- Signed inputs on `origin/main`: `Theory_work/Dept/t1/THM1.md`, `Theory_work/Dept/t2/THM2.md`, `Theory_work/Dept/cor3/COR3.md` (used in checks 6 and 8).
- `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` is not compared in this check. No [LS] comparison was needed.
- `phase1/PROPOSAL_FINAL.md` in the worktree is byte-identical to its commit `8769ef89`.
- MERGED: `phase2/round1/MERGED.md` in the worktree is byte-identical to commit `86919658`.
- Ruling: `phase2/round1/JUDGE_RULINGS.md` (commit `79f5321f`). The checks are in "What the Haiku ledger check must cover" (lines 240–256). The edit list is in "Edits for the final file" (lines 85–146).

## Normalisation applied (and nothing else)

- Ledger cells: outer spaces stripped. The table was split on unescaped `|`, and `\|` was read as `|` in every cell (rule from the brief).
- Checks 1, 2, 7 and 8: exact comparison after the normalisation above. Check 8 is the one exception: it compares text across line wraps, so it ignores whitespace only (see the check 8 detail).
- Hashes (check 6): CRLF→LF, then sha256, first 16 hex. No CR bytes exist in any compared file.
- Scripts used: `C:\Users\felip\AppData\Local\Temp\claude\2ac972e182c56bf6\b6917184-7bef-4e1f-9c43-145fadeb35fa\scratchpad\hc\` (`ledger.py`, `c234.py`, `diff5.py`, `quotes5.py`).

## Results

| # | item | PASS/FAIL/FLAG | detail |
|---|---|---|---|
| 1 | Part A (THM3 l.45–256) against PROPOSAL_FINAL §1.1–§1.5 (l.50–261), character for character | PASS | 212 lines each, 21,806 characters each, identical line by line. |
| 2 | L-08 quoted in §1.2, and the nine Part B statements, against the "Exact statement" cells of L-01…L-10 | PASS | 10 of 10 identical. Lengths in characters: L-01 276, L-02 144, L-03 56, L-04 354, L-05 255, L-06 138, L-07 913, L-08 609, L-09 470, L-10 116. Status "passed" in all ten rows. "REVISIT" absent from all ten rows. |
| 3 | Assumptions: §1.2 and §1.3 rows in Part B; no row from L-11 onward | FLAG | Every assumption named in §1.2 and §1.3 has a Part B row (see table below). One sentence names L-11 to say non-use: "Rows L-11 onward are not used." (l.276). Under the brief's rule this is a FLAG; the ruling says such a sentence is not to be flagged. One named condition has no row: "Suppose also $1\le|S_0^{\mathcal C}|$ (so $s_{\mathcal C}\ge1$)" in §1.3(ii). It is a case condition on the target, not a ledger row; the ledger handles the same kind of case condition as "$s_0\ge1$" in the Users cell of L-02. |
| 4 | Users cells: "Thm M (any law)" in L-08; "Cor M1 (many candidates)" in L-01…L-07, L-09, L-10 | PASS | All ten substrings present in the Users cell of main. |
| 5 | THM3 against MERGED (`86919658`): every hunk maps to E0, E1 or N1…N6; no hunk in Part A, Part B or the signed Part I block | PASS | 23 hunks (difflib). Mapping below. No hunk in Part A (l.45–256), Part B (l.257–293) or the Part I block (l.1216–1239). Each ruling text present, whitespace-normalised. One formatting note: see the detail. |
| 6 | The 12 hashes named in the header equal the LF-normalised sha256 (first 16 hex) of the files | PASS | 12 of 12 match at the commit the header names. 11 of 12 also match on `origin/main`. The 12th, `[P1F]`, is not on main; the header cites its commit `8769ef89`, where it matches. The two historic pins (THM1 at `330e884d`, ledger at `bf5f9795`) match at their commits and differ from main, as the header says. |
| 7 | Part I, L3-Δ0 … L3-Δ6, against §7 of PROPOSAL_FINAL, word for word | PASS | THM3 l.1216–1239 against PROPOSAL_FINAL l.706–729: 24 lines, identical (L3-Δ0–Δ6 and the confirmation paragraph). |
| 8 | §1.3(i), from "Then" to "only the constants.", against Dept/t1/THM1.md on main, Part A §1.3 | PASS | 882 characters, identical after whitespace normalisation (line wraps only). THM1 on main, §1.3 l.76–89; the span is l.81–89. |

### Check 3 detail (assumption rows)

| Named in Part A | Part B row |
|---|---|
| §1.2: A8 (sampling clause, (a)); A8(b) | "A8, sampling clause and (a)" (L-08 part (a)); "A8(b)" (L-08 part (b)) |
| §1.3: A3 candidate form, $2\le\lvert\mathcal C\rvert\le n^A$ | A3, candidate form (L-03) |
| §1.3: A9′ | A9′ (L-09) |
| §1.3: A10 | A10 (L-10) |
| §1.3: A4, A5, A6 candidate forms | A4, A5, A6, candidate form (L-04, L-05, L-06) |
| §1.3(ii): A7′(a), A7′(b) with $C_\beta>C_{\rm sel}$ | A7′(a) (L-07 part (a)); A7′(b) (L-07 part (b)) |
| §1.3(ii): $1\le\lvert S_0^{\mathcal C}\rvert$ (so $s_{\mathcal C}\ge1$) | no row (case condition; see FLAG) |

Part B has exactly the nine bullets L-01…L-07, L-09, L-10, plus the L-08 quote in §1.2. The only ID of L-11 or later in Part B is in the sentence at l.276.

### Check 5 detail (hunk mapping, THM3 line numbers in brackets)

- **E0 (title, status, Part M)** — 6 hunks: title l.1; status paragraph l.3 (E0.2); "Part M is the record of the merge." removed l.26; Part M (`## M.`) removed (block of 33 MERGED lines); "(Part M)" written as "(`phase2/round1/MERGED.md`, Part M)" at l.1162 and l.1189.
- **E1 (G-4)** — 1 hunk: l.1179.
- **N1 (C.0; Lemma R(d); C.13 Step 4)** — 4 hunks: C.0 "Probabilities" paragraph l.337; Lemma R(d) l.747; C.13 Step 4 transfer line l.865–866; C.13 Step 4 Borel-event sentence l.873.
- **N2 (D.2)** — 1 hunk: first sentence of D.2 l.1016.
- **N3 (C.10, Lemma R(e))** — 4 hunks: "centred" l.774; "independent of $(x_1,x_2,x_3)$" l.776; first sentence of the A10 paragraph and the example l.787; last clause "$|S_0^{\mathcal C}|=p_n-1\to\infty$, …" l.790.
- **N4 (header; H)** — 2 hunks: [C3] line of the header l.18; H "Internal inputs" [C3] entry l.1205.
- **N5 (C.9; H)** — 2 hunks: new "§1.1, Distance" bullet l.685; H Song and Liang row l.1196.
- **N6 (D.1 (4a))** — 3 hunks: $c\to c_0$ in the "same type" lemma and the sentence after it, l.974, l.977–978, l.980.

Total 6 + 1 + 4 + 1 + 4 + 2 + 2 + 3 = 23, matching the 23 hunks.

Detail on the quotes: all ten block quotes of the edit list (E0.2, E1, N1.1, N1.2, N1.3 (two), N2, N3.2 (two), N4, N5) are present in THM3 after whitespace normalisation. All inline replacement texts (E0.1, E0.3, N3.1, N4 H, N5 H row, N6) are present, and their old texts are absent. Intra-line diffs of the single-line hunks show only the changes the ruling names.

One formatting note (E0.2): the ruling's block reads "`dept/theory-t3` ‹commit›", and THM3 reads "`dept/theory-t3` `79f5321f`". The only difference is the backticks around the filled commit, which is a placeholder fill, not a text change. The commit `79f5321f` is "T3 phase 2 round 1: judge rulings". The phrase "(HQ sign-off under owner delegation)" is in the ruling's block, so it is not an extra phrase.

### Check 6 detail (hashes named in the header)

| label | file | commit named | expected | at named commit | origin/main |
|---|---|---|---|---|---|
| [P1F] | `Theory_work/Dept/t3/phase1/PROPOSAL_FINAL.md` | `8769ef89` | adebb9eb8ee0307a | adebb9eb8ee0307a | not on main |
| [T1F] | `Theory_work/Dept/t1/THM1.md` | `dcd1fdb3` | 07ada8adee26ae34 | 07ada8adee26ae34 | 07ada8adee26ae34 |
| [T1F] DRAFT_A pin | same file | `330e884d` | 53242f532df05446 | 53242f532df05446 | 07ada8adee26ae34 (later, expected) |
| [T2] | `Theory_work/Dept/t2/THM2.md` | `50f6f42c` | 48f6fb49633f1059 | 48f6fb49633f1059 | 48f6fb49633f1059 |
| [LS] v1.2 | `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` | `d7c14db3` | 10a7c7d50a8d9b63 | 10a7c7d50a8d9b63 | 10a7c7d50a8d9b63 |
| [PM] | `Theory_work/Dept/wave2/M/PROOF.md` | `97b9b890` | 92a063a7dd52b1b4 | 92a063a7dd52b1b4 | 92a063a7dd52b1b4 |
| [C3] | `Theory_work/Dept/cor3/COR3.md` | `b25e6f15` | 28735f034c7b0bff | 28735f034c7b0bff | 28735f034c7b0bff |
| Ledger | `Theory_work/LEDGER.md` | `7464b947` | 99babcd17cea9810 | 99babcd17cea9810 | 99babcd17cea9810 |
| Ledger (earlier) | same file | `bf5f9795` | c6e9d2a409296738 | c6e9d2a409296738 | 99babcd17cea9810 (later, expected) |
| [SC] | `Theory_work/Dept/wave2/shared/L-SCORE.md` | none named | a24fa9fec91f7b1d | — | a24fa9fec91f7b1d |
| [HL] | `Theory_work/Dept/wave2/shared/L-HELL.md` | none named | d37295316eda3ac8 | — | d37295316eda3ac8 |
| [POST] | `Theory_work/Dept/wave2/shared/L-POST.md` | none named | 84debdd57b010baa | — | 84debdd57b010baa |

The last commit on `origin/main` that changed each of the files on main is the commit the header names (dcd1fdb3, 50f6f42c, d7c14db3, 97b9b890, b25e6f15, 7464b947).

### Check 8 detail

The span runs from "Then the conclusion of Theorem 1 holds for …" to "… enters only the constants." It is 882 characters. The text is identical in THM1 on main (§1.3, l.81–89) and in THM3 §1.3(i), after whitespace normalisation. This is a whitespace-only normalisation, because the two files wrap the same sentence at different points.

## FLAGS

- **Check 3, Part B l.276:** "Rows L-11 onward are not used." This sentence names L-11 to say it is not used. The brief's rule counts it as a FLAG. The judge's ruling says such statements are not to be flagged. The judge should confirm the exemption, or strike the sentence.
- **Check 3, §1.3(ii):** "Suppose also $1\le|S_0^{\mathcal C}|$ (so $s_{\mathcal C}\ge1$)" is a named condition with no Part B row. It is a case condition on the target support, not a ledger assumption. The judge should confirm that it needs no row.

## FAIL detail

None.

## Overall

NOT CLEAN: 0 FAIL, 1 FLAG (check 3). Checks 1, 2, 4, 5, 6, 7 and 8 are PASS. The check is CLEAN if the judge accepts the two points under check 3 as described above.
