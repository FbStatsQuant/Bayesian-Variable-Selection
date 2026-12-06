IMPORTANT: 0  NITPICK: 10

# Theorem 1 (density, Thm D) and Corollary 2(i), phase 2, round 1: judge rulings

**No fix touches the signed statement. Nothing goes back to phase 1. No round 2 is needed: phase 2 is at a safe
stop on the judge's side.** The eleven council remarks are all correct in content; none is a failing step, so all are
nitpicks (N1 … N10, two merged). CA-1 (measurability), which its seat marked important, is ruled below.

Judge: Fable 5.2, effort high, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2" and "Safe stop". Branch
`dept/theory-t1` at `688c8251`; `phase2/round1/MERGED.md` is unchanged since `a173de90`. Main at `50f6f42c`.
Read: `MERGED.md` in full, the two briefs, the three reviews, `phase1/PROPOSAL_FINAL.md`, the ledger on main, [PD]
§2.2, §3.3, §5, §6, [D12] D.0–D.4, `X.md` §0, `Dept/t2/THM2.md` on main (status, §1.3, Lemmas A.2, A.4, A.5, A.7). Not
read: the two drafts.

**What I checked myself.**
- **Frozen text, by script.** Part A equals §1.1–§1.5 of the signed file character for character. The eight rows of
  Part B equal the "Exact statement" cells on main (L-10 after the table escape); all eight are "passed".
- **Hashes (LF-normalised), recomputed.** [PD] `917441014785cc60`, [PM] `92a063a7dd52b1b4`, [D12]
  `111c31af7990b881`, [DES] `7574af0fb7d0be6d`, [SCA] `86da8d247fc6ef2e`; and, for N8, `X.md` `15d23ee7a05e96a1`,
  `T.md` `193cdc8145e724e8`, `H.md` `1ca0d39c24eebd49` (the pins of [PD] §1, l.50–52), `BRIDGE.md`
  `86563dc1ff3c15e0`, `L-SCORE.md` `a24fa9fec91f7b1d`.
- **Part C, every step.** Lemma C.2 ([PD] §3.3: the master constants are functions of $(s,A,\bar\kappa,c_\psi)$; $L$
  enters $n_B$, $n_R$ only). Lemma C.3 and (C.4). Lemma C.3a: the three bullets, in the order [D12] D.4 Step 2
  needs (the integer bound gives $|\operatorname{supp}u|\le d_1$ before 32 is relaxed to 33); the sum is
  $(C_X^2+C_X/2+1+C_T)\,t/n$. C.4: the scale step through the complement; $\mathcal E^+\subseteq G_t$;
  $\mathfrak F_n\subseteq F_n^+\subseteq\mathcal G^c\cup\mathcal E^{+c}\cup\mathcal N$; the count
  $5n^Ae^{-c_2n/L^4}+3e^{-t/2}$, with the design failure once; ($\alpha$), ($\beta$). C.5–C.8. I found no failing step.
- **Part D.** Proposition S: the prior product is at least $3^{-j}$ exactly when $p\ge2k_\circ+2j-3$; the sequence
  satisfies A1–A6 and the hypotheses of Corollary 1 of Theorem 2; $\lfloor C_1M\rfloor+1\ge2c_HM$ for all $M\ge M_0$
  gives $C_1\ge2c_H$. [T2] Lemma A.7 uses the same three lemmas for $j=1$. Proposition C: $D_k=f(k(n-1))\in[n,n+1)$,
  $Q_k=(n-1)\{1-h(k(n-1))r^2\}$, $3^{-k}\le q_k\le(2/3)^k$, both sides of (ii); $E^*r^2=1/(n-1)$ and
  $\nu=0.01+n/2\le n-1$ for $n\ge3$; (iv). All correct, including $n=3$.
- **Theorem 2 on main.** `Dept/t2/THM2.md` at main `50f6f42c` reads "SIGNED by the owner 2026-12-06 (merged to main
  at c796ce64)". The copy on this branch differs from main in that one line.

## Remark table

| Remark | Council level | Ruling | Item | Reason, in one line |
|---|---|---|---|---|
| CA-1 (measurability of $\mathfrak F_n$); CF-4 (measurable covers in C.8) | important; minor | NITPICK | N1 | No step fails: the proof bounds the outer probability, which is display (1) whenever the display is defined. Ruling below. CF-4 is the wording of the same point in C.8. |
| CA-2 (D.3 "Reading", second bullet; C.9, row A5) | minor | NITPICK | N2 | Correct, and the sentence overstates: what is proved is that A5 cannot be removed from Theorem 1, through one sequence with $p=n$ copies. A duplicated pair is not shown to break the size clause. Commentary; text only. |
| CF-6 (the paper-side sentence; "not claimed") | minor | NITPICK | N3 | Correct: by (ii′) the posterior still puts mass $1-O_P(n^{-1/2})$ on the empty model; what fails is the level $n^{-c_HM}$ with $c_HM>\tfrac12$. The sentence for the paper must say both. |
| CA-3 ("every data set" in §0 and at the end of D.3) | minor | NITPICK | N4 | Correct: (ii) holds where the posterior is defined and $r^2<1$, an event of probability one. Both passages are merge notes and leave the final file. |
| CA-4 (F.2, case $s_0>K$) | minor | NITPICK | N5 | Correct: $\mathcal E_1^c$ is not the failure event. The right implication is $n\ge2s$, $s_0>K\Rightarrow p_{\rm ret}<s_0\le p$. The proof never uses the wrong sentence. |
| CF-1 (ranges consumed in (I-4), Lemma C.3a, Step 1) | minor | NITPICK | N6 | Correct; locators. I confirmed `X.md` §0: $M_0=\max\{16,(A+1)s,\log C_5\}$. |
| CF-2 (where "$C'_\star\ge33$" comes from) | minor | NITPICK | N7 | Correct: [PD] §3.3 writes $C'_\star\ge1$; the bound 33 is in Lemma D-3.1(c2) with (R-c). |
| CF-3 (inputs below the three pins carry no hash) | minor | NITPICK | N8 | Correct; the chain is intact (hashes above). One line and two hashes. |
| CF-5 (status line of Theorem 2) | minor | NITPICK | N9 | Correct: signed on main; only this branch's copy is stale. G-1b goes. |
| CN-1 ($M_0\ge1$, $C_1>0$ in Propositions S and C) | minor | NITPICK | N10 | Correct: the propositions are meant on the domain of Theorem 1. |

Remarks ruled wrong: none. No seat disputes that a statement is true or that the proof is correct.

**Ruling on CA-1 (measurability).** Not important, for three reasons.
1. *Nothing is unproved.* C.4 bounds the outer probability of $\mathfrak F_n$ by $n^{-c_HM}$. If $\mathfrak F_n$ is
   measurable, that is display (1) as signed. If it were not, display (1) would have no meaning other than the outer
   probability. So the signed statement is proved in every case in which it is defined, and no statement text
   changes.
2. *It is the reading already in force.* The pinned [PD] bounds by inclusion in the same way, and the Lean statement
   on `lean/thm1` is written with the outer measure ("no measurability side condition is needed"). The signed
   Theorem 2 and Corollary 3 do not prove the measurability of their posterior events either. Asking for it here
   alone would set a new standard for one theorem. If HQ wants it, it is a choice for all five theorems and for the
   paper, not a fix of this round.
3. *The fact is true and is not needed.* I checked the outline of CA's argument: for fixed $n$ the data space splits
   into finitely many Borel strata (retained column set; constant response); on each stratum the posterior is a
   finite mixture with continuous weights and normal–inverse-gamma kernels; the Hellinger affinity is continuous in
   the data and the draw. So $\mathfrak F_n$ is Borel. The final file records this as a remark marked "not used".

Two wordings follow from the reading and are corrected in N1: C.7 item 2(d) needs "at most", not "is", and C.8 gets
its covers from the definition of outer probability.

## Required fixes

None for the provers. No `PACKAGE.md` is written.

## Edits for the final phase-2 file

Final file: `Theory_work/Dept/t1/THM1.md` = `phase2/round1/MERGED.md` (`dept/theory-t1` `a173de90`) with the edits
below and no other. None touches Part A or Part B. None changes a step, so none needs a council round.

- **E0 (title, header, merge notes).**
  - Title: "# Theorem 1 (consistency of the fitted density, with the model size) and Corollary 2(i): final proof
    (THM1)".
  - Replace the first paragraph (l.3–7) by:
    > **Status: Theorem 1 + Corollary 2(i), final proof; phase 2 safe stop (judge, round 1 of 4; `phase2/round1/JUDGE_RULINGS.md`, `dept/theory-t1` ‹commit›). Awaiting the Haiku ledger check and the signature of HQ and its two advisers.** This file is `phase2/round1/MERGED.md` (`dept/theory-t1` `a173de90`) with the edits of that ruling and no other. Records of the round (brief, drafts, merge, council reviews, ruling): `phase2/round1/`. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2". Signed statement and assumptions: `phase1/PROPOSAL_FINAL.md` (`dept/theory-t1` `c3642ff0`; phase 1 signed by HQ under owner delegation, 2026-12-06). Paths are relative to `Theory_work/` unless they start with `Docs/`, `Lean/`, `phase1/` or `phase2/`.
  - Remove §0 ("Where the two drafts differ, and the choice made") whole.
  - D.3: remove the line "(Prover-A's notation: …)" and the last paragraph, "*How the two drafts stated it,
    reconciled.* …". In the heading of (ii′) write "**(ii′) A simpler form.**".
  - G-1: delete the last sentence ("The two provers do not disagree … (§0).").
- **N1 (CA-1, CF-4).**
  - C.0, bullet "Probabilities", add at the end: "If the set is measurable this is its probability, so the bound
    obtained is the bound of display (1)."
  - C.7 item 2(d), replace the last sentence ("So the event inside … candidate data.") by: "So the event inside
    $P^*[\cdot]$ in (2) has the form $\{D_n^{\mathcal C}\in\mathcal B\}$, and its probability (its outer probability, if
    $\mathcal B$ is not known to be measurable) is at most that of $\mathcal B$ under the law of the candidate data: a
    measurable set that contains $\mathcal B$ has a measurable preimage that contains the event."
  - C.8, replace the parenthesis "(applied to measurable sets … C.0 and (C.5))" by "(applied to a measurable cover
    of each $\mathfrak F_n$, which has the same probability bound by the definition of outer probability)".
  - G-6, add at the end: "Remark, not used: $\mathfrak F_n$ is in fact Borel (seat CA; outline checked by the judge).
    For fixed $n$ the data space splits into finitely many Borel strata by the retained column set and by whether
    the response is constant; on each stratum the posterior is a finite mixture with continuous weights and
    normal–inverse-gamma kernels, and the Hellinger affinity is continuous in the data and the draw."
- **N2 (CA-2).**
  - D.3, "Reading, and what is not claimed", replace the second bullet by:
    > So A5 cannot simply be removed from Theorem 1: on a class that admits this sequence, in which all $p=n$ predictors are copies of one variable, the size clause fails. A5 excludes the sequence, and duplicated columns are the "known limit" recorded in the L-05 Test of the ledger. The obstruction proved is this one sequence, where the number of copies grows with $n$. It is not shown that one duplicated pair breaks the size clause: with $p=2$ and $x=(z,z)$ the size event is empty whenever $C_1M\ge2$.
  - C.9, row A5, replace "(D.3 shows the clause fails without a condition of this kind)" by "(D.3: with A5 removed
    the clause fails on a sequence with $p=n$ copies of one predictor)".
- **N3 (CF-6).**
  - D.3, "**Not claimed:**", add: "that the model size is uncontrolled at the level $n^{-1/2}$ (it is controlled
    there: by (ii′) the non-empty models together have posterior probability at most $2U_n/\sqrt n$, so the posterior
    still concentrates on the true, empty model);".
  - G-3, replace the third sentence ("If the paper uses … of D.3.") by: "If the paper uses Proposition C as the
    defence of A5, the sentence to use is (iv) together with the upper bound of (ii′) and the 'not claimed' list of
    D.3: in the example the posterior puts mass $1-O_P(n^{-1/2})$ on the true model, and what fails is the
    polynomial level $n^{-c_HM}$ with $c_HM>\tfrac12$."
  - CF-6(b), the engine's handling of duplicated columns, does not go into the proof file (see "Carry-forward").
- **N4 (CA-3).** Done by E0 (both passages are removed). Proposition C(ii) already says "with probability one".
- **N5 (CA-4).** F.2, replace the bullet "**$s_0>K$.**" by: "**$s_0>K$.** $n\ge2s$ gives $s_0\le s\le\lfloor n/2\rfloor$, so
  $s_0>K$ forces $p_{\rm ret}<s_0\le p$: a column is dropped, and the data set is in $F_n^+$ by the dropped-column
  convention of (C.5). On $\mathcal E_1$ this cannot happen. Other designs outside $\mathcal E_1$ are covered by the
  probability count of Step 5."
- **N6 (CF-1).**
  - (I-4): "There are $C_X>0$, $M_0^{(k)}\ge16$ and $n_0^{(k)}$" becomes "There are $C_X>0$,
    $M_0^{(k)}\ge\max\{16,(A+1)k\}$ and $n_0^{(k)}$ (the $\max(n_0,n_T)$ of [D12] D.4)".
  - Lemma C.3a, statement, after "$t=M\log n/C_\star^2$" add: "(so $M_{0\star}\log n\le t\le\sqrt n$ and
    $n\ge n_{0\star}$; C.4 Steps 0 and 2, which do not use this lemma)".
  - C.4 Step 1, after "take $B=[0,\epsilon_n]$" add: "($\epsilon_n^2=M\log n/n\le n^{-1/2}<1$ by Step 0, so
    $B\subseteq[0,1]$)".
- **N7 (CF-2).**
  - C.2, replace the parenthesis "(The choice $C'_\star=33$ … $C'_\star\ge33$.)" by: "(This choice is admissible: [PD]
    Lemma D-3.1(c2), with (R-c) of [PD] §2.2, asks $C_\star\ge C^{(k)}$ and $C'_\star\ge33$. This file takes the smallest
    choice, $C_\star=\max_kC^{(k)}$ and $C'_\star=33$.)"
  - F.3, last bullet: "are those of [PD] §3.3" becomes "are those of [PD] §3.3 at this choice of the master
    constants".
- **N8 (CF-3).**
  - Header, after the sentence that names [DES], [SCA], [T2], [LS], add: "The lemmas below [D12] are pinned in the
    consumes table of [PD] §1: `Wave3/W3-DIST/lemmas/X.md` (`15d23ee7a05e96a1`), `Wave3/W3-DIST/work/B_transfer/T.md`
    (`193cdc8145e724e8`), `Wave3/W3-DIST/work/B_transfer/H.md` (`1ca0d39c24eebd49`). Also cited:
    `Dept/a6_snr/BRIDGE.md` (`86563dc1ff3c15e0`) and `Dept/wave2/shared/L-SCORE.md` (`a24fa9fec91f7b1d`)."
  - E, row (I-3): "(v)(W)" becomes "(v)(DG), (v)(W)".
- **N9 (CF-5).**
  - D.2, "Inputs", replace the bullet "*Both are signed.* …" by: "*Both are signed.* Theorem 2 and Corollary 1, with
    the final proof `Dept/t2/THM2.md`, were signed by the owner on 2026-12-06 and merged to main (`c796ce64`); the
    status line of the file on main reads SIGNED (`50f6f42c`). The copy on this branch differs from main in that
    line only."
  - G: delete G-1b.
- **N10 (CN-1).** Proposition S: "Let $c_H>0$, $M_0$ and $C_1>0$" becomes "Let $c_H>0$, $M_0\ge1$ and $C_1>0$".
  Proposition C(iv): "whatever the constants $c_H>0$, $M_0$, $C_1$" becomes "whatever the constants $c_H>0$,
  $M_0\ge1$, $C_1>0$".

## Carry-forward for the paper (Proposition C; CF-6, CA-2)

Fixed in the file by N2 and N3. For Writing, the sentence that the proof supports:

> A5 cannot be dropped. If all $p=n$ predictors are copies of one standard normal variable and there is no signal, A1–A4 and A6 hold, yet every fixed model size $k\ge1$ keeps posterior probability of exact order $n^{-1/2}$, so the size bound fails at every level with $c_HM>\tfrac12$. In that example the posterior still puts mass $1-O_P(n^{-1/2})$ on the true, empty model.

Not to be written: that a duplicated pair breaks the bound; that A5 is needed in its exact form; anything about the
density clause or about nearly collinear designs. Proposition C replaces the appeal to Prop. NEC for the size
clause only ([LS] l.149–150 is still for Writing and HQ).

CF-6(b) says that the engine reports exactly duplicated columns and does not remove them
(`Scripts/SMC_BVS/core/v3_preprocess.R` l.70–93; `v3_fit.R` l.119). I did not read the code. It is a statement about
the engine, so it belongs to Writing after a check, not to this proof.

## Ledger rulings

**None.** No row text, Test, Evidence, status or "Theorems using it" cell changes. No NEW row, no CHANGES, no
REVISIT. The proof uses rows L-01 … L-06, L-09, L-10 as signed and no other row as an assumption.

Outside the ledger, for the manager at the final signature (phase-1 O-4, O-8): [LS] (Thm D, Cor M1(i) and its plain
English) and the paper file are edited; Corollary 3 is marked REVISIT for citation and pins only. This file edits no
pinned file, so Corollary 3's pins hold until then.

## Pause check

**No pause.** Round 1 of 4. No prover and no seat disputes that a statement is true or that the proof is correct.
There is no empirical route.

## Phase-2 safe stop

| Condition (protocol, "Safe stop", phase 2) | Verdict |
|---|---|
| The judge rules every approved issue resolved | **Holds.** No issue was approved. |
| Every step is complete | **Holds.** I checked every step of Part C and Part D; the three seats report the same. |
| Every lemma is proved, an input from another theorem, or a verified citation | **Holds.** Part C: proved in the file, or an exact location in a pinned or checked file (E; hashes in the header after N8). Part D: [T2] Lemmas A.2, A.4, A.5 and the conclusion of Corollary 1 of Theorem 2, signed. New citations: none. |
| The statement is unchanged from phase 1 | **Holds.** Part A equals the signed §1.1–§1.5 character for character; Part B equals the ledger rows. |
| The Haiku ledger check is clean | Open; it comes after `THM1.md` is assembled. |
| Signature | Open. |

The phase-1 owed list is covered: the proof in its own file with the pinned files untouched; the changed lines
written out (C.2, C.3a, C.4 Steps 1, 3, 5); the retained and population $s_0$ (Lemma C.3); note 5 (Lemma C.6); note 8
(C.8); the dependence of $C_1$ (Lemma C.2); §3.5 and §3.6 proved (Propositions S and C).

### What the Haiku ledger check must cover

File: `Theory_work/Dept/t1/THM1.md`. Ledger: `Theory_work/LEDGER.md` on main. Rule for every comparison: read `\|` in
a ledger cell as `|`.
1. Part A against §1.1–§1.5 of `phase1/PROPOSAL_FINAL.md`, character for character.
2. Part B: the eight statements against the "Exact statement" cells of L-01, L-02, L-03, L-04, L-05, L-06, L-09,
   L-10, word for word; each row "passed", with no REVISIT.
3. Assumptions: every assumption named in §1.2 and §1.3 of Part A has a row in Part B and a row in C.9, and Part B
   and C.9 have no other row. **No other ledger row is used as an assumption**: none is tagged in Part B or listed
   in C.9. A mention of another row as a reference is not a use; report it as a FLAG, not a FAIL.
4. Users cells: "Thm D (density)" in L-01 … L-06; "Cor M1 (many candidates)" in L-01 … L-06, L-09, L-10.
5. `THM1.md` against `phase2/round1/MERGED.md`: every hunk maps to one of the edits E0, N1 … N10; no hunk inside
   Part A or Part B.
6. Hashes: the ten hashes named in the header equal the LF-normalised sha256 (first 16 hex) of the files.
7. Part I, L-Δ1 … L-Δ6, against §4 of `phase1/PROPOSAL_FINAL.md`, word for word.

### Points for the signers (HQ and the two advisers)

1. **The statement is the signed one, unchanged, and the proof is complete.** It is the pinned proof with the size
   clause kept through the one step that dropped it. Constants: $C_1=33/C_\star^2=132\,c_H$, free of $L$.
2. **Measurability (CA-1).** The proof bounds an outer probability, as the pinned proof and the Lean statement do;
   this is the signed display whenever the display is defined. The event is in fact Borel (remark in G-6, not
   used). Proving measurability in the text is a choice for all five theorems, not owed here.
3. **Part D is proved and is not signed.** Proposition S: any constants valid on the whole class have $C_1\ge2c_H$;
   it uses the signed Corollary 1 of Theorem 2. Proposition C: the defence of A5, with its scope as in
   "Carry-forward".
4. **Sharpness is open.** The ratio $C_1/c_H$ is between 2 and 132.
5. **After the signature:** [LS] and the paper file are edited; Corollary 3 goes REVISIT (citation and pins only);
   the Lean delta (Part I) goes to the Lean Department.
6. **Still unread:** the $p=10^6$ design specification (G-7); it concerns the paper's sentence on the designs.
