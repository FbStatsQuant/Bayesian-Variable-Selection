IMPORTANT: 0  NITPICK: 0
CLOSED: 1 of 1 J1 items, 10 of 10 nitpicks  OPEN: 0  NEW: 0

# Theorem 1 (density, Thm D) and Corollary 2(i), phase 1, round 2: judge rulings (fix-check)

Judge: Fable 5.2, effort high, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. Branch `dept/theory-t1` at
`3581ed90`; `round2/MERGED.md` is unchanged since `f170d00b`, the text the council read. Ledger on main `fb594821`.
Read: `round2/MERGED.md` in full, `round2/BRIEF_COUNCIL.md`, `round2/PACKAGE.md`, the three fix-checks, my
`round1/JUDGE_RULINGS.md` (`f269b637`), the ledger on main, [LS] v1.1 (Thm D, Cor M1). Not read: the round-2 drafts.

**What I checked myself.**
- **Statement diff, by script, round 1 against round 2.** §1.1: no change. §1.2 and §1.3: one added line each, the
  J1-1 sentence, word for word. §1.4: the A5 clause of N-1. §1.5: the freeze paragraph, notes 4, 5, 6 as ruled. §3.3:
  no change. Nothing else moved in the signed text.
- **Ledger copies, by script against main `fb594821`.** The "Exact statement" cells of L-01 … L-06 and L-09 are
  character-identical to §2.2. L-10 is identical once the table escape is read (ruling below). The L-05 Test, the
  L-05 Evidence and the L-02 Evidence quoted at the end of §5 are character-identical to the ledger cells. All eight
  rows have status "passed"; none carries a REVISIT.
- **The ledger write.** The L-05 Test ends with my round-1 paragraph, unaltered; the two Evidence cells and the
  change-log line are as ruled, with `f269b637`.
- **Pins.** [PD] `917441014785cc60`, [PM] `92a063a7dd52b1b4`, [D12] `111c31af7990b881`: unchanged.
- **Note 5 (signed).** The new sentence is true: two vectors with at most $s$ nonzero entries that give the same law
  differ on a set $T$ of at most $2s<C_q\le C_qM\log n$ predictors, and for $n\ge n_0(M)$ A5 gives
  $\lambda_{\min}\{\operatorname{Corr}(x_T)\}>0$, so the difference is zero.
- **The old texts quoted in §1.6 and L-Δ1** agree with [LS] v1.1 l.241–243, l.361–362 and l.377–378.
- **§3.6.** Marked as commentary in its heading, its first paragraph, §0, the freeze paragraph of §1.5, and O-3. It
  claims no necessity of A5 and is consistent with V-1. I checked the determinant factor ($n\le D_S<n+1$ for every
  size $k\ge1$) and the prior ratio; the rest is for phase 2.

## Remark table

The council made no remark (CF, CA, CN: 12 of 12 FIXED each; no new issue). The table closes the round-1 items.

| Item | Ruling | Where it is fixed |
|---|---|---|
| J1-1 (dependence of $C_1$ in both statements) | **RESOLVED** | §1.2 and §1.3, directly after displays (1) and (2); §0 first bullet; §1.6 (two rows; "Why" item 1); §3.4; L-Δ1, L-Δ2 "Witnesses", L-Δ5; O-4. The existential clause keeps its one list. |
| N-1 (A5 in a density theorem; V-1; NEC) | **CLOSED** | §2.3 row L-05 and V-1; §1.4; O-6, O-7; §6 items 1, 15; §3.6 as commentary. |
| N-2 (nonsingular $\operatorname{Var}(x_{\mathcal C})$; uniqueness of $s_0$) | **CLOSED** | §2.1 row A9′; §3.4; §1.5 note 5. |
| N-3 (retained and population $s_0$) | **CLOSED** | §3.2, last three bullets; O-8. |
| N-4 (V-2 limited to S1 and S2, with numbers) | **CLOSED** | §2.3 V-2; O-11. Both provers and seat CF recomputed the numbers; they agree with mine. |
| N-5 (Lean delta: names, witness, declarations) | **CLOSED** | L-Δ3, L-Δ4; O-8. |
| N-6 (what the signature freezes; notes 4, 6; §3.5) | **CLOSED** | §1.5 opening paragraph, notes 4 and 6; §3.5 heading and claim. |
| N-7 ($d_1$) | **CLOSED** | §3.1 step 4. |
| N-8 ([SCA] item 4 through the complement) | **CLOSED** | §3.1 step 1; L-Δ4. |
| N-9 (§6 bookkeeping) | **CLOSED** | §6 header, items 4, 15, 16. |
| N-10 (phase 2 keeps the pinned files) | **CLOSED** | O-8. |

Nothing theorem-breaking was raised in this round, by the council or by me.

## Required fixes

None for the provers. The text-only edits for `PROPOSAL_FINAL.md` are listed under "Phase-1 safe-stop check".

## Ledger rulings

**None.** No row text, Test, Evidence, status or "Theorems using it" cell changes in this round. No NEW row, no
CHANGES, no REVISIT. The round-1 write on main `fb594821` is correct and complete. Theorem 1 is not added to any
users cell, now or at the signature: "Thm D (density)" and "Cor M1 (many candidates)" are already there.

**The L-10 escape: it does not matter, and the proposal keeps the plain bar.**
- In the ledger the row sits in a table, where a bar inside a cell must be written `\|`. That is table syntax, not
  content.
- Outside a table the same formula is written `|S_0^{\mathcal C}|`. Writing `\|` there would be wrong: inside a
  formula `\|` is the double bar of a norm.
- Precedent: the signed `Dept/cor3/COR3.md` (Part B) writes L-10 with the plain bar, and its Haiku check is clean.
- For the Haiku check: in every ledger cell read `\|` as `|` before comparing. With that reading L-10 is
  word for word. A difference that remains after it is a real difference.

**Suggested change-log line (optional; no cell changes).**
> 2026-12-06: Theorem 1 judge, phase 1 R2 (dept/theory-t1 ‹commit›): J1-1 resolved; phase 1 at a safe stop on the judge's side. No ledger change.

## Pause check

**No pause.** Round 2 of 5. No prover and no seat disputes that a statement is true. There is no empirical route.

## Phase-1 safe-stop check

**Verdict: SAFE STOP on the judge's side. The proposal is ready for the signature of HQ and its two advisers once
the two mechanical items below are done. No round 3 is needed.**

Protocol list:
1. *Every approved issue resolved, nothing theorem-breaking in the last round.* Yes.
2. *Every assumption has a passed test in the ledger.* Yes: L-01 … L-06, L-09, L-10 (main `fb594821`).
3. *The sketch uses every assumption.* Yes: §3.3 for A1–A6, §3.4 for A9′ (both clauses), A10 and the candidate forms.
4. *Haiku ledger check clean.* Owed, on `PROPOSAL_FINAL.md`.
5. *Signature.* Owed.

### 1. What goes into `phase1/PROPOSAL_FINAL.md`

`PROPOSAL_FINAL.md` = `round2/MERGED.md` (`dept/theory-t1` `f170d00b`) with these text-only edits and no other.
None touches §1.1–§1.5.

1. **Title and header.** Title: "# Theorem 1 (consistency of the fitted density, Thm D) and Corollary 2(i), phase 1:
   PROPOSAL_FINAL". Replace the first paragraph (l.3–8, from "Prover-F, 2026-12-06." to "Paths are relative to …")
   by:
   > **Status: phase 1 at a safe stop on the judge's side (round 2 of 5; `round2/JUDGE_RULINGS.md`, `dept/theory-t1` ‹commit›). Awaiting the Haiku ledger check and the signature of HQ and its two advisers.** This file is `round2/MERGED.md` (`dept/theory-t1` `f170d00b`) with the text-only edits of that ruling and no other. Records: `round1/` and `round2/` (drafts, merged texts, council reviews, rulings); citation record `round1/CITE_VERIFY.md` (`dept/theory-t1` `74cfa620`; 16 of 16 items VERIFIED). Ledger cells are verbatim from main `fb594821` (§2.2 and the block at the end of §5). Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. Paths are relative to `Theory_work/` unless they start with `Docs/` or `Lean/`.

   The paragraph of abbreviations ([LS], [PD], …) and the line on Theorem 2, Theorem 3, Corollary 2 stay.
2. **§0, first bullet.** Delete the last sentence, "The two provers proposed the same display."
3. **§1.6, row "Corollary 2(i), plain English", column "New".** Replace by the sentences of §1.4, so that one text
   goes into [LS]:
   > "This bounds how many candidates are selected. It does not say which, and it says nothing about individual coefficients."

   §1.4 is the signed text and does not change. The row quoted a different wording of the same content.
4. **§2.3, V-2, last paragraph.** "*Confirmed against the file by this prover:*" becomes "*Confirmed against the file
   (both provers, seat CF and the judge):*". Delete "Both provers ran this check."
5. **§5, O-10.** Replace by:
   > **O-10. Remaining steps:** the Haiku ledger check on this file; the sign-off by HQ and its two advisers under delegation. Nothing theorem-breaking was found in either round, and no prover or seat disputes that a statement is true.
6. **§7.** Remove the whole section (7.1, 7.2 and the closing list). The statement changes are in §1.6.
7. **The ledger commit.** `fb594821` stays as long as `Theory_work/LEDGER.md` is unchanged on main. If it changes
   before the check, the quoted cells are recopied and the commit updated.

### 2. What the Haiku ledger check must cover

File: `phase1/PROPOSAL_FINAL.md`. Ledger: `Theory_work/LEDGER.md` on main, at the commit named in the file. Rule for
every comparison: read `\|` in a ledger cell as `|`.
1. §2.2: the eight statements against the "Exact statement" cells of L-01, L-02, L-03, L-04, L-05, L-06, L-09,
   L-10, word for word.
2. §2.1: every tag is "uses L-xx"; no NEW, no CHANGES; the status of each of the eight rows in the ledger is
   "passed" and carries no REVISIT.
3. Statement against tags: every assumption named in §1.2 (A1–A6) and in §1.3 (A9′, A10, candidate A4–A6, and
   $2\le|\mathcal C|\le n^A$ as candidate A3) has a row in §2.1, and §2.1 has no row that the statements do not use.
4. Users cells: "Thm D (density)" is in the cells of L-01 … L-06; "Cor M1 (many candidates)" is in the cells of
   L-01 … L-06, L-09, L-10.
5. End of §5: the L-05 Test, the L-05 Evidence and the L-02 Evidence, word for word.
6. §2.3: for each row the route named (F or L) is a route named in the ledger Test.
7. The change log has the Theorem 1 round-1 line, and rows L-07, L-08 and L-11 onward are not used anywhere in the
   file.

### 3. Points for the signers (HQ and the two advisers)

1. **What is signed.** §1.1–§1.4 and notes 1, 2, 3, 5, 7, 8 of §1.5. One change against the locked text: the
   posterior event gains "or $|S|>s_0+C_1M$", with one new constant $C_1$ that can be taken free of $L$; the same for
   Corollary 2(i) with $|S_0^{\mathcal C}|$. Hypotheses, $c_H$, $M_0$, $n_0(M)$ and the probability bound do not move.
   The old statement follows from the new one, so nothing that cites Theorem 1 breaks.
2. **Assumptions.** None added or changed. Eight rows, all passed on Fundamental or verified Literature routes; 16 of
   16 citations verified; no empirical test. The proof is the existing one: it already bounds the joint event.
3. **A5 is the assumption to look at.** Song and Liang's density theorems ask no floor on the design; Theorem 1 asks
   A5. It buys the rate $\sqrt{\log n/n}$ with a fixed prior and the size clause. Its necessity is not shown and not
   claimed. It holds on every S1 and S2 design ($c_\psi=3/17$, $\bar\kappa=6$, $s=10$, $A=2$). The $p=10^6$
   specification is still unread.
4. **Not signed.** Notes 4 and 6 and §3.5, §3.6. Two remarks there are not yet line-checked: any valid constants have
   $C_1\ge2c_H$, and with exactly duplicated predictors the size clause fails. Phase 2 checks each or deletes it.
5. **The size constant is not sharp.** The proof gives $C_1=132\,c_H$, so the slack $C_1M$ is at least 528 at every
   admissible level. What the clause says is that the excess over the true size does not grow with $n$ or $p$.
6. **Only item (i) of Corollary 2 is signed here.** Corollary 2 as a whole goes through the protocol with Theorem 3.
7. **Corollary 3.** It is marked REVISIT, for citation and pins only, when Theorem 1 is signed (final). The edit due
   is in O-4. Phase 2 does not edit [PD], [PM] or [D12] in place (O-8).
8. **Lean.** The theorem compiled on `lean/thm1` proves the old statement, which becomes a corollary. The new
   statement needs Lean work (§4). The sentence that $C_1$ is free of $L$ is not expressible in the present Lean
   shape; the choice is the Lean Department's.

### 4. Owed, none a gate for the phase-1 signature

- Phase 2 (at most 4 rounds; statement and assumptions exactly as signed): the final proof in its own file, citing
  the pinned files, with the changed lines written out (O-8); the inclusion for the retained and population $s_0$;
  the two lines behind note 5 (uniqueness) and note 8 (the almost-sure form for the joint event); §3.5 and §3.6
  line-checked or deleted.
- Writing and HQ: the sentence of [LS] l.149–150 on the necessity of A5 through Prop. NEC (O-7); the number 528
  (O-2).
- The $p=10^6$ design specification (O-11).
