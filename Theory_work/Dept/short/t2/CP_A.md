# CP-A: plan for shortening Theorem 2 + Corollary 1 (Team T2)

**Status: DRAFT v1 (2026-12-08), signed by the T2 orchestrator after Astra's review; not yet signed by HQ.**
Branch `dept/theory-t2-short`. Rules in force: `TEAM_RULES.md` (owner rule: same proof, only shorter; scope Thm 2 + Cor 1).
Inputs: nine audits in `audit/` (F2, F3, N1, N2, O1–O5), `PATH_GRAPH.md`, `LATER.md`, `LEAD_NOTES.md`.

**How far each number is checked.** Lengths "now" are measured (O1, O2). Lengths "after" are estimates (±10–15 %) from
drafted text (F2, F3) or per-block counts. Every shortening is one seat's work unless marked "2 seats" or "lead
checked". Nothing has been rewritten yet; the full line check happens at CP-B.

## 1. Summary

1. **The proof of Theorem 2 (§A.3, 15.35 pp) uses none of §A.1.** Verified by reading (O1, O4), not only by labels.
   About 90 % of §A.3 is on the path to the statement; 6 % is tangent; 4 % serves only the notes.
2. **§A.1 holds a second complete proof of the same result** (the "auxiliary propositions" on selection). It is
   **≈885 tex lines ≈ 14.7 pp** of the 56. Every statement in it is implied by the signed Theorem 2 / Corollary 1 or by a
   lemma of §A.3, with the same frozen constants (O4, statement by statement). **Plan: delete it.** This is the largest
   single cut and it changes no proof.
3. **§A.3 itself, same proof only shorter: 15.35 pp → ≈ 11.7 pp** (THM2.md §4: 631 → ≈ 480 lines, −24 %). The gain is
   inlined single-use lemmas, compressed constant bookkeeping, duplicated paragraphs written once, and cut recaps.
   No step, event, lemma role or constant of the signed proof changes, and **no Lean statement changes**.
4. **The tools that §A.3 Parts A–B and §A.1 both prove** (19 pairs) should exist once. Net ≈ −510 tex lines (≈ 8.4 pp)
   for the appendix, of which ≈ 5.3 pp is beyond item 2. This is the joint §A.1 cell: Team T1 decides, T2 co-signs.
5. **Same-proof floor.** With items 2–4 the Theorem 2 material goes from 15.35 pp (+ 14.7 pp of duplicate in §A.1) to
   ≈ 11.7 pp in total, of which ≈ 7 pp stand in §A.3 and ≈ 4.7 pp in a Tools section shared with the other theorems.
   Going lower needs route changes: §6 lists them as owner options (≈ −2 pp more, to ≈ 9.5 pp). None is carried out.

## 2. Length now (measured)

| | Part A | Part B | Part C | Part D | preamble | total |
|---|---|---|---|---|---|---|
| THM2.md §4, lines (153–783) | 110 | 151 | 257 | 95 | 18 | **631** |
| `A2_thm2.tex`, lines | 161 | 185 | 326 | 106 | 42 | **820** |
| PDF pages (p115.36 → p130.71) | 2.60 | 2.94 | 6.19 | 2.58 | 1.04 | **15.35** |
| §A.1 used by the proof | | | | | | **0** |

(BRIEF §2 says pp 115–129; the section ends on p130.) Largest blocks: Lemma B.5 (9.4 % of the characters), Lemma C.2
(8.0 %), Lemma B.3 (6.8 %), Lemma A.4 (4.6 %), proof of Theorem FD (4.3 %); the ten largest hold 48 %. By function: the
superset/underfitting machinery C.4–C.9 with the proof of FD is 21 %, Part D 16 %, posterior algebra 15 %, design
concentration B.1–B.3 11 %, design event B.4–B.5 10 %, size tail C.2 8 %. Full ledger: `audit/O1_ledger_usage.md`.

**Lean (BRIEF §2 metric):** the import closure of the Thm 2 mains is 75 files, 20,122 lines (16,104 code lines); 25
`ThmS` files (6,292 lines) are Thm 2-only, 50 files are shared with Thm 1. The signed Lean statement is the full
random-design theorem (Parts A–D, Steps 1–7). Full ledger: `audit/O2_lean.md`.

## 3. Critical path

Graph and item-level table: `PATH_GRAPH.md` (lead), confirmed clause by clause by F3 §I.0 (Parts A, B) and F2/N2 (C, D).

| region | ON path of Thm 2 / Cor 1 | NOTE (only the notes §1.4) | OFF path |
|---|---|---|---|
| §A.3 (15.35 pp) | ≈ 90 % (≈ 13.8 pp) | ≈ 4 % (≈ 0.6 pp): Lemma A.7, Step 8, the prior identity | ≈ 6 % (≈ 0.9 pp): roadmap, three "where the constant comes from" remarks, two recaps, by-product sentences |
| §A.1 (56 pp) | **0** | 0 | 14.7 pp are the older selection proof (T2's to cut); the rest is on Thm 1's or later results' paths, or duplicates (joint cell; LATER) |

So for Theorem 2 the long tangent is the §A.1 selection branch, not text inside §A.3.

## 4. The plan (same proof, only shorter)

### 4.1 Cut the §A.1 selection branch (T2-only; `audit/O4_A1_selection_branch.md`)

| §A.1 subsection | pages now (≈) | T2 cut | what goes |
|---|---|---|---|
| A.1.1 setting | 1.0 | 0.1 | roadmap clauses, the $n_\beta$ clause |
| A.1.3 selection aux. propositions | 1.1 | **1.1** (all) | `thm:th-select`, `cor:th-fixed`, `rem:th-floor`, `rem:th-thresholds`, rate sentence |
| A.1.5 notation tables | ≈ 3 (floats) | ≈ 0.3 | rows for selection-only symbols |
| A.1.6 tools | 6.0 | 0.03 | one sentence |
| A.1.7 cited results | 4.0 | **1.4** | `def:B-msharp`, `prop:B-cutoff`, (F$_\lambda$), (F$_w$), (BM), $J^{\rm samp}$ in `def:B-fd`, "Fixed-design selection", `prop:B-fd`, `prop:B-fd-exp`, `prop:B-lb` |
| A.1.8 random design | 5.0 | **3.5** | `lem:B-floor` + setting, `rem:B-floor-scope`, `rem:B-csel`, "Classes of fixed designs", `lem:B-unif` |
| A.1.10 proof of the selection propositions | 3.2 | **3.2** (all) | `A0g_proof_S.tex` whole, incl. `prop:B-S-exp` |
| A.1.12 proofs of cited results | 17.5 | **5.2** | proof of `prop:B-cutoff`; `A0i` l.815–1109: `lem:B-aux-fd`, proofs of `prop:B-fd`, `-fd-exp`, `-lb` |
| **total** | | **≈ 14.7 pp (≈ 885 tex lines)** | |

- **Why it is safe.** O4 compared each item with its §A.3 counterpart: identical or weaker in every case, same $j_0$,
  $C_*$ ($=C_{\rm fd}$), $c_0$, $C_{\rm sel}$, $C_q$. Five items say slightly more (a sharper constant when $p\ge n^a$,
  an explicit $C_{\rm E}$, a general level in the cutoff, two remarks); nothing in the paper, the working proofs or Lean
  uses the extra. No auxiliary lemma of `A0i` becomes dead: each keeps a Thm 1 or later-result user.
- **Stays:** `def:B-fd` with (E), (C), (ND), $K$ and the $m_n(t)$ display (Thm 1; T1 lead agreed and will carry them).
- **Redirect list (needed before the cut):**
  1. $C_q$ "as in Remark `rem:th-thresholds`" at `A0a` 85, `A0b` 68, `A0c` 295–296 → `eq:csel` (main text, same formula). Joint files: T1's edit.
  2. `A1_thm1.tex` 306: wrong pointer to `def:B-msharp` for $m_n(t)$ → the $m_n(t)$ display (T1 knows).
  3. `A4_cor2g_part1.tex` 725–726, 760: "the computation of the two-floors lemma" → `A2:design`(iii), (vi). Mentions; the computation is written out in place. Later result: **listed, not edited** (`LATER.md` L-C2G-5).
  4. Inside the misspecification branch (`A0a` 221–232; `A0h` 17, 505, 547–559, 582): `thm:th-select` → `thm:select`. Valid as stated (same hypotheses, stronger conclusions). **See decision D4.**
  5. Lean doc-comments use the label name `thm:th-select` (5 places): rename when the Lean Dept next touches them.
- After the edit: a compile with a check for undefined references (Writing Dept).

### 4.2 Shorten §A.3 along its path

THM2.md lines; tex ≈ ×1.3; 1 page ≈ 41 THM2.md lines.

| Part | now | after | −% | how (kinds: tangent / duplicate / inline / bookkeeping / writing) | source |
|---|---|---|---|---|---|
| preamble | 18 | ≈ 14 | | roadmap to ≤ 6 lines (tangent) | lead |
| A | 110 | ≈ 92 | 16 | A.7 moves next to its only use, note 3 (tangent); application paragraphs folded into the statements; two remark sentences cut | F3 S1–S3, O3 |
| B | 151 | ≈ 120 | 21 | B.4 inlined into B.5(ii) and B.5(v) into (vi) (inline); B.1(iii) dropped, since A4 states $L\ge1$ (duplicate); the one-direction bound stated once for B.2 and B.3 (duplicate, **D2**); one size check for (iii) and (iv) (bookkeeping) | F3 S4–S10, O3 (2 seats on the main items) |
| C | 257 | ≈ 190 | 26 | C.5 inlined into C.6; C.7(b), C.8 and the signal step become one lemma with the same four steps; C.9 inlined into the proof of FD (inline); one underfitting display for both losses; $n_0$ listed once (duplicate); $\delta''_n,\rho_n,\upsilon_n,\epsilon_n$ lose their names, their bounds stay in $n_0$ (bookkeeping); three "where the constant comes from" remarks and the recap cut (tangent) | F2 §A (drafted text), N2; lead checked the three flagged rewordings |
| D | 95 | ≈ 66 | 31 | the Markov / failure-event argument written once for Steps 5, 6 and note 7 (duplicate); Steps 2–3 as one step; by-product and tie-rule sentences cut (tangent) | F2 §A.4.5, N2 |
| **total** | **631** | **≈ 480** | **24** | **15.35 pp → ≈ 11.7 pp** | |

- **Estimates differ between seats.** For Parts C + D, F2 (Fable, with drafted text) gives ≈ 256 lines; N2 (Neon, per-block
  counts) gives 193, and includes D1 below. I plan on F2's figure and treat N2's as the optimistic bound.
- **Lead's checks.** F2 flagged three rewordings for a second seat; I re-derived each and they hold:
  C.4(d) uses its hypothesis only through $B\ge N/2$; $\Upsilon_n$ with $2^j$ in place of $e^{j\epsilon_n}$ is the signed
  $n_0$ condition $e^{2\epsilon_n}\le4$; and $\mathcal U=\{S:|S|\le m^\sharp_n,\ S\not\supseteq J^{\rm samp}\}$ in place of
  $\bigcup_j\mathcal U_j$ is the argument the signed text already uses for $Z^{\rm(i)}$ (a factor $s_0$ leaves $C_{\rm FD}$).
- **Frozen constants.** $C_*$ stays the threshold of (G4); $c_0$ enters through $L_*\ge4C_*$ and $L_*/32\ge s_0(A+1)+2$;
  $j_0$ through the window of (F$_\lambda$) and the tail exponent; $C_q$ through $n_{C_q+1}$ and the two windows of B.5.
  The tight steps are (G4), $V_S\ge\frac14\Delta_S$, the cap $E_n\le2N$, $(2p)^{|J|}(n+1)^{|J|/2}$ and $(1-\frac1n)c\ge L_*$;
  everything else has slack and is where the bookkeeping is compressed (N2 §3.3).

### 4.3 Old ↔ new correspondence (every main step)

| signed item | after | kind |
|---|---|---|
| A.1 slab integral; A.3 invariance; A.5 weights and cutoff | kept | — |
| A.2 closed form; A.4 smoother and determinant; A.6 summaries | kept, compressed | writing |
| A.7 rate lower bound | kept, moved into the notes block (Step 8) | tangent |
| B.1 scalar facts | (i), (ii) kept; (iii) dropped; (iv) replaced by the one-direction bound | duplicate |
| B.2 sample variances ($\mathcal E_1$); B.3 lower isometry ($\mathcal E_2$) | kept: same events, reduction, net, union | duplicate (D2) |
| B.4 SNR and floor on $S_0$ | inlined into the proof of B.5(ii) | inline |
| B.5 (o)–(vii) | kept; (v) inlined into (vi) | inline, bookkeeping |
| Part C setting, classes, losses; **Theorem FD; good event (G1)–(G4)** | **kept verbatim** | — |
| C.1; C.3; C.4(a), (b) | kept | — |
| C.2 size tail | kept, same six steps; stated only at $m^\sharp_n$ | bookkeeping |
| C.4(c), (d) | kept, with constants in place of $\delta''_n$, $\rho_n$ | bookkeeping |
| C.5 one superset | step (a) of C.6, same proof | inline |
| C.6 superset sums | kept; $\Upsilon_n$, $q_n$ with $2^j$ | bookkeeping |
| C.7(a) | kept | — |
| C.7(b), C.8(a), C.8(b), (C.5) | one lemma C.7(b): Signal, Noise, Fit, Conclusion, same constants | inline |
| C.9 assembly | first paragraph of the proof of Theorem FD, same two cases | inline |
| threshold $n_0$; proof of Theorem FD | kept; one list; one display for both losses | duplicate |
| Steps 1, 4, 7 | kept | writing |
| Steps 2, 3 | kept, one step | writing |
| Steps 5, 6 | kept; cite one Markov statement (M) | duplicate |
| Step 8 notes 3, 5, 7, 8 | kept, compressed; note 7 = (M) | duplicate |

Full tables with the drafted text: `audit/F2_core_routes.md` §A.3–A.4, `audit/F3_partsAB_architecture.md` §I.A.

### 4.4 One copy of each tool (joint cell; T1 decides, T2 co-signs)

`audit/F3_partsAB_architecture.md` Part II (19 pairs), sent to the T1 lead. Most pairs have identical statements. For the
smoother and determinant bounds §A.3's copy is strictly stronger, so its text must be the one kept, or Part C changes.
Proposal: one Tools section before Thm 1, mostly with §A.3's text (Part A, B.1–B.3, C.1), plus ≈ 15 lines for items only
other results need. Effect (F3, ±15 %): ≈ 525 duplicate tex lines leave §A.1; net ≈ −510 lines (≈ 8.4 pp), of which
≈ 187 lines are already in §4.1. Thm 2's proof is unchanged apart from references. Lean already has this shape.
**Thm 2's own length does not fall by this: the text moves.** §A.3 would then be ≈ 7 pp, and the tools ≈ 4.7 pp.

## 5. Exact citations

| step | source | saving | status |
|---|---|---|---|
| C.1(a), the two chi-square tails | Laurent and Massart (2000), *Ann. Statist.* 28, Lemma 1 | 4–6 lines | The step is the same Chernoff computation, and §A.1's `lem:B-aux-chi`(a) already cites it. **Not checked against the source by anyone in this project** (three seats quote it from memory). Adopt only after a check against the paper; it also ends "the proof cites no paper". |

Nothing else is exact. Vershynin / Wainwright covariance results give unnamed absolute constants and another hypothesis
form than A4; a covering-number citation saves 2 lines with an unconfirmed theorem number. Both are declined.

## 6. Route changes: options for the owner only (not carried out)

Each keeps the assumptions, the statement and the frozen constants unless said otherwise. Savings in THM2.md lines.

| id | option | saving | status and risk |
|---|---|---|---|
| RC-1 | **Size tail C.2 by the closed form and a Gamma lower bound**, in place of the Laplace window, the Taylor step and the event $\{E'\le2N\}$. Thm 1's proof already does this (`lem:B-aux-core` Step 3) | ≈ 10–14; several hundred Lean lines in `ThmS/FD/Size*` (file sizes, not a measured delta) | Derived independently by the lead, F2 and N2; N1 found it in §A.1. A replacement proof of one step |
| RC-2 | **Good event without (G2)** (and, by F2, without (G4)'s own union bound): $\|P_{S_0\cup J}e_c\|^2=\|P_{S_0}e_c\|^2+\chi^2_J$. §A.1's `lem:B-aux-fd` already does the (G2) part | ≈ 2–8 | lead, F2, N2, N1, O4 agree on (G2). The (G4) part is F2 only; it changes how $C_*$ is read |
| RC-3 | **Adopt §A.1's `lem:B-aux-fd` as the core** (it contains RC-1 in part, RC-2, and a shared baseline for the underfitting step) | Part C ≈ 190 → ≈ 150 | same frozen constants (O4, N1); already written in the paper; but it is the older proof, not the signed one, and the Lean core follows THM2.md |
| RC-4 | One two-sided bound on $Q^c_T$ in place of the $\eta_n$ corrections | ≈ 10 | F2 only |
| RC-5 | One loss in Theorem FD in place of two | ≈ 4–9 | changes the Lean black box `FDConclusion` |
| RC-6 | One concentration statement for the design event (Cor 2G's `A4:lemE3` already is one), replacing B.1–B.4 | Part B ≈ 120 → ≈ 70 | different good event and net; new Lean design module |
| RC-7 | Drop B.3's degenerate-direction step by assuming $\Gamma_T\succ0$ | 4 | adds a hypothesis to a shared lemma; unchecked for Cor 3. I lean against |
| RC-8 | Untruncated chi-square moment in C.6, removing C.1(b) | ≈ 6 | N2 only |
| ST-1 | **Statement change (better constant).** F3: the sample-variance loss cancels for the signal, so the same proof would give $C_{\rm sel}=2\sqrt{c_0}$ in place of $4\sqrt{c_0}$ | — | **F3's derivation only, unchecked.** Changes a frozen constant: owner only |
| ST-2 | Citing Thm 1's size clause in place of C.2 | ≈ 65; ≈ 850 Lean | blocked: it needs A4/A5 on a larger window than the frozen $n_{C_q+1}$ |

With RC-1, RC-2 (or RC-3), RC-4 and RC-6 the floor would be ≈ 390 lines ≈ 9.5 pp. If the owner opens Priority 2, RC-1,
RC-2 and RC-3 are the cheapest: they are already written in the paper and agreed by several seats.

## 7. Decisions asked of HQ

- **D1. Scale event in C.2 (borderline).** The bound on $b=b_0s_y^2$ and on $\|e_c\|^2$ is proved twice: by Chebyshev on
  a separate event in C.2, and on the good event in C.4. On $\mathcal G_n$ both hold (N2 §4.2, re-derived by the lead), so
  C.2 could use $\mathcal G_n$ and drop its Chebyshev step (≈ −8 to −16 lines). It removes a duplicated estimate, but it
  reorders C.2 after the good event and changes an internal constant ($b_+$). **My reading: this is a change of
  decomposition, so it is not in the plan unless HQ rules it same-proof.**
- **D2. One-direction bound stated once** (Part B). Found independently by O3 and F3, same arithmetic. It moves the
  internal constant $c_1$ from $1/576$ to $1/6912$ and one window in B.3 from 2 to $\frac43$; $c_2$, every frozen
  constant and every index are unchanged. Lean numerals in `Design/B1.lean` would change (shared with Thm 1). In the plan
  if T1 and HQ agree; otherwise Part B is ≈ 128 lines.
- **D3. The notes.** Notes 3 and 5 are remarks in Appendix B.2 of the paper; their proofs are Lemma A.7 and Step 8. The
  plan keeps them, compressed (≈ 0.4 pp). Dropping the remarks would change the signed §1.4 text.
- **D4. Four pointers inside the misspecification branch** cite `thm:th-select`, which §4.1 deletes. That branch is
  "edit nothing now". Either allow these four reference edits (`thm:th-select` → `thm:select`, no other change), or the
  statement `thm:th-select` (21 lines) stays as a stub until Cor 3's turn.
- **D5. One copy of the tools** (§4.4): T1's decision; I co-sign the Tools-section form.

## 8. Lean

- **The plan of §4 needs no Lean change.** Theorem FD, the good event and the six signed mains are untouched; inlining
  and renaming on paper leave the Lean lemmas valid (they simply stay finer than the paper).
- **Lean handoff items for the Lean Dept (from O2; no proof change):** prune imports (≈ −3.6k code lines of the BRIEF
  metric; e.g. `FD/Frame` imports a 1,236-line file for 37 lines); dead code (≈ −430, of which 47 in `ThmS`);
  `gram_floor_one` is a verbatim copy of the shared `gram_floor` (−90); four proofs of $1\le\log n$ and other helper
  duplicates (≈ −40); merging the $Z^{\rm(i)}$ / $Z^{\rm(iv)}$ proofs (≈ −55). Estimated: 16.1k → ≈ 11.5k code lines.
  Items in shared files need the manager's coordination with Thm 1.
- A.7, B.4 and Step 8 notes 3, 5 have no Lean counterpart today. No prototype build is requested for CP-A.

## 9. Out of scope: the LATER list

`LATER.md`. Largest entry: the misspecification branch of §A.1 (≈ 749 tex lines ≈ 12.1 pp) is an older copy of
Thm 3 / Cor 2 that nothing depends on (O5); it can go at Cor 3's turn after five one-line redirects. Other entries:
≈ 100 lines in Thm 3, ≈ 60 in Cor 2G / Cor 3, ≈ 50 in Thm 4 / Thm 5. None is acted on.

## 10. Work after HQ signs CP-A

1. Write `THM2_SHORT.md` (new file; the signed file is not edited): F2 on Parts C–D, F3 on Parts A–B, lead on the
   integration and the correspondence table. Opus seats port to tex (`A2_thm2_short.tex`) and prepare the §A.1 edit list.
2. Line check of the short proof by two independent seats (one Neon, one Opus) against the signed proof, step by step.
3. Astra reviews; the Fables answer each point in writing.
4. CP-B: short proof, length ledger before/after, removed/merged lemma list with users, correspondence table, Lean
   handoff note, `LATER.md`.

## 11. Not verified

- Page figures after the cut are estimates from line counts; the notation-table rows are floats.
- F3's comparison of the 19 tool pairs was read by the lead, not re-derived; its coverage of Thm 1's core rests on a grep.
- The Laurent–Massart statement is from memory.
- O2's "dead" Lean declarations are checked by `git grep` only; nothing was built.
- ST-1 (slack in $C_{\rm sel}$) is one seat's derivation.
