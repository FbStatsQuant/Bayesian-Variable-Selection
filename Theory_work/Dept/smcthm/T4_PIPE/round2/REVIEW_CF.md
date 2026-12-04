Overall: All ten judge fixes J1-1 to J1-10 and all my round-1 points are resolved, I found no failing step in the revised proofs of parts 1–4, Remarks 4.0–4.2 and (R1)–(R3), and the five remarks below are minor (two reference slips, two wording points, one table entry).

Seat: Council-Fable (CF). Round 2. Draft reviewed: `round2/DRAFT_A.md` (595 lines), read in full. Read besides the brief: `round1/JUDGE_RULINGS.md`; the engine read-only (`v3_score.h:1–240`, `v3_fit.R:92–177`, `v3_preprocess.R:13–29`, and the files read in round 1); `inputs/START_MASS_2026-12-01.md` §1; and Chopin (2004) in the open arXiv reprint (arXiv:math/0508594, pp. 4–9), which I opened this round. No other round-2 file was opened.

## Remarks

**CF2-1 [minor] — §1.6, table row "fixed final grid". Three line ranges point to the wrong file as written.**
The row cites `v3_run.R:77–82, 227` and continues "Lines 268–273 install this grid with `adaptive=false`. Lines 306–308 read its successive entries, bypassing the pilot rule at lines 309–314." Read in sequence these are lines of `v3_run.R`, where 268–273 is the end of the list-PIP helper. The content is right for `cpp/v3_engine.h` (`Schedule` default and `run_island`, `:268–273`; grid read `:306–308`; pilot rule `:309–314`), which I re-checked.
Why it matters: J1-3 asks for a table a checker can follow line by line.
Fix: write `:268–273`, `:306–308`, `:309–314` in the table's own convention (a bare range with a colon is `cpp/v3_engine.h`).

**CF2-2 [minor] — Remark 4.2, third paragraph. The value $L=9$ has no source and mixes two engines.**
"$L=9$ (the budget $\max(4,\lceil\log_2(n+1)\rceil)$ for $n=500$)" is the v3.1.1 rule (`v3_preprocess.R:24`, with the exact integer $\lceil\log_2\rceil$ of line 15), applied to a configuration that the first paragraph assigns to the million-column engine ($N=2{,}500$, $R=16$). The number itself is right: $(1-e^{-23.038})^{40000\cdot74}=0.99971$.
Why it matters: after J1-8 the remark is careful about which engine each setting belongs to; this one is not labelled, and a reader cannot check the formula.
Fix: cite `v3_preprocess.R:24`, say that $L$ is taken from the v3.1.1 budget, and add that the value does not depend on it in any relevant way (for $L=0$ it is $0.99974$).

**CF2-3 [minor] — §3.7 cross-check and §6. The identification with Chopin is correct; two wording points and one record.**
I compared the draft with the reprint. It has the recursions (3)–(5) and the class condition (6) on p. 7, Theorem 1 on pp. 7–8, the bounded-weight remark on p. 8, and on p. 9
$$V_t(\varphi)=\sum_{k=0}^tE_{\tilde\pi_k}\big[\upsilon_k^2\,\mathcal E_{k+1:t}\{\varphi-E_{\pi_t}\varphi\}\,\mathcal E_{k+1:t}\{\varphi-E_{\pi_t}\varphi\}'\big]\ \ (9),\qquad \mathcal E_t(\varphi):\theta_{t-1}\mapsto E_{k_t(\theta_{t-1},\cdot)}\{\upsilon_t(\cdot)\varphi(\cdot)\}\ \ (10),$$
"in the multinomial case", with $\mathcal E_{k+1:t}=\mathcal E_{k+1}\circ\dots\circ\mathcal E_t$ and $\mathcal E_{t+1:t}$ the identity. With the draft's indexing ($\tilde\pi_s=\mu_s$, $\upsilon_s=w_{s+1}$ for $s<T$, $\upsilon_T=1$, $k_s=\mathsf K_s$) this is $\sum_{s=0}^T\mu_s(D_s^2)$ with $D_s=\upsilon_s\mathcal E_{s+1:T}f$, as the draft says, and the recursion $D_s=w_{s+1}\mathsf K_{s+1}D_{s+1}$ and the display for $\mathcal V(f,f)$ are right. Condition (6) holds for bounded marks on finite spaces. So J1-9 is resolved and the page numbers are right.
- "In Chopin's notation the proposal law at index $s$ is $\mu_s$": Chopin's symbol is $\tilde\pi_s$ (the law after mutation); write "Chopin's $\tilde\pi_s$ is our $\mu_s$".
- Equation (9) is stated for vector-valued $\varphi$ with the outer product, so it gives the whole inclusion block at once with $\varphi=(h_j-\mathrm{PIP}_j)_j$; the polarization step is not needed (it is not wrong).
- §6, "Source verification": the judge's record of CF's confirmation of the textbook numbers refers to my round-1 statement, which was from memory and said so; Prover-A's check in the books is the verification. For Chopin, the paragraph can add that CF checked (3)–(6), Theorem 1 and (9)–(10) in the reprint in round 2.

Fix: the two wording changes and one clause in §6.

**CF2-4 [minor] — §0, row C1, and Remark 4.0. The reason for the move is no longer stated, and the empirical sentence lost its label.**
Row C1 gives as reason "The list totals give empirical lower bounds for the two runs", which describes the content and does not say why the sentence left the theorem. Round 1 had the reason (a theorem contains only what is proved; the records were not inspected; one run is from the 1M engine). In Remark 4.0 the two stored runs now follow the proved statements in the same paragraph, marked only by the last sentence ("Check 7 derives these empirical comparisons").
Why it matters: the brief asks whether each change to the statement is justified; a reader of the remark should see where the proved part ends.
Fix: restore the reason in C1 in one sentence, and start the stored-run sentence of Remark 4.0 with "Empirically (not part of the theorem; run records not inspected, O4):".

**CF2-5 [minor] — §4, check 6, table row "$\operatorname{Var}(\hat Z_r/Z)$; bound".**
The row still compares with $T(M_n-1)/N$ ($0.894$, $0.440$). The bound now stated in part 2 and (R1) is $(M_n-1)\{1-(1-1/N)^T\}$, which for $N=3$, $T=2$ is $0.745$ and $0.366$.
Fix: add the two (R1) values to the row. The observed variances ($0.012$, $0.059$) are below both.

## Status of the judge's fixes and of my round-1 remarks

| Fix | Round-1 remarks of mine | Status | What I checked |
|---|---|---|---|
| J1-1 | — | resolved | No $\gamma$ with a function argument remains; Lemma 5, its proof, Lemmas 6 and 8, §§3.3, 3.5, 3.7 use $\Gamma$; $\gamma_0(x)$ in the first display of the proof of Lemma 5 is the model score, as it should be. |
| J1-2 | CF-3, CF-4 | resolved | (I1), (I5), third convention and §3.8: guarded run under (I1)–(I4); "completes" defined by `status == "completed"`; three time checkpoints and the scorer route listed with correct lines; memory preflight placed before the final streams (`v3_fit.R:115–117, 144–150`); the three one-sided moment displays and the squared-error bound are correct (positivity; unbiasedness used before restriction). |
| J1-3 | CF-5, CF-6, CF-10(1) | resolved, one slip (CF2-1) | Start tables, graph and the three new table rows as in round 1. Scorer, new this round: `v3_score.h:14, 39–70` (constants, $w$, prior), `:175–188` ($H=(n+1)G_S+I$, $A=G_S+I$), `:204–223` (log-determinants, $Q_S$, $\log m$), `:147–159` (non-negative form at $nH^{-1}z$). Under (I1) every Cholesky pivot is positive and $2b_0+Q_S>0$, so the scorer cannot throw. The sentence on shared objects now covers the recording. "Lemma 3 checks" corrected. |
| J1-4 | CF-10(2) | resolved | §1.1 and Lemma 0 restricted to $\lvert U\rvert\le K$; the induction notes $\lvert U_{b'}\rvert\le k\le K$; both code skips are stated. |
| J1-5 | CF-1 | resolved | (3.3), the induction, the chain $\le(M-1)\min\{1,T/N\}\le T(M-1)/N$, and the identity for the brace; sentence under part 2; (R1); O3; checks 3 and 4 reworded as ruled. |
| J1-6 | — | resolved | $\int_0^\infty4ue^{-\kappa u^2}du=2/\kappa$ with $\kappa=2N/\{M^2(T+1)\}$ gives $\mathbb E\delta^2\le M^2(T+1)/N$; Cauchy–Schwarz with $\mathbb E(W\delta)=0$; the minimum and the explicit $1/N$ form in the statement. |
| J1-7 | CF-2, CF-10(5) | resolved | Remark 4.0 for both outputs; sharpness class; check 2: variance $(M-1)(1-a)$ of the two-point weights, $q^N\ge1-N(1-a)/(M-a)$, and the derivation of Cantelli's bound with $b=V/d_a$ (the variance is replaced by $V$ before $b$ is chosen, which is valid). Check 7: $e^{3.595}=36.42$, $e^{1.059}=2.883$. My round-1 sub-point 5 was wrong, as the judge ruled. |
| J1-8 | CF-8 | resolved, one gap (CF2-2) | Engine labelled; plug-in ratio conditional. Numbers recomputed: $\varepsilon=0.49737$; $e^{21.653}=2.534\times10^9$; $0.03873\sqrt{2.53\times10^9}=1.95\times10^3$; $2.53\times10^9\cdot0.49737=1.26\times10^9$; part-4 value $0.99971$; the three other shuffled runs have larger plug-in exponents ($50.6$, $39.8$, $28.8$ against $21.7$). |
| J1-9 | CF-7 | resolved | Compared with the reprint (CF2-3). The second-hand citation is gone; Remark 4.1(e) claims only that the limit also follows by the reduction. |
| J1-10 | CF-11 | resolved | O7 and O8 deleted; §6 says who verified what (see CF2-3 for one clause). |

## Fresh pass (no remark)

- **Proofs.** Lemmas 0–8, parts 1–4 and Remark 4.1(a)–(e) are unchanged in substance from round 1 apart from the fixes above; I re-read them in the new notation and found no step that fails.
- **Cases of the brief.** Degenerate data, ties, $T=1$, $L=0$, $R=1$, $N=1$, dependent islands and the size cap are handled as in round 1; check 9 now states correctly that $\mathrm{PIP}_j=1/2$ removes only the MPM margin.
- **Scored set.** Every `eval` during the islands emits a ledger event, and the only non-emitting `eval` (the centre of the final local search, `v3_core.cpp:456`) is the current best model, already offered. So "scored, including when a stored score is reused" in §1.4 matches the code.
- **Appendix script.** Identical to round 1, where I re-ran it.
