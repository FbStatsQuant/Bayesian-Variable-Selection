VERDICT: 0 FAIL stands. Three header/owner-line edits (H-1, H-2, H-3), text-only. With them applied the REVISIT check is CLEAN.

# Corollary 3 REVISIT: judge ruling on the Haiku check

Judge: Fable 5.2, effort high, 2026-12-06. Read: `REVISIT_LEDGER_CHECK.md` (0 FAIL, 7 FLAG); `COR3.md` at
`dept/theory-cor3` `8c6667a4` (header l.1–32, §0 l.47–51); `Dept/t1/THM1.md` at `330e884d` and `dcd1fdb3`; the
ledger on main `7464b947`. Citations and pins only: no statement, assumption or mathematics changes.

## Rulings (the manager's flags; the report's numbers in brackets)

**(1) The R-11 sentence "The display is display (2) … copied without its tag" [report 2]. No edit.**
That sentence stood outside the quoted block of `REVISIT_T1.md`. It was my note to the prover, not text for
`COR3.md`. The block already says "[T1] §1.3, display (2)", and item 4 of the check found the display equal to the
source. The wording of my list was unclear.

**(3) The R-7 header line [report 3]. Edit H-1.**
"First line" meant the first bullet under "For the owner", which R-8(b) changed. The checker read it as the line
"**For the owner, one line each.**", which is unchanged. My wording was at fault. H-1 fixes it, and also names
H-3:

- Old: `§0, first line "For the owner"; §1.3 (II-a), first sentence;`
- New: `§0, the first bullet under "For the owner", and the third (ledger status of L-08; `Dept/cor3/REVISIT_HAIKU_RULING.md`); §1.3 (II-a), first sentence;`

**(6) The pin of `THM1.md` [report 1, 4, 5]. Edit H-2.**
- *The refreshed hash is accepted.* `07ada8adee26ae34` is the file at `dcd1fdb3`.
- *The change beyond the status line does not trigger REVISIT.* I diffed `330e884d` against `dcd1fdb3`: two hunks,
  line 3 (status) and D.3(iv) (l.706, `b16b0450`). Part A is identical at both commits (hash of the Part A text
  `4e40a13d182242a5` at each). D.3 is commentary outside the signed statement, and outside §1.1–§1.3 and note 2,
  which is the rule of the inputs line.
- *The label is wrong as written:* "main `330e884d`" stands next to a hash that belongs to `dcd1fdb3`. H-2, in the
  inputs line (header l.19):

- Old: `(§1.3, with §1.5 note 2; main `330e884d`; file sha256 `07ada8adee26ae34` @ `dcd1fdb3`)`
- New: `(§1.3, with §1.5 note 2; signed text merged at main `330e884d`, file sha256 `53242f532df05446`; current file sha256 `07ada8adee26ae34` @ `dcd1fdb3`, which differs from it only in the status line and in D.3(iv), outside §1.1–§1.3 and note 2)`

**(7a) L-07, the word "parts" [report 6]. No edit, on either side.**
The ledger's users cell reads "(II-b), cand., (a) and (b)". `COR3.md` does not quote that cell. "Parts (a) and (b)"
was my paraphrase in `phase2/round2/JUDGE_RULINGS.md` §6.3, as "candidate form" was for "cand.". Same substance.

**(7b) L-08 status [report 7]. Edit H-3.**
The ledger now reads "passed": the Theorem 3 judge cleared "Thm M REVISIT (wording only)" (change log, phase 1 R1,
`dept/theory-t3` `15d95423`). Part B of `COR3.md` quotes no status, so the rows still match. One sentence of
`COR3.md` is stale: the third bullet under "For the owner" (§0, l.50) says in the present tense that Thm M is
marked REVISIT. H-3:

- Old: `- L-08 changed in wording only (a usage parenthesis deleted); Thm M is marked REVISIT for that wording only.`
- New: `- L-08 changed in wording only (a usage parenthesis deleted); Thm M was marked REVISIT for that wording only, and the mark has since been cleared (ledger, Theorem 3 judge, 2026-12-06; L-08 reads "passed").`

This is a status pointer in an owner line, not part of §1. It is a fourth text-only difference between Part A and
the signed proposal, and H-1 names it in the header.

**(7c) Ledger Note 7. No edit.** It concerns Corollary 2G and [LS] v1.1. `COR3.md` cites Corollary 2(i) as signed in
[T1] and locked in [LS] v1.2, and does not use Corollary 2G.

## Ledger

**None.**

## Is the check clean?

**Yes, once H-1, H-2 and H-3 are applied.** No FAIL was found, and each FLAG is either accepted without an edit
((1), (7a), (7c), and the hash refresh and the D.3(iv) change in (6)) or closed by one of the three edits. A rerun
is not needed for mathematics. A short mechanical confirmation is enough: the three new texts are present and the
three old ones absent; the diff against `8c6667a4` has only these three hunks; Part A differs from
`phase1/PROPOSAL_FINAL.md` only in note 3, R-8(b), R-9, R-10 and H-3.

For later checks, the expected values of `phase2/round2/JUDGE_RULINGS.md` §6 are superseded in two places: the
L-08 status is "passed", and the L-07 users cell reads "(II-b), cand., (a) and (b)".
