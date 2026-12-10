# HANDOFF_STEPMAP: Pod 4 (Theorem 4), A6 old → new step map and line refresh

Mechanical part of the Lean hand-off memo. Branch `theory/p1b-thm4`. Date 2026-12-09. File: `Manuscript/jrssb_draft/appendix/A6_thm4.tex` (called A6).

| Version | Commit | Lines | What |
|---|---|---:|---|
| **OLD** | `757c3eab` | 1003 | base; the line numbers of `plan/THEORY_HANDOFF_be52dff4.md` §1 refer to it |
| **A** | `545ac9ba` | 927 | commit A (zero-Lean: Z1–Z6 and the Hoeffding citation) |
| **NEW** | `0710e3b5` | 863 | A + commit A-F1 (Gaussian block by Lévy's continuity theorem) |

How the numbers were obtained: every line number is read from the three blobs (`git show <sha>:Manuscript/jrssb_draft/appendix/A6_thm4.tex`, the CR of the CRLF line ends ignored). An item is located by a regular expression on its head text and its position is taken from the same match in each blob (nothing is estimated). "Status" counts the non-blank OLD lines of the item that survive as an identical line (whitespace-normalised) in NEW: `unchanged` = all of them, `reworded (k/n lines identical)` otherwise. A reflowed paragraph therefore counts as reworded even when the words are the same; the "Change" column says what actually changed, from the writers' notes `tex/U*_NOTES.md` and the reviews `review/R_A_FABLE.md`, `review/R_AF1_FABLE.md`, checked against the diff. The reviews name the same two commits by their pre-rewrite SHAs (`c0bbc954`, `170871455`); the line counts and the line numbers I spot-checked agree.

## 0. Read this first

- **Baseline holds.** All 45 `\label`s of OLD are on exactly the lines THEORY_HANDOFF §1.1 gives. All 45 are present in A and NEW, in the same order (§1.1).
- **Nothing a Lean statement encodes was reworded.** Lemma and definition statements are byte-identical, and so are the 13 labelled displays, (M1)–(M3), (M2)(i)(ii), (C1), (C2), (C4), (P1)–(P3), Lemma 4 (a)–(c), Lemma 6 (a)–(d), Lemma 10 (H)(B), and the worst-case class and Claim 2. The Lean-cited heads are verbatim (Part 5 (a)–(d), Steps 1–5, "The event of Part 4", "Spaces", "Parts 1--4", "Part 5"), although in some of them the text after the head is reworded; the consequences' formulas N ≤ (M−a)/{2(1−a)} and N ≥ 4(T+1)Mℓ/s² are verbatim. The only lemma whose statement changed is `A6:lemG` (A-F1; §3). `A6:lemGauss` has a byte-identical statement.
- **Line shifts.** A removes 76 lines, A-F1 another 64. The shift OLD → NEW is −13 for l.40–134, −14 for l.146–176, −17 for l.186–222, −29 at l.370, −43 at l.546, −59 at l.702, −128 at l.860 and −140 from l.968 to the end (Appendix A has the full offset table; §1.4 the ranges).
- **Content changes the Lean side may care about** (all proof prose; none touches a statement):
  1. **PD-T4-1 is fixed in the paper.** The case test of ε_* (OLD 632–635) is now NEW 579–582: "If ε_B ≤ 1 and ε_B ≤ ε_H, then ε_* = ε_B … Otherwise ε_* = ε_H", the test of Lean `epsilonStar`. The false sentence "ε_B ≤ 1 by the definition of ε_*" is gone.
  2. **PD-T4-2 is fixed in the paper.** OLD 135 → NEW 122–123: "The compulsory scoring of the start draws and the independence proposals (S5) is a deterministic function of the results".
  3. **PD-T4-3 is done in the paper (A-F1).** `A6:lemG` keeps (G1) and the first identity of (G3) (the ones Lean uses); (G2), (G4), the trace and Lipschitz clauses of (G3) and Steps A–E are gone (§3). `A6:lemGauss` is proved by Durrett Thm 3.10.5.
  4. **Deleted sentences that Lean text cites:** OLD 393 "No rate of mixing is used" (CP1_thm4.md:155); OLD 23–36 (the m(S), ϖ(S), w(k) and prior formulas, CP1 S-2) replaced by a pointer paragraph NEW 17–25 (§4).
  5. **Hoeffding** (`A6:lemHoeff`): the proof is now an exact citation (eq. (4.16), p. 22; the cases λ=0, l=u trivial; −Y for λ<0). Lean already wraps Mathlib's `hasSubgaussianMGF_of_mem_Icc`.
  6. **Z1** replaced the recalled objects (OLD 22–38) by a pointer to the §2 displays `eq:HS`, `eq:score`, `eq:posterior`, `eq:summaries`, `eq:start`, `eq:Mn`, `eq:recursion`; the proof still uses exactly that notation.
- **No other manuscript file changed** between OLD and NEW (`git diff --stat 757c3eab 0710e3b5` shows only A6 under `Manuscript/`). So every THEORY_HANDOFF row that cites only `02:`, `03:` or `04:` lines (`thm:smc`, `sec:res-t4`, `sec:set-smc`, `sec:model-output`, `eq:posterior`, `eq:summaries`, `eq:start`, `eq:Mn`, `eq:zhat`, `eq:pipmpm`, `sec:asm-smc`, `tab:smc-rows` and its rows, Condition D, I1–I5, S1–S6, moves (i)–(iv), the HPM tie rule, the theorem items and paragraphs, the symbols defined in 02/04) is unchanged and not repeated here.
- **Held.** Commit B (R1–R4: Lemma 9(b) for every horizon, one simultaneous event `A6:e-tail`, kernel-first random calibration, drop of the unused `A6:lemGauss` hypotheses and OLD 757–758) is not in NEW and will move lines again. Re-run this map at the Lean freeze.
- **Limits.** I did not run the LaTeX build or `tools/lockcheck.sh` (the reviews report both clean: A "62/62 lock spans, 45 labels, 16 environments, 13 displays", A-F1 PASS). Statuses are line-identity based (see above). R_A's fixes F1–F3 and nits N1–N6 are all in A (`545ac9ba`); R_AF1's nits N1 and N2 are not applied in NEW (§5).

## 1. Line-number refresh

### 1.1 Labels (THEORY_HANDOFF §1.1, A6 rows)

"OLD" is the number the handoff gives (verified). The status of a lemma row is split into statement and proof; of a subsection row, into heading and body. The "Commit" column says which commit changed the row (`-` = none).

| Label | OLD (= handoff) | A | NEW | Status | Commit |
|---|---|---|---|---|---|
| `app:thm4` | 7 | 6 | 6 | heading unchanged; body reworded (0/8 lines identical) — heading line identical; the intro paragraph below it is rewritten (A: `\todo` removed, Hoeffding cited; A-F1: Durrett Thm 3.10.5), NEW 8–12 | A+A-F1 |
| `A6:setting` | 20 | 15 | 15 | heading unchanged; body reworded (87/117 lines identical) — Z1: l.22–38 (recalled objects, m(S) display, prior, start law) replaced by one pointer paragraph NEW 17–25; (M1)–(M3), Lemma 0, Def. island byte-identical (U1) | A |
| `A6:lem0` | 40 | 27 | 27 | statement unchanged — statement byte-identical | - |
| `A6:def-island` | 62 | 49 | 49 | definition unchanged — byte-identical | - |
| `A6:pos` | 147 | 133 | 133 | heading unchanged; body reworded (15/21 lines identical) — wording; Z/M_n derivation made complete after the proof (NEW 153–157) | A |
| `A6:lemP` | 149 | 135 | 135 | statement unchanged; proof reworded (8/12 lines identical) — statement byte-identical; proof wording only (U2) | A |
| `A6:e-pos` | 169 | 155 | 155 | unchanged — display byte-identical | - |
| `A6:pf-lem0` | 174 | 160 | 160 | heading unchanged; body reworded (7/17 lines identical) — D_0 display made inline (same formula); wording (U2) | A |
| `A6:fresh` | 195 | 178 | 178 | heading unchanged; body reworded (31/49 lines identical) — see Lemma 1 | A |
| `A6:lem1` | 201 | 184 | 184 | statement unchanged; proof reworded (13/31 lines identical) — statement byte-identical; proof of (b) shortened by product measure + Fubini (Z6); (c) induction joined into fewer sentences (Z4) | A |
| `A6:struct` | 252 | 230 | 230 | heading unchanged; body reworded (26/35 lines identical) — preamble sentence merged (U3) | A |
| `A6:lem2` | 259 | 236 | 236 | statement unchanged; proof reworded (16/21 lines identical) — statement byte-identical; (P2) t=T proof reworded (Z3); (P1), (P2) t<T, (P3) proofs byte-identical | A |
| `A6:inv` | 296 | 272 | 272 | heading unchanged; body reworded (34/45 lines identical) — heading identical; wording inside the proofs of Lemmas 3 and 4 (U4) | A |
| `A6:lem3` | 298 | 274 | 274 | statement unchanged; proof reworded (15/21 lines identical) — statement byte-identical; proof wording only (U4) | A |
| `A6:lem4` | 327 | 302 | 302 | statement unchanged; proof reworded (7/12 lines identical) — statement byte-identical; proof wording only (U4) | A |
| `A6:resc` | 352 | 327 | 327 | heading unchanged; body reworded (56/68 lines identical) — heading identical; Q_t display folded into a sentence; Z2 deletions (U5) | A |
| `A6:e-W` | 360 | 335 | 335 | unchanged — display byte-identical | - |
| `A6:e-Phi` | 370 | 341 | 341 | unchanged — display byte-identical | - |
| `A6:lem5` | 374 | 345 | 345 | statement unchanged; proof reworded (7/10 lines identical) — statement byte-identical; proof rewrap only (U5) | A |
| `A6:e-H` | 398 | 367 | 367 | unchanged — display byte-identical | - |
| `A6:lem6` | 404 | 372 | 372 | statement unchanged; proof unchanged — statement and proof byte-identical | - |
| `A6:e-tele` | 421 | 389 | 389 | unchanged — display byte-identical | - |
| `A6:part1` | 430 | 398 | 398 | heading unchanged; body reworded (4/5 lines identical) — Z2: one sentence deleted ("These expectations are over the complete run of the island (I5)") | A |
| `A6:part2` | 439 | 407 | 407 | heading unchanged; body reworded (74/127 lines identical) — see Lemmas Hoeffding, 8, 9 and the tails | A |
| `A6:lemHoeff` | 460 | 428 | 428 | statement unchanged; proof reworded (2/5 lines identical) — statement byte-identical; proof replaced by an exact citation (Hoeffding 1963, eq. (4.16), p. 22; λ=0 and l=u trivial) + the −Y clause for λ<0 | A |
| `A6:lem8` | 470 | 436 | 436 | statement unchanged; proof reworded (2/12 lines identical) — statement byte-identical; proof: conditional Hoeffding display inline, same terms | A |
| `A6:lem9` | 503 | 463 | 463 | statement unchanged; proof reworded (10/37 lines identical) — statement, `A6:e-ex`, `A6:e-exb`, `A6:e-exc` byte-identical; proofs of (a), (b), (c) reworded (U6) | A |
| `A6:e-ex` | 510 | 470 | 470 | unchanged — display byte-identical | - |
| `A6:e-exb` | 514 | 474 | 474 | unchanged — display byte-identical | - |
| `A6:e-exc` | 518 | 478 | 478 | unchanged — display byte-identical | - |
| `A6:e-psi` | 546 | 503 | 503 | unchanged — display byte-identical | - |
| `A6:part3` | 584 | 538 | 538 | heading unchanged; body reworded (36/66 lines identical) — heading identical | A |
| `A6:lem10` | 586 | 540 | 540 | statement unchanged; proof reworded (16/30 lines identical) — statement byte-identical; (H) lower tail now by h ↦ 1−h pointer (Z3); (B) displays inline | A |
| `A6:part4` | 660 | 605 | 605 | heading unchanged; body reworded (8/13 lines identical) — single-island bound stated explicitly; best-model paragraph reflowed (U7) | A |
| `A6:part5` | 678 | 622 | 622 | heading unchanged; body reworded (31/74 lines identical) (l.679–764) — wording (U8) up to and including the pooled paragraph; the Gaussian block that follows is reduced (A-F1) | A |
| `A6:e-tail` | 683 | 626 | 626 | unchanged — display byte-identical (both lock spans) | - |
| `A6:e-Sigma` | 702 | 643 | 643 | unchanged — display byte-identical; PSD sentence reworded | - |
| `A6:e-ms` | 709 | 650 | 650 | unchanged — display byte-identical | - |
| `A6:e-cf` | 729 | 668 | 668 | unchanged — display byte-identical | - |
| `A6:lemG` | 773 | 709 | 707 | statement reworded (5/15 lines identical); proof reworded (4/22 lines identical) — A-F1: (G2), (G4) and the trace/Lipschitz clauses of (G3) removed; (G1) and the first identity of (G3) kept; label kept | A-F1 |
| `A6:lemGauss` | 815 | 751 | 722 | statement unchanged; proof reworded (2/35 lines identical) — statement byte-identical (hypotheses included); proof replaced by Lévy's continuity theorem, Durrett Thm 3.10.5 (A-F1) | A-F1 |
| `A6:random` | 863 | 799 | 735 | heading unchanged; body reworded (23/67 lines identical) — heading identical | A |
| `A6:lem12` | 870 | 806 | 742 | statement unchanged; proof reworded (3/10 lines identical) — statement byte-identical; proof: "number of entries is fixed too" folded in; the measurability induction is kept (U10) | A |
| `A6:guard` | 941 | 869 | 805 | heading unchanged; body reworded (9/17 lines identical) — heading identical; wording; Z2: two sentences removed (U11) | A |
| `A6:worst` | 964 | 890 | 826 | heading unchanged; body reworded (28/32 lines identical) — heading identical; Z2: introductory sentence deleted (U11); consequences: F3 reference sentence | A |

### 1.2 Lettered and numbered items, parts and steps (THEORY_HANDOFF §1.2, A6 rows)

"OLD" gives the span of the item (first line, or first–last line); a span is shown with the handoff's own number in brackets where they differ. "NEW" is the head line, and the span when it is longer than one line. Rows for the 02/03/04 items are omitted (§0). The Gaussian-block rows come last in their group.

| Item | OLD (handoff) | A | NEW | Status | Commit |
|---|---|---|---|---|---|
| **(M) and (C) of the reading of the assumptions** | | | | | |
| (M1) Streams | 91–92 | 78 | 78 (span 78–79) | unchanged | - |
| (M2) Operations and draws | 93–111 | 80 | 80 (span 80–98) | unchanged | - |
| (M2)(i) | 112–113 | 99 | 99 (span 99–100) | unchanged | - |
| (M2)(ii) | 114–115 | 101 | 101 (span 101–102) | unchanged | - |
| (M3) Nothing else enters | 116–118 | 103 | 103 (span 103–105) | unchanged | - |
| (C1) Law | 122 | 109 | 109 | unchanged | - |
| (C2) Fixed calibration | 123–124 | 110 | 110 (span 110–111) | unchanged | - |
| (C3) Dependence on the grid | 125–130 | 112 | 112 (span 112–117) | reworded (0/6 lines identical) — U1: wording tightened ("Indeed" → colon); the three probability families and the Borel conclusion unchanged | A |
| (C4) Bound on number of draws | 131–134 | 118 | 118 (span 118–121) | unchanged | - |
| Conventions: "recording (S4) and scoring (S5) are deterministic" (PD-T4-2) | 135–136 | 122 | 122 (span 122–123) | reworded (0/2 lines identical) — Z5 / PD-T4-2: now "The compulsory scoring of the start draws and the independence proposals (S5) is a deterministic function of the results"; the S6 sentence is unchanged | A |
| **Lemma 1, Lemma 2, Lemma 4** | | | | | |
| Lemma 1(a) Fresh variates | 203–204 | 186 | 186 (span 186–187) | unchanged | - |
| Lemma 1(b) Freezing | 205–207 | 188 | 188 (span 188–190) | unchanged | - |
| Lemma 1(c) Product structure | 208–213 | 191 | 191 (span 191–196) | unchanged — statement byte-identical; the proof of (c) (induction over τ_i) is reworded at NEW 213–218, 224–226 (Z4), not the statement | - |
| (P1) statement | 261 | 238 | 238 | unchanged | - |
| (P2) statement | 262–265 | 239 | 239 (span 239–242) | unchanged | - |
| (P3) statement | 266 | 243 | 243 | unchanged | - |
| (P1) proof | 272 | 249 | 249 | unchanged | - |
| (P2) proof, t<T | 274–281 | 251 | 251 (span 251–258) | unchanged | - |
| (P2) proof, t=T | 283–288 | 260 | 260 (span 260–264) | reworded (1/6 lines identical) — Z3: product of kernels not restated; "As for t<T, the joint conditional probability regrouped by slot is …"; the interleaving sentence is verbatim | A |
| (P3) proof (execution order) | 290–293 | 266 | 266 (span 266–269) | unchanged | - |
| Lemma 4(a) | 330 | 305 | 305 | unchanged | - |
| Lemma 4(b) | 331 | 306 | 306 | unchanged | - |
| Lemma 4(c) | 332 | 307 | 307 | unchanged | - |
| **Lemma 6, Lemma 9, Lemma 10, proof of Part 3** | | | | | |
| Lemma 6(a) | 410 | 378 | 378 | unchanged | - |
| Lemma 6(b) | 411–412 | 379 | 379 (span 379–380) | unchanged | - |
| Lemma 6(c) | 413–414 | 381 | 381 (span 381–382) | unchanged | - |
| Lemma 6(d) | 415 | 383 | 383 | unchanged | - |
| Lemma 9, proof of (a) (l.525) | 525–539 | 485 | 485 (span 485–497) | reworded (4/15 lines identical) — wording ("The function … so", "The last step uses"); both convexity steps, the positivity of the brace, the t≥1 and t=0 cases and 1+w≤e^w kept (U6) | A |
| Lemma 9, proof of (b): head `(b) Let $\psi_+(u):=e^u-1$ …` (l.541) | 541–555 | 499 | 499 (span 499–511) | reworded (4/15 lines identical) — head and `A6:e-psi` byte-identical; proof of (b) rewritten with chained iterate equalities (Z2: audit parenthesis removed; its fact w<2 stays in the step) | A |
| Lemma 9, proof of (c) (l.557) | 557–561 | 513 | 513 (span 513–518) | reworded (0/5 lines identical) — wording; the T steps t=T−1,…,0 and both cases h≡1, h≡0 kept (U6) | A |
| Lemma 10 (H) | 592 | 546 | 546 | unchanged | - |
| Lemma 10 (B) | 593 | 547 | 547 | unchanged | - |
| "Proof of Part 3" (paragraph head) | 631 | 578 | 578 | unchanged | - |
| "Proof of Part 3": case split on ε_* (PD-T4-1) | 632–635 | 579 | 579 (span 579–582) | reworded (0/4 lines identical) — Z5 / PD-T4-1: case test is now "If ε_B ≤ 1 and ε_B ≤ ε_H, then ε_* = ε_B … Otherwise ε_* = ε_H"; (B) branch first; the false sentence is gone; statement unchanged | A |
| **Part 5 and the Gaussian block** | | | | | |
| Part 5 (a) | 688–692 | 631 | 631 (span 631–634) | reworded (0/5 lines identical) — Lean-cited head `\paragraph{(a)} \emph{Rate.}` verbatim; Borel–Cantelli kept in full (head "Almost sure convergence.") | A |
| Part 5 (b) | 694–695 | 636 | 636 (span 636–637) | reworded (0/2 lines identical) — head verbatim; first sentence "By the argument of (a)," | A |
| Part 5 (c) | 697–698 | 639 | 639 (span 639–640) | reworded (0/2 lines identical) — head verbatim; "By (a), almost surely" merged into the previous sentence | A |
| Part 5 (d) head (f_0, f_j) | 700–701 | 642 | 642 | reworded (0/2 lines identical) — head `(d) Central limit theorem. Let f_0:=1 and f_j:=h_j-PIP_j` verbatim; "(1≤j≤p), so ‖f_k‖∞≤1" (symbol note dropped) | A |
| Part 5(d) Step 1 | 708–715 | 649 | 649 (span 649–654) | reworded (4/7 lines identical) — head and `A6:e-ms` byte-identical; wording ("Hence, in probability as N→∞, for …") | A |
| Part 5(d) Step 2 | 716–722 | 656 | 656 (span 656–661) | reworded (5/6 lines identical) — only a reflow of the last sentence | A |
| Part 5(d) Step 3 | 723–728 | 663 | 663 (span 663–667) | reworded (0/6 lines identical) — head and `A6:e-cf` byte-identical; "Three elementary bounds"; conditional iid representation kept | A |
| Part 5(d) Step 4 | 733–738 | 672 | 672 (span 672–677) | reworded (4/6 lines identical) — text unchanged apart from one shifted line break (the 4/6 count includes the first line of Step 5) | A |
| Part 5(d) Step 5 | 740–756 | 679 | 679 (span 679–692) | reworded (8/17 lines identical) — wording only (one-line opening; "for every a" dropped after the limit of E e^{ia·V_N}); display unchanged | A |
| Step 5, "finitely many values" + second moment + call of `A6:lemGauss` (l.757–759) | 757–759 | 693 | 693 (span 693–695) | reworded (0/3 lines identical) — wording only ("At fixed N, Ṽ_N has finitely many values"); the second-moment route is untouched (hypotheses of `A6:lemGauss` kept) | A |
| Step 5, second-moment bound (l.758) | 758 | 694 | 694 (span 694–695) | reworded (0/1 lines identical) — bound T(M−1)+8p(T+1)M via Parts 2 and 3 verbatim; still used because `A6:lemGauss` keeps its hypotheses (drop = commit B / R4) | A |
| Paragraph "Weak convergence and normal laws" (def. of ⇒, N_d(0,Γ)) | 765–771 | 701 | 701 (span 701–705) | reworded (2/7 lines identical) — A-F1: kept ⇒, φ_d, G, N_d(0,Γ), "covers a singular Γ" and the Γ-vs-Γ_s symbol note; dropped the moments of φ_d and the Lebesgue-measure convention | A-F1 |
| Definition of ⇒ (l.766) | 766 | 702 | 702 | unchanged — definition of ⇒ byte-identical | - |
| (G1) | 776 | 712 | 710 | unchanged | - |
| (G2) | 777 | 713 | — | removed (A-F1) | A-F1 |
| (G3) | 778–779 | 714 | 711 | reworded (0/2 lines identical) — first identity χ(t)=e^{−tᵀΓt/2} kept; trace and Lipschitz clauses removed (A-F1) | A-F1 |
| (G4) | 780–785 | 716 | — | removed (A-F1) | A-F1 |
| Step A | 824–828 | 760 | — | removed (A-F1) | A-F1 |
| Step B | 830–832 | 766 | — | removed (A-F1) | A-F1 |
| Step C | 834–838 | 770 | — | removed (A-F1) | A-F1 |
| Step D | 840–846 | 776 | — | removed (A-F1) | A-F1 |
| Step E | 848–859 | 784 | — | removed (A-F1) | A-F1 |
| **Random calibration, guarded delivery, worst case** | | | | | |
| Paragraph "Spaces" | 865–868 | 801 | 737 (span 737–740) | unchanged | - |
| Paragraph "Parts 1--4" | 889–902 | 823 | 759 (span 759–769) | reworded (4/14 lines identical) — wording (U10); the unlabelled display, boundedness reasons and Lemma 1(b) conclusion kept | A |
| "The event of Part 4" (B_S^r, compulsory scoring) | 904–909 | 835 | 771 (span 771–775) | reworded (1/6 lines identical) — head verbatim; dropped the glosses "the event of an island / of every island"; inclusion {S∉Sc} ⊆ B_S^r, bounds {1−π_0(S)}^D and ^{RD}, and the lock line "The implication … holds on every outcome" kept | A |
| Paragraph "Part 5" of §Random calibration (a)–(d) | 911–938 | 841 | 777 (span 777–802) | reworded (4/26 lines identical) — Z3: Borel–Cantelli for the slice {T(G)=τ} now by pointer to Section A6:part5(a); slice display, s=1/i, δ_0, B_N kept | A |
| Random calibration Part 5 (d): Q_N^g | 933–938 | 861 | 797 (span 797–802) | reworded (0/6 lines identical) — wording ("Lemmas A6:lem12 and A6:lem1(b)"); Q_N^g, measurability, conditional-law identity, Σ(g), pooled Σ(G)/R kept | A |
| Worst case: "The class" | 968–973 | 892 | 828 (span 828–833) | unchanged | - |
| Worst case: Claim 1 | 975–993 | 899 | 835 (span 835–853) | reworded (15/17 lines identical) — wording only at NEW 841 and 846 (colon → ", so") | A |
| Worst case: Claim 2 | 995–999 | 919 | 855 (span 855–859) | unchanged | - |
| Worst case: consequences | 1000–1003 | 924 | 860 (span 860–863) | reworded (3/4 lines identical) — R_A F3: first sentence now "The last two sentences of the paragraph ``Worst case'' of the statement are consequences."; N ≤ (M−a)/{2(1−a)} and N ≥ 4(T+1)Mℓ/s² verbatim | A |

### 1.3 Named constants and symbols (THEORY_HANDOFF §1.3, rows that cite an A6 line)

| Symbol | OLD cited | OLD | A | NEW | Status | Commit |
|---|---|---|---|---|---|---|
| E_2 := (T+1)min{M_n², 8M_n}/N (display line `…=E_2 .`) | A6:647 | 647 | 593 | 593 | unchanged | - |
| bias bound 3(T+1)M_n/N (end of the chain) | A6:654 | 654 | 599 | 599 | unchanged | - |
| N_π0 := N(T+L+5) (A6: D), item (P3) | A6:266 | 266 | 243 | 243 | unchanged | - |
| ζ_s := Γ_s(1) (now inline in the preceding sentence) | A6:369 | 369 | 340 | 340 | reworded (0/1 lines identical) | A |
| Γ_t = ζ_t μ_t, ζ_t ∈ (0,1] (display) | A6:377 | 377 | 348 | 348 | unchanged | - |
| ζ_T = 1/M (derivation by `A6:e-pos`) | A6:389 | 389 | 360 | 360 (span 360–362) | reworded (0/1 lines identical) | A |
| H_t^g, Q_t (paragraph head to `A6:e-H`) | A6:395–398 | 395–397 | 364 | 364 (span 364–366) | unchanged | - |
| f_0 := 1, f_j := h_j − PIP_j | A6:700 | 700–701 | 642 | 642 | reworded (0/2 lines identical) | A |
| ψ_+(u) = e^u − 1, ψ_−(v) = 1 − e^{−v} (head line of (b)) | A6:541 | 541 | 499 | 499 | unchanged | - |
| m_* = p+B+2; record ρ | A6:53–60 | 53–60 | 40 | 40 (span 40–47) | unchanged | - |
| κ̄(T,N,L) | A6:131 | 131–134 | 118 | 118 (span 118–121) | unchanged | - |
| B_S^r | A6:904–909 | 904–909 | 835 | 771 (span 771–775) | reworded (1/6 lines identical) | A |
| 𝔠, 𝔊, 𝖦_T | A6:865–868 | 865–868 | 801 | 737 (span 737–740) | unchanged | - |
| Q_N^g | A6:933–938 | 933–938 | 861 | 797 (span 797–802) | reworded (0/6 lines identical) | A |
| δ_0 (and 𝒜_N, which is defined at l.680–682) | A6:697 | 697–698 | 639 | 639 (span 639–640) | reworded (0/2 lines identical) | A |
| Σ (display `A6:e-Sigma`, then PSD sentence) | A6:702–705 | 702–706 | 643 | 643–647 | display byte-identical (NEW 643–645); PSD sentence reworded (NEW 646–647) | A |
| `A6:e-psi` display (ψ iterates) | A6:546 | 546–549 | 503 | 503 | unchanged (display byte-identical) | - |

Rows of §1.3 that cite only 02/04 lines (M_n, V, ℓ, ε_H, ε_B, ε_*, E_2 and the bias bound in 04, N_π0 in 04, W_r, W, W_*, Ω, K) are unchanged.

### 1.4 Ranges cited in THEORY_HANDOFF §§1.3, 2, 3 and 4

Start = head line of the first item, end = the line the handoff ends on (a closing `% ====` separator, the line before the next head, or the last text line). The handoff number is in the second column; a bold flag shows where the same rule gives a different OLD number.

| Range | Handoff cites | OLD | A | NEW | Lines OLD → NEW |
|---|---|---|---|---|---|
| Objects of the statement | 22–39 | 22–39 | 17–26 | 17–26 | 18 → 10 |
| Lemma 0 statement | 40–52 | 40–52 | 27–39 | 27–39 | 13 → 13 |
| Lemma 0 + "Rounds and records" paragraph | 40–61 | 40–61 | 27–48 | 27–48 | 22 → 22 |
| "Rounds and records": m_*, record ρ | 53–60 | 53–60 | 40–47 | 40–47 | 8 → 8 |
| "Rounds and records" + Def. `A6:def-island` | 53–84 | 53–84 | 40–71 | 40–71 | 32 → 32 |
| Reading of the assumptions: (M1)–(M3) | 85–118 | 85–118 | 72–105 | 72–105 | 34 → 34 |
| (M)/(C) block incl. the (S4)/(S5) paragraph | 85–137 | 85–137 | 72–124 | 72–124 | 53 → 53 |
| (M2) with (i), (ii) | 93–115 | 93–115 | 80–102 | 80–102 | 23 → 23 |
| Consequences of (M2): (C1)–(C4) | 120–134 | 120–134 | 107–121 | 107–121 | 15 → 15 |
| Conventions | 138–146 | 138–146 | 125–132 | 125–132 | 9 → 8 |
| Setting (whole subsection `A6:setting`) | 20–146 | 20–146 | 15–132 | 15–132 | 127 → 118 |
| Lemma P (`A6:pos`) | 147–173 | 147–173 | 133–159 | 133–159 | 27 → 27 |
| Proof of Lemma 0 (`A6:pf-lem0`) | 174–194 | 174–194 | 160–177 | 160–177 | 21 → 18 |
| Proof of Lemma 0, last text line | 174–193 | 174–192 (**handoff 174–193**) | 160–175 | 160–175 | 19 → 16 |
| Lemma 1 (`A6:fresh`) | 195–251 | 195–251 | 178–229 | 178–229 | 57 → 52 |
| Lemma 2 (`A6:struct`) | 252–295 | 252–295 | 230–271 | 230–271 | 44 → 42 |
| Section `A6:inv` up to Lemma 4 | 296–326 | 296–326 | 272–301 | 272–301 | 31 → 30 |
| Lemma 3 | 298–326 | 298–326 | 274–301 | 274–301 | 29 → 28 |
| Lemma 4 | 327–351 | 327–351 | 302–326 | 302–326 | 25 → 25 |
| Section `A6:inv` (Lemmas 3 and 4) | 296–351 | 296–351 | 272–326 | 272–326 | 56 → 55 |
| Lemmas 5, 6, Parts 1–3 | 352–659 | 352–659 | 327–604 | 327–604 | 308 → 278 |
| Lemma 5: Γ_t, μ_t, ζ_t (to the ζ_T line) | 374–389 | 374–389 | 345–360 | 345–360 | 16 → 16 |
| Backward functions, up to `A6:e-H` | 395–398 | 395–398 | 364–367 | 364–367 | 4 → 4 |
| Part 1 | 430–438 | 430–438 | 398–406 | 398–406 | 9 → 9 |
| Part 2 | 439–583 | 439–583 | 407–537 | 407–537 | 145 → 131 |
| Lemma Hoeffding … Lemma 9 (to the end of its proof) | 460–562 | 460–562 | 428–518 | 428–518 | 103 → 91 |
| Lemma 9 with proof | 503–562 | 503–562 | 463–518 | 463–518 | 60 → 56 |
| Lemma 9 (b): head to `A6:e-psi` label | 541–546 | 541–546 | 499–503 | 499–503 | 6 → 5 |
| Part 3 with Lemma 10 and its proof | 584–659 | 584–659 | 538–604 | 538–604 | 76 → 67 |
| Part 4 | 660–677 | 660–677 | 605–621 | 605–621 | 18 → 17 |
| Part 4, "Best model" | 671–675 | 671–675 | 616–619 | 616–619 | 5 → 4 |
| Part 5 (a)–(c) | 678–699 | 678–699 | 622–641 | 622–641 | 22 → 20 |
| Part 5 up to (b) | 678–693 | 678–693 | 622–635 | 622–635 | 16 → 14 |
| Part 5 (d) with Steps 1–5 and "Pooled" | 700–764 | 700–764 | 642–700 | 642–700 | 65 → 59 |
| Part 5 (d) + Gaussian block | 700–862 | 700–862 | 642–798 | 642–734 | 163 → 93 |
| Gaussian block: "Weak convergence" paragraph, `A6:lemG`, `A6:lemGauss` | 765–862 | 765–862 | 701–798 | 701–734 | 98 → 34 |
| `A6:lemG` and `A6:lemGauss` | 773–862 | 773–862 | 709–798 | 707–734 | 90 → 28 |
| `A6:lemG` and `A6:lemGauss`, to the last text line | 773–860 | 773–860 | 709–796 | 707–732 | 88 → 26 |
| `A6:lemGauss` | 815–862 | 815–862 | 751–798 | 722–734 | 48 → 13 |
| Random calibration, Guarded delivery | 863–963 | 863–963 | 799–889 | 735–825 | 101 → 91 |
| "Spaces" paragraph incl. trailing blank line | 865–869 | 865–869 | 801–805 | 737–741 | 5 → 5 |
| Lemma 12 | 870–888 | 870–888 | 806–822 | 742–758 | 19 → 17 |
| "Parts 1--4" and "The event of Part 4" | 889–910 | 889–910 | 823–840 | 759–776 | 22 → 18 |
| Random calibration Parts 1–5 | 889–940 | 889–940 | 823–868 | 759–804 | 52 → 46 |
| Random calibration Part 5 | 911–940 | 911–940 | 841–868 | 777–804 | 30 → 28 |
| Random calibration Part 5 (d) | 933–938 | 933–938 | 861–866 | 797–802 | 6 → 6 |
| Guarded delivery | 941–963 | 941–963 | 869–889 | 805–825 | 23 → 21 |
| Guarded delivery: S6 sentences | 948–951 | 948–951 | 875–878 | 811–814 | 4 → 4 |
| Worst case | 964–1003 | 964–1003 | 890–927 | 826–863 | 40 → 38 |
| Worst case: class, Claim 1, Claim 2 | 968–999 | 968–999 | 892–923 | 828–859 | 32 → 32 |
| Worst case: consequences | 1000–1003 | 1000–1003 | 924–927 | 860–863 | 4 → 4 |

## 2. Old → new step map

### 2.1 By write unit (`tex/units.txt`)

| Unit | Contents | OLD (n) | A (n) | NEW (n) | Δ NEW−OLD | Commit | What changed |
|---|---|---|---|---|---|---|---|
| U1 | Header, intro, Setting (Objects, Lemma 0 statement, Def. island, (M)/(C), Conventions) | 1–146 (146) | 1–132 (132) | 1–132 (132) | -14 | A | Z1: l.22–38 → one pointer paragraph to §2 equations (the `\todo` removed); Z5 / PD-T4-2 at l.135; one copy of μ(g). (M1)–(M3), Lemma 0, Def. island, (C1), (C2), (C4) byte-identical |
| U2 | Lemma P (`A6:pos`) and proof of Lemma 0 (`A6:pf-lem0`) | 147–194 (48) | 133–177 (45) | 133–177 (45) | -3 | A | wording; derivation of Z and M_n made complete after Lemma P (U1 had removed the recalled formulas); D_0 display inline |
| U3 | Lemma 1 (`A6:fresh`) and Lemma 2 (`A6:struct`) | 195–295 (101) | 178–271 (94) | 178–271 (94) | -7 | A | Z6: Lemma 1(b) by product measure + Fubini; Z4 wording in Lemma 1(c); Z3 in (P2) t=T. Lemma 1 and Lemma 2 statements, (a), (P1), (P2) t<T, (P3) proofs byte-identical |
| U4 | Lemmas 3, 4 (`A6:inv`) | 296–351 (56) | 272–326 (55) | 272–326 (55) | -1 | A | wording only (Z4); Lemma 3 and 4 statements and every ratio kept |
| U5 | Lemmas 5, 6 (`A6:resc`), Part 1, Part 2 head and the "Variance" paragraph | 352–458 (107) | 327–426 (100) | 327–426 (100) | -7 | A | Q_t display folded; Z2: two audit sentences deleted ("No rate of mixing is used" at OLD 393, "These expectations are over the complete run" at OLD 434); the H_S symbol note is kept (R_A N4); Lemma 5 and 6 statements and proofs otherwise unchanged |
| U6 | Part 2: Lemmas Hoeffding, 8, 9 and the tails | 459–582 (124) | 427–536 (110) | 427–536 (110) | -14 | A | Hoeffding proof → exact citation (+ the −Y clause); inline displays in Lemma 8 and the pooled first tail; Z2/Z4 in Lemma 9 proofs; the three lemma statements and the four displays byte-identical |
| U7 | Part 3 with Lemma 10, Part 4 | 583–676 (94) | 537–620 (84) | 537–620 (84) | -10 | A | Z5 / PD-T4-1 (ε_* case test); Z3 (H) lower tail by h ↦ 1−h; Z4 wording; Part 4 states the one-island bound explicitly |
| U8 | Part 5, fixed calibration: (a)–(d), Steps 1–5, "Pooled" | 677–764 (88) | 621–700 (80) | 621–700 (80) | -8 | A | Z4 wording only; Lean-cited heads (a)–(d), Steps 1–5 and the four labelled displays kept; second-moment route kept |
| U9 | Gaussian block: "Weak convergence" paragraph, `A6:lemG`, `A6:lemGauss` | 765–862 (98) | 701–798 (98) | 701–734 (34) | -64 | A-F1 | A-F1: (G2), (G4), trace/Lipschitz clauses of (G3) and Steps A–E removed; `A6:lemGauss` proved by Lévy's continuity theorem (Durrett Thm 3.10.5); statement unchanged |
| U10 | Random calibration (Spaces, Lemma 12, Parts 1–4, Part 5) | 863–940 (78) | 799–868 (70) | 735–804 (70) | -8 | A | Z3: Borel–Cantelli of Section A6:part5(a) cited for the slice {T=τ}; Z4 wording; Lemma 12 statement and measurability induction kept |
| U11 | Guarded delivery, worst case | 941–1003 (63) | 869–927 (59) | 805–863 (59) | -4 | A | Z2: two intro/audit sentences deleted; Z4 wording; F3 reference sentence at the consequences; class, Claims 1–2 and consequences kept |
| **Total** | | 1–1003 (1003) | 1–927 (927) | 1–863 (863) | −140 | | A: −76, A-F1: −64 |

### 2.2 By subsection

Ranges run from the head of the subsection (or paragraph) to its closing `% ====` separator, as in THEORY_HANDOFF §4; the last row of each part is the closing separator line.

| Subsection | OLD (n) | A (n) | NEW (n) | Δ | Commit | What changed |
|---|---|---|---|---|---|---|
| Header, intro | 1–19 (19) | 1–14 (14) | 1–14 (14) | -5 | A+A-F1 | comment lines merged; `\todo` removed (A); intro rewritten: Hoeffding cited, Durrett list (A); Lévy Thm 3.10.5 added to the Durrett list (A-F1) |
| Setting: Objects of the statement | 22–39 (18) | 17–26 (10) | 17–26 (10) | -8 | A | Z1 pointer paragraph (A) |
| Setting: Lemma 0 statement, Def. island | 40–84 (45) | 27–71 (45) | 27–71 (45) | +0 | A | byte-identical (shift −13) |
| Setting: (M1)–(M3), (C1)–(C4), (S4)/(S5) sentence, Conventions | 85–146 (62) | 72–132 (61) | 72–132 (61) | -1 | A | (C3) wording, PD-T4-2 sentence at OLD 135, conventions: one copy of μ(g) (A); (M1)–(M3), (C1), (C2), (C4) byte-identical |
| Positive weights (`A6:pos`) | 147–173 (27) | 133–159 (27) | 133–159 (27) | +0 | A | wording; Z and M_n derivation completed (A) |
| Proof of Lemma 0 (`A6:pf-lem0`) | 174–194 (21) | 160–177 (18) | 160–177 (18) | -3 | A | D_0 inline; wording (A) |
| Fresh variates, freezing, product structure (`A6:fresh`) | 195–251 (57) | 178–229 (52) | 178–229 (52) | -5 | A | Z6 (b); Z4 (c) (A) |
| Structure of one island (`A6:struct`) | 252–295 (44) | 230–271 (42) | 230–271 (42) | -2 | A | preamble; Z3 in (P2) t=T (A) |
| Invariance and the recording (`A6:inv`) | 296–351 (56) | 272–326 (55) | 272–326 (55) | -1 | A | wording in Lemma 3 and 4 proofs (A) |
| Rescaling, exact values, martingale decomposition (`A6:resc`) | 352–429 (78) | 327–397 (71) | 327–397 (71) | -7 | A | Q_t display folded; Z2 deletions, incl. OLD 393 (A) |
| Part 1 | 430–438 (9) | 398–406 (9) | 398–406 (9) | +0 | A | Z2: one sentence deleted at OLD 434 (A) |
| Part 2: head and Variance paragraph | 439–459 (21) | 407–427 (21) | 407–427 (21) | +0 | A | byte-identical |
| Part 2: Lemma Hoeffding, Lemma 8, first tail | 460–502 (43) | 428–462 (35) | 428–462 (35) | -8 | A | Hoeffding proof → citation; inline displays (A) |
| Part 2: Lemma 9 with proof | 503–563 (61) | 463–519 (57) | 463–519 (57) | -4 | A | proofs of (a)–(c) reworded; statements and displays byte-identical (A) |
| Part 2: second and third tails | 564–583 (20) | 520–537 (18) | 520–537 (18) | -2 | A | wording; pooled tails in 2 lines (A) |
| Part 3: Lemma 10 and its proof | 584–659 (76) | 538–604 (67) | 538–604 (67) | -9 | A | Lemma 10 (H) lower tail by h ↦ 1−h (Z3), inline displays; ε_* case test (PD-T4-1, Z5); wording (A); §2.3 rows 27–30 |
| Part 4 | 660–677 (18) | 605–621 (17) | 605–621 (17) | -1 | A | one-island bound explicit; best-model reflow (A) |
| Part 5, fixed calibration: (a)–(d), Steps 1–5, "Pooled" | 678–764 (87) | 622–700 (79) | 622–700 (79) | -8 | A | wording (A); Lean-cited heads and displays unchanged |
| Part 5: Gaussian block | 765–862 (98) | 701–798 (98) | 701–734 (34) | -64 | A-F1 | (G2), (G4), clauses of (G3), Steps A–E removed; Lévy citation (A-F1) |
| Random calibration: Spaces, Lemma 12 | 863–888 (26) | 799–822 (24) | 735–758 (24) | -2 | A | Lemma 12 proof: one sentence folded (A); statement byte-identical |
| Random calibration: Parts 1–4, event of Part 4, Part 5 | 889–940 (52) | 823–868 (46) | 759–804 (46) | -6 | A | wording; Z3 Borel–Cantelli pointer (A) |
| Guarded delivery | 941–963 (23) | 869–889 (21) | 805–825 (21) | -2 | A | wording; Z2 sentence deleted at OLD 960–961 (A) |
| Worst case | 964–1003 (40) | 890–927 (38) | 826–863 (38) | -2 | A | Z2 intro sentence deleted at OLD 966; F3 at OLD 1000 (A) |

### 2.3 Change log by hunk

Every maximal run of changed lines OLD → A (46 rows, tag A) and A → NEW (7 rows, tag A-F1) is listed once; nothing else changed. "OLD lines" of the A-F1 rows are the OLD lines the hunk stands for (A + 64 in the Gaussian block). Lines before l.701 are the same in A and NEW. The review fixes of R_A are inside rows 3 (F1, F2, N1), 4 (N2), 7–8 (N3), 19 (N4), 21 (N5), 27 (N6) and 46 (F3).

| # | Unit | OLD lines | A lines | NEW lines | Commit | Change |
|---:|---|---|---|---|---|---|
| 1 | U1 | 2–3 | 2 | 2 | A | header comment: two lines merged |
| 2 | U1 | 9–17 | 8–12 | 8–12 | A | `\todo` removed (Z1); intro paragraph rewritten: Hoeffding cited (eq. (4.16)), Durrett list (Thm 1.7.1, 1.7.2, Ex. 3.3.5) |
| 3 | U1 | 23–38 | 18–25 | 18–25 | A | Z1: recalled objects, m(S) display, prior and start law → one pointer paragraph (eq:HS, eq:score, eq:posterior, eq:summaries, eq:start, eq:Mn, eq:recursion). Keeps p=pret, y=ty, F_b,k,j=Φ_b,a,u, K, Ω, J, φ, γ_φ, q_φ and the "blocks partition … symmetric graph" sentence. R_A fixes F1, F2, N1 are in this hunk |
| 4 | U1 | 125–130 | 112–117 | 112–117 | A | (C3): wording tightened (colon for "Indeed") |
| 5 | U1 | 135–136 | 122–123 | 122–123 | A | Z5 / PD-T4-2: scoring sentence now "compulsory scoring of the start draws and the independence proposals (S5) is a deterministic function of the results" |
| 6 | U1 | 139–144 | 126–130 | 126–130 | A | Conventions: one copy of μ(g); μP, Pg, ‖g‖∞ on one line; list of elementary inequalities shortened |
| 7 | U2 | 161–164 | 147–150 | 147–150 | A | proof of Lemma P: wording only |
| 8 | U2 | 167–168 | 153–154 | 153–154 | A | Z and M_n derivation completed (γ_0 e^d = ϖ r, ϖ m = m(∅) ϖ r, then divide by π_0); `A6:e-pos` unchanged |
| 9 | U2 | 177–178; 180–185; 189–190 | 163–164; 166–168; 172–173 | 163–164; 166–168; 172–173 | A | proof of Lemma 0: D_0 display inline (same formula, same order); wording; all steps kept |
| 10 | U3 | 224–231 | 207–210 | 207–210 | A | Z6: Lemma 1(b) by product measure (Thm 1.7.1), boundedness, Fubini (Thm 1.7.2), Ex. 4.1.7 |
| 11 | U3 | 234–240; 246–248 | 213–218; 224–226 | 213–218; 224–226 | A | Z4: Lemma 1(c) induction facts joined into one sentence; grouping sentences joined |
| 12 | U3 | 254–257 | 232–234 | 232–234 | A | struct preamble: "One island and its calibration are fixed …" |
| 13 | U3 | 284–288 | 261–264 | 261–264 | A | Z3: (P2) at t=T: product of kernels not restated; interleaving sentence verbatim |
| 14 | U4 | 305; 308; 317–320 | 281; 284; 293–295 | 281; 284; 293–295 | A | Lemma 3 proof: wording; both symmetry directions, capped Gibbs case, all four ratios kept |
| 15 | U4 | 339–341; 344–345 | 314–316; 319–320 | 314–316; 319–320 | A | Lemma 4 proof: wording; independence of σ and x_0, averaging over σ, induction kept |
| 16 | U5 | 364–369 | 339–340 | 339–340 | A | Q_t g display folded into the sentence; ζ_s := Γ_s(1) now inline (NEW 340) |
| 17 | U5 | 388–390 | 359–361 | 359–361 | A | Lemma 5 proof: ";" between the two invariance cases; rewrap |
| 18 | U5 | 393 | deleted | deleted | A | Z2: "No rate of mixing is used: only that the round at ξ_t preserves q and that the grid is fixed (I4)." deleted (cited by CP1_thm4.md:155) |
| 19 | U5 | 401–402 | 370 | 370 | A | "av lies between 0 and v"; H_t^g sentence merged; the note "(The symbol H_S of the score is not used again.)" is kept (R_A N4) |
| 20 | U5 | 434 | 402 | 402 | A | Part 1, Z2: "These expectations are over the complete run of the island (I5)." deleted |
| 21 | U6 | 465–467 | 433 | 433 | A | `A6:lemHoeff` proof → "For λ>0 this is Hoeffding 1963, eq. (4.16), p. 22 (the cases λ=0 and l=u are trivial); for λ<0 apply it to −Y" (R_A N5 applied) |
| 22 | U6 | 479–488 | 445–451 | 445–451 | A | Lemma 8 proof: conditional Hoeffding display inline; same terms; tower step, induction, Markov at λ=4Nv/(T+1) kept |
| 23 | U6 | 495–501 | 458–461 | 458–461 | A | pooled first tail: product display inline; independence used at the product identity; Markov at ±4RNv/T kept |
| 24 | U6 | 525–527; 529; 531–533; 535; 537–539 | 485–486; 488; 490–491; 493; 495–497 | 485–486; 488; 490–491; 493; 495–497 | A | Lemma 9(a) proof: wording; both convexity steps, positivity of the brace, t≥1 and t=0 cases, Γ_T(1−h)=c(1−P), 1+w≤e^w kept |
| 25 | U6 | 542–545; 549–561 | 500–502; 506–517 | 500–502; 506–517 | A | Lemma 9(b), (c) proofs: iterate equalities chained; Z2: audit parenthesis removed (w<2 stays in the step); (c) wording, the T steps kept |
| 26 | U6 | 569–571; 576–578 | 525–526; 531–532 | 525–526; 531–532 | A | upper tail: "with σ := …" joined; pooled second and third tails in two lines |
| 27 | U7 | 602–606 | 556–558 | 556–558 | A | Lemma 10 (H): upper display inline; Z2 sentence deleted; Z3: lower case by h ↦ 1−h pointer |
| 28 | U7 | 610–612; 618–623 | 562; 568–570 | 562; 568–570 | A | Lemma 10 (B): upper event display and bracket chain inline; lower case "as in (H), apply to h = 1−h_j" |
| 29 | U7 | 632–645 | 579–591 | 579–591 | A | Z5 / PD-T4-1: case test "If ε_B ≤ 1 and ε_B ≤ ε_H …"; union bound and mean-square wording; θ values added |
| 30 | U7 | 650–652 | 596–597 | 596–597 | A | bias: wording; the three steps and both locked spans kept |
| 31 | U7 | 664–665; 673–675 | 609–610; 618–619 | 609–610; 618–619 | A | Part 4: one-island bound {1−π_0(S)}^D stated explicitly; best-model paragraph reflowed |
| 32 | U8 | 680–682 | 624–625 | 624–625 | A | definition of 𝒜_N (largest island error), union bound wording |
| 33 | U8 | 688–701 | 631–642 | 631–642 | A | heads (a)–(d) kept verbatim; (a): "At s = x/√N the bounds of … are"; (d): "(1 ≤ j ≤ p), so ‖f_k‖∞ ≤ 1" |
| 34 | U8 | 705–706 | 646–647 | 646–647 | A | Σ: PSD sentence reworded; same claims |
| 35 | U8 | 712–714 | 653–654 | 653–654 | A | Step 1: wording ("Hence, in probability as N → ∞, for …") |
| 36 | U8 | 720 | 660 | 660 | A | Step 2: last sentence reflowed |
| 37 | U8 | 723–728 | 663–667 | 663–667 | A | Step 3: "Three elementary bounds"; conditional iid representation kept |
| 38 | U8 | 737–741; 745–746; 748; 750–752 | 676–679; 683; 685; 687–688 | 676–679; 683; 685; 687–688 | A | Steps 4–5: wording ("for every a" dropped after the limit; one-line Step 5 opening) |
| 39 | U8 | 756–763 | 692–699 | 692–699 | A | second-moment sentence and "Pooled": wording only; route kept |
| 40 | U10 | 880–886 | 816–820 | 752–756 | A | Lemma 12 proof: "number of entries is fixed too" folded in; measurability induction kept |
| 41 | U10 | 890–892; 896–908 | 824–825; 829–838 | 760–761; 765–774 | A | Parts 1–4 wording; "The event of Part 4": glosses dropped, inclusion {S∉Sc} ⊆ B_S^r and bounds kept |
| 42 | U10 | 912–919; 923–938 | 842–848; 852–866 | 778–784; 788–802 | A | Part 5: Z3 Borel–Cantelli pointer to Section A6:part5(a) for the slice {T=τ}; (d) wording |
| 43 | U11 | 944–946; 954–956; 960–961 | 872–873; 881–883; 887 | 808–809; 817–819; 823 | A | guard: wording; Z2: "The equalities used are those of the uninterrupted run …" deleted |
| 44 | U11 | 966 | deleted | deleted | A | Z2: worst-case introductory sentence ("The paragraph on the worst case in the statement makes two claims …") deleted |
| 45 | U11 | 981; 986 | 905; 910 | 841; 846 | A | Claim 1: colon → ", so" (2 places) |
| 46 | U11 | 1000 | 924 | 860 | A | R_A F3: "The last two sentences of the paragraph ``Worst case'' of the statement are consequences." |
| 47 | U9 | 13–17 (intro) | 10–12 | 10–12 | A-F1 | intro sentence: "… and Lévy's continuity theorem in R^d (Theorem 3.10.5), which gives the Gaussian limit criterion of Lemma A6:lemGauss" (replaces "is proved here"); the intro now lists four Durrett items |
| 48 | U9 | 767–771 | 703–707 | 703–705 | A-F1 | paragraph "Weak convergence and normal laws": moments of φ_d and the Lebesgue-measure convention dropped; ⇒, φ_d, G, N_d(0,Γ), "covers a singular Γ" and the Γ-vs-Γ_s symbol note kept |
| 49 | U9 | 774 | 710 | 708 | A-F1 | `A6:lemG` statement: "and σ>0" dropped |
| 50 | U9 | 777–785 | 713–721 | 711 | A-F1 | `A6:lemG` statement: (G2), the trace and Lipschitz clauses of (G3) and (G4) with its two displays removed; (G1) and the first identity of (G3) kept, closed by "for every t ∈ R^d" |
| 51 | U9 | 792–795 | 728–731 | deleted | A-F1 | proof of `A6:lemG`: (G2) proof deleted (its Fubini citation moves to (G3)) |
| 52 | U9 | 798–812 | 734–748 | 718–719 | A-F1 | proof of `A6:lemG`: (G3) first identity kept (Fubini Thm 1.7.2 and (G1)); trace/Lipschitz part and (G4) proof deleted |
| 53 | U9 | 822–859 | 758–795 | 729–731 | A-F1 | proof of `A6:lemGauss`: Steps A–E (A 758–795) → one paragraph: the definition of N_d(0,Γ) and (G3) give E e^{it·Y} = χ(t); Lévy's continuity theorem, Durrett Thm 3.10.5 (p.200), gives Y_N ⇒ Y |

## 3. Removed items (commit A-F1)

Everything below was used only by the removed material (grep of the whole of A6: no other use of tr Γ, u_σ, (G2), (G4) or Steps A–E; nothing outside A6 cites `A6:lemG`, and `A6:lemGauss` is cited only at OLD 17, 759 and 763, whose statements are unchanged). The labels `A6:lemG` and `A6:lemGauss` stay. The Lean branch (`origin/lean/thm4` at `0171c233`) mentions (G2), (G4) and Steps A–E only in `CP1_thm4.md` lines 148 and 192 (PD-T4-3): no `.lean` file formalises or names them.

| Removed item | OLD lines | A lines | NEW | What it was / replacement | Lean formalises it? |
|---|---|---|---|---|---|
| (G2) | OLD 777 (statement); OLD 792–795 (proof) | A 713; 728–731 | — | Lemma `A6:lemG` item (G2): σ^{-d}φ_d(x/σ) = (2π)^{-d}∫e^{-it·x}e^{-σ²|t|²/2}dt; used only in the proof of (G4) and in Step C | No. THEORY_HANDOFF §1.2 "(G1)–(G4) … none"; §3.1 "not needed (PD-T4-3)" |
| (G3), trace and Lipschitz clauses | OLD 778 (second half) and 779 (statement); OLD 799–801 (proof) | A 714–715; 735–737 | — | ∫|Γ^{1/2}g|²φ_d = tr Γ and |χ(t)−χ(t′)| ≤ |t−t′|√tr Γ; used only in Steps B, D, E. **The first identity χ(t)=e^{−tᵀΓt/2} stays**: statement NEW 711, proof NEW 717–719 | No for the clauses (PD-T4-3). The first identity is the one Lean uses, as `charFun_multivariateGaussian` / `normalLaw_charFun` |
| (G4) | OLD 780–785 (statement, two displays); OLD 803–812 (proof) | A 716–721; 739–748 | — | density u_σ of Y+σG′ and its Fourier form; used only in Step C | No (PD-T4-3) |
| "and σ>0" in the head of `A6:lemG` | OLD 774 | A 710 | — | σ occurs only in the removed items | No |
| Steps A–E of the proof of `A6:lemGauss` (with the proof opening "Let F be continuous with |F|≤1, and σ>0 …") | OLD 822 (opening); Step A 824–828; B 830–832; C 834–838; D 840–846; E 848–859 | A 758; 760–764; 766–768; 770–774; 776–782; 784–795 | replaced by NEW 729–731 (one paragraph) | Gaussian smoothing, uniform convergence on balls, densities, smoothed expectations, removal of the smoothing. Now: the definition of N_d(0,Γ) and (G3) give E e^{it·Y}=χ(t), so χ is the ch.f. of Y; Lévy's continuity theorem in R^d (Durrett Thm 3.10.5, p.200) gives Y_N ⇒ Y | No. THEORY_HANDOFF §1.2 "Steps A–E … none"; §5.1 PD-T4-3: Lean uses Mathlib `TendstoInDistribution.of_tendsto_charFun` + `charFun_multivariateGaussian` (`AbstractCLT.gaussian_limit`, `normalLaw_eq`, `normalLaw_charFun`) |
| Moments of φ_d and the Lebesgue-measure convention in the paragraph "Weak convergence and normal laws" | OLD 767–768 (moments), 770–771 (convention sentence; the symbol note that follows it is kept) | A 703–707 | NEW 703–705 | moments were used only by the removed trace clause and Step D | No |

Names verified on the Lean tip: `AbstractCLT.normalLaw_eq` (`AbstractCltCore.lean:1070`), `normalLaw_charFun` (:1082), `gaussian_limit` (:1092, via `TendstoInDistribution.of_tendsto_charFun`). What stays in the paper: (G1) NEW 710 (proof NEW 716), the first identity of (G3) NEW 711 (proof NEW 717–719), the definition of ⇒ NEW 702, of N_d(0,Γ) NEW 703–705, and the statement of `A6:lemGauss` NEW 722–726.

## 4. Citations in `CP1_thm4.md` and in Lean docstrings

Source: `origin/lean/thm4` at `0171c233` (`Lean/CP1_thm4.md` and the 21 files of `Lean/SmcBvs/Thm4/`). Every reference to a line of A6 is listed; references to `02`, `03`, `04` and to Mathlib lines (CP1 l.166–175) are not. References by label only (`A6:lem1` and so on) are stable; their lines are in §1.1. In the Lean files only `GlueKernel`, `GlueStreams`, `ReversibilityCore` and `WorstCaseCore` cite A6 lines; the other docstrings cite labels. "NEW" is the line range to put in the comment.

| Source (file:line) | Cites (OLD) | What it cites | NEW | Note |
|---|---|---|---|---|
| CP1_thm4.md:47 (S-2) | A6 l.23–36 | K, Ω, m(S), ϖ(S), w(k): objects, score, prior | 17–23 | Z1: the m(S) display, ν, standardisation divisor and the prior formula are no longer printed in A6; they are in 02 (`eq:score`, `eq:HS`, `eq:space`). NEW 17–23 is the pointer paragraph |
| CP1_thm4.md:50 (S-5) | A6 l.36–38 | blocks partition, symmetric graph, B ≥ 0, any partition/graph/B | 24–25 | text verbatim; the OLD line 36 is split |
| CP1_thm4.md:54 (S-9) | A6 l.53–60 | m_* = p+B+2, order σ, record ρ | 40–47 | byte-identical |
| CP1_thm4.md:56 (S-11) | A6 l.73–80 | terminal record, h_j, Ẑ_r, PIP̂_{r,j} | 60–67 | byte-identical |
| CP1_thm4.md:58 (S-13) | A6 l.81 | D = N(T+L+5) draws from π_0 | 68 | byte-identical |
| CP1_thm4.md:59 (S-14) | A6 l.866–868 | calibration 𝔠 = (ξ,N,L), 𝔊, 𝖦_T | 738–740 | byte-identical |
| CP1_thm4.md:65 (M2) | A6 l.93–115 | (M2) with (i), (ii) | 80–102 | byte-identical |
| CP1_thm4.md:94 (P5-d), :133 (D-T4-10) | A6 l.766 | definition of ⇒ | 702 | byte-identical |
| CP1_thm4.md:135 (D-T4-10) | A6 l.768–770 | φ_d; N_d(0,Γ) = law of Γ^{1/2}G; "covers a singular Γ" | 703–705 | A-F1: the moments of φ_d (OLD 768) are dropped; the definitions are kept |
| CP1_thm4.md:95 (RC-1), :140 (D-T4-11) | A6 l.904–909 | event of Part 4: B_S^r, compulsory scoring | 771–775 | reworded (glosses dropped); content kept |
| CP1_thm4.md:96 (RC-2) | A6 l.933–938 | Q_N^g, conditional law, Σ(g), pooled Σ(G)/R | 797–802 | reworded; content kept |
| CP1_thm4.md:100 (WC-3) | A6 l.1000 | N ≤ (M−a)/{2(1−a)} ⇒ P(W ≤ a) ≥ 1/2 | 860 | first sentence reworded (R_A F3); the formula is verbatim |
| CP1_thm4.md:100 (WC-3), :142 (D-T4-13) | A6 l.1001 | N ≥ 4(T+1)Mℓ/s² ⇒ ε_B ≤ s | 861 | byte-identical |
| CP1_thm4.md:100, :142 | A6 l.1001–1003 | class-wide evidence probability guarantee | 861–863 | byte-identical |
| CP1_thm4.md:100, :142 | A6 l.1003 | comment "M_n can be very large and the run does not supply it" | 863 | byte-identical |
| CP1_thm4.md:114 (D-T4-3) | A6 l.671–675 | Best model: ≻ is a strict total order on Ω | 616–619 | l.671–672 identical; l.673–675 reflowed (NEW 618–619) |
| CP1_thm4.md:125 (D-T4-6) | A6 l.904–906 | "{S∉Sc} need not be a function of (C,U)" | 771–773 | reworded |
| CP1_thm4.md:126 (D-T4-7) | A6 l.948–951 | S6: guarded call delivers the outputs of the uninterrupted run | 811–814 | byte-identical |
| CP1_thm4.md:140 (D-T4-11) | A6 l.899 | Var(W_*) ≤ V is E(W_*−1)² ≤ V together with E W_* = 1 | 767 | reworded; content kept |
| CP1_thm4.md:141 (D-T4-12) | A6 l.969–972 | the worst-case class, verbatim | 829–832 | byte-identical |
| CP1_thm4.md:146 (PD-T4-1) | A6_thm4.tex l.633 | the false sentence "ε_B ≤ 1 by the definition of ε_*" | 579–582 | **gone**: the case test is now "If ε_B ≤ 1 and ε_B ≤ ε_H …, otherwise ε_* = ε_H", as Lean `epsilonStar`. PD-T4-1 is closed in the paper (the Lean comment can say "fixed in A6 NEW 579–582") |
| CP1_thm4.md:147 (PD-T4-2) | A6_thm4.tex l.135 vs l.904–908 | scoring (S5) "deterministic" vs the event of Part 4 | l.135 → 122–123; l.904–908 → 771–774 | **fixed**: l.135 now says "The compulsory scoring of the start draws and the independence proposals (S5) is a deterministic function of the results" |
| CP1_thm4.md:148 (PD-T4-3) | A6 l.773–860 | `A6:lemG` (G2)/(G4) + Steps A–E | 707–732 | **removed** (A-F1): `A6:lemG` NEW 707–720, `A6:lemGauss` NEW 722–732 |
| CP1_thm4.md:148, :192 | A6 l.757–758 | uniform L² bound ("finitely many values" and E|Ṽ_N|² ≤ T(M−1)+8p(T+1)M) | 693–694 | reworded, **kept** (the hypotheses of `A6:lemGauss` are kept in A and A-F1; dropping them is commit B / R4, held) |
| CP1_thm4.md:155 | A6 l.393 | "No rate of mixing is used" (justifies "no mixing rate is used or claimed") | — (deleted) | **removed** (Z2, U5). It stood after the proof of Lemma 5 (OLD 391 `\end{proof}`); NEW 362 is that `\end{proof}`. The fact it states is still visible at `A6:lem5` NEW 359 ("for t<T, q K = q (Lemma 3)") and in Lemma 3 (NEW 274–301) |
| GlueKernel.lean:11 | A6_thm4.tex l.298–326 | Lemma `A6:lem3` | 274–301 |  |
| GlueKernel.lean:11 | l.327–351 | Lemma `A6:lem4` | 302–326 |  |
| GlueStreams.lean:5 | §A.7.12 "Spaces" l.865–869 | `\paragraph{Spaces.}` incl. trailing blank | 737–741 | byte-identical |
| GlueStreams.lean:5 | Lemma `A6:lem12` l.870–888 | Lemma 12 with proof | 742–758 | statement byte-identical; proof reworded (NEW 750–758) |
| GlueStreams.lean:5 | "Parts 1–4" l.889–910 | Parts 1–4 and "The event of Part 4" | 759–776 | reworded |
| GlueStreams.lean:13, :154 | l.900–908 | conditional-expectation sentence and "event of Part 4" (the event paragraph itself is OLD 904–909) | 768–774 (event paragraph 771–775) | reworded |
| GlueStreams.lean:103 | l.896–898 | bounds 0 ≤ PIP̂ ≤ 1, boundedness of the integrands | 765–767 | reworded |
| ReversibilityCore.lean:7 | l.40–61 | Lemma `A6:lem0` and the rounds/records paragraph | 27–48 | byte-identical |
| ReversibilityCore.lean:8 | l.174–193 | proof of Lemma `A6:lem0` | 160–176 | wording; D_0 display inline (same formula) |
| ReversibilityCore.lean:9 | l.296–350 | Section `A6:inv`: Lemmas 3 and 4 | 272–325 | wording in proofs (NEW 272–326 is the whole subsection) |
| WorstCaseCore.lean:6 | §A.7.14 (lines 963–1003) | the worst case | 825–863 | OLD 966 introductory sentence deleted; consequences first sentence reworded (F3) |

The other Lean-side documents (`Lean/tasks/THM4/THEORY_HANDOFF.md`, `WAVE4_ASSEMBLY.md`, `STATUS.md`, `PLAN.md`, `BRIEF.md`) also carry OLD A6 line numbers (the first is the copy of the lock list this memo refreshes). They are not listed here; §1 and Appendix A convert them.

## 5. Open points

- **R_AF1 N1 (not applied).** The intro (NEW 8–12) lists four Durrett items but A6 also cites Example 4.1.7 in Lemma 1(b) (NEW 210) as a "see" pointer. A one-line fix adds no line.
- **R_AF1 N2 (not applied).** The proof of `A6:lemGauss` (NEW 728–732) does not say that "finitely many values" and sup E|Y_N|² ≤ C_2 are no longer used, while Step 5 (NEW 693–694) and "Pooled" (NEW 697–699) still verify them. R4 (commit B) removes both the hypotheses and those sentences; PLAN says Lean 0.
- **The symbol note** "(The symbol Γ of a normal covariance matrix is not related to the functionals Γ_s …)" is still at NEW 705 (U9's notes and R_AF1 N3 say it was dropped; the file has it). The note "(The symbol H_S of the score is not used again.)" is at NEW 370 (restored by R_A N4).
- **Commit B.** R1 changes the display `A6:e-exb` and the proof of Lemma 9(b)(c); R2 merges the tail events of `A6:e-tail`; R3 reorders the random-calibration paragraphs (heads stay); R4 as above. If B is applied, Table 1 and Appendix A must be regenerated.

## Appendix A. Offset table (identical blocks)

For an OLD line inside one of these blocks, NEW = OLD + offset. Blocks are runs of at least three identical non-blank lines with the same offset; shorter runs and reworded lines are not listed, so a line that is not in a block must be looked up in §1 or §2.3.

| OLD lines | NEW lines | NEW − OLD |
|---|---|---:|
| 4–7 | 3–6 | -1 |
| 19–22 | 14–17 | -5 |
| 40–124 | 27–111 | -13 |
| 131–134 | 118–121 | -13 |
| 146–160 | 132–146 | -14 |
| 169–176 | 155–162 | -14 |
| 186–188 | 169–171 | -17 |
| 191–222 | 174–205 | -17 |
| 241–245 | 219–223 | -22 |
| 249–252 | 227–230 | -22 |
| 259–283 | 236–260 | -23 |
| 290–304 | 266–280 | -24 |
| 309–316 | 285–292 | -24 |
| 321–338 | 296–313 | -25 |
| 347–363 | 322–338 | -25 |
| 370–387 | 341–358 | -29 |
| 395–400 | 364–369 | -31 |
| 404–433 | 372–401 | -32 |
| 435–464 | 403–432 | -32 |
| 468–478 | 434–444 | -34 |
| 489–493 | 452–456 | -37 |
| 503–524 | 463–484 | -40 |
| 546–548 | 503–505 | -43 |
| 562–568 | 518–524 | -44 |
| 580–601 | 534–555 | -46 |
| 613–617 | 563–567 | -50 |
| 625–631 | 572–578 | -53 |
| 646–649 | 592–595 | -54 |
| 653–663 | 598–608 | -55 |
| 666–672 | 611–617 | -55 |
| 683–686 | 626–629 | -57 |
| 702–704 | 643–645 | -59 |
| 708–711 | 649–652 | -59 |
| 716–719 | 656–659 | -60 |
| 729–736 | 668–675 | -61 |
| 742–744 | 680–682 | -62 |
| 753–755 | 689–691 | -64 |
| 786–790 | 712–716 | -74 |
| 813–821 | 720–728 | -93 |
| 860–879 | 732–751 | -128 |
| 893–895 | 762–764 | -131 |
| 920–922 | 785–787 | -135 |
| 940–943 | 804–807 | -136 |
| 948–953 | 811–816 | -137 |
| 957–959 | 820–822 | -137 |
| 968–980 | 828–840 | -140 |
| 982–985 | 842–845 | -140 |
| 987–999 | 847–859 | -140 |
| 1001–1003 | 861–863 | -140 |

## Appendix B. Re-running the numbers

```
git show 757c3eab:Manuscript/jrssb_draft/appendix/A6_thm4.tex | grep -nF '\label{'   # OLD labels
git show 545ac9ba:Manuscript/jrssb_draft/appendix/A6_thm4.tex | grep -nF '\label{'   # A
git show 0710e3b5:Manuscript/jrssb_draft/appendix/A6_thm4.tex | grep -nF '\label{'   # NEW
git show origin/lean/thm4:Lean/CP1_thm4.md | grep -nE 'A6[^|]{0,40}l\.[0-9]|A6:[0-9]'
git ls-tree -r --name-only origin/lean/thm4 Lean/SmcBvs/Thm4 | xargs -I{} git show origin/lean/thm4:{} | grep -nE 'A6_thm4|l\.[0-9]|lines [0-9]'
```

