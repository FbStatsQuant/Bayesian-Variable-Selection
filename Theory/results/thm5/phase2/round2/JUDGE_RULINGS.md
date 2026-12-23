IMPORTANT: 0  NITPICK: 1

# Theorem 5, phase 2, round 2: Judge rulings

Judge: Fable 5.2, 2026-12-06. Same seat as phase 1 and phase 2 round 1.

**Read.** `phase2/round2/MERGED.md` (75026343; header, §4.0 to §10 in full; §1 to §3 by comparison),
`BRIEF_COUNCIL.md`, `PACKAGE.md`, `REVIEW_CF.md`, `REVIEW_CA.md`, `REVIEW_CN.md`; my `round1/JUDGE_RULINGS.md`;
`Theory_work/LEDGER.md` on main 7d19f9f4; `THM4.md` Lemma 1(b), (C4), Lemma 12; `Theory_work/Dept/t2/THM2.md` §1.2
(main); `Docs/HQ/THEORY_PROTOCOL.md` "Phases", "Safe stop", "Assumption ledger". Not read: `DRAFT_A.md`, `DRAFT_F.md`.

**Counts.** Round-1 items: 12 closed (J5-1, J5-2, N5-1 to N5-10), 0 open. Council remarks this round: 0. New items:
0 IMPORTANT, 1 NITPICK (N6-1, three words, applied in the final file). No round 3.

**Verdict.** The proof is complete and correct. On my side phase 2 is at safe stop, after 2 of 4 rounds. The Haiku
ledger check and the owner's signature remain.

---

## 1. What I checked myself

- **Frozen text.** §1 to §3 of round 2 against round 1: byte-identical, 28,441 bytes, sha256 `b3b0ed36…f58d` (the
  extract from `## 1. Setting` up to, not including, `## 4. Proof`). Round 1 was compared with the signed
  `phase1b/PROPOSAL_FINAL.md` in my round-1 ruling: only the four owner substitutions.
- **Everything else.** The full diff of §4 to §10 between the rounds (34 changed places). Every change is a ruled
  item. I found no change outside the rulings.
- **Lemma M (J5-1).** Statement, proof and use list against the ruled text; `THM4.md` Lemma 1(b) asks exactly
  independence of $X$ and $Y$ and a bounded product-measurable $g$; every use in §4.2 and §4.8.
- **Lemma C (J5-2).** I re-derived each inequality of (C.4) to (C.9) and matched it to a test of the list in (C.10).
- **Ledger.** The 26 rows of §3 against main 7d19f9f4: statement and status equal in every row. Between e6f6ef91
  (cited in §3) and 7d19f9f4 the statement, Test, Evidence and Status cells of these rows did not change; only
  "Theorems using it" changed, in 5 rows, for another corollary.
- **Input (IN).** `THM2.md` §1.2 (final proof on main) contains the three displays that §1 quotes, with the same
  index clause.

---

## 2. Round-1 items

| Item | Ruling | Basis (location) |
|---|---|---|
| **J5-1** Lemma M | **CLOSED** | (R-B), (R-C) stated before the lemma. One island; $g$ nonnegative or bounded by $k(d)$; (a), (b). Independence of $U^r$ from (data, outcome) derived from (R-C) on rectangles, for one stream only. Bounded $g$ by `THM4.md` Lemma 1(b); $g\ge0$ by truncation and monotone convergence; signed $g$ by $g^\pm$. $\mathbf 1_{J_n}$ a function of (data, outcome). Joint measurability on countably many Borel pieces, then the induction of Lemma 12. Use list complete. "The data are generated before any stream" is gone (§4.0; §9 item 1). |
| **J5-2** Lemma C, $n_C$ | **CLOSED** | $n_C\ge\max\{n_D,n_\beta,2(s+u)\}$; remainders bounded by the deterministic $d_n^*$, $q_n^*$ through (f); $\ell_n$, $\epsilon_n$ through (g); (A1) marked "for $n\ge n_\beta$ (L-07(b))"; probability bound "for $n\ge n_C$"; guard in (C.4)(d); the two added parentheses in (C.5), (C.8); §9 item 6. The three groups of tests in (C.10) cover every marked inequality; none is missing. $C_{\rm cert}(16)=5\sqrt2$ and the strict inequality are unchanged. |
| N5-1 to N5-10 | **CLOSED** (10 of 10) | Applied as worded. N5-3: note (i) lies in §2, which is byte-identical, so it is word for word. N5-7: no row added. |
| Reading (R-B), Borel | Recorded as a reading | §4.0 and §9 item 1. |
| Reading (R-C), per-island stream | Recorded as a reading, in the ruled form | §4.0: "The joint law of the $R$ streams is left free and may depend on the data." §9 item 1 says the vector form is not used and not adopted. I searched §4: several islands enter only through Lemma M(b). |
| CF-3 | Open sharpening, statement unchanged | §5 and §9 item 7. |

The details of the check of (C.10):

| Step | Needs | Test |
|---|---|---|
| (C.4)(b) | $(n-1)(1+\epsilon_n)\le2n$ | $E_n^*\le\tfrac12$ |
| (C.4)(d) | $2\log(2s2^s(u+1))+2\log\log n\le u\log n$ | group 1, last test |
| (C.4)(e) | $\sqrt n\log n\le n$; $n/(n-1)\le2$ | $\log n\le\sqrt n$; $n\ge3$ |
| (C.4)(f) | $(s+u)\epsilon_n\le\varphi^2/2$; $(n-1)\varphi^2/2\ge1$ | group 1 |
| (C.5), (C.6) | $(n-1)\lambda_n\ge1$; $n\ge3$, $\lambda_n\le1$ | (f); group 1 |
| (A1) | onset of A7′(b) | $n_C\ge n_\beta$ |
| Feasibility | $\lvert S\rvert+1\le s+u\le\lfloor n/2\rfloor$ | $n_C\ge2(s+u)$ |
| (C.8) | $\ell_n\ge1$; $\varphi C_\beta\epsilon_1+\varrho_n\le\eta_0/2$; gain factor; $\eta_0\ell_n/(2\sqrt2)>1$ | group 2, tests 1 to 4, with $\epsilon_1\le a_n^*$, $\varrho_n\le q_n^*$, $\epsilon_2\le b_n^*$ |
| (C.9) | $\tau_n+\varrho_n\le\tfrac12\lvert\alpha_{j^*}\rvert$; $\epsilon_d\le1$; $2\tau_n\le\log n$; $\sqrt n\log n+3c_y\le n$; $(\log n)^2\le n$; gain above price | group 3, tests 1 to 7 |

$\epsilon_1\le a_n^*$ holds because $1-\epsilon_1$ decreases in $\epsilon_n$ while its first factor is positive, which
group 1 gives. Every test is between deterministic sequences and holds from some index on.

---

## 3. CF's two deviations

**Deviation 1: Lemma M(a) asks the bound only at delivered calibrations. ACCEPT; no edit.**
The ruled text said "for every valid $d$ and every $c$". The merged text says "for every valid $d$ and delivered
$c$". On $J_n$ the calibration is delivered, so $\mathbb E_0g=\bar g(X)\le h(X)$ there. The hypothesis is weaker and
the conclusion is the same. It is also the right form: Theorem T is stated "for every valid data set, every frozen
calibration", and at the outcome $\partial$ there is no run and no bound to ask for.

**Deviation 2: (C.4)(d) drops "On $\mathcal E_n$" before "define". No step breaks; restore the words (N6-1).**
- *Why nothing breaks.* (d) is used only inside $\mathcal G_n\subseteq\mathcal E_n$. $\mathcal E_n$ is an event of the
  design, so the conditional union bound is integrated over it and the term $2/\log n$ of $P(\mathcal G_n^c)$ stands.
- *Why the words go back.* Off $\mathcal E_n$ a true column can have zero sample variance. Then $x_j$ and
  $\mu=X_{S_0}t$ of (C.3) ("With all columns retained") are not defined, and the vectors of (d) are built from them.
  With the words, every object of (d) is defined where it is used.
- **N6-1 (NITPICK; exact fix; applied in the final file, no council round).** §4.5, (C.4)(d): replace
  "Define $h_{S,j}:=(I-P_S)x_j/\|(I-P_S)x_j\|$ when" by
  "On $\mathcal E_n$ define $h_{S,j}:=(I-P_S)x_j/\|(I-P_S)x_j\|$ when". Nothing else in the sentence changes. This is
  the round-1 sentence, which the council read, with the guard of J5-2 item 5. In the file the sentence wraps: the
  word to replace is the "Define" that ends line 629 of `round2/MERGED.md`.

---

## 4. Ledger

**None.** No row statement, Test, Evidence or Status changes. No row is added. Nothing is marked REVISIT. Theorem 4
rows are untouched. The two readings stay in the theorem file (§4.0 and §9 item 1), as (M2) does in Theorem 4.

Two points, so that the Haiku check and the manager need no further ruling:
- *Users column.* At the owner's signature the manager may replace "Theorem 5 (phase 1, proposed)" by "Theorem 5" in
  the "Theorems using it" cell of the 26 rows, keeping the qualifiers that follow it. This is bookkeeping, not a row
  change, and marks nothing REVISIT.
- *L-37.* Its "Used in" cell is "C2(ii)". Corollary G cites N5-d1 only to carry the statement about the augmented
  method, which is C2(ii), to the guarded call. That is within "C2(ii)". No change to §3 or to the ledger.

---

## 5. Safe-stop check (protocol, "Safe stop", phase 2)

| Condition | Holds? | Basis |
|---|---|---|
| The judge rules every approved issue resolved | **Yes** | J5-1 and J5-2 closed; ten nitpicks applied. Three seats and my own check agree. |
| Every step complete; every lemma proved, an input from another theorem, or a verified citation | **Yes** | See the list below. §7 has no sketch left. |
| The statement is unchanged from phase 1 | **Yes** | §1 to §3 byte-identical to round 1; round 1 equal to the signed proposal up to the four owner substitutions. Constants unchanged. |
| The Haiku ledger check is clean | Not yet run | On the final file (section 7). |
| The owner signs | Not yet | |

*Status of every lemma.*
- **Proved in the file:** Lemma M; Lemmas 4.1 to 4.3; Theorem T parts 1 to 5 and the large-sample readings; C1(a),
  (b); Corollary G; Lemma D; Lemma C (C.1) to (C.10); C2 (i), (i′), (ii) and the converse; Corollary S (SP-0);
  Corollary V with its three sufficient conditions; (E1) to (E7); Proposition X.
- **Inputs from other theorems:** Theorem 4 (`THM4.md`: Lemmas 0, 1(b), 1(c), 2 (P2), 3, 4(a), 5, 6(a), 6(c), 12,
  (C4), parts 1 and 2); Theorem 2(b) with Corollary 1, as (IN) only (`THM2.md` §1.2).
- **Verified citations:** V-1, V-2, V-3 (Lemma D only; `phase1b/round1/CITE_VERIFY.md`). No new citation.

**Pause check.** No seat disputes that the statement is true. No cap is reached (round 2 of 4). No empirical
threshold is involved in phase 2. No pause.

**Is the proof complete and correct, ready to become the final theorem file? Yes**, with N6-1 and the editorial
edits of section 6. None of them touches §1 to §3 or a proof step, so no further council round is needed.

---

## 6. The final file

`Theory_work/Dept/t5/THM5.md` = `phase2/round2/MERGED.md` with exactly these edits.

1. **Header (lines 1 to 51).** Delete the title, the first paragraph, "Read for the merge", "## Merge notes" with
   its table, and "## Round-2 fixes: where each item is" with its table. Keep, word for word, the paragraph
   "**Deletions and substitutions made to the signed text (owner's choices of 2026-12-06), and nothing else.**" with
   its four items. In their place write a title and a status paragraph that states:
   - final proof; phase 2 safe stop (judge, round 2 of 4); awaiting the owner's signature;
   - statement and assumptions as signed in phase 1 (`phase1b/PROPOSAL_FINAL.md`), with the four owner choices;
   - ledger texts verbatim from `Theory_work/LEDGER.md` (main e6f6ef91; the 26 rows unchanged at the commit of the
     Haiku check, named there);
   - constants unchanged, $C_{\rm cert}(16)=5\sqrt2$;
   - "Two readings of the signed text, (R-B) and (R-C), ruled readings and not changes, are in §4.0 and §9 item 1";
   - "C2(ii) is about the augmented method (row L-37); no released engine implements it; release gate RG-5 (§6) is
     not started";
   - records: `phase1b/`, `phase2/round1/`, `phase2/round2/`; section list (§1 to §10) as in the present first
     paragraph.
2. **§1 to §3.** No edit. They must stay byte-identical (sha256 above).
3. **§4.5, (C.4)(d).** N6-1.
4. **§8 item 15.** Delete "(N5-2)". It is a judge label and reads like a row name (N5-a to N5-f are rows).
5. **§9 item 2.** Replace "(settled in the merge notes: Prover-A's draft keeps the sketch's asymptotic forms, which
   are also correct)" by "(the sketch's asymptotic forms are also correct)". The merge notes are no longer in the
   file. The quoted text wraps over lines 989 to 990 of `round2/MERGED.md`.
6. **§10, first list.** After "used only as (IN)." add "Final proof: `Theory_work/Dept/t2/THM2.md`; its §1.2 has
   the three displays quoted in §1."
7. **Nothing else.** The credits "(from Prover-A)" in §8 and the two remarks naming Prover-A's form in (C.9) and
   §4.8 may stay. §6 (RG-5), §7, §9 items 1 and 3 to 7, and §10 otherwise stay as they are.

The round files stay in `phase2/round1/` and `phase2/round2/` as the record.

---

## 7. What the Haiku ledger check must cover

Run it on `THM5.md` against `Theory_work/LEDGER.md` at the current main commit, and name that commit in the report.

1. **Rows, word for word.** For each of the 26 rows of §3 (L-01 to L-07, L-11 to L-15, L-17, L-22 to L-27, L-34 to
   L-37, L-39 to L-41): the exact statement equals the ledger's, and the status cell equals the ledger's. L-37 must
   read "passed as a definition; conformance at tag method-v3.1.1-listpip: No, not implemented; kept by owner
   decision D-1(a), 2026-12-06 (…)". Every other row must read "passed".
2. **Tags.** Every tag L-xx in the file is one of these 26, or L-38 or L-42. Every alias in §4 to §10 maps to a row
   of §3: A1 to A7′ = L-01 to L-07; (I1) to (I5) = L-11 to L-15; (S1) to (S6) = L-22 to L-27; N5-a, N5-b, N5-c,
   N5-d1, N5-e, N5-f = L-34, L-35, L-36, L-37, L-39, L-40; A7′$^u$(a) = L-41.
3. **Withdrawn rows.** L-38 and L-42 are under "Removed rows" as WITHDRAWN and appear in the file only in the
   header item 2 and in the first paragraph of §3, as withdrawn. "PathSearch" and "SP-1" appear only in the header.
   These mentions are not citations. No other removed row (L-16, L-18 to L-21) is cited.
4. **Users.** Every active row whose "Theorems using it" names Theorem 5 is one of the 26, and each of the 26 is
   named there and is used in §4 at the places its "Used in" cell lists.
5. **Frozen text.** §1 to §3 of `THM5.md` are byte-identical to `phase2/round2/MERGED.md` (sha256 `b3b0ed36…f58d` for
   the extract defined in section 1). §1 to §2 differ from `phase1b/PROPOSAL_FINAL.md` only by the four items of
   the header.
6. **Edits.** Outside the header, `THM5.md` differs from `round2/MERGED.md` only by items 3 to 6 of section 6.
7. **Pointers** (report, do not count as a ledger failure): the citations V-1 to V-3 match `CITE_VERIFY.md` in
   number and page; the items of `THM4.md` and `THM2.md` named in §10 exist.

Clean means items 1 to 6 pass.

---

## 8. For the owner's signature

Nothing here is a decision; these are the points the signature covers.
1. **Two readings** of the signed text, in §4.0 and §9 item 1: (R-B) the partition, the graph and the calibration
   stage are Borel functions; (R-C) the Theorem 4 rows are read at every valid data set, and each island's final
   stream is iid $U[0,1)$ given the data and the calibration outcome. The joint law of the $R$ streams is left free.
2. **C2(ii)** is a statement about the augmented method (row L-37, a definition). No released engine implements
   check (H) with its closure. It certifies no fit until RG-5 passes; RG-5 is not started.
3. **Open, recorded and not claimed:** whether the term $\sqrt{2u}$ in $C_{\rm cert}$ is needed; the sharpening at
   $s=1$ (C2(ii) asks more than it needs there).
4. **Inputs:** Theorem 4 and Theorem 2(b) with Corollary 1, in their final files.
