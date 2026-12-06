IMPORTANT: 0  NITPICK: 1
CLOSED: 2 of 2 J1 items, 3 of 3 flag rulings, 14 of 14 nitpicks  OPEN: 0  NEW: 1 (minor; fixed by the F-1 ruling)

# Theorem 3 (misspecification, Thm M) and Corollary 2 (many candidates, Cor M1), phase 1, round 2: judge rulings (fix-check)

Judge: Fable 5.2, effort high, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. Branch `dept/theory-t3` at
`6b7af71d`; `round2/MERGED.md` is unchanged since `c93a3ef5`, the text the council read. Ledger and signed files on
main `7464b947`.
Read: `round2/BRIEF_COUNCIL.md`, the three fix-checks, `round2/MERGED.md` (header and §M2 in full; every other
section through a script diff against `round1/MERGED.md`, all changed units read), my `round1/JUDGE_RULINGS.md`
(`15d95423`), the ledger on main, [LS] v1.2 (`d7c14db3`) with its diff against v1.1, `Dept/t1/THM1.md` on main,
`Dept/t1/SIGNATURE_LEDGER_RULING.md` §5 (the ruling on the lock v1.2, edit E-1). Not read: the round-2 drafts.

**What I checked myself (scripts; white space normalised).**
- **Signed text, round 1 against round 2.** Reported in the next section: 13 changed units, 12 from ruled items,
  1 from the manager's order (flag F-1). Nothing else moved.
- **The rest of the file.** Units compared from §0 to the end: every changed unit is a ruled text, a consequence of
  a ruling (closed open points, the ledger write, Theorem 1 signed), or bookkeeping named in §M2.1. The 22 block
  quotes of my round-1 ruling that belong in this file are all there, word for word, §7 included.
- **Theorem 3.** "Assume A8(a)" … "is covered." equals [LS] (v1.1 and v1.2 are the same there).
- **Corollary 2(i).** "Then" … "only the constants." equals `THM1.md` on main, Part A §1.3.
- **Ledger copies, against main `7464b947`.** The ten "Exact statement" cells of L-01 … L-10 equal §1.2 and §2.2. The
  three block quotes of §2.3, joined, are the L-08 Test cell. All ten rows have status "passed"; none carries a
  REVISIT.
- **The ledger write.** `bf5f9795` has what I ruled: L-08 status "passed", the note on (a) at the end of the Test,
  the Evidence entry with `15d95423`, the change-log line. `7464b947` adds Note 7 and its change-log line and
  changes no cell.
- **Pins.** [PM] `92a063a7dd52b1b4`, [PD] `917441014785cc60`, [D12] `111c31af7990b881`: unchanged on main.
  [LS] v1.2 `10a7c7d50a8d9b63`, ledger at `bf5f9795` `c6e9d2a409296738`, as the header says.
- **F-1, the comparison with the lock.** [LS] v1.2, Cor M1(i), equals the signed text under exactly three
  substitutions: "The" for "Then the" (once), "Thm D" for "Theorem 1" (twice), and no equation number. With only
  the two that the parenthesis names it is not equal. CF-R2-1 and CA-R2-1 are right.
- **F-2, the three leads.** After the colon, from "the fitted law of" to "individual coefficients.", this file,
  [LS] v1.2 and `THM1.md` §1.4 have the same words. The leads differ (quoted under F-2).

## Script comparison of the signed text (§1.1–§1.5), round 1 against round 2

`round1/MERGED.md` (`63a5fe9a`) against `round2/MERGED.md` (`c93a3ef5`), from the heading of §1.1 to the heading of
§1.6, unit by unit. My script finds the same 13 changes as §M2.3 and as the scripts of seats CF, CA and CN.

| # | Where | Change | Source | Text as ruled |
|---|---|---|---|---|
| 1 | §1.1, "Other data sets" | second sentence replaced | N-4 | yes, word for word |
| 2 | §1.1, "Constants of Theorem 2" | heading clause dropped; two sentences added | N-5(1) | yes |
| 3 | §1.1, "Thresholds" | new bullet | N-5(2) | yes |
| 4 | §1.1, "Candidate form of an assumption" | one sentence added ($\zeta$, $w$) | N-5(3) | yes |
| 5 | §1.3(i), source parenthesis | new wording | manager, on HQ's order | not ruled: flag F-1 |
| 6 | §1.3, paragraph "Flag J-1" | deleted | N-14(1) | yes |
| 7 | §1.4, Theorem 3 | first sentence becomes two | N-6(1) | yes |
| 8 | §1.4, Corollary 2, item (i) | lead replaced | N-6(2) | yes (see F-2) |
| 9 | §1.5, opening paragraph | "What the signature covers" | J1-1(2) | yes |
| 10 | §1.5, note 1 | reworded | N-3 | yes |
| 11 | §1.5, note 3 | last two sentences replaced | J1-1(1) | yes |
| 12 | §1.5, note 10 (commentary) | "one score has infinite variance" | N-8(1) | yes |
| 13 | §1.5, note 12 (commentary) | cites Proposition SH | N-11 | yes |

**Unchanged:** all of §1.2 (row L-08, (i)–(iii), the paragraph on $f_0$); in §1.3 every word of (i) after the
parenthesis and all of (ii); in §1.4 everything except items 7 and 8; notes 2, 4, 5, 6, 7, 8, 9, 11. No hypothesis,
conclusion, constant or index moved. No signed sentence now says "cannot be dropped".

## Remark table

| Item | Ruling | Where it is fixed, or reason |
|---|---|---|
| J1-1 (signed note 3; what the signature covers) | **RESOLVED** | §1.5 note 3 and opening paragraph; §3.2 last sentence. Note 10 keeps its claim as commentary. |
| J1-2 (Lean delta) | **RESOLVED** | §7, L3-Δ0 … L3-Δ6, word for word; §5 O-9. Both provers confirmed L3-Δ0 at `lean/thm1` `721cbf6f`. |
| J-1 (all of Theorem 2(b)) | **CLOSED** | §1.3 (ii)(b) as proposed; the flag paragraph is gone; §0, §1.6, §4, §5 O-2. |
| J-2 (title) | **CLOSED** | §1.2 title; §5 O-3. |
| J-3 (one input: the signed Theorem 1) | **CLOSED** | header ([T1F]); §3.3; §3.4; §4; §5 O-1. No section cites [C3] as an input for (i). |
| N-1 … N-14 | **CLOSED**, all 14 | as in §M2.2; the three seats report 19 of 19 fixed, and my diff agrees. |
| CF-R2-1, CA-R2-1 (the parenthesis of §1.3(i) misses "The" for "Then the") | NITPICK, apply | True (script). Fixed by the F-1 text below. |
| F-1 (source parenthesis, manager's edit) | **ACCEPTED with one correction** | below |
| F-2 (lead of the plain English of item (i)) | **RULED: the lock's lead wins** | below |
| O-12 (does the size clause carry over to Corollary 2G?) | **Out of scope; stays an open remark** | Not examined. Corollary 2G, Part II, is signed without the clause and ledger Note 7 says so. Nothing in this run depends on the answer, and it is not a gate for any signature here. |

The council made no other remark. Nothing theorem-breaking was raised in this round, by the council or by me.

## Rulings on the two flags

**F-1. The parenthesis is accepted, with the comparison made exact.** The citation is right and HQ ordered it:
`THM1.md`, Part A §1.3, holds the signed text, and [LS] v1.2 is the lock. The comparison with the lock misses one
difference. §1.3(i), the parenthesis after "**(i) Density and model size**", becomes:

> (the signed text of Corollary 2(i): [T1F], Part A §1.3, word for word from "Then" to "only the constants"; [LS] v1.2, Cor M1(i), is the same text with "The" for "Then the", "Thm D" for "Theorem 1" and no equation number)

No word of Corollary 2(i) changes. The parenthesis names a source. It is not a claim of the corollary.

**F-2. One text for the paper: the lead of [LS] v1.2.** The three leads today:
- this file, §1.4 (my N-6(2)): "(i) Theorem 1 holds for the candidate problem:"
- [LS] v1.2: "(i) Under A10 and the candidate A3–A6, the conclusion of Thm D holds for the candidate problem:"
- `THM1.md` §1.4: "If the measured candidates leave normal noise of constant variance behind (A9′), the same holds
  for the candidate problem:"

They say the same thing, and the words after the colon are the same in all three. The lock's lead wins:
- the lock is the text of record for the paper; HQ approved v1.2 with this lead, and the Theorem 1 judge ruled it
  in (edit E-1 of `Dept/t1/SIGNATURE_LEDGER_RULING.md` §5);
- it is the most exact of the three: it names the hypotheses that remain after A9′, and it says "the conclusion of
  … holds", as the (math) text of (i) does;
- my N-6(2) text was written before v1.2 existed on main. It had one purpose, to remove "the same holds", which has
  no referent in this file. The lock's lead does that too.

**Edit in this file (§1.4, Corollary 2, item (i)).** Replace "(i) Theorem 1 holds for the candidate problem:" by:

> (i) Under A10 and the candidate A3–A6, the conclusion of Theorem 1 holds for the candidate problem:

The rest of item (i) is unchanged. The sentence is true here: the paragraph opens with A9′, and A10 with the
candidate A3–A6 are the other hypotheses of (i).

**How the three files are aligned.**

| File | Change | When |
|---|---|---|
| This run's statement (`phase1/PROPOSAL_FINAL.md` §1.4; then the final proof file, which copies §1.1–§1.5) | takes the lock's lead, with "Theorem 1" for "Thm D" | now, in `PROPOSAL_FINAL.md`; phase 2 cannot change the statement |
| [LS] (v1.2) | none for item (i) or its plain English | — |
| `Dept/t1/THM1.md` | none. It is signed and is not edited. Its lead, "the same holds", follows Theorem 1's own paragraph and is right there. Reading of record: it is this sentence (as E-1 already says) | — |

At the final signature of this run the manager edits [LS] for everything else this run changes (A8(b), Thm M, Cor M1
item (ii), the notes, the remaining plain English), by copying the signed §1.1–§1.5 with the lock's labels. After
that edit, a script comparison of [LS] with the signed text under the label substitutions, as `LS_V12_DIFF.md` does
for v1.2, closes the alignment.

**On my round-1 rule.** I said that text inside the signed statement is not changed by an edit list after the last
review. The two edits above are inside §1.3 and §1.4, so I name them as exceptions and give the reason. The rule
exists so that nobody signs a sentence the reviewers never saw. Both texts were seen in this round: seat CF proposed
the F-1 correction in these words and seat CA found the same gap, and the three seats compared the F-2 leads and
found the same words after the colon. The F-2 lead is also text already ruled and approved in the lock. Neither edit touches a
hypothesis, a conclusion, a note or a definition. The signers see both in the status paragraph of
`PROPOSAL_FINAL.md`, and the Haiku check compares both word for word (item 7 below). No round 3 is needed for them.

## Required fixes

None for the provers. The text-only edits for `PROPOSAL_FINAL.md` are listed under "Phase-1 safe-stop check".

## Ledger rulings

**None.** No row text, Test, Evidence, Status or "Theorems using it" cell changes in this round. No NEW row, no
CHANGES, no REVISIT. The round-1 write on main `bf5f9795` is correct and complete.

- **Users cells at the phase-1 signature: no change.** "Thm M (any law)" and "Cor M1 (many candidates)" are seed
  labels with no "(proposed)" marker, as the Theorem 1 judge ruled for "Thm D" and "Cor M1".
- **For the final signature of this run, not now.** The Theorem 1 judge recommended one pass that replaces the five
  seed labels by the paper numbers in every row at once. Corollary 2(ii) is the last item that kept "Cor M1" from
  being relabelled, so that pass becomes possible when Theorem 3 + Corollary 2 are signed in final form. The judge
  of that signature rules it.
- **Table escapes.** In every ledger cell read `\|` as `|` before comparing (precedent: Theorem 1, round 2).

**Suggested change-log line (optional; no cell changes).**
> 2026-12-06: Theorem 3 judge, phase 1 R2 (dept/theory-t3 ‹commit›): J1-1 and J1-2 resolved; phase 1 at a safe stop on the judge's side. No ledger change.

## Pause check

**No pause.** Round 2 of 5. No prover and no seat disputes that a statement is true. There is no empirical route.

## Phase-1 safe-stop check

**Verdict: SAFE STOP on the judge's side. The proposal is ready for the signature of HQ and its two advisers once
the two mechanical items below are done (the final file and the Haiku check). No round 3 is needed.**

Protocol list:
1. *Every approved issue resolved, nothing theorem-breaking in the last round.* Yes.
2. *Every assumption has a passed test in the ledger.* Yes: L-01 … L-10 (main `bf5f9795`; unchanged at `7464b947`).
3. *The sketch uses every assumption.* Yes: §3.2 for every part of A8; §3.3 for A9′ (three clauses), A10 and the
   candidate forms of A3–A7′.
4. *Haiku ledger check clean.* Owed, on `PROPOSAL_FINAL.md`.
5. *Signature.* Owed.

### 1. What goes into `phase1/PROPOSAL_FINAL.md`

`PROPOSAL_FINAL.md` = `round2/MERGED.md` (`dept/theory-t3` `c93a3ef5`) with these text-only edits and no other.
Edits 3 and 4 are inside the signed text; the others are not.

1. **Title and header.** Title: "# Theorem 3 (misspecification, Thm M) and Corollary 2 (many candidates, Cor M1),
   phase 1: PROPOSAL_FINAL". Replace the first paragraph (l.3–7, from "Prover-F, 2026-12-06." to "… or `Lean/`.")
   by:
   > **Status: phase 1 at a safe stop on the judge's side (round 2 of 5; `round2/JUDGE_RULINGS.md`, `dept/theory-t3` ‹commit›). Awaiting the Haiku ledger check and the signature of HQ and its two advisers.** This file is `round2/MERGED.md` (`dept/theory-t3` `c93a3ef5`) with the text-only edits of that ruling and no other. Two of them are inside the signed text: the source parenthesis of §1.3(i) and the lead of item (i) in §1.4 (flags F-1 and F-2). No word of a theorem, of a corollary or of a note changes. Records: `round1/` and `round2/` (drafts, merged texts, council reviews, rulings); citation record `round1/CITE_VERIFY.md` (`dept/theory-t3` `419c0b56`; 5 of 5 reachable items VERIFIED, 2 unreachable with nothing waiting on them). Ledger cells are verbatim from main `bf5f9795`. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. Paths are relative to `Theory_work/` unless they start with `Docs/` or `Lean/`.

   The paragraphs of abbreviations ([LS], [PM], [T1], [T1F], …) stay. Delete the line "DRAFT_F, DRAFT_A = the two
   round-2 drafts."
2. **§M2.** Remove the whole section (M2.1, M2.2, M2.3). It is the record of the round-2 merge and stays in
   `round2/MERGED.md`. The statement changes are in §1.6.
3. **§1.3(i), source parenthesis.** The F-1 text above.
4. **§1.4, Corollary 2, item (i), lead.** The F-2 text above.
5. **§1.6, row C2-8, column "New".** The part on (i) becomes: "(i): the lead of [LS] v1.2, "Under A10 and the
   candidate A3–A6, the conclusion of Theorem 1 holds for the candidate problem:"; the words after the colon are
   those of [T1] §1.4". The part on (ii)(b) stays.
6. **§4, paragraph "[LS]".** Replace "Cor M1 (item (ii), the two parentheticals, notes (1)–(2), plain English of
   (ii)(b); and the lead of the plain English of (i), flag F-2 of §M2.1)." by:
   > Cor M1 (item (ii), the two parentheticals, notes (1)–(2), and the plain English other than item (i)). Item (i) and its plain English are already in v1.2 and do not change (judge, F-2). The manager copies the signed §1.1–§1.5 with the lock's labels and compares by script.
7. **§5, O-10.** Replace by:
   > **O-10. Remaining steps:** the Haiku ledger check on this file; the sign-off by HQ and its two advisers under delegation. Nothing theorem-breaking was found in either round, and no prover or seat disputes that a statement is true.
8. **§5, O-12** stays as it is: an open remark, not examined, not in scope.
9. **The ledger commit.** `bf5f9795` stays as long as no cell of L-01 … L-10 changes on main. If one changes before
   the check, the quoted cells are recopied and the commit updated.

### 2. What the Haiku ledger check must cover

File: `phase1/PROPOSAL_FINAL.md`. Ledger: `Theory_work/LEDGER.md` on main, at the commit named in the file. Rule for
every comparison: read `\|` in a ledger cell as `|`.
1. §1.2 (row L-08) and §2.2 (nine rows): the ten statements against the "Exact statement" cells of L-01 … L-10,
   word for word.
2. §2.1: every tag is "uses L-xx"; no NEW, no CHANGES; the status of each of the ten rows in the ledger is "passed"
   and carries no REVISIT.
3. Statement against tags: every assumption named in §1.2 (A8: the sampling clause, (a), (b)) and in §1.3 (A9′,
   A10, $2\le|\mathcal C|\le n^A$ as candidate A3, candidate A4–A6, candidate A7′(a) and A7′(b)) has a row in §2.1,
   and §2.1 has no row that the statements do not use (A1 and A2 are there as "through L-09" and "through L-10").
4. Users cells: "Thm M (any law)" is in the cell of L-08; "Cor M1 (many candidates)" is in the cells of
   L-01 … L-07, L-09, L-10.
5. §2.3: the three block quotes of the L-08 Test, joined, against the ledger cell, word for word; for each row the
   route named (F or L) is a route named in the ledger Test.
6. The change log has the Theorem 3 round-1 line; the L-08 Evidence names this run's round-1 ruling and V-1; no row
   from L-11 onward is tagged in §2.1.
7. Two comparisons that are not ledger text, in the same pass, because edits 3 and 4 touch them:
   - §1.3(i), from "Then" to "only the constants.", against `Dept/t1/THM1.md` on main, Part A §1.3: word for word;
   - §1.4, item (i), from "(i)" to "individual coefficients.", against the plain English of Cor M1(i) in [LS] v1.2
     (main `d7c14db3`): word for word once "Thm D" is read as "Theorem 1".

   Also §1.2, from "Assume A8(a)" to "is covered.", against [LS] Thm M: word for word.

### 3. Points for the signers (HQ and the two advisers)

1. **What is signed.** §1.1–§1.4 and notes 1–9 of §1.5. Against the lock: Theorem 3 keeps (i)–(iii) and the
   paragraph on $f_0$ unchanged and gets a truer title, the ledger text of A8 and a setting that can be read on its
   own. Corollary 2(i) is the text already signed with Theorem 1. Corollary 2(ii) is re-anchored to the signed
   Theorem 2, and in (b) it now carries the expectation bound and the rate for
   $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$ in place of a limit. The old statements follow from the new ones.
2. **Assumptions.** None added or changed. Ten rows, all passed on Fundamental or verified Literature routes; no
   empirical test. Corollary 2 is Theorems 1 and 2 applied to the candidate problem; the proof of Theorem 3 is the
   existing one.
3. **Two edits after the council's last reading**, both in `PROPOSAL_FINAL.md` and both without mathematical
   content: the source parenthesis of §1.3(i) and the lead of item (i) in §1.4, which is now the lock's.
4. **A9′ is the assumption to look at in Corollary 2.** Under it the working model is correct for the candidates;
   the only misspecification allowed is left-out predictors with a normal, independent remainder. The file says so.
   A general response law is covered by Theorem 3, for a fixed law and a fixed candidate set.
5. **A8(b) is sufficient for exact support; its necessity is not claimed.** The example in which exact support
   fails without it (§3.5, note 10) is commentary and is not signed. Phase 2 line-checks it or deletes it.
6. **The selection constant is not sharp.** $C_\beta>C_{\rm sel}\ge45.25$; no simulated cell meets it (ledger Note 2).
   On the paper's S1 and S2 designs the hypotheses of (i) hold for every candidate set fixed in advance, and those
   of (ii)(a) when the projected support is not empty. The $p=10^6$ specification is still unread.
7. **Downstream.** Corollary 3: pointers only, due when [LS] is edited at the final signature. Corollary 2G: no
   REVISIT (ledger Note 7). Whether the size clause carries over to Corollary 2G is an open remark (O-12), outside
   this run.
8. **Lean.** No declaration exists for either result. The delta is §7 and waits for the owner to reopen Lean.

### 4. Owed, none a gate for the phase-1 signature

- Phase 2 (at most 4 rounds; statement and assumptions exactly as signed): the final proof in its own file, citing
  the pinned files without editing them; (i) by citation of `THM1.md`, never of `COR3.md`; the transfer line for
  the expectation form of (ii)(b); the law of the iterated logarithm cited from Einmahl and Li (2005); §3.5
  line-checked or deleted, with its script committed or its numbers dropped; note 12 by citation of
  Proposition SH. The outer-probability convention ruled by HQ applies.
- At the final signature: the [LS] edit and its script comparison (F-2); the Corollary 3 pointers; the ruling on
  the seed labels in the users cells.
- The $p=10^6$ design specification (O-8).
