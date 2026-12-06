IMPORTANT: 0  NITPICK: 0

# T5U round 3: Judge rulings (fix-check of J2-1)

Judge: Opus 5.5 (same seat, rounds 1–3). Read: `round3/PROPOSAL.md` (92ad2cf9), `REVIEW_CF.md`, `REVIEW_CA.md`, `REVIEW_CN.md`, and the full diff
against `round2/PROPOSAL.md`.

## Ruling

| Item | Ruling | Verified |
|---|---|---|
| **J2-1** move-count sentence | **RESOLVED** | §1 "Move count" now reads as ruled: $(B_n+5)\rho_{z_n}=o_P(1)$ replaces $B_n\le16$, controls only the move-count term $(B_n+5)\delta_{z_n}$, and primary-PIP consistency also needs the route's other term (evidence shortfall in T(1), or $b_n$ in T(3)); rate $O_P((B_n+5)r_n)$ only where that term is $O_P(r_n)$. The J1-2 row of the change table matches. |
| Round-2 nitpicks (CA2-2, CA2-3, CA2-4, CF note) | applied as worded | §3.1/§3.4 (path stops when no eligible column remains), §0/§12 ("the only route found … under Theorem 2(b)'s hypotheses and (SP$_{\rm pre}$)"), §3.5 (visit-grid rows and AG-P), §3.2/§4.2 (item 4 window, item 2 type). |
| Other changes | none of substance | The diff shows only the above and record lines (§1 header, §10.1 heading, §14, §15). All three seats agree; no remarks. |

**Verdict: no IMPORTANT item remains. The proposal stage of T5U is complete** (3 of 4 rounds). It now stops for the owner's review. Nothing is
adopted until the owner decides, and no formal proof has been written yet.

---

## For the owner

### What stands (proposal level: statements and proof sketches checked by the pair, three council seats and the judge)

**Theorem T (transfer; the core).** No sampler change; holds for any data set. When the exact posterior puts mass $1-\delta>1/2$ on a model $z$:
- once $z$ is scored, the reported best model is $z$ and the list outputs are within $\delta$ of $z$;
- in expectation, the error of the primary PIPs is at most $(B+5)\delta$ plus the evidence shortfall $\mathbb E(1-\hat Z_r/Z)^+$;
- that shortfall is at most $\pi(z)\max\{o_0(z),\rho_z\}$, for every grid and every $N$;
- the error is also at most the share of particles that never visit $z$, plus a vanishing term.

It needs no mixing and no bound on $M_n$. Assumptions: the passed Theorem 4 rows plus new code-property rows N5-a, N5-c, N5-e (Route F,
checked in the source).

**Route S (search-only).**
- *What it proves:* under Theorem 2(b)'s hypotheses and the search property (SP), the reported best model is $S_0$, and the list PIPs, list
  median model and list evidence are consistent at rate $r_n$, for every $N,R,T,L$.
- *Plain caveat:* this is proved by the added forward path (PathSearch) and exact scoring, **not by the particles**. It would hold with the
  islands deleted, and `mpm_list` $=S_0$ is the best-model statement relabelled.
- *Assumptions:*
  - A7⁺(a), NEW: the Theorem 2(b) eigenvalue floor on a wider fixed window, about $1.2\times10^4$ nulls at S1's constants. Literature test
    passed through verified items 4 (Song–Liang 2023) and 2 (Yang–Wainwright–Jordan 2016), which assume stronger floors. Both designs
    satisfy it.
  - A beta-min constant $C_{\rm path}\approx1.3\times10^4$, about 125 times Theorem 2(b)'s $C_{\rm sel}\approx106$. It matters only at the
    threshold scale; under Corollary 1 (fixed effects) it is immaterial.
  - No dynamic-range assumption (removed in round 2).
- *SP-0, no code change:* when $S_0$ lies inside one block (e.g. $s_0=1$, the equicorrelated arm), route S holds for the shipped engine.

**Route C (certificate).**
- *What it proves:* joint false-pass bounds $P^*(\text{pass},\text{wrong})\to0$ for:
  - the median model (agreement check AG-M);
  - the primary PIPs (AG-P, tolerance $t_n\to0$);
  - the evidence (EV);
  - the best model, through check (H) with its subset closure.
- *Theorem C2:* gives the best-model certificate **without** (SP), at Theorem 2(b)'s own constant ($C_{\rm cert}/\varphi\approx19<C_{\rm sel}$).
- *Caveat:* "a run that passes is right" (the conditional reading) needs the pass frequency to stay bounded below. That is an **empirical**
  input, not proved.

**Route V (visit condition).** Explains *why* runs pass: error $\le b_n+o_P(1)$, and a visiting majority makes the models right. The
conditions (V½), (V0) are empirical. It is kept as a measurement, not as an assumption.

**Route A (anchored engine options).** All primary outputs and the evidence are consistent for every $N,R,T,L$ and grid, under Theorem 2(b)
and (SP$_{\rm pre}$) with a data-only anchor:
- A-tan: tangent start law;
- A-mix: atom-dominant mixture start;
- A-ins: exact-weight insertion. Strongest: any budget, non-asymptotic constant $1/\pi(\hat A)$. Finite-$n$ risk: the report can collapse
  onto the anchor when the remaining mass is underestimated and the terminal rounds mix weakly;
- A-isl: one extra atom island. Proves less (only evidence-weighted PIPs) and is dominated.

This is the only route found to **unconditional** recovery of the primary PIPs and median model under these hypotheses.

**Literature status** (all of it is read by the verifier, recorded in `round1/CITE_VERIFY.md`):
- Items 1, 2, 4 verified (stronger than ours); item 3 confirmed not a match; items 5–8 verified with recorded corrections.
- **Vergé et al. 2015: NOT VERIFIED.** The paper has no end-of-run evidence-weighted pooling, so A-isl's pooling is stated as derived by the
  authors. Only A-isl, a dominated option, touched it.
- **Clopper–Pearson 1934: UNREACHABLE** (DOI 10.1093/biomet/26.4.404, sent to you). It is only the interval method of route V's gates; no
  theorem rests on it. The text flags it as unread.

Theorem T, C1, C2 and route A need no literature.

### What is open
- Rigour: the constants $k_{\rm fix}$, $k'_{\rm fix}$, $C_{\rm path}$, $C_{\rm cert}$ are checked as arithmetic on sketches, not line by line;
  SP-1 (peeling) and Lemma C are sketches. Formal proofs and Lean come only after adoption.
- Pass frequencies of AG-M, AG-P, (H) and EV are unmeasured. They are needed for the conditional reading of C. Recovery of 92–98% is
  **not** a pass frequency.
- Costs not measured:
  - PathSearch at $p=10^6$: up to $K=250$ passes over a 4 GB matrix, about 1 TB of traffic; its fraction of a run is open;
  - the multiplier of every changed engine, against one measured S1/S2 pass of about 3,280 fit core-hours (about 6,580 billed);
  - the 1M archive was not checked.
- Archives: S1/S2 records keep only the top 50 models, so exact list updates under S need full stores or replays. On the visit grid,
  AG-P is in the committed rows only where the reported best model equals the truth.
- Inherited from Theorem 2(b): S1 sits below the proved beta-min constant at every $n$ (multiplier under 6 against at least 106). No route
  changes that.

### Theorem 4 update per engine option (S, C, V: **none**)

| Option | Grade | Effort (protocol rounds; days) | Reruns |
|---|---|---|---|
| A-tan | **local** (statement form changes; rows L-13, L-14) | 2–3 rounds; 4–6 days, plus 2–3 days theory | full S1/S2 rerun; whole calibration redone; table-cost factor unmeasured; 1M port |
| A-mix | **local** (rows L-13, L-14) | 2 rounds; 2–4 days, plus 1–2 days theory | full S1/S2 rerun; 1M port |
| A-ins | **substantial** (parts 1–3 and 5 re-derived; rows L-22, L-14) | 3–5 rounds; 7–10 days, plus 2–3 days theory | full S1/S2 rerun; 1M port |
| A-isl | **substantial** (pooled statements) | 3–4 rounds; 6–8 days | no rerun of the shipped islands; one extra island per fit |

### Decisions needed (proposal §12 item 4)
1. Whether the list outputs may carry the unconditional median-model statement, knowing it is the best-model statement relabelled.
2. Whether PathSearch and check (H) may be added as scoring-only steps, and where: inside the guarded call (new checkpoints; a run can end
   with no output) or as post-processing.
3. Whether to open an engine option at all, and which (A-tan / A-mix / A-ins; trade-offs above).
4. Whether the certificate's conditional reading, which rests on a measured pass frequency, is acceptable.

The pair recommends adopting H1 = Theorem T + S + C as Theorem 5, labelled the zero-rerun baseline, keeping V as an explanation, and
holding route A as a separate engine decision.
