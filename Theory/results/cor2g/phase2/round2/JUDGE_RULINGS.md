IMPORTANT: 0  NITPICK: 1

# Corollary 2G (B1), phase 2, round 2: judge rulings

Judge, 2026-12-06. Read: `phase2/round2/MERGED.md` (dept/theory-b1 `578d129f`), `BRIEF_COUNCIL.md`, `PACKAGE.md`, `REVIEW_CF.md`, `REVIEW_CA.md`, `REVIEW_CN.md`, my `round1/JUDGE_RULINGS.md`, the ledger on main `fb594821`, `Dept/wave2/shared/L-SIZE.md` §3, and the Corollary 3 and Theorem 5 precedents for the final file and the users cells (`Dept/cor3/phase2/round2/JUDGE_RULINGS.md`, ledger change log). Not read: `DRAFT_*.md`.

**Verdict: phase 2 is at safe stop, with the final-file edits E-1 … E-9 below. No round 3. Owed: the Haiku ledger check on the final file, then the signature.**

## 1. What I checked myself

- **Frozen text.** §A equals §3 of `phase1/PROPOSAL_FINAL.md` line for line (79 lines). The 16 statement cells of §B and Notes 3, 5 and 6 equal the ledger on main `fb594821`. The (FG) block of §5 equals `PROPOSAL_FINAL.md` §2.3 (923 characters after white-space normalisation). All by script.
- **J7-4, Lemma 6.1.** I read L-SIZE-S at its source. Its hypotheses are met as stated: a fixed design with centred columns of squared norm $n-1$ and $p\ge2$ (on the design event), Gaussian noise (the reference), $\lVert\mu\rVert^2\le nM_E$, and the reference $T=S_0$, $\vartheta=\theta^*_{S_0}$ with $B_T(\vartheta)\le M_E+M_C$. I recomputed (S-hyp): the right side is at most $\{s(A+2)+5.5+3M'\}\log n\le\{s(A+2)+9\}M'\log n$, and $m\ge C_{\rm sz}M'\log n-1$ covers it. The probability is $5n^{-M'-1}+4e^{-c_Bn}+5n^Ae^{-c_2n/L^4}\le n^{-M'}$ for large $n$.
- **J7-2.** Lemma 4.2 now uses one scaling ($\theta_j/\hat s_j$ and $v$), names the statistics, covers $2\le p_{\rm ret}<p$ and says the $\Psi_i$ are common to the two experiments.
- **J7-3.** §2.2 has $c_w\log n\ge s$ in (a), and (a)–(c) hold at every $n\ge n_{\rm I}$ without reference to (2.1).
- **J7-5.** I re-derived (U2), parts (i)–(iii), including the sign case in the first step of the display and (3.1).
- **CA2-1.** Confirmed (section 3).

## 2. Round-1 items

| Item | Ruling | Basis |
|---|---|---|
| J7-1 | **CLOSED** | Three seats FIXED; script match of the (FG) block. |
| J7-2 | **CLOSED** | Three seats FIXED; read by me. |
| J7-3 | **CLOSED** | Three seats FIXED; read by me. |
| J7-4 | **CLOSED, with edit E-4** | CF and CN FIXED; CA NOT FIXED on one quantifier (CA2-1). Lemma 6.1, Proposition 6.3, the head sentence and the full-cap case are fixed and correct. |
| J7-5 | **CLOSED** | Three seats FIXED; (U2) re-derived by me. |
| N7-1 … N7-11, reading note | **CLOSED** | Three seats FIXED on each. |

Closed: 16 of 16 (J7-4 on condition of E-4). Open: 0.

**No pause condition holds.** Round 2 of 4. No seat disputes the statement. No experiment exists.

## 3. CA2-1 (Lemma 6.2, the range of $\eta$)

**Ruling: valid; NITPICK. Applied in the final file (E-4). No round 3 fix-check.**

- *The remark is right.* Lemma 6.2 says "for every fixed $\eta<\gamma$". For $\eta=0$ the constant $C_{\rm sz}/\eta$ and the level $M'/\eta$ are not defined. For $\eta<0$ the cutoff is negative and the claim is false.
- *Why it is a nitpick.* It is a slip in the range of a quantifier, not a failing step. The proof is correct for $0<\eta<\gamma$, which is the only range any use needs: Remark 2 needs one constant, and $\eta=\gamma/2$ gives it. The fix is one restriction and one sentence, with no choice left to the provers, so a diff verifies it.
- *The signed statement is not affected.* Part II(i) of §A also says "for every fixed $\eta<\gamma$", and there it is true without restriction: for $\eta\le0$, $c_H=\eta\,c_H^{\rm ref}\le0$ and the bound $n^{-c_HM}$ is at least 1. The proof of Proposition 4.3(i) is valid for every $\eta<\gamma$ as written. No statement change.
- *Same slip in the signed proposal, §2.5* ("for any $\eta<\gamma$"). §2.5 is not part of the statement. It is recorded in §10 item 1 (E-6).

## 4. Ledger rulings

**None now.** No "Exact statement", Test, Evidence, Status or note changes. No theorem is marked REVISIT.

**At the signature: the users cells.** I revise the form given in `phase1/LEDGER_RULING_L07.md`. That ruling said the label would become "✓". The ledger has since fixed the form at the Theorem 5 and Corollary 3 signatures: the label is deleted and the name stands alone. In that column "✓" is the mark of the locked table for the wave-2 theorems, not a mark of "proved". Corollary 2G follows the same form.

**Rule:** in the "Theorems using it" cell of the 13 rows L-03, L-04, L-05, L-06, L-07, L-10, L-28, L-29, L-30, L-31, L-32, L-33, L-43, delete " (B1, proposed)". Qualifiers are kept. Exact entries after the signature:

**L-03, L-04, L-05, L-06** (last entry of the cell):

> Corollary 2G: cand.

**L-07** (last entry of the cell):

> Corollary 2G: cand., (a) and (b) in Part II, (b) in Part I, and (a) in Part I when $\varkappa=1$ (L-31 when $\varkappa>1$)

**L-10** (middle entry of the cell):

> Corollary 2G

**L-28:**

> Corollary 2G

**L-29, L-30:**

> Corollary 2G Part I

**L-31:**

> Corollary 2G Part I(ii)

**L-32, L-33, L-43:**

> Corollary 2G Part II

L-01, L-02 and L-09 do not name Corollary 2G and do not gain it: they hold for the reference experiment by construction and are not assumed (§B, "Who uses what").

**Suggested change-log line (at the signature):**

> 2026-12-‹dd›: Corollary 2G SIGNED (HQ under owner delegation; final proof dept/theory-b1 ‹commit›, merged to main ‹commit›). Per the B1 judge, phase 2 R2 ruling §4 (dept/theory-b1 ‹commit›): "Corollary 2G … (B1, proposed)" → "Corollary 2G …" in the "Theorems using it" cell of rows L-03 … L-07, L-10, L-28 … L-33, L-43, qualifiers kept (bookkeeping; no row change, no REVISIT).

## 5. Safe-stop check (protocol, "Safe stop", phase 2)

| Condition | Verdict |
|---|---|
| The judge rules every approved issue resolved | **Holds**, with E-4 applied (section 2). |
| Every step is complete; every lemma is proved, an input from another theorem, or a verified citation | **Holds** (classes below). |
| The statement is unchanged from phase 1 | **Holds** (§A verified by script; the ledger cells and notes verified against main `fb594821`). |
| The Haiku ledger check is clean | **Owed** (section 7), on the final file. |
| Signature | **Owed**: HQ with its two advisers, under the owner's delegation. |

**The proof is complete and correct, and ready to become the final theorem file.**

*Lemma classes, stated plainly.* The proof consumes:
- lemmas proved in the file (§§0–7), under the rule of §0: an item of another file is used only as stated, and a step from inside another proof is written out;
- checked lemmas of the repository, as stated: [P1] `thm:T01i`, `lem:slab`, `lem:spec`, `lem:prior`; [P3] `lem:red`(a), `lem:smoother`, `cor:diff`, `lem:det`, `lem:signal`, `lem:chi`(a); L-SCALE items 1–4, 6 (item 5 for the reference); L-DES (P$^+$), (i), (iii), (iv)′, (v); L-POST 1, 2, 4; L-HELL@1.0 (H-pop); L-SIZE-S@1.0 (Remark 2 only); [X] §0 (F1);
- conclusions of other theorems, on the Gaussian reference experiment only: Thm D and Thm S of [LS];
- one verified citation: Odlyzko (1988), round-1 item 14, used only in (L2), the sign-design failure named in "Limits of Part II".

Two passages are labelled cross-checks and carry no weight: Prover-A's variant for (S5) in §3.4, and Prover-A's second derivation of Lemma 6.1 in §6. They stay in the file as labelled.

## 6. The final file

`Theory_work/Dept/b1/COR2G.md` is `phase2/round2/MERGED.md` with these edits and no other. All are text-only except E-4, which restricts one quantifier of an auxiliary lemma. No statement, row text or proof step of Parts I and II is touched.

**E-1. Title.** Replace line 1 by:

> # Corollary 2G — Corollary 2 without Gaussian residuals (protocol run, final proof)

**E-2. Header.** Replace the paragraphs from "**Signed statement:**" to "… (both drafts)." (lines 3–12) by:

> **Status: final proof; awaiting signature.** Phase 2 safe stop (judge, round 2 of 4; `phase2/round2/JUDGE_RULINGS.md`, `dept/theory-b1` ‹commit›). The statement and the assumptions are as signed in `phase1/PROPOSAL_FINAL.md` §3 (HQ under owner delegation, 2026-12-06; Option A, $\varkappa$ fixed). The statement is reproduced word for word in §A and is not changed anywhere in this file. Ledger: `Theory_work/LEDGER.md`; the statement cells and Notes 3, 5 and 6 of §B match main ‹commit of the Haiku ledger check› (`phase2/LEDGER_CHECK.md`). Records: `phase1/` (statement, assumptions, credibility), `phase2/round1/` and `phase2/round2/` (drafts, merged proofs, council reviews, rulings). This file is `phase2/round2/MERGED.md` with the edits E-1 … E-9 of `phase2/round2/JUDGE_RULINGS.md` and no other. No experiment was run. One literature record is a step of a proof (§11). Reading of record (a ruled reading, not a change): "about 240" (note under §A; §10 item 4). Protocol: `Docs/HQ/THEORY_PROTOCOL.md`.

After the signature the first sentence reads "**Status: final proof; SIGNED ‹date› by HQ under owner delegation (advisers …).**".

**E-3. Delete** the sections "Merge notes" and "Round-2 changes" (headings, text and tables; lines 14–53). **Keep** "What the reader gets" and the two visible points; their lead becomes "**Two points kept visible.**".

**E-4. Lemma 6.2 (CA2-1).**
- Statement: replace "Then for every fixed $\eta<\gamma$," by "Then for every fixed $\eta$ with $0<\eta<\gamma$,".
- Proof: after "Let $M'':=M'/\eta$." insert "Since $0<\eta<\gamma\le1$, $M''\ge M'\ge1$ and $C_{\rm sz}/\eta\ge C_{\rm sz}\ge1$; so Lemma 6.1 applies at the level $M''$, and (SZ; $C_{\rm sz}/\eta$) is well formed."

**E-5. §8, first sentence.** Replace "“Proved here” means the proof is written in this file and has not been checked by another seat." by "“Proved here” means the proof is written in this file. The file was reviewed in full by the three council seats in round 1 and fix-checked by them in round 2. It has not had a formal line check."

**E-6. §9 and §10, process wording.**
- §9: "**Boundary cases (union of the two drafts).**" becomes "**Boundary cases.**".
- §10, lead: "**No change to the statement or to an assumption is requested** (both drafts). Points for the checkers and the manager:" becomes "**No change to the statement or to an assumption was made.** Points of record:".
- §10 item 1, last bullet: replace "is kept in Remark 2 as a cross-check; if the judge prefers it as the proof, its use of the events of [X] §2 and §4 has to be accepted as an input or written out." by "is kept in Remark 2 as a cross-check and is not relied on. Lemma 6.2 is stated for $0<\eta<\gamma$; the signed §2.5 (not part of the statement) writes “for any $\eta<\gamma$”. In Part II(i) of the statement “every fixed $\eta<\gamma$” needs no restriction: for $\eta\le0$ the bound $n^{-c_HM}$ is at least 1."
- §10 item 2: "The checker may prefer one; they are independent derivations of (S5)." becomes "They are independent derivations of (S5); the proof uses the first."

**E-7. §11, "Inputs from other theorem files".** Replace "`lem:chi`(a) (as a real-number inequality and for exact $\chi^2$ variables in §7), `lem:ongood`(c),(d), `lem:SvsSp`; [T03R] (C6)(a), (C8) (structure);" by "`lem:chi`(a) (as a real-number inequality and for exact $\chi^2$ variables in §7); [P3] `lem:ongood`(c),(d), `lem:SvsSp` and [T03R] (C6)(a), (C8) (followed, not used as inputs; written out in §0.4 (D11), §3.3 and §3.4);". This makes §11 agree with §8 and with the rule of §0.

**E-8. §5.7, the $t_3$ paragraph (CF's note).** Replace "and $n\pi_n\le1$," by "and $n\pi_n\le\frac12$ (Markov: $\pi_n\le EU^2/(2n)$),".

**E-9. §B, first sentence.** Replace the pinned commit "`160f8cd8`" by the commit of the Haiku ledger check. The cells are identical at `160f8cd8` and `fb594821`.

The manager verifies by `git diff --no-index phase2/round2/MERGED.md COR2G.md` that only E-1 … E-9 appear. Anything else comes back to me.

## 7. What the Haiku ledger check must cover

Run it on `COR2G.md` against `Theory_work/LEDGER.md` at the current main commit, and name that commit in the report.

1. **Rows, word for word.** For each of L-01 … L-07, L-09, L-10, L-28 … L-33, L-43 (16 rows): the statement in §B equals the ledger's "Exact statement" (table escapes of the bars removed), and the status shown in §B equals the ledger's status.
2. **Notes.** Notes 3, 5 and 6 in §B equal the ledger's notes word for word.
3. **Tags.** Every tag L-xx in the file is one of the 16 rows. L-08 is not cited. No removed row is cited. Aliases: A1 … A7′ = L-01 … L-07; A9′ = L-09; A10 = L-10; A9″ = L-28; (R1) = L-29; (R2) = L-30; A7′$^\varkappa$(a) = L-31; (FG-0) = L-32; (FJ) = L-33; (FG-H) = L-43. (FG), (K), (SZ) are internal and have no row.
4. **Users.** Each of L-03 … L-07, L-10, L-28 … L-33, L-43 names Corollary 2G in "Theorems using it", with the qualifier of section 4 above, which matches "Who uses what" in §B. L-01, L-02 and L-09 do not name it. Before the signature the name carries "(B1, proposed)"; after it, it does not. Either is a pass at its time.
5. **§A.** From "**Setting.**" to the end of the plain-English paragraph of Part II, equal to `phase1/PROPOSAL_FINAL.md` §3, word for word.
6. **(FG).** The block between the two rules in §5 equals `phase1/PROPOSAL_FINAL.md` §2.3, from "**(FG) Gaussian-innovation candidates" to "the **projection residual** $U$.", word for word.
7. **Pointers.** Per Note 6, "the theorem file" in the Tests of L-10, L-29, L-32, L-33, L-43 and in Note 3 is `phase1/PROPOSAL_FINAL.md`; the sections §2.2, §2.3, §4.2 and §4.3 exist there.

A mismatch in markup only (escapes, line breaks) is reported as markup and is not a failure.

## 8. For the signature

- **What is signed.** Corollary 2G as stated in §A: Part I for the size-capped posterior under (R1)–(R2); Part II for the method's posterior under (FG-0), (FG-H) or (FJ).
- **What it does not cover.** The method's own posterior under a general sub-Gaussian residual on a general design. The missing step is a bound on the model size without the Gaussian identity. No proof and no counterexample exists (§10 item 6).
- **(R2) is the weakest row (L-30).** The bound $\varkappa<1+1/(2A)$ is shown necessary only for exact selection and only for strict excess (§7). The boundary and part (i) are open.
- **Theorem 5.** Its bridge takes the method's posterior as input. It chains to Part II, and to Part I only in the full-cap case ($p\le c_w\log n$).
- **W-1 (optional, from round 1).** "Against about $240$" could read "against about $240$ at the window $j_0=26$ (about $194$ at $\varkappa=1$)". It is a change of statement text, so it goes through phase 1 if the signer wants it. It is not a condition of sign-off, and the reading note under §A already settles the meaning.
- **Depth of checking.** Three seats reviewed the whole proof in round 1 and fix-checked round 2. No seat ran a formal line check, and the file says so (E-5).
