VERDICT: ACCEPT, with two edits to the lock's own header text (E-1, E-2) and one correction in the diff record (E-3). No edit is inside a span that was compared with a signed text. One downstream text-only REVISIT is due: the header of `Dept/cor3/COR3.md`.

# LOCKED_STATEMENTS v1.3: scope check and the texts for the final signature

Judge: Fable 5.2, effort high, 2026-12-07. Read: `Dept/wave1_plan/LOCKED_STATEMENTS.md` as drafted at `dept/theory-t3`
`f169edcf` (v1.3, hash `48f5722ed4d2503b`), against v1.2 on main (`10a7c7d50a8d9b63`); `Dept/t3/LS_V13_DIFF.md` in
full; the signed `Dept/t2/THM2.md` (§1.1–§1.4), `Dept/t1/THM1.md` (§1.3), `Dept/t3/THM3.md` (Part A),
`Dept/cor3/COR3.md` (header, l.1152), `Dept/b1/COR2G.md` (Part II, Remarks); the ledger on main. HQ's scope: Thm M and
Cor M1 from the signed Theorem 3 + Corollary 2; Thm S aligned word for word with the signed Theorem 2; every lock
label kept; downstream text-only REVISITs listed.

## 1. What I checked, with my own script

- **Scope.** The line diff v1.2 → v1.3 has 17 hunks: 3 in the header, 1 in the A8 paragraph, 6 in Thm S, 3 in Thm M,
  4 in Cor M1. §0, A1–A7′, the text from the end of A8 to §2, Thm D, Cor S1 and §3–§5 are character-identical.
- **A8.** The A8 sentence equals ledger row L-08.
- **Thm S.** (math), (plain English), the body of note (5), note (7) and the three convention bullets equal the
  signed Theorem 2 (§1.2; "Meaning of $O_P$"; §1.4 notes 6 and 7; the last three bullets of §1.1), with no
  substitution. Notes (1)–(4) and (6) are those of v1.2. The numbers of note (1) agree with the explicit $C_*$:
  at $s=5$, $A=2$, $4C_*(5,2)=775.55$.
- **Thm M and Cor M1.** Every span equals Part A of `THM3.md` under the substitutions of §4 of the diff record:
  (math) with the sentence on "Assume A8(a)"; the plain English with the lock's tag; notes (1)–(5); the hypotheses;
  item (ii) with "Meaning of $O_P$"; the whole plain English of Cor M1; notes (6)–(9) and (12); the five convention
  bullets. Item (i) and its plain English are character-identical to v1.2. Notes 10 and 11 are not in the lock.
- **Consistency of what was kept.** §0 of the lock (unchanged) counts other data sets as failures in every
  probability; the new bullets add the loss 1 in expectations and the term "defined posterior", and do not
  contradict it. The signed Corollary 1 says that "the conclusions of Theorem 2(b)" include both displayed
  inequalities (its note 8), so the unedited Cor S1 says what is signed.
- **Pointers.** A search of the signed files for a rule that fires on a lock change finds one, in the header of
  `COR3.md`. No signed file other than the pinned proofs points to a note number of Thm M or Cor M1.

The record's 21 comparisons are right as reported.

## 2. Edits

**E-1 (lock header; name the signed file, not a branch).**
- Status line: replace "(`Theory_work/Dept/t3/`, `dept/theory-t3`)" by "(`Theory_work/Dept/t3/THM3.md`)".
- Change history, v1.3 bullet: replace "(dept/theory-t3)" by "(THM3.md)".

**E-2 (Thm S, the heading line of the conventions; the lock's own words).** The display copied from the signed
Theorem 2 carries that file's change tag "[Δ1]", which means nothing in the lock. The display stays word for word.
The heading line becomes:
> *Conventions (v1.3; from §1.1 of the signed Theorem 2: the items that §0 does not state. The tag [Δ1] in the display is that file's mark for the explicit $C_*$; it is kept because the text is copied word for word).*

**E-3 (diff record, §7, row "`LEDGER.md`, L-08").** The mark was cleared at main `bf5f9795` (status "passed").
Replace the "Status in v1.3" cell by: "Already cleared (main `bf5f9795`, Theorem 3 judge, phase 1 R1). The lock's
A8 now also equals the row." In §3, row TS-1 is unaffected: the heading line is not part of the compared span.

After E-1 and E-2 the lock hash changes; the record names the new hash. No comparison needs to be rerun for a
signed span; rerun the script once so that the record is of the final file.

## 3. The judgement calls of §2 of the diff record

1. **Convention bullets at the head of Thm S and Cor M1: ACCEPT.** The signed statements use symbols and terms that
   §0 does not define, and §0 is outside this change. The bullets are signed text, copied word for word, and they
   agree with §0. Without them the lock would lose the definition of $b^{\mathcal C}_j$ and of the explicit $C_*$.
2. **A8(b), the parenthesis removed: ACCEPT.** It was in my list ("so the text equals ledger row L-08"), the signed
   Theorem 3 quotes that row, and the parenthesis is false since Corollary 3 (I-b) uses A8(b) too.
3. **Thm S, note (7) replaced by the signed notes 6 and 7: ACCEPT.** The old note called the expectation bound a
   target that still needed a check; it is now part of the signed (b), so the old note would contradict the
   statement above it. Keeping the lock's list (1)–(7) is what HQ ordered. The signed notes 4, 5 and 8 of Theorem 2
   are not copied, and need not be: note 4 is the $\sqrt2$ example, which the lock has under Cor M1; note 5
   concerns Theorem 5; note 8 is covered by Cor S1 as it stands.
4. **Old note (5), extra sentences dropped: ACCEPT.** The label "(5)" and the paragraph "Meaning of $O_P$" are kept,
   with the same $K_\varepsilon$, $n'_\varepsilon$ and starting indices. Nothing is lost: $n_{C_q+1}$ is in the
   conventions, $n_\beta$ is defined in A7′(b), "along $n\ge n_\beta$" is in the signed (b), and the limit is replaced
   by the rate. The names $n^{(a)}_\varepsilon$, $n^{(b)}_\varepsilon$ were proof notation; the pinned proofs that use
   them are read at v1.1.
5. **Thm M, the sentence on "Assume A8(a)": ACCEPT.** It is part of the signed §1.2, and it is the sentence that
   says the sampling clause is assumed. My list did not name it; it belongs.
6. **Cor S1 not edited: ACCEPT.** Its "(math)" already says "the conclusions of Thm S(b) hold", with
   $C_\beta:=C_{\rm sel}+1$ and $n_\beta\le n^*$, which is the signed Corollary 1. It is outside HQ's scope, and no
   word of it is now wrong.

The two further points of the record:
- **The tag "(v1.1, G-b)" kept in the plain English of Thm M: ACCEPT.** A lock label, and the sentence it marks is
  unchanged.
- **Not copied (setting bullets already in §0; commentary notes 10 and 11; the source parenthesis of §1.3(i)):
  ACCEPT.** Notes 10 and 11 are commentary and are not needed by any pointer. Note 12 is copied because the signed
  Theorem 2 and Corollary 3 point to that example under Cor M1.

**Numbering of the notes.** Thm M has (1)–(5) and Cor M1 has (6)–(9) and (12), the numbers of the signed text.
ACCEPT: the cross-references inside the signed notes ("note 12", "note 7") stay valid.

## 4. The pointers of §7

- **"[LS] Thm M note 3" in the pinned `Dept/wave2/M/PROOF.md` (now note (4)); "[LS] note (7)" in
  `Dept/wave2/S/PROOF.md`.** No edit. Pinned files are read at the lock v1.1, where the pointers are right. The
  proofs of record are now `THM3.md` and `THM2.md`, which do not use these pointers.
- **The $\sqrt2$ example, now Cor M1 note (12).** Holds. "[LS] Cor M1(ii)" in `THM2.md` note 4 and in `COR3.md`
  still lands under Cor M1, on a note headed "in (ii)(b)". Neither file is edited for it.
- **"[LS] Thm S note 5"** (`THM2.md`, `COR3.md`, `COR2G.md`, `THM5.md`, ledger row L-07). Holds: the label is kept
  and the paragraph has the same constants and indices.
- **Line numbers of the lock** (Lean files; `THM1.md` l.866; `COR2G.md` l.1060; `LS_V12_DIFF.md`). No edit. They
  are v1.1 or v1.2 line numbers, the texts they point to are unchanged, and they had already moved in v1.2. For
  the Lean Department, when Lean reopens: cite the lock by label and version, not by line.
- **`COR2G.md`, Remark 1.** Read at the lock v1.1, by ledger Note 7 as extended below. Not edited.
- **Part A of `THM3.md`** says "[LS]" for the lock as it stood at v1.2; its header says so. Not edited.
- **`COR3.md`, header.** Text-only REVISIT, due now (next section).

## 5. Downstream text-only REVISIT to do now: `Dept/cor3/COR3.md`

Four edits, none inside its Part A, none mathematical. Record them in `Dept/cor3/REVISIT_T3.md`. Check by script:
the diff of `COR3.md` has exactly these four hunks and Part A is unchanged.

1. Status line (l.3), after the sentence on the Theorem 1 REVISIT, add:
   > **REVISIT after the signature of Theorem 3 + Corollary 2 (citations only; lock v1.3) applied 2026-12-07: `Dept/cor3/REVISIT_T3.md`.**
2. l.11, the parenthesis after the path of [LS]: replace "(v1.2; it differs from v1.1 only in Thm D and Cor M1(i),
   which gain the signed model-size clause)" by:
   > (v1.3. v1.2 changed Thm D and Cor M1(i), which gained the signed model-size clause. v1.3 aligns Thm S, Thm M and Cor M1 with the signed Theorem 2 and the signed Theorem 3 + Corollary 2, `Dept/t3/THM3.md`. The parts this file consumes did not change: see "Inputs")
3. l.19, "Inputs": replace "as locked at [LS] v1.2 (both unchanged from v1.1);" by:
   > as locked at [LS] v1.3 and signed in `Dept/t3/THM3.md`. What this file consumes from them is unchanged from v1.1: Thm M(i)–(iii), word for word, and from Cor M1(ii)(b) the bound $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$ with its starting indices. Cor M1(ii)(b) now also has an expectation bound and a rate for $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$, which this file does not use;

   In the same sentence, "and locked as Cor M1(i) in [LS] v1.2." becomes "and locked as Cor M1(i) in [LS] v1.2,
   unchanged in v1.3."
4. l.1152, "Inputs from other theorems": replace "As locked at [LS] v1.2 (unchanged from v1.1):" by:
   > As locked at [LS] v1.3 and signed in `Dept/t3/THM3.md` (the parts consumed are unchanged from v1.1):

The pointers "[LS] Thm S note 5" and "the example of [LS] Cor M1(ii)" in `COR3.md` stay as they are.

## 6. The other texts for the final signature

‹final commit› = the commit of `THM3.md` that is merged; ‹ruling› = `79f5321f` (phase 2 R1) and the commit that
carries this file.

**6.1 Order.** (1) E-1, E-2 in the lock, E-3 in the record, script rerun. (2) Signature; status paragraph of
`THM3.md`. (3) `COR3.md` (§5). (4) Ledger: users cells, Note 7, two change-log lines. One merge.

**6.2 `THM3.md`, status paragraph** (as for Theorem 1; not a hunk of the Haiku check). Replace "phase 2 safe stop on
the judge's side (…). Awaiting the Haiku ledger check and the signature of HQ and its two advisers (HQ sign-off
under owner delegation)." by:
> phase 2 safe stop (judge, round 1 of 4; `phase2/round1/JUDGE_RULINGS.md`, `dept/theory-t3` `79f5321f`). SIGNED 2026-12-07 by HQ under owner delegation (advisers Fable / Astra); merged to main ‹merge commit›. Haiku ledger check CLEAN (`phase2/LEDGER_CHECK.md`, judge ruling `phase2/HAIKU_RULING.md`). The lock v1.3 takes Thm M and Cor M1 from Part A (`LS_V13_DIFF.md`; judge `phase2/LS_V13_RULING.md`).

Fill the advisers' verdicts as given.

**6.3 Ledger, "Theorems using it" cells** (rows L-01 … L-10; this column only; by script):

| Seed label | Becomes |
|---|---|
| Thm D (density) | Theorem 1 (density) |
| Thm S(a) (inclusion) | Theorem 2(a) (inclusion) |
| Thm S(b) | Theorem 2(b) |
| Cor S1 | Corollary 1 |
| Thm M (any law) | Theorem 3 (any law) |
| Cor M1 (many candidates) | Corollary 2 (many candidates) |

Marks and qualifiers stay. The statement of L-07 keeps "Thm S note 5" (row text; it is also the lock's label).
Tests, Evidence, notes and the change log are not touched. Check after the write: no seed label is left in a users
cell, and the ten "Exact statement" cells are unchanged. Change-log line:
> 2026-12-07: Theorem 3 + Corollary 2 SIGNED (HQ under owner delegation; final proof dept/theory-t3 ‹final commit›, merged to main). Per the Theorem 3 judge, phase 2 R1 ruling (dept/theory-t3 79f5321f): in the "Theorems using it" cells the seed labels are replaced by the paper numbers (Thm D → Theorem 1, Thm S(a), Thm S(b) → Theorem 2(a), Theorem 2(b), Cor S1 → Corollary 1, Thm M → Theorem 3, Cor M1 → Corollary 2), qualifiers kept (bookkeeping; no row change, no REVISIT).

**6.4 Ledger Note 7, extended.** Append to the note, exact text:
> Corollary 2G also does not claim what the signed Corollary 2(ii)(b) adds to the lock v1.1 (`Dept/t3/THM3.md`): the expectation bound $E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_E\,r_n$ and the rate $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_E\,r_n$. Part II(ii) has the bound in probability, the PIP bound and the limit $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$, and its Remark 4 says that no expectation rate is claimed. So three things are not claimed under Corollary 2G: the model-size clause, the expectation bound and the rate for $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$ (Theorem 3 judge, phase 2 R1, dept/theory-t3 79f5321f; HQ).

Change-log line:
> 2026-12-07: Note 7 extended (HQ; Theorem 3 judge, phase 2 R1): Corollary 2G does not claim the model-size clause, the expectation bound of Corollary 2(ii)(b) or the rate for $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})$; COR2G.md not edited. No row text, Test, Evidence, Status or users cell changed; no REVISIT.

**6.5 Not edited at the signature:** `THM1.md`, `THM2.md`, `COR2G.md`, `THM5.md`, the pinned proofs, Part A of
`THM3.md` and of `COR3.md`, the Lean files.

## 7. For HQ

- The lock v1.3 is now consistent with the four signed files it mirrors: Thm D and Cor M1(i) with `THM1.md`, Thm S
  and Cor S1 with `THM2.md`, Thm M and Cor M1 with `THM3.md`.
- Under Thm S the lock keeps its own notes (1)–(4), (6). They are consistent with the signed notes of Theorem 2 but
  are not word for word those notes. That is what "every label kept" means, and I accept it.
- Nothing in v1.3 changes a hypothesis or a conclusion of a signed statement. Every changed sentence is signed text
  or the lock's own bookkeeping.
