# Pod 5 (Cor 3) · PLAN (to the Theory manager)

Full plan: `plan/FABLE_PLAN.md` (Fable lead). Independent scout: `plan/SCOUT.md` (Opus; Astra failed on the Codex limit).
Baseline at 8701b940: 182 pp; §A.5 runs pp.114–128 (14.0 pp, 884 lines).

## Headline
| | A5 lines | §A.5 pages |
|---|---:|---:|
| Now | 884 | 14.0 |
| Commit A, checker as is | ≈782–798 | ≈12.4–12.7 (−1.3 to −1.6) |
| Commit A with relaxations X1–X3 | ≈760–776 | ≈12.0–12.3 (−1.7 to −2.0) |
| Commit B (B1–B3), if taken | ≈742–761 | ≈11.8–12.1 (−0.25 more) |

Split: zero-Lean (A) −1.3 to −2.0 pp, 0 Lean lines. Lean-impacting (B) −0.25 pp: references and lemma numbering only, no Lean proof line.

## Where the length is
- **Proof proper (l.1–592, 9.1 pp).** Already telegraphic. Lean mirrors it lemma by lemma (half written), and the printed
  constants pin it. Its only slack is about 35 lines of audit prose and restated displays (Z1–Z8).
- **§A5:rem (l.593–884, 4.9 pp).** No Lean touches it. It holds the only proofs of signed remarks 1, 2, 4, 5, 7, 8 (B2)
  and of `prop:B-Cbeta`, so it stays. It can lose repetition of B2, a printed red `\todo`, and about a quarter of each
  proof. Two thirds of the saving is here.
- **Lock-list Part 2 (R01–R20).** No paper saving; the paper's argument is as short as Lean's at each place.

## Top cuts (commit A, zero-Lean)
- Remark 1 via Lemma N4(ii): −10 to −12 lines.
- Proposition SH proof: −10 to −12.
- N5 proof and afterword (cite `prop:B-A8b`): −10 to −12.
- Reading in words, with the red TODO and stale quotes: −8 to −9.
- N2 proof: −6 to −7.
- Proof-proper audit prose: about −35.

## Decisions requested
1. **Approve the plan.**
2. **X1–X3 checker relaxations (zero-Lean, −0.4 pp).** Delete remark `A5:conv-rem` (L47/"cited by no Lean document"),
   delete the unlabelled size-clause remark, and drop four `\emph` heads in `A5:rem`. Nothing else cites them, and no
   printed number moves (the remark counter is separate). They would go in an allowlist in the checker.
3. **O5 (recommended).** Add the two-line proof of B2 remark 5's empty-target sentence, which is proved nowhere now. It is
   the signed ruled reading F-1 of `COR3.md` Part F, using Thm 3(iii). It is an addition, zero-Lean, in its own hunk of commit A.
4. **Route options (none recommended now).**
   - O1: (I-a) from inside A3 Steps 2–3, dropping SB and ID: −0.9 to −1.1 pp, but it rewrites Lean `PartIa` and breaks
     black-box use.
   - O2: delete N2 (−0.55 pp); this reverses judge ruling J6-2.
   - O3: move the remark proofs to App. B (HQ; no net page gain).
   - O4: commit B (held).
5. **F1 (Lean-sensitive, lock K14).** The (II-a) Step 1 pointer cites "Theorem 1, Remark 2" with no `\ref`. The fix
   cites the definition of $n_0(M)$ in `A1:sec:const` and changes "depends on" to "is at least" at l.437. It is held in
   commit B by default. I am asking the Lean lead directly (cc you); if cleared, it goes in commit A as its own hunk.

## Flags
- New read-only citations after A: `A0t:ridgefit` (§A.1, cited not edited; Z4 uses it only if its setting covers A5:Q),
  `prop:B-A8b`, `app:B-mis`.
- Remark 1 and SH rewrites have no Lean gate. The non-author Fable must recompute their numbers.

## Execution (commit A)
Serial, bottom-up, each card exclusive on its A5 range:
- A4 Sonnet (l.794–884);
- A3 Opus (714–793);
- A2 Opus (593–713);
- A1 Sonnet (1–592);
- A5 Haiku (lock check, build, refs).

Then a non-author Fable review, and the SHA goes to you. Card B (Opus) drafts `commitB/` (F1, B1–B3, Lean memo), held.
Drafting starts now under the current checker; nothing that needs your OK is committed.
