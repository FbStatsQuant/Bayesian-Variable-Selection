# CP-A: plan for shortening Theorem 2 + Corollary 1 (Team T2)

**Status: v2 (2026-12-08). Signed by the T2 orchestrator. Astra's review of v1 (`audit/ASTRA_CPA.md`: sound with
fixes; 0 blockers, 5 major, 4 minor) is answered point by point in `audit/ASTRA_CPA_RESPONSES.md`; all nine findings are
accepted and are in this version. Not yet signed by HQ.**
Branch `dept/theory-t2-short`. Rules in force: `TEAM_RULES.md` (owner rule: same proof, only shorter; scope Thm 2 + Cor 1).
Inputs: nine audits in `audit/` (F2, F3, N1, N2, O1–O5), `PATH_GRAPH.md`, `LATER.md`.

**How far each number is checked.** Lengths "now" are measured (O1, O2). Lengths "after" are targets (±5 %) from drafted
text (F2, F3) and per-block counts, re-budgeted by Astra. Five reworded steps were re-derived by Astra and (three of
them) by the lead: all correct. Nothing has been rewritten yet; the full line check happens at CP-B.

**Changes from v1.** The union over missing predictors keeps its signed order (+3 lines). The one-direction bound with
$c_1=1/6912$ (old D2) is withdrawn; the signed constants stay. The redirect list for the §A.1 cut is complete (ten
occurrences in the misspecification branch, not four). The target is ≈ 495 lines ≈ 12.1 pp, not 480 / 11.7, and is
called a target, not a floor. The owner options carry Astra's mathematical qualifications. The Laurent–Massart citation
is now verified against the published paper.

## 1. Summary

1. **The proof of Theorem 2 (§A.3, 15.35 pp) uses none of §A.1.** Verified by reading (O1, O4, Astra), not only by labels.
2. **§A.1 holds a second complete proof of the same result** (the "auxiliary propositions" on selection):
   **≈ 885 tex lines ≈ 14.7 pp** of the 56. All its needed conclusions are covered by the signed Theorem 2 / Corollary 1
   and the lemmas of §A.3, with the same frozen constants. It also carries a few extra claims that nothing uses (§4.1).
   **Plan: delete it**, after the redirects of §4.1. This is the largest cut and it changes no proof.
3. **§A.3 itself, same proof only shorter: 15.35 pp → target ≈ 12.1 pp** (THM2.md §4: 631 → ≈ 495 lines, −21 %). The gain
   is inlined single-use lemmas, compressed constant bookkeeping, duplicated paragraphs written once, and cut recaps.
   No step, event, lemma role, union-bound order or constant of the signed proof changes. **No Lean statement changes.**
4. **The tools that §A.3 Parts A–B and §A.1 both prove** (19 pairs) should exist once: net ≈ −510 tex lines (≈ 8.4 pp) for
   the appendix, of which ≈ 5.3 pp is beyond item 2. Joint §A.1 cell: Team T1 decides, T2 co-signs.
5. **Lower than ≈ 12 pp.** A line census after drafting can move the target either way; Astra names three further
   same-proof savings, now in the plan. Route changes that would go further (to ≈ 10 pp) are listed in §6 as owner
   options. None is carried out. A sketch-level dossier for the two cheapest packages is being written
   (`PRIORITY2_DOSSIER.md`).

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
concentration B.1–B.3 11 %, design event B.4–B.5 10 %, size tail C.2 8 %. Per-step ledger: `audit/O1_ledger_usage.md` §1.2.

**Lean (BRIEF §2 metric):** the import closure of the Thm 2 mains is 75 files, 20,122 lines (16,104 code lines); 25
`ThmS` files (6,292 lines) are Thm 2-only, 50 files are shared with Thm 1. The signed Lean statement is the full
random-design theorem (Parts A–D, Steps 1–7). Per-step ledger: `audit/O2_lean.md` §1.2–1.3.

## 3. Critical path

Graph and item-level table: `PATH_GRAPH.md` (lead), confirmed clause by clause by F3 §I.0 (Parts A, B) and F2/N2 (C, D).
The shares below are allocations of the 657 lines of THM2.md §§3–4 (lines 126–782), converted to pages pro rata.

| region | ON path of Thm 2 / Cor 1 | NOTE (only the notes §1.4) | OFF path |
|---|---|---|---|
| §A.3 (15.35 pp) | ≈ 90 % (≈ 13.8 pp) | ≈ 4 % (≈ 0.6 pp): Lemma A.7, Step 8, the prior identity | ≈ 6 % (≈ 0.9 pp): roadmap, three "where the constant comes from" remarks, two recaps, by-product sentences |
| §A.1 (56 pp) | **0** | 0 | 14.7 pp are the older selection proof (T2's to cut); the rest is on Thm 1's or later results' paths, or duplicates (joint cell; LATER) |

So for Theorem 2 the long tangent is the §A.1 selection branch, not text inside §A.3.

## 4. The plan (same proof, only shorter)

### 4.1 Cut the §A.1 selection branch (T2-only; `audit/O4_A1_selection_branch.md`)

Pages are estimates from line positions (±0.1 per item; the notation tables are floats). "After" is the T2-only ledger;
joint-cell moves (§4.4) and the LATER list are not in it.

| §A.1 subsection | pages now | T2 cut | after | what goes |
|---|---|---|---|---|
| A.1.1 setting | 1.0 | 0.1 | 0.9 | roadmap clauses, the "five propositions" count, the $n_\beta$ clause |
| A.1.2 density aux. proposition | 0.3 | 0 | 0.3 | (heading no longer names selection) |
| A.1.3 selection aux. propositions | 1.1 | **0.9** | 0.2 | `thm:th-select`, `cor:th-fixed`, `rem:th-floor`, the rate sentence. `rem:th-thresholds` (17 lines) **stays**: T1's call, Cor 2G cites it; T1 trims it to $C_q$, $n_{C_q+1}$ and a pointer to Theorem 2 |
| A.1.4 misspecification aux. propositions | 1.3 | 0 | 1.3 | (LATER; redirects only) |
| A.1.5 notation tables | ≈ 3 | ≈ 0.3 | ≈ 2.7 | rows for selection-only symbols |
| A.1.6 tools | 6.0 | 0.03 | 6.0 | one sentence |
| A.1.7 cited results | 4.0 | **1.4** | 2.6 | `def:B-msharp`, `prop:B-cutoff`; (F$_\lambda$), (F$_w$), (BM), $J^{\rm samp}$ in `def:B-fd`; "Fixed-design selection"; `prop:B-fd`, `prop:B-fd-exp`, `prop:B-lb` |
| A.1.8 random design | 5.0 | **3.5** | 1.5 | `lem:B-floor` + setting, `rem:B-floor-scope`, `rem:B-csel`, "Classes of fixed designs", `lem:B-unif` |
| A.1.9 proof of the density proposition | 3.0 | 0 | 3.0 | — |
| A.1.10 proof of the selection propositions | 3.2 | **3.2** | 0 | `A0g_proof_S.tex` whole, incl. `prop:B-S-exp`, and its `\input` |
| A.1.11 proof of the misspecification propositions | 10.4 | 0 | 10.4 | (LATER; redirects only) |
| A.1.12 proofs of cited results | 17.5 | **5.2** | 12.3 | proof of `prop:B-cutoff`; `A0i` l.815–1109: `lem:B-aux-fd`, proofs of `prop:B-fd`, `-fd-exp`, `-lb` |
| **total** | **≈ 56** | **≈ 14.5 (≈ 868 tex lines)** | **≈ 41.5** | |

(Update after T1's CP-A, 2026-12-08: `rem:th-thresholds` stays, so the cut is ≈ 868 lines ≈ 14.5 pp, not 885 / 14.7;
redirect 1 below is then not needed, and of the ten occurrences in redirect 4 the two that point at that remark stay
live. T1's CP-A asks HQ (its D4) to remove the older misspecification branch now; if granted, redirect 4 reduces to the
citations inside `lem:B-red`(d). The joint cell is co-signed: `JOINT_COSIGN.md`.)

- **Why it is safe.** O4 compared each item with its §A.3 counterpart, and Astra re-checked the main ones by reading the
  tex: Theorem 2 implies `thm:th-select`; Corollary 1 implies `cor:th-fixed`; `lem:B-floor` and Lemma B.5 have the same
  items (o)–(vii) and constants; `eq:B-csel` and `eq:csel` give the same $C_*$, $c_0$, $C_{\rm sel}$, $C_q$. No auxiliary
  lemma of `A0i` becomes dead: each keeps a Thm 1 or later-result user.
- **Extra claims of the branch that nothing uses (cut as tangents, recorded here):** the cutoff at a general level
  $\varrho$; an explicit fixed-design constant $C_{\rm E}$ with narrower dependence; a sharper sufficient threshold
  $C_\beta>C_{\rm sel}/\sqrt{2a+1}$ when $p\ge n^a$; `rem:B-floor-scope`; the trivial dropped-column case of `prop:B-lb`.
- **Stays:** `def:B-fd` with (E), (C), (ND), $K$, and the $m_n(t)$ display, which gets a label (Thm 1; T1 lead agreed).
- **Redirects, to be made in the same change as the deletion:**
  1. $C_q$ "as in Remark `rem:th-thresholds`" at `A0a` 85–86, `A0b` 68, `A0c` 295–299 → `eq:csel` (same formula). Joint files: T1's edit.
  2. `A1_thm1.tex` 306: wrong pointer to `def:B-msharp` for $m_n(t)$ → the labelled $m_n(t)$ display (T1's edit).
  3. `A4_cor2g_part1.tex` 726, 760 (live `\ref`s to `lem:B-floor`(iii), (vi)) → `A2:design`(iii), (vi), or dropped. **Cleared by C2G** via the manager: no Cor 2G step depends on them. Line 637: a provenance note for the Writing Dept.
  4. Misspecification branch, **ten occurrences**: `thm:th-select` at `A0a` 226, 228 and `A0h` 17, 505, 547, 551, 556, 582 → `thm:select`, with the clauses named explicitly at `A0a` 228 (inclusion, PIP, limit), so that `cor:th-many` is not silently strengthened; `rem:th-thresholds` at `A0a` 231 and `A0h` 558 → the paragraph "Meaning of $O_P$" of Theorem 2. **Decision D4.**
  5. `A0_preliminaries.tex`: the `\input` of `A0g` and the roadmap sentences; `A0d` 3–16 and `A0i` 5–17: section heads.
  6. Lean doc-comments use the label name `thm:th-select` (5 places): rename when the Lean Dept next touches them.
- After the edit: a compile with a check for undefined references (Writing Dept).

### 4.2 Shorten §A.3 along its path

THM2.md lines; tex ≈ ×1.3; 1 page ≈ 41 THM2.md lines. Moves are charged at both ends.

| Part | now | target | how (kinds: tangent / duplicate / inline / bookkeeping / writing) | source |
|---|---|---|---|---|
| preamble | 18 | ≈ 14 | roadmap to ≤ 6 lines (tangent) | lead |
| A | 110 | ≈ 83 | A.7 (9 lines) moves next to its only use, note 3 (charged to D); application paragraphs folded into the statements; shape remark cut; the cutoff bound $s_0+m^\sharp_n\le C_m\log n$ stated once here for B.5(iv) and Part C | F3 S1–S3, O3 AB-5, Astra |
| B | 151 | ≈ 130 | B.4 inlined into B.5(ii), B.5(v) into (vi) (inline); B.1(iii) dropped, since A4 states $L\ge1$ (duplicate); the Chernoff calculation written once with the two signed parameter rows (duplicate); one size check for (iii) and (iv) (bookkeeping). **Signed constants $c_1=1/576$, $c_2=10^{-5}$ and the degenerate-direction step stay** | F3 S4, S5, S8–S10; O3; Astra |
| C | 257 | ≈ 191 | C.5 inlined into C.6; C.7(b), C.8 and the signal step become one lemma with the signed steps in the signed order; C.9 written once for a family of small models and applied as signed (to each $\mathcal U_j$; to all underfits under BM) (inline); $n_0$ listed once (duplicate); $\delta''_n,\rho_n,\upsilon_n,\epsilon_n$ lose their names, their bounds stay in $n_0$; C.2's density taken from the A.1/A.2 integral (bookkeeping); three remarks and the recap cut (tangent) | F2 §A (drafted text), N2, Astra |
| D | 95 | ≈ 75 | the Markov / failure-event argument written once for Steps 5, 6 and note 7 (duplicate); Steps 2–3 as one step; by-product and tie-rule sentences cut (tangent); + A.7 | F2 §A.4.5, N2 |
| **total** | **631** | **≈ 495 (−21 %)** | **15.35 pp → ≈ 12.1 pp** | |

- **Spread between seats.** For Parts C + D, F2 (Fable, drafted text) gave ≈ 256 lines and N2 (Neon, per-block counts)
  193. Astra judged F2 the credible one: N2 charges savings to the good-event reuse (an owner option), drops the size
  restriction in (G4) (declined) and under-budgets C.7–C.9. With Astra's corrections C + D is ≈ 266.
- **Checked rewordings (lead and Astra, independently):** C.4(d) uses its hypothesis only through $B\ge N/2$;
  $\Upsilon_n$, $q_n$ with $2^j$ in place of $e^{j\epsilon_n}$ is the signed $n_0$ condition $e^{2\epsilon_n}\le4$ (the
  half-bound is imposed on the new, larger $q_n$); the one size check for B.5(iii), (iv) against $C_q\log n$.
- **Frozen constants.** None moves. $j_0$: the anchored floor, the (G4) count, and the exponent
  $\frac{j_0+1}2\ge s_0(A+\frac12)+1$ that absorbs the large-$J'$ tail. The two clauses of $L_*$: $N_S\le\Delta_S/4$ and
  $L_*/32\ge s_0(A+1)+2$. The cap $E_n\le2N$ with $\nu\ge n/2$ gives $\min(V_S/8,n/5)$. The strict $c=C_\beta^2/16>c_0$
  gives $(1-\frac1n)c\ge L_*$ eventually. These are the links the derivation needs as they stand. Numerical slack exists
  in the rounding of $2s_0+3x$ to $C_*\log n$, in $E_n/N$, and in the prefactor envelope $n^{s_0(A+1)}$; the leading
  $1/[2(1-\delta_n)]$ of the superset exponent has none and is kept. $C_E$, $n_E$ keep their dependence on
  $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$; $n_{C_q+1}$ and $n_\beta$ stay outside $n_E$.

### 4.3 Old ↔ new correspondence (every main step)

| signed item | after | kind |
|---|---|---|
| A.1 slab integral (identity and minimum); A.3 invariance; A.5 weights and cutoff | kept (A.5(d) also carries the bound on $s_0+m^\sharp_n$) | bookkeeping |
| A.2 closed form | kept; the shape remark cut | tangent |
| identity of the two descriptions of the prior | kept, one line after A.2 (it justifies the signed model description) | writing |
| A.4 smoother and determinant (a)–(e), incl. $D_{S'}/D_S\ge1$ | kept; the application paragraph folded in | writing |
| A.6 summaries (1)–(3), extension by zero | kept; folded in | writing |
| A.7 rate lower bound | kept, moved into the notes block (Step 8) | tangent (move) |
| B.1 scalar facts | (i), (ii), (iv) kept; (iii) dropped | duplicate |
| B.2 sample variances ($\mathcal E_1$); B.3 lower isometry ($\mathcal E_2$), incl. degenerate directions | kept, signed constants; the Chernoff calculation written once | duplicate |
| identity (B.1) | kept, displayed for a general window $q$ (request of Cor 2G; same derivation) | writing |
| B.4 SNR and floor on $S_0$ | inlined into the proof of B.5(ii) | inline |
| B.5 (o)–(vii) | kept; (v) inlined into (vi), still for every $j$ | inline |
| Part C setting, classes, losses; **Theorem FD; good event (G1)–(G4)** | kept; statements of FD and of the event unchanged | writing |
| contrast coordinates; score ratio (C.1), also for sets outside $\Omega$ | kept | — |
| C.1 (a), (b); C.3; C.4(a), (b) | kept | — |
| C.2 size tail | kept, same six steps incl. its own scale event; stated at $m^\sharp_n$ | bookkeeping |
| C.4(c), (d) | kept, with constants in place of $\delta''_n$, $\rho_n$ | bookkeeping |
| C.5 one superset | step (a) of C.6, same proof | inline |
| C.6 superset sums | kept; $\Upsilon_n$, $q_n$ with $2^j$ | bookkeeping |
| C.7(a) | kept | — |
| C.7(b), C.8(a), C.8(b), (C.5) | one lemma C.7(b), signed order: Fit, Signal, Noise, Conclusion; same constants | inline |
| C.9 assembly | kept as a bound for a family of small models, same two cases; applied as signed | writing |
| threshold $n_0$; proof of Theorem FD | kept; one list; the union over $j\in J^{\rm samp}$ as signed | duplicate |
| Steps 1, 4, 7 | kept (zero extension off $\mathcal A_n$, maximum over $s_0'\le s$) | writing |
| Steps 2, 3 | kept, one step | writing |
| Steps 5, 6 | kept; cite one Markov statement (M) | duplicate |
| Step 8 notes 3, 5, 7, 8 | kept, compressed; note 7 = (M); A.7 here | duplicate |

Drafted text: `audit/F2_core_routes.md` §A.3–A.4, `audit/F3_partsAB_architecture.md` §I.A.

### 4.4 One copy of each tool (joint cell; T1 decides, T2 co-signs)

`audit/F3_partsAB_architecture.md` Part II (19 pairs), sent to the T1 lead. Most pairs have identical statements. For the
smoother and determinant bounds §A.3's copy is strictly stronger, so its text must be the one kept, or Part C changes.
Working assumption agreed with T1: one copy, located in §A.1; the surviving text is the shorter, at least as clear one;
the stronger statement where they differ; a pair that cannot serve both stays as two copies. Effect (F3, ±15 %): ≈ 525
duplicate tex lines leave §A.1; net ≈ −510 lines (≈ 8.4 pp), of which ≈ 187 lines are already in §4.1.
**Thm 2's own length does not fall by this: the text moves** (≈ 7.5 pp would stand in §A.3, ≈ 4.6 pp in the tools).

### 4.5 Index of the audit rows (BRIEF §5)

| audit table | adopted in §4 | conditional | declined or owner option |
|---|---|---|---|
| F2 §A.2 (Parts C, D) | A1–A10, A12–A17 | — | A11 (direct union) → RC-9; B1 → D6; C1–C7 → §6 |
| F3 §I.A–I.C (Parts A, B) | S1–S5, S8–S10 | — | S6 → RC-7; S7 → RC-10; X1 → D6; X2, X3 declined; R1–R5 → §6 |
| O3 §2 (Parts A, B) | AB rows matching S1–S5, S8–S10; AB-5 | AB-17 (one copy: §4.4) | AB-2 → RC-10; AB-13 → RC-7; O-1 → RC-6 |
| N2 §2 (Parts C, D) | rows matching F2's A-items | — | R-02/L-06 → RC-11; dropping the restriction in (G4): declined; RC-1…RC-4 → §6 |
| N1 §1 (cross-theorem) | X12 (selection branch: §4.1) | X1–X9 (one copy: §4.4) | X10 → RC-1 (as corrected); X11 → RC-3; O1 → ST-2 |
| O4 §8 (selection branch) | O4-1 … O4-5, O4-7 | O4-6 (one copy: §4.4) | RD1–RD5 → RC-3 |
| O2 §2.3 (Lean) | — (no Lean change in the plan) | LN rows → Lean handoff note (§8) | — |
| O5 (misspecification branch) | — | — | all → `LATER.md` |

## 5. Exact citations

| step | source | saving | status |
|---|---|---|---|
| C.1(a), the two chi-square tails | Laurent and Massart (2000), *Ann. Statist.* 28, §4.1, p. 1325, inequalities (4.3), (4.4) (the Comments after Lemma 1) | ≈ 4 lines | **Verified by Astra against the published paper**: with $D=d$ and unit weights the thresholds and directions are exactly those of C.1(a). The step $2\sqrt{dx}\le d+x$, the monotonicity in $d$ and part (b) keep their signed lines. Adopting it ends "the proof cites no paper": **decision D6** |

Not exact, declined: covariance concentration from Vershynin / Wainwright (unnamed constants, another hypothesis form);
a sub-Gaussian moment bound from Boucheron–Lugosi–Massart and a covering-number bound from Vershynin (2–3 lines each,
theorem numbers unconfirmed).

## 6. Route changes: options for the owner only (not carried out)

Each keeps the assumptions, the statement and the frozen constants unless said otherwise. Savings in THM2.md lines.

| id | option | saving | status and risk |
|---|---|---|---|
| RC-1 | **Size tail C.2 by the closed form and a Gamma lower bound**, in place of the Laplace window, the Taylor step and the event $\{E'\le2N\}$ | ≈ 10–14; several hundred Lean lines in `ThmS/FD/Size*` (file sizes, not a measured delta) | Correct with the square-root bound $\Gamma(\nu)\ge e^{-1/2}\nu^{\nu-1/2}e^{-\nu}$ (lead, F2, N2, Astra, independently). **Thm 1's own denominator step is not enough** (it gives $O(n)$, not $O(\sqrt n)$), and §A.1's older selection proof uses Taylor too: this corrects audit N1. A replacement proof of one step |
| RC-2 | **Good event without (G2)**: $\|P_{S_0\cup J}e_c\|^2=\|P_{S_0}e_c\|^2+\chi^2_J$ and one event for $S_0$. §A.1's `lem:B-aux-fd` does this. Also without (G4)'s own union bound, if (G3) keeps its unrounded threshold $5j+3j\log p+3\log n$ | ≈ 2–8 | Correct in these forms (Astra). The printed (G3) alone would not give $C_*$. An altered event |
| RC-3 | **Adopt §A.1's `lem:B-aux-fd` as the core** (RC-2's (G2) part, scale bounds on the good event, one superset lemma, a shared baseline for the underfitting step) | Part C ≈ 191 → ≈ 155 | same frozen constants (O4, N1); already written in the paper; but it is the older proof, not the signed one, and the Lean core follows THM2.md |
| RC-4 | One two-sided bound on $Q^c_T$ in place of the $\eta_n$ corrections | ≈ 10 | F2 only |
| RC-5 | One loss in Theorem FD in place of two | ≈ 4–9 | changes the Lean black box `FDConclusion` |
| RC-6 | One concentration statement for the design event (Cor 2G's `A4:lemE3` already is one), replacing B.1–B.4 | Part B ≈ 130 → ≈ 75 | different good event and net; new Lean design module |
| RC-7 | Drop B.3's degenerate-direction step by assuming $\Gamma_T\succ0$ | 4 | strengthens the hypotheses of a shared lemma; unchecked for Cor 3. Declined by the lead and by Astra |
| RC-8 | Untruncated chi-square moment in C.6, removing C.1(b) | ≈ 6 | N2 only |
| RC-9 | Direct sum over $\mathcal U=\bigcup_j\mathcal U_j$ for the inclusion loss | 3 | a valid inequality (lead, Astra); changes the union-bound order |
| RC-10 | One-direction bound stated once with upper threshold $\frac43$ ($c_1=1/576\to1/6912$) | 8 | arithmetic correct (O3, F3, lead, Astra); weakens the signed B.2 and the shared `prop:B-conc`, whose signal-event proof uses the centred clause. Only as a local Thm 2 variant |
| RC-11 | Scale and $E'$ bounds of C.2 taken on the good event (old D1) | ≈ 8–16 | correct (N2, lead, Astra); changes the decomposition of C.2, its inputs and an internal constant ($b_+$) |
| ST-1 | **Statement change (better constant):** $C_{\rm sel}=2\sqrt{c_0}$ in place of $4\sqrt{c_0}$, because $\theta^*_j\operatorname{sd}(x_j)/\hat s_j=\beta^*_j\operatorname{sd}(x_j)$ exactly, so the sample-variance loss cancels in the signal | — | The signal bound $\Delta_S\ge\frac{C_\beta^2}4\log n$ is right (F3, lead, Astra). **It cannot be had by changing a numeral**: Theorem FD's class is stated through $J^{\rm samp}(c)$ and $c>L_*$, so the fixed-design interface, B.5(vi) and the Lean statement would change. Owner only |
| ST-2 | Citing Thm 1's size clause in place of C.2 | ≈ 65; ≈ 850 Lean | blocked: it needs A4/A5 on a larger window than the frozen $n_{C_q+1}$ |

With RC-1, RC-2 (or RC-3), RC-4 and RC-6 the proof would be ≈ 400 lines ≈ 10 pp.

## 7. Decisions asked of HQ

- **D3. The notes.** Note 3 is a remark in Appendix B.2 of the paper; note 5 is printed only in §A.3 (as a complement).
  Their proofs are Lemma A.7 and Step 8. The plan keeps both, compressed (≈ 0.4 pp). Dropping either would change the
  signed §1.4 text.
- **D4. Ten references inside the misspecification branch** point at `thm:th-select` and `rem:th-thresholds`, which
  §4.1 deletes. That branch is "edit nothing now". Either allow these ten reference edits (§4.1, redirect 4; no other
  change), or the selection branch cannot go before Cor 3's turn, except for the parts nothing there cites
  (`A0g`, `lem:B-floor`, `lem:B-unif`, `lem:B-aux-fd`, the cited-result propositions: ≈ 13 of the 14.7 pp).
- **D5. One copy of the tools** (§4.4): T1's decision; I co-sign the form agreed with T1.
- **D6. The Laurent–Massart citation** (§5): verified and exact; ≈ 4 lines; the proof would no longer be free of
  citations. My default: adopt, since §A.1's copy of the chi-square lemma already cites it.
- (Old D1 and D2 are withdrawn as decisions: both are owner options now, RC-11 and RC-10.)

## 8. Lean

- **The plan of §4 needs no Lean change.** Theorem FD, the good event, the constants $1/576$, $10^{-5}$ and the six
  signed mains are untouched; inlining and renaming on paper leave the Lean lemmas valid (they stay finer than the paper).
- **Lean handoff items for the Lean Dept (from O2; no proof change; read, not built):** prune imports (≈ −3.6k code
  lines of the BRIEF metric; e.g. `FD/Frame` imports a 1,236-line file for 37 lines); dead code (≈ −430, of which 47 in
  `ThmS`); `gram_floor_one` is a verbatim copy of the shared `gram_floor` (−90); four proofs of $1\le\log n$ and other
  helper duplicates (≈ −40); merging the $Z^{\rm(i)}$ / $Z^{\rm(iv)}$ proofs (≈ −55). Estimated: 16.1k → ≈ 11.5k code
  lines. Items in shared files need the manager's coordination with Thm 1.
- A.7, B.4 and Step 8 notes 3, 5 have no Lean counterpart today. No prototype build is requested for CP-A.

## 9. Out of scope: the LATER list

`LATER.md`. Largest entry: the misspecification branch of §A.1 (≈ 749 tex lines ≈ 12.1 pp) is an older copy of
Thm 3 / Cor 2 that nothing depends on (O5); it can go at Cor 3's turn after its redirects. Other entries: ≈ 100 lines in
Thm 3, ≈ 60 in Cor 2G / Cor 3, ≈ 50 in Thm 4 / Thm 5. None is acted on, and none is verified by the lead.

## 10. Work after HQ signs CP-A

`WRITE_PLAN.md`: (W1) F2 writes Parts C–D, F3 Parts A–B, the lead integrates into `THM2_SHORT.md` with the
correspondence table; (W2) two Opus seats write the §A.1 edit list with the removed/merged lemma list and the Lean
handoff note; (W3) two Neon seats and one Opus line-check the short proof against the signed one, Astra reviews, the
Fables answer in writing. Then CP-B at once, with the Lean handoff note inside.

## 11. Not verified

- Page figures after the cut are estimates from line counts; a compile has not been run.
- F3's comparison of the 19 tool pairs was read by the lead and partly by Astra, not re-derived; its coverage of Thm 1's
  core rests on a grep.
- O2's Lean census ("dead" declarations, import closure) is by reading and `git grep`; nothing was built.
- The LATER savings are as reported by the audits.
