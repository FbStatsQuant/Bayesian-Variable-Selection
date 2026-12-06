CLOSED: 16 of 16 (J6: 3 of 3; nitpicks: 13 of 13)  OPEN: 0  NEW: 0  SAFE STOP: YES (judge's side)

# Corollary 3, phase 2, round 2: judge rulings

Judge: Fable 5.2, effort high, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md` ("Phase 2", "Safe stop").
Read: `phase2/round2/MERGED.md` (`dept/theory-cor3` `f8af4e0b`) through its full diff against
`phase2/round1/MERGED.md` (every hunk), `BRIEF_COUNCIL.md`, the three fix-checks (CF 20/0, CA 20/0, CN 17/0, no
remarks), my `round1/JUDGE_RULINGS.md`, the ledger on main `1e31c2b6` (last changed at `7f43cb07`), and the
Theorem 5 precedent for the final file and the users cells (`dept/theory-t5` `76393b4d`, ruling §4, §6, §7; ledger
`7f43cb07`). Not read: `DRAFT_*.md`.

## 1. What I checked myself

| Check | Result |
|---|---|
| Part A against `phase1/PROPOSAL_FINAL.md` §0–§1.7 (script, heading levels unshifted) | identical, 180 lines |
| Row texts L-01 … L-10 in Part B against the ledger on main `1e31c2b6` (script) | all ten match |
| Quoted block of Lemma D⁺ against signed §3.4 | identical, 8 lines |
| Pins (LF-normalised sha256, first 16) | [PD] `917441014785cc60`, [PM] `92a063a7dd52b1b4`, DIST12 `111c31af7990b881`, [DES] `7574af0fb7d0be6d`, [SC] `a24fa9fec91f7b1d`, [HL] `d37295316eda3ac8`, L-SCALE `86da8d247fc6ef2e`, [LS] `750278434503e4d0`: all as in the header |
| Diff of round 1 against round 2 | every change is a ruled item, the header, the change table or Part H; no other proof step changed |
| Part H script, run by me | reproduces the table of Part E and the enumeration line exactly |
| Ledger tags in the file | only L-01 … L-10, and "L-28 onward" once in the header (a statement of non-use) |

**Sentences the merge added beyond the ruled texts.** All correct.
- *J6-2, proof sentence (C.8).* The radius is $C_L\sigma_{\mathcal C}\sqrt{M\log n/\{n\,\phi_n(M)\}}$ with $C_L$, $M$ fixed,
  which gives both equivalences. In the example A9′, A10 ($s_{\mathcal C}=0$), A4 ($L=1$), A5, A6 hold, and A3 holds
  because $|\mathcal C|=2$. The sentence need not name A3.
- *N-6.* "At the finitely many earlier indices the signal can be reduced": correct, and the limit is unaffected.
- *N-8(d).* "The mean of the response lies in the span of the intercept and the columns of $S$": true in note 1
  and in Lemma N4(ii), the two uses.
- *N-10.* "$n\ge2s_{\mathcal C}$ as above, and the response is non-constant almost surely under A9′": correct.
- *N-1.* "The coefficient vector of the empty model is zero for every draw": correct.
- *N-4.* With $y=x_1+x_2+x_3+\sqrt{1+\tfrac12x_1x_2x_3}\,\xi$: $\beta^{\mathcal C}=(1,1,1)$, $S_0^{\mathcal C}=\mathcal C$,
  $E(x_j^2u^2)=1$, $\Omega_{\mathcal C}=I_3$. A8(a) and A8(b) hold.

## 2. Round-1 items

| Item | Ruling | Where |
|---|---|---|
| **J6-1** scale step of Lemma D⁺ | **CLOSED** | C.6, derivation item 2: my paragraph word for word; L-SCALE §3 items 4–6 in Parts D and G; the quoted block untouched. |
| **J6-2** "informative" | **CLOSED** | C.8, bullet "§1.6": ruled text, plus the proof sentence; F-10 in Part F. |
| **J6-3** premises of C.8 and C.10 | **CLOSED** | C.8, bullet "§1.7"; C.10 opening, "Both premises are needed", $s_{\mathcal C}=2s$ and $\max\{1,b-1\}s$. |
| N-1 … N-13 | **CLOSED**, all thirteen | As listed in the file's change table; each checked in the diff. |
| Readings F-1, F-2, F-3, F-10 | recorded as ruled | Part F. None alters what (I-a), (I-b), (II-a), (II-b) claim. |

No seat raised a new issue, and I found none.

## 3. Ledger rulings

**None.** No row statement, Test, Evidence or Status changes. No row is added. Nothing is marked REVISIT. The L-08
status stays "passed; Thm M REVISIT (wording only)".

Two points, so that the manager and the Haiku check need no further ruling:
- *Users column.* At the signature the manager replaces "Corollary 3 (phase 1, proposed)" by "Corollary 3" in the
  "Theorems using it" cell of the ten rows L-01 … L-10, keeping the qualifiers that follow it. This is bookkeeping,
  as for Theorem 5 (`7f43cb07`): no row change, no REVISIT. Suggested change-log line:

  > - 2026-12-06: Corollary 3 SIGNED (HQ under owner delegation; final proof dept/theory-cor3 <commit>, merged to main <commit>). Per the Corollary 3 judge, phase 2 R2 ruling §3 (dept/theory-cor3 <commit>): "Corollary 3 (phase 1, proposed)" → "Corollary 3" in the "Theorems using it" cell of rows L-01 … L-10, qualifiers kept (bookkeeping; no row change, no REVISIT).

- *Note 4 on L-10.* It says the three cases are "derived in the Corollary 3 file". After the signature that file is
  `Dept/cor3/COR3.md`, C.10. So C.10 stays in the final file. The note's text does not change.

## 4. Safe-stop check (protocol, "Safe stop", phase 2)

| Condition | Verdict |
|---|---|
| The judge rules every approved issue resolved | **Yes.** 3 of 3 and 13 of 13. |
| Every step is complete; every lemma is proved, an input from another theorem, or a verified citation | **Yes**, with the two classes below. |
| The statement is unchanged from phase 1 | **Yes.** Part A, the ten row texts and the Lemma D⁺ block are identical by script. |
| The Haiku ledger check is clean | **Owed** (§6), on the final file. |
| Signature | **Owed**: HQ with its two advisers, under the owner's delegation. |

**The proof is complete and correct, and ready to become the final theorem file.** No pause condition holds: round
2 of 4, no dispute on the truth of a statement, no empirical result.

*Lemma classes, stated plainly.* Besides lemmas proved in the file and the conclusions of Theorem 3 and
Corollary 2, the proof consumes:
- checked lemmas of the repository at pinned versions ([SC], [HL] §4, [DES] §3, L-SCALE §3, [PM] Lemma M0), as the
  other theorems of this run do;
- **Lemma D⁺**, a display from the proof of Theorem 1, accepted by HQ at the phase-1 signature as a pinned checked
  lemma. Only (II-a) and the headline rest on it. The standing condition is unchanged: the Theorem 1 brief asks
  for the size clause in the statements of Theorem 1 and Corollary 2(i); when that is signed, Lemma D⁺ becomes an
  input from another theorem.

No literature result is a step of the proof.

## 5. The final file

`Theory_work/Dept/cor3/COR3.md` is `phase2/round2/MERGED.md` with these edits and no other. All are text-only; no
proof step, statement or row text is touched.

1. **Title.** "Corollary 3 — Coefficient contraction under misspecification (protocol run, final proof)".
2. **Header, lines 3–10.** Replace by a status paragraph: final proof; phase 2 safe stop (judge, round 2 of 4);
   statement and assumptions as signed in `phase1/PROPOSAL_FINAL.md`; ledger commit of the Haiku check; records in
   `phase1/`, `phase2/round1/`, `phase2/round2/`; Lemma D⁺ accepted by HQ at the phase-1 signature. Before the
   signature the status says "awaiting signature"; after it, "SIGNED" with the date.
3. **Delete** the section "Merge notes" (heading, the two sentences and the table) and the section "Round-2
   changes" (heading, the table, and its closing paragraph down to "…is not repeated here.").
   **Keep** what stands between them: the key of the labels [LS] … L-SCALE, "No statement and no assumption is
   changed…", the B1/B2 sentence, the bold REVISIT line, the pins paragraph and the contents line.
4. **Readings.** Keep one line in the header: "Readings of record (ruled readings, not changes): F-1, F-2, F-10
   (Part F); F-3 needs none."
5. **Part H is dropped.** The script is not part of a theorem file. It stays in the repository in
   `phase2/round2/MERGED.md`, Part H. Consequences, exact:
   - contents line: delete "· H script of the numerical check";
   - Part E, numerical check, first sentence: replace "The script of Part H (the judge's script, re-run by me with
     the same seed; pure Python, about two seconds)" by "The script of `phase2/round2/MERGED.md`, Part H (pure
     Python, seeded; run by the judge and by Prover-F with the same output)"; replace "My run reproduces the
     judge's table:" by "Output:";
   - Part E, enumeration check: replace "(same script, last lines)" by "(same script, last lines; `phase2/round2/MERGED.md`, Part H)".
6. **Part A heading note** stays as it is (N-13). Part A is not edited, except for note 3 if the signer takes the
   option of §7.
7. **Parts B, C (C.0–C.10), D, E, F, G** stay. C.10 stays (ledger Note 4 points to it). Part F stays, with F-6
   (O-8 open) and F-7 (dependence on Lemma D⁺).
8. **Provenance words inside Part C** ("from A's draft", "Prover-A's route", "In A's words", "the two drafts",
   "Prover-F's round-1 draft compared…"): they may stay. Removing them is optional and must not change a formula.

## 6. What the Haiku ledger check must cover

Run it on `COR3.md` against `Theory_work/LEDGER.md` at the current main commit, and name that commit in the report.

1. **Rows, word for word.** For each of L-01 … L-10: the text in Part B equals the ledger's exact statement (table
   escapes of the bars removed). In the ledger each of the ten has status "passed"; L-08 reads "passed; Thm M
   REVISIT (wording only)".
2. **Tags.** Every tag L-xx in the file is one of L-01 … L-10, or "L-28 onward" in the header, which is a statement
   of non-use. Aliases: A1 … A7′ = L-01 … L-07; A8 = L-08, parts (a), (b); A9′ = L-09; A10 = L-10. The "Ledger ID"
   column of Part B agrees with them. No removed row is cited.
3. **Users.** Each of L-01 … L-10 names Corollary 3 in "Theorems using it", with the qualifier matching the "Used
   by" column of Part B: L-01 via A9′; L-02 via A10; L-03 … L-06 Part II, candidate form; L-07 (II-b), parts (a) and
   (b); L-08 (a) Part I, (b) (I-b); L-09 and L-10 Part II. No other active row names Corollary 3. Before the
   signature the name reads "Corollary 3 (phase 1, proposed)"; after it, "Corollary 3". Either is a pass at its
   time.
4. **Part A.** Equal to `phase1/PROPOSAL_FINAL.md` §0 and §1.1–§1.7, word for word, heading levels shifted by one.
   If the signer takes the option of §7, note 3 of §1.5 must equal the text of §7 exactly, and nothing else differs.
5. **Lemma D⁺.** The quoted block in C.6 equals `phase1/PROPOSAL_FINAL.md` §3.4, word for word.
6. **Note 4 on L-10.** The three counts in C.10 agree with the note: two nearest candidates for correlation
   $\rho^{|j-k|}$; $b-1$ for independent blocks; $\gamma_j=\beta^*_k\rho/\{1+(|\mathcal C|-1)\rho\}$ for equal correlation.

A mismatch in markup only (escapes, line breaks) is reported as markup and is not a failure.

## 7. The signer's option on note 3

Signed note 3 of §1.5 ends: "A lower bound on the rate is claimed only once the posterior mass on the omitting
models is shown; that is a short extension, to be written in phase 2 or the note dropped. Outside the statement."
Proposition SH (C.9) now proves it. The note is outside the statement, and the signed sentence itself foresaw this
completion, so the edit is text-only and does not go back to phase 1.

**I recommend taking the option.** Otherwise the final file carries a sentence that says the work is still to do.

**Note 3, optional text (exact; replaces the whole of note 3 in Part A).**

> 3. **Rate in (II-a).** It cannot be improved for this posterior without a signal condition. In the two-candidate
>    example of [LS] Cor M1(ii) (one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$), on every model that omits
>    the active candidate $\|\beta-\beta^{\mathcal C}\|_{\rm pr}$ is at least that effect, and the posterior probability of
>    the models that contain the active candidate tends to 0 in probability (Proposition SH, C.9). So
>    $\Pi\{\|\beta-\beta^{\mathcal C}\|_{\rm pr}>c\,\sigma_{\mathcal C}\sqrt{\log n/n}\mid D_n^{\mathcal C}\}\to1$ in probability for every
>    $c<C_\beta/\sqrt2$, and for classes with $s_{\mathcal C}\ge1$ the constant $C$ of the headline cannot be below 1. This
>    concerns this posterior; no minimax bound over procedures is claimed. Outside the statement.

Every clause is a conclusion of Proposition SH as proved (both bullets and its closing paragraph, with the scope
$s_{\mathcal C}\ge1$ of N-6).

If the option is taken:
- the header of `COR3.md` lists it: "Text-only edit at sign-off: §1.5 note 3 (lower bound, now proved by
  Proposition SH)";
- Part F, F-4, last sentence becomes: "Note 3 was reworded at sign-off to state this (text-only)."

If it is not taken, note 3 stays verbatim and F-4 stays as it is.

## 8. For the signature

1. Prover-F writes `COR3.md` from §5 (and §7 if HQ takes the option, which HQ decides before the file is written).
2. The Haiku ledger check of §6 is clean on that file.
3. HQ and its two advisers sign. One line for them, unchanged from phase 1: the headline rests on Lemma D⁺ as
   pinned; Part I and (II-b) do not.
4. At the signature the manager makes the users-cell replacement of §3 and adds the change-log line.

Open after the signature, outside this corollary: O-8 (the paper's sentence on A10 does not cover the $p=10^6$
runs) and the Theorem 1 dependency for the size clause.
