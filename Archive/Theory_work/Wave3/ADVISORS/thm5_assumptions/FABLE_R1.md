# Theorem 5: assumptions, friction and evidence plan — HQ adviser Fable, round 1 (2026-12-05)

Independent report. Read-only; nothing run on NOTS or Owls; no repo edit.
Sources read: `origin/dept/theory-thm5` @ 8388ce8a (STATEMENT.tex, PHASE1, PROOF_PLAN, REVISION_R2–R4, astra/*, fable/ENGINE_MAP, EVIDENCE, PHASE1_EVIDENCE, ENG_REQUEST, citecheck/RESULTS); `origin/dept/theory-smcthm` @ 7eda85a2 (DRAFT, PLAIN, THM4, RULINGS, START_MASS); `main` (LOCKED_STATEMENTS, HQ_DECISIONS to 12-04); `origin/writing/main` advisor brief (setting, results, backing, simulation).
Not available in this clone: the raw static scan (`_local/engineering/thm5_diag/`). Scan facts below are taken from PHASE1_EVIDENCE rev 4.

Labels. **[me]** = I read the source this session. **[proj]** = verified by the project's own independent checks; I read the check record, not the paper. **[unverified]** = nobody here has read it.
"My derivation" marks a short argument of mine that no one has checked.

---

## 0. Answer in brief

1. **Use A or B: neither for the headline.** The asymptotic statement (part (c)) uses no region $W$ at all. For the finite-data certificate, B is refuted, and A with $W=G_R$ is also blocked on at least four large fits by the draft's own necessary sign condition (§1.2). Replace both by the *right-sign set* (§1.3), which contains every $W$ that can certify.
2. **The theorems are logically consistent.** The friction is in presentation and evidence, not in mathematics. I found 12 discrepancies (§2); two matter: (H-visit) has never been measured, and part (b) is unusable on our fits.
3. **Fix.** State Theorem 5 as: posterior concentration on a model $z_n$ (a *conclusion* of Theorem 2(b), Corollary 1, Theorem 3(iii) or Corollary 2(ii)(b)) plus one sampler condition. Present that condition in its total-variation form, to which (H-visit) is equivalent (§2.2). Add a proposition showing it follows from the old start-law condition and from Theorem 4's many-particle regime. Move the implementation clauses out of the hypotheses. Drop part (b).
4. **Weakest assumption: (H-visit).** Today it has no direct measurement. It can be made strong at almost no compute if an output-neutral visit logger goes into the 1M engine **before** the 117-fit campaign starts (~12-13). This is the one time-critical decision.

---

## 1. Question 1 — use A, use B, or something else

### 1.1 What each part actually needs

| part | uses a region $W$? | uses (H-visit)? | role |
|---|---|---|---|
| (a) band certificate | yes | no | deterministic inequality, no assumption |
| (b) occupancy at one time | yes ($W\supseteq G_r$) | no (uses $b$, $\ell$) | finite-data probability bound |
| (c) asymptotics | **no** | yes | the headline |

"A or B" is a question about (a) and (b) only. The headline (c) needs neither.

### 1.2 Status of A and B on the stored fits

- **Use B: refuted on 28 of 28 fits** (PHASE1_EVIDENCE rev 4): on every truth lattice some truth's mark is below $1/2$ on a partial model.
- **Use A with $W=G_R$, $R\ge1$: blocked on 901, 903, the $p=10^5$ fit, the $p=5{,}000$ fit and S1_07 rep 1.**
  - Lemma A6 of the proof plan: if some null has a mark $\ge1/2$ somewhere on $W$, neither form of (a) can certify with that $W$.
  - PHASE1_EVIDENCE's use-A table lists null marks above $1/2$ next to a partner null: 903: 3 states, 901: 5, $p=10^5$: 1, $p=5{,}000$: 4.
  - The mark $o_k$ is the same at $z\cup\{l\}$ and $z\cup\{k,l\}$, and $z\cup\{l\}\in G_1$. So $c_k>1/2$ for every $W\supseteq G_1$.
  - The draft says "use A is not refuted". That is true only if $W$ is pruned of these states. **HQ should have the Lead confirm this against the raw scan**; I read the table, not the files.
- **Use A with $R=0$** fails by mass ($\pi(z)<1/2$) in 12 of 17 successes.
- **S2_070 rep 1** (a success): a truth mark of $0.26$ at the truth plus a top null. No region around the truth certifies it.
- **Part (b)** needs $W\supseteq G_r$. With $r\ge1$ it inherits the block above. With $r=0$, $b$ is the share of endpoints not exactly at $z$, about $1-\pi(z)\approx0.7$, above every margin. So (b) certifies none of the 1M successes.

### 1.3 A better choice of $W$: the right-sign set

For a margin $\eta\in(0,1/2)$ and each predictor $j$, put
$$W^{(j)}_\eta=\bigl\{S\in\Omega:\ o_j(S)\ge\tfrac12+\eta \text{ if } j\in z,\quad o_j(S)\le\tfrac12-\eta \text{ if } j\notin z\bigr\}.$$
Let $\tau_j=\pi(\Omega\setminus W^{(j)}_\eta)$ and $\beta_j$ = share of $j$'s records taken outside $W^{(j)}_\eta$.

- **Statement.** If $\max(\beta_j,\tau_j)<2\eta/(1+2\eta)$ for every $j$, then $\widehat{\mathrm{MPM}}=\mathrm{MPM}=z$. (This is the draft's margin-free form with $a_j=\tfrac12+\eta$ for truths and $c_j=\tfrac12-\eta$ for nulls; my derivation, two lines.)
- **Why it is better.**
  - The band condition holds by construction. Nothing is left to "choose".
  - It is maximal: any $W$ that certifies with margin $\eta$, of type A or B, is contained in $W^{(j)}_\eta$ for every $j$. So $\tau_j$ and $\beta_j$ are the smallest possible.
  - It prunes two-null states and masked partial models automatically.
  - The run part ($\beta_j$) alone already gives $\widehat{\mathrm{MPM}}=z$; the posterior part ($\tau_j$) is needed only to add "$=\mathrm{MPM}$".
- **Cost.** $\tau_j$ is as hard to certify as before (all $10^6$ nulls). So this stays an explanatory proposition with plug-in numbers, not a certified result. That is acceptable: (a) is an inequality without assumptions, so the owner's rule does not bite on it.

### 1.4 Recommendation

1. Headline = part (c), restated as in §2.6. No $W$.
2. Keep (a) as a short proposition in the right-sign form of §1.3. If HQ wants only "A or B": **A, with $W$ pruned**, never B.
3. Drop (b), or move it to the supplement. It is the only part that needs the product law (IC-3) and the joint-law clause (IC-4), it needs $\ell$ (vacuous at $p=10^6$, proof plan §11 item 9), and it certifies none of our fits.
4. Other routes considered:
   - *Many particles* (Theorem 4 plus Theorem 2(b), no sampler assumption): proved, but needs $N\gg T M_n^2$; our $M_n\gtrsim10^9$ against $N=2{,}500$. Keep as a remark (§2.3).
   - *Prove (H-visit) from design conditions*: a research project (§4.4). Not now.

---

## 2. Question 2 — consistency and friction

### 2.1 Verdict

No two of Theorems 1–5 contradict each other, and no stored fit contradicts an asymptotic hypothesis. All 11 failures are posterior failures (the reported model scores above $z$), so they lie outside Theorem 2(b)'s conclusion.

### 2.2 What (H-visit) is: my derivation

Given the data, the settings and the endpoints, let $\bar\mu_n$ be the average over particles of the law of the particle at the end of burn-in, $\rho_n=(1-\pi(z))/\pi(z)$, and $\bar d_n$ the mean non-visit probability. Then
$$\|\bar\mu_n-\pi\|_{\rm TV}-\rho_n\ \le\ \bar d_n\ \le\ \|\bar\mu_n-\pi\|_{\rm TV}+\bigl(1-\pi(z)\bigr).$$
- Right: a particle that never visits $z$ is not at $z$ at the end of burn-in, so $\bar d_n\le1-\bar\mu_n(z)$.
- Left: lemma C1 of the proof plan (after a visit the law is at most $\pi/\pi(z)$) gives $\|\mathrm{law}_i-\pi\|_{\rm TV}\le d_i+\rho_n$; average over particles.

**Consequence.** When $\pi(z)\to1$ in probability, (H-visit) holds **if and only if** the average law of the final particles converges to the posterior in total variation. So (H-visit) is not an exotic condition. It is "the sampler samples the posterior, on average over particles", stated in a measurable form. It asks nothing of $N$ and nothing of each single particle.

### 2.3 Two sufficient conditions: my derivation, from the old proof's identity

The old Theorem 5 proof uses $\mathbb E[(\hat Z_r/Z)\cdot\text{share away from }z\text{ at a measured-round start}]=1-\pi(z)$. The first measured round starts at the end of burn-in, and the share is at most one, so
$$\mathbb E\,b_n\ \le\ \bigl(1-\pi(z)\bigr)+\mathbb E\bigl(1-\hat Z_r/Z\bigr)^+ .$$
- **Old start-law condition.** $\mathbb E(1-\hat Z_r/Z)^+\le a_n$ (old proof, step 1). So $\pi_0(z)\to1$ implies (H-visit). The new theorem strictly contains the old one, and the independent Gaussian design is a **proved instance** of (H-visit).
- **Theorem 4's regime.** $\mathbb E(1-\hat Z_r/Z)^+\le\tfrac12\sqrt{T(M_n-1)/N}$ (Theorem 4, part 2). So $T_n(M_n-1)=o_P(N_n)$ implies (H-visit).

Both need the identity for the indicator "not at $z$" at a round boundary. THM4.md proves it for the recorded marks; the same proof should cover it. **To be checked by the department.**

### 2.4 Discrepancy list

| # | discrepancy | kind | fix | cost |
|---|---|---|---|---|
| D1 | **(H-visit) has no measurement.** No stored fit records a visit. It is not implied by A1–A7′ uniformly (O1, O2); for the shipped method it is open. | evidence | measurement plan (§4); restate by §2.2; add §2.3 | none to the theorem |
| D2 | **Theorem 4's $M_n$ against Theorem 5.** $M_n\gtrsim2.5\times10^9$ (shuffled SNR 3) makes Theorem 4 parts 2–4 vacuous at $N=2{,}500$; Theorem 5 then rests on an unproved condition. A reader sees two unrelated theorems. | presentation | one remark: Theorem 4 is the worst case over all invariant moves (its variance bound is sharp there, e.g. identity moves); its regime $T(M_n-1)=o(N)$ **implies** (H-visit) (§2.3); Theorem 5 covers the regime where the moves work | none |
| D3 | **Start law against Theorem 2's designs.** The old condition fails in the equicorrelated design, and $M_n\ge e^{cn}/(2(p-1))$ there. The new statement has no start-law hypothesis, but $b_n$ still depends on the start law, the partition and the column order. | scope | say so; measure $b_n$ in both column orders (901 pair) and in the equicorrelated design (§4.2, P4) | small compute |
| D4 | **Band conditions against the scan.** B refuted on 28/28; A with $W=G_R$, $R\ge1$, blocked on $\ge4$ large fits (§1.2); the draft says A is "not refuted". | statement of evidence | right-sign set (§1.3); correct the sentence | none |
| D5 | **Part (b) is unusable** on the 1M successes (§1.2), and its static $\ell$ is vacuous at $p=10^6$. | niche result | drop or supplement | lose the finite-data probability bound |
| D6 | **$\pi(z)\approx0.06$–$0.6$ against the bound in (c).** The bound is $1$ unless $\pi(z)>21/22$. | none (asymptotic) | no change to the theorem. Consequence for evidence: (H-visit) must be supported by the measured visit share, not by the bound. At finite $n$ even an exact posterior sampler has $b>0$ (floor from $\pi(z)<1$); report $b$ against a stationary reference (§4.1, M5) | none |
| D7 | **IC-4: the 1M kernel is tested against the reference only at $p\le300$**; the freeze check at $10^5$ is recorded as not run. | evidence | one conformance run at $p=2\times10^4$ or $10^5$, small $N$, one island: particle-major against label-major, compare hashes | Engineering to quote; small |
| D8 | **IC-5 for the 1M engine rests on code reading**; the locked lemma covers v3 only. | evidence | write the comparison (merge refuses subsets, restart invariance) as a lemma for v4, or state the theorem for the potential run only and report completion separately | a short note |
| D9 | **Theorems 4 and 5 treat the engine differently.** Theorem 4 lists "idealisations" and matches the code for v3.1.1 only; Theorem 5 makes five implementation clauses hypotheses and covers both engines. | presentation | one policy: both theorems are about the ideal algorithm (exact arithmetic, ideal uniforms, reference kernel, uninterrupted run); one shared conformance appendix for both engines | none |
| D10 | **Hidden extra assumption.** $b_n:=1$ on calibration failure makes (H-visit) also assert that calibration fails with probability $\to0$ (proof plan §11 item 5). | implicit | define $b_n$ only when final islands run; claims are already joint with {completed} | none |
| D11 | **Notation clash.** $M_n$ is the start-law ratio in Theorem 4 and the number of final particles in Theorem 5(c); islands are $R$ in one and $R'$ in the other; "uninterrupted run" against "potential run". | presentation | one notation table for both | none |
| D12 | **A7′(b)'s constant against the simulations.** $C_{\rm sel}\approx111$ ($s=5$, $A=2$); in the same units our fits have about $1.6$–$2.7$ at SNR 2–3 (my arithmetic from $\beta^*$, $\varphi^2=0.25$, $p$ from $500$ to $10^6$). Recovery switches on between SNR 1 and 2. | none (constant labelled not sharp) | no change; the evidence supports the order $\sqrt{\log p/n}$, not the constant | none |

Also checked, no discrepancy: A3 ($A=2.22$ at $n=500$, $p=10^6$; $2.61$ at $n=200$); A7′(a) window ($j_0=56$ at $n=500$, $64$ at $n=200$; population floor $0.25$ for AR(1), $\rho=0.6$); $B\le16$, $H=4$, $L=9$ at $n=500$ and $8$ at $n=200$ are properties of the code, not assumptions; the frozen-settings clause matches both engines' random-number layout.

### 2.5 Smaller points

- IC-1. In v4 the Gibbs addition uses class-A arithmetic and the deletion the reference route, so the implemented step is not exactly reversible in floating point (ENGINE_MAP §8.1). The tested gap is $\le10^{-8}$ in the odds, on one fixture. A coupling bound is available: the floating-point run equals the exact run unless some uniform falls between the two computed probabilities, so the probability of any difference is at most the sum of $|\hat o-o|$ over all draws. From the one tested figure this is of order $10^{-2}$ per 1M fit (my rough estimate). Logging that sum on one fit would turn IC-1 from an idealisation into a measured number.
- The uniform version over a class of settings rules, and O3 (which concerns $W=\Omega$ only), are niche. Supplement or cut.
- The 903 trap (a flip-and-swap local maximum with 5 truths missing, 15 log units below $z$) contradicts nothing in Theorem 5. It is what Yang, Wainwright and Jordan call the intermediate signal regime (§4.4).

### 2.6 Proposed restatement

**Setting.** The ideal algorithm, as in Theorem 4 §1.5: exact arithmetic, ideal uniforms, the reference round, the uninterrupted run; settings fixed before the final islands' random numbers. Engine conformance is a separate appendix.

**Theorem 5.** Let $z_n$ be models with $\Pi(z_n\mid D_n)\to1$ in probability. Assume
$$\textbf{(H)}\qquad b_n\to0\ \text{in probability},$$
equivalently $\|\bar\mu_n-\Pi(\cdot\mid D_n)\|_{\rm TV}\to0$ in probability. Then $\max_j|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in z_n\}|\to0$ in probability and $P(\text{completed},\ \widehat{\mathrm{MPM}}\ne z_n\text{ or }\widehat{\mathrm{HPM}}\ne z_n)\to0$, with the finite-data display of the draft.

- Theorem 2(b), Corollary 1, Theorem 3(iii) and Corollary 2(ii)(b) each supply such a $z_n$. The proof of (c) uses Theorem 2(b) only through $\pi(z)\to1$ (lemmas C6, C9, C12). So A1–A7′ leave Theorem 5's own hypothesis list, and the misspecified version the owner added on 12-03 comes free.
- **Proposition 5.1.** (i) the two-sided inequality of §2.2; (ii) $\pi_0(z_n)\to1$ implies (H), with the independent Gaussian design as proved instance; (iii) $T_n(M_n-1)=o_P(N_n)$ implies (H); (iv) A1–A7′ do not imply a guarantee uniform over endpoints and proposals (O1, O2); for the shipped method the question is open.
- **Proposition 5.2.** The right-sign certificate of §1.3.
- **Evidence section.** Measured $b_n$ (§4).

**What it costs.** The finite-data probability bound (b) and the use-B narrative. Nothing in the headline. **What it buys.** Theorem 5's own assumptions shrink to one; that one is the standard notion of sampler accuracy; three hypotheses with only code-reading support (IC-3, IC-4 joint law, the calibration clause) disappear from the statement.

---

## 3. Question 3 — inventory of assumptions

Columns: (i) plain words; (ii) standard in the literature?; (iii) evidence we have; (iv) evidence we could get, and cost; (v) rating under the owner's rule.

### 3.1 Inherited from Theorem 2(b)

In the restatement these are hypotheses of Theorem 2(b), not of Theorem 5.
Literature column: the advisor brief's backing paragraphs, which state they use the cite-audited wording **[proj]**; items marked **[me]** I read in Yang, Wainwright and Jordan (2016), arXiv:1505.07925v1 (the only arXiv version; journal numbering not checked).

| | (i) plain words | (ii) standard? | (iii) evidence we have | (iv) evidence we could get | (v) |
|---|---|---|---|---|---|
| A1 | linear model, independent normal noise, random design | yes: the model of Song and Liang (2015) [proj]; Yang et al. (5a) [me] | true by construction in S1, S2, 1M | none needed | strong |
| A2 | at most $s$ true predictors | yes: Song–Liang condition (4); Narisetty and He (2014) [proj] | $s_0=5,10$ by construction | none | strong |
| A3 | $p\le n^A$ | yes: Johnson–Rossell ($p\le n$), Song–Liang, Shin et al. [proj] | $A=2.22$ ($n=500$), $2.61$ ($n=200$) | none | strong |
| A4 | sparse combinations of predictors are sub-Gaussian | yes: role of Song–Liang Condition 1; Rudelson–Zhou (2013) [proj] | Gaussian rows, $L=1$ exactly | none | strong |
| A5 | no near-exact collinearity on small sets (floor of order $1/n$) | yes, weaker than usual: Bickel–Ritov–Tsybakov Sec. 4, Narisetty–He [proj]; Yang et al. RE($s$) is a fixed floor [me] | AR(1): population floor $0.25$ on every set | none | strong |
| A6 | signal variance at most a fixed multiple of noise variance | yes: Yang et al. Assumption A (7a) bounds $\|X\beta^*\|^2/n$ by $g\sigma_0^2\log p/n$ [me]; ours is stronger (fixed bound) | bounded by construction (SNR $\le3$) | none | strong |
| A7′(a) | true predictors plus any $j_0$ others are not nearly collinear (fixed floor $\varphi^2$) | yes: Song–Liang Condition 3 [proj]; Yang et al. RE($s$) (7b) [me] | population $\varphi^2=0.25$ (AR(1), $\rho=0.6$), $0.18$ ($\rho=0.7$); sample floors with 20 nulls: $0.15$–$0.23$ at $n=500$, $0.02$–$0.06$ at $n=50$ | sample floor on the full $j_0$ window at $n=200$; minutes | strong |
| A7′(b) | every true effect exceeds $C_\beta\sqrt{\log(p\sqrt n)/n}/\varphi$, $C_\beta>C_{\rm sel}$ | form yes: Yang et al. (8) $\beta_{\min}^2\ge c_0(\cdot)\sigma_0^2\log p/n$ [me]; Narisetty–He 4.4, Wainwright (2009) Thm 2, Chen–Chen (2008) [proj] | S1: recovery 92–98% at SNR 2–3, none at SNR $\le1$; 1M exact at 1.5, 2, 3 | the 117 fits add 20 seeds per cell | adequate (order supported; constant not sharp, D12) |

### 3.2 Idealisations and code properties

| | (i) plain words | (ii) standard? | (iii) evidence we have | (iv) evidence we could get | (v) |
|---|---|---|---|---|---|
| IC-1 | exact arithmetic | yes: every sampler theorem idealises it; Theorem 4 §1.5 does. Perturbation results exist (Roberts, Rosenthal and Schwartz 1998; Breyer, Roberts and Rosenthal 2001) [unverified] | score routes agree in bits with v3 (13,000 flips); class A within $10^{-9}$ relative on one fixture | log $\sum|\hat o-o|$ on one fit (§2.5); cheap | strong as idealisation; measured gap adequate |
| IC-2 | ideal independent uniforms, independent of the data | yes, universal | Philox4x32-10 (v4), xoshiro256** (v3) | none needed | strong |
| IC-3 | given the endpoints, terminal paths are independent | natural; needed only by (b) | code reading, both engines; no test | goes away if (b) is dropped | adequate (moot) |
| IC-4 | 1M kernel has the law of the reference kernel | — (a correctness claim about code) | full code reading; bit-equality tests at $p\le300$; thread, restart and instruction-set invariance at $2\times10^4$–$10^6$ | one conformance run at $p\ge2\times10^4$ (D7) | **weak to adequate** until that run |
| IC-5 | a completed fit reports the uninterrupted run's quantities | — | locked lemma for v3; code reading for v4 | short v4 lemma (D8) | adequate (v3), weak (v4) |
| settings frozen | start law, grid, $N$, $R'$, $L$, $H$, graph, proposal fixed before the final random numbers | yes: Theorem 4 and Marion, Mathews and Schmidler (2023) take a fixed grid and kernels [proj] | code: separate streams (v3), `role` address field (v4) | none | strong |
| $B\le\bar B$ | bounded number of neighbour moves per round | not an assumption | $B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)$ in the code | none | strong; remove from the hypotheses |

### 3.3 Band conditions (parts (a), (b) only)

| | (i) plain words | (ii) standard? | (iii) evidence we have | (iv) evidence we could get | (v) |
|---|---|---|---|---|---|
| use B ($W$ = truth lattice plus shell) | on every partial model, truths' marks above $1/2$, nulls' below | related to the unimodality condition of Zhou et al. (2022), Condition 1 [me, partial read], which asks only that *some* missing truth is favourable; B asks *every* one | **refuted, 28/28** | none | **fails** |
| use A, $W=G_R$ | marks vary little on truth plus $\le R$ nulls; little mass outside | no direct counterpart | blocked by A6 on $\ge4$ large fits; truth marks $\ge0.91$–$0.9999$ and best single null $\le0.15$–$0.29$ at the bases scanned; superset share $\ge0.966$ in 16 of 17 | — | **weak** as stated |
| right-sign set (§1.3) | little posterior mass, and few records, on models where a mark points the wrong way | none (a definition) | same scan numbers, pruned; nothing certified | static: marks and mass for 2–3 extra nulls (already pending); run: logged $\beta_j$ | no assumption; plug-in evidence weak today |
| $\ell$ in (b) | a start near the truth is rarely outside $W$ when a record is taken | — | static form vacuous at $p=10^6$ | none worth buying | **weak**; drop with (b) |

### 3.4 The sampler condition and implicit items

| | (i) plain words | (ii) standard? | (iii) evidence we have | (iv) evidence we could get | (v) |
|---|---|---|---|---|---|
| **(H-visit)** | the share of final particles that never reach the true model by the end of burn-in tends to 0; equivalently the particles' average law tends to the posterior in total variation (§2.2) | As a *notion*: yes. Total-variation accuracy of the sampler is the criterion of Yang et al. (2016), eq. (4) and Theorem 2 [me], and of Marion et al. (2023), Theorem 1 [proj]. As an *assumption*: it is weaker than the convention of Theorem 2 and of the papers above in §3.1, which study the exact posterior (zero sampler error). It is **not proved** for our sampler at our budgets: Marion et al. need the mixing time at every temperature; Yang et al. need a capped model space and a different prior (§4.4) | **indirect only**: $\widehat{\mathrm{HPM}}=z$ in 17/17 successes; $z$ scored before the terminal phase in every v4 success; islands agree within $0.0084$ on every 1M success and differ by $0.12$ on the failure; recovery with $\log\pi_0(z)$ down to $-51.6$. **No visit is recorded anywhere.** Proved in the independent Gaussian design (§2.3, to be checked) | §4: $b_n$ on the 117 fits at no extra compute if logged in the engine; controls and an $n$-ladder at $p=5{,}000$ | **weak today**; strong after §4 |
| I1 | $z\in\Omega$: $s_0\le K$, true columns retained | yes | true in all fits | none | strong |
| I2 | calibration fails with probability $\to0$ (hidden in $b_n:=1$) | — | all 28 fits ran final islands | remove by D10 | remove |
| I3 | the coded posterior is Theorem 2's posterior, in both engines | — | lock reference (score definition); v4 = v3 score in bits | none | strong (v3), adequate (v4) |
| I4 | completion is not assumed; claims are joint with {completed} | — | 1M: 5 of 5 completed; S1: some fits hit the 24-hour limit and were rerun | report completion rates | no assumption |
| I5 | (H-visit) is a property of the pair (data law, shipped settings rule); it changes with column order | — | 901 succeeds in both orders | measure $b_n$ in both orders | part of (H-visit) |
| I6 | $H\ge1$, $L\ge0$, any $M\ge1$ | not assumptions | code | none | strong |

---

## 4. Question 4 — backing (H-visit)

### 4.1 What to log, per fit

Reference model $z_{\rm ref}$ = the truth in simulations.

| id | quantity | use |
|---|---|---|
| M1 | per particle: was at $z_{\rm ref}$ at some elementary step from the bridge endpoint (included) to the end of burn-in. Gives $b$, pooled and per island | the theorem's quantity |
| M2 | per particle: round of first visit ($0$ = endpoint, $1..L$, $L+1..L+H$, never). Gives the decay curve of the non-visit share | shows how much margin $L$ has |
| M3 | at the bridge end and at each round end: truths missed, nulls added, per particle | separates bridge delivery from terminal repair (the mechanism the owner asked for on 12-01) |
| M4 | per particle: the largest score $F$ on its terminal path, with a support hash | $z$-free version: share of particles that visited $\widehat{\mathrm{HPM}}$. Equals $1-b$ when $\widehat{\mathrm{HPM}}=z$; reportable on real data |
| M5 | non-visit share in a late window of equal length (measured rounds, or the last 4 burn-in rounds against the first 4) | stationary reference: the floor an exact sampler would show at this $\pi(z)$ |
| M6 | per measured round and particle: largest number of nulls held, whether a truth was missing (ENG_REQUEST item 7), with the round-start state | $\beta$ for Proposition 5.2 |

Why M5 is needed: at $\pi(z)\approx0.2$–$0.3$ a stationary particle moves between $z$ and $z$ plus one or two nulls; a rough queueing estimate (mine) puts its non-visit share over 9 rounds near 1%, more at $n=200$. So $b$ should be read against M5, not against zero.

### 4.2 The panel

| | what | purpose | cost |
|---|---|---|---|
| P1 | the 117 planned 1M fits ($n=500$ and $200$, 20 seeds, SNR 1.5, 2, 3), with M1–M6 logged | level of $b_n$, two sample sizes, 6 cells | **zero extra compute** if the logger is in the engine before deploy; otherwise a re-run at about 200–500 billed CPU-h per fit |
| P2 | negative control, posterior side: SNR 1 (904 exists; add 2–3 seeds at $p=5{,}000$) | $b\approx1$ when the posterior does not support $z$: the measure is not trivially small | small at $p=5{,}000$ |
| P3 | controls, sampler side (ENG_REQUEST E4): same data, (a) grid $(0,1)$ with $T+L$ burn-in rounds; (b) all particles started at the local-search trap, $\varphi=1$ only | if $b$ stays small without the bridge, terminal repair suffices; if $b\approx1$, the bridge delivers and $b$ is shown to detect a broken sampler | one island each; at 1M about 1/16 of a fit; trivial at $p=5{,}000$ |
| P4 | designs where the old start-law condition provably fails or a trap is constructed: equicorrelated ($p=n$, one true predictor); the O2 block design; S2 ($\rho=0.7$); one factor design. $p\le5{,}000$, 20 seeds | (H-visit) where (SC) fails; decides the open question of Remark 4 for O2 at feasible $n$ | Engineering to quote; small engine, order $10^2$–$10^3$ CPU-h |
| P5 | trend in $n$ with **fixed** effects (Corollary 1's regime): $n\in\{200,500,1000,2000\}$, $p=5{,}000$, AR(1), 20 seeds | $b_n\downarrow$ and $\pi(z)\uparrow$ in $n$ | same order as P4 |
| P6 | both column orders on one data set (901 pair) | I5 | inside P1 if seed 1 is logged |

Why P5 uses fixed effects: S1 scales $\beta^*$ by $\sqrt{\log p/n}$, so the signal stays at the detection boundary as $n$ grows and the miss rate (2–8% at SNR $\ge2$) need not fall. $E\,b_n$ would plateau there for a reason unrelated to the sampler. For the same reason, report $b$ over all fits **and** over the fits with $\widehat{\mathrm{HPM}}=z$.

### 4.3 Acceptance rule (fix before looking)

- **Level.** Among fits with $\widehat{\mathrm{HPM}}=z$: $b\le\max(0.05,\ 2\times\text{M5})$ in every fit. With 117 fits and no violation, the 95% upper bound on the violation rate is $3/117=2.6\%$.
- **Trend.** In P5, mean $b_n$ non-increasing in $n$ and below $0.01$ at $n=2000$.
- **Sensitivity.** P2 and P3(b) give $b>0.5$.
- **Refutation.** A success with $b>0.5$ (the output is right without visits: the theorem misdescribes the mechanism), or no decrease in P5, or $b$ large in P4. Each is informative: the last would be a real counterexample for the shipped method, and the theorem would then need a design restriction.

### 4.4 What an engine change would need

- **Scope.** Logging only. No random number consumed, no state changed. The method and the prior are untouched.
- **Where.** In the label-major kernel a particle's state changes only at the "apply" step; test there and at admission (round-start state). Compare size, score bits and a support hash against $z_{\rm ref}$; keep a running maximum of $F$.
- **Proof of neutrality.** Flag off by default. With the flag on and off: identical T3 hashes (bit form and class A), golden suite passes, and `output_hash` reproduces on one stored fit ($p=10^5$). Then every logged fit *is* the fit that would have run.
- **Process.** A new freeze tag on top of F2, reviewed like the other P1M changes. Engineering to quote; I expect a small change.
- **Storage.** About 30 bytes per particle, near 1 MB per fit.
- **v3 (S1, S2).** A driver outside the engine that repeats the round step by step (the engine's members are public), accepted if it reproduces `init_hash` and $\log\hat Z_r$.
- **Fallback with no engine change.** Particle supports at round boundaries from checkpoints. "Not at $z$ at any boundary" is a valid **upper bound** on $b$, looser (my rough estimate: 5–10% at $\pi(z)\approx0.25$).
- **Timing.** The 1M campaign starts about 12-13 and the stored 1M inputs are purged about 12-14. A decision on the logger is needed a few days earlier. This is the only urgent item in this report.
- A change that made (H-visit) *provable* by existing theory would be a change of method (several rounds per temperature, of the order of a mixing time: Marion et al. 2023, Theorem 1 [proj]). The owner has excluded that.

### 4.5 Can (H-visit) be proved later?

**Now, in one design.** Independent Gaussian predictors with fixed effects: the start law concentrates, so (H-visit) follows by §2.3 once that step is checked.

**In general: not from published results, and not at modest cost.** Yang, Wainwright and Jordan (2016) [me] prove rapid mixing for a single-flip and swap Metropolis–Hastings chain. Match with our setting:

| their condition | ours | match |
|---|---|---|
| A (7a): $\|X\beta^*\|^2/n\le g\sigma_0^2\log p/n$; off-support part $\le\tilde L\sigma_0^2\log p/n$ | A6 (fixed bound), exact sparsity | yes; ours stronger |
| B RE($s$): $\lambda_{\min}(X_\gamma^\top X_\gamma/n)\ge\nu$ for all $|\gamma|\le s$ | A7′(a) (anchored at the truth, $j_0$ extras), A5 | same kind; ours weaker |
| B sparse projection | follows the pattern of sub-Gaussian designs (A4) | roughly |
| (8) $\beta_{\min}^2\ge c_0(L+\tilde L+\alpha+\kappa)\sigma_0^2\log p/n$ | A7′(b) | yes, same order |
| C: $g\asymp p^{2\alpha}$ and $\kappa+\alpha\ge C_1(L+\tilde L)+2$ (prior $\propto p^{-\kappa|\gamma|}$) | $g=n$ (so $\alpha=1/(2A)$ when $p=n^A$), size prior with $\kappa\approx1$ | **no**: our prior penalty is too weak for C |
| D: model size capped, $s_0\le\frac{1}{8C_0K}\{n/\log p-16\tilde L\sigma_0^2\}$, and $s_0\ge(2\nu^{-2}\omega(X)+1)s^*$ | cap $K=\lfloor n/2\rfloor$ | **no**: O1 and O3 live in the gap (models of size $n/\log n$ to $n^{2/3}$) |
| chain: single flip or swap, probability $1/2$ each (lazy in the proof) | random-order sweep of $p$ Gibbs flips, swaps, an independence step | different chain |
| Theorem 2 (11): worst-start mixing $\le c_1ps_0^2\{c_2\alpha(n+s_0)\log p+\log(1/\varepsilon)+2\}$ steps | $(T+L)(p+B+2)\approx40p$ steps | budget smaller by a factor of order $s_0^2n\log p$ |

Further facts from the paper [me]:
- The size cap is "necessary for rapid mixing of the MCMC algorithm that we analyze"; Appendix A.2 gives slow mixing without it.
- In the intermediate signal regime the authors "suspect that the Markov chain might be slowly mixing" (no proof), and they observe poor mixing at SNR 1 in the correlated design. Our S1 design descends from theirs. Our 903 trap is that regime.
- The proof's uphill move for an underfitted model adds **one specific** missing covariate (the maximiser of explained signal), not any. Zhou et al. (2022), Condition 1 [me, partial read] state it the same way. So the scan's refutation of use B does not refute this weaker condition; the 903 trap does, at SNR 1.5 and $n=500$.

**What a proof would need** (three new pieces):
1. *Delivery.* The bridge leaves most particles on sparse models. No cited result gives this; LOCAL.md states it as a conjecture.
2. *Landscape on sparse models.* Each non-true model has an uphill add, delete or swap move, and no two-null traps. This needs conditions beyond Theorem 2's: O2 satisfies A1–A7′ with a positive floor on every population submatrix.
3. *Budget.* A hitting-time bound for the full sweep within $L=O(\log n)$ rounds; not the mixing-time bound above.

A different route, through the bridge: Marion et al. (2023) need mixing at every temperature; Mathews and Schmidler (arXiv:2208.06672, Theorem 1 [me, partial read]) need only mixing inside each mode, at the price of a lower bound on every mode's mass at every temperature. Both need several kernel steps per temperature and say nothing of our tempered targets.

**Recommendation.** Do not start the general proof now (theory budget policy). State (H) as an assumption in its total-variation form, prove Proposition 5.1, and back it with §4.2.

---

## 5. References

Verified by me this session:
- Yang, Y., Wainwright, M. J. and Jordan, M. I. (2016). On the computational complexity of high-dimensional Bayesian variable selection. *Ann. Statist.* 44(6), 2497–2532. DOI 10.1214/15-AOS1417. Read: arXiv:1505.07925v1 through the ar5iv rendering (Secs. 2.2, 3.1–3.4, 4.1, App. A.2, B.2; the end of App. B.3, Lemma 8 and App. C not read). Journal numbering not checked.
- Zhou, Q., Yang, J., Vats, D., Roberts, G. O. and Rosenthal, J. S. Dimension-free mixing for high-dimensional Bayesian variable selection. arXiv:2105.05719. Read: Secs. 1–2.2 only (Condition 1 and the text around it). Journal reference (*J. R. Stat. Soc. B* 84, 2022, DOI 10.1111/rssb.12546) is from memory: **unverified**.
- Mathews, J. and Schmidler, S. C. Finite sample complexity of sequential Monte Carlo estimators on multimodal target distributions. arXiv:2208.06672. Read: Secs. 1–4 (Assumption A1, Theorem 1). Journal reference (*Ann. Appl. Probab.* 34, 2024) is from memory: **unverified**.

Verified by the project's independent checkers (records read by me: `thm5/citecheck/RESULTS.md`, `smcthm/RULINGS.md`):
- Hoeffding (1963), Theorem 2, inequality (2.6). DOI 10.1080/01621459.1963.10500830.
- Marion, Mathews and Schmidler (2023), *Ann. Statist.* 51(3), 1357–1375, Theorem 1. DOI 10.1214/23-AOS2295.
- The backing citations of A1–A7′ (Song and Liang 2015, DOI 10.1111/rssb.12095; Narisetty and He 2014, DOI 10.1214/14-AOS1207; Wainwright 2009, DOI 10.1109/TIT.2009.2032816; Chen and Chen 2008, DOI 10.1093/biomet/asn034; Bickel, Ritov and Tsybakov 2009, DOI 10.1214/08-AOS620; Rudelson and Zhou 2013, DOI 10.1109/TIT.2013.2243201; Johnson and Rossell 2012, DOI 10.1080/01621459.2012.682536; Shin, Bhattacharya and Johnson 2018, DOI 10.5705/ss.202016.0167): taken from the advisor brief's backing file, whose header says the wording is cite-audited. I did not re-read the audit rows.

Unverified (references and DOIs from memory):
- Roberts, G. O., Rosenthal, J. S. and Schwartz, P. O. (1998). Convergence properties of perturbed Markov chains. *J. Appl. Probab.* 35(1), 1–11. DOI 10.1239/jap/1032192546.
- Breyer, L., Roberts, G. O. and Rosenthal, J. S. (2001). A note on geometric ergodicity and floating-point roundoff error. *Statist. Probab. Lett.* 53(2), 123–127. DOI 10.1016/S0167-7152(01)00054-2.

## 6. What I did not check

- The raw static scan; the claim in §1.2 rests on PHASE1_EVIDENCE's table and Lemma A6.
- The three derivations marked "my derivation" (§1.3, §2.2, §2.3) have had no second reader. §2.3 also needs the weighted identity for an indicator at a round boundary, which THM4.md does not state in that form.
- O1–O3 (taken as in the proof plan: sketch level, verified by the HQ API check).
- All cost figures are rough; Engineering must quote.
