IMPORTANT: 27  NITPICK: 5

# T5U round 1: Judge rulings

Judge: Opus 5.5 (Theory Dept judge seat, T5U). Read: `PROPOSAL.md`, `BRIEF_THEORISTS.md` (with the owner's Theorem 4 grading addendum),
`BRIEF_COUNCIL.md`, `REVIEW_CF.md`, `REVIEW_CA.md`, `REVIEW_CN.md`, `CITE_VERIFY.md` (branch `dept/theory-t5u`, 2c4718de); `THM4.md` §§1.2–1.3,
3.12–3.13; `LEDGER.md` rows L-07, L-14, L-15, L-24, L-26, L-27; `LOCKED_STATEMENTS.md` (Thm M, Cor M1); v3 source (`v3_core.cpp`
`ingest_tables` and `cpp_final_run`, `v3_ledger.h` TopStore/Ledger, `v3_start.h` `comp` and the mode DP, `v3_run.R` stream map, flags, list fields).

**Accepted at proposal stage (all three seats re-derived them; I re-checked the arithmetic):** the stay lemma and
$\bar\pi(e)\le(B+5)\delta_z$; Theorem T(1)–(5); Theorem C1's inclusions; Lemma C's sketch; the tangent-mass lemma and Theorem A-tan's
constants ($o_0\le e^{\rho}-1\le2\rho$ for $\rho\le1$); A-mix; A-ins and the $T=1$, $\pi_0=\pi$ counterexample; the A-isl bound (for $h\ge0$);
the rejections of NEON Candidates 2 and 3(ii). **Theorem 4 grades stand:** none (S, C, V), local (A-tan, A-mix), substantial (A-ins, A-isl pooled).
No seat found a false core theorem. The required fixes are about scope, ledger rows, delivery, strength of the search route, costs and the
honesty of the recommendation.

## Remark table

| id | seat(s) | ruling | one-line reason |
|---|---|---|---|
| CF-1 | CF (dup CA-3) | IMPORTANT → J1-4 | C1 is joint; "a run that passes is right" is the conditional reading and needs $\liminf P^*(\text{pass})>0$, not proved. (CF's aside "holds for any check, including always pass" is wrong: the inclusion uses that the check is agreement with $\widehat{\mathrm{HPM}}$; the main point stands.) |
| CF-2 | CF (dup CN-7.1) | IMPORTANT → J1-10 | Verified: Theorem S holds with the islands deleted and `mpm_list` $=S_0$ is the HPM fact relabelled; "both selection routes covered" misleads the owner on the MPM-via-PIPs route. |
| CF-3 | CF (dup CN-3, CA-4) | IMPORTANT → J1-3 | Verified against L-26's text: top store, block-table scoring, scoring of occupied models and the new searches are used but asserted by no row. |
| CF-4 | CF | IMPORTANT → J1-5 | Verified: under (H1)+(H2) Lemma C gives $\hat S\supseteq S_0$, the subset closure scores $S_0$, so the post-closure $\widehat{\mathrm{HPM}}=S_0$; calling that case a failure understates C's pass frequency and leaves a strictly stronger C2 on the table at no cost. |
| CF-5 | CF (+ CN-4 aside, CA-10) | IMPORTANT → J1-7 | Arithmetic checked: $k_{\rm fix}=1311$, $C_{\rm path}\approx4\times10^3$ vs $C_{\rm sel}\approx106$, $C_{\rm cert}/\varphi\approx19$; "larger proof constant" hides a factor near 40, and the costed $k_n$ (49) is not the proof's path length. |
| CF-6 | CF (dup CN-8, CA-11) | IMPORTANT → J1-8 | "Fundamental: same type as the accepted L-07(a)" claims a passed test that does not exist (L-07 is "not yet verified"); the credibility must rest on the now-verified items. Part (iii) is absorbed by J1-6. |
| CF-7 | CF (dup CN-6, CA-10) | IMPORTANT → J1-11 | Verified in source: E1 (`v3_run.R:182`), `local_certified` (`:179–195`), provenance, top store and list fields move; a guard checkpoint after a new search can turn a completed run into a no-output run. "Engine untouched" overstates. |
| CF-8 | CF | NITPICK | Units already match: `log_Z_r` is built on `logZbar0` with `log_gamma0` using `D->logprior`, the same $\varpi$ as `hpm_F` (CN verified; I checked `v3_start.h`). A conformance line is optional wording. |
| CF-9 | CF (dup CA-7, CN-9.1) | IMPORTANT → J1-12, J1-13 | The A-tan statement of Theorem 4 changes form (start evidence scale, $\gamma_0$ without $\varpi$), and the whole calibration is redone after the anchored tables; cost column understated. |
| CF-10 | CF | IMPORTANT → J1-3 | "Visiting majority $\Rightarrow\widehat{\mathrm{HPM}}=S_0$" needs the scoring of occupied models, which no row asserts. |
| CA-1 | CA (dup CN-1) | IMPORTANT → J1-1 | With §1's joint convention, "with probability tending to one, right" needs $P^*(C_n)\to1$, which L-27 does not give; success statements are unproved as written. |
| CA-2 | CA (dup CN-4) | IMPORTANT → J1-6 | Checked: a phase/peeling version of the §3.3 contraction removes bounded dynamic range at the price of a wider fixed window. |
| CA-3 | CA (dup CF-1) | IMPORTANT → J1-4 | Correct counterexample ($1/n$ pass rate, every pass wrong). Also right: MPM agreement alone does not certify the PIPs; C2's converse must be joint; pass frequencies must be counted directly. (Minor overstatement: a visiting majority does bound the AG pass frequency from below asymptotically; it says nothing about (H) or (EV).) |
| CA-4 | CA (dup CF-3, CN-3; + CN-2) | IMPORTANT → J1-3, J1-2 | Same missing rows; adds that a general move count needs $(B_n+5)\rho_z=o_P(1)$. |
| CA-5 | CA | IMPORTANT → J1-15 | Thm M(iii) gives exact support under A8(a),(b) with no rate; "the same holds" for $S_0^{\mathcal C}$ transfers the $O_P(r_n)$ reading without a source. |
| CA-6 | CA (+ CN-10.4) | NITPICK | Confirms Lemma C's $\varphi^2$ amplitude and the score link; the rest are writing details and an implementation order (test (H1) before generating subsets). Carried into J1-5 as a note. |
| CA-7 | CA (dup CF-9, CN-9.1) | IMPORTANT → J1-13 | Verified: `ingest_tables` offers the block subset $U$ with `logm_tab[b][c]`; an anchored entry scores $(\hat A\setminus C_b)\cup U$, so the existing ingestion would attach that score to the wrong model; also pilot scores before the anchored tables are uncosted. |
| CA-8 | CA (+ CN-7.2) | IMPORTANT → J1-14 | A-mix code cost "a few lines" omits start mode, leader store by $\log\gamma_0$, intermediate odds and acceptance ratios; the fixed-weight first-step condition is sufficient, not shown necessary ("needs"); "statistically the crudest" is unsupported. |
| CA-9 | CA | NITPICK | Missing standing hypotheses $h\ge0$, $\theta>0$ and the sum over $R+1$ islands; obviously intended (Markov on a nonnegative quantity); CA's own proof shows the bound survives the loss of item 9. Fold into J1-9's A-isl rewrite. |
| CA-10 | CA (dup CF-7, CN-6; + CF-5) | IMPORTANT → J1-11, J1-7 | "No sampler rerun" needs archived top stores, column maps and data/scorer, not verified; at $p=10^6$, $n=500$ one dense scan reads about 4 GB, so "below $10^{-4}$ of a run" is unpriced. |
| CA-11 | CA (dup CF-6, CN-8) | IMPORTANT → J1-8, J1-9 | A floor on $j_0$ nulls does not give a floor on a wider window; SP-2(a)/(b)/(c) each need the derivation steps the verifier also flags. |
| CA-12 | CA | NITPICK | The $\ge0.18$ at $\Pi=0.37$ figure is a correct evaluation of $e^{-\rho}$ for a hypothetical exact mass; label it so (list-based masses are upper estimates). Wording. |
| CN-1 | CN (dup CA-1) | IMPORTANT → J1-1 | Same as CA-1; mirror THM4's "Guarded delivery". |
| CN-2 | CN (+ CA-4) | IMPORTANT → J1-2 | Verified: THM4 §1.3 "the proof allows any $B$"; L-24 has no bound; every large-sample claim treats $(B+5)\delta$ as $O_P(r_n)$. Unproved without $B_n=O(1)$ or $B_nr_n\to0$. |
| CN-3 | CN (dup CF-3, CA-4) | IMPORTANT → J1-3 | Same; CN's capacity $40p+1$ and HPM order verified in `v3_ledger.h`. |
| CN-4 | CN (dup CA-2) | IMPORTANT → J1-6 | Peeling induction checked step by step: upper bound $s^2n\sigma_*^2b_{j_{m+1}}^2$, floor $(\varphi^2/2)n\sigma_*^2b_{j_{m+1}}^2$, contraction $1-\varphi^2/(4s)$, contradiction after $k_{\rm stage}$ steps. Correct at sketch level. Overstated: it does not remove the NEW window assumption, it widens it ($s\,k_{\rm stage}$). The $A$-dependence of $\tau$ through $k_1\ge j_0$ is right (J1-7). |
| CN-5 | CN | IMPORTANT → J1-12 | Verified: streams 0–9 are pilot/diag (`v3_run.R:8–11`) and inherited calibration models are offered to the final ledger (`v3_core.cpp`); "best model scored before the final streams" is not "a function of the data only" as §6 claims, against L-14. |
| CN-6 | CN (dup CF-7, CA-10) | IMPORTANT → J1-11 | Same; only SP-0 + (AG)/(EV) leaves the code literally untouched. |
| CN-7 | CN (dup CF-2; + CA-8) | IMPORTANT → J1-10, J1-14 | (1) as CF-2. (2) A-ins collapse at finite $n$ is real and decision-relevant; but CN's "A-tan dominates A-ins on finite-sample calibration" is unproved and must not be adopted. |
| CN-8 | CN (dup CF-6, CA-11) | IMPORTANT → J1-8, J1-9 | Stand-or-fall map needed; now settled by CITE_VERIFY (items 2, 4 VERIFIED, stronger). |
| CN-9 | CN (dup CF-9, CA-7) | IMPORTANT (part 1) → J1-13 | Part 1 verified: `Start::comp` and the mode DP set $\log r_b(\emptyset)=0$ by skipping empty blocks (`v3_start.h`); fixable by per-block renormalisation, but must be listed; (M2)/(C4) are re-read, not changed, for A-tan. Part 2 is NITPICK and partly wrong: 5(d)'s covariance is already listed; adding (M2)/(C3)/(C4) for the $(N+1)$-category draw is wording. |
| CN-10 | CN (+ CA-6) | NITPICK | All four correct and cosmetic: T(1)→T(3) in §5.2; define $b_r$ and occupancy timing; $O(p)$-memory Gram–Schmidt for PathSearch; $2^u$ scaling and `move_limit` post-processing of (H2). |

## Required fixes

**J1-1. Guarded delivery** (CA-1, CN-1; CF-7 guard part).
Delete the global sentence of §1 "Probabilities about reported quantities are joint with completion". State Theorem T, Theorem S, SP, C2's
converse and Theorems A-tan/A-mix/A-ins for the **uninterrupted run** (L-15), and define (SP) and (SP$_{\rm pre}$) on that run's scored set.
Add one shared corollary mirroring `THM4.md` "Guarded delivery": every bound on an error event (and every $O_P$ tail) holds jointly with
completion, $P^*(C_n\cap\text{error})\to0$; nothing conditional on completion; no success probability for the guarded call. State in §3.4/§4.4
where the new searches sit relative to the checkpoints (see J1-11).

**J1-2. Move count $B$** (CN-2, CA-4).
In §1 and every large-sample statement add $B_n\le16$ (the shipped rule $B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)$, recorded as a
NEW Route-F row under J1-3) or, for general $B_n$, the hypothesis $(B_n+5)r_n\to0$ (rate statements) / $(B_n+5)\rho_{z_n}=o_P(1)$ (consistency).
For A-isl: $(B_n+5)(R+1)r_n\to0$.

**J1-3. NEW Route-F ledger rows for Theorem 5** (CF-3, CN-3, CA-4, CF-10).
Replace "No NEW row, no CHANGES … uses only L-11 and L-26" (§2.3) by NEW rows used by Theorem 5 only, each with a conformance line; do **not**
edit L-26 (that would mark Theorem 4 REVISIT):
(a) top store $\mathcal T\subseteq\mathcal S$ holds the top $40p+1$ distinct fresh-scored models in $\succ$-order, so $\widehat{\mathrm{HPM}}\in\mathcal T$;
`pip_list`, `mpm_list`, `log_Z_list` are the exact renormalisation on $\mathcal T$ (`v3_ledger.h` TopStore/`offer_stores`; `v3_run.R:236–268`);
(b) every block submodel $U\subseteq C_b$, $|U|\le K$, is scored in the final ledger (`v3_core.cpp` `ingest_tables`; NaN only for $|U|>K$);
(c) every model a particle occupies, and every move candidate, is scored (`v3_engine.h` move evaluations);
(d) PathSearch and check (H) run after the islands, read no variate, offer every model they score to the ledger and stores;
(e) $B_n\le16$ (J1-2).
Retag T(3)'s large-sample bullet, §2.1 bullet (3), §5.1, SP-0 and T(5) against these rows. Until (c) is cited, the proved statement is
$\widehat{\mathrm{MPM}}=S_0$, and $\widehat{\mathrm{HPM}}=S_0$ on $\{S_0\in\mathcal S\}$ (CF-10).

**J1-4. What the certificate certifies** (CF-1, CA-3).
In §0 (row C), §4.1, §11 (row C), §12 item 1: state C1, C2 and (EV) as **joint** false-pass bounds (headline). Add the corollary
$P^*(\text{wrong}\mid\text{pass})\le P^*(\widehat{\mathrm{HPM}}\ne S_0)/P^*(\text{pass})$ and say the conditional reading needs
$\liminf_nP^*(\text{pass})>0$, which is an **empirical** input (same kind as route V), not proved. Drop "no empirical premise" for the conditional
reading. Say which check covers what: MPM agreement covers $\widehat{\mathrm{MPM}}$ only; the primary PIPs need the quantitative check
$\hat D\le t_n$ with $t_n\to0$; the evidence needs (EV). Restate C2's converse as $P^*(\hat S=S_0,\ s_0\le u,\ \text{(H) fails})\to0$.
In §5.4 and §12 item 2: (AG), (H), (EV) pass frequencies are measured directly per cell (completions and attempts counted); $b_n$ explains
passes (a visiting majority is a sufficient event for AG under concentration), it does not measure them.

**J1-5. Theorem C2 in its stronger form** (CF-4; CA-6, CN-10.4 notes).
Make (H3) a **search** (subset closure that scores all subsets of $\hat S$ and offers them), not a fail condition. Restate C2:
$$P^*\big(\text{(H1), (H2) hold at }\hat S,\ \widehat{\mathrm{HPM}}^{\rm after\ closure}\ne S_0\big)\to0,$$
for any add-stationary scored $\hat S$ with $|\hat S|\le u$ (Lemma C is uniform over the window), same assumptions and constant $C_{\rm cert}/\varphi$.
Note that the final local search or LS0 ending with `no_improvement` already gives (H2) at its endpoint (`v3_engine.h:394–414`); define (AG),
(EV) with the post-closure $\widehat{\mathrm{HPM}}$. Implementation notes: test (H1) before generating subsets ($2^u$ cap also on failed calls);
for $u<s_0$ a true pass is impossible; post-processing must re-check (H2) when a search ended at `move_limit`.

**J1-6. SP-1 without bounded dynamic range** (CN-4, CA-2; CF-6(iii)).
Replace the one-pass contraction by the peeling (phase) induction: order $b_{j_1}\ge\dots\ge b_{j_{s_0}}$;
$k_{\rm stage}=\lceil(4s/\varphi^2)\log(4s^2/\varphi^2)\rceil$; after $\{j_1,\dots,j_m\}\subseteq F$, $r(F)\le s^2n\sigma_*^2b_{j_{m+1}}^2(1+o(1))$; while
$j_{m+1}\notin F$, $r(F)\ge(\varphi^2/2)n\sigma_*^2b_{j_{m+1}}^2(1-o(1))$; contradiction after $k_{\rm stage}$ steps; $F^{(k)}\supseteq S_0$ for some
$k\le k'_{\rm fix}:=s\,k_{\rm stage}$. Delete the "bounded dynamic range" row from §3.2 and §14's open items; Theorem S then holds in the full
Theorem 2(b) regime. State honestly that the NEW window assumption remains and **widens** to $k'_1=\max\{j_0,\min(p,k'_{\rm fix})\}$ (CN's
"removes the only pending assumption" is not right: it removes the pending one, the window one stays). Keep the $D$-version as a remark (smaller
window when $D$ is known, e.g. under Corollary 1). Both designs have the floor on every window.

**J1-7. SP-1 constants, path length and cost** (CF-5, CA-10, CN-4 aside).
(i) Print in §3.2 and §11, for S1's constants, the orders of $k_{\rm fix}$ / $k'_{\rm fix}$, $C_{\rm path}$, $C_{\rm cert}/\varphi$ next to
$C_{\rm sel}$ (sketch level, flagged not line-checked); replace "larger proof constant" by the factor. (ii) Define the noise event on the path
window, so $\tau^2=2(k'_{\rm fix}+s+1)\log(p\sqrt n)$ and $C_{\rm path}=C_{\rm path}(s,\varphi)$; if $k_1\ge j_0$ is kept, list the $A$-dependence.
(iii) Set the algorithm's $k_n$ to what the proof uses ($K$, or a fixed cap $\ge k'_{\rm fix}$), not $\lceil\log n\rceil^2$, and recost §3.4 for it.
(iv) Price the scans (I/O: about 4 GB per dense scan at $p=10^6$, $n=500$), residual-norm updates and refits, or delete "below $10^{-4}$ of a
run" and leave the fraction open. (v) Say in §12 that under Theorem 2(b) at the threshold scale C2 needs no constant beyond $C_{\rm sel}$ for
$\varphi\gtrsim0.09$, while S needs $C_{\rm path}\gg C_{\rm sel}$; Theorem S's constant is immaterial only under Corollary 1.

**J1-8. Credibility of A7⁺(a) and C2's wider window** (CF-6, CN-8, CA-11; CITE_VERIFY items 1–4).
Rewrite the §3.2 and §4.2 rows: **Literature** test passed through CITE_VERIFY items 2 (YWJ 2016, Assumption B, RE$(Ks^*)$) and 4 (Song–Liang
2023, A1(3)), both VERIFIED as **stronger** (fixed floor on all supports up to a fixed multiple of $s$ / a growing size, not anchored);
item 1 (Zhang 2011) VERIFIED, form match, stronger; item 3 confirmed **not a match**. A stronger condition covering every fixed window implies
ours for $k'_1$ (J1-6) and for $\max\{j_0,u\}$. Delete "Fundamental: same type as the accepted L-07(a)" (L-07 is "not yet verified").
Record: A7⁺(a) is a population floor, like L-07(a); Song–Liang's floor is on the unstandardised Gram of bounded columns (same type, not an
equivalence). Optional: CITE_VERIFY's pointer to Narisetty–He Condition 4.4 as a closer combined floor/beta-min match.

**J1-9. Remaining citation record** (CITE_VERIFY items 1, 5–10; CA-11, CN-8, CA-9).
- SP-2(a) (item 1): Zhang's Theorem 2.1 is an $\ell_2$ bound; add the beta-min step $\sqrt6\,\epsilon_s/\rho_-(s)<\min_{S_0}|\beta_j|$ (scales matched,
  unnormalised $Q$) as the authors' own step.
- SP-2(b) (items 5, 6): replace RE$(s,3)$ by RE$(s,\bar c)$, $\bar c=(c+1)/(c-1)$ (3 only at $c=2$); the nested-prefix ranking and the
  population-to-sample RE step are the authors' own.
- SP-2(c) (item 7): Fan–Lv support the spectrum **form** only; the branching residual screen has no theorem there; say "proof internal".
- §8 remark (item 8): the step to the Bayes factor / start law is the authors'; Fan–Song's partial orthogonality is independence.
- A-isl (item 9, **NOT VERIFIED**): restate as "island model per Vergé et al. (2015); end-of-run $\hat Z_r$-weighted pooling of independent
  islands is derived here" and give the bound with $h\ge0$, $\theta>0$, the sum over all $R+1$ islands (CA-9).
- Route V gates (item 10, **UNREACHABLE**): flag in §5.2 "interval method per Clopper–Pearson (1934), DOI 10.1093/biomet/26.4.404, sent to
  the owner, not yet read"; nothing headline rests on it.
- Journal page/number citations ("p. 2506", "II.1", "pp. 1710–1711") were not checked: cite the arXiv versions read or flag them.
- §13 header: replace "all unverified" by the verdict column of CITE_VERIFY.

**J1-10. What H1 proves, honestly** (CF-2, CN-7.1).
Replace "both selection routes covered" (§0, §12). Required wording, in substance: "Every unconditional statement stands or falls with (SP)
or (SP$_{\rm pre}$). Under H1 the HPM route and the list outputs are proved by the search and exact scoring, not by the particles; the
PIP-based MPM route of the primary outputs is proved only conditionally (Theorem T's bounds; the certificate's false-pass bound), or
unconditionally with an engine option. `mpm_list` $=S_0$ follows from $\widehat{\mathrm{HPM}}=S_0$." State that the only sampler-specific
results under H1 are Theorem T and the certificate, and that a referee will read Theorem S as a property of the search wrapper. Keep H1 as the
zero-rerun baseline, with that label.

**J1-11. "Engine untouched" and the cost of S and C** (CF-7, CN-6, CA-10).
Replace "engine untouched" in §0, §7, §10.1, §11, §12 by "SMC sampler untouched (`pip_primary`, `mpm`, `log_Z` bit-identical); additive
deterministic scoring steps in the engine or in post-processing". List the fields that change: `hpm`, `hpm_F`, provenance, `near_ties`,
top store, list fields, flag E1 and `checks_passed_final`, `local_certified`. Say whether PathSearch and (H) sit inside the guarded call (new
checkpoints; a completed run can become a no-output run, as for LS0) or as unguarded post-processing; consider running PathSearch **before** the
final local search (then (H2) is the existing `local_certified`). Post-processing must recompute dependent flags. Qualify "no sampler rerun"
by the archive: it needs the original top store, column map and reproducible data/scorer per stored fit; state which archives (S1/S2,
visit grid, 1M) have them, or that replays are needed where they do not. Theorem 4 grade stays **none**, with a diff audit of every Theorem 4
row at the new tag, not only L-26/L-27. 1M: a standalone search on stored data is not a validated port.

**J1-12. The anchor must be a function of the data only** (CN-5; CF-9(ii); CA-7 pilot part).
In §6 define $\hat A$ as the $\succ$-best model scored by deterministic, data-only routines (shipped block tables / SP-0, PathSearch)
**before any calibration stream is read**; models inherited from pilot/diag islands are excluded. State the order: search → anchored tables
→ pilot and grid → final run (the whole calibration is redone, not only the tables), and include the shipped table scores needed by SP-0
before the anchored tables in the cost. Then L-14's "data only" clause and THM4 §3.12 hold with $\hat A$ among the data-only objects, and the
local grades stand. (Alternative, if the authors prefer: allow a random anchor and list the extension of the random-calibration paragraph and
Lemma 12 in column (b); then the grade must be re-justified.)

**J1-13. A-tan: implementation, Theorem 4 statement parts and cost** (CA-7, CF-9, CN-9.1).
Add to §6.1 and §10.1 (b)/(e): (i) the **statement** of Theorem 4 changes form: $\gamma_0$ without $\varpi$, block-specific tables, start evidence
scale $\gamma(\hat A)\bar Z_0^{\hat A}$ in place of $m(\emptyset)\bar Z_0$, Definition 1's start value, (3.1)–(3.2), $\zeta_t$ of Lemma 5;
(ii) code traps: anchored entries need their own scored-model identities $(\hat A\setminus C_b)\cup U$ (the existing `ingest_tables` would attach
the score to $U$); `Start::comp` and the mode DP assume $\log r_b(\emptyset)=0$ (renormalise each block by $r^{\hat A}_b(\emptyset)$ or change the
code); `log_gamma0` adds `D->logprior`, which A-tan removes; keep the frozen anchor in the final ledger; (iii) the "2–6 times table time"
estimate assumes Schur-complement reuse of $H_{\hat A}$, say so; (iv) validation by enumeration against the exact joint store, normaliser and
final evidence, not only start frequencies; (v) quantify the S1/S2 rerun compute (also for A-mix, A-ins). (M2)/(C4) are re-read, not changed.
Grade stays **local**.

**J1-14. Comparison of the engine options** (CA-8, CN-7.2).
(i) A-mix: replace "a few lines" / "small" by the audit list (calibration, start mode used by LS0, leader store by $\log\gamma_0$, intermediate
odds, acceptance ratios against $\pi_0'$) and its port/validation/rerun cost; grade stays **local**. (ii) Fixed-weight variant: "needs" →
"suffices" ($N\to\infty$ and $\xi_1\log(1/r_n)\to\infty$ are sufficient; necessity not shown). (iii) A-ins: state the finite-$n$ collapse
concretely: when $H(\hat A^c)/Z$ is far below $\delta_{\hat A}$ (as the measured evidence shortfalls suggest), $H^\dagger$ puts almost all
resampling weight on $\hat A$ and the reported PIPs approach $\mathbf 1\{j\in\hat A\}$, understating uncertainty, and wrong if $\hat A\ne S_0$.
Do **not** claim that A-tan dominates A-ins at finite $n$ (unproved). (iv) Replace "statistically the crudest" (§12) by the actual trade-off:
tuning sequence, finite-$n$ behaviour, rebuild and Theorem 4 cost.

**J1-15. Pseudo-true target** (CA-5).
Replace "With $z=S_0^{\mathcal C}$ and Theorem 3 the same holds" (§2.1) by the exact input: fixed candidates, Thm M(iii) under A8(a) and A8(b)
(exact support, almost surely, no rate), so the consistency statements transfer but not the $O_P(r_n)$ ones; growing candidate sets, Cor M1's
exact-selection clause with its candidate-specific hypotheses (rate as stated there). Same in §5.1.

## Package for the theorist pair

Round 2 (lead Fable pens, Astra verifies; council checks fixes only). Work order:
1. **Scope and delivery first:** J1-1, J1-2, J1-3 (new rows (a)–(e)), J1-15. These touch statements across §§1–6.
2. **Route S and C strength:** J1-6 (peeling, D removed, window widened), J1-7 (constants, $k_n$, cost), J1-5 (C2 with subset closure as search),
   J1-4 (joint headline, conditional corollary, which check covers what).
3. **Honesty for the owner:** J1-10, J1-11, J1-14; rewrite §0 table, §11 and §12 to match. Owner decision list in §12 item 4 should add:
   (iv) whether the certificate's conditional reading, which rests on measured pass frequency, is acceptable.
4. **Route A:** J1-12, J1-13 (grades unchanged: A-tan local, A-mix local, A-ins substantial, A-isl substantial).
5. **Citations:** J1-8, J1-9 from `CITE_VERIFY.md`; nothing headline rests on items 9 or 10, but both must be flagged in the text.
Nitpicks to apply silently: CF-8 (optional conformance line), CA-6, CA-9 (inside J1-9), CA-12 (label 0.18 as a hypothetical exact mass),
CN-9 part 2, CN-10 (four items).
Do not change: Theorem T, the route A bounds, the Theorem 4 grades. End with the file and Astra's sign-off note; list any disputed J1 item
with the reason.
