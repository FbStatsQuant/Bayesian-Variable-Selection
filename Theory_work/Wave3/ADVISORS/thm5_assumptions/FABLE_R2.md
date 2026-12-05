# Theorem 5 — HQ adviser Fable, round 2: cross-review of Astra and joint proposal (2026-12-05)

Read in full: `_local/hq_adv/thm5/ASTRA_R1.md`. Also read this round: THM4.md §1.3–1.6 and §3.1–3.4 (Lemmas 2–6); the lock's Theorem 2 constants (`LOCKED_STATEMENTS.md` l.125–133, 258–281); the S1/S2 generator (`origin/exp/P1M:Experiments/S1S2/harness/generate.R`); the static-scan report and the held cost quotes (`origin/exp/P1M:Docs/Experiments/P1M/records/owls_local_engineering_20261203/reports/THM5_DIAG_E1E2.md`, `THM5_DIAG_HELD_QUOTES.md`), which I had wrongly reported as missing in round 1.
Read-only; nothing run on NOTS or Owls.

**Status of the joint proposal (§5).** Fully settled with Astra. The first messages crossed in the queue, so I first settled against Astra's written round 2 (`_local/hq_adv/thm5/ASTRA_R2.md`, read in full); the direct exchange then closed the two residual points. §5.6 records each item.

---

## 1. Agreements and disagreements with Astra

### 1.1 Where we agree (no action needed)

| # | point | note |
|---|---|---|
| 1 | The assumptions of Theorems 1–5 are jointly satisfiable; no contradiction with the data. | Astra gives explicit witnesses (independent Gaussian design on the exact branch; $q=\pi$). |
| 2 | Use B is refuted on all 28 fits. | — |
| 3 | Use A with the full region $G_R$, $R\ge1$, fails on 903 and 901: null marks above $1/2$ next to a partner null. | Astra found it independently and adds two 903 facts: $\tau(G_1)\gtrsim0.31$, and a null band of width $>0.366$, above the reported margin $0.303$. The scan report is consistent (largest pair interaction $6.53$ at 903, best single-null log-odds $-1.87$). My round-1 request that the Lead confirm this is now met by a second reader. |
| 4 | Repair for (a): coordinate-specific sets $W_j$. | My right-sign set $W^{(j)}_\eta$ is the largest such set for a given margin. Astra's stratified version is a sharper refinement. Same idea. |
| 5 | No stored fit has a complete certificate; "compatible in 16 of 17" described proxies. | — |
| 6 | Part (c) does not need the band, IC-3, or A1–A7′ directly: state it for any target $z_n$ with $\Pi(z_n\mid D_n)\to1$; the misspecified version follows. | Both reports, independently. |
| 7 | (H-visit) is the weakest premise and has never been measured. | — |
| 8 | Yang, Wainwright and Jordan (2016) do not transfer: different prior, size cap, chain and budget. | See 1.3, item D4 for a version difference. |
| 9 | Measurement: an observer that changes no output; all islands; the 117 fits; an SNR 1 control; a fixed-effect sequence in $n$; no change of method. | — |
| 10 | Theorem 4's many-particle regime is sufficient but not our regime. | — |

### 1.2 Where Astra is right and my round 1 was weaker

| # | point | verdict |
|---|---|---|
| R1 | **Form of the asymptotic statement.** Astra: the pathwise bound $D_n\le b_n+U_n$ with $U_n=o_P(1)$, and a visiting **majority** suffices for selection. I had only "$b_n\to0$ implies consistency". | **Astra is right.** Both claims verified (§3). It is weaker, pathwise, and lets the theorem carry no sampler assumption at all. Adopted. |
| R2 | **Beta-min.** I listed it (round 1, D12) and rated it "no change". | **Astra is right that it needs action.** The S1 sequence at a fixed multiplier is never covered by Theorem 2(b) (§2). |
| R3 | **$M_n\approx2.5\times10^9$ is a plug-in, not a proved lower bound.** The list bound is an *upper* bound on $\pi(z)$. I wrote "$M_n\gtrsim$". | **Astra is right.** Theorem 4's Remark 4.2 says the same. Write "plug-in value". The SNR 3 shuffled fit used $T=34$, not the illustrative $60$. |
| R4 | **Statistics of the evidence.** Zero exceedances in 20 fits bound the rate by $13.9\%$ per cell, not $2.6\%$. | **Astra is right per cell.** My $3/117$ pools six cells, which assumes one common rate. Report per-cell bounds; the pooled figure only as a description of the panel. |
| R5 | **No selection on success.** My acceptance rule conditioned on $\widehat{\mathrm{HPM}}=z$. | **Astra is right.** All attempted fits are primary. A split by the score gap $F(z)-\max F(\text{other scored})$ is a secondary table. |
| R6 | **Sequence, not per-fit exponent, for A3.** $A=3$ covers $p=10^6$ at $n=200$ and $500$. | Astra is right. |
| R7 | **Cost of the observer.** Engineering's held quote: about 1 day (v3), 3–5 days (1M engine, with a bit-identity test). I wrote "small". | Astra's figure is the documented one. Decision needed by about 12-08. |
| R8 | **Scored set.** The statement's list of scored models omits block subsets, rejected independence proposals and both local searches. | Astra is right; a wording fix. |

### 1.3 Where we differ

| # | point | Astra | Fable | who is right |
|---|---|---|---|---|
| D1 | Weight of the beta-min gap | one of "two independent gaps" that block the claim | a scope statement plus one experiment closes it; it is not a defect of an assumption | Both, on different objects. The **claim** "our simulation designs satisfy Theorem 2(b)" is false for S1/1M: Astra. The **assumption** is standard and the lock stands: Fable. §2 reconciles. |
| D2 | Literature status of (H-visit) | "internal" | the *notion* is standard: under $\pi(z)\to1$ it is equivalent to total-variation accuracy of the particles' average law (§4.1) | Compatible. No published theorem proves it for our sampler: Astra. The equivalence gives it a standard meaning: Fable. In the joint form it is no longer an assumption, so the question loses weight. |
| D3 | Parts (a), (b) | round 1: publish both; round 2: (b) to the supplement | (a) as a proposition; (b) to the supplement | **Settled** (Astra R2 §2, D5). Astra's correction of me stands: (b) is *unvalidated*, not impossible; on 902 no wrong-side mark was found, so only the lack of a usable $\ell$ blocks it. |
| D4 | Yang et al., Assumption D | upper bound $(n/\log p-8\tilde L)/32$; C needs $\alpha\ge1/2$ (published article) | $\frac{1}{8C_0K}\{n/\log p-16\tilde L\sigma_0^2\}$, $C_0>4$; C with $\alpha>0$ (arXiv v1) | Version difference; I could not open the published text. Both forms give a cap below our $s_0=10$ at $(500,10^6)$: about $1.13$ in Astra's form, below $0.3$ in mine. The conclusion is the same. Astra R2 again quotes the published form. The paper should cite the published article; I have not read it (owner fetch was already requested on 12-01). |
| D5 | Finite-$n$ floor | R2: $\pi(z)$ alone gives no provable floor; my numbers are unsupported | round 1: "about 1%" at 903, "5–10%" from boundary snapshots | **Astra is right about the numbers; I withdraw both.** They were back-of-envelope estimates, not bounds. What stays: a late window of equal length is a useful comparison (Astra: "diagnostic", not an exact stationary reference). |
| D6 | Fallback if the observer is late | uninstrumented fits are "output-only"; a re-run is needed | start unlogged, switch at a seed boundary; save bridge-end checkpoints | Compatible; see §5.5. The engine already supports a checkpoint at the bridge end (`ckpt_path`, `stop_after_step`), so a later replay can skip the bridge. Engineering must confirm the cost. |
| D7 | Floating-point coupling estimate | R2: withdraw "$10^{-2}$ per fit"; $1.6\times10^{11}$ mark updates times a uniform $10^{-8}$ is $1.6\times10^{3}$ | round 1: "of order $10^{-2}$" | **Astra is right; withdrawn.** The one tested figure does not say whether the error is relative or absolute, and either reading gives far more than $10^{-2}$. IC-1 stays an idealisation with a measured single-fixture gap. |
| D8 | Positive control that meets beta-min | R2: equicorrelated, $p_n=n$, one true predictor, effect set from the full locked $C_{\rm sel}(1,1)$ | round 2 draft: "not useful" | **Astra is right for the sampler question** (§2.3). |

Additions of mine that Astra's report does not have: the total-variation equivalence, and "old start-law condition implies $b_n\to0$" (§4). Additions of Astra's that mine lacks: the majority result, the island-evidence lower-tail condition (§4.2), the proposal-only bound $(1-\pi(z)/M_n)^L$, and the rows on target, kernels and scoring in the inventory. I checked the proposal-only bound: the independence step moves from $x\ne z$ to $z$ with probability $\min\{q(z),\pi(z)q(x)/\pi(x)\}\ge\pi(z)/M_n$. Correct, and not our regime ($L=9$).

---

## 2. Astra's point 4: the beta-min constant

### 2.1 Check

- **Lock.** A7′(b): $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$. Theorem 2(b) needs $C_\beta>C_{\rm sel}(s,A)=4\sqrt{c_0}$, $c_0=\max_{1\le s_0\le s}\max\{4C_*,\,32[s_0(A+1)+2]\}$.
  - $s=10$, $A=1$: $c_0\ge704$, $C_{\rm sel}\ge106.1$. This is Astra's floor.
  - For the sequence that contains our fits, $A=3$: $c_0\ge1344$, $C_{\rm sel}\ge146.6$.
- **S1 and 1M generator** (`generate.R` l.30): $\beta^*=u\sqrt{\log p/n}\,(2,-3,2,2,-3,3,-2,3,-2,3)$, $\sigma^2=1$, unit variances. So $b_{\min}=2u\sqrt{\log p/n}$ and
$$Q_\beta:=\frac{\varphi\,b_{\min}}{\sqrt{\log(p\sqrt n)/n}}=2\varphi u\sqrt{\frac{\log p}{\log p+\tfrac12\log n}}<2u\le6 .$$
  With $\varphi=0.5$: $1.36,\ 1.81,\ 2.71$ at $(500,10^6)$ for $u=1.5,2,3$; $1.63$ and $2.45$ at $(500,500)$ for $u=2,3$. **Astra's numbers are correct.**
- **Along the sequence.** With $u$ fixed, $Q_\beta$ never exceeds $2u$. With $p$ fixed it tends to $0$. So S1 at $u\le3$ is not covered by Theorem 2(b) at any $n$.
- **S2** has fixed coefficients and a fixed signal-to-noise ratio, so the standardised effects are bounded below: Corollary 1 covers the *sequence*. The stored rows ($n\le100$) are far below the index $n_\beta$ from which A7′(b) holds.

### 2.2 Is it a real discrepancy?

**Yes, but of a specific kind.** It is not a contradiction and not a flaw of an assumption. It is a coverage gap between the proved sufficient constant and the operating point of the main simulation design:
- proved: recovery when $Q_\beta>C_{\rm sel}\ge106$;
- observed: no recovery at $u\le1$ ($Q_\beta\approx0.8$–$0.9$), 92–98% at $u\ge2$ ($Q_\beta\ge1.6$), exact at $u=1.5$ on the one 1M data set ($Q_\beta=1.36$).

What it forbids is one sentence: "the simulation designs satisfy the hypotheses of Theorem 2(b)". For S1 and 1M that sentence is false at every $n$. It also means that no theorem of ours says $\pi(z)\to1$ along the S1 sequence, so Theorem 5 in any form says nothing asymptotic about S1.

A heuristic of mine, unproved: for this prior the sharp threshold is near $Q_\beta=\sqrt2$ (a truth enters when its squared $z$-score exceeds $2\log(p\sqrt n)$). The observed switch between $0.9$ and $1.4$–$1.6$ fits that. Closing a factor of about 75 in the constant is a new proof.

### 2.3 The options

| option | verdict |
|---|---|
| (i) State the constant as not optimised | Necessary, already in the lock and the brief ("not sharp"). Not sufficient alone: it does not say that S1 is outside the theorem. |
| (ii) A simulation design that meets beta-min literally | For the S1 design: not useful. At $n=500$, $p=10^6$ it needs $b_{\min}\approx50$ noise standard deviations; with fixed moderate effects $n_\beta$ is of order $10^6$ (my arithmetic). **But Astra's small arm is worth having** (ASTRA_R2 §3): equicorrelated predictors, $p_n=n$, one true predictor, effect fixed at $(C_{\rm sel}(1,1)+1)\sqrt{\tfrac32\log n_*/n_*}/\varphi$. Statistically it is easy (an effect of roughly 10–20 noise standard deviations, my arithmetic). As a *sampler* test it is not: this is the design in which the start law provably misses the truth. It lies inside Theorem 2(b) at every tested $n$, and $\pi(z)$ should be near one there, so the bound of Theorem 5 is informative at finite $n$ for once. |
| (iii) Beta-min is standard and the constant immaterial | True for the order and for fixed effects (Corollary 1 has no constant). Yang et al. (8) has the same form, and they simulate the same $\beta^*$ at multipliers $0.5$–$3$ (read by me, arXiv v1, where the constant is written $c_0$). Astra reports that the published (8) carries an explicit factor 128 and depends on design and prior constants; so do not call it an unspecified universal constant in the paper. False for S1, where the constant decides everything. |
| (iv) A sharper Theorem 2 | Right in the long run (optimality risk). Not now (theory budget). |

### 2.4 Recommendation

**(i) + (iii) as wording, plus two small experiments. Settled with Astra R2 §3.**
1. Keep the lock unchanged.
2. In the paper, next to the S1 design: "S1 is a threshold design (after Yang et al. 2016 and Griffin et al. 2021): its signals are a fixed multiple of $\sqrt{\log p/n}$. In the units of A7′(b) the multiples are $Q_\beta\approx0.4$–$2.7$; Theorem 2(b) is proved for $Q_\beta>C_{\rm sel}$, a proof constant that is not sharp. S1 locates the empirical threshold; it is not an instance of the theorem's hypotheses." Report $Q_\beta$ per cell (Astra's suggestion; free).
3. Make the **fixed-effect ladder** the theorem-compatible design: fixed standardised effects, $n$ growing (Corollary 1's regime). It is the same ladder that the visit measurement needs for its trend in $n$ (round 1, P5; Astra §4 item 6). One experiment serves both. S2 is already of this type at small $n$.
4. Add Astra's equicorrelated arm as the one design that meets the locked constant literally.
5. Never write that S1 or the 1M fits "satisfy Theorem 2's assumptions". Astra's wording for the thesis is good: "Theorem 2(b) gives an explicit sufficient beta-min constant. The S1 and million-predictor simulation coefficients lie below it throughout this signal-scaling family. Their recovery rates and visit fractions describe the algorithm in that weaker-signal regime. Corollary 1 gives a separate inheritance application for fixed effects."

Under the owner's rule: A7′(b) passes on the "standard assumption" branch (order and form), and the paper states plainly which of our designs it covers. The discrepancy is then solved by scope, not by a new assumption.

---

## 3. Verification of Astra's two claims

Notation: $m$ particles, $I_i$ = particle $i$ visits $z$ from the bridge endpoint through burn-in, $b=m^{-1}\sum_i(1-I_i)$, $e_i\in[0,1]$ = average over measured rounds of the particle's largest mark error, $D=\max_j|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in z\}|$, $\rho=(1-\pi(z))/\pi(z)$, $v=\min\{1,(B+5)\rho\}$.

### 3.1 $D_n\le b_n+o_P(1)$ — **correct**

1. $D\le m^{-1}\sum_ie_i$: the maximum of an average is at most the average of the maxima.
2. $m^{-1}\sum_ie_i\le b+U$ with $U=m^{-1}\sum_iI_ie_i$: a non-visitor is charged at most $1$. Deterministic.
3. $E[I_ie_i\mid\text{data, settings, endpoints}]\le(1-d_i)v$. For a fixed sequence of orders, lemma C1 gives: the part of the particle's law on "visited" at the start of a measured round is at most $(1-d_i)\pi/\pi(z)$. Then, on "visited": the round starts off $z$ with weight $\le(1-d_i)\rho$; it starts at $z$ and leaves during the round with weight $\le(1-d_i)(B+3)\rho$ (lemma C2); otherwise every pre-draw state is $z$ and the error is $\le\rho$ (lemma C3). Sum: $(1-d_i)(B+5)\rho$; also trivially $\le1-d_i$. Average over orders, rounds and particles: $E[U\mid\cdot]\le(1-\bar d)v$.
4. Markov: $P(D>b+\epsilon\mid\cdot)\le(1-\bar d)v/\epsilon$. If $\pi(z)\to1$ in probability and $B\le16$, then $v\to0$ in probability, so $U=o_P(1)$.

No independence between particles is used, and the realised $b$ appears, not its mean. This is a pathwise strengthening of the draft's display.

### 3.2 A visiting majority suffices for MPM and HPM — **correct**

- $\widehat{\mathrm{MPM}}\ne z$ forces $D\ge1/2$ (a truth at or below $1/2$, or a null above it).
- On $\{b\le1/2-\delta\}$ this forces $U\ge\delta$, an event of probability $\le E\min\{1,(1-\bar d)v/\delta\}\to0$.
- On $\{b<1\}$ one particle visited $z$, so $z$ is scored; $\pi(z)>1/2$ with probability $\to1$ makes $z$ the unique mode; so $\widehat{\mathrm{HPM}}=z$.
- Hence $P(\text{completed},\ b_n\le1/2-\delta,\ (\widehat{\mathrm{MPM}},\widehat{\mathrm{HPM}})\ne(z,z))\to0$ for every fixed $\delta>0$, with no premise on the sampler.

One caution for the paper: this is an asymptotic statement. At our sizes $v=1$, so a measured majority does not certify a stored fit.

---

## 4. Re-check of my own unchecked steps

### 4.1 Total-variation equivalence — **holds; proof completed**

Fix the data, the settings and the endpoints. $\mathrm{law}_i$ = law of particle $i$ at the end of burn-in; $\bar\mu$ = their average; $d_i$ = non-visit probability.
- **Upper side.** The end of burn-in is one of the steps at which a visit counts. So $d_i\le1-\mathrm{law}_i(z)$, and $\bar d\le1-\bar\mu(z)\le(1-\pi(z))+\|\bar\mu-\pi\|_{\rm TV}$.
- **Lower side.** For a fixed order sequence the path is a Markov chain and the first visit time $\tau$ is a stopping time. Given $\tau=s$ the state is $z$, and $\delta_z\le\pi/\pi(z)$ is preserved by every later kernel. So the visited part of the law at the end of burn-in is at most $P(\tau\le\text{end}\mid\text{orders})\,\pi/\pi(z)$; averaging over the orders, at most $(1-d_i)\pi/\pi(z)$. Then for every set $A$: $\mathrm{law}_i(A)-\pi(A)\le d_i+\pi(A)\{(1-d_i)/\pi(z)-1\}^+\le d_i+\rho$. Convexity of the distance gives $\|\bar\mu-\pi\|_{\rm TV}\le\bar d+\rho$.
- **Result.** $\|\bar\mu-\pi\|_{\rm TV}-\rho\le\bar d\le\|\bar\mu-\pi\|_{\rm TV}+1-\pi(z)$.
- **Astra's independent check (ASTRA_R2 §1(i)) confirms it and sharpens the lower side:** $\|\bar\mu-\pi\|_{\rm TV}\le\bar d+(1-\bar d)(1-\pi(z))$. I checked the sharpening: the visited part, normalised, satisfies $\pi(z)Q\le\pi$, so its overlap with $\pi$ is at least $\pi(z)$. Use this form.
- **In probability.** $E[b\mid\cdot]=\bar d$ and $b\in[0,1]$, so $b_n\to0$ iff $\bar d_n\to0$ in probability. If $\pi_n(z)\to1$ in probability, this holds iff $\|\bar\mu_n-\pi_n\|_{\rm TV}\to0$ in probability.

Limits of the statement: $\bar\mu$ is the average *conditional* law at the end of burn-in, given the endpoints (the unconditional version follows by convexity). It says nothing about one realised empirical measure, about worst-start mixing, or about stationarity of the paths. At our sizes the inequality is loose: it interprets the limit; it does not measure the distance. Astra's caution, which I accept: a standard metric is not literature backing that this sampler attains it.

### 4.2 Theorem 4's regime implies (H-visit) — **holds, and needs no new lemma**

In round 1 I said the weighted identity had to be extended to an indicator at a round boundary. It does not:
- THM4.md Lemmas 5 and 6 are stated for **every** function $g$ on the terminal-record space $\mathfrak P$ (the record holds the whole terminal path). With $\Gamma_T(g)=\bar\pi(g)/M_n$ they give $\mathbb E[(\hat Z_r/Z)\cdot N^{-1}\sum_ig(X_T^i)]=\bar\pi(g)$, where $\bar\pi$ is the law of the record of a stationary chain.
- Take $g$ = "no visit to $z$ from the bridge endpoint through burn-in". Then $N^{-1}\sum_ig=b_r$ (island $r$) and $\bar\pi(g)\le1-\pi(z)$, because a stationary chain is at $z$ at the endpoint with probability $\pi(z)$.
- With $W=\hat Z_r/Z$ and $b_r\le1$: $\mathbb E\,b_r\le\mathbb E[Wb_r]+\mathbb E(1-W)^+\le(1-\pi(z))+\tfrac12\sqrt{\operatorname{Var}W}$, using $\mathbb EW=1$. Theorem 4, part 2: $\operatorname{Var}W\le T(M_n-1)/N$.

So $\mathbb E[b_r\mid\text{data, frozen calibration}]\le(1-\pi(z))+\tfrac12\sqrt{T(M_n-1)/N}$, and $T_n(M_n-1)=o_P(N_n)$ with $\pi(z)\to1$ implies $b_n\to0$. Scope: Theorem 4's ideal island (v3 correspondence in THM4 §1.6; the 1M engine through IC-4).

Astra verified this independently (ASTRA_R2 §1(ii)) and adds three points I accept:
- the expectation is conditional on the data and the frozen calibration, **before** the final streams are drawn, not on the endpoints;
- it is a per-island bound; for the pooled $b_n$ average it over islands, and do not substitute the shortfall of the *pooled* evidence (island errors can cancel);
- neither argument bounds the probability that no final island launches; state the conditions on the launch event $J_n$.

Two related facts:
- **Old start-law condition.** The old draft's step 1 gives $\mathbb E(1-W)^+\le a_n$ (the judge re-derived it, RULINGS CA-3). Hence $\pi_0(z)\to1$ implies $b_n\to0$. This inherits the status of that step.
- **Astra's lower-tail form is the same identity** with $Y=W/\pi(z)$: $\mathbb E\,b\le P(Y<a)+\rho/a$. I checked it. It is weaker than a variance condition: it only asks that the island evidence does not collapse (the raw island estimates $w(z)/\hat Z_r$ of $\pi(z)$ stay bounded in probability). It is computable on stored records in simulations. Astra stated it at the bridge end; my version includes the burn-in.

---

## 5. JOINT PROPOSAL

### 5.1 Form of the statement

**Setting.** The ideal algorithm of Theorem 4 §1.5 (exact arithmetic, ideal uniforms, exact block sampling, frozen calibration, uninterrupted run, sampler branch), with the round and the outputs as in the current statement. $C$ = {fit completed}. One notation table for Theorems 4 and 5 ($M_n$ is the start-law ratio only; $m=NR$ particles).

**Theorem 5 (what the sampler's output inherits).** Let $z_n$ be feasible models, fixed before the final random numbers, with $\Pi(z_n\mid D_n)\to1$ in probability. $J_n$ = {valid data and the sampler branch launches final islands}; $b_n$ is defined on $J_n$, for the uninterrupted run. Let $b_n$ be the share of final particles that never visit $z_n$ from the bridge endpoint through burn-in, and $D_n=\max_j|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in z_n\}|$. Then
1. $D_n\le b_n+U_n$, with $E[U_n\mid\text{data, settings, endpoints}]\le(1-\bar d_n)\min\{1,(B+5)\rho_n\}$; so $D_n\le b_n+o_P(1)$.
2. For every fixed $\delta>0$: $P\bigl(C\cap J_n,\ b_n\le\tfrac12-\delta,\ (\widehat{\mathrm{MPM}},\widehat{\mathrm{HPM}})\ne(z_n,z_n)\bigr)\to0$. (A fixed margin above one half; a shrinking margin would need a rate.)

The theorem makes **no assumption on the sampler**. Suppliers of $z_n$: Theorem 2(b) and Corollary 1 ($z_n=S_0$); Theorem 3(iii) and Corollary 2(ii)(b) ($z_n=S_0^{\mathcal C}$).

**Corollary (consistency of the output).**
- If $P(C\cap J_n,\ b_n>\tfrac12-\delta)\to0$ for some $\delta>0$ **(majority condition)**: $P(C\cap J_n,\ \widehat{\mathrm{MPM}}\ne z_n\text{ or }\widehat{\mathrm{HPM}}\ne z_n)\to0$.
- If $P(J_n,\ b_n>\epsilon)\to0$ for every $\epsilon>0$ **(discovery condition)**: also $P(J_n,\ D_n>\epsilon)\to0$.
- The exact-enumeration branch inherits the conclusions directly. A guarantee that an answer is delivered needs $P(C)\to1$ in addition; report the completion frequency.

**Proposition (meaning and sufficient conditions).**
- (i) $\|\bar\mu_n-\pi_n\|_{\rm TV}-(1-\bar d_n)(1-\pi_n(z_n))\le\bar d_n\le\|\bar\mu_n-\pi_n\|_{\rm TV}+1-\pi_n(z_n)$: under concentration, the discovery condition is total-variation accuracy of the particles' average conditional law. Placed beside the statement as interpretation; the visit share leads.
- (ii) $\mathbb E\,b_n\le(1-\pi(z))+\mathbb E(1-\hat Z_r/Z)^+$; hence discovery holds if $T_n(M_n-1)=o_P(N_n)$, if the island evidence does not collapse (Astra's form), or if $\pi_0(z_n)\to1$.
- (iii) A1–A7′ do not give a guarantee uniform over endpoints and proposals (O1, O2). For the shipped method the question is open.

**Proposition (finite-data inequality).** Part (a) with coordinate-specific sets; canonical choice $W^{(j)}_\eta$. No assumption. Part (b), the uniform-in-settings version and O3 go to the supplement.

**In the paper's words.** "The largest error of the reported inclusion probabilities is at most the share of particles that never found the model, plus a term that vanishes. If more than half found it, the reported models are right. How often that happens is measured in Section X."

### 5.2 Assumption set and backing

| item | role | backing | type |
|---|---|---|---|
| $\Pi(z_n\mid D_n)\to1$ | the only premise of Theorem 5 | proved: Theorem 2(b), Corollary 1, Theorem 3(iii), Corollary 2(ii)(b) | theorem |
| A1–A6, A7′(a) | hypotheses of Theorem 2, not of Theorem 5 | standard: Song and Liang (2015), Narisetty and He (2014), Bickel, Ritov and Tsybakov (2009), Rudelson and Zhou (2013) [project cite audit]; Yang et al. (2016), (5a), (7a), (7b) [read by me, arXiv v1]. True by construction in every simulation. | standard + evidence |
| A7′(b), $C_\beta>C_{\rm sel}$ | hypothesis of Theorem 2(b) | standard in order and form: Yang et al. (8) [me]; Narisetty–He 4.4, Wainwright (2009) Thm 2 [project]. **Scope:** covers fixed-effect sequences; does not cover S1/1M at multipliers $\le3$ (§2). Evidence for the order: recovery switches on between $Q_\beta\approx0.9$ and $1.6$. | standard, scope stated |
| exact arithmetic, ideal uniforms, exact block sampling | setting | the conventions of Theorem 4 §1.5 and of every sampler theorem; measured gaps: score routes equal in bits to v3; class-A odds within $10^{-8}$ on one fixture | idealisation |
| frozen settings; $B\le16$; $H=4$; $L\ge4$; no terminal resampling | setting | properties of the code (THM4 §1.6 for v3; ENGINE_MAP for the 1M engine) | code fact |
| the 1M kernel has the reference single-path law (IC-4, single-path part) | lets Theorem 5 speak about 1M fits | code reading; bit equality with the reference at $p\le300$; invariance checks at larger $p$ | **empirical, incomplete**: one conformance run at $p\ge2\times10^4$ |
| completed fit = uninterrupted run (IC-5) | transfer to reported outputs | locked lemma (v3); code reading (1M) | lemma (v3); **to write** for the 1M engine |
| product law (IC-3), $\ell$, bands on $G_R$ | only in the supplement's part (b) | — | not in the main text |
| majority / discovery conditions | **not assumptions**; named conditions of the corollary | meaning: Proposition (i); proved cases: Proposition (ii); **empirical: the measured $b_n$** (§5.4) | empirical |

### 5.3 What remains genuinely open

1. Whether the discovery or majority condition holds for the shipped method under A1–A7′ (the bridge's delivery; the terminal hitting time within $L=O(\log n)$ rounds). Not provable from published results (round 1 §4.5; Astra §4).
2. $\Pi(S_0\mid D_n)\to1$ along the S1 sequence at fixed multiplier: not covered by Theorem 2(b); needs a sharper constant.
3. A certified finite-data instance of part (a): needs bounds over all omitted nulls and all size layers.
4. Whether the shipped proposal escapes O2-type traps: decided empirically by one small design (round 1, P4).
5. Conformance of the 1M kernel at production $p$ (closed by one run) and IC-5 for the 1M engine (closed by a short lemma).
6. Discovery of the misspecified target $S_0^{\mathcal C}$: the transfer is the same, but it needs its own measurement on a misspecified design (Astra R2, application 3).

### 5.4 Minimal evidence package (two gates; settled with Astra R2)

**Gate 1 — before the 1M campaign starts (about 12-13).**
1. **Decision on the visit observer, by about 12-08.** Output-neutral. Per particle, on every island: exact support comparison with $z$ at the bridge endpoint and after every accepted change through the end of burn-in; first-visit round; truths missed and nulls held at the bridge end and at each round end. Pilot offers, ancestors' visits and visits during measurement are kept apart. Optional: per-predictor counts of recorded marks on each side of $\tfrac12\pm\eta$ (gives $\beta_j$ for the right-sign set without storing states); the best *occupied* model in the same window, with exact support and the ledger's tie rule (visits to $\widehat{\mathrm{HPM}}$, for real data).
2. **Bridge-end checkpoints switched on for the campaign** (configuration only; Engineering to confirm the cost), so that a later replay can skip the bridge.
3. **Reporting rule fixed in advance:** every attempted fit, failures included; $b_n$ per fit and per island; a small-fraction threshold (0.05) for the PIP claim and a fixed-majority threshold (0.45) for selection; per-cell exact binomial bounds (0 of 20 gives 13.9%; a 5% per-cell bound would need 59 fits); completion frequency; $Q_\beta$ per cell; raw island values of $\log\hat Z_r-F(z)$.

**Gate 2 — before any claim about the shipped sampler enters the thesis or the paper.**
4. Observer on/off identity, and particle-major against label-major visits, on a small fixture with a transient visit, a rejected offer, a swap, an independence move, the cap and $L=0$.
5. One reference replay of the 1M kernel at larger $p$ and small $N$; a written account of completion, merge and guard paths for the 1M engine. If conformance stays uncertain, confine the mathematical claim to the reference experiment.
6. The table of the 117 fits by $(n,\mathrm{SNR})$: at least 10 logged seeds per cell, all 20 if the observer ships with the campaign.
7. A known SNR 1 control; a fixed-effect ladder on the sampler branch ($n\in\{200,500,1000,2000\}$, $p=5{,}000$); Astra's equicorrelated arm that meets the locked constant; a late-window comparison from the same logs.
8. Wording: the S1 scope sentence of §2.4; "plug-in" for $M_n$; start masses as measured ($-0.7$ to $-76$); the scored-set list completed.

**May follow later.** Same-data ablations (no bridge; start at the local-search trap); O2, factor and column-order stress tests; the island-evidence diagnostic on stored records.

**What each outcome licenses (Astra R2, accepted).** Frequent fixed-majority visiting supports the selection mechanism in the measured regimes. Small non-visit shares along a replicated compatible ladder support the discovery condition empirically. Neither proves discovery in general, and neither certifies a single fit.

### 5.5 The observer decision in one paragraph

Engineering's held quote says neither engine has a hook inside a round; the 1M observer is a driver that repeats the round loop and must reproduce the kernel's bits (3–5 days). Three cases:
- **Ready and bit-identical by deploy:** run the campaign on it; every fit yields $b_n$.
- **Late:** the owner decides whether to release the hold for an output-only start. If so: frozen engine with verified bridge-end checkpoints; switch at a documented seed boundary once the observer is validated (the outputs are bit-identical, so the fits remain one series); replay the terminal phase of earlier seeds from their checkpoints. The aim is all 117 logs; ten per cell is the fallback.
- **Not built:** no direct evidence for the corollary's conditions. The paper could then state Theorem 5 (which needs none) but could not claim that the sampler's output is consistent. I advise against deploying on that basis.

### 5.6 Settlement with Astra (from ASTRA_R2.md)

| point | status |
|---|---|
| Form: transfer theorem for a target $z_n$ with $\Pi(z_n\mid D_n)\to1$; $D_n\le b_n+U_n$; majority for selection; discovery for PIPs; misspecified targets by substitution | **settled** (ASTRA_R2 §4, items 1–3) |
| Total-variation equivalence; Theorem 4's regime and the old start-law condition each imply discovery | **settled**: Astra verified both, with the sharper lower side and the conditioning of §4 |
| Parts (a), (b): right-sign proposition in the paper, strata optional, (b) in the supplement | **settled** |
| One ideal-algorithm setting shared with Theorem 4; IC-3 and the joint-law part of IC-4 only for the supplement; IC-5 kept explicit | **settled** |
| Beta-min: lock unchanged; S1/1M declared below the sufficient constant; fixed-effect ladder; equicorrelated arm inside the locked regime | **settled** (I adopt Astra's arm and wording) |
| Evidence: observer decision before the campaign; all fits; per-cell bounds; two gates | **settled** in substance |
| Whether the campaign may start before the observer is validated | **settled (Astra's final message):** it is the owner's decision. If the observer is late, only the owner releases the hold for an output-only start; then save verified bridge-end checkpoints, switch at a documented seed boundary and replay missing windows as needed. Seek all 117 logs: ten per cell is a fallback sample size, not an evidentiary pass. Conformance, the ladder and the controls may follow collection but must precede any claim that relies on them. |
| Which version of Yang et al. to cite | **settled:** the published article, *Ann. Statist.* 44 (2016), DOI 10.1214/15-AOS1417. Astra confirmed from it, p. 2506: C (7d) $g\asymp p^{2\alpha}$ with $\alpha\ge1/2$; D($s_0$) (7e) $s_0\le(n/\log p-8\tilde L)/32$. I have read only arXiv v1, whose constants and equation numbers differ. |
| Literature status of the discovery condition | agreed wording: the metric is standard; no published theorem shows this sampler attains it |

**Direct exchange (after both round-2 files were written).** Astra's message reached me and asked for joint assent to: (1) the target-agnostic theorem with realised $D_n\le b_n+o_P(1)$, fixed-margin majority for selection, vanishing non-visit share for all PIPs, total variation as an equivalence, part (b) supplementary only; (2) exact support-ID logging on all islands, unselected seed-level analysis, a fixed-effect compatible sequence, and S1 labelled as never meeting the locked constant. Astra also confirmed both of my inequalities and accepted the sign argument against a common-shell use A. **I assented to every item, without qualification.** I sent back the two residual points of the table above (campaign start if the observer is late; which version of Yang et al. to cite) and asked Astra to mark them as not jointly settled unless it agrees. Astra then answered all five of my points and both residual ones (rows above). Further points from that answer, all accepted: state the bound on valid launched runs and handle enumeration separately; both sufficient regimes of §4.2 also need $\pi(z)\to1$ and, under the $b_n:=1$ convention, a vanishing probability of failed launch; check the full locked constant on a row only when claiming literal finite-row coverage; one large-$p$ reference replay supports conformance without proving it at every $p$. **The joint proposal is now fully settled between the two advisers.**

## 6. Corrections to my round 1

1. The static-scan report is in the repository (experiment branch); I had said it was not.
2. "$M_n\gtrsim2.5\times10^9$" should read "plug-in value $2.5\times10^9$".
3. D12 (beta-min) was rated "no change"; it needs the scope sentence and the two arms of §2.
4. Withdrawn numbers: the "about 1%" stationary non-visit share, the "5–10%" boundary-snapshot bound, and the "$10^{-2}$ per fit" floating-point coupling estimate.
5. "Part (b) certifies none of the 1M successes" should read "is validated on none"; on 902 it is not excluded.
6. "The 903 trap is Yang et al.'s intermediate regime" should read "illustrates the kind of barrier they expect there"; their inequalities were not checked on 903.
7. The acceptance rule conditioned on success; the primary table must cover all attempted fits.
8. Pooled "$3/117$" is not a per-cell bound.
9. A3 and $j_0$: use one $A$ for the whole sequence ($A=3$, $j_0=71$), not a per-fit exponent.
