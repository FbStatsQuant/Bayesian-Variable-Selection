Overall: all six required fixes, the D⁺ ruling and the ledger rulings are applied as ruled, both proposed L-08(b) wording corrections are correct, and I found no new issue that breaks a statement.

# Corollary 3, phase 1, round 2: fix-check, seat CF (Council-Fable)

2026-12-06. Read: `round2/MERGED.md` (whole file), `round1/JUDGE_RULINGS.md`, `round2/CITE_VERIFY.md`, the erratum in
`round1/CITE_VERIFY.md`, the ledger on main `96f38694`, `Dept/cor3/STATE.md`, and the two simulation sources named in
§2.3. Not read: the round-2 drafts, other reviews.

**How the verbatim claims were checked.** By script, character for character, against the ledger on main `96f38694`
and against `round1/JUDGE_RULINGS.md`: the ten row texts of §2.2 (L-01 to L-10), the L-08 Test (parts (a) and (b)
joined), the L-09 Test, Note 4, and the eight lines of Lemma D⁺. All match. The three pins of Lemma D⁺ were recomputed
(LF-normalised sha256, first 16 hex): `wave2/D/PROOF.md` at `97b9b890` = `917441014785cc60`; `wave2/M/PROOF.md` at
`97b9b890` = `92a063a7dd52b1b4`; `DIST12.md` = `111c31af7990b881`. All match, and the two proof files on this branch
still have those hashes.

## Fix table

| Item | Verdict | Reason (location) |
|---|---|---|
| **J1-1** (Lemma D⁺ named and pinned) | FIXED | §3.4 step 2 carries the judge's text verbatim, with the record. Theorem A(ii) is no longer a source (O-1: "under the old A6 and is not used"). §3.6 has "not the conclusion: Lemma D⁺, from its proof" and a row for Lemma D⁺. §1.3 and §1.7 say "Lemma D⁺". The REVISIT line is in the header, verbatim. The four lines for phase 2 are listed in §3.4. No leftover "Input D⁺" outside the change table. |
| **J1-2** (L-09: test, scope, statement) | FIXED | §2.3 holds the three ruled Test texts verbatim, each with its status, and nothing else in those paragraphs. The scope sentence is in §0 after the headline and is the first sentence on Part II in §1.4, both verbatim. §5: item 4 is "known limits only" for L-09 and kept for L-08; items 2 and 5 "unreachable, not used as a test"; item 8 "not used". |
| **J1-3** (L-08(b)) | FIXED | The (A2) quote is recorded (`round2/CITE_VERIFY.md`, V-A2, VERIFIED, p. 4), with (A5)(b) in the same record. The necessity sentence is gone from §2.3; §1.5 note 4 stays as ruled. The tag is CHANGES L-08 (wording only); §2.2 carries the new row text from main, without the parenthesis; the remark under §2.2 is deleted. The row's pass is now the judge's to rule. |
| **J1-4** (A10 with left-out predictors) | FIXED | New paragraph in §2.3 with Note 4 verbatim and the three cases. I rechecked the derivations: the two-neighbour coefficients for $\rho^{|j-k|}$ and the orthogonality argument, the block case, and $\gamma_j=\beta^*_k\rho/\{1+(|\mathcal C|-1)\rho\}$ are correct. I opened both simulation sources: `generate.R` on `exp/P1M` builds $\Sigma_{jk}=\rho^{|j-k|}$ by the AR(1) recursion for both suites, and `02_simulations.tex` at `0fd2cb7c`, l.18 and l.28, says the same. The two stated limits of that sentence are right. The pointer wording for passed rows is as ruled. |
| **J1-5** (statement-side hypotheses) | FIXED | §0: the headline opens with the ruled clause, verbatim. §1.5 note 9 is the ruled sentence, verbatim. |
| **J1-6** (Part I from conclusions only) | FIXED | §3.2: Lemma ID with the conclusion of Thm M(i) is the proof; the other route is marked "cross-check only; it uses the inside of [PM] §6". §3.3 steps 0–2 derive the spread from [SC] (1)(c), (2)(c), the strong law and A8(a); I rechecked $E[v\mid S,D]\le2s_y^2$ for $n\ge3$ and the trace bound. No citation of [PM] §6 Step 3, (6.3) or Lemma F2 remains. §3.6 lists Thm M(i), (ii) as conclusions and [PM] Lemma M0 only. |
| **D⁺ ruling** (option (a), conditions 1–5) | FIXED | Record: as pinned, hashes confirmed. Phase 2: derivation lines listed. Owner: the four one-line items are in §0. Theorem 1: `STATE.md` logs that its brief must ask for the size clause. Tracking: the trigger files are named in the header of the proposal; `STATE.md` names the Theorem 1 dependency but not the pinned files themselves. That is the manager's entry, not a prover fix. |
| **Ledger rulings** (main `96f38694`) | FIXED | L-08 row text changed as ruled; status "(a) passed; (b) accepted, pending Corollary 3 J1-3; Thm M REVISIT (wording only)". L-08 and L-09 Tests equal the judge's exact texts. L-09 passed. L-10 unchanged, Note 4 added with the commit, Evidence extended. Corollary 3 is in the users of L-01 to L-10. The change-log line is present. |
| Nitpicks marked "Apply" | FIXED | §2.1: A9′ in (II-a) is "none; through Lemma D⁺ only". §2.1 and §3.5: $\mathcal E^+_{\rm des}(q_n(1))$. §3.5: $\sigma^2_{\mathcal C}$ throughout; $n\ge4/\varphi^2$ stated, with the all-$n$ bound. |

FIXED: 9 of 9 rows (J1-1 to J1-6, the D⁺ ruling, the ledger rulings, the "Apply" nitpicks). NOT FIXED: 0.

## The "For the judge" item (§2.3, two replacement sentences for the L-08(b) Test)

1. **Centred-covariate bound: correct.** (A2) is stated for covariates with mean zero, so for our law it bounds
   $x_j-Ex_j$; then $E\{(x_j-Ex_j)^2\varepsilon^2_{\mathcal C}\}\le C_2^2\sigma^2_{\mathcal C}$, and $|x_j|\le C_2+|Ex_j|$ gives
   $E(x_j^2\varepsilon^2_{\mathcal C})\le(C_2+|Ex_j|)^2\sigma^2_{\mathcal C}<\infty$, which is A8(b) as written.
2. **(A6) correction: correct.** It agrees with the verifier's erratum: (A6) is a lower bound, and the quoted remark
   after it gives finiteness from (A3) and (A7); the sentence is the "same object" leg, so the route is untouched.

## Remarks

None. No NOT FIXED item, and no new issue that breaks a statement.
