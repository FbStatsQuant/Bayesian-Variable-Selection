IMPORTANT: 1  NITPICK: 4

# T5U round 2: Judge rulings (fix-check)

Judge: Opus 5.5 (same seat as round 1). Read: `round2/PROPOSAL.md` (at c150901b; closing quote only after 287e1310), `REVIEW_CF.md`,
`REVIEW_CN.md`, `REVIEW_CA.md`, `BRIEF_COUNCIL.md`, `round1/JUDGE_RULINGS.md`, `round1/CITE_VERIFY.md`; spot checks in `LOCKED_STATEMENTS.md`
(Thm M, Cor M1), `THM4.md` §1.2, and `dept/theory-t5-exp:Theory_work/Dept/t5/evidence/code/t5_metrics.R` (visit-grid row writer).
Rule of this round: only whether the J1 issues are fixed, plus any new issue that breaks a claim.

## J1 items

| J1 | Ruling | Verified at |
|---|---|---|
| J1-1 guarded delivery | RESOLVED | §1 "The run", §1.1 Corollary G ($P^*(C_n\cap E^{\rm g})\le P^*(E)$, error events only, no success probability, nothing conditional); theorems stated for the uninterrupted run; checkpoints placed in §3.4, §4.4. |
| J1-2 move count | **NOT RESOLVED** (one sentence) | $B_n\le16$ via N5-e is in place (§1, §2.1, §6, §6.4 with $(B_n+5)(R+1)r_n\to0$). But §1 lines 75–77 now say the move-count condition "ensures" consistency of the primary inclusion estimates: false as written (see CA2-1, J2-1). |
| J1-3 ledger rows | RESOLVED | §2.3 rows N5-a…N5-e with conformance lines; L-26 untouched; T(3) bullet (N5-c), T(5) (N5-a), SP-0 (N5-b), C2 (N5-d) retagged. |
| J1-4 certificate | RESOLVED | §4.1 Theorem C1 as joint bounds for AG-M, AG-P, EV; Corollary C1′ with the pass-probability denominator and the NEW/Empirical input (§4.2 row); C2 converse joint; §5.4, §12 item 2 count passes directly. Proof inclusions re-checked. |
| J1-5 stronger C2 | RESOLVED | §4.1: (H3) is a subset-closure search; C2 is for $\widehat{\mathrm{HPM}}^{\rm after\ closure}$ and any add-stationary scored $\hat S$, $|\hat S|\le u$ (uniform Lemma C event); implementation notes present. |
| J1-6 peeling | RESOLVED | §3.1, §3.3: peeling induction as ruled; dynamic-range row gone; widened window $k'_1$ stated as the price; $D$-version kept as a remark. |
| J1-7 constants, path, cost | RESOLVED | §3.2/§11 constants (arithmetic agrees with CF and with the authors' independent values); noise event on the path window; $k_n=K$; dense-scan traffic priced, "$10^{-4}$" deleted, fraction left open (§3.4). The stall case is a spec gap, not a broken claim (CA2-2, NITPICK). |
| J1-8 window credibility | RESOLVED | §3.2, §4.2 rest on CITE_VERIFY items 2 and 4 (stronger), 1 (form), 3 (not a match); "Fundamental: same type as L-07(a)" gone. CF's precision on item 2's window (NITPICK below). |
| J1-9 citation record | RESOLVED | SP-2(a) beta-min step, RE$(s,\bar c)$, Fan–Lv form only, §8 step the authors', A-isl "derived here" with $h\ge0$, $\theta>0$, $R+1$ islands, Clopper–Pearson flagged unread; §13 carries the verdicts. |
| J1-10 what H1 proves | RESOLVED | §0 "What the baseline proves, plainly", §3.1, §7, §12 item 1 carry the required wording. CA2-3's "only way" point is wording (NITPICK below). |
| J1-11 "engine untouched" | RESOLVED | Phrase replaced everywhere; changed fields, placement (PathSearch before the final local search), no-output case, recomputation of flags, archive qualification, full Theorem 4 row audit, 1M caveat (§3.4–§3.5, §4.4, §10.1). CA2-4 is a precision in the archive description (NITPICK below). |
| J1-12 data-only anchor | RESOLVED | §6: deterministic data-only routines before any calibration stream; pilot/diag models excluded; order search → anchored tables → pilot and grid → final; SP-0 table cost in §6.1. |
| J1-13 A-tan | RESOLVED | §6.1, §10.1, §10.3: statement-form changes, four code traps (identities, empty-block convention with the product constant kept in the evidence scale, size prior, frozen anchor), Schur-complement assumption, enumeration validation, measured rerun baseline; grade local. |
| J1-14 engine options | RESOLVED (with the authors' qualification accepted) | §6.2 audit list; "suffices; necessity is not shown" (§6.2); §12 item 3 trade-off, no dominance claim. (iii): see below. |
| J1-15 pseudo-true target | RESOLVED | §2.1, §5.1: Thm M(iii) under A8(a),(b), almost sure, no rate; Cor M1(ii)(b) with its candidate hypotheses; matches the locked statements. |

**J1-14(iii), the authors' qualification: ACCEPTED.** My round-1 wording ("far below $\delta_{\hat A}$" implies collapse of the report) was too
strong. The anchor's resampling share is exactly $\pi(\hat A)/\{\pi(\hat A)+H(\hat A^c)/Z\}$, so the condition is $H(\hat A^c)/Z\ll\pi(\hat A)$; and the
reported PIPs are averages of Gibbs marks over $L+5$ terminal rounds, so parent collapse alone does not collapse them (with $p=1$ the mark
$\gamma(\{1\})/\{\gamma(\{1\})+\gamma(\emptyset)\}$ is the exact PIP from any state). §6.3 keeps the risk stated as decision-relevant, with both
conditions and no dominance claim. All three seats agree.

## Council remarks

| id | seat | ruling | one-line reason |
|---|---|---|---|
| CA2-1 | CA | **IMPORTANT** → J2-1 | Verified: §1 lines 75–77 say $(B_n+5)\rho_{z_n}=o_P(1)$ "ensures" consistency of the primary inclusion estimates. T(1) and T(3) carry a second term ($\mathbb E_0(1-W_r)^+$, resp. $b_n$) that the move count does not touch; at $B_n\le16$ the condition already follows from Theorem 2(b), so the sentence read literally claims primary-PIP consistency for the shipped sampler at every budget. A claim is wrong. (CF and CN passed it; the error is in the authors' expansion of my shorthand.) |
| CA2-2 | CA | NITPICK | Correct that "$k_n=K$ steps, skipping zero-residual columns" is undefined if no eligible column remains (CA's rank-deficient example is valid). No claim breaks: prefixes are scored at each step, and before $S_0$ is covered the A7⁺(a) floor in the peeling window gives a missing true column with positive residual norm, so $S_0$ is scored before any stall; the cost line is an upper bound. One-line spec. |
| CA2-3 | CA | NITPICK | "Only way" (§0 lines 58–59) and "needs an engine option" (§12 item 1) are meant under Theorem 2(b)'s hypotheses and (SP$_{\rm pre}$) with no further premise; the routes CA cites ($o_0(S_0)\to0$; $T_n(M_n-1)=o_P(N_n)$) add premises that §2.4 and §8 already show fail for S1 or lie outside our regime. C2's false-pass bound is not a recovery statement. Wording precision only; the J1-10 fix was applied as ruled. |
| CA2-4 | CA | NITPICK | Verified in `t5_metrics.R`: rows store `hpm`, `hpm_F`, `mpm`, `log_Z` and the **truth-relative** `D_pip`, `pip_min_z`, `pip_max_off`. They give AG-M and EV, and AG-P only where `hpm` $=z$; otherwise AG-P needs the PIP vector of the scratch fit. A one-clause precision in an archive description; no theorem, grade or decision moves. |
| CF note (J1-8, items 2 vs 4) | CF | NITPICK | Correct: "the floors of items 2 and 4 cover every fixed window" (§4.2; also §3.2's last clause) is exact for item 4 (growing $\bar p\succ s$); item 2 covers supports up to its own $Ks^*$. The "Literature: passed" tag stands on item 4 for the window and item 2 for the type. Wording. |

## Required fixes

**J2-1. Move-count sentence** (CA2-1; J1-2).
In §1 replace "For a general $B_n$: consistency of the primary inclusion estimates is ensured by $(B_n+5)\rho_{z_n}=o_P(1)$, and the rate the
bounds give is $O_P((B_n+5)r_n)$ (plus $\eta_n$ for A-mix), not $O_P(r_n)$; so $(B_n+5)r_n\to0$ suffices." by, in substance:

> For a general $B_n$, the condition $(B_n+5)\rho_{z_n}=o_P(1)$ replaces $B_n\le16$ in every large-sample statement. It controls only the
> move-count term $(B_n+5)\delta_{z_n}$ of Theorem T; it does not by itself give consistency of the primary inclusion estimates, which also
> needs the route's other term: the evidence shortfall $\mathbb E_0(1-W_r)^+$ in T(1) (controlled by T(2) or an anchored option), or the
> non-visit share $b_n$ in T(3) ($D_n\le b_n+o_P(1)$, consistency if also $b_n=o_P(1)$). Where that term is $O_P(r_n)$, the rate is
> $O_P((B_n+5)r_n)$ (plus $\eta_n$ for A-mix), not $O_P(r_n)$, and $(B_n+5)r_n\to0$ gives consistency.

Align the J1-2 line of the fix table at the top of the file (line 14) with this wording. Nothing else changes.

**Nitpicks to apply in the same edit (no council check needed):**
- CA2-2: §3.1 and §3.4, "at most $K$ steps; stop and keep all scored prefixes when no eligible column remains; before $S_0$ is covered the
  A7⁺(a) floor guarantees an eligible true column".
- CA2-3: §0 lines 58–59 and §12 item 1, "the only route found to unconditional recovery of the primary PIPs and median model under Theorem
  2(b)'s hypotheses and (SP$_{\rm pre}$), with no premise on start mass, budget or visits (§2.4, §8)".
- CA2-4: §3.5 visit grid, "the committed rows give (AG-M) and (EV) at the stored best model, and (AG-P) only where it equals the simulation
  truth; otherwise (AG-P) needs the PIP vector of the scratch fit (or a saved HPM-relative maximum error)".
- CF note: §3.2 and §4.2, "item 4 covers every fixed window; item 2 backs the type (a fixed multiple of the true size)".

## Package for the theorist pair

One sentence (J2-1) is a required fix; four wording nitpicks ride along. Lead edits §1 (and the fix-table line), applies the nitpicks, and
Astra signs off. Round 3 is a fix-check of J2-1 only (the council checks J2-1; the nitpicks need no review). If J2-1 is fixed as worded, the
proposal stops for the owner's review: Theorem T, the route A bounds, all J1 fixes and the Theorem 4 grades (none; local; local;
substantial; substantial) stand as ruled in round 2.
