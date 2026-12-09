# O1: paper length ledger and lemma usage map, Theorem 2 + Corollary 1 (CP-A)

Author: O1 (Opus 5.5, Team T2). Date: 2026-12-08. Checkout: branch `dept/theory-t2-short` at 8685d29b (THM2.md and
`A2_thm2.tex` identical to tag `proof-thm2-original`; `main.pdf` built 2026-12-07 from d5167480, not recompiled).

**Method and accuracy.**
- *THM2.md:* exact line ranges. "n" = non-blank lines; "chars" = characters (THM2.md lines are hand-wrapped at about
  120 characters, but display formulas make lines uneven, so chars is the fairer size measure).
- *A2_thm2.tex:* exact line ranges, non-blank lines.
- *PDF:* page positions from `pdftotext -layout` (xpdf 4.00; no `-bbox` mode, no python PDF library installed). A
  position is page + (line index)/(text lines on that page). **Approximate, about $\pm0.03$ page per block boundary.**
  Totals per Part are reliable to about $\pm0.05$ page.
- *Use counts:* every explicit citation in THM2.md §4 (lines 153–783), found by grep and then read by hand.
  Implicit uses (an event or a symbol used without naming the lemma) are listed where they matter.

---

## 0. Headline numbers

| measure | §A.3 / THM2.md §4 total | Part A | Part B | Part C | Part D | preamble |
|---|---|---|---|---|---|---|
| THM2.md §4, raw lines (153–783) | **631** | 110 (171–280) | 151 (281–431) | 257 (432–688) | 95 (689–783) | 18 (153–170) |
| THM2.md §4, non-blank lines | **542** | 93 | 126 | 224 | 84 | 15 |
| THM2.md §4, characters | **58,366** | 9,832 (16.8%) | 12,989 (22.3%) | 24,826 (42.5%) | 9,197 (15.8%) | 1,522 (2.6%) |
| `A2_thm2.tex`, raw lines (1–820) | **820** | 161 (43–203) | 185 (204–388) | 326 (389–714) | 106 (715–820) | 42 (1–42) |
| `A2_thm2.tex`, non-blank lines | **677** | 129 | 150 | 271 | 91 | 36 |
| PDF pages (§A.3) | **15.35** (p115.36 → p130.71) | 2.60 | 2.94 | 6.19 | 2.58 | 1.04 |
| §A.1 (`A0*.tex`, pp 47–102) used by the proof | **0 lines, 0 pages** (verified, §1.3) | | | | | |

- §A.3 **ends on p130**, at about 70% of the page, where §A.4 (Theorem 3) starts. BRIEF §2 says "pp 115–129": the true
  range is p115 (36% down) to p130 (71% down), 15.35 pp.
- Part C is 42% of the proof by characters and 40% of the PDF pages. The ten largest blocks hold 48% of the characters (§1.4).
- **§A.3 is self-contained.** It cites nothing in §A.1 (§1.3). Thm 2's paper length is §A.3 alone.
- **Outside users of the proof's lemmas** (§2.1): only Part A, plus one tex `\ref`.
  - **THM3.md:** a real dependence on A.1 (identity), A.2, A.4(a)(b)(c)(e) and A.6 items 1–2.
  - **THM1.md:** a real dependence, for its commentary Part D (note 6, Prop. S, Prop. C), on A.2, A.4(a)(d)(e), the
    sentence after A.4, and A.5.
  - **`B_assumptions.tex:14`:** `\ref{A2:closedform}`.
  - **`A3_thm3.tex:89/98/103/109`:** four `\todo{import: THM2 Part A …}`.
  - **Nothing outside the proof uses** a Part B, Part C or Part D item. This covers COR2G, COR3, THM4, THM5, the main
    text and every non-ThmS Lean file.
  - **Free for Part B, Part C and Part D:** renumbering, merging or removing there touches only THM2's own
    bookkeeping (§3, §5, §6 of THM2.md), the `A2_thm2.tex` preamble and the Lean `ThmS` docstrings.

---

## 1. Length ledger

### 1.1 Per Part, by kind of text

THM2.md non-blank lines (characters in brackets); tex non-blank lines; PDF pages.

| Part | lemma statements | lemma proofs | remarks after proofs | settings / definitions / commentary | total |
|---|---|---|---|---|---|
| Preamble (Plan, standing notation) | — | — | — | md 15 (1,522); tex 36; pdf 1.04 | md 15; tex 36; pdf 1.04 |
| A (A.1–A.7) | md 36; tex 56; pdf 1.08 | md 49; tex 65; pdf 1.50 | md 7 (A.2, A.4, A.6 remarks); tex 7 | header md 1 | md 93; tex 129; pdf 2.60 |
| B (B.1–B.5) | md 37; tex 51; pdf 0.83 | md 83; tex 93; pdf 2.03 | md 2 (B.5); tex 2 | header + setting md 4; tex 4; pdf 0.08 | md 126; tex 150; pdf 2.94 |
| C (C.1–C.9, Thm FD) | C.1–C.9: md 40, tex 60, pdf 1.14; FD: md 5, tex 6, pdf 0.18 | C.1–C.9: md 98, tex 116, pdf 2.80; proof of FD: md 23, tex 25, pdf 0.51 | md 5 (C.3, C.5, C.9); tex 5 | setting, contrast coordinates, good event, sequences, $n_0$: md 48, tex 54, pdf 1.43; "use of class hypotheses": md 5, tex 5, pdf 0.13 | md 224; tex 271; pdf 6.19 |
| D (Steps 1–8) | — | Steps 1–8: md 82, tex 89, pdf 2.52 | — | header md 2; tex 2; pdf 0.06 | md 84; tex 91; pdf 2.58 |
| **All** | md 118 | md 253 + Part D 82 | md 14 | md 75 | **md 542; tex 677; pdf 15.35** |

**Why the tex preamble is longer** (36 tex lines against md 15): `A2_thm2.tex` 1–42 adds three things.
- The outline of THM2.md §3 (tex 6–19).
- "Where each assumption enters" (tex 21–25).
- The list of elementary facts of THM2.md §8, merged into the Plan (tex 27–31, 1,430 characters).

Together they are about 0.6 pp of the 1.04 pp preamble. Tex Step 8 (801–820, 2,328 characters) is also longer than
md Step 8 (1,470): it restates the "$\mathrm{PIP}_j>q$" rule and the in-probability form as complements.

### 1.2 Per block (exact ranges)

The stmt/proof split is given for lemmas. For settings and Steps the whole block is in the "stmt" column. PDF pages are
approximate ($\pm0.03$). PDF numbers: A.1–A.7 = Lemmas A.55–A.61; B.1–B.5 = A.62–A.66; Thm FD = Proposition A.67;
C.1–C.9 = A.68–A.76.

| block | THM2.md range | md stmt: n | md proof: n | md remark n | md total n | md chars | tex range | tex stmt | tex proof | tex rem. | tex total | pdf stmt | pdf proof | pdf total |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Preamble (Plan + standing notation) | 153–170 | 153–170: 15 | — | 0 | 15 | 1522 | 1–42 | 36 | — | — | 36 | — | — | 1.04 |
| Part A header | 171–172 | 1 | — | — | 1 | 36 | 43–44 | 1 | — | — | 1 | — | — | 0.02 |
| Lemma A.1 slab integral | 173–186 | 173–178: 5 | 179–186: 7 | 0 | 12 | 1269 | 45–64 | 7 | 9 | 0 | 16 | 0.18 | 0.16 | 0.34 |
| Lemma A.2 closed form (+ prior-descriptions remark 199–201) | 187–201 | 187–189: 3 | 190–198: 8 | 2 | 13 | 1357 | 65–86 | 5 | 10 | 2 | 17 | 0.10 | 0.27 | 0.37 |
| Lemma A.3 invariance | 202–209 | 202–205: 3 | 206–209: 3 | 0 | 6 | 638 | 87–100 | 5 | 5 | 0 | 10 | 0.05 | 0.06 | 0.11 |
| Lemma A.4 smoother/determinant (+ remark 235–237) | 210–237 | 210–220: 10 | 221–234: 13 | 2 | 25 | 2713 | 101–136 | 14 | 15 | 2 | 31 | 0.30 | 0.44 | 0.74 |
| Lemma A.5 prior weights, cutoff $m^\sharp_n$ | 238–256 | 238–246: 8 | 247–256: 9 | 0 | 17 | 1772 | 137–163 | 12 | 11 | 0 | 23 | 0.27 | 0.27 | 0.54 |
| Lemma A.6 posterior summaries (+ extension by zero 267–270) | 257–270 | 257–262: 5 | 263–266: 3 | 3 | 11 | 1198 | 164–187 | 9 | 7 | 3 | 19 | 0.14 | 0.15 | 0.29 |
| Lemma A.7 rate lower bound | 271–280 | 271–273: 2 | 274–280: 6 | 0 | 8 | 849 | 188–203 | 4 | 8 | 0 | 12 | 0.04 | 0.15 | 0.19 |
| Part B header + setting | 281–286 | 4 | — | — | 4 | 397 | 204–209 | 4 | — | — | 4 | — | — | 0.08 |
| Lemma B.1 scalar facts | 287–299 | 287–291: 4 | 292–299: 7 | 0 | 11 | 1337 | 210–228 | 6 | 9 | 0 | 15 | 0.07 | 0.23 | 0.30 |
| Lemma B.2 sample variances | 300–312 | 300–304: 4 | 305–312: 7 | 0 | 11 | 1264 | 229–247 | 6 | 9 | 0 | 15 | 0.08 | 0.24 | 0.32 |
| Lemma B.3 lower isometry | 313–353 | 313–318: 5 | 319–353: 31 | 0 | 36 | 3942 | 248–294 | 7 | 33 | 0 | 40 | 0.15 | 0.70 | 0.85 |
| Lemma B.4 SNR floor | 354–361 | 354–357: 3 | 358–361: 3 | 0 | 6 | 542 | 295–308 | 5 | 5 | 0 | 10 | 0.06 | 0.05 | 0.11 |
| Lemma B.5 design event (+ remark 429–431) | 362–431 | 362–384: 21 | 385–428: 35 | 2 | 58 | 5507 | 309–388 | 27 | 37 | 2 | 66 | 0.47 | 0.81 | 1.28 |
| ‣ of which B.5 proof (o), (i), (v), (ii) | | | 385–397: 9 | | | 787 | 339–352 | | 10 | | | | | |
| ‣ of which identity + (B.1), (iii)–(vii) | | | 398–428: 26 | | | 2520 | 353–383 | | 26 | | | | | |
| Part C header + setting (class, BM, $Z^{(i)}$, $Z^{(iv)}$) | 432–451 | 17 | — | — | 17 | 1833 | 389–410 | 19 | — | — | 19 | — | — | 0.40 |
| Theorem FD stmt + "rest of Part C" | 452–458 | 5 | — | — | 5 | 579 | 411–418 | 6 | — | — | 6 | — | — | 0.18 |
| Contrast coordinates + (C.1) + $J,J',S'$, $\eta_n$, $\tau_j$ | 459–471 | 12 | — | — | 12 | 1472 | 419–433 | 13 | — | — | 13 | — | — | 0.40 |
| Lemma C.1 chi-square facts | 472–484 | 472–476: 4 | 477–484: 7 | 0 | 11 | 1220 | 434–452 | 6 | 9 | 0 | 15 | 0.08 | 0.18 | 0.26 |
| Lemma C.2 size tail in expectation | 485–526 | 485–491: 6 | 492–526: 34 | 0 | 40 | 4667 | 453–500 | 8 | 36 | 0 | 44 | 0.12 | 1.00 | 1.12 |
| Good event (G1)–(G4) | 527–536 | 9 | — | — | 9 | 853 | 501–512 | 11 | — | — | 11 | — | — | 0.21 |
| Lemma C.3 $P_e(\mathcal G_n^c)\le5/n$ (+ $C_*$ remark 549) | 537–550 | 537–538: 1 | 539–548: 9 | 1 | 11 | 1173 | 513–532 | 3 | 11 | 1 | 15 | 0.03 | 0.29 | 0.32 |
| Sequences $\delta_n,\delta''_n,\rho_n$, $C_m$ | 551–556 | 5 | — | — | 5 | 532 | 533–538 | 5 | — | — | 5 | — | — | 0.17 |
| Lemma C.4 on $\mathcal G_n$ | 557–574 | 557–563: 6 | 564–574: 10 | 0 | 16 | 1540 | 539–564 | 10 | 12 | 0 | 22 | 0.17 | 0.20 | 0.37 |
| Lemma C.5 one superset (+ $\epsilon_n$ 587–589) | 575–589 | 575–577: 3 | 578–586: 8 | 2 | 13 | 1517 | 565–586 | 5 | 10 | 2 | 17 | 0.09 | 0.26 | 0.35 |
| Lemma C.6 superset sums | 590–603 | 590–596: 6 | 597–603: 6 | 0 | 12 | 1451 | 587–606 | 8 | 8 | 0 | 16 | 0.28 | 0.14 | 0.42 |
| Lemma C.7 $S$ against $S'$ | 604–619 | 604–607: 4 | 608–619: 11 | 0 | 15 | 1727 | 607–629 | 6 | 13 | 0 | 19 | 0.10 | 0.34 | 0.44 |
| Lemma C.8 signal | 620–632 | 620–625: 5 | 626–632: 6 | 0 | 11 | 1114 | 630–648 | 7 | 8 | 0 | 15 | 0.13 | 0.15 | 0.28 |
| Lemma C.9 underfitting mass (+ $j_0$ remark 647–649) | 633–649 | 633–638: 5 | 639–646: 7 | 2 | 14 | 1557 | 649–671 | 7 | 9 | 2 | 18 | 0.14 | 0.24 | 0.38 |
| Threshold $n_0$ | 650–655 | 5 | — | — | 5 | 539 | 672–678 | 6 | — | — | 6 | — | — | 0.25 |
| Proof of Theorem FD (incl. (C.5)) | 656–682 | 23 | — | — | 23 | 2526 | 679–708 | 25 | — | — | 25 | — | — | 0.51 |
| "Use of the class hypotheses" (commentary) | 683–688 | 5 | — | — | 5 | 526 | 709–714 | 5 | — | — | 5 | — | — | 0.13 |
| Part D header | 689–692 | 2 | — | — | 2 | 135 | 715–718 | 2 | — | — | 2 | — | — | 0.06 |
| Step 1 reduction (+ losses 702–704) | 693–704 | 10 | — | — | 10 | 1176 | 719–731 | 11 | — | — | 11 | — | — | 0.25 |
| Step 2 design event | 705–712 | 7 | — | — | 7 | 760 | 732–740 | 8 | — | — | 8 | — | — | 0.19 |
| Step 3 fixed-design posterior | 713–722 | 9 | — | — | 9 | 928 | 741–751 | 10 | — | — | 10 | — | — | 0.25 |
| Step 4 integration, (D.1) | 723–736 | 13 | — | — | 13 | 1600 | 752–766 | 14 | — | — | 14 | — | — | 0.52 |
| Step 5 part (a) | 737–748 | 11 | — | — | 11 | 1314 | 767–779 | 12 | — | — | 12 | — | — | 0.23 |
| Step 6 part (b) | 749–761 | 12 | — | — | 12 | 1301 | 780–793 | 13 | — | — | 13 | — | — | 0.37 |
| Step 7 Corollary 1 | 762–767 | 5 | — | — | 5 | 513 | 794–800 | 6 | — | — | 6 | — | — | 0.14 |
| Step 8 notes 3, 5, 7, 8 / complements | 768–783 | 15 | — | — | 15 | 1470 | 801–820 | 15 | — | — | 15 | — | — | 0.57 |

PDF block start positions (page.fraction), for reuse at CP-B:
- **Front matter:** SEC 115.36; Plan 115.89; Notation 116.22.
- **Part A:** 116.40. A.1 116.42 (proof 116.60); A.2 116.76 (116.86); A.3 117.13 (117.18); A.4 117.24 (117.54);
  A.5 117.98 (118.25); A.6 118.52 (118.66); A.7 118.81 (118.85).
- **Part B:** 119.00. B.1 119.08 (119.15); B.2 119.38 (119.46); B.3 119.70 (119.85); B.4 120.55 (120.61); B.5 120.66
  (121.13).
- **Part C:** 121.94. FD 122.34; contrast 122.52; C.1 122.92 (123.00); C.2 123.18 (123.30); good event 124.30; C.3
  124.51 (124.54); sequences 124.83; C.4 125.00 (125.17); C.5 125.37 (125.46); C.6 125.72 (126.00); C.7 126.14
  (126.24); C.8 126.58 (126.71); C.9 126.86 (127.00); $n_0$ 127.24; proof of FD 127.49; use of class hypotheses 128.00.
- **Part D:** 128.13. S1 128.19; S2 128.44; S3 128.63; S4 128.88; S5 129.40; S6 129.63; S7 130.00; S8 130.14.
- **End:** §A.4 130.71.

Scripts: `pdfpos.py`, `ledger.py` in O1's session scratchpad (not committed); the numbers above are their output.

### 1.3 Which parts of §A.1 does §A.3 use? **None (verified).**

Evidence.
1. **Every `\ref` in `A2_thm2.tex`** goes to one of 32 distinct targets.
   - 29 targets are its own `A2:*` labels: 22 lemma/proposition labels and 7 equation labels, (B.1), (C.1)–(C.5), (D.1).
   - The other 3 are `thm:select` (×4), `cor:fixed` (×8) and `sec:res-select` (×1). All three are main-text labels in
     `sections/04_main_results.tex` (lines 43, 60, 108).
   - No `\eqref`, `\cref`, `\autoref` or `\cite` (0 `\cite`).
2. **Hard-coded prose references:**
   - "Section~2" ×5 (tex 67, 79, 80, 84, 730). This is the main-text model section `sec:model`
     (`sections/02_model_method.tex:5`), not §A.1.
   - No "Lemma A.x", "§A.1", "Appendix A.1" or `A0` name anywhere in the file.
3. **Macros.** Of all macros used in `A2_thm2.tex`, the only one defined outside standard LaTeX packages is `\Csel`
   (`main.tex`). None of the `\newcommand`s in `A0_preliminaries.tex` is used.
4. **Inputs.** `A_proofs.tex` only `\input`s `A0_preliminaries`, `A1_thm1`, `A2_thm2`, …; `main.tex` only `\input`s
   sections and appendices. No hidden dependence.
5. **Named objects.** The constants $j_0,C_*,c_0,C_{\rm sel},C_q$, the indices $n_{C_q+1},n_\beta$ and $r_n$ are
   defined in the main text: `04_main_results.tex:33, 53, 56`; $r_n$ at `02_model_method.tex:36`. Tex line 4 says so.
   §A.1 defines none of them for §A.3.

**Conclusion:** the part of §A.1 that counts toward Thm 2's length is **0 pages**. §A.1 holds parallel versions of
several §A.3 lemmas, which Thm 1 (`A1_thm1.tex`) uses instead. These are redundancy pointers for N1, not dependences of
Thm 2.
- `lem:B-score`, `lem:B-aux-det`, `lem:B-aux-prior`: the counterparts of A.2, A.4(e), A.5.
- `lem:B-post`: `A3_thm3.tex:109` says that `lem:B-post`(a), (b) "is" THM2 Lemma A.6, items 1, 2.
- `lem:B-unif` "Uniform fixed-design bound" (`A0e_design.tex:275`) and `prop:B-contract`
  (`A0i_cited_proofs.tex:402`): possibly in the role of Theorem FD.

### 1.4 Where the length comes from

**Ten largest blocks** (share of THM2.md §4 characters; tex and PDF shares for comparison):

| # | block | md n / chars | share md | share tex | pdf pp (share) |
|---|---|---|---|---|---|
| 1 | Lemma B.5 design event and floors (stmt 21, proof 35) | 58 / 5,507 | 9.4% | 9.7% | 1.28 (8.3%) |
| 2 | Lemma C.2 size tail (proof 34 lines: contrast marginals, envelope, scale event, numerator, denominator) | 40 / 4,667 | 8.0% | 6.5% | 1.12 (7.3%) |
| 3 | Lemma B.3 lower isometry (proof 31: reduction, one direction, net, union bound) | 36 / 3,942 | 6.8% | 5.9% | 0.85 (5.5%) |
| 4 | Lemma A.4 smoother and determinant (5 items) | 25 / 2,713 | 4.6% | 4.6% | 0.74 (4.8%) |
| 5 | Proof of Theorem FD | 23 / 2,526 | 4.3% | 3.7% | 0.51 (3.3%) |
| 6 | Part C setting (class, BM, $Z$'s, measurability) | 17 / 1,833 | 3.1% | 2.8% | 0.40 (2.6%) |
| 7 | Lemma A.5 prior weights and the cutoff $m^\sharp_n$ | 17 / 1,772 | 3.0% | 3.4% | 0.54 (3.5%) |
| 8 | Lemma C.7 $S$ against $S'$ | 15 / 1,727 | 3.0% | 2.8% | 0.44 (2.9%) |
| 9 | Step 4 integration over the design, (D.1) | 13 / 1,600 | 2.7% | 2.1% | 0.52 (3.4%) |
| 10 | Lemma C.9 underfitting mass | 14 / 1,557 | 2.7% | 2.7% | 0.38 (2.5%) |
| | **top ten together** | 258 / 27,844 | **47.7%** | 44.2% | 6.78 (44.2%) |

Next: Lemma C.4 (2.6%), the preamble (2.6% md but **6.8% of the PDF**, 1.04 pp, see §1.1), Lemma C.5 (2.6%), the
contrast coordinates (2.5%).

**By function** (THM2.md characters; exact, sums to 58,366):

| function | blocks | chars | share |
|---|---|---|---|
| Fixed-design core, superset/underfit machinery | C.4–C.9, $\delta$/$\rho$ sequences, $n_0$, proof of FD | 12,503 | 21.4% |
| Part D (Steps 1–8, header) | | 9,197 | 15.8% |
| Posterior algebra | A.1–A.6 (+ header) | 8,983 | 15.4% |
| Design-side concentration | B.1–B.3 | 6,543 | 11.2% |
| Design event → class | B.4, B.5 | 6,049 | 10.4% |
| Size tail | C.2 | 4,667 | 8.0% |
| Part C framing | setting, Theorem FD statement, contrast coordinates | 3,884 | 6.7% |
| Noise-side concentration | C.1, C.3, good event | 3,246 | 5.6% |
| Preamble | Plan, notation | 1,522 | 2.6% |
| Rate lower bound (note 3 only) | A.7 | 849 | 1.5% |
| Commentary "use of class hypotheses" | | 526 | 0.9% |
| Part B header/setting | | 397 | 0.7% |

**Pure commentary inside §4** (no logical role in the proof; D-candidates, all small):
- "use of the class hypotheses": md 683–688, 5 lines; tex 709–714; 0.13 pp.
- "(G4) is where $C_*$ comes from": md 549, 1 line.
- "This is where $j_0$ comes from": md 647–648, 2 lines.
- "The constants $(M_E,\dots)$ depend only on …": md 429–430, 2 lines.
- The "$L_*$" explanation inside the FD proof: md 663–664, 2 lines.
- The "first bound is a by-product" sentence: md 735, 1 line.
- §6.2 of THM2.md also uses the Plan (md 155–159), so keep it in some form.
- **tex only:** "Where each assumption enters" (tex 21–25) and the elementary-facts list (tex 31).

Total about 13 md lines (≈1,300 characters, ≈2%) plus about 0.35 pp tex.

### 1.5 Side observations (outside O1's remit; for the lead or the Writing Dept)
- **Rendering bug.** `A2_thm2.tex:690` and `:699` use Markdown emphasis `*Bound for $Z^{\rm(iv)}$.*` and
  `*Bound for $Z^{\rm(i)}$ under BM($c$).*`. The PDF shows literal asterisks (p127, lines 52 and 67 of the pdftotext
  output). They should be `\emph{…}`.
- **Fragile locators.** THM3.md cites THM2.md by line number: (I-1) "l.173–185", (I-2) "l.187–200", (I-3) "l.210–236",
  (I-4) "l.257–265" (THM3.md:358–373). They stay valid only while THM2.md is unchanged. A THM2_SHORT that replaces THM2
  as the signed proof needs these re-pointed. `Lean/CP1_thm2.md` cites only §1–§2 lines (l.24–124: frozen statement
  text), so it is unaffected.

---

## 2. Usage map

### 2.1 Uses OUTSIDE the Thm 2 proof

Searched:
- the six working files under `Theory_work/Dept/`: `t1/THM1.md`, `t3/THM3.md`, `b1/COR2G.md`, `cor3/COR3.md`,
  `t4/THM4.md`, `t5/THM5.md`;
- every `appendix/*.tex` and `sections/*.tex`;
- `Lean/SmcBvs/**/*.lean` (archive excluded) and `Lean/*.md`.

Search terms: tex labels; "[T2]", "THM2", "Dept/t2"; "Lemma A./B./C.x"; "Theorem FD"; "(D.1)", "(C.x)", "(B.1)",
"(G1)"–"(G4)"; "L-FLOOR", "L-POST", "L-SCORE"; "Step n".

**Kinds of use:**
- **R** = real logical dependence (a proof step rests on it).
- **R-c** = real, but only for commentary or notes of another result.
- **M** = mention or traceability (docstring, record, todo).

| item | THM2.md outside §4 (own bookkeeping) | other working proofs | paper tex | Lean | kind |
|---|---|---|---|---|---|
| **A.1** slab integral (incl. the identity and the min-formula) | §5:794 | THM3 (I-1) **358–364**, used at THM3:397 (Lemma P), listed 1039, 1147, 1163, 1204, 1245 → **R** (the completed-square identity of its proof). THM1:601, 892 → **M** (Prover-A's inline argument) | `A3_thm3.tex:89` `\todo{import: THM2 Part A, Lemma A.1, the identity in its proof}` → M (A3 restates the identity in place) | not named | R (THM3) |
| **A.2** closed form | §5:794; §6.2:838; §6.5:878 | THM1 **548, 666** (Lemma D.2, D.3), 599, 612, 757–758, 891, 906 → **R-c** (THM1 Part D commentary: note 6 / Prop. S, Prop. C). THM3 (I-2) **365**, used at THM3:459, 948; listed 1040, 1047, 1065 → **R** | **`B_assumptions.tex:14` `\ref{A2:closedform}`** → R (notation for the proofs of Appendix B, `eq:B-closed`). `A3_thm3.tex:98` `\todo` → M | ThmS: not named in .lean. `Lean/CP1_thm2.md:98` → M | **R** (THM3, App. B), R-c (THM1) |
| A.2 remark "two descriptions of the prior agree" (199–200) | §6.2:838 (Δ0 clause, "both descriptions") | — | tex 84–85 | — | supports the signed Δ0 clause; no other user |
| **A.3** invariance (i), (ii) | §3:129 | — (THM3 uses its own Lemma R(d)) | — | Reduce.lean (Step 1, not named) | none outside |
| **A.4(a)** $\mathsf M=h(\mathsf A\mathsf A^\top)$, $Q=Y^\top(I-\mathsf M)Y$ | §5:795 | THM1 **656–659** (D.3, Prop. C) → R-c; THM3 (I-3)(a) **465–466** → R (Lemma F1(iii)); THM3:471 → M ("a cross-check, not used") | `A3_thm3.tex:103` `\todo` → M | `ThmS/FD/Frame.lean:248` → M | R (THM3), R-c (THM1) |
| **A.4(b)** $0\preceq\mathsf M\preceq\frac n{n+1}P$ | §5:795 | THM3 (I-3)(b) **466** → R | A3:103 todo → M | not named | R (THM3) |
| **A.4(c)** lower bound under $\lambda_{\min}\ge g$ | §5:795 | THM3 (I-3)(c) **467** → R | A3:103 todo → M | not named | R (THM3) |
| **A.4(d)** monotonicity $Q_{\mathsf A'}\le Q_{\mathsf A}$ | §5:795 | THM1 **550**, 599, 602, 612, 757 → R-c | — | `ThmS/FD/Under.lean:66` → M | R-c (THM1) |
| **A.4(e)** $D=\prod f(\lambda_i)$; $D'/D$ bounds | §5:795 | THM1 **550**, 599, 612, 757–758 → R-c; THM3 (I-3)(e) **463** → R | A3:103 todo → M | not named | R (THM3), R-c (THM1) |
| A.4 remark "Applied to $\mathsf A=X_S$…" (235–236) | — | THM1 **550** ("and the sentence after its proof") → R-c | tex 134–135 | — | R-c (THM1) |
| **A.5** ratio, (a)–(d) | §5:796 | THM1 **551** ("By [T2] Lemma A.5 (the ratio …)"), 600, 757 → R-c (D.2); which item: the ratio $w(k+1)/w(k)$ (head of A.5) | — | (a): `FD/Under.lean:8, 28`; (d): `FD/Defs.lean:19`, `FD/Frame.lean:186`, `FD/SizeTail.lean:10, 97` → M. Lean replaces $m^\sharp_n$ by Thm 1's `mcut` (`Lean/PAPER_DELTA_thm2.md:14`, R4; `DECISIONS.md:25`) | R-c (THM1, ratio only) |
| **A.6** items 1, 2, 3 | §5:797; §6.2:843 | THM3 (I-4) **373**: item 1 at THM3:855, item 2 at THM3:670, 877 → **R**; listed 1042, 1053, 1067. COR2G (D7) cites **L-POST** items 1, 2, 4 (COR2G:264, 1706): the earlier department version (`wave2/shared/L-POST.md`), **not** THM2.md → none | `A3_thm3.tex:109` "Lemma~\ref{lem:B-post}(a), (b), which is Lemma \todo{import: THM2 … A.6, items 1, 2}" → M (A3 rests on §A.1's `lem:B-post`) | `ThmS/Summaries.lean:4, 89 (1), 128 (2), 154 (3)`; `Proof.lean:13` → M. `CP1_thm2.md:154, 183`; `STATUS_thm2.md:13` → M | R (THM3, items 1–2) |
| A.6 remark "extension by zero" (267–269) | — | THM3:855 restates it for its own posterior → own text | tex 184–186 | — | none outside |
| **A.7** rate lower bound | §6.3:851 | — | — | not encoded (`CP1_thm2.md:166`: "A.7 only for note 3 (not needed)"; notes 1–8 not encoded, `CP1_thm2.md:91, 112`) | none outside |
| **B.1–B.3** scalar facts, sample variances, lower isometry | §3:133, 147, 149; §5:799–800; §6.1:827; §6.4:866 | — (COR2G re-runs the design event from **L-FLOOR**/[S], the earlier department versions, COR2G:733, 814, 845, 1702, 1821; no reference to THM2.md) | — | not named (Lean uses shared `Design.B2`, `Design.BR`, Thm 1's event) | none outside |
| **B.4** SNR floor | §3:150; §5:801 | — | — | `ThmS/Design.lean:14` → M. Lean replaces it: R1, $M_E=2\bar\kappa$ from Thm 1's `E₀`/`BR_E` (`PAPER_DELTA_thm2.md:11`, `DECISIONS.md:25, 29`) | none outside |
| **B.5** (o)–(vii), (B.1) | §3:133, 148–151; §5:802; §6.1:827; §6.2:839; §6.3:856; §6.4:866–867 | — (COR2G: L-FLOOR Steps 3, 5, the earlier version, written out there) | — | `ThmS/Design.lean:5, 9, 10, 11, 190, 226, 236` → M; `CP1_thm2.md:150` → M | none outside |
| **Theorem FD** | §3:136; §5:808; §6.1:829, 832; §7:897 | — (THM3 C.12–C.13 and THM5 (IN) use only the **statement** of Thm 2 / Cor 1) | — (`A0e_design.tex:275` `lem:B-unif` is a separate §A.1 lemma, not a reference) | every `ThmS/FD/*.lean` header (23 files) + `Integrate.lean:12, 17, 22, 40, 239, 256`, `Proof.lean:10`, `Design.lean:5` → M. `CP1_thm2.md:155, 164, 204`; `STATUS_thm2.md:14`; `PAPER_DELTA_thm2.md:18` → M | none outside |
| **C.1–C.9**, (C.1)–(C.5), (G1)–(G4), $\delta_n,\rho_n$, $n_0$ | §3:137; §5:803–807; §6.1:832; §6.2:839 (C.3 (G4), (C.5)); §6.3:853 | — | — | ThmS/FD docstrings (file:line list in §2.4) → M. `PAPER_DELTA_thm2.md:12, 15, 16, 17` (C.2, C.1(a), (C.4), C.9 route deltas) → M | none outside |
| **(D.1)** | §6.1:832; §7:900 | — | — | `ThmS/Integrate.lean:10, 21, 211, 238`; `Proof.lean:10`; `CP1_thm2.md:153` → M | none outside |
| **Steps 1–8** | §3:128–151; §6.1:826–832; §6.2:840–847 | — | — | `ThmS/Reduce.lean:5, 25, 80` (Step 1); `Design.lean:5, 7, 186, 190` (Step 2); `Integrate.lean:10, 16, 19, 120, 137, 157, 169, 171, 238, 296, 301` (Steps 1–4); `FD/Defs.lean:17` (Step 3); `Consts.lean:7, 8, 94` (Steps 5, 7); `Proof.lean:11, 14, 155` (note 7, Step 7, Step 6) → M | none outside |

Also checked, nothing found.
- `cor3/COR3.md`: Thm 2 appears only via the constant $C_{\rm sel}$ (186).
- `t4/THM4.md`: no Thm 2 reference at all.
- `t5/THM5.md`: only the conclusion of Thm 2(b) / Cor 1 as input (IN) (47, 886, 974).
- `B2_result_remarks.tex`: only `thm:select`/`cor:fixed` statements.
- `sections/*.tex`: only `\ref{app:thm2}` (`04_main_results.tex:101, 119`); keep that label.
- **Lean:** no Lean file outside `SmcBvs/ThmS/` names a THM2 item. Only the root `SmcBvs.lean:34` imports
  `SmcBvs.ThmS.Proof`. The dependence runs the other way: ThmS imports `ThmD.Companion`, `ThmD.Numeric` and shared
  `Design`/`Dist`/`Posterior`/`Prior`/`LinAlg`/`Scale` modules.

**Consequence for BRIEF §3 rule 2.**
- **Part A, keep stable or re-point (in THM3/THM1, `A3_thm3.tex` todos, `B_assumptions.tex:14`):**
  - A.1 (the identity in its proof);
  - A.2;
  - A.4(a), (b), (c), (d), (e) and the sentence after A.4;
  - A.5 (the ratio);
  - A.6 items 1–2.
- **No outside user:** A.3, A.7, the A.6 extension remark, and all of Parts B, C and D.
- **Lean:** the Lean `ThmS` docstrings are traceability only. Re-pointing them is the Lean Dept's job, through the
  handoff note.

### 2.2 Internal use counts inside THM2.md §4 (lines 153–783)

"Uses" = places in §4, outside the item's own statement and proof, where the item is invoked; consumer in brackets.
"Internal-only" = used only inside its own lemma's proof.

| item | internal uses (line: consumer) | count | flag |
|---|---|---|---|
| A.1 (integral) | 192: A.2 proof; 210: A.4 setting; 494: C.2 (C.2) | 3 | — |
| A.1 min-formula $Q=\min_\theta\{\cdot\}$ | 510: C.2 denominator | 1 | single-use (also THM1 M) |
| A.2 | 206: A.3; 274: A.7; 444: Part C setting ($\pi$); 466: (C.1) | 4 | — |
| A.2 remark (two prior descriptions) | — | 0 | used only by the Δ0 clause (§6.2:838) |
| A.3(i) | 695: Step 1 | 1 | single-use |
| A.3(ii) | 715: Step 3 | 1 | single-use |
| A.4(a) | 227: inside A.4(d) proof (and (b), (c) proofs use the spectral form) | 0 outside A.4 | internal-only in THM2 (outside: THM1, THM3, Lean) |
| A.4(b) | 565: C.4(b); 580: C.5; 612: C.7(b) | 3 | — |
| A.4(c) | 567: C.4(c); 580: C.5; 611: C.7(b) | 3 | — |
| A.4(d) | 277: A.7; 582: C.5; 610: C.7(a) | 3 | — |
| A.4(e) | 276: A.7; 524: C.2; 579: C.5; 609: C.7(a) | 4 | — |
| A.4 "Lemma A.4 applies" (generic) | 464: contrast coordinates | 1 | — |
| A.4 remark (235–236) | — | 0 | **unused in THM2** (only THM1:550) |
| A.5 head ratio $w(k+1)/w(k)$ | 276: A.7 | 1 | single-use (+ THM1) |
| A.5(a) | 609: C.7(a) | 1 | single-use |
| A.5(b) | only in A.5(d) proof (252) | 0 | internal-only |
| A.5(c) | 601: C.6(b) | 1 | single-use |
| A.5(d) ($m^\sharp_n$ and its bound) | 377: B.5(iv) stmt; 411: B.5(iv) proof; 438: class (F$_w$); 553: $C_m$; $m^\sharp_n$ itself throughout Part C | 4 + symbol | — |
| A.6(1) | 755: Step 6; 775: Step 8 (note 5) | 2 | — |
| A.6(2) | 759: Step 6 | 1 | single-use (+ THM3) |
| A.6(3) | 743: Step 5 | 1 | single-use; one-line fact |
| A.6 extension remark (267–269) | 756: Step 6 | 1 | single-use |
| A.7 | 770, 774: Step 8 (note 3) | 1 | single-use; only for note 3 |
| B.1(i) | 309: B.2 | 1 | single-use |
| B.1(ii) | 333: B.3; inside B.1(iv) (297) | 1 (+1 internal) | single external use |
| B.1(iii) | 319: B.3 ($L\ge1$); inside B.1(iv) (295) | 1 (+1 internal) | single external use |
| B.1(iv) | 306: B.2 | 1 | single-use |
| B.1 as a whole | only B.2, B.3 | 2 consumers | serves 2 lemmas |
| B.2 | 386: B.5(o); 389: B.5(i); event $\mathcal E_1$ used at 392, 394, 402 | 2 (+ event) | consumer B.5 only |
| B.3 | 386: B.5(o); 425: B.5(vii); event $\mathcal E_2(q_n)$ at 401 | 2 (+ event) | consumer B.5 only |
| B.4 | 395: B.5(ii) | 1 | single-use |
| B.5(o) | 733: Step 4; 773: Step 8 (note 3) | 2 | — |
| B.5(i) | 710: Step 2 | 1 | single-use |
| B.5(ii) (E) | 711: Step 2 | 1 | single-use (pass-through to the class) |
| B.5(iii) (F$_\lambda$) | 711: Step 2 | 1 | single-use (pass-through) |
| B.5(iv) (F$_w$) | 711: Step 2 | 1 | single-use (pass-through) |
| B.5(v) | 421: inside B.5(vi) proof only | 0 outside B.5 | internal-only (inline into (vi)) |
| B.5(vi) | 711: Step 2 (BM, $c>c_0\ge L_*$); 719: Step 3 ($J_n\subseteq J^{\rm samp}$) | 2 | — |
| B.5(vii) | 720: Step 3 | 1 | single-use |
| (B.1) | 408: B.5(iii); 415: B.5(iv) | 2 | internal to B.5 |
| Theorem FD | 724, 730: Step 4; 779: note 7 (mention) | 1 consumer | single-use (Step 4) |
| FD bound on $Z^{(iv)}$ | Step 4, first line of (D.1) → part (a) | 1 | — |
| FD bound on $Z^{(i)}$ | Step 4, second line of (D.1) → part (b) | 1 | — |
| (C.1) | 578: C.5; 608: C.7; 677: FD proof | 3 | — |
| C.1(a) | 523: C.2 ($E'\le2N$); 539–546: C.3 (G1)–(G4) | 2 consumers | — |
| C.1(b) | 600: C.6(b) | 1 | single-use |
| C.2 | 671: FD proof ($Z^{(iv)}$); 680: "as before" ($Z^{(i)}$) | 1 consumer | single-use; **only at $m=m^\sharp_n$**: the general-$m$ display (488) is generality beyond need |
| (C.2), (C.3), (C.4) | 512, 520: inside C.2 only | 0 outside | internal-only |
| C.3 | 671: FD proof | 1 | single-use |
| (G1) | C.4(a) 565, (b) 566, (c) 571–572 | 1 consumer (C.4) | — |
| (G2) | 566: C.4(b) | 1 | single-use |
| (G3) | 597: C.6(a) | 1 | single-use |
| (G4) | 629: C.8(b) | 1 | single-use |
| $\delta''_n$ | C.4(c) 561, 572; C.7(b) 617 | 2 | — |
| C.4(a) | inside C.4(c) (572) and C.4(d) (573) only | 0 outside | internal-only |
| C.4(b) | 583: C.5 | 1 | single-use |
| C.4(c) | 613, 616: C.7(b) | 1 consumer | single-use |
| C.4(d) | 583: C.5; 616: C.7(b) | 2 | — |
| C.5 | 598: C.6(a) | 1 | single-use |
| $\epsilon_n$ (587–588) | C.6 def and proof (591, 598) | 1 consumer | single-use |
| C.6(a) | 642: C.9; 677: FD proof ($Z^{(i)}$) | 2 | — |
| C.6(b) | 643: C.9; 671: FD proof | 2 | — |
| C.7(a) | 642, 648: C.9 | 1 consumer | single-use |
| C.7(b) | 631: C.8(b) | 1 | single-use |
| C.8(a) | 660: FD proof | 1 | single-use |
| C.8(b) | 661: FD proof | 1 | single-use |
| C.9 | 669–671: FD proof $Z^{(iv)}$; 678: FD proof $Z^{(i)}$ | 1 consumer (twice) | single consumer |
| (C.5) | 668, 677: inside the FD proof (defined there) | 0 outside | internal to the FD proof |
| (D.1) | 741: Step 5; 750: Step 6; 773: Step 8 note 3; 777: Step 8 note 5 | 4 | — |
| Step 1 (unit noise, losses) | all later Steps ("from now on") | — | — |
| Step 2 | Step 3 (on $\mathcal A_n$), Step 4 | 2 | — |
| Step 3 | Step 4 (Fubini); Step 8 note 3 (non-constant response a.s., 771) | 2 | — |
| Step 4 | (D.1) → Steps 5, 6, 8 | — | — |
| Step 5 | Step 6 ($K_\varepsilon$, $n'_\varepsilon$, 752) | 1 | — |
| Step 6 | Step 7 (753 "Step 6 applies"); Step 8 note 7 (779) | 2 | — |
| Step 7 | Step 8 note 8 ($n^*$, 782) | 1 | — |
| Step 8 | — (terminal: notes 3, 5, 7, 8) | 0 | terminal |

### 2.3 Summary lists

**Used by nothing in THM2's proof (D-candidates; check the outside column first):**
- **A.4 remark (md 235–236):** unused in THM2; THM1:550 uses it (R-c). Keep it, or re-point THM1 to A.4(d), (e).
- **A.2 remark on the two prior descriptions (md 199–200):** no proof step uses it. It proves the Δ0 clause of the
  signed statement (§6.2:838). Keep it, but it could move into A.2's proof.
- **Commentary blocks** (§1.4): about 18 md lines, all without a logical role.
- **C.2's general-$m$ display** (md 488): only $m=m^\sharp_n$ is used. The general form saves nothing; specialising
  saves about 1 line.
- **First line of (D.1)** (the expectation bound in (a)): it is used, via Markov in Step 5, so it is not dead. The
  sentence "The first bound is a by-product…" (735) is commentary.

**Internal-only (inline candidates):**
- A.4(a): in THM2. It is not inline-able, because THM1, THM3 and Lean use it.
- A.5(b).
- B.5(v).
- C.4(a).
- (C.2)–(C.4) inside C.2.
- (C.5) inside the FD proof.

**Single-use (inline candidates, L-tag):**

| part | items | note |
|---|---|---|
| Part A | A.3(i), A.3(ii), A.5 ratio, A.5(a), A.5(c), A.6(2), A.6(3), A.7 (note 3 only) | A.6(2), A.6(3) and A.7 are one- or two-line facts. **A.6(2) is also R for THM3**, so it is not inline-able. |
| Part B | B.1(i), B.1(iv), B.4, B.5(i)–(iv), B.5(vii) | B.1 serves only B.2 and B.3. B.2 and B.3 serve only B.5(o). B.5(i)–(iv) are pass-throughs to Step 2 (the class). |
| Part C | C.1(b), C.2, C.3, C.4(b), C.4(c), C.5 (→ C.6(a) only), C.7(a) (→ C.9 only), C.7(b) (→ C.8(b) only), C.8(a), C.8(b), C.9, $\epsilon_n$ | C.8(a), C.8(b) and C.9 are each used only by the proof of FD. |
| Chains | Theorem FD (→ Step 4 only); (G2) (→ C.4(b)); (G3) (→ C.6(a)); (G4) (→ C.8(b)) | |

**Single-consumer chains worth a look (L-tag, sizes from §1.2):**
- **B.1 → {B.2, B.3} → B.5(o) → Step 4 / note 3.** md 11 + 11 + 36 = 58 lines; tex 70; pdf 1.47.
- **C.4(b), C.4(d) → C.5 → C.6(a) → {C.9, FD proof}.** C.5 + C.6: md 25 lines; pdf 0.77.
- **C.7(b) → C.8(b) → (C.5) → FD proof.** C.7 + C.8: md 26 lines; pdf 0.72.
- **B.4 → B.5(ii).** md 6 lines; Lean already bypasses it (R1: $M_E=2\bar\kappa$ from Thm 1's event; a constant
  change: $M_E$ is an internal proof constant, not among the frozen $j_0,C_*,c_0,C_{m sel},C_q$, and it feeds only
  the existence constants $C_E,n_E$; whether that counts as a free shortening is the lead's call).

**Lean-side precedents for shorter routes** (`Lean/PAPER_DELTA_thm2.md:11–18`). Listed for O2 and F2, not O1's to
judge:

| id | paper item | Lean route |
|---|---|---|
| R1 | B.4 | energy from Thm 1's event |
| R2 | C.2 | scale event by exponential tails instead of Chebyshev |
| R3 | C.5, C.8(a) | rank-one determinant updates, no interlacing |
| R4 | A.5(d) $m^\sharp_n$ | Thm 1's `mcut` |
| G-C1 | C.1(a) | one Chernoff bound at $u=1/3$ |
| G-C2 | C.2 window (C.4) | elementary $\log v\le v-1$ bounds |
| K-C9 | C.9 | count $2^{s_0}$ |

### 2.4 Lean `ThmS` docstring map (traceability; all "M")

THM2 items named in `Lean/SmcBvs/ThmS/**/*.lean`: 156 lines. Files are relative to `Lean/SmcBvs/ThmS/`.

**Part A and Part B lemmas**

| item | file:line |
|---|---|
| A.4(a) | `FD/Frame:248` |
| A.4(d) | `FD/Under:66` |
| A.5(a) | `FD/Under:8, 28` |
| A.5(d) | `FD/Defs:19`; `FD/Frame:186`; `FD/SizeTail:10, 97` |
| A.6 | `Summaries:4, 89, 128, 154`; `Proof:13` |
| B.4 | `Design:14` |
| B.5 | `Design:5, 9, 10, 11, 190, 226, 236` |

**Part C lemmas**

| item | file:line |
|---|---|
| C.1 | `FD/Chi:4, 6, 27, 60 (a), 81 (b)` |
| C.2 | `FD/Main:11`; `FD/SizeDen:4, 6`; `FD/SizeScale:4, 6`; `FD/SizeTail:5, 7, 151, 281` |
| C.3 | `FD/Good:5, 7, 20`; `FD/GoodDefs:11`; `FD/GoodG12:4, 6`; `FD/GoodG34:4, 6`; `FD/Main:11, 88` |
| C.4 | `FD/OnGood:4, 6, 162 (a), 194 (b), 229 (c), 287 (c), 312 (d)`; `FD/Frame:26 (b), 84 (c)`; `FD/Super:9 (b)` |
| C.5 | `FD/Super:4, 286` |
| C.6 | `FD/Super:4, 27, 361 (a)`; `FD/Assembly:10, 162 (a)`; `FD/SuperExp:4, 6, 43, 156 (b)`; `FD/Main:12, 168 (b)` |
| C.7 | `FD/Under:179, 181 (a), 203 (a), 223 (b)` |
| C.8 | `FD/Under:308, 310 (a), 353 (b)`; `FD/Assembly:25` |
| C.9 | `FD/UnderMass:5, 7, 47, 49, 171`; `FD/Assembly:11, 86`; `FD/Main:12, 168` |

**Numbered equations and good-event conditions**

| item | file:line |
|---|---|
| (C.1) | `FD/Assembly:10`; `FD/Frame:291, 321`; `FD/Super:7`; `FD/Under:7` |
| (C.3) | `FD/SizeTail:14, 177` |
| (C.4) | `FD/SizeDen:4, 282`; `FD/SizeTail:14, 177` |
| (C.5) | `FD/Assembly:8, 24, 86` |
| (D.1) | `Integrate:10, 21, 211, 238`; `Proof:10` |
| (G1) | `FD/Good:7`; `FD/GoodDefs:7, 24, 43`; `FD/GoodG12:4, 7, 128, 130`; `FD/OnGood:42, 162` |
| (G2) | `FD/Chi:8`; `FD/GoodDefs:8, 28, 43`; `FD/GoodG12:4, 9, 43, 57, 128, 154` |
| (G3) | `FD/GoodDefs:9, 33, 43`; `FD/GoodG12:13, 57`; `FD/GoodG34:4, 7, 25`; `FD/Super:361` |
| (G4) | `FD/Chi:8`; `FD/Good:7`; `FD/GoodDefs:10, 38, 43`; `FD/GoodG34:4, 10, 57, 113`; `FD/Under:11` |

**Theorem FD:** every `FD/*.lean` header, plus `Integrate:12, 17, 22, 40, 239, 256`, `Proof:10` and `Design:5`.

**Never named in Lean:** A.1, A.2, A.3, A.7, B.1, B.2, B.3, (B.1), (C.2). Their Lean counterparts are shared modules
(`Posterior.Basic`, `Prior.Lemmas`, `Design.B2`, `Design.BR`, `LinAlg.SpectralDet`, …); that mapping is O2's ledger.
