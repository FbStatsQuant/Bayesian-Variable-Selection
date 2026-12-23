Overall: both required fixes J5-1 and J5-2 are made as ruled, the ten nitpicks are applied, the readings are recorded in the ruled per-island form, §1–§3 are byte-identical to round 1, and I found no new issue that breaks a statement or a proof step.

# Theorem 5, phase 2, round 2: fix-check by Council-Fable (CF)

Date 2026-12-06. Proof checked: `phase2/round2/MERGED.md` at dept/theory-t5 75026343 (the worktree file equals the
committed one). Read: `round1/MERGED.md`, my `round1/REVIEW_CF.md`, `round1/JUDGE_RULINGS.md`, `THM4.md` (Lemma 1,
(C4), §3.12 "Spaces", Lemma 12). Not read: the round-2 drafts, `REVIEW_CA.md`, `REVIEW_CN.md`.

**Counts.** Required fixes: FIXED 2, NOT FIXED 0. Nitpicks: applied 10, not applied 0. Remarks: 0 [important],
0 [minor].

## How I checked

- **Frozen text.** I extracted §1–§3 from both files (round 1 lines 48–308, round 2 lines 53–313) and compared
  them with `cmp`: no difference, same sha256 (`b3b0ed36…f58d`, 28,441 bytes). Note (i) lies in §2, so it is word
  for word.
- **Everything else.** I read the full diff of §4–§10 between the two rounds (31 changed places). Every change is
  one of the ruled items below; I found no change outside them.
- **J5-2.** I re-derived each inequality marked "for $n\ge n_C$" in (C.4) to (C.9) and matched it to a test of the
  new list in (C.10).
- **J5-1.** I checked the new Lemma M against the ruled text clause by clause, and each use in §4.2 and §4.8
  against the list "Where Lemma M is used".

## Table

| Item | Result | Reason (location) |
|---|---|---|
| **J5-1** Lemma M: readings | FIXED | (R-B) and (R-C) are stated before the lemma with the ruled content, including the outcome space $\mathfrak C\cup\{\partial\}$ and "the joint law of the $R$ streams is left free and may depend on the data" (§4.0). |
| **J5-1** statement | FIXED | One island, stream $U^r$; $g$ nonnegative or $\lvert g\rvert\le k(d)$; $\bar g$ measurable; (a) and (b) as ruled (§4.0). (a) asks the bound only at delivered $c$, which is a weaker hypothesis with the same conclusion on $J_n$; the content is not weakened. |
| **J5-1** proof, steps 1–4 | FIXED | Independence is derived from (R-C) for one stream against (data, outcome), on rectangles; `THM4.md` Lemma 1(b) for bounded $g$ (I re-read it: it asks exactly independence of $X$ and $Y$); truncation and monotone convergence for $g\ge0$; $g^\pm$ for data-bounded $g$; $\mathbf 1_{J_n}$ is a function of (data, outcome). "The data are generated before any stream" is gone (searched). |
| **J5-1** joint measurability | FIXED | Written out: countably many Borel pieces with fixed retained columns, partition, graph, $(T,N,L)$ and $B$; continuity of the scores and of each cumulative threshold on a piece; the induction of `THM4.md` Lemma 12 in $(d,\xi,U^r_1,\dots,U^r_{\bar\kappa})$ (§4.0). A calibration is $(\xi,N,L)$ (`THM4.md` §3.12), so the pieces cover it. |
| **J5-1** several islands | FIXED | Only (b) is used: a pointwise bound by a sum of single-island terms, then linearity and monotonicity. I checked the pooled tail of T(1), $U$ and $b$ in T(3), and Corollary V; none uses a joint law of the streams. |
| **J5-1** audit of every use | FIXED | The list holds every integrand the ruling names, for T(1), T(2), T(3) and Corollary V (§4.0). §4.2 and §4.8 cite Lemma M at the points of use. |
| **J5-1** §9 item 1 | FIXED | Both readings recorded, with the ruled sentence. |
| **J5-2** item 1, (C.10) | FIXED | $n_C\ge\max\{n_D,n_\beta,2(s+u)\}$; the dependence list names $n_1$ and $n_\beta$ (L-07); uniform in $S$ and in the data. The explicit tests in three groups cover every marked inequality; I found none missing (see below). |
| **J5-2** item 2, deterministic remainders | FIXED | (C.4)(f): $\epsilon_d\le16/(n\varphi^4)$, $\varrho_n\le2^{3/2}\sqrt{c_y}/\{\varphi^3(n-1)\}$; (g): $\ell_n$ and $\epsilon_n$ enter through their A3 bounds. |
| **J5-2** item 3, (A1) | FIXED | "the last step holds for $n\ge n_\beta$ (L-07(b))" (C.7). |
| **J5-2** item 4, statement | FIXED | "$P(\mathcal G_n^c)\le4/n+2/\log^2n+2/\log n$ for $n\ge n_C$" (§4.5, statement and end of (C.10)). |
| **J5-2** item 5, (C.4)(d) | FIXED | $h_{S,j}$ is defined when the residual is nonzero, otherwise left out. The words "On $\mathcal E_n$" before "define" were dropped; this is harmless, since (d) is used only inside $\mathcal G_n\subseteq\mathcal E_n$. |
| **J5-2** item 6, (C.5), (C.8) | FIXED | "(using $(n-1)\lambda_n\ge1$, true for $n\ge n_C$ by (f))"; "(using $\ell_n\ge1$)". |
| **J5-2** item 7, §9 item 6 | FIXED | Names the three onsets. |
| N5-1 | FIXED (applied) | Last item of "Where Lemma M is used": nothing about $\mathcal S$, $\mathcal T$, $\hat H$ or a check uses Lemma M. |
| N5-2 | FIXED (applied) | §4.0 "Target" and §8 item 15, with the ruled convention for $z\notin\Omega$. |
| N5-3 | FIXED (applied) | Proposition X for every $s\ge2$, $A\ge1$, $C_\beta>C_{\rm sel}(s,A)$; the class $s=1$ in §5 and §9 item 7. |
| N5-4 | FIXED (applied) | (E7) added (§4.9) and cited in §4.2 (1), (2) and §4.8; (E2), (E1) cited in (C.6), (C.7); uniformity line in Proposition X. |
| N5-5 | FIXED (applied) | Lemma D step 4; the retained $p$ in (C.2). |
| N5-6 | FIXED (applied) | §4.2 (2) with $1/\varepsilon$; §4.8 (b) written out, no independence between islands. |
| N5-7 | FIXED (applied) | SP-0 starts from the signed hypothesis; the 16-predictor block size is a remark; no row added. |
| N5-8 | FIXED (applied) | (E2) reworded, no free $v$. |
| N5-9 | FIXED (applied) | §8 item 9 and §5 last paragraph. |
| N5-10 | FIXED (applied) | §8 item 6; $\operatorname{Dirac}(z)$ in Lemma 4.2 and in the proof of T(3); no point-mass use of $\delta_z$ is left (searched). |
| Reading: Borel (R-B) | FIXED | Recorded as a reading in §4.0 and §9 item 1. |
| Reading: per-island stream (R-C) | FIXED | Recorded in the conditional, per-island form; independence is written "for the stream of one island only". |
| Reading: vector-of-streams form | FIXED (not adopted) | §9 item 1 says it is not used and not adopted. I searched §4 for any use of independence between islands or of the stream vector and found none. |
| CF-3 | FIXED | Recorded as an open sharpening (§5, §9 item 7); note (i) unchanged (§2 is byte-identical). |
| §1–§3 byte-identical | PASS | `cmp` and sha256, as above. |

## The match of (C.10) to the marked inequalities

| Step | Inequality needed | Test in (C.10) |
|---|---|---|
| (C.4)(d) | $2\log(2s2^s(u+1))+2\log\log n\le u\log n$ | group 1, last test |
| (C.4)(b) | $\epsilon_n\le1$ | group 1, $E_n^*\le\tfrac12$ |
| (C.4)(e) | $\sqrt n\log n\le n$; $n/(n-1)\le2$ | group 1, $\log n\le\sqrt n$, $n\ge3$ |
| (C.4)(f) | $(s+u)\epsilon_n\le\varphi^2/2$; $(n-1)\varphi^2/2\ge1$ | group 1 |
| (C.5), (C.6) | $(n-1)\lambda_n\ge1$; $n\ge3$ | group 1 |
| (A1) | onset of A7′(b) | $n_C\ge n_\beta$ |
| Feasibility of $S\cup\{j\}$ | $n\ge2(s+u)$ | $n_C\ge2(s+u)$ |
| (C.8) amplitude | $\ell_n\ge1$; $\varphi C_\beta\epsilon_1+\varrho_n\le\eta_0/2$ | group 2, tests 1 and 2 (with $\epsilon_1\le a_n^*$, $\varrho_n\le q_n^*$) |
| (C.8) gain | $(1+\epsilon_d)(1+\epsilon_2)\le(1+\eta_0/\sqrt2)/(1+\eta_0/(2\sqrt2))$ | group 2, test 3 (with $\epsilon_2\le b_n^*$) |
| (C.8) strict sign | $\{\eta_0/(2\sqrt2)\}\ell_n>1$ | group 2, test 4 |
| (C.9) half amplitude | $\tau_n+\varrho_n\le\varphi\log n/(2\sqrt{2s})$; $\epsilon_d\le1$ | group 3, tests 1 to 3 |
| (C.9) denominator | $2\tau_n\le\log n$; $\sqrt n\log n+3c_y\le n$ | group 3, tests 4 and 5 |
| (C.9) sign | $(\log n)^2\le n$; $\varphi^2(\log n)^2/(128s)>\ell_n+1$ | group 3, tests 6 and 7 |

Each test is between deterministic sequences and holds from some index on. $a_n^*$ dominates $\epsilon_1$ because
the product defining $1-\epsilon_1$ decreases in $\epsilon_n$ while its first factor is positive, which group 1
ensures.

## Remarks

None.
