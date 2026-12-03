# PRIVATE — assumptions dossier for Section 3 (paper_smcbvs/sections/03_theory.tex)

Writing Task Lead 3, 2026-11-27. NOT for the public repo. Use only if a referee or co-author pushes on an
assumption. The paper itself never says an assumption was informed by our simulations; this file holds that backing.

Sources (read-only): Theory TH-SONG-ASSUMPTIONS final Stage 3, origin/dept/theory @ e21e35de (+ D5 ruling, HEAD 448d236a;
Round 1 used v1.3 @ 99b11e4f),
`Theory_work/Dept/song_assumptions/` — SIMULATION_DATA_ANALYSIS.md (E0–E9b), ASSUMPTIONS_AND_PROOF_PATHS.md §2
(Defence (b) rows), OWNER_DEFENSIBILITY_DOSSIER.md, council/SENIOR_FABLE.md, council/SENIOR_ASTRA.md; tables under
`tables/`. Numbers below are quoted from those files, not recomputed here.

2026-11-28 sync: Section 3 citation wording now matches Theory TH-SONG v1.4.1 @ eef1addd via CITE-AUDIT WRITING_SYNC W1–W9
(origin/dept/theory @ 40febfb6): citations only (SL rates, BRT09/NH14 vanishing floors, NH14 Cond 4.4 scope, Luo–Chen
$s_0\log p$, WainwrightIT2009, SL converse/model scope, RR18 vs Rossell 2022, Cramer1936). No assumption content changed.

Label map (after owner scope pruning, 2026-11-27): A1 A-GL · A2 A-SPARSE · A3 A-DIM · A4 A-SUBG · A5 A-NEC ·
A6 A-BS · A7 A-MARGIN-U (accounting-set Q_n form) · A8 A-MOM · A9 A-MIS(iii) primitive form · A10 A-SPARSE-C.
Sure screening (A-MARGIN-H) was removed from the paper by the owner scope ruling; its note below is kept for reference.

Round 1 revision (2026-11-28): statement map in the paper is now
- Thm 3.1 = TD (thm:dist), proved. Thm 3.2 = delivered thm:post-random, stated scale-free
  (b_lo <= |b_j| sd(x_j)/sigma* <= b_hi; fixed floor on sets <= 5(A+1)(s0+1) log n); equivalent to the delivered
  form (Sigma correlation, sigma* fixed) because the standardised posterior is invariant to column/response scaling.
- Conj 3.4 = TS-b (A7 margin). Thm 3.5 = delivered thm:omitted (MPM statement added via Markov from E[1-pi]).
- Conj 3.6(a) = TM-a0 (density + exact selection under E(x_j^2 eps_C^2) < inf); the superset statement
  (TM-a0-inc, SL Cor 2 literal counterpart) was dropped in Round 1 and RESTORED at the Stage 3 sync: HQ D5 ruling
  (Theory 448d236a) keeps it because it IS SL Cor 2 (p. 957, pi(s~ in xi | D_n^s) ->_P 1), not a screening extension.
  Final form (Manager, 448d236a): Conj 3.6(a) states inclusion IN PROBABILITY, exactly SL's form; a.s. appears only as
  an expected strengthening in the commentary. Cap note: K = |C| once n >= 2|C| (SL remark (c), p. 958: Cor 2 is lost
  under a binding cap). Density and exact selection stay a.s. (TM-a0).
- Conj 3.6(b) = TM-a + TM-b. (Round 1 had A2 inside A9; Stage 3 replaces this by the separate A10.)
- Notation in paper: R_n(S) (was Delta_n), leakage lambda_n(J,u) (was rho_n(D,m)), h(lambda) (was omega),
  deleted set J, null set U with u = |U|, ubar (was mbar), candidate set \mathcal C, P_x (was nu).
- Sparse-set window: 'at most c log n predictors, every fixed c' (Theory THEOREM_DEFINITIONS sec. 4 windows),
  replacing the k_n sequence. |C| >= 2 dropped from A8 in Round 1; RESTORED at Stage 3 (coded posterior undefined with < 2 retained predictors).

Stage 3 sync (2026-11-28, final to 448d236a, which supersedes e21e35de):
- Setting: p = raw dimension (\praw); equals retained p w.p. -> 1 (singleton isometry from A4+A5). Coded draw
  (S, theta_S, v) -> beta, sigma^2 = s_y^2 v. A6 constant back to \bar b (avoids clash with base set B).
- A7 = A-MARGIN-U final: deterministic Q_n ⊇ S0, log|Q_n| = o(log n); base B ⊆ Q_n, B ⊉ S0, |B\S0| <= ubar_d,
  d = |S0\B|, ubar_d = ceil((2A+1)d)+1; (i) R_n(B) >= 2(1+eta) sigma*^2 pen_n(d); (ii) outside nulls U (u >= 1,
  |B\S0|+u <= ubar_d, |B ∪ U| <= K): sqrt(R_n(B∪U)/sigma*^2) >= sqrt(2(1+eta)pen_n(d)) + h(lambda_n(B,U)) sqrt(2 log C(p-s0,u)).
  Leakage lambda_n(B,U) = 1 - R_n(B∪U)/R_n(B) in [0,1], depends on (Sigma, beta*); h = min{1, sqrt(2(1-sqrt(1-lambda)))}
  (exact chord, capped; no generic omega). s0 >= 1 assumed. Paper uses |B∪U| <= K for Theory's sieve s-d+k <= min(K,J)
  (J not defined in the paper). Remark beta-min: floor on |T| <= s0 + ubar_{s0}, (1+eta)(1+sqrt(ubar_{s0}))/phi,
  orthogonal case 2(1+eta) (was (1+eta)^2).
- Misspecification: uniqueness by Var(x_C) nonsingular (in A8 and A9); f0 = expected-Gaussian-NLL minimiser under the
  true x_C law, KL projection only when finite. A9 = A-MIS(iii) primitive form + Cramér equivalence; joint Gaussian
  gives only the linear-Gaussian part. New A10 = A-SPARSE-C |S0^C| <= s_C fixed (automatic for SL's fixed subset;
  Markov separation example; pervasive factors "can fail ... typically dense", common factors alone do not force it).
  Conj 3.6(b) uses s_C (was 2s); TM-b margin in sigma_C^2 units with S0^C in place of S0.
- Scrubbed: TeX header comments; the cross-reference to the simulation section in the intro.

Round 2 final fixes (2026-11-28): A4 direction vector v -> w; Thm 3.5 signal bound vbar -> kappabar; Thm 3.5 uses
|S0^C| (fixed, nonempty) and lists Var(x_C) nonsingular; s_C now only the A10 bound. Proof pointer (companion proof
supplement, not in this draft). A7/Conj 3.4 rationale and Conj 3.6 proxy selection phrased as heuristic/conjectured.
Separator example now needs joint Gaussianity (counterexample x_C = (X, X^2), signal X^2 + noise: CI holds, gamma
loads X^2); Cramér equivalence limited to the left-out-signal clause under A1. A8 described as EXTENDING SL Thm 4
(Condition 4 kept, Gaussian full model dropped). Constant check vs 448d236a: 5(A+1)(s0+1) log n = thm:post-random
(THEOREM_DEFINITIONS l.193), 3(A+1)(s_C+1) log n = thm:omitted (l.232; 'smaller-set' form, SOL62_AB/case2: neither
master dominates on floors alone) -- intended, unchanged.

## 2026-11-28 sync to LOCKED v1.0.1 (Theory `f47c99eb:Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md`) — SUPERSEDES the maps above

Section 3 was rewritten to the locked statements (Writing Sec-3 Lead, uncommitted at time of writing). The paper's
03_theory.tex has zero mentions of S1/S2, simulations or empirical origins; every defence in the paper is theory-only
and cites only CITE-AUDIT-supported claims (corrected forms of PARTIAL rows).

Label map (paper): A1 a:th-gl · A2 a:th-sparse · A3 a:th-dim · A4 a:th-subg · A5 a:th-nec · A6 a:th-bs ·
**A7′ a:th-id** (identifiability and signal: (a) anchored small-set floor on S0 ∪ J, |J| ≤ j0 = ceil((2A+1)s0)+1;
(b) beta-min φ b_min ≥ C_β sqrt(log(p sqrt n)/n)) · A8 a:th-mom ((a) + (b) score moment) · **A9′ a:th-mis**
(Gaussian residual given the candidates; structural form + Cramér as the "why fair") · A10 a:th-sparse-c.
Statement map (paper numbering): Thm 3.1 = Thm D (thm:th-dist) · Thm 3.2 = Thm S (a)/(b) (thm:th-select) · Remark 3.3
= thresholds / meaning of O_P (Thm S note 5 + Thm D note 2) · Cor 3.4 = Cor S1 (cor:th-fixed) · Thm 3.5 = Thm M
(thm:th-mis) · Cor 3.6 = Cor M1 (cor:th-many). Dropped from the paper: old Thm 3.2 (fixed floor on 5(A+1)(s0+1) log n
sets), Thm 3.5 thm:th-omitted, A7 margin (accounting set Q_n, leakage, h, ubar_d, pen_n), Remark rem:th-margin,
Conj 3.4 and Conj 3.6. The margin form and its conjecture go to the supplement (Theory's call).
Status wording in the paper: "Proofs will be given in a companion proof supplement; they are not included in this
draft." Proof status (Theory Wave 2): PROMISING routes in progress for Thm D, Thm S/Cor S1, Thm M/Cor M1.
Note: dept/theory f47c99eb = LOCKED v1.0.1 (post-lock erratum: A7′(b) n_β sentence; Thm S(b) "from its index n_β on";
Cor S1 supplement remark on effect conditions; Cor M1(i) plain English "A10 and the candidate A3–A6"). Per the
Writing Manager's HQ update, the paper is synced to v1.0.1 (origin/dept/theory f47c99eb): E2 (n_β declared in A7′(b)),
E3 (Thm S(b) "from its index n_β on"), E1 (Cor M1(i) reading) applied; E5(2)/E6 concern the supplement only.

Backing for the NEW conditions, if a referee or co-author pushes (never in the paper):
- A7′(a): S1 AR(1) population floor (1−ρ)/(1+ρ) ≥ 0.176 on every set (D1 E5), so A7′(a) holds there with
  φ² ≥ 0.176 on any window; S2 block designs have a small φ inside a block (block-member conditional variance 0.34–0.51
  of marginal at ρ = 0.7, Section 2 text), which is exactly where Section 2 reports block-support failures.
- A7′(b): C_sel(5, 2) ≈ 111.4 (uniform in p) / 49.8 (p = n²) is a conservative proof constant. Do NOT claim S1/S2 are
  in the A7′(b) regime with C_β > C_sel; at fixed SNR the standardised effects are fixed (Cor S1 regime), and finite-n
  recovery happens well below the proof constant.
- A9′: as before (joint Gaussian ⇒ holds exactly; D1 E7 in-sample illustration does not test it).
- A8(b): no simulation backing needed (implied by fourth moments).
- Item 4 below (statuses) is superseded by the statement map above.

---

## A1 Gaussian linear model
- S1/S2 are generated exactly from this law (Gaussian rows, Gaussian homoscedastic noise).
- Paper defence (theory-only): SL model (1); exact conjugate marginals. No empirical claim needed.

## A2 Sparsity
- s0 ∈ {5, 10} in S1/S2. Paper defence: SL (4), NH14. No empirical claim needed.

## A3 Dimension p ≤ n^A
- A = log p / log n: 0.90–1.37 on S1, 1.50–1.77 on S2; tabulated typical user regimes A ≤ 1.74; p ≤ n² in every
  setting (D1 E6). Finite-n ratios, not a test of an asymptotic condition.

## A4 Sub-Gaussian sparse directions
- S1/S2 rows are Gaussian (L = 1, every window). Nothing else to show.

## A5 No near-exact collinearity (n·λ_min ≥ c_ψ on sparse sets)  — empirically informed
- Why the floor is *vanishing* (paper reason, theory-only): the unit ridge in the slab sets the scale 1/n; the
  Occam factor survives as long as n·λ_min(Corr) is not small; SL recommend a ridge c_n ∝ 1/n (p. 953) and their
  Condition 3 Gaussian form is itself a vanishing floor.
- Backing: AR(1) population floor (1−ρ)/(1+ρ) = 0.176–1 across S1/S2, i.e. n × floor = 8.8–250 (D1 E5), so the
  designs sit far above any c_ψ/n scale. Fixed floors (old EFS) were dropped because they are stronger than needed,
  not because data violated them.
- If pushed on "why not a fixed floor": both advisors and the council agreed the fixed floor is only used for
  convenience; necessity of A5 is unproved (heuristic: a nearly collinear null pays almost no Occam price).

## A6 Bounded effects  — empirically checked
- max_j |β_j| sd(x_j)/σ ≈ 1.175, and signal-to-noise ν ≤ 6 in every S1/S2 setting (D1 E4).
- Paper reason: SL (3) implies it with a fixed noise level; YWJ need a g-dependent norm bound (theirs may grow with n).

## (removed) Identifiable true predictor (diverging residual-signal ratio)
- Scale diagnostic only (D1 E2, restricted search): residual-variance / radius² ≥ 1 in 9 of 136 settings; companion
  fixed-variance Hellinger ratio never reaches 1 (max 0.21). S1 at fixed SNR is NOT in the asymptotic regime of A7
  (its ratio is constant in n). Recovery happens below A7's scale — A7 is the screening counterpart, not a
  boundary-signal result. Do not claim S1 satisfies A7.

## A7 Selection margin  — empirically informed (constant 2 / κ framing; leakage)
- Paper reason for the constant 2 (theory-only): log posterior odds of S0 vs S0∖J ≈ R̂/(2σ²) − pen_n(d). The converse
  is NOT in the paper (pruned). Paper now says only the log p part is forced by lower bounds (Wainwright 2009;
  FRG 2009); the ½ log n part is the cost of the unit-information prior.
- h(λ) intuition used in the paper: (1−λ)^{1/2} is the cosine between residual directions with/without the nulls;
  chord ≤ (2λ)^{1/2}; cap 1 = structure-free bound. Caveat (Fable signoff W3): for λ > 3/4 the chord can exceed 1;
  the cap at 1 comes from the separate unit-vector bound, not from the chord.
- Deletion part (m = 0), S1 brackets κ = 1: exact all-deletion κ_n (all 1,023 nonempty D) is 0.626–0.693 at SNR 1
  (0/100 exact recovery in every cell) and 2.505–2.771 at SNR 2 (92–96/100). Restricted data proxy κ_pop 0.64–0.70 /
  2.54–2.80 (D1 E1; Sol R2 exact values, reproduced by the Theory Lead and by Senior Fable). Multi-deletions bind on
  S1 in all 16 settings. This brackets a finite-sample transition; it does not test the full inequality.
- Data check: P1's min t² > 2·price has sensitivity 1.000 on S1 and 0.985 on S2; when it fails recovery is 0/800
  (S1) and 9/10,666 (S2). Consistent with the converse; not an exact necessity statement.
- Leakage (Senior Fable, population, S1 AR(1)): leakage of the null at distance k from S0, maximised over all 1,023 D:
  0.265, 0.087, 0.030, 0.011, 0.004, 0.0014 for k = 1…6 — decays geometrically, so a small "proxy set" absorbs it.
  Stage 3: the paper now uses the accounting-set form (Q_n), which resolves the Round 1 CAUTION about a single
  inequality over all null sets. Theory (ASSUMPTIONS_AND_PROOF_PATHS l.182): with Q_n = S0 plus the L_n nearest nulls,
  rho^{2 L_n} log p -> 0, the S1 sequence is in special case (ii). The fallback h ≡ 1 alone FAILS on S1 at SNR 2
  (min surplus −0.692 at d = 1, m = 1; −2.008 at m = 2) and holds at SNR 3 (min 1.412); m up to ubar_d not evaluated.
- Old design-conditional width diagnostic (E9/E9b): mean widths 0.10–0.47 (m = 1), 0.22–0.59 (m = 2) vs combinatorial
  3.52–4.84; zero-slack surplus ≥ 2.39 at SNR 2. CAUTION (Senior Astra C-2): E9/E9b used sample-standardised X with
  raw coefficients — for d ≥ 2 this can change the residual direction; multi-deletion widths must be rechecked before
  quoting. m ≥ 3 and m = 2 at p = 5,000 never evaluated. Do not quote E9 as verification of the paper's A7.
- S2 is not an asymptotic regime (s0 log p / n ≈ 0.69); claim nothing about S2 and A7.

## A9 Omitted predictors (Gaussian-linear omitted signal) and A10 sparse pseudo-true model
- Holds exactly for jointly Gaussian (x_C, x_O) (supplement ex:omitted). In-sample illustration only:
  E[σ²|y, MPM]/σ_C² median 0.99 on S1, 0.84–0.98 on S2 (D1 E7) — C = MPM chosen on the same data, so this does not
  test A9. A10 under AR(1) (Markov): an omitted predictor projects on its nearest retained candidates on each side
  (at most two). Local covariance dependence alone need not give a sparse regression.

## A8 Fixed candidate dimension
- No simulation backing needed; SL Condition 4 precedent. |C| >= 2 restored (Stage 3). Pooling S1/S2 settings does not form a fixed-law sequence.

---

## Things a referee may push on, with honest answers
1. "Is A7 verified on your designs?" — Deletion part bracketed (κ_n above). Mixed part: open under the paper's
   single-inequality form; holds under the leakage-set form (Senior Fable computation). Never claim more.
2. "p ≤ n^A is narrower than SL." — Yes; SL allow p < exp(Cn^α) (Shin et al. 2018: log p = O(n^α)). Our TD′
   (log p = o(√n)) is a conjecture; the best route fails at the testing step (Astra R2). The paper no longer mentions
   it (Round 1: deferred extensions removed); answer here if asked.
3. "A9 assumes Gaussianity in high dimension." — Yes, deliberately: heteroscedastic misspecification can break
   selection (Grünwald & van Ommen 2017 mechanism; Theory heuristic (ϱ̄−1) log p < ½ log n). The fully general
   misspecification result is Theorem 3(a) in fixed dimension, as in SL Thm 4.
4. Statuses (paper numbering after Round 1): Thm 3.1, Thm 3.2 (fixed effects) and Thm 3.5 (Gaussian omitted
   predictors) are proved and independently checked (delivered thm:dist, thm:post-random, thm:omitted). Conj 3.4 and
   Conj 3.6 are open (TM-a0-inc restored in 3.6(a); TS-b superset sum and mixed-rival odds; TM-a0 LLN/LIL; TM-a density; TM-b inherits TS-b).
   Thm 3.2 sub-Gaussian form: passed independent review, registry entry pending per or6; Gaussian case is row 1.2.
   No proofs are in the paper yet; a proof supplement is needed before submission.

### 2026-11-28 final nit pass (still LOCK v1.0.1, origin/dept/theory f47c99eb)
Prose only, no statement changed: A1 "weakens" (Thm M does not use A1; Cor M1 keeps A9′ for candidates); Thm D reading
"Heuristically … the rate absorbs"; Wainwright IT 2009 "for Gaussian designs" (C237); Thm D n_0(M) also ensures n≥3 and
√n/log n ≥ M (lock note 2); Prop LB "(shown in the proof supplement)"; A8 1/(2n) example states unit noise variance and
E x_1^2 = 1; A9′ fairness adds "the misspecification it allows is real" clause. K_ε kept (locked symbol).

### 2026-11-28 SEC3_SYNC_R1 (feedback round 1; lock still f47c99eb, dept/theory head 50a2ac5b)
Log: Docs/Writing/reviews/SEC3_SYNC_R1.md (54 items: 45 adopted, 5 partial, 4 declined). Statement-level: A7′(a) now carries
the lock's parentheticals in the statement; Thm D n_0(M) sentence moved from Remark (Thresholds) to after Thm D. Backing
changes: A1 chi^2 now for raw RSS given design (rank from design assumptions); A5 "after linear regression"; A5 duplicate
column has no Occam cost (direct, zero eigenvalue -> factor 1); A4 not weaker than SL Cond 1 (rare binary excluded);
A8 counterexample with N(0,1) errors under both; A9′ alpha_C = alpha* + alpha_O, gamma_j / tau^2 tests, binary
omitted predictor fails A9′; cap comparison only for p >= n/2 (C129/C302); RR18 now C434 form (W8 "slower rates"
dropped; W8 vs C434 inconsistent); EBIC gamma=1; SL Thm 3 comparison: (a) weaker in form (rate in prob, anchored floor).
