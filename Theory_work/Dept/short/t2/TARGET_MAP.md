# Team T2 target map (preliminary, 2026-12-08)

Status: **preliminary**. Page counts are from `main.pdf` heading positions (pdftotext); targets are provisional until the
audits land (firm numbers in CP-A). Graph data: `audit/A1_itemgraph_auto.md` (label-based; prose references not seen).

## 1. The critical path of Theorem 2 / Corollary 1

**Finding (label graph; being verified by reading, O1/O4/N1).** The paper proof of Theorem 2, §A.3 (`A2_thm2.tex`,
pp 115–129), references **no §A.1 label**. Its path is: assumptions → §A.3 Part A (posterior algebra) → Part B (design
event) → Part C (fixed-design core) → Part D (transfer) → statement. **0 of the 56 pages of §A.1 are on the path of
Theorem 2.** The only outside reference to an `A2:*` label is `A2:closedform` from `B_assumptions.tex`.

§A.1 carries an older, parallel proof of the same result (the "auxiliary propositions" `thm:th-select`, `cor:th-fixed`
with their proof §A.1.10 and their cited results), which nothing outside §A.1 references by label except `lem:B-floor`
(Cor 2G, 2 refs) and the definitions `def:B-fd`, `def:B-msharp` (Thm 1).

## 2. §A.1 by subsection: pages now, owner, provisional target

| § | content (file) | pages now | on path of | owner | provisional target |
|---|---|---|---|---|---|
| A.1.1 | setting (`A0a` 1–72) | 47–48 (≈1) | T1 + later | T1 (T2 co-signs) | T1's call |
| A.1.2 | density aux. prop. (`A0a`) | 48 (≈0.3) | T1 side | T1 | T1's call |
| A.1.3 | **selection aux. props** `thm:th-select`, `cor:th-fixed`, `rem:th-floor` (`A0a` 89–161) | 48–49 (≈1) | nothing (duplicate of Thm 2 / Cor 1) | **T2** | **0** |
| A.1.4 | misspecification aux. props (`A0a` 162–246) | 49–51 (≈2) | later theorems at most | unassigned: T2 audits (O5) | pending O5 |
| A.1.5 | notation tables (`A0b`) | 51–52 + floats (≈3) | index only | joint | shrinks with the cuts |
| A.1.6 | deterministic tools (`A0c`) | 52–59 (≈6) | T1, Cor 2G, Cor 3, Thm 3 | T1 (T2 co-signs) | one-copy merge with §A.3 Part A (F3, N1) |
| A.1.7 | cited results (`A0d`) | 59–63 (≈4) | T1 (part); **selection part ≈1 p: nothing** | T1 / **T2 for `prop:B-fd`, `-fd-exp`, `-lb`, `-cutoff`** | T2 part: **0** |
| A.1.8 | random design (`A0e`) | 63–68 (≈5) | `lem:B-des`: T1, Cor 2G, Cor 3; **`lem:B-floor`, `lem:B-unif` (≈3 pp): Cor 2G cites `lem:B-floor` twice** | T1 / **T2 for floor + unif** | T2 part: **0** after redirect to `A2:design` |
| A.1.9 | proof of density prop. (`A0f`) | 68–71 (≈3) | T1 (part) | T1 | T1's call |
| A.1.10 | **proof of selection props** (`A0g`) | 71–75 (≈4) | nothing | **T2** | **0** |
| A.1.11 | proof of misspecification props (`A0h`, 643 lines) | 75–85 (≈10) | `lem:B-pop` (Cor 3), `lem:B-red` (T1, Cor 3); Thm 2 note 4 names `lem:B-aux-below` | unassigned: T2 audits (O5) | pending O5 |
| A.1.12 | proofs of cited results (`A0i`, 1109 lines) | 85–102 (≈18) | T1 + Cor 2G (aux lemmas, core, transfer); **`lem:B-aux-fd` and the proofs of the selection cited results (≈5–6 pp): nothing** | T1 / **T2 for the selection part** | T2 part: **0** |
| | **T2-owned selection branch, total** | **≈14–15 pp** | | | **0** (pending O4's statement-by-statement check and redirect list) |

## 3. §A.3 (the path itself): pages now and provisional target

**Superseded in part (OWNER RULE, 2026-12-08: same proof, only shorter).** The targets and levers below were written
before the rule and include route changes (the Stirling step in Lemma C.2, the merged scale event, one concentration
statement, one union-bound template). Those are now owner options only. The same-proof target for §A.3 will be set at
CP-A from the audits; expect it to be above the ≈8 pp shown here.

| Part | pages now | provisional target (self-contained) | main levers |
|---|---|---|---|
| A. algebra of the posterior | 116–119 (≈3) | ≈1.5 | on-path items only; one copy of tools (shared with §A.1.6) |
| B. design event | 119–121 (≈2.5) | ≈1.5 | one concentration statement; only the tails used |
| C. fixed-design core | 121–128 (≈7) | ≈4 | Lemma C.2 collapses (Stirling bound replaces the Laplace step; scale event merged into the good event); one union-bound template for (G1)–(G4); uniform constants |
| D. transfer, Thm 2, Cor 1, complements | 128–130 (≈2) | ≈1 | cut complements and by-products |
| **total** | **15** | **≈8** (≈5–6 if every tool is proved once for the whole appendix) | |

## 4. Open ownership / coordination points for the manager
1. The misspecification branch (§A.1.4, §A.1.11, ≈12 pp) is on the path of neither Thm 1 nor Thm 2. T2 is auditing it
   (O5) unless the manager assigns it elsewhere.
2. One-copy tools: §A.3 Parts A–B and §A.1.6/§A.1.7/§A.1.8/§A.1.12 prove the same tools twice. Removing one copy is a
   joint-cell decision (T1 decides, T2 co-signs). F3 and N1 are preparing the comparison and the redirect table.
