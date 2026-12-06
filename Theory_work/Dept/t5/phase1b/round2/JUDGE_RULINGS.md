IMPORTANT: 0  NITPICK: 1

# Theorem 5, phase 1 (restart in the adopted form), round 2: Judge rulings (fix-check)

Judge: Fable 5.2 (Claude Work), 2026-12-06. Same seat as round 1.

**Read.** `round2/MERGED.md` (d14f7faa, in full), `round2/BRIEF_COUNCIL.md`, `REVIEW_CF.md`, `REVIEW_CA.md`,
`REVIEW_CN.md`; `round1/JUDGE_RULINGS.md`; `Theory_work/LEDGER.md` on main 94038817 (rows L-34 to L-42 and their
statuses). Not read: `round2/DRAFT_A.md`, `round2/DRAFT_F.md`.

**Verdict.** All five approved items are resolved. One leftover tag from J1-3 remains (CA2-1): a nitpick, applied
as worded in the final file, with no further council round. Nothing in this round breaks a theorem. Phase 1 can go
to the Haiku ledger check and to the owner.

---

## 1. Fix-check of J1-1 to J1-5

| Item | Ruling | What I verified in `MERGED.md` |
|---|---|---|
| **J1-1** N5-d: two definition rows, label, release gate | **RESOLVED** | Row N5-d is gone. N5-d1 (L-37) and N5-d2 (L-38) carry the ruled texts and the conformance cell "No: not implemented at `method-v3.1.1-listpip`." (§3.2). The shipped and the augmented method are defined, with the sentence on which result is about which (§1). The label is verbatim with C2(ii) and with SP-1 (§2.2, §2.4). RG-5 is its own section with the six items, the four checks and the six additions (§7). The carrying options and the pending-status wording are deleted (no occurrence left). Use maps say N5-d1 for C2(ii) and N5-d2 for SP-1. |
| **J1-2** definitions exact and total | **RESOLVED** | Candidates: the list $\mathcal C_H$, fixed before any score of check (H); "of the data and of the run's outputs at the time it runs". $K=\min(p,\lfloor n/2\rfloor)$, at most $K(K+1)/2$ models, and SP-1 states $K\ge\min(p,k'_{\rm fix})$. $\tau_j(F)$ replaces the $\lvert t\rvert$-statistic; the totality paragraph of §2.4 is correct (eligibility gives a positive definite $G_F$; the two forms agree; no residual variance enters, so $y=x_1$ is covered). Prefixes $1,\dots,k$. Eligibility exact under (I1); the numerical rule is a line of RG-5. |
| **J1-3** Theorem C2 | **RESOLVED**, with one leftover tag (N2-1 below) | Check (H) and C2 (i), (i′), (ii) and the converse are the ruled texts, word for word. Only (ii) carries the label. Old note (ii) is deleted; notes (iii) to (v) attach to (ii). §4.6 is split the same way, and each part's proof is right. The use map of §3.1 says that Lemma C and C2(i) use no A5, no (IN) and no engine row. §4.5 still tags L-11 on (C.1): see CA2-1. |
| **J1-4** probability forms | **RESOLVED** | The two sentences are in the launch convention. The display of Corollary S and its $K_\varepsilon r_n$ form are the ruled text, and §4.7 proves that form. The reading of T(1) is the ruled sentence. Every remaining "with probability tending to one" is a data event (Lemma D, Lemma C, the good event, retention of one column, the counterexample). |
| **J1-5** sharpness | **RESOLVED** | §0(a), note (i) of C2 (verbatim), the last row of the reconciliation table and the paragraph after the counterexample carry the ruled texts. "Cannot be lowered", "cannot be dropped" and "the term $\sqrt2$ is exact" no longer occur. The constant stays $\sqrt{2u}+\sqrt2$. |

**Nitpicks of round 1 (N1-1 to N1-7).** Applied as worded; I checked each against the change table.

**Additions beyond the rulings** (listed by Council-Fable: candidates fixed after the applicable searches;
duplicates are one candidate; the test adds no model to the list; data-only events keep their data-law meaning;
T(2) as error events; no claim in (i′) for a search that stops at its move limit). I checked each. None changes a
statement and none conflicts with a row text. Accepted.

### The council's one remark

| Remark | Seat | Ruling | What I verified |
|---|---|---|---|
| CA2-1 | minor (with J1-3 marked NOT FIXED) | **NITPICK, sustained** (N2-1) | The seat is right on the fact. (C.1) and (C.2) are algebra on the score formula of `THM4.md` §1.3; they need no exactness of any computation. So Lemma C does not use L-11, and the §4.5 heading and closing list contradict the use map of §3.1 and §4.6. It is a tag in a sketch: no statement, hypothesis or proof step changes, and the seat itself says C2 and its proof stand as written. That is why J1-3 is ruled resolved and this is a nitpick, not a round-3 item. |

### N2-1 (CA2-1): exact edits, applied in the final file

1. §4.5, heading of (C.1): "(any data; from `THM4.md` §1.3; L-11)" becomes "(any data; algebra on the score
   formula of `THM4.md` §1.3; no row)".
2. §4.5, closing list: delete ", L-11 (C.1)". After "A5 is not used." add "(C.1) and (C.2) are identities of the
   score formula and use no row." "**Not used:** Theorem 2, $C_{\rm sel}$, any property of the sampler." becomes
   "**Not used:** Theorem 2, $C_{\rm sel}$, any Theorem 4 row (L-11 to L-27), any property of the sampler."
3. §3.1, row "Exact arithmetic": "Used by" becomes "every statement about a run (marks, kernels, scores, order
   $\succ$); row N5-f; the eligibility and ranking comparisons of the augmented definitions"; "Where" becomes
   "P0, T4, C2(i′), C2(ii), SP-1".
4. §3.1, under the table, add: "'All' means every statement about a run. Lemma D, Lemma C and C2(i) are
   statements about the data and the posterior and use no Theorem 4 row."

The council does not re-check N2-1. The Haiku check, or I on request, can confirm the four edits by diff.

---

## 2. Ledger rulings

No row statement changes. Nothing is marked REVISIT. Theorem 4's rows are untouched.

| Row | Ruling | Exact status text |
|---|---|---|
| **L-37** (N5-d1) | J1-1 and J1-2 are resolved, so the row passes its test as a definition. D-1 is still the owner's. | "passed as a definition; conformance at tag method-v3.1.1-listpip: No, not implemented; kept, removed or re-tested by owner decision D-1" |
| **L-38** (N5-d2) | Same. | "passed as a definition; conformance at tag method-v3.1.1-listpip: No, not implemented; kept, removed or re-tested by owner decision D-1; removed if the owner drops PathSearch" |
| **L-40** (N5-f) | J1-3 is resolved, C2(i′) is in the file and tagged, and Council-Astra and Council-Neon confirmed the lines (`REVIEW_CA.md`, `REVIEW_CN.md`). It does not wait on the owner. | "passed" |

**L-40, Test cell.** Replace "read by Council-Fable and the judge, the other two seats to confirm in round 2" by
"read by the three council seats and the judge". The rest of the Test text is unchanged.

**Evidence cells of L-37, L-38, L-40.** Add "T5 phase 1b R2 JUDGE_RULINGS.md (`dept/theory-t5`, commit of this
file)"; for L-40 also "T5 phase 1b R2 REVIEW_CA.md, REVIEW_CN.md (line confirmations)".

**All other Theorem 5 rows** (L-34, L-35, L-36, L-39, L-41, L-42) keep their status: passed (L-42: "passed;
removed if the owner drops PathSearch").

**What D-1 does to L-37 and L-38.**
- **(a)** The status above stands. The owner's signature is what accepts "passed as a definition, conformance: No"
  as these rows' passed test. Implementation stays with RG-5.
- **(b)** The manager moves L-37, L-38 and L-42 to "Removed rows" with the note "removed by owner decision D-1(b);
  return through phase 1 when the code exists". C2(ii) with its notes, SP-1 and §7 leave the theorem file.
- **(c)** The status of L-37 and L-38 becomes "not yet verified: awaiting the code read at the implementing tag".
  Phase 1 stays open, and I rule the rows again, with a new Test text, when that read exists.

**Final-file edits that follow from this section** (mechanical, with N2-1): the status lines of L-37, L-38 and
L-40 in §3.2; the Test text of L-40; delete §6.3 item 6 (the confirmations are in).

---

## 3. Phase-1 safe-stop check

| Condition (protocol, "Safe stop", phase 1) | Holds? | Basis |
|---|---|---|
| The judge rules every approved issue resolved | **Yes** | J1-1 to J1-5 resolved (section 1). N2-1 is a leftover tag, applied as worded in the final file. |
| Nothing theorem-breaking in the last round | **Yes** | No seat raised one. I found none in the changed text or in the additions. |
| Every assumption has a passed test recorded in the ledger | **Yes for 26 of 28 rows; for L-37 and L-38 it depends on D-1** | Passed: L-01 to L-07, L-11 to L-15, L-17, L-22 to L-27 (as given) and L-34, L-35, L-36, L-39, L-40, L-41, L-42. L-37 and L-38 are passed only as definitions, with conformance "No". |
| The sketch uses every assumption | **Yes** | Checked row by row against §4: L-34 (T5, S), L-35 (SP-0), L-36 (V), L-37 (C2(ii)), L-38 (SP-1), L-39 (T∞, V), L-40 (C2(i′)), L-41 (Lemma C, C2(ii)), L-42 (SP-1); L-01 to L-04, L-06, L-07 (Lemma D, Lemma C), L-05 through (IN); L-11 to L-15, L-17 (P0), L-22 to L-26 (T1 to T4), L-27 (G). After N2-1 no row is tagged where it is not used. |
| The Haiku ledger check is clean | Not yet run | It comes after this ruling, on the final file. |
| The owner approves | Not yet | See section 4. |

**What D-1 means for the third condition, exactly.**
- Under **(a)**: it holds, in the sense the owner then accepts. A passed L-37 or L-38 says the augmented method is
  well defined. It does not say that an engine performs it. No test of that exists.
- Under **(b)**: it holds without qualification. L-37, L-38 and L-42 are gone, and every remaining row is passed
  by code read at the tag or by literature.
- Under **(c)**: it does not hold. Phase 1 stays open until the searches exist and are read.

**Verdict.** On the judge's side phase 1 is at safe stop under D-1(a) or D-1(b). What remains: the final file
with N2-1 and the status edits, the Haiku check, and the owner's decisions and approval. Rounds used: 2 of 5.

---

## 4. Owner decisions at signature

1. **D-1: what is signed about the augmented method.**
   - (a) Sign C2(ii) and SP-1 as statements about the augmented method, with the label and RG-5.
   - (b) Sign only what holds for the shipped engine: Theorem T, C1, C2(i), C2(i′), Corollary G, Corollary S in
     case SP-0, Corollary V.
   - (c) Have the searches written first; phase 1 stays open.
   **Recommendation: (a).** It is the form already adopted (the adopted proposal listed the searches as new code
   with conformance at the new tag), now with an honest status. Phase 2 proves C2(ii) and SP-1 from the
   definitions; no proof step depends on an implementation. If the owner does not want a signed statement about
   code that does not exist, (b) is clean and loses only the best-model certificate and SP-1.

2. **The cap $u$ of check (H).** $u=12,16,20$ give $C_{\rm cert}=6.31,\ 7.07,\ 7.74$ and at most
   $4{,}096,\ 65{,}536,\ 1{,}048{,}576$ scores per closure. A pass at the truth needs $u\ge s_0$ (10 in S1). The
   comparison $C_{\rm cert}/\varphi<C_{\rm sel}$ holds on both study designs for every cap up to 225. The choice
   changes one printed number and no row text. **Recommendation: $u=16$.**
   Under D-1(b) the cap still enters C2(i) and (i′).

3. **Where the added searches run** (only under D-1(a) or (c)).
   - (i) Inside the guarded call: new engine tag; every Route-F conformance line read again at that tag; a run can
     stop at a new checkpoint and return nothing; new fits for every changed field.
   - (ii) Post-processing of a completed fit: the sampler outputs stay bit-identical and no Theorem 4 evidence is
     touched; it needs the full top store in each archive (the S1/S2 records keep the top 50, so those need
     replays).
   **Recommendation from the theory side: (ii).** The theorem covers both. The cost side is HQ's and the owner's.

4. **Whether PathSearch is written at all.** If dropped: L-38, L-42 and SP-1 leave; Corollary S stays for the
   shipped engine in case SP-0; C2 is not affected. SP-1 is the only sketch not checked line by line, with a
   window of 11,810 nulls and a constant near $1.3\times10^4$ at S1's values. **No recommendation;** it is a
   product choice.
