Overall: All fifteen required fixes J1-1 to J1-15 are applied correctly in `round2/PROPOSAL.md`; the places where the text goes beyond the judge's wording are sound, and I found no new issue that breaks a claim.

# T5U round 2: fix-check, seat CF (Council-Fable)

Checked: `round2/PROPOSAL.md` at `287e1310` against `round1/JUDGE_RULINGS.md` (J1-1 to J1-15), `round1/CITE_VERIFY.md`,
`LOCKED_STATEMENTS.md` (Thm M, Cor M1), `THM4.md` and the v3 source. No other round-2 review read.

## Fix table

| J1 item | Status | Reason (location) |
|---|---|---|
| J1-1 guarded delivery | FIXED | Global sentence gone; every theorem is for the uninterrupted run (§1, Theorem T, S, C1, C2, §6 header); (SP), (SP$_{\rm pre}$) defined on that run (§3.1, §6); Corollary G gives $P^*(C_n\cap E^{\rm g})\le P^*(E)$, nothing conditional, no success probability (§1.1); checkpoints placed (§3.4, §4.4). |
| J1-2 move count | FIXED | $B_n\le16$ as row N5-e, source `v3_preprocess.R:22` confirmed; general $B_n$ conditions as ruled (§1); A-isl has $(B_n+5)(R+1)r_n\to0$ (§6.4). |
| J1-3 ledger rows | FIXED | Five NEW Route-F rows N5-a to N5-e with conformance lines; L-26 not edited (§2.3). T(5), SP-0, T(3) bullet and §5.1 retagged; the fallback statement without N5-c is printed. |
| J1-4 certificate | FIXED | C1 and (EV) are joint false-pass bounds; Corollary C1′ with the $\liminf P^*(\text{pass})>0$ input labelled empirical (§4.1, §4.2 row); AG-M / AG-P / EV coverage split; C2's converse in joint form; pass frequencies measured directly, $b_n$ explains (§5.4, §12 item 2); §0 row C, §11 row C, §12 item 4(iv) agree. |
| J1-5 stronger C2 | FIXED | (H3) is a search; C2 is for the post-closure best model and any add-stationary scored $\hat S$ with $|\hat S|\le u$; (AG), (EV) use the post-closure model; the three implementation notes are in §4.1/§4.4. (H2) non-strict matches `no_improvement` (strict-improvement rule) in the source. |
| J1-6 peeling | FIXED | §3.3 induction is correct: upper bound $s^2n\sigma_*^2b_{j_{m+1}}^2$, floor $(\varphi^2/2)n\sigma_*^2b_{j_{m+1}}^2$, contraction $1-\varphi^2/(4s)$, with slack in $k_{\rm stage}$. Dynamic-range row deleted (§3.2, §14); window stated as wider, $k'_1$; $D$-version kept as a remark. |
| J1-7 constants, path, cost | FIXED | Table in §3.2 and §11 row S; my arithmetic agrees (1,181; 11,810; 1,311; $\approx4.4\times10^3$; $\approx1.3\times10^4$; 18.7). Noise event on the path window, $C_{\rm path}(s,\varphi)$; $k_n=K$; scans priced, the "$10^{-4}$" claim deleted and the fraction left open (§3.4); §12 "Constants" bullet. |
| J1-8 window credibility | FIXED | §3.2 and §4.2 rows rest on CITE_VERIFY items 2, 4 (stronger), 1 (form), 3 (not a match); "Fundamental: same type as L-07(a)" deleted; population-floor and Song–Liang notes recorded. See note 6 below. |
| J1-9 citation record | FIXED | SP-2(a) beta-min step, RE$(s,\bar c)$, Fan–Lv form only, Fan–Song step ours, A-isl "derived here" with $h\ge0$, $\theta>0$, sum over $R+1$ islands, Clopper–Pearson flagged unread; §13 carries verdicts and the arXiv versions. All match `CITE_VERIFY.md`. |
| J1-10 what H1 proves | FIXED | "Both selection routes covered" is gone; the required wording is in §0 ("What the baseline proves, plainly"), §3.1, §7 and §12 item 1; H1 labelled the zero-rerun baseline. |
| J1-11 "engine untouched" | FIXED | Replaced everywhere (no occurrence left); changed fields listed (§3.4, §4.4); guard placement and the no-output case stated; PathSearch placed before the final local search; archive qualification with what was read (§3.5); diff audit of every Theorem 4 row; 1M caveat. |
| J1-12 data-only anchor | FIXED | §6 first paragraph: deterministic data-only routines before any calibration stream, pilot/diag models excluded, order search → anchored tables → pilot and grid → final; cost of shipped tables under SP-0 in §6.1; §10.1 columns (b), (e). |
| J1-13 A-tan details | FIXED | Statement-form changes (§6.1, §10.1 (b)); four code traps; Schur-complement assumption; validation by enumeration against store, normaliser, evidence; rerun compute given in measured units (§10.3). Grade local. |
| J1-14 engine options | FIXED | A-mix audit list (§6.2, §10.1 (e)); "suffices; necessity is not shown"; A-ins finite-$n$ risk stated (§6.3; qualified, see note 1); "crudest" replaced by the trade-off, no dominance claim (§12 item 3). |
| J1-15 pseudo-true target | FIXED | §2.1 and §5.1 give Thm M(iii) under A8(a),(b), almost sure, no rate, and Cor M1(ii)(b) with its candidate hypotheses; both agree with the locked statements. |

**FIXED 15, NOT FIXED 0.**

## Places that go beyond the judge's wording

1. **J1-14(iii), A-ins collapse (the one the authors flag): sound, and more accurate than the ruling.** The anchor's resampling
   share is exactly $\pi(\hat A)/\{\pi(\hat A)+H(\hat A^c)/Z\}$, so the condition is $H(\hat A^c)/Z\ll\pi(\hat A)$; "far below $\delta_{\hat A}$" is not
   enough when $\pi(\hat A)$ is tiny (e.g. $\pi(\hat A)=10^{-6}$, $H(\hat A^c)/Z=10^{-3}$: share $\approx10^{-3}$). Parent collapse alone does not collapse
   the reported PIPs, since the $L+5$ terminal rounds still move; the $p=1$ example is right (the recorded mark is the exact PIP from any state).
   The risk remains stated as decision-relevant, with no dominance claim. Accept the qualification.
2. **J1-13(ii), renormalised tables (§6.1).** The added caveat that $c=\prod_br^{\hat A}_b(\emptyset)$ must stay in the evidence scale is correct:
   $Z=\gamma(\hat A)\,\bar Z_0^{\hat A}\,\pi_0(e^d)$ and $\bar Z_0^{\hat A}=c\,\bar Z_0$ of the normalised tables.
3. **J1-4, conditional bound without (SP) (§4.1).** The second display of Corollary C1′ is correct.
4. **J1-7, feasible path length (§3.2).** "$K\ge\min(p,k'_{\rm fix})$, i.e. $n\ge2k'_{\rm fix}$ for large $p$" is a correct consequence of $k_n=K$.
5. **§1, occupancy after every elementary step.** Sound: the first-visit domination holds step by step given the round orders, and
   round-end checking only enlarges $b_r$.
6. **J1-8, a precision that does not change the verdict.** §4.2 says the floors "of items 2 and 4 cover every fixed window". That is exact for item 4
   (growing size $\bar p\succ s$). Item 2 covers supports up to $Ks^*$ for its own constant $K$, so it backs the type (fixed multiple of the true size)
   and covers $k'_1\approx1.2\times10^4$ nulls only if $K$ is that large. The "Literature: passed" tag therefore rests on item 4 for the size and on
   item 2 for the type; §3.2's conditional sentence is already correct. Wording only; within the judge's own phrasing.

One field-list detail under J1-11, not a claim: with PathSearch before the final local search, flag E3 and the local-search archive of new runs
also change; they sit inside `checks_passed_final` and "recomputed" as written.

## Remarks

None. No NOT FIXED item and no new claim-breaking issue.
