# Theorem 3 (misspecification, Thm M) and Corollary 2 (many candidates, Cor M1), phase 1, round 2: MERGED

Prover-F, 2026-12-06. Unified text of `round2/DRAFT_F.md` (`dept/theory-t3` `bba8621e`) and `round2/DRAFT_A.md`
(`2cac4f04`). Round 2 is a fix-check. Base text: `round1/MERGED.md` (`63a5fe9a`). Applied: `round1/JUDGE_RULINGS.md`
(`15d95423`; J1-1, J1-2, the rulings on J-1, J-2, J-3, and N-1 … N-14), as packaged in `round1/PACKAGE.md`, with the
texts of the ruling word for word. No new mathematics. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`. Paths are relative to
`Theory_work/` unless they start with `Docs/` or `Lean/`.
[LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md`. The current lock is v1.2 (main `d7c14db3`; LF-normalised sha256, first
16 hex digits, `10a7c7d50a8d9b63`). Against v1.1 (`750278434503e4d0`; the copy on this branch) it changes Thm D and
Cor M1(i) only (the model-size clause of the signed Theorem 1), with their plain-English sentences and the change
history; A8, Thm M and Cor M1(ii) are the same in both (checked by diff). So "[LS]" without a version is true of
both; where the two differ the version is named.
[PM] = `Dept/wave2/M/PROOF.md` (`92a063a7dd52b1b4`; the proof of record of Thm M and Cor M1; line numbers below are of
this pin). [PD] = `Dept/wave2/D/PROOF.md` (`917441014785cc60`). [D12] = `Wave3/W3-DIST/lemmas/DIST12.md`
(`111c31af7990b881`). The three hashes were recomputed here and equal the pins of Corollary 3.
[T1] = `Dept/t1/phase1/PROPOSAL_FINAL.md` (branch `dept/theory-t1`, `a7782099`; phase-1 final of Theorem 1. Its
phase 1 was signed at `c3642ff0`, where only the status line of the file changed; checked by diff).
Theorem 1 + Corollary 2(i) are signed in final form: [T1F] = `Dept/t1/THM1.md` (main `330e884d`; signature recorded
in `Wave3/HQ_DECISIONS.md`, `82dfc41c`). Its Part A is §1.1–§1.5 of [T1]; its Part C proves Corollary 2(i). Section
numbers [T1] §… are those of the phase-1 file.
[T2] = `Dept/t2/THM2.md` (signed Theorem 2 + Corollary 1). [C3] = `Dept/cor3/COR3.md` (signed Corollary 3).
[2G] = `Dept/b1/COR2G.md` (signed Corollary 2G). Ledger = `LEDGER.md` on main `bf5f9795` (the commit that wrote the
L-08 changes of the round-1 ruling; LF-normalised sha256 `c6e9d2a409296738`). The later ledger commit `7464b947` adds
Note 7 (the reading of Corollary 2G) and changes no row, Test, Evidence, Status or users cell (checked by diff).
**Theorem 1** = Thm D, **Theorem 2** = Thm S, **Theorem 3** = Thm M, **Corollary 2** = Cor M1 of [LS].
DRAFT_F, DRAFT_A = the two round-2 drafts.

## M2. Round-2 merge

### M2.1 Differences between the two drafts, and the choice made

**The drafts do not disagree on any mathematical point.** Both apply every ruled text. Compared unit by unit
(script, whitespace normalised): §1.1, §1.2, §1.4, §1.5 (all twelve notes), §2.1, §2.4, §3.1, §3.2 and §3.5 are
identical in the two drafts; §1.3 differs in one parenthesis (D-1); the ruled block of §7 is identical. The other
differences are in bookkeeping text.

| # | Point | DRAFT_F | DRAFT_A | Choice | Reason |
|---|---|---|---|---|---|
| D-1 | §1.3(i), the parenthesis that names the source of item (i) | "(the signed text of Corollary 2(i): [T1F], Part A §1.3, word for word from "Then" to "only the constants"; [LS] v1.2, Cor M1(i), has the same text, with "Thm D" for "Theorem 1" and no equation number)" | the round-1 parenthesis, untouched: "(verbatim from [T1] §1.3, from "Then" to "only the constants")" | **F. A manager-ordered citation edit (HQ order: Corollary 2(i) cites `THM1.md` and [LS] v1.2). It is outside the ruling.** Flag F-1 | The words of Corollary 2(i), from "Then" to "only the constants.", are the same in both drafts and in [T1F] (script). The judge can accept the edit or restore the old parenthesis, which is still true ([T1F] Part A is [T1] §1.1–§1.5); the citation is then carried by the header, §1.6, §3.3 and §4 |
| D-2 | Header, what "[LS]" names | [LS] = v1.1 (the copy on this branch); "[LS] v1.2" named separately | [LS] = the current lock v1.2; comparisons with v1.1 labelled | both, in one paragraph: the current lock is v1.2, and the version is named wherever the two differ | they differ only in Thm D and Cor M1(i); every other use of "[LS]" is true of both |
| D-3 | §0, bullet on Corollary 2(ii) | "Proposal: Corollary 2(ii) takes all conclusions …" | "Ruling: Corollary 2(ii) takes all conclusions …" | **A** | J-1 is ruled |
| D-4 | §0, bullets on Corollary 2(i) and on the commentary | [T1F], word for word; "[LS] v1.2 carries the same text"; note 12 "has a signed proof, Proposition SH" | "as signed in [T1F] Part A §1.3 and locked in [LS] v1.2 (Cor M1(i)); its proof is [T1F] Part C"; "(note 12, Proposition SH)" | F for the commentary bullet; A for the bullet on (i) | same content; A's sentence names the proof |
| D-5 | §1.6 (outside the signed text): row C2-1; the line under the table; "Why" item 3 | C2-1 cites [T1F] and [LS] v1.2; a line says what v1.2 already carries; item 3 says (i) is now signed | C2-1 as in round 1 ("[T1] §1.3 verbatim"); no line; item 3 as in round 1 | **F** | consistent with D-1 and with HQ's order; none of it is ruled text |
| D-6 | §1.6, row C2-8 (N-6(2)) | names the ruled lead and says "the words after the colon are those of [T1] §1.4" | says "the words after the colon are those of [T1] §1.4" | **F** | both meet N-6(2); F also shows the lead |
| D-7 | §2.2 header and closing parenthesis | names `bf5f9795`; "All ten rows have status "passed" there" | names `bf5f9795`; "L-08 Test recopied in §2.3" | both | N-14(6) |
| D-8 | §2.3: the L-08 Test | three block quotes: (a), (b), the appended note on (a) | the same cell in two block quotes (the note follows (b)) | **F** | same text; script: the three parts joined are the ledger cell at `bf5f9795` |
| D-9 | §2.3, row L-07(b) (N-7(2)), typesetting of $\lvert\mathcal C\rvert$ inside a table | `\lvert … \rvert` | `\|…\|` | **F** | the ruled words; a bare bar would split the table cell, and `\lvert` needs no escape |
| D-10 | §3.3 (i) | — | adds "Its statement of record is [LS] v1.2, Cor M1(i)." | **A's sentence added** | HQ's order |
| D-11 | §3.4, what phase 2 writes for (i) | "§8.2(i) replaced by a citation of [T1F], Part C (display (2); judge, J-3)" | "§8.2(i) with display (2)" | **F** | J-3: phase 2 cites [T1F] for (i) and does not re-prove it. N-12(6) (the consumes rows) is in both |
| D-12 | §4, Corollary 2G | states the judge's ruling (no REVISIT; reading "as locked at v1.1"; a point for HQ) | the round-1 paragraph | **F**, plus HQ's decision since then: ledger Note 7 (main `7464b947`) | the ruling ("Outside the ledger") and HQ's note |
| D-13 | §4, paragraphs "Ledger" and "[LS]" | the ledger write at `bf5f9795`; [LS] base v1.2, with the lead of the plain English of (i) to align | same facts, shorter | **F** | same content; F names the alignment (flag F-2) |
| D-14 | §5: O-4, O-6, O-10, O-11 | O-6 "If HQ prefers to edit [PM], it re-pins Corollary 3 …"; O-11 lists what is owed in phase 2 (from the ruling) | O-6 "The pinned files [PM], [PD] and [D12] stay at their pins."; no O-11 | A's O-6; F's O-4, O-10, O-11 | the ruling: the pinned files are not edited in place |
| D-15 | §6 header and Part B | Part B rows with locus, status and use; the remark for Writing inside row V-1 | shorter rows; the remark for Writing under the table; adds "V-2(a) and (b) were unreachable; the verified statement is V-2(c)." | **F's table, A's sentence added to the header** | N-13 and N-3 are met by both |
| D-16 | §7 | the ruled block, then a paragraph "Confirmation of L3-Δ0" | the ruled block; the confirmation is one line of its fix table ("The current Lean checkout confirms the baseline at `721cbf6f`") | the ruled block, word for word, then one confirmation paragraph that records both checks | manager's instruction |
| D-17 | Opening table "item → where fixed" | one row per item, with the statement-side marks | one row per group of items | **F** (§M2.2) | more detail for the fix-check |

New in the merge, from neither draft: §4 names ledger Note 7 (D-12); §5 O-12 records HQ's open remark on the size
clause and Corollary 2G (not examined; not in scope).

**Flags for the judge.**
- **F-1 (D-1).** The source parenthesis of §1.3(i): a citation edit ordered by the manager on HQ's order, not listed
  in the ruling. Accept it, or restore "(verbatim from [T1] §1.3, from "Then" to "only the constants")". No word of
  Corollary 2(i) is involved.
- **F-2 (N-6(2) and [LS] v1.2).** The plain-English lead of item (i) is the ruled text, "Theorem 1 holds for the
  candidate problem:". [LS] v1.2 (`d7c14db3`; its commit message says "Cor M1(i) plain-English lead restored") has
  "Under A10 and the candidate A3–A6, the conclusion of Thm D holds for the candidate problem:". The content is the
  same and the words after the colon are the same. This is an alignment for the final signature: the manager makes
  [LS] and this file agree, whichever lead is kept. Both provers used the ruled text.

No ruled text was found wrong by either prover.

### M2.2 Round-1 rulings: item → where fixed

"Statement side" = inside the signed text (§1.1–§1.4, notes 1–9).

| Item | Where fixed | Remark |
|---|---|---|
| **J1-1** (IMPORTANT) | (1) §1.5 note 3, last sentence; (2) §1.5, paragraph "*What the signature covers*"; (3) §3.2, sentence before "Classical theorems consumed"; (4) note 10 keeps its claim and heading (wording by N-8) | statement side for (1), (2) |
| **J1-2** (IMPORTANT) | new §7 "Delta for the Lean Department", text of the ruling; §5 O-9 points to it | L3-Δ0 confirmed by both provers on `lean/thm1`, head `721cbf6f`; the tree has not moved |
| **J-1** (ruled) | §1.3 (ii)(b) unchanged (all conclusions of Theorem 2(b)); the alternative is gone from §5 O-2; §0, §1.6, §4 say "judge, J-1" | — |
| **J-2** (ruled) | title of §1.2 unchanged; §5 O-3 closed | — |
| **J-3** (ruled) | header ([T1F]); §3.3 "Input of record for (i)"; §4 "Theorem 1"; §5 O-1 closed. Corollary 2(i) cites [T1F] and nothing else; no section cites [C3] for (i) | — |
| N-1 | §2.4, S-2 (two replacements) | — |
| N-2 | §2.4, S-1, last sentence | — |
| N-3 | §1.5 note 1; §5 O-7; §6 V-1 | statement side (note 1) |
| N-4 | §1.1, "Other data sets", second sentence | statement side |
| N-5 | §1.1: "Constants of Theorem 2" (heading and two added sentences); new bullet "Thresholds"; "Candidate form of an assumption" (one added sentence) | statement side; §1.3 not changed by it |
| N-6 | §1.4: first sentence of Theorem 3 (now two sentences); lead of Corollary 2 item (i); §1.6 row C2-8 | statement side; flag F-2 |
| N-7 | §2.3 rows L-07(a), L-07(b); §2.1 row A7′(b); §3.3, last row of the table | — |
| N-8 | §0 last bullet; note 10; §3.5 (law fixed, the score of $x_2$, the Feller loci, $n\ge3$, first sentence of "Reading", last sentence) | commentary |
| N-9 | §3.1 step 6 | — |
| N-10 | §5 O-5 | — |
| N-11 | note 12; §5 O-4; §6 V-5 | commentary |
| N-12 | header; §3.3; §3.4; §4 (paragraph "Theorem 1", Corollary 3 table rows "Lemma D⁺" and "O-7"); §5 O-1 | — |
| N-13 | §5, list of unreachable sources; §6 (header, V-2, V-3, V-4; the marks "from memory" and "origin not stated" removed) | — |
| N-14 | (1) §1.3: flag paragraph deleted; (2) §0 and §1.6 "Why" item 4; (3) §5 O-2, O-3; (4) §4 "Theorem 2 + Corollary 1"; (5) §M2 replaces §M of round 1; (6) §2.1 row A8(b), §2.2 header and §2.3 (L-08 Test recopied from main `bf5f9795`) | (1) statement side |
| Ledger write (manager, main `bf5f9795`) | §2.2 header names the commit; §2.3 quotes the L-08 Test from it, in three parts: (a), (b), and the note on (a) appended by the ruling | the ten row texts are unchanged at `bf5f9795` and at `7464b947` (script) |
| HQ order: Corollary 2(i) cites `THM1.md` and [LS] v1.2 | header; the source parenthesis that opens §1.3(i) (flag F-1); §0; §1.6 row C2-1 and the line under the table; §3.3; §4 | outside the ruling |

### M2.3 Script diff of the signed-text sections (§1.1–§1.5) against round 1

Compared: `round1/MERGED.md` (`63a5fe9a`) and this file, from the heading of §1.1 to the heading of §1.6, unit by
unit (a unit is a paragraph, a list item or a table row; white space normalised, so re-wrapped lines do not show).
§1.2 has no hunk: the row L-08, (i)–(iii) and the paragraph on $f_0$ are unchanged. §1.3 has two hunks and no other
change. The script output follows the table ("-" round 1, "+" round 2). For a changed unit only the changed part is
printed, with some context on each side; "…" marks text left out, and very long lines are cut.

| Hunk | Section | What | Ruling item | Statement side |
|---|---|---|---|---|
| 1 | §1.1 | changed: "- Other data sets. A data set has a defined posterior if its …" | N-4 | yes |
| 2 | §1.1 | changed: "- Constants of Theorem 2 ([T2] §1.1). $j_0(k):=\lceil(2A+1)k …" | N-5(1) | yes |
| 3 | §1.1 | added: "- Thresholds. A4 and A5 are assumed in the form "for every f …" | N-5(2) | yes |
| 4 | §1.1 | changed: "- Candidate form of an assumption. "A4–A7′ for the candidate …" | N-5(3) | yes |
| 5 | §1.3 | changed: "(i) Density and model size (the signed text of Corollary 2(i …" | HQ order (manager's instruction); outside the ruling; flag F-1 | source parenthesis only; no word of Corollary 2(i) |
| 6 | §1.3 | deleted: "Flag J-1 (not part of the statement). The last display of (b …" | N-14(1) | yes (a paragraph deleted) |
| 7 | §1.4 | changed: "Theorem 3. Take a fixed set of candidates and independent ob …" | N-6(1) | yes |
| 8 | §1.4 | changed: "Corollary 2. If the measured candidates leave normal noise o …" | N-6(2); flag F-2 | yes |
| 9 | §1.5 | changed: "What the signature covers (judge, round 1). The signed state …" | J1-1(2) | yes |
| 10 | §1.5 | changed: "1. Relation to Song and Liang (2015, §2.3, p. 957; [LS] note …" | N-3 | yes (note 1) |
| 11 | §1.5 | changed: "3. When (b) holds (from the Test of L-08(b); the first and l …" | J1-1(1) | yes (note 3) |
| 12 | §1.5 | changed: "10. (b) cannot be dropped from (iii) (§3.5; sketch; line-che …" | N-8(1) | no: commentary (note 10) |
| 13 | §1.5 | changed: "12. Some lower bound on $C_\beta$ is needed in (ii)(b) (the  …" | N-11 | no: commentary (note 12) |

13 hunks. Every hunk comes from a ruled item, except hunk 5 (flag F-1).

```text
@@ hunk 1, §1.1, changed (1 unit of round 1, 1 of round 2)
- … he sample. The others count as failures in every probability, and the loss $1-\Pi(\cdot\mid D_n^{\mathcal C})$ is set to 1 on them in every expectation ([T1] §1.1, [T2] §1.1). In Theorem 3 this convention plays no part in th …
+ … he sample. The others count as failures in every probability: in display (2) the posterior probability inside the bracket is read as 1 on them ([T1] §1.1), and in Corollary 2(ii) the loss $1-\Pi(\cdot\mid D_n^{\mathcal C})$ is set to 1 on them, in every probability and in every expectation ([T2] §1.1). In Theorem 3 this convention plays no part in th …
@@ hunk 2, §1.1, changed (1 unit of round 1, 1 of round 2)
- - **Constants of Theorem 2** ([T2] §1.1), used in Corollary 2(ii). $j_0(k):=\lceil(2A+1)k\rceil+1$, $C_*(k,A):=2k+3[A\,j_0(k)+k+\log(j_0(k)+1)+1]$, $c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),32[k(A+1)+2]\}$, $C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)}$, $C_q:=2(s(A+2)+4)/\log2$.
+ - **Constants of Theorem 2** ([T2] §1.1). $j_0(k):=\lceil(2A+1)k\rceil+1$, $C_*(k,A):=2k+3[A\,j_0(k)+k+\log(j_0(k)+1)+1]$, $c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),32[k(A+1)+2]\}$, $C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)}$, $C_q:=2(s(A+2)+4)/\log2$. In Corollary 2 each of them is computed at $s=s_{\mathcal C}$. $C_q$ is used in (i) and (ii), the others in (ii).
@@ hunk 3, §1.1, added (0 units of round 1, 1 of round 2)
+ - **Thresholds.** A4 and A5 are assumed in the form "for every fixed $c>0$ there is $n_c$"; $n_c$ is a property of the sequence of laws, not of the constants. In Corollary 2(i), $n_0(M)$ depends only on $M$, on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, and on the index $n_{C_qM+1}$ from which the candidate A4 and A5 hold on sets of at most $(C_qM+1)\log n$ candidates ([T1] §1.1, §1.2).
@@ hunk 4, §1.1, changed (1 unit of round 1, 1 of round 2)
- … athcal C}$ (units of $\sigma_{\mathcal C}$, not $\sigma_*$).
+ … athcal C}$ (units of $\sigma_{\mathcal C}$, not $\sigma_*$). In A4, $\zeta$ is the vector of the standardised candidates, $\zeta_j:=(x_j-Ex_j)/\operatorname{sd}(x_j)$ for $j\in\mathcal C$, and $w\in\mathbb R^{|\mathcal C|}$.
@@ hunk 5, §1.3, changed (1 unit of round 1, 1 of round 2)
- **(i) Density and model size** (verbatim from [T1] §1.3, from "Then" to "only the constants"). Then the conclusion of Theorem 1 holds for $\Pi(\cdot\mid …
+ **(i) Density and model size** (the signed text of Corollary 2(i): [T1F], Part A §1.3, word for word from "Then" to "only the constants"; [LS] v1.2, Cor M1(i), has the same text, with "Thm D" for "Theorem 1" and no equation number). Then the conclusion of Theorem 1 holds for $\Pi(\cdot\mid …
@@ hunk 6, §1.3, deleted (1 unit of round 1, 0 of round 2)
- *Flag J-1 (not part of the statement).* The last display of (b) is the part of Theorem 2(b) that [LS] v1.1 does not have. The alternative, DRAFT_A's form, replaces the sentence "Moreover … $\ge1-2C_E\,r_n$" by "and $P^*(\mathrm{HP …
@@ hunk 7, §1.4, changed (1 unit of round 1, 1 of round 2)
- *Theorem 3.* Take a fixed set of candidates, and any joint law of the candidates and the response with finite second moments, candidates that are not exactly collinear, and a response that is not an exact linear function of them. The response may b …
+ *Theorem 3.* Take a fixed set of candidates and independent observations from one fixed joint law of the candidates and the response. The law is arbitrary, provided it has finite second moments, the candidates are not exactly collinear, and the response is not an exact linear function of them. The response may b …
@@ hunk 8, §1.4, changed (1 unit of round 1, 1 of round 2)
- …  under its own hypotheses, and nothing more is claimed. (i) (verbatim from [T1] §1.4) If the measured candidates leave normal noise of constant variance behind (A9′), the same holds for the candidate problem: the fitted law of $(x_{\ma …
+ …  under its own hypotheses, and nothing more is claimed. (i) Theorem 1 holds for the candidate problem: the fitted law of $(x_{\ma …
@@ hunk 9, §1.5, changed (1 unit of round 1, 1 of round 2)
- *Proposed freeze.* The signed statement is §1.1–§1.4 (without the flag paragraph J-1) and notes 1–9. Notes 10–12 and §3.5 are commentary: phase 2 line-checks them, and may correct, complete or delete them; that is not a statement change.
+ *What the signature covers (judge, round 1).* The signed statement is §1.1–§1.4 and notes 1–9. Notes 10–12 and §3.5 are commentary: phase 2 may correct, complete or delete them, and that is not a statement change. No signed sentence relies on them.
@@ hunk 10, §1.5, changed (1 unit of round 1, 1 of round 2)
- 1. **Relation to Song and Liang** ([LS] note (1), unchanged). Their Theorem 4 assumes a Gaussian linear full model; A8 does not. Their Corollary 2 is inclusion in probability; (ii) is almost sure; (iii) adds exclusion, which they do not prove. (Locus for the verifier: §6, V-1.)
+ 1. **Relation to Song and Liang** (2015, §2.3, p. 957; [LS] note (1); record V-1). Their Theorem 4 assumes a Gaussian linear full model; A8 does not. Their Corollary 2 is inclusion in probability: the posterior probability of the models that contain the projected support tends to one in probability. Part (ii) is almost sure. Part (iii) adds exclusion, which they do not prove: a sentence after their Corollary 2 says "if and only if", but no exclusion statement is displayed or proved there.
@@ hunk 11, §1.5, changed (1 unit of round 1, 1 of round 2)
- …  binary response with candidates that have fourth moments). It is a sufficient condition. It is not shown necessary, but it cannot be dropped (note 10).
+ …  binary response with candidates that have fourth moments). A8(b) is used as a sufficient condition for (iii); its necessity is not claimed.
@@ hunk 12, §1.5, changed (1 unit of round 1, 1 of round 2)
- … every $\gamma\in(2,4)$ there is a law that satisfies A8(a), whose scores have all moments of order below $\gamma/2$ and no variance, with $S_0^{\mathcal C}=\emptyset$ and $\Pi(S_0^{\ …
+ … every $\gamma\in(2,4)$ there is a law that satisfies A8(a), in which every score has all moments of order below $\gamma/2$ and one score has infinite variance, with $S_0^{\mathcal C}=\emptyset$ and $\Pi(S_0^{\ …
@@ hunk 13, §1.5, changed (1 unit of round 1, 1 of round 2)
- … ty. It is note 4 of Theorem 2, a remark outside that theorem, with its check record named there; [T2] §6.5 checks it from the exact score by a limit computation ("not a line-by-line proof", in its own words). Phase 2 of this run line-checks it, cites a line-checked proof, or deletes it.
+ … ty. It is note 4 of Theorem 2, a remark outside that theorem. A line-checked proof is in the signed Corollary 3: Proposition SH ([C3] C.9) shows, for this example, $\Pi(1\in S\mid D_n)\to0$ in probability, by a direct computation from the closed form that uses neither Corollary 2 nor Lemma D⁺. The true model is $\{1\}$, so its posterior probability tends to 0. Phase 2 cites Proposition SH. The note stays commentary.
```

## 0. Summary

- **Theorem 3: no mathematical change.** The three conclusions (i)–(iii) and the paragraph that defines $f_0$ are kept
  character for character. What changes is wording: A8 is quoted in its current ledger text (L-08; the usage
  parenthesis in (b) is gone), the note on the role of (b) is scoped to this theorem, the plain-English text says what
  the Test of L-08(a) says ("any response law" means any law with a finite second moment that is not exactly linear
  in the candidates), and the setting is written out so that the statement can be read on its own.
- **Corollary 2(i): the model-size clause of Theorem 1**, as signed in [T1F] Part A §1.3 and locked in [LS] v1.2
  (Cor M1(i)), word for word; its proof is [T1F] Part C.
- **Corollary 2(ii): re-anchored to the signed Theorem 2.** [LS] says "the conclusion of Thm S(a)/(b) holds". Thm S
  has since been signed as Theorem 2, with a stronger part (b) (an expectation bound and a rate for
  $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)$). The Theorem 2 judge left the question to this run ([T2] phase 1, O-11). Ruling:
  Corollary 2(ii) takes **all** conclusions of the signed Theorem 2, written out in full (judge, J-1). The [LS] v1.1
  conclusions follow from them, so nothing that cites Corollary 2(ii) breaks.
- **No assumption is added or changed.** Theorem 3 uses L-08. Corollary 2 uses L-09, L-10 and the candidate forms of
  L-03 … L-07; L-01 and L-02 are used through L-09 and L-10. Every row is "passed". NEW: none. CHANGES: none. No
  empirical test is proposed.
- **The existing proofs prove the proposed statements.** [PM] §2–§7 for Theorem 3, unchanged. For Corollary 2, the
  reduction lemma [PM] Lemma R-M1 with Theorem 1 and Theorem 2 as inputs; one line is added for the expectation form.
- **Commentary outside the statement** (no signed sentence relies on it): (1) the moment condition (b) cannot be
  dropped from (iii) (§3.5; phase 2 line-checks it or deletes it): there is a law with A8(a), in which every score
  has all moments of order below $\gamma/2$ and one score has infinite variance, for a chosen $\gamma/2\in(1,2)$, on
  which the posterior probability of the target support tends to 0 in probability; (2) the $\sqrt2$ example: some
  lower bound on $C_\beta$ is needed in (ii)(b) (note 12; it has a signed proof, Proposition SH of Corollary 3).

## 1. Statement

### 1.1 Setting

- **Candidates and data.** $\mathcal C$ is a set of predictors, the candidates; $x_{\mathcal C}$ is the vector of
  candidates, in original units. The candidate data are $D_n^{\mathcal C}=((x_{\mathcal C,i},y_i))_{i\le n}$. $P^*$, $E^*$:
  probability and expectation under the law of the data. A constant is **fixed** if it does not depend on $n$. In
  Theorem 3 the candidate set and the law are fixed. In Corollary 2 the candidate set and the law may vary with $n$.
- **Target (pseudo-true objects; [LS] §1).** $(\alpha_{\mathcal C},\beta^{\mathcal C})$ minimises
  $E(y-\alpha-x_{\mathcal C}^\top\beta)^2$ over $(\alpha,\beta)$; it is unique when $\operatorname{Var}(x_{\mathcal C})$ is
  nonsingular. $\sigma^2_{\mathcal C}$ is the minimum,
  $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ the residual,
  $S_0^{\mathcal C}=\operatorname{supp}\beta^{\mathcal C}$ the target support. $f_0$ is the joint law with marginal
  $P_{x_{\mathcal C}}$ and conditional density
  $\phi(y;\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$, $\phi$ the normal density.
  The **scores** are the products $x_j\varepsilon_{\mathcal C}$, $j\in\mathcal C$; each has mean zero (normal equations).
- **Posterior** (the working model of Theorems 1 and 2, run on the candidate data alone, with $|\mathcal C|$ in place
  of $p$; [T1] §1.1, [T2] §1.1). Take a data set ($n\ge3$) with a non-constant response and at least two candidates
  that are not constant in the sample. Drop the constant candidates; $p_{\rm ret}$ is the number kept. Let $X$ be the
  centred design with every column scaled to squared norm $n-1$, and $\tilde y$ the centred response scaled the same
  way; $\hat s_j$ and $s_y$ are the sample standard deviations removed by the scaling. Models are the sets $S$ of
  retained candidates with $|S|\le K:=\min(p_{\rm ret},\lfloor n/2\rfloor)$. The working model is
  $$\tilde y\mid S,\vartheta_S,\tau^2\sim N_n(X_S\vartheta_S,\tau^2I_n),\qquad\vartheta_S\mid S,\tau^2\sim N\big(0,\ n\tau^2(X_S^\top X_S+I)^{-1}\big),\qquad\tau^2\sim\mathrm{IG}(0.01,0.01),$$
  with prior probability of $S$ proportional to $1\big/\binom{2p_{\rm ret}-1}{|S|}$ on $|S|\le K$. A draw
  $(S,\vartheta_S,\tau^2)$ is reported in original units as $(S,\beta,\sigma^2)$: $\beta_j=s_y\vartheta_j/\hat s_j$ for
  $j\in S$, $\beta_j=0$ otherwise, and $\sigma^2=s_y^2\tau^2$. $\Pi(\cdot\mid D_n^{\mathcal C})$ is the exact posterior of
  $(S,\beta,\sigma^2)$. It is the target of engine v3.1.1; the statements are about this posterior, not about any
  sampler or any code. $\mathrm{PIP}_j=\Pi(j\in S\mid D_n^{\mathcal C})$;
  $\mathrm{HPM}=\arg\max_S\Pi(S\mid D_n^{\mathcal C})$ (any tie rule); $\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$.
- **The law attached to a draw.** $f$ has marginal $P_{x_{\mathcal C}}$ and conditional density
  $\phi\big(y;\ \bar y+(x_{\mathcal C}-\bar x_{\mathcal C})^\top\beta,\ \sigma^2\big)$, with $\bar y$, $\bar x_{\mathcal C}$
  the sample means.
- **Distance.** $d_H^2(f,g)=1-\int\sqrt{(df/d\nu)(dg/d\nu)}\,d\nu$ for any common dominating measure $\nu$ (the
  distance of [LS] §0; Song and Liang's squared distance divided by 2). $f$ and $f_0$ share the marginal
  $P_{x_{\mathcal C}}$, so one may take $\nu=P_{x_{\mathcal C}}\otimes\mathrm{Leb}$, and $d_H(f,f_0)$ compares two Gaussian
  conditional laws of $y$ averaged over $P_{x_{\mathcal C}}$.
- **Rates.** $r_n:=\sqrt{\log n/n}$; $\epsilon_n:=\sqrt{M\log n/n}$ for a level $M\ge1$;
  $t_{n,\mathcal C}:=\sqrt{\log(|\mathcal C|\sqrt n)/n}$.
- **Other data sets.** A data set **has a defined posterior** if its response is non-constant and at least two
  candidates are non-constant in the sample. The others count as failures in every probability: in display (2) the posterior probability inside the bracket is read as 1 on them ([T1] §1.1), and in Corollary 2(ii) the loss $1-\Pi(\cdot\mid D_n^{\mathcal C})$ is set to 1 on them, in every probability and in every expectation ([T2] §1.1). In Theorem 3
  this convention plays no part in the limits: under A8(a), almost surely, for all large $n$ the data set has a defined
  posterior, no candidate is dropped and every subset of $\mathcal C$ is a model ([PM] Lemma F2(a)).
- **Constants of Theorem 2** ([T2] §1.1). $j_0(k):=\lceil(2A+1)k\rceil+1$,
  $C_*(k,A):=2k+3[A\,j_0(k)+k+\log(j_0(k)+1)+1]$, $c_0(s,A):=\max_{1\le k\le s}\max\{4C_*(k,A),32[k(A+1)+2]\}$,
  $C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)}$, $C_q:=2(s(A+2)+4)/\log2$. In Corollary 2 each of them is computed at $s=s_{\mathcal C}$. $C_q$ is used in (i) and (ii), the others in (ii).
- **Thresholds.** A4 and A5 are assumed in the form "for every fixed $c>0$ there is $n_c$"; $n_c$ is a property of the sequence of laws, not of the constants. In Corollary 2(i), $n_0(M)$ depends only on $M$, on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, and on the index $n_{C_qM+1}$ from which the candidate A4 and A5 hold on sets of at most $(C_qM+1)\log n$ candidates ([T1] §1.1, §1.2).
- **Candidate form of an assumption.** "A4–A7′ for the candidate problem" means the assumption with
  $(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C},|\mathcal C|,S_0^{\mathcal C})$ in place of
  $(x,\beta^*,\sigma_*^2,p,S_0)$. Projected effect: $b^{\mathcal C}_j:=|\beta^{\mathcal C}_j|\operatorname{sd}(x_j)/\sigma_{\mathcal C}$
  (units of $\sigma_{\mathcal C}$, not $\sigma_*$). In A4, $\zeta$ is the vector of the standardised candidates, $\zeta_j:=(x_j-Ex_j)/\operatorname{sd}(x_j)$ for $j\in\mathcal C$, and $w\in\mathbb R^{|\mathcal C|}$.

### 1.2 Theorem 3 (misspecification: fixed candidates, any response law with a finite second moment)

The assumption, in the text of ledger row L-08 (verbatim; table escapes removed):

- **L-08.** **A8 (Fixed candidate dimension).** The pairs $(x_{\mathcal C,i},y_i)$, $i=1,2,\dots$, form **one** i.i.d. sequence of copies of $(x_{\mathcal C},y)$, whose joint law is fixed (it does not depend on $n$); $\mathcal C$ is a fixed set with $2\le|\mathcal C|<\infty$; **(a)** $Ey^2<\infty$, $E\|x_{\mathcal C}\|^2<\infty$, $\operatorname{Var}(x_{\mathcal C})$ is nonsingular and $\sigma^2_{\mathcal C}>0$; **(b)** $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ for every $j\in\mathcal C$. Results concern $n\ge2|\mathcal C|$. In this range $K=|\mathcal C|$ whenever all candidate columns are retained (v1.0.2, F17).

**Theorem 3.** Assume A8(a). Then, $P^*$-almost surely (one null set for all $\epsilon$):
- **(i) Density.** $\Pi\{d_H(f,f_0)>\epsilon\mid D_n^{\mathcal C}\}\to0$ for every fixed $\epsilon>0$.
- **(ii) Inclusion.** $\Pi(S\supseteq S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$.
- **(iii) Exact support.** If in addition A8(b) holds, i.e. $E(x_j^2\varepsilon_{\mathcal C}^2)<\infty$ for every $j\in\mathcal C$, then
  $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$, and $\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C}$ for all large $n$.

Here $f_0(x_{\mathcal C},y)=P_{x_{\mathcal C}}(dx_{\mathcal C})\,\phi(y;\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$
is **defined** as the Gaussian linear law that maximises the expected Gaussian log score
$E\log\phi(y;\alpha+x_{\mathcal C}^\top\beta,\sigma^2)$, uniquely by A8(a), and $d_H(f,f_0)$ compares two Gaussian
conditional laws of $y$ averaged over the same $P_{x_{\mathcal C}}$, whatever the law of $y$,
and $\Pi(\cdot\mid D_n^{\mathcal C})$ is the posterior computed from $(y,X_{\mathcal C})$ with $p$ replaced by $|\mathcal C|$.
All statements hold along one i.i.d. sequence from the fixed law. $S_0^{\mathcal C}=\emptyset$ is covered.

("Assume A8(a)" means: the sampling clause of A8, i.e. one i.i.d. sequence from one fixed law and a fixed finite
candidate set with $2\le|\mathcal C|$, together with its clause (a). Under (a) and (b) one event of probability one
serves the three conclusions and all $\epsilon$.)

### 1.3 Corollary 2 (many candidates: omitted predictors, high dimension)

Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen, with $2\le|\mathcal C|\le n^A$ for a fixed $A\ge1$.
Assume A9′ and A10, and A4–A6 for the candidate problem, i.e. with
$(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of $(x,\beta^*,\sigma_*^2)$.

**(i) Density and model size** (the signed text of Corollary 2(i): [T1F], Part A §1.3, word for word from "Then" to "only the constants"; [LS] v1.2, Cor M1(i), has the same text, with "Thm D" for "Theorem 1" and no equation number). Then the conclusion of
Theorem 1 holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f_0$ in place of $f^*$,
$S_0^{\mathcal C}$ in place of $S_0$, and $s_{\mathcal C}$ in place of $s$ in the constants. In full: there are fixed
$c_H>0$, $M_0\ge1$ and $C_1>0$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, such that, for every fixed
$M\ge M_0$ and all $n\ge n_0(M)$,
$$P^*\Big[\,\Pi\big\{d_H(f,f_0)>\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\ \big|\ D_n^{\mathcal C}\big\}>n^{-c_HM}\Big]\ \le\ n^{-c_HM}.\tag{2}$$
The constant $C_1$ can be taken to depend on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only.
$n_0(M)$ is that of Theorem 1 with the candidate-problem index $n_{C_qM+1}$, $C_q$ computed at $s_{\mathcal C}$. The size
threshold is centred at the actual size of the projected support (it may be 0); the bound $s_{\mathcal C}$ enters only the
constants.

**(ii) Selection.** Suppose also $1\le|S_0^{\mathcal C}|$ (so $s_{\mathcal C}\ge1$), and fix
$C_\beta>C_{\rm sel}(s_{\mathcal C},A)$. **(a)** If A7′(a) holds for the candidate problem, the conclusion of
Theorem 2(a) holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $S_0^{\mathcal C}$, $b^{\mathcal C}_j$, $|\mathcal C|$ in place of
$S_0$, $b_j$, $p$. **(b)** If, in addition, A7′(b) holds for the candidate problem with this $C_\beta$, the conclusions
of Theorem 2(b) hold with $S_0^{\mathcal C}$ in place of $S_0$. In full, with $\varphi$ the floor of the candidate
A7′(a):

- **(a) Inclusion of strong candidates, with no lower bound on the other projected effects.** Let
  $J^{\mathcal C}_n:=\{j\in S_0^{\mathcal C}:\ \varphi\,b^{\mathcal C}_j\ge C_\beta\,t_{n,\mathcal C}\}$, a deterministic set. Then
  $$\Pi(S\supseteq J^{\mathcal C}_n\mid D_n^{\mathcal C})=1-O_P(r_n),\qquad\text{hence}\qquad\max_{j\in J^{\mathcal C}_n}(1-\mathrm{PIP}_j)=O_P(r_n).$$
  If $J^{\mathcal C}_n=\emptyset$, then $\Pi(S\supseteq J^{\mathcal C}_n\mid D_n^{\mathcal C})=1$ on every data set with a
  defined posterior, and the statement on the inclusion probabilities is vacuous.
- **(b) Exact selection of the target support.** Let $n_\beta$ be the index from which the candidate A7′(b) holds
  with this $C_\beta$. Then, along $n\ge n_\beta$,
  $$1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n),$$
  and on every data set with a defined posterior
  $\max_{j\in\mathcal C}\lvert\mathrm{PIP}_j-\mathbf 1\{j\in S_0^{\mathcal C}\}\rvert\le1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})$.
  Moreover, there are $C_E$ and $n_E$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such
  that for every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$
  $$E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_E\,r_n\qquad\text{and}\qquad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_E\,r_n .$$

*Meaning of $O_P$, with every starting index shown* (as in Theorem 2). For every $\varepsilon>0$ there are
$K_\varepsilon$, $n'_\varepsilon$, depending only on $\varepsilon$ and $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$,
such that the probability of a failure (a data set without a defined posterior, or a loss above $K_\varepsilon r_n$) is
at most $\varepsilon$: in (a) for every $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$; in (b) for every
$n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$. Here $n_{C_q+1}$ is the index from which the candidate A4 and A5 hold on
sets of at most $(C_q+1)\log n$ candidates, with $C_q$ computed at $s_{\mathcal C}$.

### 1.4 Plain English

*Theorem 3.* Take a fixed set of candidates and independent observations from one fixed joint law of the candidates and the response. The law is arbitrary, provided it has finite second moments, the candidates are not exactly collinear, and the response is not an exact linear function of them. The
response may be discrete, heteroscedastic or nonlinear in the candidates. Then the posterior settles on the best
Gaussian linear approximation built from the candidates. Almost surely, the posterior probability of keeping every
candidate that this approximation uses tends to one. If, in addition, the scores (each candidate times the part of
the response that the approximation leaves unexplained) have finite variance, it selects exactly those candidates.
The limit is the best Gaussian linear approximation. It may differ from the true conditional law of the response:
the theorem claims neither recovery of that law nor calibrated uncertainty.

*Corollary 2.* If the measured candidates leave normal noise of constant variance behind (A9′), the candidate problem
is itself a Gaussian linear model, with coefficients $\beta^{\mathcal C}$ and noise variance $\sigma^2_{\mathcal C}$. So
Theorem 1 and Theorem 2 apply to it, each under its own hypotheses, and nothing more is claimed.
(i) Theorem 1 holds for the candidate problem: the fitted law of $(x_{\mathcal C},y)$ is within $\sqrt{M\log n/n}$ of $f_0$, the
law built from the best linear predictor from the candidates, and the fitted models have at most $C_1M$ candidates more
than that predictor uses. This bounds how many candidates are selected. It does not say which, and it says nothing
about individual coefficients.
(ii)(a) Under the candidate small-set floor A7′(a), every candidate whose projected effect $b^{\mathcal C}_j$ is above
the threshold is included with posterior probability close to one. Nothing is claimed about excluding the other
candidates.
(ii)(b) If, in addition, every nonzero projected effect is above the threshold (candidate A7′(b)), the posterior
probability of the exact target support $S_0^{\mathcal C}$ is $1-O(\sqrt{\log n/n})$, in probability and on average, and
the highest-probability model and the median-probability model both equal $S_0^{\mathcal C}$ except on data sets of
total probability $O(\sqrt{\log n/n})$.
*What the target is (a property of $S_0^{\mathcal C}$, not of the method; [LS], unchanged).* When the full model A1 also
holds, $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ ([LS], remark after A9′). So $S_0^{\mathcal C}$ can contain a candidate
with no effect of its own that stands in for a left-out predictor ($\beta^*_j=0$, $\gamma_j\ne0$), and it can omit a
true predictor whose effect is cancelled ($\beta^*_j\ne0$, $\beta^*_j+\gamma_j=0$). The method is shown to keep a
stand-in only when its projected effect is strong, under (ii)(a), and to drop a cancelled predictor only when exact
selection holds, under (ii)(b). Without the selection hypotheses of (ii), no claim is made that the posterior recovers
these features of the target support.

### 1.5 Notes that travel with the statement

*What the signature covers (judge, round 1).* The signed statement is §1.1–§1.4 and notes 1–9. Notes 10–12 and §3.5 are commentary: phase 2 may correct, complete or delete them, and that is not a statement change. No signed sentence relies on them.

**Theorem 3.**
1. **Relation to Song and Liang** (2015, §2.3, p. 957; [LS] note (1); record V-1). Their Theorem 4 assumes a Gaussian linear full model; A8 does not. Their Corollary 2 is inclusion in probability: the posterior probability of the models that contain the projected support tends to one in probability. Part (ii) is almost sure. Part (iii) adds exclusion, which they do not prove: a sentence after their Corollary 2 says "if and only if", but no exclusion statement is displayed or proved there.
2. **The moment condition (b)** (replaces [LS] note (2)). In this theorem A8(b) is used in (iii) only, for the
   exclusion of the models that strictly contain $S_0^{\mathcal C}$, through the law of the iterated logarithm. Parts
   (i) and (ii) need second moments only. Elsewhere A8(b) has a second use: Corollary 3 (I-b) needs it for the
   $\sqrt n$ rate of the coefficients; this is why the row no longer says "used only for exact support".
3. **When (b) holds** (from the Test of L-08(b); the first and last items are derived here). Under A8(a) it holds:
   when the residual $\varepsilon_{\mathcal C}$ is independent of the candidates, whatever its law (then
   $E(x_j^2\varepsilon^2_{\mathcal C})=Ex_j^2\,\sigma^2_{\mathcal C}$); when the centred candidates are bounded; when
   $E\|x_{\mathcal C}\|^4<\infty$ and $Ey^4<\infty$ (so for Gaussian candidates with any response that has a fourth
   moment, and for a bounded or binary response with candidates that have fourth moments). A8(b) is used as a sufficient condition for (iii); its necessity is not claimed.
4. **$f_0$ and the Kullback–Leibler projection** ([LS] note (3), unchanged). $f_0$ is called the KL projection (Song and
   Liang (17); $\beta^{\mathcal C}$ is their (19)) only when some Gaussian working law has finite KL divergence from the
   truth. Example where none has: $x_{\mathcal C}$ two independent $N(0,1)$ variables and $y\sim$ Bernoulli$(1/2)$
   independent of them. Every Gaussian law has infinite KL divergence from the truth, yet the log-score maximiser
   $N(1/2,1/4)$ is unique.
5. **Not claimed in Theorem 3:** a rate (Corollary 3 (I-b) gives one for the coefficients); recovery of the true
   conditional law; calibrated uncertainty; a law that changes with $n$ or a growing candidate set (Corollary 2 under
   A9′; Corollary 2G for other residual laws); a candidate set chosen from the same data; laws without second moments;
   exactly collinear candidates (the predictor is then still unique, its coefficients and support are not).

**Corollary 2.**
6. **One-paragraph proof** ([LS] note (1)). Under A9′ the candidate data satisfy A1 with
   $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$, and $f_0$ is their true joint law. A10 is A2 with
   $s=s_{\mathcal C}$, and $2\le|\mathcal C|\le n^A$ is A3. So Corollary 2 is Theorem 1 and Theorem 2 applied to the
   candidate problem.
7. **Hypotheses that follow from the full model** (the parenthetical of [LS] Cor M1, moved here; [PM] Lemma R-M1(e)).
   The candidate A4 and A5 follow from the full-design A4 and A5 when those hold (same $L$, $c_\psi$, $n_c$). The
   candidate A6 follows from the full-model A1 and A6, with the same $\bar\kappa$, since then
   $\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})\le\operatorname{Var}(x^\top\beta^*)$ and
   $\sigma^2_{\mathcal C}\ge\sigma_*^2$. The candidate A7′ does not follow: its floor is anchored at $S_0^{\mathcal C}$ and
   its effects are those of $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$, in units of $\sigma_{\mathcal C}$. The candidate
   A10 does not follow from A2 either (ledger Note 4 on L-10).
8. **The constant.** $C_{\rm sel}(s_{\mathcal C},A)$ is the proof constant of Theorem 2; it is a sufficient constant,
   it is not sharp, and the inequality $C_\beta>C_{\rm sel}$ is strict. The scope note of the ledger on L-07 (Note 2)
   applies as it stands: no simulated or planned cell satisfies the beta-min with a constant above $C_{\rm sel}$.
   (That some lower bound on $C_\beta$ is needed is commentary: note 12.)
9. **Not claimed in Corollary 2:** in (i), which candidates are selected, or anything about individual coefficients
   (that is Corollary 3 (II-a)); in (ii)(a), exclusion of the other candidates, and an expectation bound; the null
   target $S_0^{\mathcal C}=\emptyset$ in (ii) (it is covered in (i)); a bound uniform over all laws at a single $n$; a
   candidate set chosen from the same data (the data-split remark of [LS] after A9′ stays a remark, not part of the
   corollary); a residual that is not normal or depends on the candidates (Theorem 3 for a fixed law; Corollary 2G).
   Grünwald and van Ommen (2017) is related work, an analogy only ([LS] note (3), unchanged).

**Commentary (not part of the signed statement).**
10. **(b) cannot be dropped from (iii)** (§3.5; sketch; line-checked in phase 2 or deleted). For every
    $\gamma\in(2,4)$ there is a law that satisfies A8(a), in which every score has all moments of order below $\gamma/2$ and one score has infinite variance, with $S_0^{\mathcal C}=\emptyset$ and $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to0$ in probability. So no
    moment condition of order below 2 on the scores can replace (b). Laws whose scores have infinite variance but lie
    in the domain of attraction of the normal law are not decided.
11. **How the two results fit together.** For a fixed law and a fixed candidate set, A9′ implies A8(a) and A8(b)
    (the residual is independent of the candidates). Theorem 3(iii) then gives the exact target support almost
    surely, with no beta-min, no A4–A6 and no A10: with a fixed law the nonzero projected effects are fixed numbers.
    What Corollary 2 adds is a number of candidates that grows with $n$, laws that change with $n$ (effects at the
    threshold scale), and rates.
12. **Some lower bound on $C_\beta$ is needed in (ii)(b)** (the $\sqrt2$ example; the parenthetical of [LS]
    Cor M1(ii), moved out of the statement). With $|\mathcal C|=2$ independent standard normal candidates, unit noise
    and one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $0<C_\beta<\sqrt2$, the posterior probability of the true model
    tends to 0 in probability. It is note 4 of Theorem 2, a remark outside that theorem. A line-checked proof is in the signed Corollary 3: Proposition SH ([C3] C.9) shows, for this example, $\Pi(1\in S\mid D_n)\to0$ in probability, by a direct computation from the closed form that uses neither Corollary 2 nor Lemma D⁺. The true model is $\{1\}$, so its posterior probability tends to 0. Phase 2 cites Proposition SH. The note stays commentary.

### 1.6 What changes, and why

| # | Item | Old ([LS] v1.1) | New | Kind |
|---|---|---|---|---|
| T3-1 | Text of A8 quoted with Theorem 3 | "(b) (used only for exact support) $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ …" | ledger L-08, quoted in full before the theorem: "(b) $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ …" (§1.2) | required; wording |
| T3-2 | Note on the role of (b) | "The moment condition in (iii) is used only for exclusion, through the LIL." | note 2: used in (iii) only *in this theorem*; second use in Corollary 3 (I-b) | wording |
| T3-3 | Title and first plain-English sentence | "any response law"; "Whatever the true law of the response, with a fixed set of candidates the posterior settles on …" | "any response law with a finite second moment"; the conditions of A8(a) are named in the sentence | wording, to match the Test of L-08(a) ("Nothing is asked of the law of the response beyond $Ey^2<\infty$") |
| T3-4 | "the scores have finite variance" | not explained | "scores" defined (§1.1) and explained in the sentence | wording |
| T3-5 | Setting | by reference to [LS] §0 | written out (§1.1): posterior, defined posterior, the convention for other data sets and why it does not affect the limits | wording |
| T3-6 | Notes | (1)–(3) | notes 1–5: sufficient conditions for (b) and the known limits, from the Test of L-08; "not claimed" list | wording; no claim added to (i)–(iii) |
| — | Theorem 3, displays (i)–(iii) and the paragraph "Here $f_0$ … is covered." | — | **unchanged, character for character** | — |
| C2-1 | Corollary 2(i) | "The conclusion of Thm D holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f_0$ in place of $f^*$, and with $s_{\mathcal C}$ in place of $s$ in the constants." | the signed text of [T1F], Part A §1.3 (= [T1] §1.3), word for word; [LS] v1.2 has it: display (2) with the clause "$\lvert S\rvert>\lvert S_0^{\mathcal C}\rvert+C_1M$", and "The constant $C_1$ can be taken to depend on $(s_{\mathcal C},A,c_\psi,\bar\kappa)$ only." | required by the brief; a stronger conclusion, same hypotheses |
| C2-2 | Corollary 2(ii), reference | "the conclusion of Thm S(a)", "the conclusion of Thm S(b)" | "the conclusion of Theorem 2(a)", "the conclusions of Theorem 2(b)", the signed statement, written in full | re-anchoring; in (b) a stronger conclusion, same hypotheses |
| C2-3 | Corollary 2(ii)(b), content | $1-\Pi(S_0^{\mathcal C})=O_P(r_n)$; the PIP bound; $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$ | the same $O_P$ and PIP bound; $E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_Er_n$ and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_Er_n$ for $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$ | follows Theorem 2's Δ2; answers [T2] phase 1, O-11 |
| C2-4 | Corollary 2(ii)(a) | "(vacuous if $J_n=\emptyset$)" (through Thm S(a)) | "If $J^{\mathcal C}_n=\emptyset$, then … $=1$ on every data set with a defined posterior" | follows Theorem 2's Δ3; wording |
| C2-5 | Thresholds | "as in Thm S note 5" | the paragraph "Meaning of $O_P$" | wording; same indices |
| C2-6 | Two parentheticals inside the (math) block | inherited hypotheses; "Some lower bound on $C_\beta$ is needed …" | note 7 (signed, with its proof in [PM] Lemma R-M1(e)); note 12 (commentary, outside the statement) | placement; no content |
| C2-7 | [LS] Cor M1 note (2) (optional expectation sentence) | "not part of Criterion 2" | deleted: the expectation bound is now part of (ii)(b) | follows C2-3 |
| C2-8 | Plain English of (i) and (ii)(b) | — | (i): the lead "Theorem 1 holds for the candidate problem:"; the words after the colon are those of [T1] §1.4; (ii)(b): "in probability and on average", and the HPM/MPM sentence with its rate | wording |
| — | Corollary 2, hypotheses | — | **unchanged** | — |

The table compares with [LS] v1.1, as the round-1 ruling does. [LS] v1.2 (main `d7c14db3`) already has row C2-1 and
the plain English of (i) in row C2-8, taken from the signed Theorem 1; for A8, Thm M and Cor M1(ii) the two versions
are the same.

**Why.**
1. *T3-1, T3-2 (the L-08 REVISIT).* The Corollary 3 judge deleted the usage parenthesis from row L-08, because A8(b)
   has a second use (the rate of Corollary 3 (I-b)). Theorem 3 must quote the row as it stands, and its own note must
   not say more than "in this theorem".
2. *T3-3.* A reader of "any response law" expects no condition at all. A8(a) asks second moments, non-collinear
   candidates and $\sigma^2_{\mathcal C}>0$; the Test of L-08(a) lists the laws that are excluded. The headline should
   be true as read.
3. *C2-1.* Required by the brief; [T1] §1.6 gives the reasons (the clause is already proved, and Corollary 3 (II-a)
   consumes it). It is now a signed statement with a signed proof ([T1F]).
4. *C2-2, C2-3.* "Thm S" is now the signed Theorem 2, whose part (b) is stronger than [LS]. A corollary that says
   "the conclusions of Theorem 2(b) hold" must either take all of them or name the ones it takes. The candidate
   problem is a literal instance of Theorem 2 (Lemma R-M1), so all of them hold, and the stronger form costs one line
   (§3.3). The old conclusions follow: $2C_Er_n\to0$ gives $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$.
5. *C2-6.* A claim inside the (math) block is signed with the corollary and must be proved with it. The $\sqrt2$
   example is a remark outside Theorem 2 in its signed text; it has the same standing here (manager's instruction
   for the merge).

## 2. Assumptions

### 2.1 Tags

| Assumption | Tag | Used by | Ledger status (the judge's) |
|---|---|---|---|
| A8, sampling clause and (a) | uses L-08, part (a) (current row text) | Theorem 3 (i), (ii), (iii) | passed |
| A8(b) | uses L-08, part (b) (current row text) | Theorem 3 (iii) | passed (REVISIT discharged; judge, round 1) |
| A9′ | uses L-09 | Corollary 2 (i), (ii) (supplies the candidate A1; makes $\beta^{\mathcal C}$ and $S_0^{\mathcal C}$ unique) | passed |
| A10 | uses L-10 | Corollary 2 (i), (ii) (supplies the candidate A2) | passed |
| A1, for the candidate problem | uses L-01, through L-09 (not a separate hypothesis: A9′ is A1 for the candidate data) | Corollary 2 (i), (ii) | passed |
| A2, for the candidate problem | uses L-02, through L-10 (not a separate hypothesis: A10 is A2 with $s=s_{\mathcal C}$) | Corollary 2 (i), (ii) | passed |
| A3, candidate form ($2\le\lvert\mathcal C\rvert\le n^A$) | uses L-03 | Corollary 2 (i), (ii) | passed |
| A4, candidate form | uses L-04 | Corollary 2 (i), (ii) | passed |
| A5, candidate form | uses L-05 | Corollary 2 (i), (ii) | passed |
| A6, candidate form | uses L-06 | Corollary 2 (i), (ii) | passed |
| A7′(a), candidate form | uses L-07, part (a) | Corollary 2 (ii)(a), (ii)(b) | passed |
| A7′(b), candidate form, $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$ | uses L-07, part (b) | Corollary 2 (ii)(b), as a hypothesis. (ii)(a) does not assume it: only the number $C_\beta\,t_{n,\mathcal C}$ enters there, to define $J^{\mathcal C}_n$. | passed |

**NEW: none. CHANGES: none** (both drafts). All tags are "uses". L-01 and L-02 enter only as "via A9′" and "via A10"
([LS] §1a; the ledger's users cells say the same). The L-08 REVISIT concerns the wording of the theorem after a
ledger edit already made; it is not a change to the row.
$1\le|S_0^{\mathcal C}|$ in (ii) is a restriction on the target, inherited from Theorem 2. The setting
of §1.1 (the working model, the map to original units, the convention for other data sets) defines the object; it is
not an assumption on the law (ruled for Theorem 2, [T2] phase 1, O-5). Rows L-11 onward and the rows of Corollary 2G
(L-28 … L-33, L-43) are not used. Theorem 3 does not use A1–A7′, A9′ or A10.

An assumption that is a hypothesis of an input theorem and is used only inside it counts as used (Corollary 3 judge,
round 1): in Corollary 2 this is the case of the candidate A4–A7′.

### 2.2 Text of the rows (from `LEDGER.md`, main `bf5f9795`; L-08 Test recopied in §2.3)

L-08 is quoted in §1.2. The other nine rows:

- **L-01.** **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$.
- **L-02.** **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range.
- **L-03.** **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$.
- **L-04.** **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors.
- **L-05.** **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors.
- **L-06.** **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.
- **L-07.** **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5).
- **L-09.** **A9′ (Gaussian residual given the candidates), replaces A9.** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the residual $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$ and independent of the whole vector $x_{\mathcal C}$, with $\sigma^2_{\mathcal C}>0$.
- **L-10.** **A10 (Sparse pseudo-true model).** $|S_0^{\mathcal C}|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$.

(The ledger is a table and writes the bars of $|\mathcal C|$, $\|x_{\mathcal C}\|$ and $|S_0^{\mathcal C}|$ with escapes;
these are removed here, as in the Corollary 3 and Theorem 1 files. The texts are otherwise character for character;
checked by script against the "Exact statement" cells at `bf5f9795`. All ten rows have status "passed" there.)

### 2.3 Credibility routes

Every route below is the ledger's passed Test, and both round-1 drafts gave the same routes. No citation was verified
by a prover; the verifier's record of this run is `round1/CITE_VERIFY.md` (`419c0b56`). No row needs a new test. Sentences marked "derived" in §2.4 and in note 3 are derivations by the provers;
they are not part of any Test.

| Row | Route (ledger) | What the Test rests on | Fundamental test | Empirical test |
|---|---|---|---|---|
| L-08(a) | **F**; Literature supporting | F: the classical fixed-dimension sampling model, with the conditions under which the target exists (second moments), is unique (nonsingular $\operatorname{Var}(x_{\mathcal C})$) and is not degenerate ($\sigma^2_{\mathcal C}>0$). Supporting, verified, same form: Buja et al. (2019), §3.1–§3.2 and (4); Bühlmann and van de Geer (2015), §3, (5)–(6). Same type, not nested: Song and Liang (2015), Condition 4, Theorem 4, Corollary 2 | as left | not used |
| L-08(b) | **L**, implied by a verified stronger condition; same object | Bounded centred covariates (Bühlmann and van de Geer (2015), (A2)) give (b) (derived). Same object: the middle matrix $E[\delta^2\vec X\vec X^\top]$ of Buja et al. (2019), Proposition 7. Also holds under fourth moments (derived). Sufficient, necessity not claimed. Second moments of the candidates and of the residual separately do not control their product | none | not used |
| L-09 | **F**; and **L** for the reading under a larger model | F: A9′ is A1 (L-01) for the candidate data. L: a Gaussian linear model with a jointly Gaussian design satisfies A9′ for every candidate subset with nonsingular covariance (Wainwright (2009), §3; derived by Gaussian conditioning). Known limits in the row | as left | not used |
| L-10 | **L**, same form and strength; same object | The fixed-bound sparsity of L-02 applied to the projection; Bühlmann and van de Geer (2015), (A5)(b). Ledger Note 4: sparsity of the full model alone does not give A10 | none | not used |
| L-01 (through L-09) | **F**; Literature supporting | the Gaussian linear model with normal noise is the protocol's own example; it is the model whose likelihood defines the posterior. Supporting: Song and Liang (2015), model (1), density (2); Jiang (2007), set-up | as left | not used |
| L-02 (through L-10) | **L**, same form and strength | a bound on the number of nonzero coefficients that does not grow with $n$: Song and Liang (2015), (4); Narisetty and He (2014), Condition 4.3; Johnson and Rossell (2012), §2. The actual size may vary inside the bound | none recorded | not used |
| L-03 (cand.) | **F** | $p\le n^A$ is the protocol's own example | as left | not used |
| L-04 (cand.) | **L**, implied by a verified stronger condition | Rudelson and Zhou (2013), Definition 1.5; Vershynin (2018), Proposition 2.5.2 | none | not used |
| L-05 (cand.) | **L**, implied by a verified stronger condition; same type | Zhang and Huang (2008), (4.5); Bickel, Ritov and Tsybakov (2009), Assumption 2 | none | not used |
| L-06 (cand.) | **L**, same form and strength after rescaling | Fan and Lv (2008), Condition 3 | none | not used |
| L-07(a) (cand.) | **L**, implied by a verified stronger condition; same form | Zhang and Huang (2008), (4.5), for centred variables; Yang, Wainwright and Jordan (2016), Assumption B, the same form for the sample Gram matrix of a fixed design | none | not used |
| L-07(b) (cand.) | **L**, for the form and the rate only | Yang, Wainwright and Jordan (2016), (9a), and Castillo, Schmidt-Hieber and van der Vaart (2015), Theorem 5: the order $\sqrt{\log p/n}$, which is the order of the threshold when $\lvert\mathcal C\rvert\ge n^a$ for a fixed $a>0$. Rossell (2022), (9): the two-term rate $\log p+\tfrac12\log n$, which sets the order when $\lvert\mathcal C\rvert$ grows more slowly than every power of $n$ (Corollary 2 allows $\lvert\mathcal C\rvert=2$ at every $n$). Narisetty and He (2014), Condition 4.4, is a condition on the whole signal and only corroborates the rate. Never for the constant (ledger Note 2) | none | not used |

**Empirical route.** Not proposed for any row; no property and no threshold is named, and no experiment is asked
for. Every row has a passed Literature or Fundamental test.

**The Test of L-08, verbatim, from main `bf5f9795`** (one ledger cell, shown in its three parts: (a), (b), and the
note on (a) that the round-1 ruling appended; this is the Test that §1.2, §1.4 and notes 1, 2, 3, 5 are in line
with). Status of the row at that commit: "passed".

> **(a)** Route F (Fundamental): the sampling model (one i.i.d. sequence from one fixed law and a fixed finite candidate set, the classical fixed-dimension setting) with the conditions under which the target exists, is unique and is not degenerate. Finite second moments make the mean squared error finite. Nonsingular $\operatorname{Var}(x_{\mathcal C})$ makes the coefficient vector of the best linear predictor unique; with a singular covariance the predictor is still unique but its coefficients, and so $S_0^{\mathcal C}$, are not. $\sigma^2_{\mathcal C}>0$ keeps the target inside the working family, whose variance is positive; it excludes a response exactly linear in the candidates. Nothing is asked of the law of the response beyond $Ey^2<\infty$. Same ruling as L-28 (the array form). Literature, supporting, verified, same form for the moment and rank conditions: Buja et al. (2019), §3.1–§3.2 and (4), arXiv:1404.1578v4 p. 6 (square-integrable variables, full-rank $E[\vec X\vec X^\top]$, the target is the population least-squares functional and the response surface is not assumed linear; i.i.d. pairs, p. 11; an expository paper, 'stated without regularity conditions', p. 4); Bühlmann and van de Geer (2015), §3, (5)–(6), arXiv:1503.06426v1 p. 3 (i.i.d. rows, second moments, linear projection; stronger in the response law: additive noise independent of the covariates). Same type, not nested: Song and Liang (2015), Condition 4, Theorem 4 and Corollary 2, p. 957 (second moments of the subset; 'no exact multicollinearity' for the support result; a Gaussian linear full model). None of the three states $\sigma^2_{\mathcal C}>0$; that clause rests on Route F. Known limits: predictors or a response without second moments; exactly collinear candidates (a full set of dummy columns, compositional predictors); a candidate set chosen from the same data; a law that changes with $n$.

> **(b)** Route L (Literature), implied by a verified stronger condition: under (a), bounded centred covariates, $\lvert x_j-Ex_j\rvert\le C_2$ almost surely (Bühlmann and van de Geer (2015), (A2), arXiv:1503.06426v1 p. 4, stated there for covariates with mean zero), give $E\{(x_j-Ex_j)^2\varepsilon^2_{\mathcal C}\}\le C_2^2\,\sigma^2_{\mathcal C}$ and $E(x_j^2\varepsilon^2_{\mathcal C})\le(C_2+\lvert Ex_j\rvert)^2\sigma^2_{\mathcal C}<\infty$ (derived). Same object, verified: the variance of the least-squares score of the projection is the middle matrix $E[\delta^2\vec X\vec X^\top]$ of the limit law in Buja et al. (2019), Proposition 7, (16)–(18), arXiv:1404.1578v4 p. 15, where the moment condition is left implicit; its finiteness for the adjusted regressor follows from (A3) and (A7) in Bühlmann and van de Geer (2015) (remark after (A6), p. 5: 'The existence of $\omega_{p;jj}<\infty$ is implied by (A3) and (A7)'); (A6) itself is a lower bound. No source that could be read states $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ in these words. White (1980), International Economic Review 21(1), 149–170, is the expected place and is unreachable; the row does not depend on it. The condition also holds when $E\lVert x_{\mathcal C}\rVert^4<\infty$ and $Ey^4<\infty$ (Cauchy–Schwarz; derived). It is used as a sufficient condition; its necessity is not claimed. Known limits: candidates and a residual with second moments only; (A2) excludes Gaussian candidates (the source, p. 8: 'This is in conflict with assumption (A2)'), which are covered by the fourth-moment sentence when $Ey^4<\infty$.

> Note on (a) (Theorem 3 judge, phase 1 R1): Song and Liang's Corollary 2 is an inclusion result, in probability: the posterior probability of the models that contain the projected support tends to one, $\pi(\tilde{\mathbf s}\subset\xi\mid D_n^{\mathbf s})\to1$ in probability (journal p. 957). "The support result" in (a) is this result. No result of their §2.3 gives the exact projected support.

### 2.4 Points specific to this theorem

- **S-1 (Theorem 3 under the full model; a derivation).** Suppose the fixed law is a Gaussian linear model A1 on a
  larger predictor set, with left-out predictors, all with finite second moments, and $\operatorname{Var}(x_{\mathcal C})$
  nonsingular. Then A8(a) holds ($\sigma^2_{\mathcal C}\ge\sigma_*^2>0$). The residual is
  $\varepsilon_{\mathcal C}=\varepsilon+(\text{left-out signal})-(\text{its linear projection on the candidates})$, so A8(b)
  holds as soon as the candidates and the left-out signal have fourth moments (Cauchy–Schwarz for the second part;
  independence of $\varepsilon$ and $x$ for the first). No Gaussianity of the left-out part is needed. So, for a fixed law and a fixed candidate set, Theorem 3 covers the case that the L-09 row lists as a known limit of A9′ (an active left-out binary predictor): parts (i) and (ii) under second moments, and part (iii) when A8(b) also holds, for example when the candidates have fourth moments. A bounded left-out predictor does not give A8(b) by itself: it can fail when a candidate has no fourth moment.
- **S-2 (the designs of the paper, for Corollary 2; a derivation, not an empirical test).** The S1 and S2 suites draw
  rows $N_p(0,\Sigma)$ with $\Sigma_{jk}=\rho^{|j-k|}$, $\rho\in\{0,0.35,0.6,0.7\}$, and independent normal noise ([T1]
  §2.3, V-2, read against `Experiments/S1S2/specs/settings.tsv`, branch `exp/P1M`, `d97eecba`; [C3] phase-1 file,
  §2.3). For any candidate set fixed in advance: A9′ holds (jointly Gaussian rows, nonsingular covariance); the
  candidate A4 holds with $L=1$; the candidate A5 and A7′(a) hold at every $n$ with
  $c_\psi=\varphi^2=(1-|\rho|)/(1+|\rho|)$, because every principal block of this correlation matrix has smallest
  eigenvalue at least that number; the candidate A6 holds with the full-model $\bar\kappa$ (note 7); A10 holds with the fixed bound $s_{\mathcal C}=2s$, because $|S_0^{\mathcal C}|\le|S_0\cap\mathcal C|+2|S_0\setminus\mathcal C|\le2s$ at every $n$ (each left-out active predictor projects on its nearest candidate on each side only; ledger Note 4 on L-10). So, for this design family, the hypotheses of Corollary 2(i) hold for every candidate set fixed in advance with $|\mathcal C|\ge2$ (here $|\mathcal C|\le p\le n^2$). Those of (ii)(a) hold when, in addition, the projected support is not empty. It can be empty: at $\rho=0$ when no active predictor is a candidate, and by exact cancellation (for example $\mathcal C=\{2,4\}$, $S_0=\{1,2\}$, $\beta^*_2=-\rho\beta^*_1$). Part (i) still applies then. That the hypotheses hold says nothing about the size of the strong set: with $C_\beta>C_{\rm sel}(s_{\mathcal C},A)\ge45.25$ the scope note of the ledger (Note 2 on L-07) applies to (ii)(a) as it does to (ii)(b). In every tabulated cell of the full model the strong set is empty; the projected effects of a candidate subproblem were not tabulated. Two limits, as in [C3]: the simulations fit
  all $p$ predictors and are not themselves instances of the left-out case; the specification of the $p=10^6$ runs was
  not read. With equal correlation $\rho\in(0,1)$ and one left-out active predictor, $S_0^{\mathcal C}$ is all of $\mathcal C$ unless a coefficient cancels; when none cancels, A10 fails once $|\mathcal C|>s_{\mathcal C}$ (same ledger note).
- **S-3 (A9′ is strong, and says so).** Under A9′ the working model is correct for the candidates; the only
  misspecification Corollary 2 allows is that predictors were left out. The plain-English text says this in its first
  sentence. A response law that no Gaussian linear model fits is covered by Theorem 3 (fixed law) and by
  Corollary 2G (its families), not by Corollary 2.

## 3. Sketch

### 3.1 Theorem 3: the route of [PM], unchanged

Write $k=|\mathcal C|$, $T=S_0^{\mathcal C}$, $u=\varepsilon_{\mathcal C}$, $Z=(1,x_{\mathcal C}^\top)^\top$ (raw, uncentred),
$\Gamma=EZZ^\top$. The response law is arbitrary, so no Gaussian-likelihood identity of the truth is used anywhere
([PM] l.67–68).

1. **Population** ([PM] §2, Lemma M0). For every $S\subseteq\mathcal C$ the best linear predictor from $x_S$ exists and
   is unique, with risk $\sigma^2_S$. Normal equations: $E(Zu)=0$. If $S\supseteq T$ then $\sigma^2_S=\sigma^2_{\mathcal C}$
   and the coefficients are those of the target; if $S\not\supseteq T$ then $\sigma^2_S>\sigma^2_{\mathcal C}$ (the risk
   gap). $f_0$ is the unique maximiser of the expected Gaussian log score.
2. **Score algebra, every data set** ([PM] §3.1, Lemma F1). Once $\lambda_{\min}(X^\top X)\ge1$: for all $2^k$ models,
   $\log D_S=|S|\log(n+1)+O(1)$ and the ridge changes the residual sum of squares by less than 2. Here
   $\pi(S)\propto\varpi(S)D_S^{-1/2}(2b_0+Q_S)^{-\nu}$ is the closed form of the model posterior ([PM] (1.2)).
3. **Almost-sure limits** ([PM] §3.2, Lemma F2). By the strong law for the finitely many first and second sample
   moments, on one event $\Omega_0$ of probability one: eventually all candidates are retained, $K=k$, the sample
   Gram matrix has $\lambda_{\min}\ge(n-1)\lambda_{\min}(\operatorname{Corr}(x_{\mathcal C}))/2\ge1$, and
   $\mathrm{RSS}_S/(n-1)\to\sigma^2_S$ for every $S$.
4. **(ii) Inclusion** ([PM] §5). For $S\not\supseteq T$:
   $\log\{\pi(S)/\pi(\mathcal C)\}\le\log c_k+\tfrac k2\log(n+1)-\tfrac n2\log(1+\eta_S/2)\to-\infty$, with
   $1+\eta_S=\sigma^2_S/\sigma^2_{\mathcal C}>1$. Finitely many models.
5. **(i) Density** ([PM] §6). By (ii) only supersets of $T$ matter; they are tied in the limit, so each is treated
   separately. Hellinger reduction between two Gaussian conditionals with the same marginal (L-HELL at $f^\dagger=f_0$;
   the plug-in intercept and the cross term with $\bar x-Ex$ are handled explicitly). Given $S\supseteq T$: the
   variance is inverse-gamma with mean $\to\sigma^2_{\mathcal C}$ and variance $O(1/n)$ (Chebyshev); the coefficients are
   Gaussian with mean $\to\beta^{\mathcal C}_S$ and spread $O(1/n)$ (Markov). One null set serves all $\epsilon$.
6. **Score LIL** ([PM] §4, Lemma L; needs A8(b)). For each coordinate $j$ of $Z$, the variables $Z_{ij}u_i$, $i\ge1$, are i.i.d., centred, with finite variance (the intercept coordinate by $Eu^2=\sigma^2_{\mathcal C}$, the others by (b)). Different coordinates of one observation may be dependent. Hartman–Wintner for each of the finitely many coordinates, on the intersection $\Omega_1$ of the events of probability one:
   $\|\sum_{i\le n}Z_iu_i\|^2\le2(V+1)\,n\log\log n$ eventually.
7. **(iii) Exclusion** ([PM] §7). For $S\supsetneq T$, $d=|S\setminus T|$: exactly,
   $\mathrm{RSS}_T-\mathrm{RSS}_S=u^\top(P_{\mathbb Z_S}-P_{\mathbb Z_T})u\le\|\mathbb Z_S^\top u\|^2/\lambda_{\min}(\mathbb Z_S^\top\mathbb Z_S)=O(\log\log n)$,
   against the Occam factor $-\tfrac d2\log(n+1)$. So $\pi(S)/\pi(T)\to0$; with (ii), $\pi(T)\to1$. Then
   $1-\pi(T)<\tfrac12$ eventually, which gives $\mathrm{MPM}=\mathrm{HPM}=T$ for every tie rule (L-POST item 2,
   deterministic).

### 3.2 Theorem 3: where each part of A8 is used

| Part of A8 (L-08) | Where ([PM], section and lines) | For what |
|---|---|---|
| One i.i.d. sequence from one fixed law | §1, l.74–76; Lemma F2, l.185–211 (strong law; the event $\Omega_0$); Lemma L, l.222–233 (LIL; $\Omega_1$) | almost-sure limits along one path; one null set for all $\epsilon$ |
| $\mathcal C$ fixed, $\lvert\mathcal C\rvert<\infty$ | (1.3), l.106–108 (prior ratios bounded by $c_k$); §5, l.262–263, §6 (6.1), l.274–276, §7 Step 3, l.362 (sums over finitely many models); Lemma F2 (finitely many moments) | pathwise limits pass to the $2^k$ models without uniformity |
| $2\le\lvert\mathcal C\rvert$ | §1, l.102–104, 112–115 | at least two retained columns: the data set has a defined posterior |
| "Results concern $n\ge2\lvert\mathcal C\rvert$" | §1, l.103–105; Lemma F2(a), l.189–190 | $K=k$, so every subset of $\mathcal C$ is a model |
| (a) $Ey^2<\infty$, $E\|x_{\mathcal C}\|^2<\infty$ | §1, l.81–82; Lemma M0(a), (e), l.134–150; Lemma F2, l.197–201; §6 Step 1, l.293–295 | the risks and the log score are finite; integrability for the strong law; $E_x\Delta^2<\infty$ without truncation |
| (a) $\operatorname{Var}(x_{\mathcal C})$ nonsingular | Lemma M0(a), l.134–137 (uniqueness; $\Gamma_S\succ0$), M0(d), l.143–145 (risk gap), M0(e), l.131–132 (distinct parameters, distinct laws); Lemma F2(a), l.202–206 (sample Gram floor; hence Lemma F1); F2(c), l.211; §6 Step 3, l.318–320; §7 Step 1, l.341–344 ($\lambda_{\min}(\Gamma)>0$) | the target and its support are unique; the gap $\eta_S>0$ in (ii); bounded ridge and determinant corrections; spread of the coefficients in (i); the gain bound in (iii) |
| (a) $\sigma^2_{\mathcal C}>0$ | Lemma M0(a), l.125 ($1-\rho^2_{\mathcal C}>0$, $\tau^2>0$), M0(e), l.146–150; §5, l.255–256 (limit of the ratio); §6 Step 1, l.282, and Step 2, l.306–308; §7 Step 2, l.355–357 | $f_0$ is in the working family; the residual ratios have positive limits; $y$ is eventually non-constant |
| (b) $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ | Lemma L, l.222–233, only; consumed in §7 Step 1, (7.1), l.343–344 | finite variance of the scores, for the LIL; exclusion in (iii) |

Every part of A8 is used. (b) is used in (iii) only; without it the score sums are $o(n)$ by the strong law, which
does not beat $\tfrac d2\log n$ ([PM] l.367–368), and §3.5 (commentary) sketches a law on which the conclusion fails.

Classical theorems consumed: Kolmogorov's strong law (Lemma F2) and the Hartman–Wintner law of the iterated logarithm
(Lemma L); locators in §6. Checked deterministic lemmas consumed: the closed form and the spectral lemma (L-SCORE,
[PM] §0a), L-HELL, L-POST item 2. The manuscript sections on this branch (`Docs/Writing/manuscript/sections/`) contain
no proof of Theorem 3 or Corollary 2 (searched); the proof of record is [PM].

### 3.3 Corollary 2

**Reduction** ([PM] §8.1, Lemma R-M1, l.378–412). Under **A9′** the candidate data are i.i.d. with
$y=\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C}+\varepsilon_{\mathcal C}$, $\varepsilon_{\mathcal C}\sim N(0,\sigma^2_{\mathcal C})$
independent of $x_{\mathcal C}$: this is A1 for the candidate problem (a). Its truth is $f_0$, its support
$S_0^{\mathcal C}$, its standardised effects $b^{\mathcal C}_j$ (b); nonsingular $\operatorname{Var}(x_{\mathcal C})$ (in A9′) is
what makes $\beta^{\mathcal C}$, hence $S_0^{\mathcal C}$ and the centre of the size clause, unique. **A10** is A2 with
$s=s_{\mathcal C}$, and $2\le|\mathcal C|\le n^A$ (**A3**, candidate form) is A3 (c). The posterior
$\Pi(\cdot\mid D_n^{\mathcal C})$ is, data set by data set, the posterior of this problem, with the same convention for
other data sets; every quantity in the conclusions is a function of $D_n^{\mathcal C}$ alone, so each probability is a
probability under the law of the candidate data (d).

**(i)** The candidate problem satisfies A1–A3, and the candidate **A4–A6** are assumed. Theorem 1 ([T1] §1.2, with the
size clause) applied to it, verbatim, is display (2) ([PM] §8.2(i), l.416–419, read with the new statement of
Theorem 1; [T1] §3.4). Inside Theorem 1, A4 gives the probability of the design event, A5 the Gram floor and the
non-degeneracy condition (rate and size clause), A6 the energy and coefficient cost ([T1] §3.3).
Corollary 2(i) is proved in [T1F], Part C. Phase 2 of this run cites it and does not re-prove it. Its statement of
record is [LS] v1.2, Cor M1(i).
*Where each inherited condition enters, in the checked files (from Prover-A's round-1 draft).* A1 through A9′: the conditional Gaussian
calculation, [D12] D.0 and D.4 Step 1. A2 through A10: the size of the reference model and the constants uniform over
its actual size, [PD] §2.2, §3.3, §6 Step 0. A3: the model counts and the polynomial union over design failures, [PD]
§5–§6. A4: the sparse design concentration, and A5: the sample Gram floor on the logarithmic window, including the
non-degeneracy bound for the size tail, `Dept/wave2/shared/L-DES.md` §3 (iii), (v). A6 with that floor: signal energy
and coefficient cost, `Dept/a6_snr/BRIDGE.md` Lemma BR and L-DES §3 (iv)′. So the size clause holds under exactly the
assumptions of the density bound.
*Input of record for (i) (judge, J-3).* Corollary 2(i) is a signed statement with a signed proof ([T1F]). Phase 2 cites [T1F] for (i) and nothing else. It does not cite [C3]: Corollary 3 consumes Corollary 2, so the order is Theorem 1 → Corollary 2(i) → Corollary 3 (II-a). For the record, display (2) is also Lemma D⁺ as pinned in [C3] C.6 (same display, hypotheses, constants and threshold); the Corollary 3 REVISIT replaces that pin by a citation of Corollary 2(i).

**(ii)** With $1\le|S_0^{\mathcal C}|\le s_{\mathcal C}$, the candidate **A7′(a)** and $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$,
Theorem 2(a) applied verbatim gives (a); with the candidate **A7′(b)**, Theorem 2(b) gives (b) ([PM] §8.2(ii),
l.420–425). Inside Theorem 2: A4 for the design event, A5 for the weak-window floor, A6 with A7′(a) for the bound on
the effects, A7′(a) for the strong-window floor, A7′(b) for the sample beta-min ([T2] §3, l.147–151; the design
event and the floors are [T2] Lemma B.5, which also carries the population strong set into the sample strong set).
Given the design, A9′ supplies the independent normal errors for the Gaussian odds and the chi-square bounds
([T2] Part C). The PIP inequality holds because each membership error is contained in $\{S\ne S_0^{\mathcal C}\}$.
The expectation bound of Theorem 2(b) is [T2] Part D, (D.1).
*The one added line (C2-3).* [PM] did not consume the expectation form (its §0a, row "Thm S", says so). It transfers
by (d): the loss $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})$, set to 1 on data sets without a defined posterior, is a
function of the candidate data alone, so its $E^*$ is its expectation under the law of the candidate data, which is a
law sequence in the class of Theorem 2(b). The bound $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_Er_n$ is part
of the same conclusion (in Theorem 2: Markov's inequality at $\tfrac12$ and L-POST item 2).

**Interfaces** ([PM] §8.3, l.434–437), now read on the signed texts. (I-1) Theorem 1 and Theorem 2 hold for every
sequence of laws that satisfies their hypotheses, with $p$ and the law depending on $n$ ([T1] §1.1, [T2] §1.1, "Data").
(I-2) Their posterior is defined from the design that is fed in, with its raw number of columns, and uses no property
of predictors outside it (same places, "Posterior"). (I-3) Constants and thresholds are those of the candidate
problem: $s_{\mathcal C}$ for $s$, $|\mathcal C|$ for $p$, the candidate $n_c$ and $n_\beta$.

**Where each assumption is used in Corollary 2.**

| Assumption | Where | For what |
|---|---|---|
| A9′: i.i.d. pairs, $\mathcal C$ fixed before the data | Lemma R-M1(a), (d) | the candidate problem is an i.i.d. sampling problem with a deterministic design set |
| A9′: residual $N(0,\sigma^2_{\mathcal C})$, independent of $x_{\mathcal C}$, $\sigma^2_{\mathcal C}>0$ | Lemma R-M1(a), (b) | candidate A1: the hypothesis of Theorems 1 and 2 that carries their Gaussian-likelihood steps |
| A9′: $\operatorname{Var}(x_{\mathcal C})$ nonsingular | Lemma R-M1(b); [T1] §3.4 | uniqueness of $\beta^{\mathcal C}$, $S_0^{\mathcal C}$, $b^{\mathcal C}_j$ |
| A10 | Lemma R-M1(c) | candidate A2; $s_{\mathcal C}$ in every constant |
| A3 (cand.) | Lemma R-M1(c) | candidate A3 |
| A4, A5, A6 (cand.) | hypotheses of Theorem 1 ((i)) and of Theorem 2 ((ii)); used inside them ([T1] §3.3; [T2] §3) | design event; Gram floors; energy bounds |
| A7′(a) (cand.) | hypothesis of Theorem 2(a), (b) | strong-window floor; with A6, bounded effects |
| A7′(b) (cand.) | Corollary 2 (ii)(b), as a hypothesis. (ii)(a) does not assume it: only the number $C_\beta\,t_{n,\mathcal C}$ enters there, to define $J^{\mathcal C}_n$. | exact selection |

Every assumption is used. Corollary 2 introduces no new lemma.

### 3.4 What phase 2 would write (no mathematics changes)

[PM] is a pinned input of the signed Corollary 3 and is not edited. The final file cites [PM] §1–§7 at the pin for
Theorem 3 (or copies them), and writes out the changed lines: the statements (§0); Lemma R-M1 unchanged; §8.2(i)
replaced by a citation of [T1F], Part C (display (2); judge, J-3); §8.2(ii) with the signed Theorem 2 and the added
line of §3.3; the consumes rows "Thm D", "Thm S" replaced by [T1F] and [T2]; the prose rule T-34 ("Part (i) makes no coefficient or support claim" becomes
"no claim about which candidates or about coefficients", as [T1] O-5 says).

### 3.5 Remark: the moment condition (b) cannot be dropped from (iii) (commentary; not part of the signed statement)

*Claim.* Fix $\gamma\in(2,4)$. Let $\mathcal C=\{1,2\}$; $x_1$ Student's $t$ with $\gamma$ degrees of freedom (symmetric, continuous, $P(|x_1|>t)\sim c\,t^{-\gamma}$); $x_2\sim N(0,1)$; $\xi$ a fair random sign; the three
independent; $y=\xi\,|x_1|$. Then A8(a) holds, $S_0^{\mathcal C}=\emptyset$, $E|x_1\varepsilon_{\mathcal C}|^{a'}<\infty$
for every $a'<\gamma/2$, $E(x_1^2\varepsilon^2_{\mathcal C})=\infty$ (the score of $x_2$ has finite variance: $E(x_2^2\varepsilon^2_{\mathcal C})=Ex_1^2$), and
$\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to0$ in probability. Parts (i) and (ii) hold for this law; (iii) fails, also
in probability.

*Sketch (phase 2 line-checks it, or the remark is deleted; the statement does not depend on it).*
- *The law.* $Ey=0$, $Ey^2=Ex_1^2<\infty$ ($\gamma>2$). $\operatorname{Cov}(x_1,y)=E[\xi\,x_1|x_1|]=0$ and
  $\operatorname{Cov}(x_2,y)=0$. So $\beta^{\mathcal C}=0$, $\alpha_{\mathcal C}=0$, $\varepsilon_{\mathcal C}=y$,
  $\sigma^2_{\mathcal C}=Ex_1^2>0$, and $\operatorname{Var}(x_{\mathcal C})=\operatorname{diag}(Ex_1^2,1)$ is nonsingular: A8(a)
  holds and the target support is empty. $E(x_1^2\varepsilon^2_{\mathcal C})=Ex_1^4=\infty$ ($\gamma<4$).
- *The score sum is large.* $W_i=x_{i1}y_i=\xi_i\,x_{i1}|x_{i1}|$ are i.i.d., symmetric, with
  $P(|W|>t)=P(|x_1|>\sqrt t)\sim c\,t^{-a}$, $a=\gamma/2\in(1,2)$. So $n^{-1/a}\sum_{i\le n}W_i$ converges in law to a
  symmetric $a$-stable variable $\Lambda$, which has no atom at 0 (Feller (1971), §XVII.5, Corollary 2 and
  Theorem 3(ii), and §XVII.6 for the density; record V-4). Let $r$ be the sample correlation of $x_1$ and
  $y$. Since $\sum_i(x_{i1}-\bar x_1)(y_i-\bar y)=\sum_iW_i-n\bar x_1\bar y=\sum_iW_i+O_P(1)$ and
  $\hat s_1^2s_y^2\to(Ex_1^2)^2$,
  $$(n-1)\,r^2\big/n^{4/\gamma-1}\ \Rightarrow\ \Lambda^2/(Ex_1^2)^2,\qquad 4/\gamma-1>0 ,$$
  so $P\{(n-1)r^2\ge3\log n\}\to1$.
- *The posterior odds, exactly.* Almost surely both columns are retained and $y$ is not constant. For the model
  $\{1\}$: $X_1^\top\tilde y=(n-1)r$, $H_{\{1\}}=n^2$, $D_{\{1\}}=n$, $Q_{\{1\}}=(n-1)\{1-(1-1/n)r^2\}$; and
  $D_\emptyset=1$, $Q_\emptyset=n-1$, $w(1)/w(0)=1/3$ ([PM] (1.2), $k=2$). With $2b_0=0.02$ and $\nu\ge n/2$,
  $$\frac{\pi(\{1\})}{\pi(\emptyset)}=\frac13\,n^{-1/2}\Big(1-\frac{(n-1)^2r^2}{n(n-0.98)}\Big)^{-\nu}\ \ge\ \frac13\,n^{-1/2}\exp\Big\{\frac{(n-1)r^2}{3}\Big\}\qquad(n\ge3).$$
  On $\{(n-1)r^2\ge3\log n\}$ this is at least $\sqrt n/3$, so $\Pi(\emptyset\mid D_n^{\mathcal C})\le3/\sqrt n$. ∎

*Reading.* With A8(a) alone the empty target loses its posterior mass: the model $\{1\}$, whose candidate has a heavy-tailed score, has odds of order at least $\sqrt n$ against it. The gain in fit is of order $n^{4/\gamma-1}$, a power of $n$, against an Occam penalty of $\tfrac12\log n$. The residual here is heteroscedastic
(its size is $|x_1|$); with a residual independent of the candidates (b) is automatic (note 3). The index
$a=\gamma/2$ ranges over $(1,2)$, so no moment condition of order below 2 on the scores is enough. The boundary case
(infinite variance, normal domain of attraction) is open. If the remark is kept, the ledger sentence "its necessity
is not claimed" of L-08(b) stays true: what is shown is that the condition cannot be dropped, not that it is
necessary.

*Local arithmetic check (a few minutes; not a credibility test and not an Empirical-route result).* The exact
four-model posterior was computed from the closed form for $x_1\sim t_\gamma$, 200 data sets per cell (60 at
$n=10^6$). Share of data sets with $\Pi(\emptyset\mid D_n^{\mathcal C})<\tfrac12$ at $n=10^3,10^4,10^5,10^6$: 0.60, 0.78,
0.88, 0.97 for $\gamma=2.5$; 0.55, 0.58, 0.66, 0.93 for $\gamma=3$ (the exponent $4/\gamma-1$ is then $\tfrac13$, so
the drift is slow). Control, same variances but $y$ independent of the candidates: at most 0.005 in every cell, with
median $\Pi(\emptyset\mid D_n^{\mathcal C})$ from 0.970 to 0.999. The script is not in the repository. Phase 2 commits it with the proof file or drops these numbers; the argument does not use them.

## 4. Downstream

**Corollary 3 ([C3], signed).** Its header marks it REVISIT on "a change to either statement" of Theorem 3 or
Corollary 2. What it consumes, and what happens to it:

| Consumed in [C3] | Change here | Effect |
|---|---|---|
| Theorem 3(i), conclusion only (C.4) | none: (i) is character-identical | none |
| Theorem 3(ii), conclusion only (C.5; Lemma N4(i)) | none | none |
| Theorem 3(iii) (quoted once, F-1) | none | none |
| A8(a), A8(b) (rows) | none: Theorem 3 now quotes the row [C3] already uses | none |
| Lemma D⁺ (C.6): a pinned display of the proof of Theorem 1, "under the hypotheses of Corollary 2(i), with its constants $c_H$, $M_0$ and threshold $n_0(M)$" | Corollary 2(i) becomes that display, with the same hypotheses, constants, threshold and $C_1$ | Lemma D⁺ becomes a conclusion of Corollary 2(i). Edits in [C3], none mathematical, as listed in [T1] O-4: (II-a) cites Corollary 2(i) for $C_1$; C.6 cites Corollary 2(i) in place of the pinned lemma; the header pin line, Part D and F-7 follow. HQ started this REVISIT (citations and pins only) at the Theorem 1 signature. |
| Corollary 2(ii)(b), conclusion only (C.7; note 1; Lemma N4(ii)): $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$, "read as in [LS] Thm S note 5" | the same sentence, with the same $K_\varepsilon$, $n'_\varepsilon$ and starting indices; the pointer becomes "Corollary 2, meaning of $O_P$" | pointer only |
| "the example of [LS] Cor M1(ii)" (note 3; C.9) | the example moves to note 12 (commentary) | pointer only |
| O-7 of its phase-1 file ("Expectation form of (II-b). Not proposed, because [LS] Cor M1 does not carry the expectation bound.") | Corollary 2(ii)(b) now carries it | an expectation form of (II-b) becomes available; optional; not required and not proposed here |

So Corollary 3 is REVISIT for citations and pins only, by the rule in its own header; no step of its proof changes.
The pinned files [PM], [PD], [D12] are not edited.

**Theorem 2 + Corollary 1 ([T2], signed).** Nothing changes. Corollary 2 consumes Theorem 2; nothing flows back.
[T2] phase 1, O-11 is answered: Corollary 2(ii)(b) takes all conclusions of Theorem 2(b), and the expectation form is checked for the candidate problem (§3.3).
Theorem 2, note 4, points to "[LS] Cor M1(ii)" as the place of the $\sqrt2$ example; the place is now note 12 of
Corollary 2 (a pointer in a remark outside Theorem 2).

**Theorem 1 ([T1F], signed).** Corollary 2(i) here is §1.3 of Theorem 1's signed statement, word for word from "Then". Nothing in this run changes it; a change would be a change to a signed statement.

**Corollary 2G ([2G], signed).** Its mathematics is not touched: Part II(i) is stated with "the constants of Thm D",
and Part II(ii) lists its conclusions explicitly. Two sentences refer to Corollary 2 by name: Remark 1 ("Under A9′
the conclusions of Part II are Cor M1") stays true in the sense that they are among the conclusions of Corollary 2;
the plain-English sentence "Corollary 2 holds exactly as stated in three cases" refers to the v1.1 text, and should
read "the conclusions of Corollary 2 as locked at v1.1" once Corollary 2 carries the size clause and the expectation
bound, which Part II does not claim. The judge ruled (round 1): no REVISIT; the reading of that sentence is
"Corollary 2 as locked at v1.1"; it is a point for HQ, and the signed file is not edited. HQ has since recorded
that reading as ledger Note 7 (main `7464b947`): Corollary 2G Part II delivers Corollary 2 as locked at v1.1,
without the model-size clause; the size clause is not claimed under Corollary 2G.

**Theorems 4 and 5.** They do not use Theorem 3 or Corollary 2 (searched in `Dept/t4`, `Dept/t5`).

**Ledger.** Written to main at `bf5f9795` from the round-1 ruling: L-08 status "passed" (the mark "Thm M REVISIT
(wording only)" is cleared); a note on (a) at the end of its Test; its Evidence gains the round-1 ruling and V-1 with
the erratum to the Corollary 3 record. No row text and no users cell changed: the users cells already list "Thm M
(any law)" for L-08 and "Cor M1 (many candidates)" for L-01 … L-07, L-09, L-10. No NEW, no CHANGES, so no theorem
is marked REVISIT through the ledger.

**[LS]** (edited by the manager at the final signature; base v1.2, main `d7c14db3`, which already has item (i) of
Cor M1 and its plain English): A8 (the parenthesis in (b)); Thm M (title, plain English, notes); Cor M1 (item (ii),
the two parentheticals, notes (1)–(2), plain English of (ii)(b); and the lead of the plain English of (i), flag F-2
of §M2.1).

## 5. Open points; unreachable sources

- **O-1 (closed).** Theorem 1 + Corollary 2(i) are signed in final form ([T1F]). J-3 is ruled: phase 2 cites [T1F] for (i).
- **O-2 (closed; J-1).** (ii)(b) takes all conclusions of the signed Theorem 2(b). The v1.1 conclusions follow.
- **O-3 (closed; J-2).** The title is as proposed.
- **O-4 (the two commentary items).** For note 12 (the $\sqrt2$ example) nothing is left to line-check: phase 2
  cites Proposition SH of the signed Corollary 3 ([C3] C.9). The remark of §3.5 (A8(b) cannot be dropped) is
  line-checked in phase 2 or deleted; the stable limit theorem it uses has a verified locus (§6, V-4); its boundary
  case is open. Both items are outside the statement, and no signed sentence relies on them.
- **O-5 (available, not proposed: a rate in Theorem 3(iii)).** Under A8(a) and A8(b) the argument of [PM] §7 with the
  central limit theorem in place of the LIL gives $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(n^{-1/2})$: the gain of a
  superset is $O_P(1)$ and the underfitting models are exponentially small on the path. When $\emptyset\ne S_0^{\mathcal C}\ne\mathcal C$ this is the exact order, by the lower bound $1/(1+\sqrt{n+1})$ of Prop. LB ([T2] note 3, which needs $1\le s_0<p$). For the empty target the comparison with the singletons should give the same order (seat CA); not checked.
  It is in no checked file; adopting it is a statement change that needs its own phase-1 ruling. The almost-sure
  statement of (iii) would stay as it is. Neither prover proposes it.
- **O-6 (phase 2).** As §3.4. The pinned files [PM], [PD] and [D12] stay at their pins.
- **O-7 (closed).** The display of Song and Liang's Corollary 2 is $\pi(\tilde{\mathbf s}\subset\xi\mid D_n^{\mathbf s})\to1$ in probability (record V-1). The earlier record, `Dept/cor3/phase1/round1/CITE_VERIFY.md`, item 6(a), dropped "$\subset\xi$". The erratum is finding 3 of `round1/CITE_VERIFY.md` of this run and is noted in the Test and Evidence cells of L-08. The Corollary 3 files are not edited.
- **O-8 (not covered).** The specification of the $p=10^6$ runs is unread ([C3] O-8), so S-2 covers S1 and S2 only.
- **O-9 (Lean).** See §7.
- **O-10 (nothing disputed).** No prover and no council seat disputes that a statement is true, and nothing
  theorem-breaking was found in round 1 (judge). Round 2 is a fix-check; it adds no mathematics.
- **O-11 (owed in phase 2; from the round-1 ruling, none a gate for phase 1).** The transfer line for the expectation
  form of (ii)(b) (§3.3). The proof of (i) by citation of [T1F]. The law of the iterated logarithm cited from Einmahl
  and Li (2005), with Hartman and Wintner (1941) as the original attribution only, since it was not read. §3.5
  line-checked or deleted. The pinned files [PM], [PD], [D12] not edited in place. The outer-probability convention
  ruled by HQ for all five theorems applies.
- **O-12 (open remark; HQ, 2026-12-06; not in scope).** Whether the model-size clause of Corollary 2(i) carries
  over to Corollary 2G, Part II. Not examined in this run. Part II is stated and signed without it (ledger Note 7),
  and nothing here depends on it.

**Unreachable sources** (full reference and DOI, for the owner; none is needed for a row test or a proof step).
- H. White (1980). Using least squares to approximate unknown regression functions. *International Economic Review*
  21(1), 149–170. DOI 10.2307/2526245. Named in the Test of L-08(b) as the expected place of the moment condition;
  recorded unreachable in the Corollary 3 run (round 1, item 1); the row does not depend on it.
- H. White (1980). A heteroskedasticity-consistent covariance matrix estimator and a direct test for
  heteroskedasticity. *Econometrica* 48(4), 817–838. DOI 10.2307/1912934. Same record, item 2; not used.
- H. White (1982). Maximum likelihood estimation of misspecified models. *Econometrica* 50(1), 1–25. DOI
  10.2307/1912526. Same record, item 5; not used.
- P. Hartman and A. Wintner (1941). On the law of the iterated logarithm. *American Journal of Mathematics* 63(1),
  169–176. DOI 10.2307/2371287. Tried; JSTOR only; nothing waits on it.
- A. de Acosta (1983). A new proof of the Hartman–Wintner law of the iterated logarithm. *Ann. Probab.* 11(2),
  270–276. DOI 10.1214/aop/1176993596 (open access; the verifier's machine was refused; nothing waits on it).

## 6. Citations for the verifier

No citation was verified by a prover. Part A lists what earlier verifier records cover; the record of this run
confirms the cover for the use made here (18 references). Part B is verified in `round1/CITE_VERIFY.md` (`419c0b56`); all 23 DOIs confirmed. V-2(a) and (b) were unreachable; the
verified statement is V-2(c).

### Part A. Already in a verifier record (no new work)

| Reference | DOI | Row and role here | Record |
|---|---|---|---|
| A. Buja, L. Brown, R. Berk, E. George, E. Pitkin, M. Traskin, K. Zhang, L. Zhao (2019). Models as approximations I. *Statist. Sci.* 34(4), 523–544; arXiv:1404.1578v4 | 10.1214/18-STS693 | L-08(a) same form (§3.1–§3.2, (4), p. 6); L-08(b) same object (Proposition 7, (16)–(18), p. 15) | Cor 3 phase 1 R1 `CITE_VERIFY.md`, item 3 |
| P. Bühlmann and S. van de Geer (2015). High-dimensional inference in misspecified linear models. *Electron. J. Stat.* 9(1), 1449–1473; arXiv:1503.06426v1 | 10.1214/15-EJS1041 | L-08(a) same form (§3, (5)–(6), p. 3); L-08(b) stronger condition ((A2), p. 4; remark after (A6), p. 5); L-10 same object ((A5)(b), p. 5; Corollary 1 and Proposition 3, p. 8); L-09 known limits (p. 3) | Cor 3 R1 item 4 (with the round-2 erratum); Cor 3 R2 V-A2, V-A5b; B1 phase 1 R2 V-L10 |
| Q. Song and F. Liang (2015). A split-and-merge Bayesian variable selection approach for ultrahigh dimensional regression. *JRSS B* 77(5), 947–972 | 10.1111/rssb.12095 | L-01 supporting (model (1), density (2), pp. 947, 950); L-02, L-10 same form ((4), p. 950); L-08(a) same type, not nested (Condition 4, Theorem 4, Corollary 2, p. 957); L-05: Condition 3, p. 955, belongs to their selection theorem | T2 phase 1 R1 items 1–2; Cor 3 R1 item 6; T1 phase 1 R1 items 1, 15. The display of Corollary 2 is corrected by V-1 of this run |
| W. Jiang (2007). Bayesian variable selection for high dimensional generalized linear models: convergence rates of the fitted densities. *Ann. Statist.* 35(4), 1487–1511 | 10.1214/009053607000000019 | L-01 supporting (set-up, arXiv:0710.3458v1 p. 6) | T2 R1 item 17 |
| M. J. Wainwright (2009). Sharp thresholds for high-dimensional and noisy sparsity recovery using $\ell_1$-constrained quadratic programming (Lasso). *IEEE Trans. Inform. Theory* 55(5), 2183–2202; arXiv:math/0605740v1 | 10.1109/TIT.2009.2016018 | L-09 implied-by (§3, §3.1, p. 8; model only); L-07(a), case $J=\emptyset$ (condition (17), p. 8) | Cor 3 R1 item 7; T2 R1 (L-07(a) items) |
| H. Cramér (1936). Über eine Eigenschaft der normalen Verteilungsfunktion. *Math. Z.* 41, 405–414 | 10.1007/BF01180430 | L-09, the equivalence sentence (Satz 1, p. 406); not a test | Cor 3 R1 item 9 |
| P. Grünwald and T. van Ommen (2017). Inconsistency of Bayesian inference for misspecified linear models, and a proposal for repairing it. *Bayesian Anal.* 12(4), 1069–1103; arXiv:1412.3730v3 | 10.1214/17-BA1085 | related work, analogy only (note 9); neither a necessity claim for A9′ nor a proof step | Cor 3 R1 item 10 |
| N. N. Narisetty and X. He (2014). *Ann. Statist.* 42(2), 789–817; arXiv:1405.6545v1 | 10.1214/14-AOS1207 | L-02, L-10 same form (Condition 4.3, p. 11); L-07(b) (Condition 4.4, p. 11) | T2 R1 items 3(a)–(c) |
| V. E. Johnson and D. Rossell (2012). *JASA* 107(498), 649–660 | 10.1080/01621459.2012.682536 | L-02, L-10 same form (§2, p. 651) | T2 R1 item 16; T1 R1 item 4 |
| M. Shin, A. Bhattacharya and V. E. Johnson (2018). *Statist. Sinica* 28, 1053–1078; arXiv:1507.07106v4 | 10.5705/ss.202016.0167 | L-03 supporting (comment after Assumption 5, p. 14) | T2 R1 item 12 |
| M. Rudelson and S. Zhou (2013). *IEEE Trans. Inform. Theory* 59(6), 3434–3447; arXiv:1106.1151v1. R. Vershynin (2018). *High-Dimensional Probability*, Cambridge University Press | 10.1109/TIT.2013.2243201; 10.1017/9781108231596 | L-04 implied-by (Definition 1.5 and Theorem 1.6, pp. 5–6; Proposition 2.5.2, book pp. 24, 27) | T2 R1 items 10, 11 |
| C.-H. Zhang and J. Huang (2008). *Ann. Statist.* 36(4), 1567–1594; arXiv:0808.0967v1. P. J. Bickel, Y. Ritov and A. B. Tsybakov (2009). *Ann. Statist.* 37(4), 1705–1732; arXiv:0801.1095v3 | 10.1214/07-AOS520; 10.1214/08-AOS620 | L-05, L-07(a) implied-by ((4.5), p. 14); L-05 same type (Assumption 2 and the next paragraph, pp. 8–9) | T2 R1 items 9(c), 13 |
| J. Fan and J. Lv (2008). *JRSS B* 70(5), 849–911; arXiv:math/0612857v2 | 10.1111/j.1467-9868.2008.00674.x | L-06 same form (Conditions 2–3, pp. 24–25) | T2 R1 item 15(a) |
| Y. Yang, M. J. Wainwright and M. I. Jordan (2016). *Ann. Statist.* 44(6), 2497–2532; arXiv:1505.07925v1. I. Castillo, J. Schmidt-Hieber and A. van der Vaart (2015). *Ann. Statist.* 43(5), 1986–2018; arXiv:1403.0735v3. D. Rossell (2022). Concentration of posterior model probabilities and normalized $L_0$ criteria. *Bayesian Anal.*; arXiv:1806.04071v7 | 10.1214/15-AOS1417; 10.1214/15-AOS1334; 10.1214/21-BA1262 | L-06 same type ((7a), p. 7); L-07(a) same form (Assumption B, pp. 8–9; Definition 2.3, p. 7); L-07(b) form and rate (Corollary 1, (9a), p. 9; Theorem 5 and Corollary 1, pp. 13–14; (9), p. 11) | T2 R1 items 4(a)–(c), 5(a)–(b), 6 |

Item numbers are those named in the ledger's Evidence cells; where the ledger names a record without an item number
for the use made here, the record is named without one.

### Part B. Verified in this run (`round1/CITE_VERIFY.md`, `419c0b56`)

| # | Reference | DOI | Exact locus | Status and use |
|---|---|---|---|---|
| V-1 | Q. Song and F. Liang (2015), as in part A | 10.1111/rssb.12095 | Journal p. 957. Theorem 4, display (18): Hellinger consistency for the misspecified subset, almost surely, under Condition 4; full model (1) Gaussian linear (pp. 947, 956). Corollary 2: the display is $\pi(\tilde{\mathbf s}\subset\xi\mid D^{\mathbf s}_n)\to1$ in probability: inclusion of the projected support, in probability. A sentence after it says "if and only if"; no exclusion statement is displayed or proved | VERIFIED (`round1/CITE_VERIFY.md`, V-1). Used for note 1 (comparison with the literature; not a row test) and for the note on (a) in the Test of L-08. For Writing, not part of note 1: their remark (c), p. 958, says that their Corollary 2 fails under a cap on the model size; here the cap is not binding for $n\ge2\lvert\mathcal C\rvert$ (A8, last sentence). A derivation by the verifier, not checked by the council. |
| V-2 | Hartman–Wintner law of the iterated logarithm: for i.i.d. $W_i$ with $EW=0$ and $EW^2=\varsigma^2<\infty$, $\limsup_n\sum_{i\le n}W_i/\sqrt{2n\log\log n}=\varsigma$ almost surely. (a) P. Hartman and A. Wintner (1941). On the law of the iterated logarithm. *Amer. J. Math.* 63(1), 169–176. (b) A. de Acosta (1983). A new proof of the Hartman–Wintner law of the iterated logarithm. *Ann. Probab.* 11(2), 270–276. (c) U. Einmahl and D. Li (2005). Some results on two-sided LIL behavior. *Ann. Probab.* 33(4), 1601–1624 | (a) 10.2307/2371287; (b) 10.1214/aop/1176993596; (c) 10.1214/009117905000000198 | (c): §1, (1.1)–(1.2), p. 1601 | (c) is the statement of record; second statement: Durrett (2019), Theorem 8.5.2, p. 418 (author's posted 5th edition); (a) and (b) unreachable, not needed. Used in the proof of (iii), [PM] Lemma L; a classical theorem, cited in phase 2; not an assumption test |
| V-3 | Kolmogorov's strong law for i.i.d. integrable variables. N. Etemadi (1981). An elementary proof of the strong law of large numbers. *Z. Wahrsch. Verw. Gebiete* 55, 119–122 | 10.1007/BF01013465 | Theorem 1, p. 119 (pairwise independent, identically distributed, first moment; i.i.d. is a special case) | Theorem 1, p. 119, VERIFIED. Used in the proof of (i)–(iii), [PM] Lemma F2; classical |
| V-4 | Convergence of normalised sums to a stable law: i.i.d. symmetric $W_i$ with $P(\lvert W\rvert>t)\sim c\,t^{-a}$, $1<a<2$; then $n^{-1/a}\sum_{i\le n}W_i$ converges in law to a symmetric $a$-stable law (no centring), which has a density. W. Feller (1971). *An Introduction to Probability Theory and Its Applications*, Vol. II, 2nd ed., Wiley. R. Durrett (2019). *Probability: Theory and Examples*, 5th ed., Cambridge University Press | Feller: a book, no DOI; Durrett: 10.1017/9781108591034 | Feller §XVII.5, Corollary 2 (p. 578) and Theorem 3(ii) (p. 580); density §XVII.6 (p. 582); Durrett Theorem 3.8.2 (p. 186) | VERIFIED. Used in the remark of §3.5 (commentary) only; needed only if phase 2 keeps the remark |
| V-5 | The $\sqrt2$ example (note 12): no outside citation | — | Proposition SH of the signed Corollary 3 ([C3] C.9); also Theorem 2, note 4, with the check record named there, and [T2] §6.5 | nothing for the citation verifier, and for note 12 nothing is left to line-check: phase 2 cites Proposition SH; commentary |

No source outside part A is needed for a row test. V-2 and V-3 are cited by the proof in phase 2; V-1 by a note of
the statement and by the Test of L-08; V-4 only by commentary.

## 7. Delta for the Lean Department

For planning only. No Lean work was done and nothing below was compiled. Lean is held by the owner's gate; this delta goes to the Lean Department with that of Theorem 1 (`Dept/t1/THM1.md`, Part I) when Lean is reopened.

**L3-Δ0. Baseline.** `lean/thm1` at `721cbf6f`: `Lean/SmcBvs/Assumptions/Basic.lean` has predicates for A1–A6 only. There is no predicate for A8, A9′ or A10 and no declaration for Theorem 3 or Corollary 2; `Lean/*.md` names neither. So nothing compiled depends on either statement. The Lean rows of [PM] §10 are a plan of Wave 2, not code: Lemma L at tier 3 on the named axiom P6 (Hartman–Wintner, one-sided, registered in O-form), and "§8 Cor M1: as Thm D / Thm S (Thm S Step 6, the note (7) form, is not consumed)".

**L3-Δ1. Theorem 3: no formal change.** (i)–(iii) are unchanged. The hypotheses keep their shape: the sampling clause and (a) for (i)–(iii), and (b) as a separate added premise of (iii). The conclusions hold almost surely, with one null set for all $\epsilon$. The parenthesis deleted from A8(b) has no formal content. The title, the plain-English text and the notes are wording. P6 in O-form is enough for (iii).

**L3-Δ2. Corollary 2(i).** As [T1] L-Δ5: one more witness $C_1>0$; the draw event becomes $d_H(f,f_0)>\epsilon_n\ \lor\ |S|>|S_0^{\mathcal C}|+C_1M$ inside the one posterior probability, centred at the actual projected size of the candidate instance; hypotheses, $c_H$, $M_0$ and $n_0(M)$ unchanged. The sentence that $C_1$ is free of $L$ carries the caveat of [T1] L-Δ2.

**L3-Δ3. Corollary 2(ii)(a).** The conclusion of Theorem 2(a) for the candidate instance; no change in content. The case $J^{\mathcal C}_n=\emptyset$ is now explicit: the posterior probability is 1 on every data set with a defined posterior (set inclusion).

**L3-Δ4. Corollary 2(ii)(b) (judge, J-1).** Kept: the $O_P(r_n)$ bound and the PIP inequality. New against [LS] v1.1: two more witnesses $C_E$ and $n_E$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ and chosen before the sequence of laws. For every $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$ (candidate indices): $E^*\{1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\}\le C_Er_n$, with the loss equal to 1 on data sets without a defined posterior, and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\ge1-2C_Er_n$ in place of the limit. So the plan row of [PM] §10 for Cor M1 changes: the candidate instance also consumes the expectation form of Theorem 2 (Thm S Step 6).

**L3-Δ5. The old statements are consequences of the new ones.** (i): the old draw event is contained in the new one, and the posterior probability is monotone in the event. (ii)(b): $2C_Er_n\to0$ gives $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$. A caller of the v1.1 forms is not affected.

**L3-Δ6. Wording only (no formal content).** The setting of §1.1 written out; the convention for data sets without a defined posterior, which is that of Theorems 1 and 2; the notes of §1.5; the plain-English text.

*Confirmation of L3-Δ0 (both provers, round 2, 2026-12-06; asked by the ruling).* Prover-F checked the Lean
worktree (`BVS-wt/LEAN`): branch `lean/thm1`, head `721cbf6f`, clean working tree; the tree has not moved.
`Lean/SmcBvs/Assumptions/Basic.lean` defines `GaussianLinearModel`, `Sparsity`, `Dimension`, `SubGaussian`,
`NoNearCollinearity` and `BoundedSNR` (A1–A6) and no other assumption. A search of `Lean/SmcBvs` and of `Lean/*.md`
for A8, A9, A10, Thm M, Cor M1, Theorem 3, Corollary 2, "misspec" and "candidate" finds nothing. [PM] §10, l.487
and l.491, read as L3-Δ0 quotes them. The Lean delta of Theorem 1 is Part I of [T1F]. Prover-A's draft records the
same result ("The current Lean checkout confirms the baseline at `721cbf6f`"). Nothing in L3-Δ0 needs a
correction.
