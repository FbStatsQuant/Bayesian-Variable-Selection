Overall: The mathematics holds at proposal stage (Theorem T, C1, the C2 skeleton, the route A bounds and the Theorem 4 grades all check), but the recommendation oversells H1 = S + C in three places, the ledger tags miss four needed rows, and Theorem C2 can be stated more strongly at no cost.

# T5U round 1: review, seat CF (Council-Fable)

Reviewed: `PROPOSAL.md` at `5c64a901`, against `THM4.md`, `LEDGER.md`, `LOCKED_STATEMENTS.md`, `t5/phase1/round1/MERGED.md`
(d529b1a8) and the v3 source (`Scripts/SMC_BVS/core`). `CITE_VERIFY.md` did not exist when I wrote this. No other review read.

## Checked and found correct (re-derived, sketch level)

- **Stay lemma, marks at $z$, $\bar\pi(e)\le(B+5)\delta_z$.** Reversibility gives $P(z,y)\le q_\varphi(y)/q_\varphi(z)$; the $p$ Gibbs
  steps hit distinct models, so they cost one unit together; $B+2$ further units. Marks: $x/(\pi(z)+x)\le\delta_z$ for $x\le\delta_z$.
- **T(1).** (FK) at $t=T$ with $g=e$; $\bar e_r\le W_r\bar e_r+(1-W_r)^+$; Markov. The pooled tail on $\{\min_rW_r\ge a\}$ is
  $(B+5)\delta_z/(a\theta)$ for every $R$, with no independence.
- **T(2).** $\mathsf D_{t+1}=\mathsf D_t\,\eta_t(h_{t+1})$ and $u_th_{t+1}=u_{t+1}$ hold with $W_{(t)}=z_t/\zeta_t$ of Lemma 5; only stages
  $t\le T-1$ are used; the telescoping and $1/a_T-1/a_0=\rho_z-o_0$ give the bound. Correct for every grid and $N$.
- **T(3).** First-visit domination and $\mathbb E_0[W_rb_r]\le\delta_z$ (the no-visit indicator is a function of the terminal record).
- **T(4), T(5).** Deterministic; correct. Source: the top store keeps the $\succ$-best fresh score (`v3_ledger.h:43–57, 72, 78, 112`), the final
  run has its own ledger and cache (`v3_core.cpp:407–409`), and `v3_list_fields` renormalises $e^{F}$, $F=\log\varpi+\log m$, on that store (`v3_run.R:245–268`).
- **SP-0.** Every block subset with $|U|\le K$ is scored in the final ledger (`v3_core.cpp:372–387, 408`; NaN only if $|U|>K$, `v3_start.h:39`).
- **SP-1 sketch.** Steps (a)–(c), the contraction count and the $t$-ranking are consistent. See CF-5 for the constants.
- **C1.** Trivially true. **C2.** (H1)+(H2)+Lemma C $\Rightarrow\hat S\supseteq S_0$; Lemma C's amplitude $\varphi^2\sqrt n\,\sigma_*b_{\min}$ follows from
  $\lVert\beta\rVert_2^2/\lVert\beta\rVert_1\ge\min\lvert\beta_j\rvert$ (no dynamic range); with A7′(b) ($\varphi\,b_{\min}$ on the left) the threshold
  $C_{\rm cert}/\varphi$ is in the right units; margin $\tfrac14(C_{\rm cert}-\sqrt{2(u+s+1)})^2>1$ matches the price $\log(2p)+\tfrac12\log(n+1)$.
- **Route A.** Tangent-mass lemma; A-mix ($o_0\le\eta_n/(1-\eta_n)$, fixed-weight variant with Hölder); A-ins ($\mathbb E_0H=Z\pi$ from Lemma 5 at
  $T-1$, $W^\dagger\ge\pi(\hat A)$, $(B+6)\delta$); A-isl bound; the $V$ counterexample. All correct.
- **Theorem 4 grades.** none / local / local / substantial / substantial: I agree (two additions for A-tan in CF-9).

## Remarks

**CF-1 [important]. §0 table (row C), §4.1 Theorem C1, §11 row C, §12 item 1: the certificate is a joint statement, read as a conditional one.**
*Problem.* C1 says $P^*(\text{pass},\ \text{wrong})\to0$. Its proof is $\{\text{wrong}\}\cap\{\text{pass}\}\subseteq\{\widehat{\mathrm{HPM}}\ne S_0\}$, so it holds for
*any* check, including "always pass". The proposal words it as "a run that passes the check is right" and "primary PIPs, MPM and evidence **on checked runs**".
That is the conditional reading, $P^*(\text{wrong}\mid\text{pass})\to0$, and it holds only if $\liminf_nP^*(\text{pass})>0$:
$$P^*(\text{wrong}\mid\text{pass})\le\frac{P^*(\widehat{\mathrm{HPM}}\ne S_0)}{P^*(\text{pass})} .$$
Nothing proved bounds $P^*(\text{pass})$ below for the shipped sampler; that is (V½) in other clothes.
*Why it matters.* "No empirical premise" is true of the theorem as written and false of the meaning the owner will take from it.
*Fix.* State C1 as joint, add the displayed corollary, and say in §0, §11, §12 that the conditional reading rests on the measured pass
frequency (an empirical input, the same kind as route V). Same for C2 and (EV).

**CF-2 [important]. §0 ("both selection routes covered"), §3.1, §11, §12 item 1: what H1 proves does not involve the sampler.**
*Problem.* (i) Theorem S holds "for every calibration and all $N,R\ge1$" because the particles play no role: under SP-1 the statement is that forward
least squares plus exact scoring recovers $S_0$; under SP-0 that a block table contains $S_0$. It would hold with the islands deleted.
(ii) `mpm_list` $=S_0$ is forced once $S_0\in\mathcal T$ and $\pi(S_0)>1/2$: it is the HPM statement relabelled, not the MPM route "via the PIPs"
of the owner's constraint. (iii) By CF-1, C adds no information about the primary PIPs. So for the shipped engine no engine-untouched route
proves the PIP-based MPM, and the only sampler-specific result is Theorem T (the sampler does not lose a dominant model it holds;
error at most $(B+5)\delta$ plus evidence shortfall).
(iv) The same holds for route A: its theorems are true at $N=1$; they show the sampler keeps the anchor, and everything rests on (SP$_{\rm pre}$).
*Why it matters.* This is the owner's benefit question, and a thesis committee will see it at once.
*Fix.* Say in §0 and §12: "every unconditional statement stands or falls with (SP)/(SP$_{\rm pre}$); under H1 the HPM route is proved by the
search, the PIP-based MPM route is proved only conditionally (Theorem T), or unconditionally with an engine option." Replace "both selection routes covered".

**CF-3 [important]. §2.3 ("No NEW row, no CHANGES"; "uses only L-11 and L-26"), §3.2, §4.2, §5: four facts are used that no ledger row asserts.**
*Problem.* L-26 says the scored set "**may** contain other models (block-table models, …, move candidates, search models)". Used but not asserted:
1. the store $\mathcal T\subseteq\mathcal S$ keeps the $\succ$-best scored model, and the list outputs are the exact renormalisation on $\mathcal T$
   (T(5), Theorem S; Theorem 4's scope excludes the list outputs);
2. every block-table model is scored in the final run (SP-0);
3. every model occupied by a particle is scored (T large-sample bullet (3) and (V½) $\Rightarrow\widehat{\mathrm{HPM}}=z_n$; `MERGED.md` uses it as method fact M5);
4. PathSearch and check (H) offer their models to the ledger and the store, after the islands, reading no variate.

Items 1–3 are true in the source (references above; item 3: every candidate goes through `eval`, `v3_engine.h:89–104`).
*Why it matters.* The protocol wants one row per assumption; the tag table is what the judge and the owner sign.
*Fix.* Add four **NEW** Route-F rows to Theorem 5 with their conformance lines. Do **not** edit L-26's text: a text change marks Theorem 4 REVISIT;
new rows keep the Theorem 4 grade at "none".

**CF-4 [important]. §4.1 check (H), Theorem C2: (H3) should be a search, not a pass condition.**
*Problem.* On (H1)+(H2), Lemma C gives $\hat S\supseteq S_0$ with probability tending to one. The subset closure then **scores** $S_0$, so after the
closure $\widehat{\mathrm{HPM}}=S_0$ by T(4), whether or not a better subset "turned up". The proposal calls that case a failure, although it is exactly
the case (pair trap of O2) where the closure repairs the answer.
*Stronger statement, same proof, same assumptions:*
$$P^*\big(\text{(H1), (H2) hold at }\hat S,\ \ \widehat{\mathrm{HPM}}^{\rm after\ closure}\ne S_0\big)\to0 .$$
It holds for any add-stationary scored model of size at most $u$, not only the best one: in particular the endpoint of the existing final local search
or LS0 when it ends with `no_improvement` (it scans every feasible addition, `v3_engine.h:394–399, 413–414`). So "local search endpoint of size
$\le u$ + subset closure" is a search property on an observable event, with constant $C_{\rm cert}/\varphi$ and no dynamic range.
*Why it matters.* Higher pass frequency at zero cost; the owner's stated risk is suboptimal theorems.
*Fix.* Restate C2 this way; define (AG), (EV) with the post-closure $\widehat{\mathrm{HPM}}$; keep the converse as is.

**CF-5 [important]. §3.1 SP-1, §3.2 row "$C_\beta>C_{\rm path}$", §3.4, §11 row S ("Larger proof constant"): the size of the strengthening is not shown.**
*Problem.* From the proposal's own sketch (my arithmetic, sketch level): at S1's constants $s=10$, $\varphi^2=0.25$, $D=1.5$,
$$k_{\rm fix}=\lceil160\,\log3600\rceil=1311,\qquad C_{\rm path}\ \gtrsim\ \frac{4\sqrt s\,\sqrt{2(k_1+s+1)}}{(1-2^{-1/2})\,\varphi}\approx4\times10^3,$$
against $C_{\rm sel}\approx106$ and $C_{\rm cert}/\varphi\approx19$. So under Theorem 2(b) proper (effects at the threshold scale) Theorem S needs a
beta-min constant about 40 times Theorem 2(b)'s, while C2 needs none beyond it. Only under Corollary 1 (fixed effects) is the constant immaterial.
Also the stated rule $k_n=\min\{K,\lceil\log n\rceil^2\}$ (49 at $n=500$) is not the path length the proposition uses, $\min(K,k_{\rm fix})$ (250 there);
the cost line of §3.4 is for the shorter path.
*Why it matters.* Assumption strength is the cost side of route S; "larger" hides a factor of about 40 and the contrast with C2.
*Fix.* Print the orders of magnitude of $k_{\rm fix}$, $C_{\rm path}$, $C_{\rm cert}/\varphi$ next to $C_{\rm sel}$ in §11. State Theorem S's headline in
Corollary 1's regime (as §12 already leans), and present C2 in the form of CF-4 as the version with Theorem 2(b)'s own constant. Set the algorithm's
$k_n$ to what the proof uses ($K$, or a fixed cap $\ge k_{\rm fix}$) and cost that.

**CF-6 [minor]. §3.2 rows A7⁺(a) and "bounded dynamic range": credibility basis.**
(i) "Fundamental: same type as the accepted L-07(a)" is circular today: L-01 to L-10 are "not yet verified" in the ledger. A7⁺(a) therefore stands
or falls with literature items 2 and 4 (item 1 backs the form only; item 3 is not a match). (ii) The verifier should record that A7⁺(a) is a
**population** floor under random design, while a fixed-design sample-Gram condition is a match in type only through A4. (iii) S1 is **outside**
Corollary 1's regime (its effects shrink), so for S1 bounded dynamic range is a live NEW assumption with pending credibility; it holds by
construction ($D=1.5$). *Fix:* say (i)–(iii) in the table.

**CF-7 [minor]. §3.4, §3.5, §4.4, §10.1 row S, C: "engine untouched" is true of the sampler; state what else moves.**
Source confirms the searches run after the islands and read no uniform (`v3_core.cpp:453–481`), so `pip_primary`, `mpm`, `log_Z` are bit-identical.
Not said: for a run that completes, also `hpm_F`, provenance, `near_ties`, `top_store`, flag E1 (`island_best < hpm_F - 1`, `v3_run.R:182`), hence
`checks_passed_final`, and `local_certified` (`v3_run.R:179`; FALSE whenever a search placed after the local searches changes the HPM) change.
A guard checkpoint after the new steps can turn a completed run into a no-output run, as for LS0 (`v3_core.cpp:480`). *Fix:* list the fields;
run PathSearch **before** the final local search (then (H2) is the existing `local_certified` and only the closure is new); post-processing of stored
fits must recompute the flags; the new tag needs a diff audit of every Theorem 4 row, not only L-26, L-27.

**CF-8 [minor]. §4.1 check (EV) and $\hat\rho_r$: units.** Both compare `log_Z_r` with `hpm_F`. The identity $\hat\rho_r=W_r/\pi(S_0)$ needs
$\hat Z_r$ on the scale of $\sum_\Omega\varpi m$ with the normalised $\varpi$ that `hpm_F` uses. The proposal flags units for A-ins only. *Fix:* one
conformance line and an enumeration test ($\hat Z/\gamma$ against the exact $1/\pi$).

**CF-9 [minor]. §6.1, §10.1 row A-tan: two omissions in an otherwise right "local" grade.**
(i) The **statement** of Theorem 4 changes form too, as for A-ins: $\gamma_0$ no longer carries $\varpi$ and the tables are block-specific, so §1.1
($\gamma_0$, $d$, $Z=m(\emptyset)\bar Z_0\pi_0(e^d)$), the start evidence value of Definition 1, (3.1)–(3.2) and $\zeta_t$ of Lemma 5 are rewritten.
(ii) The grid is calibrated by pilot islands under the start law, so the order becomes search → anchored tables → pilot and grid → final run:
the whole calibration is redone, not only the tables. The compute of the full S1/S2 rerun is not quantified for any A option. *Fix:* add both to column (b)/(e).

**CF-10 [minor]. §2.1 large-sample bullet (3), §5.1.** "A visiting majority gives $\widehat{\mathrm{MPM}}=\widehat{\mathrm{HPM}}=S_0$" needs row 3 of CF-3;
until that row exists the proved statement is $\widehat{\mathrm{MPM}}=S_0$, and $\widehat{\mathrm{HPM}}=S_0$ on $\{S_0\in\mathcal S\}$. *Fix:* word it so, or cite the new row.

## Literature dependence (for the judge)

| Claim | Rests on | If the item fails |
|---|---|---|
| Theorem T, C1, C2, Lemma C, route A (all options) | none | stands |
| SP-1 (proof) | none | stands |
| A7⁺(a) credibility | items 2, 4 (item 1: form only) | assumption has no passed test (CF-6); the proof is unaffected |
| Bounded dynamic range outside Corollary 1 | no item yet | stays PENDING; Theorem S restricted to Corollary 1's regime |
| SP-2(a) / (b) / (c) | item 1 / items 5, 6 / item 7 | that variant falls; not on the recommended path |
| §8 remark on restricted designs | item 8 | remark only |
| A-isl | item 9 is context; the bound is elementary | stands |
| Route V gates | item 10 | interval method only |

## Designs (brief item 2)

- **S1, AR(1) $\rho=0.6$.** Population floor $0.25$ on every window: A7′(a), A7⁺(a), C2's window hold. $D=1.5$. Beta-min: below $C_{\rm sel}$
  (inherited), and below $C_{\rm path}$ by a further factor of about 40 (CF-5); above nothing that certifies. C2's extra constant is not binding.
- **Equicorrelated arm ($\rho_X=0.5$, $s_0=1$).** Inside Theorem 2(b) by construction; SP-0 applies (source-true); floor $0.5$ on every window;
  C2 with $u>j_0=4$ needs the wider window, which holds.
