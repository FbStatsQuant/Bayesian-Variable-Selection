# CP1 statement fidelity, round 2

**MATCH-WITH-LISTED-DEVIATIONS · 10/10 for statement fidelity at `2a79fa95`.** The fixes close B1, B2 and M1. Corollary 1 now supplies every signed conclusion of Theorem 2(b), including the rows where the least positive beta-min index precedes the fixed-effect bound. The score covers the theorem types. Both proof bodies still contain `sorry`. This review used source inspection only.

| Round-1 finding | Result at `2a79fa95` |
|---|---|
| **B1 · A3 in Corollary (i)** | **Fixed** (lines 177–178, 190–192 of `ThmS/Statement.lean`). For every row from $n^*\ge3$ onward, `Dimension tr A` gives $2\le p\le n^A$, hence $\log(p\sqrt n)\le(A+1/2)\log n$. Since $\log n/n$ decreases on this range, the test at $n^*$ and the fixed effect floor imply `BetaMinAt` on its entire tail. The test succeeds eventually because $\varphi\underline b>0$ and $\log n/n\to0$. Thus the least positive tail index exists and is at most $n^*$. |
| **B2 · Starting rows in (ii) and (iv)** | **Fixed** (lines 194–199, 204–213). Each clause accepts every tail witness for $C_\beta=C_{\rm sel}+1$, including the signed least positive $n_\beta$. The probability bound starts at $\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$, and both expectation and joint HPM/MPM recovery start at $\max\{n_{C_q+1},n_\beta,n_E\}$. Taking $n^*$ as the witness from (i) also recovers the later range. Both witness pairs precede the effect floor, truth, law and tail index, preserving the signed uniformity. |
| **M1 · Pointwise PIP bound** | **Fixed** (lines 200–202). Conjunct (iii) repeats Theorem 2's lines 160–161. It bounds the absolute error for every raw predictor on every data set with a defined posterior, including rows before $n_\beta$. Taking the finite maximum gives the signed inequality. |

**Round-1 notes.** N1 is reflected in the witness quantifiers above. N2 still applies to the deterministic clauses, including their extension to defined two-row data. For N3, $r_n\ge0$ permits enlarging each real witness $K_\varepsilon,C_E$ to at least 1 while preserving its permitted dependencies. The listed D1–D3 and D-S1/D-S2 conventions in `CP1_thm2.md` §1.1 still apply.

**Regression check.** The Lean diff from `b17ce78f` touches only the corollary and its comments. Comparing (ii) and (iv) with Theorem 2(b) at lines 153–155 and 163–171 confirms the same strict exceedance, exceptional-data failures, unit loss on excluded data, and joint recovery bound $2C_Er_n$ for every HPM tie rule. No statement regression found.
