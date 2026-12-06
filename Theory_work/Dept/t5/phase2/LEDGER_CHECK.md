LEDGER CHECK: FAIL (1)

Ledger commit: origin/main 45a9ef37 (Theory_work/LEDGER.md, `git show origin/main:Theory_work/LEDGER.md`).
Checked file: Theory_work/Dept/t5/THM5.md in worktree C:\Users\felip\BVS-wt\T5 (branch dept/theory-t5, commit f366beeb).
Reference files: phase2/round2/MERGED.md, phase2/round1/MERGED.md, phase1b/PROPOSAL_FINAL.md, phase2/round2/JUDGE_RULINGS.md §6–§7.

## Normalisation
Allowed, and only these: strip outer spaces; read `\|` as `|`; join line wraps inside a quoted passage with one space (not needed: every ledger and §3 row is one line); drop a trailing period of a bold header line (not needed: no header line is compared after normalisation); ignore bold/italic markers wrapped around a whole status word (applied to status cells only). Sections 1 to 3 and the edit checks use exact bytes or exact strings, with no normalisation.

## Table

| # | item | PASS/FAIL | detail |
|---|---|---|---|
| 1a | Section 3 has exactly the 26 rows | PASS | rows found: 26; missing: []; extra: [] |
| 1b | Exact statement of each of the 26 rows equals the ledger (normalised) | PASS | rows differing: none |
| 1c | Status cell of each of the 26 rows equals the ledger; others read "passed"; L-37 reads the required text | PASS | failing: none |
| 2a | Every tag L-xx in THM5 is one of the 26, or L-38 or L-42 | PASS | 108 tag occurrences; tags used: L-01, L-02, L-03, L-04, L-05, L-06, L-07, L-11, L-12, L-13, L-14, L-15, L-17, L-22, L-23, L-24, L-25, L-26, L-27, L-34, L-35, L-36, L-37, L-38, L-39, L-40, L-41, L-42; disallowed: none |
| 2b | Every alias in sections 4 to 10 maps to a row of section 3 (A1..A7′, (I1)..(I5), (S1)..(S6), N5-a..N5-f, A7′$^u$(a)) | PASS | aliases found: A1 = L-01 x13; A2 = L-02 x6; A3 = L-03 x10; A4 = L-04 x8; A5 = L-05 x3; A6 = L-06 x3; A7′ = L-07 x8; A7′$^u$(a) = L-41 x1; N5-a = L-34 x5; N5-b = L-35 x2; N5-c = L-36 x2; N5-d1 = L-37 x6; N5-e = L-39 x2; N5-f = L-40 x3; SP-0 = CASE-LABEL x4. Failing: none |
| 3a | L-38 and L-42 (and N5-d2, A7⁺) appear only in header item 2 and the first paragraph of §3 | PASS | occurrences: L-38@14(header), N5-d2@14(header), L-42@14(header), A7⁺@14(header), L-38@244(section3-intro), N5-d2@244(section3-intro), L-42@244(section3-intro), A7⁺@244(section3-intro). Outside allowed places: none |
| 3b | Ledger: L-38 and L-42 are under "Removed rows" with status WITHDRAWN | PASS | L-38: section '## Removed rows', status starts 'WITHDRAWN 2026-12-06'; L-42: section '## Removed rows', status starts 'WITHDRAWN 2026-12-06' |
| 3c | PathSearch and SP-1 appear only in the header | PASS | occurrences: SP-1@13(header), PathSearch@13(header). Outside header: none |
| 3d | No other removed row (L-16, L-18 to L-21) is cited; no (I6) | PASS | occurrences: none |
| 4a | Every active ledger row whose "Theorems using it" names Theorem 5 is one of the 26 | PASS | active rows naming Theorem 5: 26. Not in the 26: none. Missing from ledger users: none |
| 4b | Each of the 26 is named in its ledger "Theorems using it" cell | PASS | rows whose users cell does not name Theorem 5: none |
| 4c | Each row's "Used in" place-labels occur in §4 to §10 (descriptive places such as "every statement about a run" are not checkable and are not counted) | FAIL | rows with missing labels: L-01 missing ['Prop. X']. Literal "Prop. X" is absent from §4–§10; the section is headed "Proposition X" at THM5 line 800, which is in §5 (outside §4). Label mismatch and location, not a count |
| 5a | Sections 1 to 3 of THM5 are byte-identical to round2/MERGED.md and round1/MERGED.md (extract from "## 1. Setting" to before "## 4. Proof") | PASS | THM5 28441 bytes, sha256 b3b0ed369c501844374c2002d554db28246dc42fbe081606813ef3b28512f58d; round2 28441 bytes, sha256 b3b0ed369c501844374c2002d554db28246dc42fbe081606813ef3b28512f58d; round1 28441 bytes, sha256 b3b0ed369c501844374c2002d554db28246dc42fbe081606813ef3b28512f58d; expected prefix b3b0ed36, suffix f58d |
| 5b | Sections 1 to 2 differ from phase1b/PROPOSAL_FINAL.md only by the four header items (each hunk mapped to items 1 to 4) | PASS | 5 hunks; unmapped: 0. Mapping: PF 4-5 / THM 4-5 -> item 2; PF 9-11 / THM 9-11 -> item 1+2+4; PF 17-17 / THM 17-16 -> item 1+2; PF 107-107 / THM 106-106 -> item 3; PF 203-231 / THM 202-201 -> item 1+2 |
| 6a | Outside the header, THM5 differs from round2/MERGED.md only by the edits of §6 items 3 to 6 (every hunk mapped; none unmapped) | PASS | 7 hunks in total; edit numbers seen: [1, 3, 4, 5, 6]; unmapped hunks: 0 |
| 6b | Body of THM5 (from "## 1. Setting") equals round2/MERGED.md with edits 3 to 6 applied literally (exact string reconstruction) | PASS | reconstruction matches exactly |
| 6c | Header (edit 1): retained "Deletions and substitutions" paragraph and its four items are word-for-word; merge-note blocks gone | PASS | retained paragraph identical: True; merge-note strings still present in THM5 header: none |

## Per-row detail (26 rows of §3)

| ID | statement vs ledger | status vs ledger | ledger status (first 60) | ledger "Theorems using it" names Theorem 5 | Used-in labels in §4–§10 |
|---|---|---|---|---|---|
| L-01 | same (THM5 line 252) | same | passed | yes | MISSING |
| L-02 | same (THM5 line 253) | same | passed | yes | ok |
| L-03 | same (THM5 line 254) | same | passed | yes | ok |
| L-04 | same (THM5 line 255) | same | passed | yes | ok |
| L-05 | same (THM5 line 256) | same | passed | yes | ok |
| L-06 | same (THM5 line 257) | same | passed | yes | ok |
| L-07 | same (THM5 line 258) | same | passed | yes | ok |
| L-11 | same (THM5 line 259) | same | passed | yes | ok |
| L-12 | same (THM5 line 260) | same | passed | yes | ok |
| L-13 | same (THM5 line 261) | same | passed | yes | ok |
| L-14 | same (THM5 line 262) | same | passed | yes | ok |
| L-15 | same (THM5 line 263) | same | passed | yes | ok |
| L-17 | same (THM5 line 264) | same | passed | yes | ok |
| L-22 | same (THM5 line 265) | same | passed | yes | ok |
| L-23 | same (THM5 line 266) | same | passed | yes | ok |
| L-24 | same (THM5 line 267) | same | passed | yes | ok |
| L-25 | same (THM5 line 268) | same | passed | yes | ok |
| L-26 | same (THM5 line 269) | same | passed | yes | ok |
| L-27 | same (THM5 line 270) | same | passed | yes | ok |
| L-34 | same (THM5 line 271) | same | passed | yes | ok |
| L-35 | same (THM5 line 272) | same | passed | yes | ok |
| L-36 | same (THM5 line 273) | same | passed | yes | ok |
| L-37 | same (THM5 line 274) | same | passed as a definition; conformance at tag method-v3.1.1-lis | yes | ok |
| L-39 | same (THM5 line 275) | same | passed | yes | ok |
| L-40 | same (THM5 line 276) | same | passed | yes | ok |
| L-41 | same (THM5 line 277) | same | passed | yes | ok |

Used-in detail (labels found in §4–§10, with first line numbers; descriptive places not checked):

- L-01: places 'Lemma D; Lemma C (C.3, C.4); Prop. X; through (IN)'; found in §4–§10 at lines Lemma D=486, Lemma C=538, (IN)=455; missing ['Prop. X']
- L-02: places 'Lemma D (window size); Lemma C (counts); through (IN)'; found in §4–§10 at lines Lemma D=486, Lemma C=538, (IN)=455; missing none
- L-03: places 'Lemma D; Lemma C (C.4(d), C.9); through (IN)'; found in §4–§10 at lines Lemma D=486, Lemma C=538, (IN)=455; missing none
- L-04: places 'Lemma D; through (IN)'; found in §4–§10 at lines Lemma D=486, (IN)=455; missing none
- L-05: places 'only through (IN)'; found in §4–§10 at lines (IN)=455; missing none
- L-06: places 'Lemma C (C.4(b), C.5); through (IN)'; found in §4–§10 at lines Lemma C=538, (IN)=455; missing none
- L-07: places '(a): Lemma D, Lemma C on the window u; (b): Lemma C (A1); both through (IN)'; found in §4–§10 at lines Lemma D=486, Lemma C=538, (IN)=455; missing none
- L-11: places 'every statement about a run (marks, kernels, scores, order); row N5-f; check (H)'; found in §4–§10 at lines (H)=481, N5-f=697; missing none
- L-12: places 'T(1)-(3) (not its independence clause); Lemma M'; found in §4–§10 at lines Lemma M=295, T(1)=315; missing none
- L-13: places 'T(1)-(3) (independence step reversible; start draws in (FK))'; found in §4–§10 at lines T(1)=315, (FK)=339; missing none
- L-14: places 'Lemma M; all conditional statements'; found in §4–§10 at lines Lemma M=295; missing none
- L-15: places 'every statement about a run'; found in §4–§10 at lines -; missing none
- L-17: places 'every statement about a run'; found in §4–§10 at lines -; missing none
- L-22: places 'T(1), T(2), both claims of T(3)'; found in §4–§10 at lines T(1)=315, T(2)=316, T(3)=316; missing none
- L-23: places 'T(3) (single-path law); (FK)'; found in §4–§10 at lines T(3)=316, (FK)=339; missing none
- L-24: places 'T(1)-(3) (reversibility; Lemma 4.1)'; found in §4–§10 at lines Lemma 4.1=347, T(1)=315; missing none
- L-25: places 'T(1), T(3); (AG-P)'; found in §4–§10 at lines T(1)=315, T(3)=316, (AG-P)=470; missing none
- L-26: places 'T(4); C1; C2(ii); Corollary S'; found in §4–§10 at lines T(4)=318, C1=318, C2(ii)=825, Corollary S=318; missing none
- L-27: places 'Corollary G only'; found in §4–§10 at lines Corollary G=468; missing none
- L-34: places 'T(5); Corollary S'; found in §4–§10 at lines T(5)=725, Corollary S=318; missing none
- L-35: places 'Corollary S, case SP-0 only'; found in §4–§10 at lines Corollary S=318, SP-0=720; missing none
- L-36: places 'Corollary V only'; found in §4–§10 at lines Corollary V=317; missing none
- L-37: places 'C2(ii)'; found in §4–§10 at lines C2(ii)=825; missing none
- L-39: places 'large-sample readings of T(1), T(3); Corollary V'; found in §4–§10 at lines T(1)=315, T(3)=316, Corollary V=317; missing none
- L-40: places "C2(i')"; found in §4–§10 at lines C2=318; missing none
- L-41: places "Lemma C and C2(i), (i') on the window u; C2(ii) with Theorem 2(b)"; found in §4–§10 at lines Lemma C=538, C2(i)=922, C2(ii)=825, Theorem 2(b)=474; missing none

## Alias hits in §4–§10 (for 2b)

- line 689: A7′$^u$(a) -> L-41
- line 540: A7′ -> L-07
- line 540: A7′ -> L-07
- line 577: A7′ -> L-07
- line 668: A7′ -> L-07
- line 689: A7′ -> L-07
- line 808: A7′ -> L-07
- line 809: A7′ -> L-07
- line 964: A7′ -> L-07
- line 488: A1 -> L-01
- line 488: A2 -> L-02
- line 488: A3 -> L-03
- line 488: A4 -> L-04
- line 496: A4 -> L-04
- line 499: A1 -> L-01
- line 501: A4 -> L-04
- line 515: A3 -> L-03
- line 530: A3 -> L-03
- line 533: A2 -> L-02
- line 540: A1 -> L-01
- line 540: A2 -> L-02
- line 540: A3 -> L-03
- line 540: A4 -> L-04
- line 540: A6 -> L-06
- line 579: A1 -> L-01
- line 586: A1 -> L-01
- line 612: A3 -> L-03
- line 640: A1 -> L-01
- line 645: A2 -> L-02
- line 649: A1 -> L-01
- line 655: A2 -> L-02
- line 656: A3 -> L-03
- line 668: A4 -> L-04
- line 670: A3 -> L-03
- line 675: A1 -> L-01
- line 682: A1 -> L-01
- line 682: A5 -> L-05
- line 695: A5 -> L-05
- line 702: A1 -> L-01
- line 702: A6 -> L-06
- line 733: A2 -> L-02
- line 738: A1 -> L-01
- line 738: A3 -> L-03
- line 738: A4 -> L-04
- line 806: A1 -> L-01
- line 806: A4 -> L-04
- line 808: A5 -> L-05
- line 808: A6 -> L-06
- line 827: A3 -> L-03
- line 829: A1 -> L-01
- line 928: A3 -> L-03
- line 964: A4 -> L-04
- line 443: N5-a -> L-34
- line 448: N5-a -> L-34
- line 451: N5-e -> L-39
- line 481: N5-d1 -> L-37
- line 697: N5-f -> L-40
- line 705: N5-d1 -> L-37
- line 707: N5-d1 -> L-37
- line 716: N5-d1 -> L-37
- line 725: N5-a -> L-34
- line 733: N5-b -> L-35
- line 747: N5-c -> L-36
- line 838: N5-d1 -> L-37
- line 850: N5-f -> L-40
- line 872: N5-a -> L-34
- line 872: N5-b -> L-35
- line 872: N5-c -> L-36
- line 872: N5-e -> L-39
- line 872: N5-f -> L-40
- line 891: N5-d1 -> L-37
- line 961: N5-a -> L-34
- line 720: SP-0 -> CASE-LABEL
- line 732: SP-0 -> CASE-LABEL
- line 895: SP-0 -> CASE-LABEL
- line 920: SP-0 -> CASE-LABEL

## Tag and withdrawn-row occurrences (2a, 3a–3d)

- Tag counts: L-01:7, L-02:4, L-03:3, L-04:3, L-05:1, L-06:3, L-07:11, L-11:7, L-12:5, L-13:4, L-14:3, L-15:4, L-17:4, L-22:5, L-23:4, L-24:3, L-25:2, L-26:4, L-27:10, L-34:2, L-35:2, L-36:2, L-37:4, L-38:2, L-39:2, L-40:2, L-41:3, L-42:2
- L-38/L-42/N5-d2/A7⁺ occurrences: L-38@14(header), N5-d2@14(header), L-42@14(header), A7⁺@14(header), L-38@244(section3-intro), N5-d2@244(section3-intro), L-42@244(section3-intro), A7⁺@244(section3-intro)
- PathSearch/SP-1 occurrences: SP-1@13(header), PathSearch@13(header)
- L-16/L-18..L-21/(I6) occurrences: none

## Section 5 detail

- sha256 (sections 1–3 extract): THM5 b3b0ed369c501844374c2002d554db28246dc42fbe081606813ef3b28512f58d; round2 b3b0ed369c501844374c2002d554db28246dc42fbe081606813ef3b28512f58d; round1 b3b0ed369c501844374c2002d554db28246dc42fbe081606813ef3b28512f58d
- Sections 1–2 vs PROPOSAL_FINAL hunks:
  - PF lines 4–5 / THM5 lines 4–5 → item 2. Old starts: 'L-27 as passed, and the Theorem 5 rows L-34 to L-42 of §3.2 and §3.3. Independence between'. New starts: 'L-27 as passed, and the Theorem 5 rows L-34 to L-37 and L-39 to L-41 (§3). Independence be'
  - PF lines 9–11 / THM5 lines 9–11 → item 1+2+4. Old starts: '- *Augmented method:* the shipped run followed by check (H) with its closure (N5-d1) and, '. New starts: '- *Augmented method:* the shipped run followed by check (H) with its closure (N5-d1), appl'
  - PF lines 17–17 / THM5 lines 17–16 → item 1+2. Old starts: 'Corollary S in case SP-1 is about the augmented method with N5-d2.'. New starts: ''
  - PF lines 107–107 / THM5 lines 106–106 → item 3. Old starts: '- **Check (H)**, for a fixed cap $u\\ge1$. A model $S\\in\\Omega$ is *add-stationary* when'. New starts: '- **Check (H)**, with the cap $u=16$. A model $S\\in\\Omega$ is *add-stationary* when'
  - PF lines 203–231 / THM5 lines 202–201 → item 1+2. Old starts: '- **SP-1 (PathSearch; augmented method; row N5-d2).**\n  **Statement about the augmented me'. New starts: ''

## Section 6 detail (every difference between round2/MERGED.md and THM5.md)

- R2 lines 1–1 / THM5 lines 1–1 → edit 1
  - R2: '# Theorem 5, phase 2, round 2: MERGED complete proof (Prover-F, from the two round-2 drafts)'
  - THM5: "# Theorem 5 — From the sampler's error to the reported model: transfer and certification (protocol run, final proof)"
- R2 lines 3–11 / THM5 lines 3–10 → edit 1
  - R2: "Date 2026-12-06. Base: `phase2/round1/MERGED.md`, with the judge's two required fixes J5-1, J5-2 and the ten nitpicks\nN5-1 to N5-10 (`phase2/round1/JUDGE_RULINGS.md`), and nothing else. Frozen and unc"
  - THM5: "**Status (2026-12-06): final proof; phase 2 SAFE STOP (judge, round 2 of 4); awaiting the owner's signature.**\nStatement and assumptions as signed in phase 1 (`phase1b/PROPOSAL_FINAL.md`), with the fo"
- R2 lines 18–49 / THM5 lines 17–16 → edit 1
  - R2: "\n## Merge notes\n\nBoth drafts revise the same base and apply the same rulings. The merge takes Prover-F's file and replaces two blocks\nby Prover-A's, which are more complete.\n\n| Point | Prover-A | Prov"
  - THM5: ''
- R2 lines 629–629 / THM5 lines 596–596 → edit 3
  - R2: '  $|J|\\le u$, $j\\in S_0\\setminus A$. Then $|\\mathcal W|\\le s\\,2^s(u+1)p^u$. Define'
  - THM5: '  $|J|\\le u$, $j\\in S_0\\setminus A$. Then $|\\mathcal W|\\le s\\,2^s(u+1)p^u$. On $\\mathcal E_n$ define'
- R2 lines 976–976 / THM5 lines 943–943 → edit 4
  - R2: '15. **Target outside $\\Omega$** (N5-2). If $z\\notin\\Omega$: $\\pi(z)=0$, $\\delta_z=1$, $\\rho_z=\\infty$, $e\\equiv1$,'
  - THM5: '15. **Target outside $\\Omega$**. If $z\\notin\\Omega$: $\\pi(z)=0$, $\\delta_z=1$, $\\rho_z=\\infty$, $e\\equiv1$,'
- R2 lines 989–990 / THM5 lines 956–956 → edit 5
  - R2: "2. **Two proof constants differ from the phase-1 sketch, with no effect on any statement** (settled in the merge\n   notes: Prover-A's draft keeps the sketch's asymptotic forms, which are also correct)"
  - THM5: "2. **Two proof constants differ from the phase-1 sketch, with no effect on any statement** (the sketch's asymptotic forms are also correct). In (C.4)(b) the energy"
- R2 lines 1009–1009 / THM5 lines 975–975 → edit 6
  - R2: '  only as (IN).'
  - THM5: '  only as (IN). Final proof: `Theory_work/Dept/t2/THM2.md`; its §1.2 has the three displays quoted in §1.'
- Note: JUDGE_RULINGS §6 lists five edit items (1, 3, 4, 5, 6); items 2 and 7 are no-edit lines. The brief says six; the hunks above are mapped to the ruling’s numbers, and no hunk is unmapped.
- Edit 4 note: the ruling says "Delete '(N5-2)'". The file also removes the space before it, so the sentence reads "**Target outside $\Omega$**. If" (6b reconstruction removes " (N5-2)" including the leading space).
- Edit 5 note: the file rewraps the paragraph (R2 lines 989–990 become one line); 6b compares the whole body exactly.

## Notes (not counted)

- NOTE (not counted): bare "A1" / "(A1)" occurs in sections 4 to 10 at lines 488, 499, 540, 579, 586, 640, 649, 675, 682, 702, 738, 806, 829. The alias rule maps it to L-01, a §3 row, so 2b passes as written. Most uses are the Gaussian assumption A1 (L-01), but line 682 reads "L-07(b) (A1)" and line 829 reads "(A1) holds with ... in place of ..." (beta-min wording). The bare label is ambiguous in Lemma C; lead to decide.
- Ledger removed-row statuses L-16, L-18..L-21 start with REMOVED: True
- Ledger drift: 7d19f9f4 -> 45a9ef37: changed 26-row cells: L-07: users | e6f6ef91 -> 45a9ef37: changed 26-row cells: L-03: users; L-04: users; L-05: users; L-06: users; L-07: users

## Pointers (item 7, report only; not counted)

- CITE_VERIFY.md (phase1b/round1) exists, 21706 chars
- THM5 §10 V-1:  Proposition 2.5.2, (v)$\Rightarrow$(iv), p. 24. Used in Lemma D, step 1.
- THM5 §10 V-2:  Lemma 2.7.7, p. 33. Used in Lemma D, step 2. (Centring is proved in the file; Exercise 2.7.10 is not used.)
- THM5 §10 V-3:  Corollary 2.8.3, p. 37 (with Theorem 2.8.1, p. 36). Used in Lemma D, step 3.
- THM4 (worktree Theory_work/Dept/t4/THM4.md) items named in §10 present: Lemma 1(b)/(c)=True, Lemma 2 (P2)=True, Lemma 3=True, Lemma 4(a)=True, Lemma 5=True, Lemma 6(a),(c)=True, Lemma 12=True, Definition 1=True, §1.1 / §1.3=True, Guarded delivery paragraph=True
- THM2 (origin/main Theory_work/Dept/t2/THM2.md) §1.2 present: True; Theorem 2(b) and Corollary 1 items: True

## FAIL detail

- 4c Each row's "Used in" place-labels occur in §4 to §10 (descriptive places such as "every statement about a run" are not checkable and are not counted): rows with missing labels: L-01 missing ['Prop. X']. Literal "Prop. X" is absent from §4–§10; the section is headed "Proposition X" at THM5 line 800, which is in §5 (outside §4). Label mismatch and location, not a count
- 4c L-01 (label): literal label "Prop. X" (from the Used-in cell of L-01, THM5 line 252, col 327) is not in §4–§10. Nearest occurrence of the same place: "Proposition X" (THM5 line 800). Context of the cell label (60 chars each side): ...' may depend on $n$. | passed | Lemma D; Lemma C (C.3, C.4); Prop. X; through (IN) |'... Position comparison of "Prop. X" against "Proposition X": first differing position: index 4 (0-based) in label, 4 in heading
  label: ...'Prop' | '. X' ...
  heading: ...'Prop' | 'osition X' ...


Manager note (2026-12-06): item 4c is not a defect. "Prop. X" in the L-01 use map (§3, frozen) abbreviates "Proposition X", which is in §5 (THM5 line 800), inside §4–§10 (the checker's "outside §4" misreads the range). No edit; with this abbreviation read, the check is CLEAN. Noted for the paper only: bare "(A1)" in Lemma C (lines 682, 829) names the beta-min step, not assumption A1.
