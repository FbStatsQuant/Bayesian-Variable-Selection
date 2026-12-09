# Critical-path graph of Theorem 2 + Corollary 1 (draft v0, lead, 2026-12-08)

Status: **draft by the lead from a full read of `Theory_work/Dept/t2/THM2.md` §4** (line numbers are THM2.md's; the tex
port `A2_thm2.tex` follows it lemma by lemma). To be reconciled with the audits (O1 use counts, F2/N2 for Parts C–D,
F3/O3 for Parts A–B) and with the manager's §A.1 usage map (branch `dept/theory-short-a1map`) when they land.

Classes: **ON** = on the path from the assumptions to the signed Theorem 2(a), (b) and Corollary 1.
**NOTE** = needed only for the notes that travel with the statement (THM2.md §1.4; in the paper they are remarks in
Appendix B.2, `B2_result_remarks.tex`, not part of the theorem environment). **OFF** = needed by nothing.

## 1. The path

```
A1–A6, A7'(a) [, A7'(b)]                                  signed statement
   │                                                           ▲
   ▼                                                           │
D Step 1  unit noise  ◄── A.3(i) ◄── A.2 ◄── A.1               │
   │                                                           │
   ▼                                                           │
D Step 2  design event A_n  ◄── B.5 (o),(i)–(vii)              │
   │                             ▲      ▲        ▲             │
   │                 B.2 (E_1) ──┘      │        └── B.4 (A6 + floor on S_0)
   │                   ▲           B.3 (E_2(q))  A.5(d) (size of m♯ for (iv))
   │                 B.1(i),(iii),(iv)   ▲
   │                                   B.1(ii),(iii)
   ▼
D Step 3  on A_n the posterior is a fixed-design posterior  ◄── A.3(ii), B.5(vi),(vii)
   │
   ▼
D Step 4  integrate over the design (Fubini) ──► (D.1)  ◄── Theorem FD, B.5(o)
   │                                                 ▲
   │      Theorem FD  ◄── C.2 (size tail)  ◄── A.1, A.4(e), A.5(d), C.1(a)
   │                  ◄── C.3 (good event G1–G4)  ◄── C.1(a)
   │                  ◄── C.6 (superset sums) ◄── C.5 (one superset) ◄── C.4(b),(d), A.4(b),(c),(d),(e)
   │                  │                        ◄── C.1(b), A.5(c)
   │                  ◄── C.9 (underfitting mass) ◄── C.7(a), C.6
   │                  │                            ◄── (C.5) ◄── C.8 ◄── C.7(b) ◄── C.4(c),(d), A.4(b),(c),(d),(e), A.5(a)
   │                  ◄── (C.1) score ratios ◄── A.2;   C.4(a) ◄── (G1), (E)
   ▼
D Step 5  part (a): Markov + A.6(3)
D Step 6  part (b): (D.1), Markov, A.6(1), A.6(2)
D Step 7  Corollary 1: arithmetic on A7'(b)
D Step 8  notes 3, 5, 7, 8  ◄── A.7, A.6(1), B.5(o)            [NOTE]
```

## 2. Item-level classification of §A.3 / THM2.md §4

| item | THM2.md lines | class | consumed by |
|---|---|---|---|
| §3 organisation; "where each assumption enters"; Plan | 126–159 | OFF (roadmap; keep ≤ 6 lines) | — |
| Standing notation | 161–169 | ON | all |
| A.1 slab integral | 173–185 | ON | A.2; C.2 (contrast marginal); C.2 (denominator: min formula) |
| A.2 closed form | 187–197 | ON | A.3, A.7, (C.1) |
| prior: the two descriptions agree | 199–200 | NOTE (a claim of the setting §1.1, not of the theorem) | — |
| A.3 invariance (i), (ii) | 202–208 | ON | Step 1; Step 3 |
| A.4 (a) | 213, 221–222 | ON | (b)–(d) |
| A.4 (b) | 214, 223–224 | ON | C.4(b), C.5, C.7(b) |
| A.4 (c) | 215, 224–226 | ON | C.4(c), C.5, C.7(b) |
| A.4 (d) | 216, 226–227 | ON | A.7, C.5, C.7 |
| A.4 (e) | 217–219, 227–233 | ON | A.7, C.2, C.5, C.7 |
| A.5 ratio, (a) | 238–239, 247 | ON | C.7(a), A.7 |
| A.5 (b) | 240, 247–248 | ON | A.5(d) only (single use) |
| A.5 (c) | 241, 248–251 | ON | C.6(b) only (single use) |
| A.5 (d) | 242–245, 251–255 | ON | B.5(iv), C.2, C.3 ($C_m$) |
| A.6 (1) | 259, 263–264 | ON | Step 6; note 5 |
| A.6 (2) | 260, 264–265 | ON | Step 6 |
| A.6 (3) | 261, 265 | ON | Step 5 (single use, one line) |
| A.7 rate lower bound | 271–279 | **NOTE** | note 3 only |
| B.1 (i)–(iv) | 287–298 | ON | B.2, B.3 |
| B.2 sample variances | 300–311 | ON | B.5(o),(i),(ii),(v),(B.1) |
| B.3 lower isometry | 313–352 | ON | B.5(o),(B.1) |
| B.4 SNR and floor on $S_0$ | 354–360 | ON | B.5(ii) only (single use) |
| B.5 (o)–(vii), (B.1) | 362–430 | ON | Steps 2–4; (o) also note 3 |
| Part C setting, class, Theorem FD statement | 432–457 | ON | Step 2, Step 4 |
| contrast coordinates, (C.1) | 459–470 | ON | all of Part C |
| C.1 (a), (b) | 472–483 | ON | C.2, C.3; C.6(b) |
| C.2 size tail | 485–525 | ON | proof of FD |
| good event G1–G4; C.3 | 527–547 | ON | C.4–C.9 |
| "(G4) is where $C_*$ comes from" | 549 | OFF (motivation) | — |
| sequences $\delta_n,\delta''_n,\rho_n$ | 551–555 | ON (bookkeeping) | C.4–C.9 |
| C.4 (a)–(d) | 557–573 | ON | C.5, C.7 |
| C.5 one superset | 575–585 | ON | C.6 only (single use) |
| $\epsilon_n$ | 587–588 | ON (bookkeeping) | C.6 |
| C.6 superset sums | 590–602 | ON | C.9, proof of FD |
| C.7 (a), (b) | 604–618 | ON | C.9; C.8 |
| C.8 (a), (b) | 620–631 | ON | (C.5) only (single use) |
| C.9 assembly | 633–645 | ON | proof of FD |
| "This is where $j_0$ comes from" | 647–648 | OFF (motivation) | — |
| threshold $n_0$ | 650–654 | ON (bookkeeping) | Part C |
| proof of Theorem FD | 656–681 | ON | Step 4 |
| "The two parts of $L_*$ are used here" | 663–664 | OFF (motivation) | — |
| "Use of the class hypotheses in Part C" | 683–687 | OFF (recap) | — |
| Step 1; losses | 691–703 | ON | |
| Step 2 | 705–711 | ON | |
| Step 3 | 713–721 | ON | |
| Step 4, (D.1) | 723–735 | ON (line 735, the by-product remark, is OFF) | |
| Step 5 | 737–747 | ON (the closing remark on tie rules, 746–747, is OFF for (a)) | |
| Step 6 | 749–760 | ON | |
| Step 7 | 762–766 | ON | |
| Step 8 notes 3, 5, 7, 8 | 768–782 | **NOTE** | Appendix B.2 remarks |

## 3. Lines on and off the path (THM2.md §3–§4, lines 126–782 = 657 lines)

| class | lines (approx.) | share |
|---|---|---|
| ON | ≈ 590 | ≈ 90 % |
| NOTE (A.7, prior remark, Step 8) | ≈ 27 | ≈ 4 % |
| OFF (roadmap, motivation, recaps, by-product remarks) | ≈ 40 | ≈ 6 % |

**Reading.** Inside §A.3 the proof already runs along its path: tangents are about 6 % (10 % with the notes). The
owner's "long tangents" are real, but they sit in **§A.1**, of which **0 pages are on the path of Theorem 2**, and which
holds a second complete proof of the same result (≈14–15 pp). So for Theorem 2 the big cuts are (1) the §A.1 selection
branch, and (2) the tools that §A.3 Parts A–B and §A.1 both prove (one copy for the whole appendix). Inside §A.3 the
same-proof gains are inlining of single-use items (A.5(b), A.5(c), A.6(3), B.4, C.5, C.8), compression of the
bookkeeping ($\delta_n,\delta''_n,\rho_n,\epsilon_n,\upsilon_n,\eta_n$, $n_0$), and tighter writing.

## 4. Decisions this graph raises (for CP-A)
1. **Notes.** Notes 3 and 5 are stated in Appendix B.2 of the paper (`B2_result_remarks.tex:49`), and their proofs are
   Lemma A.7 and Step 8. Cutting those proofs would leave stated remarks unproved. Default: keep, compressed, marked NOTE.
   Dropping the remarks themselves would change the signed §1.4 text: an owner option.
2. **Which copy of the tools is kept** (joint cell with Team T1).
3. **§A.1's `lem:B-aux-fd`** proves the fixed-design core with the same constants by a slightly different, shorter
   argument (no scale event, no (G2) union bound). Under the same-proof rule the signed §A.3 proof stays; adopting
   those differences is an owner option.
