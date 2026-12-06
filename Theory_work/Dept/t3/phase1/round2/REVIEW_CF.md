Overall: every approved issue is fixed (J1-1, J1-2, the three flag rulings and N-1 … N-14: 19 of 19), the statement-side edits change no mathematics, and no fix broke anything; one minor wording point on flag F-1.

# Theorem 3 + Corollary 2, phase 1, round 2: fix-check of Council-Fable (seat CF)

Reviewed: `round2/MERGED.md` at `dept/theory-t3` `c93a3ef5`, against `round1/JUDGE_RULINGS.md` (`15d95423`) and
`round1/MERGED.md`. Signed inputs read on main `7464b947`: `LEDGER.md`, `Dept/t1/THM1.md`, [LS] v1.2. Not read: the
drafts, the other seats' reviews.

## Checks run here (script, white space normalised)

| Check | Result |
|---|---|
| Signed text §1.1–§1.5, round 1 against round 2, unit by unit | 13 changed units, the same 13 as §M2.3; each is a ruled text, except the source parenthesis of §1.3(i) (flag F-1) |
| Every block-quoted text of the ruling that belongs in this file (24 paragraphs: J1-1, §7, N-1 … N-6, N-11, N-12) | all present, word for word |
| Theorem 3, "Assume A8(a)" … "is covered." against [LS] (v1.1 on this branch and v1.2 on main) | identical |
| Corollary 2(i), "Then" … "only the constants." against `THM1.md` on main (Part A §1.3) | identical |
| The ten rows of §1.2 and §2.2 against the ledger at `bf5f9795` and at `7464b947` | identical; all ten have status "passed" |
| The L-08 Test in §2.3 (three block quotes joined) against the ledger cell on main | identical, the appended note on (a) included |
| Left-over wording ("from memory", "origin not stated", "Flag J-1", "Proposed freeze", "cannot be dropped" in a signed note, the round-1 paragraph on a second input) | none outside the §M2 record of the diff and the commentary |

## Approved issues

| Issue | Verdict | Location in `round2/MERGED.md` |
|---|---|---|
| **J1-1** (note 3: sufficient, necessity not claimed) | FIXED | (1) §1.5 note 3 ends "A8(b) is used as a sufficient condition for (iii); its necessity is not claimed."; (2) §1.5 "*What the signature covers*", with "No signed sentence relies on them."; (3) §3.2, "§3.5 (commentary) sketches a law on which the conclusion fails"; (4) note 10 keeps its claim as commentary. No signed sentence now asserts anything that only §3.5 supports |
| **J1-2** (Lean delta) | FIXED | §7, L3-Δ0 … L3-Δ6, the ruled text word for word; §5 O-9 points to it; L3-Δ0 confirmed by both provers on `lean/thm1` `721cbf6f` |
| J-1 (ruled: all of Theorem 2(b)) | FIXED | §1.3 (ii)(b) unchanged; the flag paragraph is gone; §0, §1.6, §4, §5 O-2 state the ruling |
| J-2 (ruled: the title) | FIXED | §1.2 title unchanged; §5 O-3 closed |
| J-3 (ruled: one input, the signed Theorem 1) | FIXED | header ([T1F]); §3.3 "Input of record for (i)"; §3.4; §4 "Theorem 1"; §5 O-1. No section cites [C3] for (i); the only [C3] citations are the record sentence of §3.3, the downstream table of §4 and Proposition SH in commentary note 12 |
| N-1 (S-2) | FIXED | §2.4 S-2, both replacements |
| N-2 (S-1) | FIXED | §2.4 S-1, last sentences |
| N-3 (note 1; O-7; V-1) | FIXED | §1.5 note 1; §5 O-7; §6 V-1 with the remark for Writing |
| N-4 (other data sets) | FIXED | §1.1 "Other data sets" |
| N-5 ($n_0(M)$, $C_q$, $\zeta$) | FIXED | §1.1 "Constants of Theorem 2", new bullet "Thresholds", "Candidate form of an assumption"; §1.3 untouched |
| N-6 (plain English) | FIXED | §1.4, Theorem 3 (two sentences) and the lead of Corollary 2 item (i); §1.6 row C2-8 |
| N-7 (L-07 rows) | FIXED | §2.3 rows L-07(a), L-07(b); §2.1 row A7′(b); §3.3, last table row |
| N-8 (§0, note 10, §3.5) | FIXED | all six parts: §0 last bullet; note 10; §3.5 claim (law fixed, the score of $x_2$), Feller loci, "$(n\ge3)$", "Reading", the script sentence |
| N-9 (§3.1 step 6) | FIXED | §3.1 step 6 |
| N-10 (O-5) | FIXED | §5 O-5 |
| N-11 (note 12; O-4; V-5) | FIXED | note 12; §5 O-4; §6 V-5 |
| N-12 (Theorem 1 is signed) | FIXED | all six parts: header; §3.3; §4 "Theorem 1" and the two Corollary 3 rows; §5 O-1; §3.4 |
| N-13 (§5 list; §6) | FIXED | §6 header, V-2, V-3, V-4; marks removed; §5 list has de Acosta and the Hartman–Wintner line |
| N-14 (the rulings in the text) | FIXED | all six parts: §1.3; §0 and §1.6 "Why" item 4; §5 O-2, O-3; §4; §M2; §2.1 row A8(b), §2.2 header, §2.3 |

Ledger write (manager): done on main at `bf5f9795` as ruled (status "passed", the note on (a) in the Test, the
Evidence entry, the change-log line). No row text changed.

**Counts: FIXED 19, NOT FIXED 0.**

## Statement-side edits

Each of the 13 hunks of §M2.3 is the text of a ruling item, and none changes mathematics: seven add or reword
definitions and conventions already used by the statement (hunks 1–4, 7–9), one deletes a paragraph that was never
part of the statement (6), two are signed notes reworded as ruled (10, 11), two are commentary (12, 13), one is a
source parenthesis (5, flag F-1). Theorem 3 (i)–(iii), the $f_0$ paragraph and the quoted row L-08 are unchanged.
Corollary 2(i) is word for word the signed text of `THM1.md`. The hypotheses of both results are unchanged.

## The two flags

- **F-1.** Nothing wrong with the citation: `THM1.md` Part A §1.3 exists under that name and holds the text. One
  wording point, CF-R2-1 below.
- **F-2.** Nothing wrong. The lead in this file is the ruled text. The three files now have three leads for the
  same sentence (this file; [LS] v1.2; `THM1.md` §1.4, "the same holds for the candidate problem"); the words after
  the colon are the same in all three. It is an alignment for the manager at the final signature, as the merge says.

## Did any fix break anything?

No. The new sentences of §1.1 agree with the statement they serve: the reading of display (2) on data sets without a
defined posterior is Theorem 1's, the loss convention in (ii) is Theorem 2's, and the description of $n_0(M)$ is that
of `THM1.md`. Nothing theorem-breaking was found.

## Remark

**CF-R2-1. The comparison with [LS] v1.2 inside the parenthesis of §1.3(i) is not exact. [minor]**
*Location.* §1.3(i), source parenthesis (hunk 5): "[LS] v1.2, Cor M1(i), has the same text, with "Thm D" for
"Theorem 1" and no equation number".
*Problem.* [LS] v1.2 also opens differently: "The conclusion of Thm D holds …" where this file and `THM1.md` have
"Then the conclusion of Theorem 1 holds …". The parenthesis sits inside the signed text and will be compared word
for word at the ledger check.
*Fix (either).* End the parenthesis after "only the constants" and leave the comparison with [LS] to §1.6, which
already has it; or add "and "The" for "Then the"". No word of Corollary 2(i) is involved, and the judge may equally
restore the round-1 parenthesis.
