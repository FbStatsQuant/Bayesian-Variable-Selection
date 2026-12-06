Overall: The core mathematical machinery (Theorem T, the stickiness/first-moment bounds, Lemma C, and all four anchored options) is sound and the Theorem 4 grades are right, but the proposal needs fixes on the guarded-run convention, missing $B=O(1)$ and top-store ledger assumptions, deterministic anchor scoping, an unnecessary dynamic-range assumption in SP-1 that can be removed outright, and a more candid framing of "engine untouched" and H1/A-ins trade-offs before the owner's decision.

## Verification summary (claims, designs, and bridge reports)

- **Verified as sketched:** Theorem T's Stay lemma, marks-at-$z$ bound $|o_j(z,1)-\mathbf 1\{j\in z\}|\le\delta_z$, T(1) evidence form, T(2) grid-free monotone start form, T(3) visit domination and $\mathbb E_0[W_rb_r]\le\delta_z$, T(4), and T(5) list bounds ($|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in z\}|\le\delta_z$ holds for all $\pi(z)>0$). Theorem C1, Check (EV) (units match: `log_Z` and `hpm_F` both use normalised `D.logprior`), Theorem C2, and Lemma C (including $0\le Q_S-\mathrm{RSS}^{\rm std}_S\le 1+O(1/n)$, determinant ratio, Case 1/2 log-gains, and $C_{\rm cert}>\sqrt{2(u+s+1)}+2$). Route A's Tangent Mass Lemma ($\pi_0^{\hat A}(\hat A)\ge e^{-\rho_{\hat A}}$, giving $\ge 0.182$ at $\Pi=0.37$), A-mix and its fixed-weight Hölder first-step bound, A-ins exact identities and Astra's $T=1,\pi_0=\pi$ counterexample to $W\le M_n$ and $\operatorname{Var}W\le V$, and A-isl's Chernoff–Markov bound.
- **Bridge reports (`NEON.md`):** The rejections of NEON Candidate 2 (random-order sweep breaks drift/deletion-order arguments; cap $K=s_{\max}$ reopens Theorems 1–3) and NEON Candidate 3(ii) (Astra's two-predictor counterexample succeeds because `NEON.md`'s $C_{\rm coh}$ omits $\bar\kappa$, so $H>C_\beta/\sqrt2$ forces $\pi_0(\{1,2\})/\pi_0(\{1\})\to0$) are both verified; NEON Lemmas A, B, 1.2, 1.3, and (H) hold and are strictly improved by T(2) and A-mix's first-step bound.
- **Designs:** Both S1 AR(1) ($\rho=0.6$, $\varphi^2=(1-\rho)/(1+\rho)=0.25$ on every subset, $D=1.5$, beta-min multiplier $<6$ against $C_{\rm sel}\ge106$) and the equicorrelated arm ($\varphi^2=1-\rho_X$, $s_0=1$, $D=1$, covered unconditionally by SP-0) are accurately analysed.
- **Theorem 4 grades:** `none` (S, C, V), `local` (A-tan, A-mix—provided $\hat A$ is deterministic; see CN-5), `substantial` (A-ins, A-isl pooled) are all right.

---

## CN-1 `[important]` — Guarded-run convention breaks $P^*(\text{right})\to1$ statements in Theorem S and Route A

- **Location:** §1 (line 60), §3.1 Theorem S (lines 149–150), §6.1–§6.3 (lines 358, 371, 388).
- **Problem:** §1 stipulates globally that "Probabilities about reported quantities are joint with completion of the guarded run (L-27)." Under that convention, the conclusions "with probability tending to one, $\widehat{\mathrm{HPM}}=S_0,\dots$" (Theorem S) and "$P^*(\widehat{\mathrm{MPM}}=\widehat{\mathrm{HPM}}=S_0)\to1$" (A-tan, A-mix, A-ins) assert $P^*(C_n\cap\{\text{right}\})\to1$, which requires $P^*(C_n)\to1$. Row L-27 never supplies $P^*(C_n)\to1$; it only identifies guarded outputs with uninterrupted outputs on $C_n$. (By contrast, Route C in §4.1 and Route V in §5.1 correctly phrase their conclusions as error events $P^*(C_n,\text{wrong})\to0$.)
- **Why it matters:** As stated, Theorem S and Route A are literally false whenever the time guard can trigger with non-vanishing probability.
- **Concrete fix:** Mirror `THM4.md` §1.2 ("Guarded delivery"): state Theorem T, Theorem S, and Route A for the uninterrupted ideal run (L-15), and add one shared guarded-delivery corollary via L-27 stating that every error-event probability bound $P^*(\text{error})\to0$ (and every $O_P(r_n)$ tail) holds jointly with completion, $P^*(C_n\cap\text{error})\to0$.
- **Suggested level:** `[important]`

---

## CN-2 `[important]` — Missing $B=O(1)$ (or $Br_n\to0$) hypothesis in all large-sample primary-output claims

- **Location:** §1 (lines 41–42), §2.1 Large samples (lines 93–96), §4.1 diagnostics (line 257), §5.1 (line 307), §6.1–§6.4 (lines 358, 371, 388, 402).
- **Problem:** §1 imports `THM4.md` §1 and ledger rows L-11–L-27, where $B$ is completely unconstrained (`THM4.md` §1.3 explicitly writes "the proof allows any $B$"; L-24 imposes no upper bound on $B$). Yet every large-sample statement treats $(B+5)\delta_{S_0}$ and $(B+5)\rho_{S_0}$ as $O_P(r_n)$ or $o_P(1)$ without stating an upper bound on $B$ (e.g. $B=O(1)$ or $Br_n\to0$).
- **Why it matters:** Without bounding $B$, the large-sample consistency and $O_P(r_n)$ rate claims in Theorem T's large-sample reading, Route C's diagnostics, Route V, and all four Route A options fail if $B_n\gtrsim 1/r_n$.
- **Concrete fix:** State explicitly in §1 and in each large-sample theorem that $B=O(1)$—specifically the shipped design choice $B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)\le16$ (Route F, already recorded in `THM4.md` §1.3)—or $Br_n\to0$ where only consistency is asserted (and $(B+5)(R+1)r_n\to0$ in A-isl).
- **Suggested level:** `[important]`

---

## CN-3 `[important]` — Missing NEW ledger rows for top store / list outputs (T(5), Theorem S) and mandatory block-table ingestion (SP-0)

- **Location:** §2.3 (lines 125–131), §3.1 SP-0 (lines 155–157), §10.1 (line 460).
- **Problem:** §2.3 claims "No NEW row, no CHANGES. The list part (5) extends the scope beyond Theorem 4's (which excludes the list outputs); it uses only L-11 and L-26." Checking `LEDGER.md` verbatim, L-26 neither defines the top store $\mathcal T$ nor states $\widehat{\mathrm{HPM}}\in\mathcal T$, nor defines `pip_list`, `mpm_list`, or `log_Z_list`. Likewise, SP-0 cites L-26 to conclude that every feasible block-table model is scored, whereas L-26 only says the scored set "*may* contain other models (block-table models, …)"—permissive wording that does not logically imply $S_0\in\mathcal S$ when $S_0\subseteq C_b$.
- **Why it matters:** Under `THEORY_PROTOCOL.md`, Phase 1 safe stop requires a word-for-word Haiku ledger check. Theorem T(5), Theorem S, and SP-0 are not deducible from L-11 and L-26 alone.
- **Concrete fix:** Add a NEW Route-F ledger row (say S7) used by Theorem 5 only—leaving L-26 and Theorem 4 untouched—stating: (a) the top store $\mathcal T\subseteq\mathcal S$ holds the top $40p+1$ distinct scored models in $\succ$-order (so $\widehat{\mathrm{HPM}}\in\mathcal T$), and `pip_list`, `mpm_list`, `log_Z_list` are computed from $\mathcal T$ as in `v3_run.R:245–268` (conformance: `v3_ledger.h:43–64,78,89–94`, `v3_run.R:245–268`); and (b) every feasible block submodel $U\subseteq C_b$ with $|U|\le K$ is scored and offered to $\mathcal S$ (`v3_core.cpp:376–386`, `v3_start.h:89–96`).
- **Suggested level:** `[important]`

---

## CN-4 `[important]` — Route S: Bounded dynamic range ($b_{\max}\le Db_{\min}$) is unnecessary in Proposition SP-1 and can be eliminated by peeling

- **Location:** §3.1 Proposition SP-1 (lines 163–170), §3.2 (line 187), §3.3 (lines 199–200), §11 (line 487), §12 (line 504), §14 (line 561).
- **Problem:** Proposition SP-1 introduces the NEW assumption $b_{\max}\le D b_{\min}$, which has no literature backing ("credibility PENDING" outside Corollary 1) and causes §12 to retreat to Corollary 1's fixed-effect regime first. In fact, the exact same forward-least-squares algorithm (`PathSearch`) and the exact same proof primitives (steps (a)–(c) of §3.3) prove SP-1 **without** bounded dynamic range, via an $s_0$-stage peeling induction. (Separately, §3.1 writes $C_{\rm path}(s,\varphi,D)$ while §3.3 puts $\tau^2=2(k_1+s+1)\log(p\sqrt n)$ with $k_1\ge j_0$, which introduces an unlisted dependence on $A$.)
- **Why it matters:** Dropping $b_{\max}\le D b_{\min}$ removes the only pending-credibility assumption in Route S, upgrades SP-1 from Corollary 1 to the full Theorem 2(b) regime (allowing arbitrary $b_{\max}/b_{\min}\to\infty$), and removes any need to pivot to SP-2.
- **Concrete fix:** Order $S_0=\{j_1,\dots,j_{s_0}\}$ so that $b_{j_1}\ge\dots\ge b_{j_{s_0}}=b_{\min}$, and set
  $$k_{\rm stage}:=\left\lceil\frac{4s}{\varphi^2}\log\frac{4s^2}{\varphi^2}\right\rceil,\qquad k_{\rm fix}':=s\,k_{\rm stage}$$
  (independent of $D$). Induct on $m=0,1,\dots,s_0$ that $F^{(mk_{\rm stage})}\supseteq\{j_1,\dots,j_m\}$: once $\{j_1,\dots,j_m\}\subseteq F^{(mk_{\rm stage})}$, monotonicity of $F^{(k)}$ gives
  $$r\big(F^{(mk_{\rm stage})}\big)=\Big\|(I-P_{F^{(mk_{\rm stage})}})\sum_{i=m+1}^{s_0}\tilde\beta_{j_i}x_{j_i}\Big\|^2\le s^2 n\sigma_*^2 b_{j_{m+1}}^2(1+o(1)),$$
  while as long as $j_{m+1}\notin F$ we have $r(F)\ge(\varphi^2/2)n\sigma_*^2 b_{j_{m+1}}^2(1-o(1))$ (step (a)) and $r(F)\ge(\varphi^2/2)n\sigma_*^2 b_{\min}^2(1-o(1))$, so steps (b)–(c) still multiply $r(F)$ by at most $1-\varphi^2/(4s)$ at every step. After $k_{\rm stage}$ further steps without adding $j_{m+1}$, $r(F)\le(\varphi^2/4)n\sigma_*^2 b_{j_{m+1}}^2(1+o(1))$, a contradiction. Thus $F^{(k)}\supseteq S_0$ for some $k\le k_{\rm fix}'$, and $|t|$-ranking recovers $S_0$ unchanged. Finally, define the SP-1 noise event on $|J|\le k_{\rm fix}'$ (not $k_1$) so $\tau^2=2(k_{\rm fix}'+s+1)\log(p\sqrt n)$ and $C_{\rm path}=C_{\rm path}(s,\varphi)$ is genuinely free of $A$ and $D$.
- **Suggested level:** `[important]`

---

## CN-5 `[important]` — Route A: Anchor $\hat A$ definition conflicts with "data only" (L-14) and Theorem 4 §3.12 (Random calibration)

- **Location:** §6 (lines 337–338), §10.1 (lines 461–463).
- **Problem:** §6 defines $\hat A$ as "the best model scored **before the final streams are read** (PathSearch run in the calibration, a function of the data only; L-14)." In the v3 engine, calibration includes **random** pilot and diagnostic islands (streams 0–9, `v3_run.R:8–11`). Therefore, "the best model scored before the final streams are read" depends on streams 0–9 and is **not** a function of the data only.
- **Why it matters:** `THM4.md` §3.12 (Lemma 12, lines 467, 471, 475) explicitly relies on L-14 ("blocks, tables and graph depend on the data only") so that $\pi_0$ and $M_n$ are deterministic functions of the data, independent of the random calibration $\mathcal C=(\xi,N,L)$ and $\mathcal G=(\xi,L)$. If $\hat A$ uses random calibration streams, then $\pi_0^{\hat A}$ and $M_n^{\hat A}$ become random calibration objects: §3.12 (Lemma 12, boundedness in Parts 1–4, and Part 5 random calibration) must be reworked in §10.1, and A-tan would require rebuilding tables and recalibrating after pilot/diag runs.
- **Concrete fix:** Define $\hat A$ strictly as the best model scored by **deterministic, data-only** pre-calibration routines (PathSearch and/or initial block tables, before any calibration stream is read). Then $\hat A$, $\pi_0^{\hat A}$, and $M_n^{\hat A}$ genuinely depend on the data only (L-14), pilot/diag calibration runs directly on the anchored start law, and A-tan/A-mix keep their **local** Theorem 4 grade in §10.1.
- **Suggested level:** `[important]`

---

## CN-6 `[important]` — "Engine untouched" is overstated for Routes S (SP-1) and C (Check H); distinguish sampler from engine

- **Location:** §0 (lines 22–23, 27), §3.4 (line 207), §4.4 (line 293), §7 (line 416), §10.1 (line 460), §12 (line 498).
- **Problem:** §0, §7, and §12 market S + C as "engine untouched", whereas §3.4 and §4.4 accurately say "None to the sampler." Adding `PathSearch` (SP-1) and Check (H) inside `cpp_final_run` modifies `v3_core.cpp`/`v3_run.R`, can alter reported `hpm` and all list fields (`pip_list`, `mpm_list`, `log_Z_list`), adds runtime inside the guarded call and its `NumericalFailure` try-catch (potentially triggering a `RuntimeGuard` checkpoint under L-27 on tight budgets, `v3_core.cpp:459,480,483`), requires new ledger conformance (CN-3), and still leaves the separate 1M engine requiring a port or external post-processing script. Only SP-0 + C(AG)/(EV) leaves the engine codebase literally untouched.
- **Why it matters:** Blurs the boundary between "SMC sampler untouched (primary outputs bit-identical)" and "zero engine code changes", which directly informs the owner's cost/risk decision.
- **Concrete fix:** Replace "engine untouched" in §0, §7, §10.1, and §12 with "SMC sampler untouched (primary outputs bit-identical); additive deterministic scoring-only routines in engine or post-processing", and state explicitly whether PathSearch and Check (H) sit inside the guarded final call (with L-27 checkpoints) or as unguarded post-processing.
- **Suggested level:** `[important]`

---

## CN-7 `[important]` — Gain-vs-cost honesty (§11–§12): H1 bypasses the SMC sampler in Theorem S, and A-ins has a severe finite-sample collapse bias

- **Location:** §6.1, §6.3 (lines 394–395), §11 (lines 484–492), §12 (lines 496–512).
- **Problem:** Two decision-critical weaknesses are underplayed:
  1. **Referee vulnerability of H1 = S + C:** Theorem S proves consistency of $\widehat{\mathrm{HPM}}$ and the list outputs using **only** deterministic forward least squares (`PathSearch`) plus exact prefix scoring—the SMC sampler contributes nothing to Theorem S (the exact same theorem holds with $N=0$ particles). Theorem C1 is a one-line tautology on $\{\widehat{\mathrm{HPM}}=S_0\}$ that gives no guarantee that the SMC sampler's primary MPM/PIPs ever agree with $\widehat{\mathrm{HPM}}$. Because the paper's locked headline estimator is primary MPM/PIPs from SMC-BVS, a referee may view H1 as proving consistency for a frequentist forward-selection wrapper rather than for the SMC sampler.
  2. **Finite-sample collapse bias of A-ins:** §6.3 notes that A-ins pulls reports toward $\hat A$ when the remaining-mass estimate is too small, but does not quantify the severity at the measured $\Pi(S_0\mid D_n)\approx0.06\text{--}0.6$ and $M_n\approx2.5\times10^9$. If $H(\hat A^c)/Z$ collapses (e.g. to $10^{-5}$) while $\pi(\hat A)=0.06$, then $H^\dagger$ places $>99.9\%$ of its resampling weight on $\hat A$: every particle collapses onto $\hat A$ and produces $\widehat{\mathrm{PIP}}_j\approx\mathbf 1\{j\in\hat A\}$, severely understating posterior uncertainty (and locking onto the wrong model if $\hat A\ne S_0$). A-tan avoids this post-hoc collapse because it still runs the full tempered SMC bridge from a non-degenerate product start law.
- **Why it matters:** Both issues are central to the owner's benefit-vs-cost choice between H1 (S + C), A-tan, and A-ins.
- **Concrete fix:** Add both risks explicitly to §11 and §12. Keeping H1 = S + C as the zero-rerun baseline remains sensible (especially once CN-4 removes the pending dynamic-range assumption), while if unconditional primary-output consistency is wanted, A-tan dominates A-ins on both Theorem 4 effort (local vs substantial) and finite-sample calibration.
- **Suggested level:** `[important]`

---

## CN-8 `[minor]` — Credibility route for A7⁺(a) and explicit stand-or-fall map for §13 literature items

- **Location:** §3.2 (line 186), §4.2 (line 270), §13 (lines 516–545).
- **Problem:** §3.2 cites both Literature (items 1, 2, 4) and "Fundamental: same type as the accepted L-07(a)" for A7⁺(a). In `LEDGER.md` (line 15), L-07(a) is still marked `not yet verified`, and A7⁺(a) widens the fixed window from $j_0$ to $k_1$ (which can be orders of magnitude larger: e.g. $k_{\rm fix}\approx1311$ on S1 vs $j_0=31$), so Fundamental is weak. In addition, the proposal does not clearly separate which claims stand or fall with each item in §13.
- **Why it matters:** Gives the judge a clean gate against `CITE_VERIFY.md`.
- **Concrete fix:** Base A7⁺(a) (and Theorem C2 when $u>j_0$) squarely on the **Literature** test, and record the exact stand-or-fall map:
  - **Theorem T, Theorem C1, Route A:** zero dependence on §13 (stand independently of `CITE_VERIFY.md`).
  - **Route S (SP-1) and Theorem C2 ($u>j_0$):** credibility of A7⁺(a) **stands** as soon as any one of items 1 (Zhang 2011, Thm 2.1), 2 (YWJ 2016, Assumption B), or 4 (Song–Liang 2023, A1(3)) verifies a fixed sparse/restricted eigenvalue floor on models of size at least $s+k_1$ (item 3, Narisetty–He 2014, is correctly marked non-matching); it **falls** under Literature only if all three fail.
  - **SP-2 alternatives:** SP-2(a) stands/falls with item 1; SP-2(b) with items 5–6; SP-2(c) with item 7 (and fails equicorrelated).
  - **Items 8, 9, 10:** background or non-recommended routes only; no headline claim rests on them.
- **Suggested level:** `[minor]`

---

## CN-9 `[minor]` — Theorem 4 update details and code traps for A-tan and A-ins in §6 and §10.1

- **Location:** §6.1 (lines 346–363), §10.1 (lines 461, 463).
- **Problem:**
  1. **A-tan:** §10.1 omits that `THM4.md` §3.1 (line 165) and §3.6 (line 247) change the initial evidence scale from $m(\emptyset)\bar Z_0$ to $\gamma(\hat A)\bar Z_0^{\hat A}$ (with $d^{\hat A}(S)=\log\{\gamma(S)/(\gamma(\hat A)\gamma_0^{\hat A}(S))\}$). In the codebase, `Start::comp` (`v3_start.h:54–65`) and `mode_dp` (`v3_start.h:217`) hardcode $\log r_b(\emptyset)=0$ by skipping empty blocks, which breaks on blocks intersecting $\hat A$ where $r_b^{\hat A}(\emptyset)=\gamma(\hat A\setminus C_b)/\gamma(\hat A)\ne1$. Also, the "2–6 times table time" estimate in §6.1 implicitly requires Schur-complement reuse of $H_{\hat A}$ across blocks disjoint from $\hat A$ (without it, dense Cholesky scales cubically in $|\hat A|+|U|$). Conversely, §10.1 lists §2.2 (M2), (C4) as changing for A-tan, whereas the backward sampler's draw lists and draw-count bound are unchanged (only $w(k)\equiv1$).
  2. **A-ins:** §10.1 column (b) omits §2.2 (M2)/(C3)/(C4) and §3.12 Lemma 12 for the modified $(N+1)$-category ancestor draw at $t=T$ (whose weights involve $\hat Z_{(T-1)}$ and $\gamma(\hat A)$), and does not note that Part 5(d)'s asymptotic covariance matrix $\Sigma$ changes at $t=T$.
- **Why it matters:** Keeps the Theorem 4 update checklist and implementation risk/cost estimates accurate if the owner opens Route A.
- **Concrete fix:** Update §6.1 and §10.1 with these exact section/code pointers (preserving the grades **local** for A-tan and **substantial** for A-ins).
- **Suggested level:** `[minor]`

---

## CN-10 `[minor]` — Minor cross-reference, notation, scalability, and protocol-gate slips across §1–§5

- **Location:** §1 (line 58), §2.1 (line 80), §3.4 (line 212), §4.4–§4.5 (lines 294–300), §5.2 (lines 319–325).
- **Problem:**
  1. §5.2 (line 320) cites `T(1)` instead of `T(3)` for "a tight lower tail of $W_r$" implying (V0): the link from $W_r$ to $b_r$ is T(3)'s $\mathbb E_0[W_rb_r]\le\delta_z$, not T(1). Also, if the owner were to adopt Route V with (V½)/(V0) as assumed premises rather than measurement, `THEORY_PROTOCOL.md` imposes a hard stop until all 550 fits complete and pass every gate (not just batch A).
  2. §2.1 (line 80) uses $b_r$ without defining it in §1 (only $b$ is defined at line 58), and §1 should state whether "occupy $z$" is checked at round ends or at intermediate steps (both satisfy T(3)).
  3. §3.4 (line 212) says "memory for the residualised columns at $p=10^6$ must be handled blockwise", whereas updating the $p$-vector of squared residualised norms via one matrix-vector product $X^\top q_k$ per Gram–Schmidt vector $q_k$ requires only $O(p)$ extra memory (~8 MB at $p=10^6$), avoiding blockwise residual-matrix storage altogether.
  4. §4.4–§4.5: Check (H3) requires $u\ge s_0$ for completeness and costs $2^u$ scores (cheap at $u=16$, prohibitive if $s\ge25$); in §4.5, post-processing stored fits must check (H2) as well as (H3) whenever local search or LS0 terminated at `move_limit`.
- **Why it matters:** Cleans up internal accuracy, algorithmic cost/risk notes, and protocol compliance before Phase 1 drafting.
- **Concrete fix:** Fix `T(1)` $\to$ `T(3)` in §5.2 and note the protocol hard stop if V is promoted to an assumption; define $b_r$ and occupancy timing in §1; note the $O(p)$-memory Gram–Schmidt implementation of `PathSearch` in §3.4; and note Check (H3)'s $2^u$ scaling and `move_limit` (H2) post-processing requirement in §4.4–§4.5.
- **Suggested level:** `[minor]`
