Overall: I found no failing step in parts 1–4 or Remark 4.1, and the idealised sampler matches the engine line by line; all eleven remarks are minor (one free sharpening of the variance bound, the rest wording, documentation of the code match, and one unclosed cross-check).

Seat: Council-Fable (CF). Round 1. Draft reviewed: `UNIFIED.md` (550 lines). Read besides the brief: `THM4.md`, `CITATIONS.md`, `RULINGS.md` (rows C3, CF-4, CF-8), `inputs/START_MASS_2026-12-01.md`, and the engine read-only (`v3_engine.h`, `v3_start.h`, `v3_ledger.h`, `v3_runtime.h`, `v3_blocks.h:138–175`, `v3_core.cpp:370–518`, `v3_run.R`, `v3_fit.R:128–177`, `v3_score.h:30–72`, `v3_util.h` order and seeding). No other file of `T4_PIPE` was opened.

## Remarks

**CF-1 [minor] — §3.4, (3.3); Refinement (R1); O3; check 3. The proof gives a sharper variance bound than part 2 and (R1), at no cost.**
The step "$\mathbb E\,m_t^2\ge c^2$" throws away a term the proof already has. By Lemma 6(d), $m_t=c+\sum_{r<t}U_r$, and by Lemma 6(c) the $U_r$ are centred and orthogonal, so $\mathbb E\,m_t^2=c^2+A_t$ with $A_t:=\sum_{r<t}\mathbb E\,U_r^2$. The display before (3.3) then gives
$$N\,\mathbb E\,U_t^2\le c-c^2-A_t,\qquad\text{so}\qquad A_{t+1}\le\Big(1-\frac1N\Big)A_t+\frac{c(1-c)}N,\quad A_0=0 .$$
By induction $A_t\le c(1-c)\{1-(1-1/N)^t\}$, and since $\operatorname{Var}(z_T)=A_T$,
$$\operatorname{Var}\big(\hat Z_r/Z\big)\le(M_n-1)\Big\{1-\Big(1-\frac1N\Big)^{T}\Big\}\ \le\ (M_n-1)\min\{1,T/N\}\ \le\ \frac{T(M_n-1)}N .$$
Why it matters: this one closed form implies both part 2 and (R1), is strictly smaller than (R1) for every $T\ge2$, equals $(M_n-1)/N$ at $T=1$ (sharp, check 2), and has exactly the shape that check 3 argues for heuristically (a loss of $1/N$ per stage). The gain over $T(M_n-1)/N$ is negligible when $T\ll N$ (about 1% at $N=2{,}500$, $T=60$), so the displayed inequality of part 2 can stay for readability.
Fix: replace (R1) by the display above (the independent-island version divides by $R$; (R3) becomes $\tfrac12\sqrt{(M_n-1)\{1-(1-1/N)^T\}}$); in O3 and check 3 say that the upper bound of this form is proved and only the matching lower bound is open. The consistency line of §3.7 still holds: $N$ times the new bound tends to $T(M_n-1)\ge\Sigma_{00}$.

**CF-2 [minor] — Remark 4.0, the sentence "So when $M_n$ is large the estimate can be below $aZ$ with probability close to one".**
What is proved is the inequality for all $N,T$ and its attainment at $N=T=1$ for abstract two-point weights. The "So" sentence carries no restriction on $N$, and as written it is not shown for $N>1$. Both directions are one line each and give the right reading ($M_n$ against $N$):
- *Below.* $T=1$, two-point weights with values $a$ and $M$, mean one, $N$ particles: $\hat Z_r/Z\le a$ iff all $N$ draws are low, so $\mathbb P(\hat Z_r/Z\le a)=\{(M-1)/(M-a)\}^N\ge1-N(1-a)/(M-a)$. This is close to one iff $N\ll M$.
- *Above.* Cantelli's inequality with part 2: $\mathbb P(\hat Z_r/Z\le a)\le V/\{V+(1-a)^2\}$ with $V=T(M_n-1)/N$ (or the bound of CF-1). This is small once $N\gg T(M_n-1)/(1-a)^2$.

Why it matters: the remark is the place where the owner reads what "unbiased" does not give; without $N$ in the sentence it can be read as a statement about production runs at any $N$.
Fix: "So when $M_n$ is large compared with $N$ the estimate can be below $aZ$ with probability close to one (for $T=1$: probability $\{(M_n-1)/(M_n-a)\}^N$ for two-point weights), while for $N\gg T(M_n-1)$ it cannot (part 2 and Cantelli's inequality)." Keep the sentence that the two-point weights are abstract.

**CF-3 [minor] — Conventions, third bullet; §3.8 "Interruption". The reading rule covers probability bounds only; parts 1 and 2 are an equality and a moment bound.**
For the actual run the convention says how to read "$\mathbb P(\text{error})\le b$". It does not say how to read $\mathbb E\hat Z_r=Z$ or the variance bound, and the natural misreading (unbiased among completed runs) is the error that erratum E1 warns against. With $\mathcal O$ the completion event and $\hat Z_r>0$, the inclusion argument of §3.8 gives
$$\mathbb E\big[\hat Z_r\mathbf 1_{\mathcal O}\big]\le Z,\qquad \mathbb E\big[(\hat Z_r/Z-1)^2\mathbf 1_{\mathcal O}\big]\le\frac{T(M_n-1)}N,\qquad \mathbb P\big(\mathcal O,\ \hat Z/20>Z\big)\le0.05,$$
and nothing more: equality in part 1 holds for the uninterrupted run only.
Fix: add these three displays to §3.8 and one clause to the convention ("for the actual run, part 1 reads $\mathbb E[\hat Z_r;\text{completes}]\le Z$ and part 2 bounds the mean squared relative error on the completed runs").

**CF-4 [minor] — (I5), Conventions ("time or memory allocation"), §3.8 (cites only `v3_engine.h:335–338`). The list of stop routes is incomplete and partly inaccurate.**
From `cpp_final_run` and `v3_runtime.h`:
- the guard checks elapsed time only (`v3_runtime.h:21–27`); I found no memory checkpoint inside the final run (the memory preflight runs in the calibration, `v3_fit.R:144–151`, before the final streams are read);
- the time guard has three checkpoints, not one: after each bridge stage (`v3_engine.h:335–338`), after the final local search (`v3_core.cpp:459`), after LS0 (`v3_core.cpp:480`). The last two withdraw all estimates (`status != "completed"`, `v3_run.R:143–149`) although every island finished;
- a third route is `NumericalFailure` from the scorer (`v3_core.cpp:483`, `v3_score.h:237`). It cannot occur under (I1), but (I5) and "Idealisations (all of them)" do not say so.

Why it matters: §1.5 claims the list of idealisations is complete, and "completes" must be defined for the convention to be checkable. The mathematics of §3.8 is unaffected (it is an inclusion and holds for any stop rule that feeds nothing back).
Fix: define "completes" as `status == "completed"`; list the three checkpoints; add "under (I1) the scorer does not fail"; drop or justify "memory".

**CF-5 [minor] — §1.6, match table. Three facts that Definition 1 needs are not in the table. I checked all three and they hold.**
- *No supplied start states.* `run_island_s` takes start states from an argument when one is given (`v3_engine.h:289`). The final run passes `nullptr` (`v3_core.cpp:446`), so the start is $N$ draws from $\pi_0$.
- *Fixed grid.* `run_island_s` also implements the adaptive pilot schedule (`:309–314`). The final run calls `run_island` (`:269–273`), which sets the fixed-grid schedule; and `v3_check_grid` (`v3_run.R:77–82`) enforces $\xi_0=0$, $\xi_T=1$, strict increase and length at least two, which is $T\ge1$ of C6.
- *Serial islands on one engine object.* The recording accumulator is an engine member; it is reset at the start of each island's measured rounds (`:350`) and the islands run one after another (`v3_core.cpp:443–452`), so there is no carry-over between islands.

One wording point on (I2)/(I4): the calibration streams (0–9) and the final streams (10–13) come from the same seed (`v3_run.R:8–11, 22`; `v3_core.cpp:444`). So "the calibration is independent of the final random numbers" is part of the ideal-generator idealisation (I2), not a structural fact; (I4) and the first convention bullet should say this in a clause.
Fix: three table rows and the clause.

**CF-6 [minor] — O1 (i) and (ii) can be closed. I re-checked both in the code.**
- (i) `build_start` (`v3_start.h:101–150`): `logprof[b][j]` is $\log\sum_{\lvert U\rvert=j}r_b(U)=\log e_b(j)$ (`:113–119`); `logF` is the convolution $F_b(k)=\sum_je_b(j)F_{b-1}(k-j)$ truncated at $K$ with $F_0=\mathbf 1\{k=0\}$ (`:122–131`); the size table is proportional to $\varpi(k)F_J(k)$ and `logZbar0` is $\log\sum_k\varpi(k)F_J(k)$ (`:133–138`); `cond_cum[b][r]` is proportional to $e_b(j)F_{b-1}(r-j)$ (`:140–150`; `logF[b]` is the prefix of the first $b$ blocks); `sub_cum` is proportional to $r_b(U)$ within a size (`:118`). These are the tables of Lemma 0. The sampler also skips the within-block draw when $j_b=0$ (`:169`), which is the same law (only the empty set has size zero); the parenthesis after Lemma 0 mentions only the other skip.
- (ii) `neighbour_graph` (`v3_blocks.h:149–173`): each chosen pair is inserted in both directions (`:170`), lists are sorted and de-duplicated (`:171`), and $l\ne j$ (`:159`). So $N(\cdot)$ is a symmetric simple graph, which is what Lemma 3 uses (in particular $\lvert N(l)\setminus S'\rvert\ge1$, so the coded $\log$ of `back` is finite).

Fix: state both as checked; O1 then keeps only (iii) and (iv).

**CF-7 [minor] — Remark 4.1(e), statement sentence "this is the classical central limit theorem … (Chopin 2004, Theorem 1)"; §3.7 cross-check; O8.**
The statement asserts agreement with Chopin's theorem, but the identification of the covariances is reported second-hand (O8). It is a four-line induction and should be in the text. Write $\mathcal W_t(\varphi):=\sum_{r=0}^t(\zeta_r/\zeta_t)^2\operatorname{Var}_{\mu_r}\big(Q_{r+1}\cdots Q_t(\varphi-\mu_t\varphi)\big)$ for $\varphi$ on $E_t$; the inclusion block of (3.12) is $\mathcal W_T$ polarised, because $M=1/\zeta_T$. Since $\mu_{t-1}\big(Q_t(\varphi-\mu_t\varphi)\big)=\gamma_t(\varphi-\mu_t\varphi)/\zeta_{t-1}=0$,
$$\mathcal W_t(\varphi)=\operatorname{Var}_{\mu_t}(\varphi)+\mathcal W_{t-1}\Big(\tfrac{\zeta_{t-1}}{\zeta_t}\,Q_t(\varphi-\mu_t\varphi)\Big),\qquad \mathcal W_0=\operatorname{Var}_{\pi_0}.$$
Chopin's recursion for multinomial selection, as I recall it (mutated $\tilde V_t(\varphi)=\hat V_{t-1}\{E_{k_t}\varphi\}+E_{\pi_{t-1}}\{V_{k_t}\varphi\}$; corrected $V_t(\varphi)=\tilde V_t\{\upsilon_t(\varphi-E_{\pi_t}\varphi)\}$; selected $\hat V_t(\varphi)=V_t(\varphi)+\operatorname{Var}_{\pi_t}(\varphi)$), with the draft's indexing ($\upsilon=q_t/q_{t-1}=(\zeta_{t-1}/\zeta_t)\bar G_t$, mutation $\mathsf K_t$, $q_t\mathsf K_t=\mu_t$) and the law of total variance, gives the same recursion for $\tilde V_t$ with the same start; at the last step the weight is one, so $V_T=\tilde V_T=\mathcal W_T$. I checked the case $T=1$ by hand: both sides equal $\pi_0\big(w^2(\mathbf K_Tf)^2\big)+\operatorname{Var}_{\bar\pi}(f)$ for centred $f$, $w=\Pi(\cdot\mid D_n)/\pi_0$. (3.12) is also the standard Feynman–Kac form $\sum_r\eta_r\big[(\bar Q_{r,T}(f-\eta_Tf))^2\big]$.
Caveat: I could not open the paper in this session, so the recursion above and the label "equation (9)" are from memory and need the citation checker.
Fix: put the induction in the cross-check and close O8 once the recursion is confirmed against the paper; until then word the remark as "agrees with" rather than "is".

**CF-8 [minor] — Remark 4.2 (declared "not touched") and Remark 4.0. The 1M engine is treated in two ways.**
C1 moves the stored-run sentence out of the theorem partly because one run is from the 1M engine, and O2 says nothing here checks that engine. But the configuration of Remark 4.2 ($N=2{,}500$, $R=16$, $p=10^6$, $M_n\ge2.5\times10^9$) is the 1M engine's (`START_MASS` §1: $R'=16$ for 1M; v3.1.1 has $R=4$ fixed, `v3_run.R:91`, and $N=\max(2500,n,p)$).
Why it matters: a reader takes Remark 4.2 as the theorem evaluated at "our settings"; for those settings the algorithm has not been matched to Definition 1.
Fix: one clause in Remark 4.2, either "arithmetic at the 1M configuration; the theorem is established for the v3.1.1 engine (O2)", or use a v3.1.1 configuration (for example $n=100$, $p=1{,}000$: $N=2{,}500$, $R=4$).

**CF-9 [minor] — Part 3, statement. One line on what the evidence bound costs.**
For the evidence alone the proof gives $T$ in place of $T+1$ (R2), and the lower half of $\lvert\hat Z_r/Z-1\rvert\le M_n\varepsilon$ is empty whenever $M_n\varepsilon\ge1$, since $\hat Z_r>0$. Neither is an error; the common $\varepsilon$ is the readable choice. Remark 4.0 and CF-2 are where the lower side is really described.
Fix: none needed in the statement; optionally one clause after part 3 pointing to Remark 4.0 for the lower side.

**CF-10 [minor] — Small corrections.**
- §1.6, third remark after the table: "Lemma 2 checks that they are the correct ones" should read Lemma 3 (Lemma 2 is the structure lemma).
- §1.1, first bullet: "tables $r_b(U)=\mathrm{BF}(U)$ for $U\subseteq C_b$" needs "with $\lvert U\rvert\le K$"; $m$ is defined on $\Omega$ only and larger sub-models are not scored (`v3_start.h:92`). Lemma 0 uses $e_b(j)$ only for $j\le K$.
- Remark 4.1(e) refers to "(3.12)" in the proof for $\Sigma$, and the label (3.12) precedes (3.5). Put the formula for $\Sigma$ in the remark (it is one display) and renumber.
- After Lemma 4: of the "three engine properties", the third is better stated as "the recording is a function of the state that enters the Gibbs step"; that it is computed before the draw is how the code achieves this.
- Check 7: $e^{1.060}=2.89$; "about 3" in Remark 4.0 is fine, "$\ge2.9$" in check 7 is the accurate form (already used there).

**CF-11 [minor] — Citations (§6, O7).**
- Confirmed from memory, not from an opened copy: Boucheron–Lugosi–Massart (2013) Lemma 2.2 is Hoeffding's lemma; van der Vaart (1998) Theorem 2.13 is Lévy's continuity theorem for random vectors and Lemma 2.8 is Slutsky's lemma; Hoeffding (1963) volume, pages and DOI; Chopin (2004) volume, pages, DOI and arXiv number, consistent with `CITATIONS.md` C3 and `RULINGS.md` (C3 confirmed 3/3). Del Moral (2004): Chapter 7 "Asymptotic Behavior" and Chapter 9 "Central Limit Theorems" are the right chapters for the unbiasedness and the decomposition.
- Not verifiable by me in this session: the page numbers of the arXiv reprint and the label "equation (9)" for Chopin's covariance (see CF-7). A checker with the PDF should confirm these two; nothing in parts 1–4 depends on them.
- Lemma 7 is proved in the text and its proof is correct, so the two textbook numbers for it are attribution only.

## Checked and found correct (no remark)

- **Lemma 0.** Induction for $F_b$, telescoping, uniqueness of the outcome for each $s\in\Omega$, $D_0$ against $\bar Z_0$.
- **§1.1.** $Q_S=\min_v\{\lVert y-X_Sv\rVert^2+(\lVert X_Sv\rVert^2+\lVert v\rVert^2)/n\}$: the quadratic is $y^\top y-2v^\top z+v^\top Hv/n$, minimised at $v=nH^{-1}z$. Identity (1.1). The prior weights against `v3_score.h:61–70`.
- **Lemmas 2–6.** Product form of the stage law including the interleaved terminal rounds; (P3) (the proposal's law is $\pi_0$ given everything earlier); reversibility of the four steps, including the cap case of Gibbs and the neighbour ratio; Lemma 4(b) with the size cap; the induction of Lemma 5 and $\zeta_T=1/M_n$; the telescoping of Lemma 6.
- **Parts 1–4.** Every inequality and constant, including the optimisation $\lambda=4Nv/(T+1)$, the count $2R(p+1)$, the empty-event cases $a\ge1$ and $a\le0$, the Cauchy–Schwarz step for dependent islands, and $(1-x)^D\le e^{-Dx}$.
- **Remark 4.1.** (3.4); Borel–Cantelli without independence across $N$; the counterexample direction of (d); the five steps of (e) (the three elementary inequalities, the bound (3.6), the induction, the linearity in $a$, Slutsky with the vector $(c,z_T,\dots,z_T)$); the pooled limit; $\Sigma_{00}\le T(M_n-1)$ and its value at $T=1$.
- **Cases asked for in the brief.** Degenerate data (valid data, rank-deficient $X_S$, $p=1$ with no edges and $B$ arbitrary), ties ($\succ$ against `hpm_better`; $\mathrm{PIP}_j=1/2$), $T=1$, $L=0$, $R=1$, $N=1$, dependent islands (parts 1, 3, one-island part 4), the size cap.
- **Code match.** Every line reference of the table in §1.6 points to the stated code. In particular: increment before resampling; multinomial inverse-CDF resampling (the guide table only accelerates the search); one uniform per Gibbs step even when $o_j=0$; proposals scored before the accept test; ledger and cache created inside the final run, so a cache hit was offered to the best-model record earlier in the same run, also after a cache clear; pooled outputs in `v3_run.R:150–163`.
- **Numbers.** Remark 4.2: $\varepsilon=0.4974$, $\sqrt{T/(RN)}=0.0387$. Check 7: $2.262-(-1.334)=3.596$, $e^{3.596}=36.4$; $-0.165-(-1.225)=1.060$, $e^{1.060}=2.89$; both rows match `START_MASS` §1.
- **Check 6 re-run.** I extracted the appendix script and ran it: seed 7 with 200,000 islands reproduces the Target 2 column exactly ($\mathbb E[\hat Z_r/Z]=1.0002$ (0.0005); $z$-scores $-0.18$, $0.37$, $0.99$; variance $0.059$; miss frequency $0.5634$ against $0.5620$). A seed not used in the draft (seed 3, 100,000 islands, $M_n=5.30$): $\mathbb E[\hat Z_r/Z]=1.0005$ (0.0021); $z$-scores $1.73$, $0.60$, $-0.00$; variance $0.437$ against the bound $2.866$ (CF-1 bound: $2.39$); miss frequency $0.8251$ against $0.8250$ (0.0012); no violation of part 3.
