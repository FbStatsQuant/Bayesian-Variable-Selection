# Theorem 5 unified proposal (T5U), round 1

Date 2026-12-05. Lead author: Fable 5.2 (pen). Co-author and verifier: Astra.
**Proposal stage only.** No formal proof; nothing is adopted until the owner decides. Every literature item is
**unverified** until the protocol's verifier has read the paper (§13). Sign-off and disputed points: §14.

## 0. The proposal in one page

**One transfer theorem, four ways to use it.** Theorem T (§2) holds for every data set and for the engine as shipped.
It says: when the exact posterior puts mass $1-\delta>1/2$ on a model $z$,
- the best scored model is $z$ as soon as $z$ is scored **once**;
- as soon as $z$ is scored once, the list inclusion probabilities are within $\delta$ of the indicators of $z$, the list
  median model is $z$, and the list evidence satisfies $1-\delta\le Z^{\rm list}/Z\le1$;
- **in expectation over the run**, the largest error of the primary inclusion estimates is at most $(B+5)\delta$ plus the
  **evidence shortfall** $\mathbb E(1-\hat Z_r/Z)^+$, and the shortfall is at most the larger of the start odds and the
  posterior odds against $z$, for every grid and $N$.

So two things must be supplied: **(i) $z$ is scored; (ii) the particles carry $z$.** The routes differ in how.

| Route | Supplies (i) by | Supplies (ii) by | Engine | Proves, with no premise on the run | Does not prove |
|---|---|---|---|---|---|
| **S** search-only (§3) | a scoring-only search | not needed for the list outputs | untouched | $\widehat{\mathrm{HPM}}=S_0$; `pip_list` $\to\mathbf 1_{S_0}$ at rate $r_n$; `mpm_list` $=S_0$; `log_Z_list` | primary $\widehat{\mathrm{PIP}}$, $\widehat{\mathrm{MPM}}$, $\hat Z$ |
| **C** certificate (§4) | S, or the check (H1)–(H3) | an agreement check on the outputs | untouched | a run that passes the check is right: $P(\text{pass and wrong})\to0$, for primary $\widehat{\mathrm{PIP}}$, $\widehat{\mathrm{MPM}}$, $\widehat{\mathrm{HPM}}$ | that a run passes (frequency is reported) |
| **V** visit condition (§5) | a visit | the measured visit share $b_n$ | untouched (logger) | $D_n\le b_n+o_P(1)$; majority $\Rightarrow$ models right | (V½), (V0) themselves: empirical |
| **A** anchored (§6), options A-tan, A-mix, A-ins | S, before the final run | start law or last resampling tied to the anchor | **changed** | all primary outputs and $\hat Z$, every $N,R,T,L$ | — (the fourth option, A-isl, proves less: §6.4) |

**Recommendation (§12).** Adopt **S + C** now: engine untouched, no empirical premise, both selection routes covered
(HPM directly; MPM through the list outputs unconditionally and through the primary outputs on checked runs). Keep **V**
as the measurement of how often the check passes (its experiment is already running). Hold **A** as a separate engine
decision; if the owner wants the primary outputs covered unconditionally, the tangent start law (A-tan) costs a *local*
Theorem 4 update, and exact-weight insertion (A-ins) gives the strongest statement at a *substantial* one.

All results are asymptotic in $n$, like Theorem 2. At the measured $\Pi(S_0\mid D_n)\approx0.06$–$0.6$ no bound below
certifies a stored fit. The S1 design lies below Theorem 2(b)'s proved beta-min constant at every $n$ (multiplier under 6
against at least 106); that limit is inherited, unchanged, by every route.

---

## 1. Setting, inputs, notation

**Engine and idealisations.** The sampler of Theorem 4 (`Theory_work/Dept/t4/THM4.md` §1), under ledger rows L-11 to
L-15, L-17, L-22 to L-27. Independence between islands (optional clause of L-12) is never used.
**Inputs taken as given.** Theorem 2(b) and Corollary 1 (lock: Thm S(b), Cor S1): under A1–A6 with $1\le s_0\le s$ and
A7′ with $C_\beta>C_{\rm sel}(s,A)$ (rows L-01 to L-07), $1-\Pi(S_0\mid D_n)=O_P(r_n)$, $r_n=\sqrt{\log n/n}$. Theorem 4,
in particular its Lemmas 3–6: every elementary step at temperature $\varphi$ is $q_\varphi$-reversible, and for every stage
$t\le T$ and every function $g$ on the stage-$t$ space
$$\mathbb E\big[W_{(t)}\,\eta_t(g)\big]=\mu_t(g),\tag{FK}$$
where $\eta_t$ is the empirical measure of the particles, $W_{(t)}$ the stage-$t$ evidence estimate divided by its exact
value ($W_{(T)}=W_r=\hat Z_r/Z$), $\mu_t=q_{\xi_t}$ for $t<T$, and $\mu_T=\bar\pi$, the law of the records of $L+5$
stationary rounds. (FK) is Lemma 5 with Lemma 6(a),(c); it needs no mixing and no bound on $M_n$.

**Notation.** $\gamma(S)=\varpi(S)m(S)$, $\pi=\gamma/Z$. For a model $z\in\Omega$:
$$\delta_z=1-\pi(z),\qquad \rho_z=\frac{\delta_z}{\pi(z)},\qquad o_0(z)=\frac{1-\pi_0(z)}{\pi_0(z)} .$$
$\mathcal S$ is the scored set; $\mathcal T\subseteq\mathcal S$ the returned top store, on which the list outputs are
computed (`v3_run.R:233–267`): $\mathrm{PIP}^{\rm list}_j=\pi(j\in S\mid S\in\mathcal T)$, $Z^{\rm list}=\sum_{\mathcal T}\gamma$.
For particle $i$ of island $r$, $e_i=\tfrac14\sum_{u\le4}\max_j|o_j(y^i_{u,j},1)-\mathbf 1\{j\in z\}|$, $\bar e_r=N^{-1}\sum_ie_i$,
$$D_r=\max_j\big|\widehat{\mathrm{PIP}}_{r,j}-\mathbf 1\{j\in z\}\big|\le\bar e_r,\qquad D=\max_j\big|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in z\}\big|\le\frac1R\sum_rD_r .$$
$b$ is the share of final particles that never occupy $z$ from the end of the last bridge round through burn-in
(as in `t5/phase1/round1/MERGED.md` §1). $\mathbb E_0,\mathbb P_0$: given the data and the frozen calibration.
$P^*$: joint law of data and streams. Probabilities about reported quantities are joint with completion of the guarded run (L-27).

**Designs.** S1: AR(1), $\rho=0.6$, $s_0=10$, effects $u\sqrt{\log p/n}\,(2,-3,\dots)$. Equicorrelated arm: correlation
$\rho_X$, one true predictor. For both, $\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge\varphi^2$ for **every** set $T$:
$\varphi^2=(1-\rho)/(1+\rho)=0.25$ (S1), $\varphi^2=1-\rho_X$ (equicorrelated; $0.5$ at $\rho_X=0.5$).

---

## 2. The core: Theorem T (transfer). Engine untouched, any data set

### 2.1 Statement

**Theorem T.** For every valid data set, every frozen calibration, all $N,R\ge1$, $T\ge1$, $L\ge0$, and every model
$z\in\Omega$ fixed before the final streams:

1. **Evidence form.** For each island, $\mathbb E_0[W_r\,\bar e_r]\le(B+5)\,\delta_z$. Hence
$$\mathbb E_0D_r\ \le\ (B+5)\,\delta_z+\mathbb E_0(1-W_r)^+,\qquad \mathbb P_0\big(D_r>\theta,\ W_r\ge a\big)\le\frac{(B+5)\,\delta_z}{a\,\theta}\quad(a,\theta>0),$$
and $\mathbb E_0D\le(B+5)\delta_z+R^{-1}\sum_r\mathbb E_0(1-W_r)^+$.
2. **Start form.** For every grid and every $N$,
$$\mathbb E_0(1-W_r)^+\ \le\ \pi(z)\,\max\{o_0(z),\,\rho_z\},\qquad\text{so}\qquad \mathbb E_0|W_r-1|\le2\,\pi(z)\max\{o_0(z),\rho_z\}.$$
3. **Visit form.** $D\le b+U$ with $U\in[0,1]$ and $\mathbb E_0U\le(1-\mathbb E_0b)\min\{1,(B+5)\rho_z\}$; and $\mathbb E_0[W_rb_r]\le\delta_z$.
4. **Best model.** If $\pi(z)>1/2$ then $\mathrm{HPM}=\mathrm{MPM}=z$, and $\widehat{\mathrm{HPM}}=z$ if and only if $z\in\mathcal S$.
5. **List outputs.** If $z\in\mathcal T$ then, for every $j$,
$$\big|\mathrm{PIP}^{\rm list}_j-\mathrm{PIP}_j\big|\le1-\pi(\mathcal T)\le\delta_z,\qquad \big|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in z\}\big|\le\delta_z,\qquad 1-\delta_z\le\frac{Z^{\rm list}}{Z}\le1,$$
and if also $\pi(z)>1/2$ then $\mathrm{MPM}^{\rm list}=z$. If $z$ is scored and $\pi(z)>1/2$, then $z\in\mathcal T$ (the store keeps the best scored model).

**Plain English.** (1) The reported inclusion probabilities can be far from the indicators of a dominant model only if
the island's evidence estimate is far too small. (2) That cannot happen when the start law already concentrates on the
model, whatever the grid and the number of particles. (3) The error is at most the share of particles that never reached
the model, plus a vanishing term. (4)–(5) The best model and the list outputs need one scoring of the model, nothing else.

**Large samples.** With $z=S_0$ and Theorem 2(b), $\delta_{S_0}=O_P(r_n)$ and $P^*(\pi(S_0)>1/2)\to1$. Then:
- (4)–(5): $\widehat{\mathrm{HPM}}$ and the list outputs are consistent on the event $\{S_0\in\mathcal S\}$;
- (1): the primary inclusion estimates of island $r$ are consistent on $\{W_r\ge a\}$; the pooled ones, and
  $\widehat{\mathrm{MPM}}$, on $\{\min_rW_r\ge a\}$ (all islands). This says nothing about the accuracy of the evidence;
- (3): a visiting majority $\{b_n\le\tfrac12-\epsilon\}$ gives $\widehat{\mathrm{MPM}}=\widehat{\mathrm{HPM}}=S_0$ only; $b_n\to0$ gives the inclusion estimates;
- (2): if $o_0(S_0)\to0$ in probability, everything is consistent, the evidence included, with no event to check.
With $z=S_0^{\mathcal C}$ and Theorem 3 the same holds for the pseudo-true model (the theorem is target-agnostic).

### 2.2 Proof sketch (where each row is used)

- **Stay lemma** [L-13, L-24; THM4 Lemma 3]. A round at $\varphi$ started at $z$ has a path constantly equal to $z$ with
  probability at least $1-(B+3)\{1-q_\varphi(z)\}/q_\varphi(z)$. Each step $P$ is $q_\varphi$-reversible, so
  $q_\varphi(z)P(z,y)\le q_\varphi(y)$. The $p$ Gibbs steps move to the **distinct** models $z\triangle\{j\}$, so together
  they cost one unit $\{1-q_\varphi(z)\}/q_\varphi(z)$; each of the other $B+2$ steps costs at most one unit; first-exit union bound.
- **Marks at $z$** [L-11, L-25]. $|o_j(z,1)-\mathbf 1\{j\in z\}|\le\delta_z$ for every $j$.
- **(1)** [L-12, L-14, L-15, L-22, L-23; (FK)]. Under $\bar\pi$ the state entering each measured round has law $\pi$
  (THM4 Lemma 4(a)). It differs from $z$ with probability $\delta_z$; if it equals $z$ the round leaves with probability at
  most $(B+3)\rho_z$; otherwise every mark is within $\delta_z$. So $\bar\pi(e)\le\delta_z+\pi(z)(B+3)\rho_z+\delta_z=(B+5)\delta_z$.
  (FK) with $g=e$ gives $\mathbb E_0[W_r\bar e_r]=\bar\pi(e)$. Since $\bar e_r\in[0,1]$, $\bar e_r\le W_r\bar e_r+(1-W_r)^+$. Markov for the tail.
- **(2)** (the grid-free argument of the earlier departmental draft `smcthm/DRAFT.md` §2 at 7eda85a2, re-verified by both
  authors on the final Theorem 4). Put $a_t=q_{\xi_t}(z)$, $u_t(x)=q_{\xi_t}(x)/a_t$, $\mathsf D_t=W_{(t)}/a_t$. The evidence
  recursion gives $\mathsf D_{t+1}=\mathsf D_t\,\eta_t(h_{t+1})$ with $h_{t+1}(x)=e^{\Delta_{t+1}[d(x)-d(z)]}$, and
  $u_th_{t+1}=u_{t+1}$. By (FK), $\mathbb E_0(\mathsf D_t-\mathsf D_{t+1})^+\le\sum_x\{u_t(x)-u_{t+1}(x)\}^+$. For each $x$,
  $u_t(x)=u_0(x)^{1-\xi_t}u_T(x)^{\xi_t}$ is monotone in $t$, so the drops telescope:
  $\sum_t\mathbb E_0(\mathsf D_t-\mathsf D_{t+1})^+\le\sum_{x\ne z}\{u_0(x)-u_T(x)\}^+\le o_0(z)$. With $\mathsf D_0=1/a_0$:
  $\mathbb E_0(1-W_r)^+\le a_T\{(\rho_z-o_0)^++o_0\}=\pi(z)\max\{o_0,\rho_z\}$. No $T$, no $N$, no $M_n$.
- **(3)** as in `MERGED.md` P1–P5 (first-visit domination $\delta_z\le\pi/\pi(z)$, preserved by every later kernel); the
  second claim is (FK) with $g$ = "no visit".
- **(4)** [L-26]. $\pi(z)>1/2$ makes $z$ the $\succ$-largest model; $\widehat{\mathrm{HPM}}$ is the $\succ$-largest scored model.
- **(5)** Conditioning a probability on a set of mass $\pi(\mathcal T)$ moves it by at most $1-\pi(\mathcal T)$;
  $Z^{\rm list}=Z\,\pi(\mathcal T)$. Deterministic.

### 2.3 Assumptions of Theorem T

| Item | Tag | Credibility |
|---|---|---|
| Valid data; exact arithmetic; ideal streams; exact block sampling; frozen calibration; uninterrupted run and guard | uses L-17, L-11, L-12, L-13, L-14, L-15, L-27 | passed rows (Theorem 4) |
| Multinomial resampling; independent moves; the moves; recording; scoring | uses L-22, L-23, L-24, L-25, L-26 | passed rows (Theorem 4) |
| $\Pi(z_n\mid D_n)\to1$ (only for the large-sample reading) | INPUT: conclusion of Theorem 2(b), Cor. 1, or Theorem 3 | checked with those theorems |

No NEW row, no CHANGES. The list part (5) extends the scope beyond Theorem 4's (which excludes the list outputs); it uses only L-11 and L-26.

### 2.4 What Theorem T leaves open
Whether $S_0$ is scored, and whether the shipped islands visit $S_0$. (An evidence estimate that stays away from zero
is *sufficient* for visits, not equivalent to them; the equivalent of a vanishing non-visit share is total-variation
accuracy of the particles' average law at the end of burn-in, `MERGED.md` Proposition 5.4(1).) The
shipped start law does not help in general: the measured $\pi_0(S_0)$ is $e^{-7}$ to $e^{-50}$ on shuffled columns, and
O1–O3 rule out an argument through local moves from A1–A7′ alone. The four routes address exactly these two gaps.

---

## 3. Route S: search-only (HPM route; MPM through the list outputs)

### 3.1 Statement

**Search property (SP).** $P^*(S_0\in\mathcal S)\to1$.

**Theorem S.** Assume the hypotheses of Theorem 2(b) (rows L-01 to L-07, $1\le s_0\le s$, $C_\beta>C_{\rm sel}$) and (SP).
For every calibration and all $N,R\ge1$, $T\ge1$, $L\ge0$, with probability tending to one,
$$\widehat{\mathrm{HPM}}=S_0,\qquad \max_{j}\big|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in S_0\}\big|\le1-\Pi(S_0\mid D_n),\qquad \mathrm{MPM}^{\rm list}=S_0,\qquad \Pi(S_0\mid D_n)\le\frac{Z^{\rm list}}{Z}\le1 .$$
(The two numerical inequalities hold surely on $\{S_0\in\mathcal T\}$; the two model identities also use $\Pi(S_0\mid D_n)>1/2$.) Hence the list inclusion errors and $|Z^{\rm list}/Z-1|$ are $O_P(r_n)$. **Covers:** $\widehat{\mathrm{HPM}}$, `pip_list`, `mpm_list`, `log_Z_list`, in the regime of
Theorem 2(b) and Corollary 1. **Does not cover** the primary $\widehat{\mathrm{PIP}}_j$, $\widehat{\mathrm{MPM}}$, $\hat Z$.

**When (SP) holds.**
- **SP-0 (shipped engine, no change).** If $S_0$ lies inside one block of the partition, in particular if $s_0=1$, then
  $S_0$ is a block-table model and is scored (`v3_core.cpp:374–388`; L-26). So Theorem S already holds for the unmodified
  engine in that case, for every partition and budget. This covers the equicorrelated arm.
- **SP-1 (forward path; the proposed addition).** *PathSearch$(k_n)$* is **forward least squares** (not correlation-ranked
  matching pursuit), on the standardised data, after the final islands and local searches, reading no random number:
  $F^{(0)}=\emptyset$; for $k=1,\dots,k_n$ add the predictor with the largest drop of the residual sum of squares (skip a
  predictor whose residualised column is zero); refit least squares on $F^{(k)}$; order $F^{(k)}$ by decreasing
  $|t|$-statistic and **score** its nested prefixes with the exact scorer. ($k_n=\min\{K,\lceil\log n\rceil^2\}$, say: 49 at $n=500$.)
  **Proposition SP-1.** Assume A1–A6, $1\le s_0\le s$, and
  - **A7⁺(a):** the floor of A7′(a) for every $J$ outside $S_0$ with $|J|\le k_1:=\max\{j_0,\min(p,k_{\rm fix})\}$,
    $k_{\rm fix}=\lceil(4s/\varphi^2)\log(4s^2D^2/\varphi^2)\rceil$;
  - **bounded dynamic range:** $b_{\max}\le D\,b_{\min}$ for a fixed $D$;
  - A7′(b) with $C_\beta>\max\{C_{\rm sel},C_{\rm path}(s,\varphi,D)\}$; $k_n\ge\min(K,k_{\rm fix})$ for large $n$ (for bounded $p$ the
    path runs through the whole feasible set).
  Then (SP) holds. *In the regime of Corollary 1 (fixed standardised effects, $b_{\min}\ge\underline b$) the dynamic range is
  not an assumption:* A6 and A7′(a) give $b_{\max}\le\sqrt{\bar\kappa}/\varphi$, so $D=\sqrt{\bar\kappa}/(\varphi\underline b)$.
- **SP-2 (literature variants, each replacing "bounded dynamic range").** (a) Orthogonal matching pursuit (a different
  selection rule from SP-1) with Zhang (2011, Thm 2.1): needs the sparse eigenvalue floor over **all** supports of the stated
  size, not only those containing $S_0$ (Astra's source check). (b) Square-root lasso ranking with nested prefixes, under a restricted eigenvalue condition
  RE$(s,3)$ (Bickel–Ritov–Tsybakov 2009; Belloni–Chernozhukov–Wang 2011), with a self-contained $\ell_1$ argument
  (Astra); both our designs satisfy RE through their global population floor. It needs a beta-min constant larger than
  $C_{\rm sel}$, like SP-1, so it certifies nothing at S1's multipliers. (c) A branching residual screen under a
  bounded population spectrum $\lambda_{\max}(\operatorname{Corr}x)\le\Lambda$ (Fan–Lv 2008, Condition 4): holds for S1
  ($\Lambda\le4$), **fails** for the equicorrelated arm ($\Lambda\to\infty$; there SP-0 applies).
  These are alternatives for the phase-1 provers; SP-1 is the one we propose to prove.

### 3.2 Assumptions

| Assumption | Tag | Three tests | Our designs |
|---|---|---|---|
| A1–A6, A7′(a),(b) with $C_\beta>C_{\rm sel}$ | uses L-01 to L-07 (through Theorem 2(b)) | accepted for Theorem 2 | S1: every design row holds; the beta-min constant does **not** (multiplier $<6$) at any $n$. Equicorrelated arm: holds by construction. |
| A7⁺(a): the A7′(a) floor on the wider fixed window $k_1$ | **NEW** (same form as L-07(a); L-07 itself unchanged) | *Literature:* fixed sparse or restricted eigenvalue floors on all models up to a size (items 1, 2, 4 of §13; item 3 is **not** a match, it allows shrinking eigenvalues); ours is weaker (sets containing $S_0$, fixed size). *Fundamental:* same type as the accepted L-07(a). | Both hold on every window, with $\varphi^2=0.25$ and $1-\rho_X$. |
| Bounded dynamic range $b_{\max}\le Db_{\min}$ | **NEW**; not needed under Corollary 1 | In the fixed-effect regime it is implied by L-06 and L-07(a) (no test needed). Outside it: credibility **PENDING** (no matched literature item yet; the verifier or SP-2 must close it). | S1: $D=1.5$. Equicorrelated: $D=1$. |
| $C_\beta>C_{\rm path}(s,\varphi,D)$ | uses L-07(b) (the row names only $C_\beta$; the quantifier is in the theorem) | same form as Theorem 2(b); a worst-case proof constant, not sharp | S1 below it, as it is below $C_{\rm sel}$. Fixed effects: holds from some $n$ on. |
| PathSearch | algorithm addition (scoring only) | Fundamental: a design choice we control | — |

### 3.3 Proof sketch of SP-1
Design event (A4, A7⁺(a); union over at most $p^{k_1}$ sets): sample correlation matrices of $S_0\cup J$, $|J|\le k_1$, have
$\lambda_{\min}\ge\varphi^2/2$. Noise event (A1): every single-addition noise amplitude $|h_j^\top\varepsilon|$ on these windows
($h_j$ the normalised residualised column) is at most $\tau\sigma_*$, $\tau^2=2(k_1+s+1)\log(p\sqrt n)$ (with $\log(p\sqrt n)$, so
that the bound has high probability also for bounded $p$). Let $r(F)=\|(I-P_F)\mu\|^2$ be the residual signal, $\mu$ the
centred signal. While $F\not\supseteq S_0$ inside the window: (a) $r(F)\ge(\varphi^2/2)\,n\sigma_*^2b_{\min}^2$ (floor); (b) some
missing true predictor has signal amplitude at least $\sqrt{\varphi^2r(F)/(2s)}$ (Schur complement and the floor); (c) the
selected predictor, true or not, has signal amplitude at least that minus $2\tau\sigma_*$, so it removes at least the
fraction $\varphi^2/(4s)$ of $r(F)$ once $C_{\rm path}$ is large enough. Since $r(\emptyset)\le s^2n\sigma_*^2b_{\max}^2(1+o(1))$,
(a) and (c) are incompatible after $k_{\rm fix}$ steps: $F^{(k)}\supseteq S_0$ for some $k\le k_{\rm fix}$. On that $F^{(k)}$ the
true $|t|$-statistics (common residual scale) exceed every null one (beta-min against $\tau$), so the prefix of length
$s_0$ is $S_0$: scored. Only fixed-size windows are used; the selected predictor may be any of the $p$, and the new set
stays in the window. A6 enters through $r(\emptyset)$ under fixed effects; A5 only through Theorem 2. Theorem T(4),(5) then
give Theorem S. (Sketch verified by Astra for forward least squares; constants not line-checked.)

### 3.4 Engine change
**None to the sampler.** PathSearch is one more search of the kind the engine already runs after the islands (final
local search, LS0): it reads no uniform, alters no particle, weight, recording or evidence factor, and only offers models
to the ledger. Cost: $k_n$ scans of the $p$ columns, $O(k_nnp)$ with the residualised columns (or their norms) updated
step by step, plus $k_n$ refits and at most $k_n(k_n+1)/2$ new prefix scores; at $p=10^6$, $n=500$, $k_n=49$ about
$2.5\times10^{10}$ flops and at most 1,225 scores, below $10^{-4}$ of a run (estimate, not measured). Risk: low (a
deterministic routine; memory for the residualised columns at $p=10^6$ must be handled blockwise).

### 3.5 Ramifications
- **Theorem 4: none.** L-26 already allows "search models" in the scored set, L-15 and L-27 already speak of searches.
  Part 4's bound stays valid. Only the code-conformance note is re-read at the new tag (the search hook).
- **Theorems 1–3: none.**
- **Simulations.** Primary outputs are bit-identical (no variate is read). $\widehat{\mathrm{HPM}}$ and the list fields can
  change; they are recomputed by post-processing: the deterministic search on the regenerated data, merged with the stored
  top store. No sampler rerun for S1/S2. For the 1M runs the same standalone search applies.

---

## 4. Route C: certificate (checks on the outputs; sampler unchanged)

### 4.1 Statements

**Check (AG), agreement.** $\widehat{\mathrm{MPM}}=\widehat{\mathrm{HPM}}$; quantitative form
$\hat D:=\max_j|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in\widehat{\mathrm{HPM}}\}|\le t$. Both are read off the outputs.

**Theorem C1 (soundness of the agreement check).** Under the hypotheses of Theorem S, for every calibration, all
$N,R,T,L$, and every sequence $t_n\ge0$:
$$P^*\big(\widehat{\mathrm{MPM}}=\widehat{\mathrm{HPM}},\ \widehat{\mathrm{MPM}}\ne S_0\big)\to0,\qquad P^*\Big(\hat D\le t_n,\ \max_j\big|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}\big|>t_n\Big)\to0 .$$
*Proof.* On $\{\widehat{\mathrm{HPM}}=S_0\}$ both events are empty. $\square$ **Covers** primary $\widehat{\mathrm{PIP}}$, $\widehat{\mathrm{MPM}}$,
$\widehat{\mathrm{HPM}}$ **on runs that pass**. It does not say that a run passes.

**Check (EV), the shipped evidence.** $|\hat Z/\gamma(\widehat{\mathrm{HPM}})-1|\le t$. On $\{\widehat{\mathrm{HPM}}=S_0\}$,
$\hat Z/Z=\pi(S_0)\,\hat Z/\gamma(S_0)$, so a pass gives $|\hat Z/Z-1|\le t+\delta_{S_0}$. Hence, under the same hypotheses,
$P^*\big(|\hat Z/\gamma(\widehat{\mathrm{HPM}})-1|\le t_n,\ |\hat Z/Z-1|>t_n+K r_n\big)$ is small for large $K$ and $n$: the primary
evidence is certified on runs that pass (Astra). This is two-sided and separate from the one-sided ratio $\hat\rho_r$ below.

**Check (H), a certificate for the best model that needs no search theorem.** Freeze one candidate $\hat S$: the best
scored model at the end of the run. Fix a cap $u$ (e.g. 16). Score every single addition $\hat S\cup\{j\}$ and every subset
of $\hat S$, and compare with the total order $\succ$ (ties included). (H1) $|\hat S|\le u$. (H2) *Add-stationary:* no
feasible $\hat S\cup\{j\}$ is $\succ$-better than $\hat S$. (H3) *Best of its subsets:* no subset of $\hat S$ is $\succ$-better
than $\hat S$. The check is done once ($p+2^{|\hat S|}$ scores); if a better model turns up, the check **fails** (the better
model is still offered to the ledger). On a pass, $\widehat{\mathrm{HPM}}=\hat S$.

**Theorem C2.** Assume A1–A6, $1\le s_0\le s$, A7′(a) on the window $\max\{j_0,u\}$, and A7′(b) with
$C_\beta>\max\{C_{\rm sel},C_{\rm cert}(s,u)/\varphi\}$ for a constant $C_{\rm cert}$ (the sketch gives any
$C_{\rm cert}>\sqrt{2(u+s+1)}+2$; not line-checked). Then, with **no** search property assumed,
$P^*\big(\text{(H1)–(H3) hold},\ \widehat{\mathrm{HPM}}\ne S_0\big)\to0$. Conversely, if $\hat S=S_0$ and $s_0\le u$, the check passes
with probability tending to one. Hence Theorem C1 holds with "(H1)–(H3) and" added to each event, without (SP).

**Diagnostics that explain a pass (from Theorem T; reported, not assumed).** On $\{\widehat{\mathrm{HPM}}=S_0\}$ the
observable ratio $\hat\rho_r:=\hat Z_r/\gamma(\widehat{\mathrm{HPM}})$ equals $W_r/\pi(S_0)$. So, by T(1), for fixed $a,\theta>0$:
$P^*(\widehat{\mathrm{HPM}}=S_0,\ \min_r\hat\rho_r\ge a,\ D>\theta)\to0$ (the conditional bound is
$(B+5)\delta/\{a(1-\delta)\theta\}$, with no independence between islands). By T(3),
$P^*(b_n\le\tfrac12-\epsilon,\ \widehat{\mathrm{MPM}}\neq S_0)\to0$. Evidence that does not collapse, or a visiting majority, is *why* a run passes (AG).
If $S_0$ was never scored, $\hat\rho_r$ says nothing: a run stuck in a local region can have $\hat Z_r\approx\gamma(\widehat{\mathrm{HPM}})\ll Z$.
That is why (i) "$S_0$ is scored" must come from the search or from (H), never from the evidence.
Statements about islands are for all islands of a run, or for a fixed number of them; picking one certified island
out of a growing number is not covered.

### 4.2 Assumptions

| Assumption | Tag | Three tests | Our designs |
|---|---|---|---|
| Theorem C1: those of Theorem S | as §3.2 | as §3.2 | as §3.2 |
| Theorem C2: A7′(a) on $\max\{j_0,u\}$ | **NEW** only if $u>j_0$ (same form as L-07(a)) | as A7⁺(a) | hold on every window |
| Theorem C2: $C_\beta>C_{\rm cert}/\varphi$ | uses L-07(b) | same form; $C_{\rm cert}/\varphi<C_{\rm sel}$ whenever $\varphi\ge C_{\rm cert}/C_{\rm sel}$ (about $0.09$ at $u=16$, $s=10$), so usually **no strengthening** | S1 below $C_{\rm sel}$ in any case |
| The checks | observed on the run | not assumptions | — |

No empirical premise: the frequency of a pass is an outcome, reported per cell.

### 4.3 Proof sketch of Theorem C2
**Lemma C.** With probability tending to one, every $S$ with $|S\setminus S_0|\le u$ and $S\not\supseteq S_0$ has a
$j\in S_0\setminus S$ with $\gamma(S\cup\{j\})>\gamma(S)$. On the window $S\cup S_0$ the best missing true predictor has
signal amplitude at least $(1-o(1))\varphi^2\sqrt n\,\sigma_*b_{\min}$ (as in §3.3; hence the factor $\varphi^2b_{\min}$); the
noise amplitude is at most $\sigma_*\sqrt{2(u+s+1)\log(p\sqrt n)}$, uniformly on the window. *Link to the exact score.* In
noise units the residual sum of squares of $S$ is at most $n+r(S)/\sigma_*^2+o(n)$ (A6 and Gaussian control of the
cross terms). If $r(S)\le n\sigma_*^2$ the gain of the **fit factor** $(2b_0+Q_S)^{-\nu}$, in logs, is at least
$\{\tfrac14(C_{\rm cert}-\sqrt{2(u+s+1)})^2-o(1)\}\log(p\sqrt n)$; if $r(S)>n\sigma_*^2$ it is of order $n$. This is before the
price of the addition (size prior and determinant term) is subtracted. The method's $Q_S$
differs from the least-squares residual by $O(1)$ on these windows (Gram eigenvalues of order $n$), and
$\det(I+G_S)/\det H_S=(n+1)^{-|S|}(1+O(1/n))$, so the price of one addition is $\log(2p)+\tfrac12\log(n+1)+O(1)$. The margin
is positive for $C_{\rm cert}>\sqrt{2(u+s+1)}+2$ and large $n$ (Astra's check of the sketch).
*Then:* (H1)+(H2) and Lemma C give $\hat S\supseteq S_0$; with probability tending to one $S_0$ is the $\succ$-largest model
(Theorem 2(b)), and it is a subset of $\hat S$, so (H3) forces $\hat S=S_0$. *Why all subsets:* at the pair trap
$S_0\cup\{j,k\}$ of O2 no single deletion need be favourable.

### 4.4 Engine change
**None to the sampler.** (AG) and $\hat\rho_r$ are computed from existing outputs (`mpm`, `hpm`, `pip_primary`,
$\log\hat Z_r$, the best score). Check (H) is a new scoring-only step, run once on the frozen candidate after all searches:
$p$ additions (the final local search already scores them when it ends with `no_improvement` at that model,
`v3_engine.h:370–419`) and at most $2^{u}\le65{,}536$ subsets. No loop.

### 4.5 Ramifications
Theorem 4: **none** (scoring only; reads no variate). Theorems 1–3: none. Simulations: (AG) and $\hat\rho_r$ for all
stored fits by post-processing; (H3) by a standalone pass on the regenerated data. No sampler rerun.

---

## 5. Route V: visit condition (the round-1 proposal of `dept/theory-t5`, d529b1a8)

### 5.1 Statement
Theorem T(3),(4) is that proposal's Theorem 5(a),(b): $D_n\le b_n+U_n$, $U_n=o_P(1)$ under concentration;
$P^*(b_n\le\tfrac12-\epsilon,\ \widehat{\mathrm{MPM}}\ne z_n)\to0$; $P^*(z_n\text{ scored},\ \widehat{\mathrm{HPM}}\ne z_n)\to0$.
Its corollaries add two conditions on the sampler at its shipped budgets:
- **(V½)** $P^*(C_n,\ b_n>\tfrac12-\epsilon)\to0$ for a fixed $\epsilon$ $\Rightarrow$ reported median and best model equal $z_n$;
- **(V0)** $P^*(C_n,\ b_n>\varepsilon)\to0$ for every $\varepsilon$ $\Rightarrow$ $D_n\to0$.
**Covers** primary $\widehat{\mathrm{PIP}}$, $\widehat{\mathrm{MPM}}$, $\widehat{\mathrm{HPM}}$, for $S_0$ and for $S_0^{\mathcal C}$.
Both authors re-verified the statement and Proposition 5.4 (total variation; evidence; many particles). Corrections:
ledger tags must use the current rows (L-16, L-18 to L-21 were removed; independence is the optional clause of L-12);
in 5.4(2) "the evidence does not collapse" must mean a tight lower tail,
$\lim_{a\downarrow0}\limsup_nP^*(W_r<a)=0$; bounds on reported quantities are joint with completion, not conditional on it.

### 5.2 Assumptions
(V½), (V0): **NEW, Empirical** (gates E1, E2a, E2b of `MERGED.md` §5; 550 fits; batch A complete). No published theorem
gives them for this sampler. Proved sufficient conditions, from Theorem T: $o_0(z_n)\to0$ (T(2)); a tight lower tail of
$W_r$ (T(1)); $T_n(M_n-1)=o_P(N_n)$ (Theorem 4). Designs: the equicorrelated arm is inside Theorem 2(b); S1 is below its constant.

### 5.3 Engine change, ramifications
Sampler untouched; an output-neutral logger (built on `dept/theory-t5-exp`; its run log records the fixture test and the
bit-identity test passed for the $p=10^3$ cases and batch A complete; the other cases and the gates are still pending).
Theorem 4: none. Stored fits made without the logger have no $b_n$; they would need replays.

### 5.4 Position in the unified proposal
With S and C in place, (V½) and (V0) need not be assumptions of any theorem. The measured $b_n$ becomes the reported
evidence on **how often** the certificate passes and why. If the owner prefers a corollary with an unconditional
conclusion for the shipped sampler, (V½) is the weakest premise known, and it stays empirical.

---

## 6. Route A: anchored (engine options; each one separate)

All options take an **anchor** $\hat A$: the best model scored **before the final streams are read** (PathSearch run in
the calibration, a function of the data only; L-14). They need the search property for that frozen set,
**(SP$_{\rm pre}$):** $P^*(S_0\text{ is scored before the final run})\to1$, which SP-0, SP-1 or SP-2 give when the search is
executed there. (SP) for the run's whole scored set would not be enough. Under Theorem 2(b)'s hypotheses and
(SP$_{\rm pre}$), $P^*(\hat A=S_0)\to1$. Options A-tan, A-mix (with
$\eta_n\to0$) and A-ins then make all primary outputs and the evidence consistent, **for every $N,R\ge1$, $T\ge1$, $L\ge0$
and every grid**. Option A-isl proves less (§6.4). The Theorem 4 grading asked by the owner's addendum is in §10.

### 6.1 A-tan: tangent start law (anchored block tables)
**Change.** Replace the tables $r_b(U)=\mathrm{BF}(U)$ by $r^{\hat A}_b(U)=\gamma\big((\hat A\setminus C_b)\cup U\big)/\gamma(\hat A)$,
with size weights $\equiv1$: $\pi_0^{\hat A}(S)\propto\prod_br_b^{\hat A}(S\cap C_b)$, the product of the exact block
conditionals at the anchor. The backward sampler and the form of the moves are unchanged; $\gamma_0$, $d$, the initial
evidence scale and every temperature-dependent move probability are recomputed from the new tables.
**Feasibility (F):** $|\hat A|-|\hat A\cap C_b|+\min(|C_b|,K)\le K$ for every $b$ (positive start law on $\Omega$). With bounded
blocks and fixed $s$, (F) holds for all large $n$ on $\{\hat A=S_0\}$. If (F) fails the engine falls back to the shipped law,
and nothing below is claimed for that run.
**Lemma (tangent mass; any data, any partition, under (F)).** $\pi_0^{\hat A}(\hat A)\ge\exp(-\rho_{\hat A})$, so $o_0(\hat A)\le e^{\rho_{\hat A}}-1$.
*Proof.* The total weight relative to $\hat A$ is at most $\prod_b(1+\epsilon_b)\le e^{\sum_b\epsilon_b}$, and $\sum_b\epsilon_b$ is the
posterior mass of the single-block changes of $\hat A$ (distinct models) over $\pi(\hat A)$. $\square$
**Theorem A-tan.** For every valid data set and anchor with (F) and $\rho_{\hat A}\le1$:
$$\mathbb E_0D_r\le(B+5)\delta_{\hat A}+2\rho_{\hat A},\qquad \mathbb E_0|W_r-1|\le4\rho_{\hat A},\qquad \hat A\in\mathcal S .$$
Under Theorem 2(b)'s hypotheses and (SP$_{\rm pre}$): $\max_j|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in S_0\}|=O_P(r_n)$, $|\hat Z/Z-1|=O_P(r_n)$,
$P^*(\widehat{\mathrm{MPM}}=\widehat{\mathrm{HPM}}=S_0)\to1$. *Proof:* Theorem T(1),(2) with the lemma.
**Cost.** Same number of table entries; each scores a model with up to $|\hat A|$ more predictors (estimate, not measured:
2–6 times the table time). The search moves into the calibration. Side effect: the **lower bound** on the start mass of the
anchor does not depend on the column order or the partition ($\ge0.18$ at $\Pi(S_0\mid D_n)=0.37$, against the measured
$e^{-7}$ to $e^{-50}$ for the shipped law); the start law itself still depends on the partition. Risk: moderate (table builder, feasibility domain).

### 6.2 A-mix: atom-dominant mixture start law
**Change.** $\pi_0'=(1-\eta_n)\,\delta_{\hat A}+\eta_n\,\pi_0$ with a small defensive weight $\eta_n\to0$ (e.g. $\eta_n=r_n$);
start draws and independence proposals from $\pi_0'$. The tables are unchanged, but $\log\gamma_0$, the discrepancy
$d'=\log(\gamma/\pi_0')+\text{const}$, the initial evidence scale, and every intermediate target and move probability
(Gibbs odds, swap ratios, independence acceptance) are recomputed with $\pi_0'$. Needs $0<\eta_n<1$ (full support).
**Theorem A-mix.** $o_0(\hat A)\le\eta_n/(1-\eta_n)$, so for every valid data set
$\mathbb E_0D_r\le(B+5)\delta_{\hat A}+\max\{\eta_n/(1-\eta_n),\rho_{\hat A}\}$ and $\mathbb E_0|W_r-1|\le2\max\{\cdot\}$; same
large-sample conclusions, at rate $\max\{\eta_n,r_n\}$. *Fixed weight variant* (constant atom weight $1-\eta$): with
$a_t=q_{\xi_t}(\hat A)$, $F_0$ the start share at $\hat A$ and $o_1=(1-a_1)/a_1$,
$\mathbb E_0(1-W_r)^+\le(1-a_T)+a_T\,\mathbb E_0(1-F_0/a_0)^++a_T\,o_1$ (drop the last term if $T=1$), and
$o_1\le o_0^{1-\xi_1}\rho_{\hat A}^{\xi_1}$ (Hölder). So it needs $N\to\infty$ and a first tempering step with
$\xi_1\log(1/r_n)\to\infty$, with no condition on the later stages (Astra). A grid rule can be made to satisfy this; a rule
that takes a small first step does not. **Cost.** A few lines; a tuning sequence $\eta_n$. Risk: at
finite $n$ the population starts almost entirely at one model; the rare defensive particles carry very large weights.

### 6.3 A-ins: exact-weight insertion at the last resampling
**Change.** Start law, grid, stages $1,\dots,T-1$ and all moves as shipped. At stage $T$, before resampling, the
unnormalised particle measure $H=\hat Z_{(T-1)}N^{-1}\sum_iG_T(X^i_{T-1})\delta_{X^i_{T-1}}$ is replaced by
$H^\dagger=\gamma(\hat A)\,\delta_{\hat A}+H|_{\Omega\setminus\{\hat A\}}$: every particle at $\hat A$ is removed and the exact
mass of $\hat A$ is inserted once. The island reports $\hat Z^\dagger_r=H^\dagger(1)$ and draws its $N$ parents from $H^\dagger/H^\dagger(1)$.
**Theorem A-ins.** For every valid data set, every frozen calibration and anchor, all $N,R,T,L$:
$\mathbb E_0\hat Z^\dagger_r=Z$, $\mathbb E_0[\hat Z^\dagger_r\widehat{\mathrm{PIP}}{}^\dagger_{r,j}]=Z\,\mathrm{PIP}_j$, $W^\dagger_r\ge\pi(\hat A)$ surely,
$$\mathbb E_0|W^\dagger_r-1|\le2\delta_{\hat A},\qquad \mathbb E_0D^\dagger_r\le(B+6)\,\delta_{\hat A},\qquad \mathbb E_0\big[\eta_T(g)\big]\le\frac{\bar\pi(g)}{\pi(\hat A)}\ \text{ for every }g\ge0 .$$
Under Theorem 2(b)'s hypotheses and (SP$_{\rm pre}$): the same large-sample conclusions as A-tan, **with one particle and one island if desired**.
*Proof.* $\mathbb E_0H=Z\pi$ as measures (FK at stage $T-1$ with the weight $G_T$), so $\mathbb E_0H^\dagger=Z\pi$ for a frozen
anchor; $W^\dagger_r=\pi(\hat A)+H(\hat A^c)/Z$ with $\mathbb E_0H(\hat A^c)/Z=\delta_{\hat A}$; the terminal rounds are
unchanged, so $\mathbb E_0[W^\dagger_r\bar e_r]=\bar\pi(e)\le(B+5)\delta_{\hat A}$, and $\bar e_r\le W^\dagger_r\bar e_r+(1-W^\dagger_r)^+$. $\square$
The last display is non-asymptotic: whatever is negligible under the posterior is negligible in the report, with constant
$1/\pi(\hat A)$ in place of $M_n$. **Cost.** One comparison per parent, one extra resampling category, one score.
Risks: units (absolute mass $\gamma(\hat A)$ against Bayes-factor scale); at finite $n$ the report is pulled towards the
anchor when the particle estimate of the remaining mass is too small. *Extension:* insert a frozen list of models
(constant $1/\pi(\text{list})$), which is the list estimate completed by the particles.

### 6.4 A-isl: one extra atom island, evidence-weighted pooling
**Change.** Add one one-stage island whose start law is $\eta_a\delta_{\hat A}+(1-\eta_a)\pi_0$, $0<\eta_a<1$; pool islands with
weights $\hat Z_r$. The shipped islands stay bit-identical. **Proves** (any data): for a common functional $h$,
$\mathbb P_0(\hat h^w>\theta)\le e^{-N\eta_a/8}+2\sum_r\pi\mathbf K^{(r)}_T(h)\big/\{\pi(\hat A)\theta\}$ (islands with
different proposals have different terminal laws; Astra's correction). So, when $N\eta_a\to\infty$ and $R\,r_n\to0$, the
**evidence-weighted** inclusion estimates and their median model are consistent; the search gives $\widehat{\mathrm{HPM}}$.
**Does not prove** consistency of the plain pooled $\widehat{\mathrm{PIP}}_j$, nor of the pooled evidence (a shipped island's
$W_r$ can still collapse). **Dominated** by A-ins in strength, and it changes the reported estimator.
Its one advantage: additive, no rerun of the shipped islands.

### 6.5 Assumptions of route A
Those of Theorem 2(b) and (SP$_{\rm pre}$) (so that the anchor is $S_0$), nothing else on the data. The option itself is a design choice (Fundamental: an
algorithm we control) and changes the ledger rows listed in §10. No empirical premise.

---

## 7. Hybrids

- **H1 = S + C (+ V as measurement). Engine untouched.** One theorem: Theorem T; Theorem S for
  $\widehat{\mathrm{HPM}}$ and the list outputs; Theorem C1 for the primary outputs on checked runs; Theorem C2 as the
  fallback when a prover does not want (SP). The running visit grid reports the pass frequencies.
- **H2 = S + one of A-tan, A-mix, A-ins.** Unconditional for every primary output and the evidence. Needs the Theorem 4
  update of §10 and new runs. (S + A-isl covers only the evidence-weighted inclusion estimates.)
- **Zero-change corner.** If $S_0$ lies in one block (e.g. $s_0=1$), S and C hold for the unmodified engine.

---

## 8. Examined and not proposed

- **NEON, Candidate 2 (mixing on a truncated space, new swap kernel).** Rejected. The drift lemmas fail under a
  random-order sweep (the best missing predictor changes before its label is visited; swaps and independence moves
  introduce new deletable coordinates; the $1/d!$ ordering argument ignores interleaved additions). It also changes the
  target (cap $K$), which would reopen Theorems 1–3.
- **NEON, Candidate 3 (shipped start law concentrates under small coherence).** Not proved; regime (ii) fails as stated.
  Astra's counterexample: independent Gaussian columns, singleton blocks, $p=n$, $S_0=\{1,2\}$, $\beta_1=H$ large and
  fixed, $\beta_2$ at the threshold scale: the marginal Bayes factor of predictor 2 uses the response variance $1+H^2$, and
  $\pi_0(\{1,2\})/\pi_0(\{1\})\to0$ although A6 and Theorem 2(b) hold. The start form T(2) is the correct general statement:
  if $o_0(S_0)\to0$ the shipped sampler is consistent; that holds only in restricted designs (e.g. singleton blocks with
  actives independent of nulls and detectable marginal signals; Astra's Candidate 3), not in S1.
- **NEON, Candidate 1 (block $C_1$ from a screening rule, fixed-weight mixture).** Its Lemmas 1.2, 1.3 and (H) are
  correct; its screening step is not as cited. Subsumed by A-mix (fixed-weight variant) with the grid condition stated there.
- **Enumerating all models of size at most $s$** ($O(p^s)$ scores): correct, impractical.
- **Theorem 4 with $N\to\infty$:** needs $N\gg M_n$; not our regime.

---

## 9. Consistency with O1–O3 and the measured facts
No route asks local moves to **find** $S_0$ (O1), or a particle to leave a trap (O2: trapped particles are counted
through the posterior mass of the trap; the certificate uses all subsets, not single deletions), or uses marks away from
$S_0$ (O3). Start mass $e^{-7}$–$e^{-50}$ and $M_n\approx2.5\times10^9$: never used. $\Pi(S_0\mid D_n)\approx0.06$–$0.6$: all
bounds are uninformative at these sizes, by design of an asymptotic statement. Recovery 92–98% at $u\ge2$ is the rate of
exact recovery of the true model; it is **not** a measured pass frequency of (AG). The agreement and (H) pass
frequencies have to be measured separately (post-processing of stored fits), and route C reports them instead of assuming them.

---

## 10. Ramifications

### 10.1 Theorem 4 update, graded (owner's addendum)

| Route | (a) Grade | (b) Parts, lemmas, rows affected | (c) Effort | (d) New or changed assumptions | (e) Code, validation, reruns |
|---|---|---|---|---|---|
| S, C, V | **none** | none; conformance note of L-26, L-27 re-read at the new tag (search hook; logger) | 0 rounds | none in Theorem 4 | scoring-only routines; primary outputs bit-identical; no sampler rerun; post-processing of stored fits |
| A-tan | **local** | §1.1 and §1.3 (tables, $\gamma_0$, $d$, $M_n$ redefined at the anchor; size weights 1); §3.1 Lemma P (positivity needs (F)); §3.2 Lemma 0 (restated for the new tables); §2.2 (M2), (C4) (draw lists and count); §3.3 Lemma 1(c) and §3.4 Lemma 2 (P1)–(P3) re-read (exact, fresh, independent start and proposal draws); §3.5 Lemma 3 unchanged in form. Parts 1–3 and 5 keep their wording with the new $\pi_0$ (they rest on (P1), (P2) and invariance); part 4 (§3.10) keeps its wording through (P3) and the scoring row. Rows: L-13 and L-14 texts CHANGE (anchor and anchored tables among the frozen data-dependent objects); L-24, L-26 unchanged; code conformance of the changed rows re-confirmed | phase 1: 1 round; phase 2: 1–2 rounds; 4–6 days | none on the data; changed rows by Route F (design) | table builder, feasibility, search inside calibration; unit test of Lemma 0 by enumeration (sampled start frequencies against exact $\pi_0^{\hat A}$); **full rerun** of S1/S2; 1M engine: separate port and conformance |
| A-mix | **local** | §1.1 ($\pi_0'$, $d'$, $M_n'$; $M_n'\le M_n/\eta_n$ is the worst-case replacement in the formulas, not a uniform loss: $M_n'$ can also be smaller); §3.1 Lemma P; §3.2 Lemma 0 (one more draw: the atom branch); §2.2 (C4); Lemma 1(c), Lemma 2 (P1)–(P3) re-read; Lemma 3 same form. Rows: L-13, L-14 CHANGE | phase 1: 1 round; phase 2: 1 round; 2–4 days | none on the data; $\eta_n$ a frozen setting | a few lines; validation: sampled mixture frequencies against enumeration, detailed balance of every step at each $q_t$, evidence units at $T=1$; **full rerun** of S1/S2; 1M port and conformance |
| A-ins | **substantial** | Statement: sampler step 2 at $t=T$, definition of $\hat Z_r$. Part 1: mean identities survive, **$0<W\le M_n$ fails**. Part 2: $V$ is no longer a bound (Astra: $T=1$, $\pi_0=\pi$ gives $M_n=1$, $V=0$ but $\operatorname{Var}W^\dagger=\pi(\hat A)\{1-\pi(\hat A)\}/N$); all tails re-derived. Part 3 constants; Part 5(a) rates and 5(d) covariance; worst-case paragraph. Lemma 2 (P2 at $t=T$), Lemmas 5–6 at $s=T$, Lemmas 8–10, Lemma 11, §3.13 moment forms. Part 4 survives. Rows: L-22 CHANGES (last-stage evidence factor and ancestor law); L-14 CHANGES (anchor frozen) | phase 1: 1–2 rounds; phase 2: 2–3 rounds; 7–10 days | none on the data; changed rows by Route F | about 50 lines in the island loop; exactness test by enumerating small samplers (as in Theorem 4's check script); **full rerun** of S1/S2; 1M port |
| A-isl | **substantial** (pooled statements) | Island-level parts 1–3 hold island by island (the atom island is inside the class of §3.14, with its own $T=1$, start law and $M_n$). Everything pooled changes: the run mixes islands with different $T$, start laws and $M_n$, so the pooled bound $W\le M_n$ and variance of parts 1–2, the pooled bounds of part 3, the draw count of part 4 and the joint limit of part 5(d) are restated; the $\hat Z_r$-weighted inclusion estimate is a new ratio estimator with its own bounds. Rows: L-13, L-14 CHANGE for the extra island; the reported pooled estimate is redefined | phase 1: 1–2 rounds; phase 2: 2 rounds; 6–8 days | none on the data | extra island and pooling code; shipped islands bit-identical, so **no rerun** of shipped outputs; the atom island is run for every stored fit, and the weighted outputs need the per-island $\hat Z_r$ and $\widehat{\mathrm{PIP}}_{r,j}$ to have been archived; validation by recomputing the pooled outputs on tiny problems with a known posterior |

Scope note for column (e): Theorem 4 is about the reference engine v3.1.1 and explicitly excludes the separate 1M
implementation. The standalone search can be applied to stored 1M data, but that does not put the 1M sampler under the
reference theorem; any claim for a changed 1M sampler needs its own port and conformance.

### 10.2 Theorems 1–3
None for any proposed route: the posterior, the model space and rows L-01 to L-10 are untouched. The NEW items A7⁺(a)
and bounded dynamic range are assumptions of Theorem 5 only.

### 10.3 Simulations
S, C: no sampler rerun (post-processing of stored fits; the agreement and (H) pass frequencies are new numbers to
compute). V: the 550-fit grid as planned; fits stored without the logger cannot supply $b_n$ without replays.
A-tan, A-mix, A-ins: every primary output changes, so S1/S2 are rerun and the 1M engine needs its own port and
validation. A-isl: shipped outputs stand; one extra island per fit.

---

## 11. Gain versus cost

| Route | What it proves | Defensibility | Theory cost | Code cost | Simulation cost |
|---|---|---|---|---|---|
| Theorem T | the transfer inequalities, any data | no new assumption | 3–4 days (visit form drafted; start form re-verified) | none | none |
| S | $\widehat{\mathrm{HPM}}$, list PIPs, list MPM, list evidence: unconditional | A7⁺(a): literature-type, holds in our designs. Dynamic range: free under Corollary 1, otherwise credibility pending. Larger proof constant | SP-1: 5–7 days | PathSearch, scoring only | post-processing |
| C | primary PIPs, MPM and evidence **on checked runs**; best model without (SP) via (H) | no empirical premise; C2 needs almost nothing beyond Theorem 2(b) | Lemma C: 4–6 days; C1: immediate | check (H): $p+2^u$ scores, scoring only | post-processing |
| V | meaning and measurement of "the particles found the model" | (V½), (V0) empirical | written (round 1) | logger (built) | grid running |
| A-tan | everything, unconditional; a start-mass lower bound free of the column order | design choice | 2–3 days + Theorem 4 local (4–6 days) | moderate | full rerun + 1M port |
| A-mix | everything, unconditional | design choice; a tuning sequence | 1–2 days + Theorem 4 local (2–4 days) | small | full rerun + 1M port |
| A-ins | everything, unconditional, any budget; non-asymptotic constant $1/\pi(\hat A)$ | design choice | 2–3 days + Theorem 4 substantial (7–10 days) | small | full rerun + 1M port |

---

## 12. Recommendation

1. **Adopt H1 = Theorem T + S + C as Theorem 5.** Engine untouched; no empirical premise; Theorem 4 untouched.
   - Headline: under Theorem 2(b)'s hypotheses and (SP), the reported best model is $S_0$, and the list inclusion
     probabilities, list median model and list evidence are consistent at rate $r_n$, for every $N,R,T,L$.
   - For the primary inclusion probabilities and median model: Theorem T (error at most $(B+5)\delta$ plus the evidence
     shortfall; at most the non-visit share plus $o_P(1)$) and Theorem C1 (a run whose primary and search-based outputs
     agree is right, with probability tending to one).
   - (SP): prove SP-1 (forward path) in Corollary 1's regime first, where it needs only the wider window A7⁺(a); state
     SP-0 for one-block truths; keep Theorem C2 as the version with no search assumption.
2. **Keep V as measurement, not as an assumption.** Let the 550-fit grid finish; report $b_n$, (AG) and $\hat\rho_r$ per cell.
3. **Engine options: the owner's decision, not needed for 1–2.** If the primary outputs must be covered unconditionally:
   A-tan first (Theorem 4 update local; no tuning weight; a start-mass lower bound that does not depend on the column order); A-ins if the
   strongest statement is wanted (any budget, evidence included) and a substantial Theorem 4 update is acceptable.
   A-mix is the cheapest but statistically the crudest. A-isl is dominated.
4. **Owner decisions needed:** (i) whether the list outputs may carry the unconditional MPM statement; (ii) whether
   PathSearch and the subset closure may be added as scoring-only steps; (iii) whether to open an engine option at all.

---

## 13. Literature items for the verifier (all unverified; exact item to check)

1. T. Zhang (2011), "Sparse recovery with orthogonal matching pursuit under RIP", *IEEE Trans. Inform. Theory* 57(9),
   6215–6221, DOI 10.1109/TIT.2011.2162263. Check: Theorem 2.1 and its eq. (5) (numbering of the author manuscript;
   "II.1" in the journal): the sparse eigenvalue $\rho_-(s)$ is over **all** $s$-sparse supports; the number of steps and the
   $\ell_2$ bound. Used for: SP-2(a); as form-and-strength backing of A7⁺(a).
2. Y. Yang, M. J. Wainwright, M. I. Jordan (2016), "On the computational complexity of high-dimensional Bayesian variable
   selection", *Ann. Statist.* 44(6), 2497–2532, DOI 10.1214/15-AOS1417. Check: Assumption B (lower restricted eigenvalue
   on models up to a size cap) and the beta-min condition (8), p. 2506. Used for: backing of A7⁺(a), of the beta-min form.
3. N. N. Narisetty, X. He (2014), "Bayesian variable selection with shrinking and diffusing priors", *Ann. Statist.* 42(2),
   789–817, DOI 10.1214/14-AOS1207. Check: Condition 4.5. Astra's reading: it allows the nonzero eigenvalues to shrink, and
   the article contrasts it with a fixed floor; so it is **context only, not a match** for A7⁺(a). The verifier confirms or corrects.
4. Q. Song, F. Liang (2023), "Nearly optimal Bayesian shrinkage for high-dimensional regression", *Sci. China Math.* 66,
   409–442, DOI 10.1007/s11425-020-1912-6. Check: condition A1(3). Backing of A7⁺(a).
5. P. J. Bickel, Y. Ritov, A. B. Tsybakov (2009), "Simultaneous analysis of Lasso and Dantzig selector", *Ann. Statist.*
   37(4), 1705–1732, DOI 10.1214/08-AOS620. Check: Assumption RE$(s,c_0)$, §3, pp. 1710–1711. Used for: SP-2(b).
6. A. Belloni, V. Chernozhukov, L. Wang (2011), "Square-root lasso: pivotal recovery of sparse signals via conic
   programming", *Biometrika* 98(4), 791–806, DOI 10.1093/biomet/asr043. Check: Theorem 1 and its penalty level. SP-2(b).
7. J. Fan, J. Lv (2008), "Sure independence screening for ultrahigh dimensional feature space", *J. R. Stat. Soc. B*
   70(5), 849–911, DOI 10.1111/j.1467-9868.2008.00674.x. Check: Condition 4 with $\tau=0$ (bounded spectrum). SP-2(c).
8. J. Fan, R. Song (2010), "Sure independence screening in generalized linear models with NP-dimensionality", *Ann.
   Statist.* 38(6), 3567–3604, DOI 10.1214/10-AOS798. Check: Corollary 1 (partial orthogonality) and Theorem 3. Used only
   for the remark of §8 on restricted designs.
9. C. Vergé, C. Dubarry, P. Del Moral, E. Moulines (2015), "On parallel implementation of sequential Monte Carlo
   methods: the island particle model", *Stat. Comput.* 25(2), 243–260, DOI 10.1007/s11222-013-9429-x. Check: evidence-weighted
   pooling of islands. Used only for A-isl.
10. C. J. Clopper, E. S. Pearson (1934), *Biometrika* 26(4), 404–413, DOI 10.1093/biomet/26.4.404 (interval method of route V's gates).

No literature item is needed for Theorem T, Theorem C1 or route A: they rest on Theorem 4's lemmas and elementary inequalities.
DOIs were written by the authors and must be confirmed by the verifier.

---

## 14. Disputed points
**None.** Co-author sign-off (Astra, 2026-12-05, on the finalized file): "AGREE. I verified the revised proposal,
including SP-1, the certificate, the anchored bounds, and the Theorem 4 update grades. No points remain disputed at the
proposal stage." Confirmed in Astra's closing message: "AGREE. I verified the corrected final round-1 PROPOSAL.md,
including the list evidence lower bound, frozen-pilot assumption, repaired LaTeX, and route-by-route Theorem 4 grading.
No disputed points at proposal stage."

Edits made by the lead after the first AGREE, none changing a statement: this section; the sign-off row of §15; and one
sentence in SP-2(b) (§3.1) saying that the square-root-lasso variant needs a beta-min constant above $C_{\rm sel}$ and
certifies nothing at S1's multipliers, as Astra had requested earlier.

Open items that both authors flag (not disputes): the constants $k_{\rm fix}$, $C_{\rm path}$, $C_{\rm cert}$ are not
line-checked; SP-1 and Lemma C are verified as sketches only; the credibility of "bounded dynamic range" outside
Corollary 1's regime is pending; every literature item awaits the protocol's verifier; all cost and effort figures are
estimates, none measured.

## 15. Verification record

| Claim | Lead | Astra |
|---|---|---|
| Stay lemma; marks at $z$; $\bar\pi(e)\le(B+5)\delta$ | checked | checked |
| T(1) evidence form, $\bar e\le W\bar e+(1-W)^+$ | checked | proposed and checked |
| T(2) start form (grid-free monotone argument) | re-derived | verified on final Theorem 4 |
| T(3) visit form and Proposition 5.4 of `MERGED.md` | checked | checked |
| T(5) list bounds; store keeps a scored unique best model | checked | source-checked (`v3_ledger.h:72`) |
| Block-table models are scored (SP-0) | source-read | source-checked (`v3_core.cpp:374–388`) |
| Tangent mass lemma; feasibility condition | checked | checked; added the feasibility condition |
| A-ins identities; failure of $W\le M_n$ and of $V$ | checked | proposed; counterexample |
| NEON Lemmas A, B, 1.2, 1.3, (H) | hold | hold |
| NEON Candidate 2; Candidate 3(ii) | rejected | rejected; counterexample |
| SP-1 forward-path sketch (forward least squares) | sketched | sketch verified (Schur complement step, $t$-ranking) |
| Lemma C and the link to the exact score | sketched | sketch verified, with the residual-denominator and ridge details |
| Constants $k_{\rm fix}$, $C_{\rm path}$, $C_{\rm cert}$ | **not line-checked** | **not line-checked** |
| Check (EV); fixed-atom first-step bound | checked | proposed |
| Theorem 4 grading (§10.1) | drafted | A-ins counterexample; A-isl regraded substantial; all grades verified |
| List evidence lower bound (§3.1); frozen-pilot property (SP$_{\rm pre}$, §6); repaired LaTeX | corrected | verified on the final file |
| **Sign-off on the final file** | — | **AGREE, no disputed points (2026-12-05)** |
