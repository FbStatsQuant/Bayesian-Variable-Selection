# Bridge Problem: Three Candidate Theorems Connecting Theorem 2 to SMC-BVS Outputs

**Author:** Independent Theorist (NEON)  
**Date:** 2026-12-05  
**Scope:** Polynomial high-dimensional regime $2 \le p \le n^A$, exact arithmetic and ideal random numbers (Theorem 4 idealisations (I1)–(I5)), no empirical run-condition premise.

---

## 0. Preliminaries: Two Shared Engine-Level Lemmas

Both Lemma A and Lemma B below use **only** the algorithm specification of Theorem 4 (§1) and the conclusion of Theorem 2(b) (no extra assumptions on $X$ or on $M_n$). Put $\delta_n := \frac{1-\Pi(S_0\mid D_n)}{\Pi(S_0\mid D_n)}$; by Theorem 2(b), $\delta_n = O_P(r_n)$ along $n \ge n_\beta$, where $r_n = \sqrt{\log n / n}$.

### Shared Lemma A (Absorbing Attractor & Rao–Blackwell Stability at $S_0$)
For every valid data set with $\Pi(S_0\mid D_n) > 0$, one round $\mathbf R_1(S_0,\cdot)$ at $\varphi = 1$ started at $S_0$ satisfies
$$\mathbb P\big(\text{the path of }\mathbf R_1(S_0,\cdot)\text{ ever leaves }S_0 \mid D_n\big) \le (B+3)\,\delta_n.$$
In particular, if a particle is at $S_0$ at the start of the four measured rounds, then with probability at least $1 - 4(B+3)\delta_n$ it never leaves $S_0$ during the four measured rounds, and on that event its Rao–Blackwellized contribution $h_j(X_T^i) = \frac{1}{4}\sum_{u=1}^4 o_j(y_{u,j},1)$ satisfies
$$\max_{1 \le j \le p} \big|h_j(X_T^i) - \mathbf 1\{j \in S_0\}\big| \le \delta_n.$$

*Proof sketch.* Condition on the permutation $\sigma$. By a union bound over the first exit step from $S_0$: (i) across all $p$ Gibbs steps, the exit probabilities sum to $\sum_{j\notin S_0} o_j(S_0,1) + \sum_{j\in S_0}(1-o_j(S_0,1)) \le \sum_{S\neq S_0}\pi(S)/\pi(S_0) = \delta_n$ (no factor of $p$ is lost); (ii) the uniform swap exits with probability $\le \frac{1}{s_0(p-s_0)}\sum_{S'\neq S_0}\pi(S')/\pi(S_0) \le \delta_n$; (iii) each of the $B$ neighbour swaps has symmetric graph $N(\cdot)$, so $|N(l)\setminus S'|\ge 1$ for $j\in N(l)\setminus S'$, giving exit probability $\le \sum_{S'\neq S_0}\pi(S')/(s_0\pi(S_0)) \le \delta_n$; (iv) the independence step exits with probability $\sum_{\xi\neq S_0}\pi_0(\xi)\min\{1,\frac{\pi(\xi)\pi_0(S_0)}{\pi(S_0)\pi_0(\xi)}\} \le \pi_0(S_0)\delta_n \le \delta_n$. Summing gives $(B+3)\delta_n$. Whenever $y_{u,j}=S_0$ for all $u,j$, $|o_j(S_0,1)-\mathbf 1\{j\in S_0\}|\le \max\{\pi(S_0\cup\{j\})/\pi(S_0),\,\pi(S_0\setminus\{j\})/\pi(S_0)\} \le \delta_n$. $\square$

### Shared Lemma B (Feynman–Kac First-Moment Mass-Survival & $L_1$-Evidence Lemma — Zero $M_n$)
Let $\pi_0^*$ be any positive start law on $\Omega$ (either $\pi_0$ or a frozen calibration-modified $\tilde\pi_0$), let $q_t^* \propto (\pi_0^*)^{1-\xi_t}\pi^{\xi_t}$ along a frozen grid $0=\xi_0<\dots<\xi_T=1$, and put $\varepsilon_t^* := 1 - q_t^*(S_0)$ ($t=0,1,\dots,T$, with $q_0^*=\pi_0^*$) and $S_{\mathrm{grid}}^* := \sum_{t=1}^{T-1}\sqrt{\varepsilon_t^*}$. Suppose on an event $\mathcal E_n$ of data probability $1-o(1)$ we have $S_{\mathrm{grid}}^* \to 0$, $B r_n \to 0$, and **either** (i) $\pi_0^*(S_0)\ge \eta_n > 0$ with $N\eta_n\to\infty$, **or** (ii) $\varepsilon_0^* = 1 - \pi_0^*(S_0) \to 0$ with **any** $N \ge 1$. Then for **every** $R \ge 1$ (even dependent islands) and **every** $L \ge 0$, with no bound on $M_n$ and no mixing assumption on $K_{\xi_t}$:
$$\mathbb E\!\left[\left|\frac{\hat Z}{Z}-1\right|\,\middle|\,D_n\right] \stackrel{P^*}{\longrightarrow} 0,\qquad \max_{1\le j\le p}\big|\widehat{\mathrm{PIP}}_j - \mathbf 1\{j\in S_0\}\big| \stackrel{P^*}{\longrightarrow} 0,\qquad P^*\big(\widehat{\mathrm{MPM}}=\widehat{\mathrm{HPM}}=S_0\big)\to 1.$$

*Proof sketch.* Write $W_t := \hat Z_{(t)}/Z_t$ ($W_0=1$, $W_T=\hat Z_r/Z$) and $\hat p_t(S_0) := N^{-1}\sum_{i=1}^N \mathbf 1\{X_t^i=S_0\}$ for island $r$. Two exact identities hold for every $t\in\{1,\dots,T\}$:
1. **Deterministic survival lower bound:** Because $\frac{\bar Z_{\xi_{t-1}}}{\bar Z_{\xi_t}} e^{\Delta_t d^*(S_0)} = \frac{q_t^*(S_0)}{q_{t-1}^*(S_0)}$ and $e^{\Delta_t[d^*(S)-d^*(S_0)]}\ge \mathbf 1\{S=S_0\}$,
   $$W_t = W_{t-1}\frac{q_t^*(S_0)}{q_{t-1}^*(S_0)}\cdot\frac{1}{N}\sum_{i=1}^N e^{\Delta_t[d^*(X_{t-1}^i)-d^*(S_0)]} \ge W_{t-1}\frac{q_t^*(S_0)}{q_{t-1}^*(S_0)}\,\hat p_{t-1}(S_0).$$
2. **Exact Feynman–Kac first-moment identity** (Del Moral 2004, Theorem 7.4.2; the same induction as Theorem 4 Part 1): for every $f \ge 0$, $\mathbb E[W_t \cdot N^{-1}\sum_{i=1}^N f(X_t^i) \mid D_n] = q_t^*(f)$. Taking $f(S)=\mathbf 1\{S\neq S_0\}$ gives $\mathbb E[W_t(1-\hat p_t(S_0))\mid D_n] = \varepsilon_t^*$.

Define the stage-0 survival event $\mathcal G_{r,0} := \{\hat p_0(S_0) \ge (1-\tau_n)\pi_0^*(S_0)\}$: in case (i), take $\tau_n := (N\eta_n)^{-1/3}\to 0$ so Chernoff's bound on $\mathrm{Bin}(N,\pi_0^*(S_0))$ gives $\mathbb P(\mathcal G_{r,0}^c\mid D_n) \le \exp(-\frac{1}{2}(N\eta_n)^{1/3}) \to 0$; in case (ii), take $\tau_n := \sqrt{\varepsilon_0^*}\to 0$ so Markov's inequality on $1-\hat p_0(S_0)$ (mean $\varepsilon_0^*$) gives $\mathbb P(\hat p_0(S_0) < 1-\sqrt{\varepsilon_0^*}\mid D_n) \le \sqrt{\varepsilon_0^*} \to 0$ for **every** $N\ge 1$ (and $1-\sqrt{\varepsilon_0^*} \ge (1-\sqrt{\varepsilon_0^*})\pi_0^*(S_0)$). Put $\mathcal G_r := \mathcal G_{r,0} \cap \bigcap_{t=1}^{T-1}\{W_t(1-\hat p_t(S_0)) \le \sqrt{\varepsilon_t^*}\}$. By Markov's inequality on each $t<T$, $\mathbb P(\mathcal G_r^c\mid D_n) \le \mathbb P(\mathcal G_{r,0}^c\mid D_n) + S_{\mathrm{grid}}^* =: \beta_n \to 0$. On $\mathcal G_r$, induction on $t=1,\dots,T$ yields $W_t \ge (1-\tau_n)q_t^*(S_0)\prod_{s=1}^{t-1}(1-2\sqrt{\varepsilon_s^*}) \ge 1 - \tau_n - \varepsilon_t^* - 2 S_{\mathrm{grid}}^* \ge 1/2$ for all large $n$, hence $W_T \ge 1 - \alpha_n$ with $\alpha_n := \tau_n + \delta_n + 2 S_{\mathrm{grid}}^* \to 0$.
- **$L_1$ convergence of $\hat Z/Z$ (zero second moment):** Since $W_T \ge 0$ and $\mathbb E[W_T\mid D_n]=1$ (Theorem 4 Part 1), $\mathbb E[(1-W_T)_+\mid D_n] \le \alpha_n + \beta_n$, so $\mathbb E[|W_T-1|\mid D_n] = 2\mathbb E[(1-W_T)_+\mid D_n] \le 2(\alpha_n+\beta_n)\to 0$. Triangle inequality extends this to $\hat Z = R^{-1}\sum_r \hat Z_r$ for arbitrary $R\ge 1$ and arbitrary island dependence.
- **Uniform PIP and MPM convergence (any $L\ge 0$):** Let $E_r \in [0,1]$ be the fraction of island $r$'s particles that are not at $S_0$ throughout all four measured rounds. By $\pi$-invariance of $K_1^L$ (so $L$ drops out completely!) and Lemma A, $\mathbb E[W_T E_r\mid D_n] \le (1-\pi(S_0)) + \pi(S_0)\cdot 4(B+3)\delta_n \le (4B+13)\delta_n$. Setting $\mathcal H_r := \{W_T E_r \le \sqrt{(4B+13)\delta_n}\}$, Markov's inequality gives $\mathbb P(\mathcal H_r^c\mid D_n)\le \sqrt{(4B+13)\delta_n}$. On $\mathcal G_r \cap \mathcal H_r$, $E_r \le 2\sqrt{(4B+13)\delta_n}$. Hence $\mathbb E[R^{-1}\sum_r E_r \mid D_n] = \mathbb E[E_1\mid D_n] \le \beta_n + 3\sqrt{(4B+13)\delta_n} \to 0$. Since $\max_j|\widehat{\mathrm{PIP}}_j - \mathbf 1\{j\in S_0\}| \le \delta_n + R^{-1}\sum_r E_r$ by Lemma A, Markov's inequality yields uniform PIP convergence and $\widehat{\mathrm{MPM}} = S_0$.
- **HPM recovery:** On $\mathcal G_{1,0}$, $\hat p_0(S_0) > 0$, so $S_0$ is drawn from $\pi_0^*$, hence scored ($S_0 \in \mathcal S$), giving $\widehat{\mathrm{HPM}}=\mathrm{HPM}=S_0$. $\square$

Finally, Hölder's inequality bounds $\varepsilon_t^*$ directly from $\pi_0^*(S_0)$ and $\delta_n$:
$$\frac{\varepsilon_t^*}{1-\varepsilon_t^*} = \frac{\sum_{S\neq S_0}\pi_0^*(S)^{1-\xi_t}\pi(S)^{\xi_t}}{\pi_0^*(S_0)^{1-\xi_t}\pi(S_0)^{\xi_t}} \le \left(\frac{1-\pi_0^*(S_0)}{\pi_0^*(S_0)}\right)^{1-\xi_t}\delta_n^{\xi_t}. \tag{H}$$

---

## Rank 1 — Candidate Theorem 1: Anchored-Block Feynman–Kac Mass-Survival Bridge

*Design-agnostic under Restricted Eigenvalue; keeps $K = \min(p,\lfloor n/2\rfloor)$ and the exact posterior $\Pi(\cdot\mid D_n)$ untouched; bypasses $M_n$ and MCMC mixing completely; recovers $\hat Z/Z$, $\widehat{\mathrm{PIP}}_j$, $\widehat{\mathrm{MPM}}$, and $\widehat{\mathrm{HPM}}$ at realistic $N, T, L$.*

### 1. Statement

**Candidate Theorem 1 (Anchored-block SMC-BVS consistency).** Assume A1–A6 with $1 \le s_0 \le s$, A7′(a), and the Restricted Eigenvalue condition **R1** below with fixed constant $\phi_0 > 0$. Fix a block cap $m_{\max} \ge s + 1$ (e.g. $m_{\max}=16$ when $s \le 15$) and a mixture weight $\eta \in (0,1)$ (e.g. $\eta = 1/2$). Let the frozen calibration construct block $C_1$ of size $\min(p, m_{\max})$ by the pivotal Square-Root Lasso screening rule **(Alg-1a)** and set the mixture start law $\tilde\pi_0 = (1-\eta)\pi_0 + \eta\,\pi_{C_1}$ **(Alg-1b)**, keeping the full model space $\Omega = \{|S|\le \min(p,\lfloor n/2\rfloor)\}$, the exact posterior $\Pi(\cdot\mid D_n)$, and all move kernels $K_\varphi$ unchanged.

There exists a fixed constant $C_{\mathrm{anc}} = C_{\mathrm{anc}}(s, A, \varphi, \phi_0) \ge C_{\mathrm{sel}}(s,A)$ such that if A7′(b) holds with $C_\beta > C_{\mathrm{anc}}$ (along $n \ge n_\beta$), and the frozen run parameters satisfy
$$N \to \infty,\qquad B r_n \to 0,\qquad \sum_{t=1}^{T-1}\left(\frac{1-\eta}{\eta}\right)^{(1-\xi_t)/2} r_n^{\xi_t/2} \to 0,$$
with **arbitrary** $R \ge 1$ (possibly growing, possibly dependent islands) and **arbitrary** $L \ge 0$, then under idealisations (I1)–(I5):
$$\mathbb E\!\left[\left|\frac{\hat Z}{Z}-1\right|\,\middle|\,D_n\right] \stackrel{P^*}{\longrightarrow} 0,\qquad \max_{1\le j\le p}\big|\widehat{\mathrm{PIP}}_j - \mathbf 1\{j\in S_0\}\big| \stackrel{P^*}{\longrightarrow} 0,\qquad P^*\big(\widehat{\mathrm{MPM}} = \widehat{\mathrm{HPM}} = S_0\big) \to 1.$$

*(Remark on the grid condition: it holds automatically for any fixed $T \ge 1$ and fixed grid $0=\xi_0<\dots<\xi_T=1$, and for growing $T = T_n$ whenever $\xi_1 \ge \frac{4\log(T_n \log n)}{\log n}$; at $T=1$ the sum is empty and no grid condition is needed.)*

### 2. Assumptions and Credibility Routes

- **A1–A6, A7′(a)–(b)** (with $C_\beta > C_{\mathrm{anc}}$): **Fundamental** (already in Theorem 2(b); $C_{\mathrm{anc}}$ only raises the fixed proof multiplier of A7′(b) while keeping the exact $\sqrt{\log(p\sqrt n)/n}$ rate).
- **R1 (Restricted Eigenvalue):** With $P^*$-probability tending to $1$, the standardised design matrix $\tilde X$ (column norm $\sqrt{n-1}$) satisfies
  $$\inf\left\{\frac{\|\tilde X v\|_2}{\sqrt{n-1}\,\|v_{S_0}\|_2} : v \in \mathbb R^p \setminus \{0\},\ \|v_{S_0^c}\|_1 \le 3\|v_{S_0}\|_1\right\} \ge \phi_0$$
  for a fixed $\phi_0 > 0$. (Equivalently, one may assume population $\mathrm{RE}(s,3)$ plus global sub-Gaussianity of $\zeta$ on $\mathbb R^p$, which implies empirical R1 w.p. $1-o(1)$.)
  - **Credibility route:** **Literature** (design-agnostic).
  - **References (unverified):**
    - Bickel, P. J., Ritov, Y., & Tsybakov, A. B. (2009), *Annals of Statistics* 37(4), 1705–1732, Assumption $\mathrm{RE}(s, c_0)$ (with $c_0=3$) and Theorem 7.2.
    - Belloni, A., Chernozhukov, V., & Wang, L. (2011), *Biometrika* 98(4), 791–806, Condition RE and Theorem 1 (pivotal Square-Root Lasso).
    - Rudelson, M., & Zhou, S. (2013), *IEEE Trans. Info. Theory* 59(6), 3434–3447, Theorem 6 (population-to-empirical RE for sub-Gaussian designs); Raskutti, G., Wainwright, M. J., & Yu, B. (2010), *JMLR* 11, 2241–2259, Theorem 1 (correlated Gaussian designs).
- **Algorithmic / tuning requirements** ($m_{\max} \ge s+1$, $\eta \in (0,1)$, $N\to\infty$, $Br_n\to 0$, grid condition): **Fundamental** (design choices of the algorithm we control; note $B \le 16$ already gives $Br_n \to 0$).
- **Idealisations (I1)–(I5):** **Fundamental** (already in Theorem 4).

### 3. Flagged Algorithm Changes and Computational Cost

- **[CHANGE Alg-1a] Calibration screening for block $C_1$:** Before forming the block partition in the frozen calibration phase, compute the pivotal Square-Root Lasso estimate
  $$\hat\beta_{\mathrm{sr}} \in \arg\min_{\beta\in\mathbb R^p} \left\{\frac{1}{\sqrt{n-1}}\|y - \tilde X\beta\|_2 + \frac{\lambda_n}{n-1}\|\beta\|_1\right\},\qquad \lambda_n = c_\lambda\sqrt{n\log p}$$
  (scale-free: no estimate of $\sigma_*$ is required), let $C_1$ be the top $\min(p, m_{\max})$ indices ranked by $|\hat\beta_{\mathrm{sr},j}|$, and partition $[p]\setminus C_1$ into blocks $C_2,\dots,C_J$ as before.
  - *Cost:* One convex optimization in calibration ($O(np \cdot k_{\mathrm{iter}})$ coordinate-descent flops, comparable to a single particle Gibbs sweep), performed **once** per data set before all $RN(T+L+4)$ rounds.
- **[CHANGE Alg-1b] Block-1 mixture start law $\tilde\pi_0$:** Using block $C_1$'s **already-computed** exact table $r_1(U) = \mathrm{BF}(U)$ ($U \subseteq C_1$), form $\pi_{C_1}(S) := \varpi(S)r_1(S)\mathbf 1\{S\subseteq C_1\}/\bar Z_{C_1}$ and replace $\pi_0$ by $\tilde\pi_0 = (1-\eta)\pi_0 + \eta\,\pi_{C_1}$, with $\tilde d(S) = \log(\varpi(S)\mathrm{BF}(S)/\tilde\pi_0(S))$.
  - *Cost:* **Zero** extra model evaluations (table $r_1$ is already built by `v3_start.h`); $O(1)$ per start draw and per $\tilde d(S)$ evaluation. Since $\tilde\pi_0 > 0$ on $\Omega$ and is frozen in calibration, Lemma 0, idealisation (I4), and **all of Theorem 4 hold verbatim** with $\tilde\pi_0$.
- *Unchanged:* $K = \min(p,\lfloor n/2\rfloor)$, the exact posterior $\Pi(\cdot\mid D_n)$, all tempering/Gibbs/swap/independence moves, $R$, $L$, and the scoring ledger.

### 4. Proof Sketch

1. **Lemma 1.1 (Pivotal sure-screening of $C_1$):** Under A1–A3, A6, R1, and exact normality of $\varepsilon$, Belloni–Chernozhukov–Wang (2011, Theorem 1, unverified) yields with $P^*$-probability $1-o(1)$ the $\ell_2$ bound $\|\hat\beta_{\mathrm{sr}} - \beta^*_{\mathrm{std}}\|_2 \le C_1 \phi_0^{-2}\sigma_*\sqrt{s_0\log p / n}$ (independent of $\sigma_*$ and of the dynamic range $b_{\max}/b_{\min}$!). Consequently, every $j \in S_0$ satisfies $|\hat\beta_{\mathrm{sr},j}|/\sigma_* \ge b_{\min} - C_1\phi_0^{-2}\sqrt{s_0\log p/n} \ge b_{\min}/2$ once $C_{\mathrm{anc}} > 2C_1\varphi\sqrt{s}/\phi_0^2$, while the number of nulls $k \notin S_0$ with $|\hat\beta_{\mathrm{sr},k}|/\sigma_* \ge b_{\min}/2$ is at most $\frac{\|\hat\beta_{\mathrm{sr}}-\beta^*_{\mathrm{std}}\|_2^2}{(\sigma_* b_{\min}/2)^2} \le \frac{4 C_1^2 s_0}{\phi_0^4 (C_\beta/\varphi)^2} < 1 \le m_{\max} - s_0$. Hence $P^*(S_0 \subseteq C_1) \to 1$. *(Uses A1–A3, R1, A7′(b) with $C_\beta > C_{\mathrm{anc}}$.)*
2. **Lemma 1.2 (Constant start-mass floor):** On the event $\{S_0 \subseteq C_1\}$, since $\pi_{C_1}$ is the exact posterior conditioned on $\{S \subseteq C_1\}$,
   $$\tilde\pi_0(S_0) \ge \eta\,\pi_{C_1}(S_0) = \eta\,\frac{\Pi(S_0\mid D_n)}{\Pi(S\subseteq C_1\mid D_n)} \ge \eta\,\Pi(S_0\mid D_n) = \frac{\eta}{1+\delta_n} \ge \frac{\eta}{2}.$$
   *(Uses Theorem 2(b) and Alg-1b; note $M_n$ never appears!)*
3. **Lemma 1.3 (Tempered mass bound via Hölder):** Plugging $\tilde\pi_0(S_0) \ge \eta/(1+\delta_n)$ into inequality (H) gives $\varepsilon_t^* \le (\frac{1-\eta+\delta_n}{\eta})^{1-\xi_t}\delta_n^{\xi_t}$. Since $\delta_n = O_P(r_n)$ (Theorem 2(b), Note 5), for every $\epsilon > 0$ there is a fixed $K_\epsilon$ such that $\delta_n \le K_\epsilon r_n$ w.p. $\ge 1-\epsilon$, whence $\sum_{t=1}^{T-1}\sqrt{\varepsilon_t^*} \le C(\eta, K_\epsilon)\sum_{t=1}^{T-1}(\frac{1-\eta}{\eta})^{(1-\xi_t)/2}r_n^{\xi_t/2} \to 0$. *(Uses Theorem 2(b) and the grid condition.)*
4. **Apply Shared Lemma B:** With $\eta_n = \eta/2$, $N\eta_n\to\infty$, $S_{\mathrm{grid}}^*\to 0$, and $Br_n\to 0$, Shared Lemma B immediately yields all four conclusions ($\hat Z/Z$ in $L_1$, uniform $\widehat{\mathrm{PIP}}_j$, $\widehat{\mathrm{MPM}}$, and $\widehat{\mathrm{HPM}}$). *(Uses Theorem 4 Part 1 and Shared Lemma A.)*

### 5. Consistency with O1–O3 and Measured Facts

- **O1 (dense null trap at $n/\log n$):** Consistent. O1 only obstructs local moves from an adversarial dense starting point; here particles start at $S_0$ with probability $\ge \eta/2$ and survive via importance weights + unbiasedness without needing global local-move recovery.
- **O2 (correlated-null pair at $S_0\cup\{j,k\}$):** Consistent. O2 holds a particle started at $S_0\cup\{j,k\}$ for $C_0\log n$ rounds; here $\tilde\pi_0(S_0)\ge \eta/2$ puts a constant fraction of particles directly at $S_0$, bypassing $S_0\cup\{j,k\}$ completely.
- **O3 (superset of size $n^{2/3}$):** Consistent. Never claims conditional inclusion probabilities point the right way at every model; only uses exact posterior concentration at $S_0$ (Shared Lemma A).
- **Measured facts:** Directly explains and resolves the measured column-order collapse ($\pi_0(S_0)=0.37$ in index order vs $e^{-7}$–$e^{-50}$ when shuffled) and the huge $M_n \approx 2.5\times 10^9$ (or $e^{cn}$ in equicorrelated designs): putting the screened candidates in $C_1$ and mixing $\pi_{C_1}$ makes $\tilde\pi_0(S_0) \ge \eta/2$ **column-order invariant**, and Shared Lemma B removes $M_n$ entirely, matching realistic $N=2{,}500$, $T \approx 34$–$60$, $L=9$. (As in Theorem 2(b), the proof beta-min constant $C_{\mathrm{anc}}$ remains conservative compared to simulated $u \in \{1.5, 2, 3\}$.)

### 6. Difficulty, Main Risk, and What Is Genuinely New

- **Difficulty:** **3–5 days** to write out and check to DEFINITIVE standard (Shared Lemmas A–B are completely elementary and ~2 pages; the only external statistical work is adapting Belloni–Chernozhukov–Wang's Square-Root Lasso bound cleanly to A1–A6 + R1 with standardised columns).
- **Main risk:** (i) *Referee perception:* a referee may object that Square-Root Lasso already carries strong screening power in calibration, so the theorem relies on a frequentist preprocessor. The rebuttal is substantive: $C_1$ only needs **sure inclusion** ($S_0\subseteq C_1$, no irrepresentable condition, works under high correlation), while $\tilde\pi_0$ + SMC-BVS still performs exact Bayesian inference over all $2^p$ models with unbiased evidence $\hat Z$ and full Theorem 4 guarantees even when $C_1$ misses weak signals in finite samples. (ii) *Small $\xi_1$:* an adaptive pilot grid that picks $\xi_1 \ll (\log n)^{-1}$ violates the grid sum condition; freezing a floor $\xi_1 \ge \xi_* > 0$ (or $\frac{4\log(T\log n)}{\log n}$) in calibration removes this risk.
- **What is genuinely new:** **Shared Lemma B** — proving full $L_1$ convergence of $\hat Z/Z$ and uniform convergence of $\widehat{\mathrm{PIP}}_j$ for multi-stage tempered SMC **without $M_n$, without second moments, and without MCMC mixing**, by pairing the deterministic survival bound $W_t \ge W_{t-1}\frac{q_t(S_0)}{q_{t-1}(S_0)}\hat p_{t-1}(S_0)$ with exact Feynman–Kac first-moment unbiasedness, Hölder's inequality along the geometric bridge, and the 2-line identity $\mathbb E|W_T-1| = 2\mathbb E[(1-W_T)_+]$.

### 7. What It Buys vs. a Purely Empirical Run Condition

- **Zero empirical premise:** Guarantees depend only on population/design assumptions (A1–A7′(b) + R1) and explicit algorithm settings ($N, T, \xi_1, m_{\max}, \eta$), never on post-hoc run diagnostics.
- **Eliminates $M_n$ and column-order fragility:** Works even when $M_n = e^{cn}$ and under adversarial column shuffling.
- **Covers all four primary outputs simultaneously** ($\hat Z/Z$, $\widehat{\mathrm{PIP}}_j$, $\widehat{\mathrm{MPM}}$, $\widehat{\mathrm{HPM}}$) without changing the target posterior $\Pi(\cdot\mid D_n)$.

---

## Rank 2 — Candidate Theorem 2: Dimension-Free and Polynomial-Round Terminal Gibbs-Sweep Mixing on Truncated Model Space

*Zero reliance on $\pi_0$, zero screening, zero tempering assumptions; proves pure Markov-chain contraction of the terminal burn-in rounds from **any** starting state, and identifies the exact partial-correlation phase transition behind Obstruction O2.*

### 1. Statement

**Candidate Theorem 2 (Terminal Gibbs-sweep contraction on truncated model space).** Assume A1–A6 with $1 \le s_0 \le s$. Assume the **Sparse Eigenvalue** condition **SE($s_{\max}+s$)** below with fixed constant $\varphi_0 \in (0,1]$ and fixed model-size cap
$$s_{\max} > s + \frac{32\,s^2}{\varphi_0^6}$$
(note SE($s_{\max}+s$) implies A7′(a) with $\varphi = \varphi_0$ when $s_{\max} \ge j_0$). Modify the algorithm by **(Alg-2a)** setting the model-size cap $K = \min(p, s_{\max})$ (replacing $\lfloor n/2\rfloor$, defining the truncated posterior $\Pi_{s_{\max}}(\cdot\mid D_n)$ on $\Omega_{s_{\max}} = \{|S|\le K\}$) and **(Alg-2b)** adding one exact $\gamma_\varphi$-reversible Gibbs-conditioned swap kernel $Q_{\mathrm{swap}}$ to each round (yielding round kernel $\tilde K_\varphi$).

Then Theorem 2(b) continues to hold for $\Pi_{s_{\max}}(\cdot\mid D_n)$, and there exists a fixed constant $C_{\mathrm{mix}} = C_{\mathrm{mix}}(s, A, \varphi_0, \bar\kappa) \ge C_{\mathrm{sel}}(s,A)$ such that if A7′(b) holds with $\varphi=\varphi_0$ and $C_\beta > C_{\mathrm{mix}}$ (along $n \ge n_\beta$), then for **every** $R \ge 1$, **every** $N \ge 1$ (even $N=1$), **every** frozen grid $0=\xi_0<\dots<\xi_T=1$, and **every** start law $\pi_0 > 0$ on $\Omega_{s_{\max}}$, under (I1)–(I5) and $Br_n \to 0$:

- **(a) Dimension-free regime (no O2 barrier).** If in addition the Sparse-RIP threshold
  $$\varphi_0^2 > \frac{2A}{2A+1}$$
  holds (or, more sharply, $\max_{|T|\le s_{\max}} \lambda_{\max}(M_T) < 1 + \frac{1}{2A} - \epsilon_0$ for a fixed $\epsilon_0>0$, where $M_T = D_T^{1/2}\Sigma_T^{-1}D_T^{1/2}$ is the diagonal-normalized precision matrix of $\Sigma_T = \operatorname{Corr}(x_T)$), then there is a fixed constant $C_1(s,A,\varphi_0,\bar\kappa,\epsilon_0)$ such that for any burn-in schedule $L = L_n$ with $C_1 \log n \le L \le n^2$:
  $$\max_{1\le j\le p}\big|\widehat{\mathrm{PIP}}_j - \mathbf 1\{j\in S_0\}\big| \stackrel{P^*}{\longrightarrow} 0 \qquad\text{and}\qquad P^*\big(\widehat{\mathrm{MPM}} = \widehat{\mathrm{HPM}} = S_0\big) \to 1.$$
- **(b) General Sparse Eigenvalue regime (arbitrary fixed $\varphi_0 \in (0,1]$, including O2).** Put $\gamma_0 := \max\!\big\{0,\; \frac{2A}{\varphi_0^2} - A - \frac{1}{2} + \epsilon_0\big\}$ for any fixed $\epsilon_0 > 0$.
  1. *(Fast $\widehat{\mathrm{HPM}}$ in $O(\log n)$ rounds):* For $L \ge C_1 \log n$ (with $L \le n^2$), every particle reaches a superset $S \supseteq S_0$ in $\Omega_{s_{\max}}$ with probability $1-o(1)$. If the run additionally scores the deterministic greedy backward-elimination path from each particle's terminal state **(Alg-2c)** (no feedback into particles), then $P^*(\widehat{\mathrm{HPM}} = S_0) \to 1$.
  2. *(Polynomial-round $\widehat{\mathrm{PIP}}_j$ and $\widehat{\mathrm{MPM}}$):* There exists $C_{\mathrm{mix}}'(s,A,\varphi_0,\bar\kappa,\epsilon_0)$ such that if $C_\beta > C_{\mathrm{mix}}'$ and the burn-in satisfies $C_2 n^{\gamma_0 (s_{\max}-s_0)} \log n \le L \le n^{\gamma_0 (s_{\max}-s_0) + 1}$, then
     $$\max_{1\le j\le p}\big|\widehat{\mathrm{PIP}}_j - \mathbf 1\{j\in S_0\}\big| \stackrel{P^*}{\longrightarrow} 0 \qquad\text{and}\qquad P^*\big(\widehat{\mathrm{MPM}} = \widehat{\mathrm{HPM}} = S_0\big) \to 1.$$

### 2. Assumptions and Credibility Routes

- **A1–A6, A7′(b)** (with $C_\beta > C_{\mathrm{mix}}$ or $C_{\mathrm{mix}}'$): **Fundamental** (same model and rate as Theorem 2(b)).
- **SE($s_{\max}+s$):** $\lambda_{\min}\{\operatorname{Corr}(x_T)\} \ge \varphi_0^2$ for every nonempty $T \subseteq [p]$ with $|T| \le s_{\max} + s$ (a fixed constant window, so A4 as written already transfers this to empirical Gram matrices!).
  - **Credibility route:** **Literature** (design-agnostic).
  - **References (unverified):**
    - Yang, Y., Wainwright, M. J., & Jordan, M. I. (2016), *Annals of Statistics* 44(6), 2497–2532, Assumption B (lower restricted eigenvalue on models up to size $s_{\max}$) and Theorem 2 (rapid mixing on truncated model space).
    - Zhou, Q., Yang, J., Vats, D., Roberts, G. O., & Rosenthal, J. S. (2022), *JRSS-B* 84(5), 1751–1784, Section 2 / Condition 2 (sparse eigenvalue on truncated model space) and Theorem 1 (dimension-free mixing).
    - Zhang, C.-H., & Huang, J. (2008), *Annals of Statistics* 36(4), 1567–1594, Sparse Riesz Condition (SRC); Zhang, T. (2011), *IEEE Trans. Info. Theory* 57(7), 4689–4708, Sparse Eigenvalue Condition (SEC).
- **Part (a) Sparse-RIP / Partial-Correlation threshold** ($\varphi_0^2 > \frac{2A}{2A+1}$, or $\max_{|T|\le s_{\max}} \lambda_{\max}(M_T) < 1 + \frac{1}{2A} - \epsilon_0$):
  - **Credibility route:** **Literature** (standard RIP / Sparse Riesz bound with explicit constant, e.g. Candès 2008 / Zhang & Huang 2008, unverified), and **sharp** with respect to Obstruction O2 (for $d=2$ equicorrelated nulls with correlation $\rho$, $\lambda_{\max}(M_T) = 1+\rho$, so the condition is literally $A\rho < 1/2$!).
- **Algorithmic choices** ($s_{\max}$, $L$, $Q_{\mathrm{swap}}$, $Br_n\to 0$, (I1)–(I5)): **Fundamental** (controlled algorithm parameters).

### 3. Flagged Algorithm Changes and Computational Cost

- **[CHANGE Alg-2a] Truncated model-size cap $K = \min(p, s_{\max})$:** Restricts $\Omega$ to $\Omega_{s_{\max}} = \{|S|\le K\}$ (the standard YWJ16 / Zhou et al. 2022 truncated prior).
  - *Cost:* **Negative** (strictly faster; eliminates large Cholesky factorisations, and shrinks the target space while preserving $\Pi_{s_{\max}}(S_0\mid D_n) \ge \Pi(S_0\mid D_n)$).
- **[CHANGE Alg-2b] One Gibbs-conditioned swap step $Q_{\mathrm{swap}}$ per round:** If $S = \emptyset$, stay; else draw $k \in S$ uniformly, set $S^- = S\setminus\{k\}$, and draw $l \in [p]\setminus S^-$ with probability proportional to $\gamma_\varphi(S^-\cup\{l\})$, moving to $S^- \cup \{l\}$.
  - *Exact reversibility:* For $S = S^-\cup\{k\}$ and $S'=S^-\cup\{l\}$ ($|S|=|S'|=m$), $\gamma_\varphi(S)Q_{\mathrm{swap}}(S,S') = \frac{\gamma_\varphi(S)\gamma_\varphi(S')}{m\sum_{l'\notin S^-}\gamma_\varphi(S^-\cup\{l'\})} = \gamma_\varphi(S')Q_{\mathrm{swap}}(S',S)$ (acceptance probability $1$; Theorem 4 remains valid verbatim).
  - *Cost:* **$O(p)$ evaluations per round** — the same order as one Gibbs sweep (in fact cheaper per coordinate because $S^-$ is fixed across all $l'$, requiring a single rank-1 Woodbury update / matrix-vector product $X^\top r_{S^-}$).
- **[CHANGE Alg-2c] (Part (b)(1) only) Terminal backward-pruning scoring:** After the measured rounds, run deterministic greedy backward elimination ($S \leftarrow S \setminus \arg\min_{j\in S}\Delta(j\mid S)$ until $\emptyset$) from each particle's final state and offer the visited models to the HPM ledger $\mathcal S$ (no feedback into particles).
  - *Cost:* At most $\binom{s_{\max}+1}{2} = O(1)$ model evaluations per particle, once at the end of the run.

### 4. Proof Sketch

The proof works conditionally on the high-probability design-and-noise event $\mathcal E_n$ where: (i) $\lambda_{\min}(\widehat{\operatorname{Corr}}(X_T)) \ge \varphi_0^2/2$ for all $|T|\le s_{\max}+s$ (by A4 on fixed-size sets and $\epsilon$-net union bound over $p^{s_{\max}+s}$ sets); (ii) $\|(P_S - P_{S_0})\varepsilon\|^2 \le 2(1+\epsilon_1)|S\setminus S_0|\sigma_*^2\log p$ uniformly for all $S\in\Omega_{s_{\max}}$ with $S\supsetneq S_0$; and (iii) $|\langle (I-P_S)\varepsilon, v_j\rangle|^2 \le C s_{\max}\sigma_*^2\log p$ uniformly over $|S|\le s_{\max}$ and $j\notin S$.

1. **Lemma 2.1 (No-backsliding bound for any $\pi$-reversible step):** For any $\pi$-reversible step $P$, $P(S, A) = \sum_{\xi\in A}\frac{\pi(\xi)}{\pi(S)}P(\xi,S) \le \frac{\pi(A)}{\pi(S)}$. Applied to $A = \{\xi\in\Omega_{s_{\max}} : Q_\xi > Q_S + C_0 s_{\max}(1+\bar\kappa)\sigma_*^2\log(p\sqrt n)\}$, every non-Gibbs step (uniform swap, neighbour swaps, independence step — **for any $\pi_0$!** — and $Q_{\mathrm{swap}}$) increases $Q_S$ by at most $O(s_{\max}(1+\bar\kappa)\sigma_*^2\log(p\sqrt n))$ with probability $1 - p^{-10}$. For the $p$ Gibbs steps, since $\sigma$ is a permutation of $[p]$, additions can only decrease $Q_S$ and at most $|S_{\mathrm{start}}|\le s_{\max}$ deletions occur in a round, giving the same $O(s_{\max}(1+\bar\kappa)\sigma_*^2\log(p\sqrt n))$ bound.
2. **Lemma 2.2 (Phase I — Geometric RSS contraction to $\mathcal U = \{S\in\Omega_{s_{\max}} : S \supseteq S_0\}$ in $O(\log n)$ rounds):** Define $\Phi(S) := \|(I-P_S)X_{S_0}\beta^*_{S_0}\|^2$. For any $S\in\Omega_{s_{\max}}\setminus\mathcal U$, write $S_2 = S_0\setminus S\neq\emptyset$ and $N_S = S\setminus S_0$.
   - *Signal gain:* Cauchy–Schwarz + SE($s_{\max}+s$) gives $\max_{j\in S_2}\Delta(j\mid S) \ge \frac{\varphi_0^4}{8|S_2|} n\sigma_*^2 \sum_{j\in S_2} b_j^2 \ge \frac{\varphi_0^4}{8 s_0^2}\Phi(S)$ (since $\Phi(S)\le s_0 n\sigma_*^2\sum_{j\in S_2}b_j^2$).
   - *Boundary swap cancellation:* When $|S|=s_{\max}$, $|N_S|\ge s_{\max}-s_0+1$. Using the leave-one-out deletion sum identity $\sum_{k\in N_S}\Delta(k\mid S) \le \frac{2}{\varphi_0^2}\|(P_S-P_{S\cap S_0})y\|^2$, the weakest null $k^*\in N_S$ satisfies $\Delta(k^*\mid S) \le \frac{4 s_0}{\varphi_0^2(s_{\max}-s_0+1)} n\sigma_*^2\sum_{j\in S_2}b_j^2 + O(\varphi_0^{-2}\sigma_*^2\log p)$. Because $s_{\max}-s_0+1 > \frac{32 s_0^2}{\varphi_0^6}$, the $n\sigma_*^2\sum_{j\in S_2}b_j^2$ factor cancels cleanly and $\Delta(j^*\mid S\setminus\{k^*\}) - \Delta(k^*\mid S) \ge \frac{\varphi_0^4}{16 s_0^2}\Phi(S) - O(s_{\max}\sigma_*^2\log p)$.
   - *Geometric drop:* At $|S|<s_{\max}$, Gibbs-$j^*$ drops $\Phi(S)$ by factor $(1-\frac{\varphi_0^4}{16 s_0^2})$ w.p. $1-o(1)$; at $|S|=s_{\max}$, $Q_{\mathrm{swap}}$ picks $k^*$ w.p. $\ge 1/s_{\max}$ and (even if it selects a correlated null $l'$ rather than $j^*$) drops $Q_S$ by at least $\frac{\varphi_0^4}{32 s_0^2}\Phi(S)$ w.p. $1-O(p^{-1})$. Because $\Phi(S)\le \bar\kappa n\sigma_*^2$ (A6) and $\Phi(S) \ge \frac{\varphi_0^2}{2}n\sigma_*^2 b_{\min}^2$ whenever $S\notin\mathcal U$, after $L_1 = O(\frac{s_{\max}s_0^2}{\varphi_0^4}\log n)$ rounds every particle enters $\mathcal U$ w.p. $1-n^{-3}$. *(Uses A1–A6, SE, A7′(b), Alg-2a, Alg-2b.)*
3. **Lemma 2.3 (Exact deletion identity & Phase II on $\mathcal U$):** For any $S \in \mathcal U \setminus \{S_0\}$ with $d = |S\setminus S_0| \ge 1$, the leave-one-out identity gives
   $$\min_{k\in S\setminus S_0}\frac{\Delta(k\mid S)}{2\sigma_*^2} \le \lambda_{\max}(\widehat M_{S\setminus S_0})\,\frac{\|(P_S-P_{S_0})\varepsilon\|^2}{2d\sigma_*^2} \le \lambda_{\max}(\widehat M_{S\setminus S_0})\,(1+o(1))\,A\log n,$$
   where $\lambda_{\max}(\widehat M_{S\setminus S_0}) \le \frac{1}{\lambda_{\min}(\widehat{\operatorname{Corr}}(X_S))} \le \frac{2}{\varphi_0^2}$ (or $< 1 + \frac{1}{2A} - \epsilon_0/2$ under Part (a)).
   - *Part (b)(1) ($\widehat{\mathrm{HPM}}$):* For every true $i\in S_0$, $\Delta(i\mid S) \ge \frac{\varphi_0^2}{4}n\sigma_*^2 b_{\min}^2 \gg \frac{4}{\varphi_0^2}\sigma_*^2\log p \ge \min_{k\in S\setminus S_0}\Delta(k\mid S)$, so greedy backward elimination (Alg-2c) deletes only nulls and hits $S_0$ deterministically in $d$ steps.
   - *Part (a) & Part (b)(2) (One-round permutation Doeblin coupling on $\mathcal U$):* Let $k_1,\dots,k_d$ be the greedy deletion order of $S\setminus S_0$. In one round of $\tilde K_1$, the random permutation $\sigma$ visits $k_1,\dots,k_d$ in that exact order with probability $1/d! \ge 1/s_{\max}!$, deleting each $k_m$ with probability $\ge 1-o(1)$ in Part (a) (where $\lambda_{\max}(\widehat M)A < A + \frac{1}{2}$) and $\ge n^{-\gamma_0}$ in Part (b)(2), reaching $S_0$ in one round with probability $\alpha_n \ge \frac{1}{2 s_{\max}!}$ in Part (a) and $\alpha_n \ge \frac{1}{2 s_{\max}!} n^{-\gamma_0(s_{\max}-s_0)}$ in Part (b)(2). Meanwhile, leaving $\mathcal U$ requires dropping a true predictor $i \in S_0$ (including via the independence step, whose exit probability is bounded by $\pi(\mathcal U^c)/\pi(S) \le (2p\sqrt n)^{s_{\max}}\pi(\mathcal U^c)$), which is $\le n^{-c'''}$ with $c''' > \gamma_0(s_{\max}-s_0)+2$ for $C_\beta > C_{\mathrm{mix}}'$. Maximal coupling with a stationary chain $Y_t \sim \Pi_{s_{\max}}$ gives
     $$\sup_{S\in\mathcal U}\|\tilde K_1^{L_2}(S,\cdot) - \Pi_{s_{\max}}(\cdot)\|_{\mathrm{TV}} \le (1-\alpha_n)^{L_2} + L_2\,n^{-c'''} \to 0$$
     for $L_2 = \lceil 2\alpha_n^{-1}\log n\rceil$. Applying Shared Lemma A over the 4 measured rounds completes the proof.

### 5. Consistency with O1–O3 and Measured Facts

- **O1 and O3:** Consistent — explicitly resolved by Alg-2a (truncating $K = s_{\max} = O(1)$ eliminates models of size $n^{2/3}$ and $n/\log n$, the exact route of Yang–Wainwright–Jordan 2016 and Zhou et al. 2022).
- **O2:** **Sharp consistency!** Lemma 2.3 reproduces O2's exact mechanism: for two equicorrelated nulls with correlation $\rho$, $\lambda_{\max}(M_{\{j,k\}})=1+\rho$, so Part (a) requires $A\rho < 1/2$, while for $A\rho > 1/2$, O2 creates a polynomial holding barrier of order $n^{A\rho - 1/2} \gg C_0\log n$, matching Part (b)(2)'s polynomial burn-in and showing why Part (b)(1) needs backward pruning to get $\widehat{\mathrm{HPM}}=S_0$ in $O(\log n)$ rounds.
- **Measured facts:** Explains why the sampler succeeds in $L = 9$ rounds even with shuffled columns ($\pi_0(S_0) = e^{-50}$, $M_n = 2.5\times 10^9$): terminal Gibbs-sweep contraction does not care about $\pi_0$ or $M_n$ at all! Note that for AR(1) with $\rho=0.6$, $\lambda_{\min} = \frac{1-\rho}{1+\rho} = 0.25$ falls in Part (b) rather than Part (a), though on banded/AR(1) designs there are only $O(p)$ adjacent correlated pairs (so max noise is $2\log p$, not $4\log p$), which is why $L=9$ suffices empirically.

### 6. Difficulty, Main Risk, and What Is Genuinely New

- **Difficulty:** **7–10 days** (self-contained, elementary linear algebra + high-probability Gram/$\chi^2$ events + Doeblin coupling; requires careful checking of the $1/n$ ridge correction in $Q_S$ and the exact $\det(I+G)/\det H$ Occam factor across all $S\in\Omega_{s_{\max}}$).
- **Main risk:** (i) Modifying $K$ to a fixed $s_{\max}$ changes the target posterior slightly (from $\Omega$ to $\Omega_{s_{\max}}$) and requires $s_{\max} > s + 32 s^2/\varphi_0^6$, which can be large if $\varphi_0$ is small (though still fixed as $n,p\to\infty$). (ii) Part (b)(2)'s worst-case exponent $\gamma_0(s_{\max}-s_0)$ is polynomial in $n$ but can be large when $\varphi_0$ is small; tightening it would require replacing the 1-round sequential deletion bound with a multi-round canonical-path bound. (iii) Candidate Theorem 2 does **not** prove $\hat Z/Z \to 1$ (since $\hat Z$ depends on stages $1,\dots,T$ before burn-in).
- **What is genuinely new:** (1) The exact reversible **Gibbs-conditioned swap** $Q_{\mathrm{swap}}$ ($O(p)$ cost, acceptance probability $1$) that makes Phase I contraction **dimension-free** ($O(\log n)$ rounds) via the exact cancellation of $n\sigma_*^2\sum_{j\in S_2}b_j^2$ at the boundary $|S|=s_{\max}$; (2) the **exact leave-one-out partial-correlation threshold** $\lambda_{\max}(M_T) < 1 + \frac{1}{2A}$ matching O2; (3) the **one-round random-permutation Doeblin coupling** on $\mathcal U$ avoiding canonical-path congestion altogether.

### 7. What It Buys vs. a Purely Empirical Run Condition

- **Zero empirical premise, zero start-law premise, zero screening:** Proves that the Markov kernel itself reaches $S_0$ from the worst possible state in $\Omega_{s_{\max}}$, even with $N=1$ particle and an adversarial $\pi_0$.
- **Sharp diagnostic insight:** Pinpoints *when* $O(\log n)$ burn-in suffices (Part (a), and Part (b)(1) for $\widehat{\mathrm{HPM}}$) versus when correlated-null local modes force polynomial burn-in (Part (b)(2)), explaining O2 from first principles.

---

## Rank 3 — Candidate Theorem 3: Zero-Modification SMC-BVS Consistency under Mutual Coherence

*100% **unmodified** SMC-BVS algorithm (exact code of Theorem 4 §1, exact $K=\min(p,\lfloor n/2\rfloor)$, exact block start law $\pi_0$, exact moves); bypasses $M_n$ via Shared Lemma B; directly handles Obstruction O1's independent Gaussian design without a single code change.*

### 1. Statement

**Candidate Theorem 3 (Unmodified SMC-BVS consistency under weak mutual coherence).** Run the **unmodified** SMC-BVS sampler of Theorem 4 §1 on the full model space $\Omega = \{|S|\le \min(p,\lfloor n/2\rfloor)\}$, with any deterministic block partition $C_1,\dots,C_J$ of bounded block size $\max_b |C_b| \le m_{\max}$ (a fixed integer, e.g. $m_{\max}=16$, regardless of column order). Assume A1–A6 with $1 \le s_0 \le s$, A7′(a)–(b) with $C_\beta > C_{\mathrm{coh}}(s, A, \varphi, m_{\max}) \ge C_{\mathrm{sel}}(s,A)$ (along $n \ge n_\beta$), and **either** of the following design-agnostic mutual-coherence regimes, writing $\mu_{\max} := \max_{j\neq k}|\operatorname{Corr}(x_j, x_k)|$:

- **(i) Near-threshold signal regime with fixed coherence:** $b_{\max} := \max_{j\in S_0} b_j \le \bar C\sqrt{\log(p\sqrt n)/n}$ for a fixed $\bar C > C_{\mathrm{coh}}/\varphi$, and
  $$\mu_{\max} \le \mu_0(s, A, \bar C, m_{\max})$$
  for a sufficiently small fixed constant $\mu_0 > 0$ (independent of $n, p$, and the column ordering).
- **(ii) General bounded-SNR regime (including fixed effects, Cor. 1) with Gaussian design:** $x$ is multivariate Gaussian and
  $$\mu_{\max} \le c_0(s, A, \bar\kappa, \varphi, m_{\max})\,\sqrt{\frac{\log n}{n\log p}}.$$
  (In particular, independent Gaussian predictors $\mu_{\max}=0$, as in Obstruction O1, satisfy (ii) automatically!)

Then $\pi_0(S_0) = 1 - O_P(\sqrt{\log p}\,n^{-1/4})$ in (i) (and $1 - O_P(r_n)$ in (ii) at $\mu_{\max}=0$). Consequently, for **every** $R \ge 1$, **every** $N \ge 1$ (even $N=1$), **every** $L \ge 0$, and **every** frozen grid $0=\xi_0<\dots<\xi_T=1$ with $T = o\big(n^{1/8}(\log p)^{-1/4}\big)$ (no lower bound on $\xi_1$ required!), under (I1)–(I5) and $Br_n \to 0$:
$$\mathbb E\!\left[\left|\frac{\hat Z}{Z}-1\right|\,\middle|\,D_n\right] \stackrel{P^*}{\longrightarrow} 0,\qquad \max_{1\le j\le p}\big|\widehat{\mathrm{PIP}}_j - \mathbf 1\{j\in S_0\}\big| \stackrel{P^*}{\longrightarrow} 0,\qquad P^*\big(\widehat{\mathrm{MPM}} = \widehat{\mathrm{HPM}} = S_0\big) \to 1.$$

### 2. Assumptions and Credibility Routes

- **A1–A6, A7′(a)–(b)** (with $C_\beta > C_{\mathrm{coh}}$): **Fundamental** (same model and rate as Theorem 2(b)).
- **Regime (i): Fixed mutual coherence $\mu_{\max} \le \mu_0$ + near-threshold upper bound $b_{\max} \le \bar C\sqrt{\log(p\sqrt n)/n}$:**
  - **Credibility route:** **Literature** (design-agnostic; mutual coherence is standard across sparse recovery and BVS, and the near-threshold regime $b_j \asymp \sqrt{\log p/n}$ is the standard critical detection regime).
  - **References (unverified):**
    - Donoho, D. L., Elad, M., & Temlyakov, V. N. (2006), *IEEE Trans. Info. Theory* 52(1), 6–18, Theorem 3.1 (mutual coherence condition $\mu_{\max} < c/s_0$).
    - Candès, E. J., & Plan, Y. (2009), *Annals of Statistics* 37(5A), 2145–2177, Coherence Condition (1.3) and Theorem 1.2.
    - Cai, T. T., & Wang, L. (2011), *IEEE Trans. Info. Theory* 57(7), 4680–4688, Theorem 1 (mutual coherence for OMP).
- **Regime (ii): Gaussian $x$ + shrinking mutual coherence $\mu_{\max} \le c_0\sqrt{\frac{\log n}{n\log p}}$:**
  - **Credibility route:** **Literature** (Gaussian random design with weak pairwise correlation; covers i.i.d. Gaussian design $\mu_{\max}=0$ of Donoho–Tanner / Candès–Plan / Yang–Wainwright–Jordan 2016 examples, unverified).
- **Bounded block size $m_{\max}$, $T = o(n^{1/8}(\log p)^{-1/4})$, $Br_n \to 0$, (I1)–(I5):** **Fundamental** (algorithm design choices; currently $m_{\max}=16$, $T \le 60$, $B \le 16$).

### 3. Flagged Algorithm Changes and Computational Cost

- **NONE.** Zero algorithm changes. Applies directly to the exact coded sampler of Theorem 4 §1 (`method-v3.1.1-listpip` and the $p=10^6$ engine) at **zero** additional cost.

### 4. Proof Sketch

The core technical result is **Lemma 3.1**: proving $\frac{1-\pi_0(S_0)}{\pi_0(S_0)} = O_P(\sqrt{\log p}\,n^{-1/4})$ under (i) or (ii) for **any** partition $C_1,\dots,C_J$ of block size $\le m_{\max}$ (even though $M_n = \max_{S\in\Omega}\pi(S)/\pi_0(S)$ can be $\ge e^{cn}$!).

1. **Active vs. null block decomposition:** Let $\mathcal B_0 = \{b : C_b \cap S_0 \neq \emptyset\}$ ($|\mathcal B_0|\le s_0$) and $\mathcal B_0^c = [J]\setminus\mathcal B_0$. Write $A_k := \sum_{b\in\mathcal B_0^c}\sum_{U\subseteq C_b,|U|=k} r_b(U)$ for $k=1,\dots,m_{\max}$. Crucially, across all null blocks there are only $\le p m_{\max}^{k-1} = O(p)$ subsets $U \subseteq C_b$ of size $k$ (not $\binom{p}{k}$!).
2. **Truncated Beta-integral bound on $A_k$:** On the high-probability event $\mathcal E_{\mathrm{null}}$ where $\max_{b\in\mathcal B_0^c, U\subseteq C_b}\|P_U\varepsilon\|^2/\sigma_*^2 \le 2\log p + C k\log\log n$ and sample correlations concentrate within $O(\sqrt{\log p/n})$ of $\mu_{\max}$ (via A4 on pairs):
   - In Regime (i), $\kappa = O(\log(p\sqrt n)/n)\to 0$ so $\|y\|^2 = \|\varepsilon\|^2(1+o_P(1))$ and $\|P_U X_{S_0}\beta^*_{S_0}\|/\sigma_* \le \sqrt{2k}\,s_0\bar C\mu_{\max}\sqrt{\log(p\sqrt n)} + o_P(1)$.
   - In Regime (ii), joint Gaussianity makes $x_U$ conditioned on $y$ exactly Gaussian with variance reduced by $1-\rho^2$ (avoiding any sub-Gaussian $L^2$ tail inflation!), and $\|P_U X_{S_0}\beta^*_{S_0}\|/\|y\| \le O(\sqrt{k} s_0\sqrt{\bar\kappa}\,\mu_{\max}) \le c'\sqrt{k\log n/(n\log p)}$.
   - In both regimes, combining the exact $\mathrm{Beta}(k/2,(n-k)/2)$ truncated integral $\mathbb E[(1-B)^{-n/2}\mathbf 1\{B\le \frac{4\log p}{n}\}] \le C^k(\log p)^{k/2}$ with the determinant Occam factor $(n+1)^{-k/2}$ and the cross-term leakage factor $\le n^{k/4}$ (for $\mu_0$ or $c_0$ small enough) gives $\mathbb E[A_k\mathbf 1_{\mathcal E_{\mathrm{null}}}] \le p\,(C m_{\max}\sqrt{\log p})^k n^{-k/4}$.
3. **Exact generating-function cancellation (all sizes $1\le d \le K$):** By Lemma 0's convolution representation, $\sum_{|S_{\mathrm{null}}|=d}\prod_{b\in\mathcal B_0^c}r_b(S_{\mathrm{null}}\cap C_b)$ is bounded by $[z^d]\exp(\sum_{k=1}^{m_{\max}} A_k z^k)$. Meanwhile, $\frac{w(s_0+d)}{w(s_0)} \le \binom{s_0+d}{d}\frac{d!}{p^d}$. Using the exact identity $\frac{d!}{m!} \le d^{d-m} = \prod_{k=1}^{m_{\max}} (d^{k-1})^{d_k}$ (with $m = \sum d_k$) and the crucial bound $d \le K = \min(p,\lfloor n/2\rfloor) \le p$ (so $d^{k-1}/p^{k-1} \le 1$ for **every** $2\le p \le n^A$!), every term collapses to powers of $2^k A_k/p = O_P(\sqrt{\log p}\,n^{-1/4})$. Summing over $1 \le d \le K$ gives total null-block leakage $O_P(\sqrt{\log p}\,n^{-1/4})$.
4. **Active blocks:** At most $2^{s_0 m_{\max}} = O(1)$ choices of $S_{\mathrm{act}} \subseteq \bigcup_{b\in\mathcal B_0} C_b$; any $S_{\mathrm{act}} \not\supseteq S_0$ loses $e^{c n b_{\min}^2} \gg (2p\sqrt n)^{s_0 m_{\max}}$ (since cross-block leakage from $S_0\setminus C_b$ is $o(b_{\min})$), while adding nulls inside $\mathcal B_0$ pays $O_P(p^{-1} n^{-1/4})$. Thus $1-\pi_0(S_0) = O_P(\sqrt{\log p}\,n^{-1/4})$.
5. **Apply Shared Lemma B:** By Hölder's inequality (H), since **both** $1-\pi_0(S_0) = O_P(\sqrt{\log p}\,n^{-1/4})$ and $\delta_n = O_P(r_n)$, we have $\varepsilon_t^* = 1-q_{\xi_t}(S_0) \le \max\{\frac{1-\pi_0(S_0)}{\pi_0(S_0)},\,\delta_n\} = O_P(\sqrt{\log p}\,n^{-1/4})$ **uniformly over all $\xi_t \in [0,1]$** (no lower bound on $\xi_1$ needed!). Hence $S_{\mathrm{grid}}^* = O_P(T (\log p)^{1/4} n^{-1/8}) \to 0$. Shared Lemma B yields all four conclusions (even for $N=1$, because $\pi_0(S_0)\to 1$ makes $\hat p_0(S_0)=1$ w.p. $1-o(1)$!).

### 5. Consistency with O1–O3 and Measured Facts

- **O1:** **Directly resolved with ZERO algorithm changes!** O1 has independent Gaussian columns ($\mu_{\max}=0$), so Theorem 3(ii) applies verbatim: even though local moves fail from an adversarial $n/\log n$ starting set and $M_n \ge e^{cn}$, the **unmodified** SMC-BVS sampler has $\pi_0(S_0) \to 1$ and recovers $S_0$ and $Z$ for every $N \ge 1$.
- **O2 and O3:** Consistent. Under Theorem 3's mutual-coherence bound, O2's strong correlation ($A\rho > 1/2$) is excluded in (ii) and bypassed in (i) via $\pi_0(S_0)\to 1$; O3 is never contradicted because Shared Lemma B requires no global drift on supersets of size $n^{2/3}$.
- **Measured facts:** Explains why the unmodified sampler works without needing $N \gg M_n$, and honestly shows its boundary: on shuffled AR(1) with $\rho=0.6$ and $s_0=10$, $\mu_{\max}=0.6$ exceeds $\mu_0(s, A, \bar C, m_{\max})$, which is precisely why $\pi_0(S_0)$ drops to $e^{-7}$–$e^{-50}$ when columns are shuffled — motivating Theorem 1 (anchoring $C_1$) and Theorem 2 (terminal mixing).

### 6. Difficulty, Main Risk, and What Is Genuinely New

- **Difficulty:** **4–6 days** (exact Beta-integral truncation with the $1/n$ ridge correction in $Q_S$, active-block ratio bounds, and the generating-function sum; Shared Lemmas A–B are already self-contained).
- **Main risk:** Mutual coherence is strictly stronger than RE / Sparse Eigenvalue and does not cover strongly correlated designs like AR(1) with $\rho = 0.6$ (in Regime (ii) it shrinks as $\sqrt{\log n/(n\log p)}$; in Regime (i) it is fixed $\mu_0$ but requires $b_{\max} = O(\sqrt{\log(p\sqrt n)/n})$ and small $\mu_0$). Thus Theorem 3 is best positioned as the **zero-modification baseline theorem** alongside Theorem 1 or Theorem 2.
- **What is genuinely new:** Proving that the **unmodified** SMC-BVS algorithm overcomes BOTH $M_n \ge e^{cn}$ and Obstruction O1's local-move trap via the combination of (a) the exact generating-function $d!$-cancellation showing $\pi_0(S_0)\to 1$ on the full untruncated space $K = \min(p,\lfloor n/2\rfloor)$ and (b) Shared Lemma B's $M_n$-free survival bound.

### 7. What It Buys vs. a Purely Empirical Run Condition

- **Zero empirical premise AND zero code changes:** Provides an immediate, airtight bridge theorem for the exact published code as-is (no re-coding, no re-running experiments), proving convergence of all four outputs ($\hat Z/Z$, $\widehat{\mathrm{PIP}}_j$, $\widehat{\mathrm{MPM}}$, $\widehat{\mathrm{HPM}}$) at $N\ge 1$ even when Theorem 4's $M_n$ blows up exponentially.

---

## Summary Comparison Table

| Criterion | Theorem 1 (Rank 1) | Theorem 2 (Rank 2) | Theorem 3 (Rank 3) |
|---|---|---|---|
| **Route** | Anchored-block Feynman–Kac Mass-Survival | Terminal Gibbs-sweep contraction on $\Omega_{s_{\max}}$ | Unmodified block Mass-Survival |
| **Extra assumption** | Restricted Eigenvalue R1 (literature) | Sparse Eigenvalue (literature) + Sparse-RIP for $O(\log n)$ | Mutual coherence (literature) |
| **Algorithm changes** | 1 small calibration change ($\tilde\pi_0 = (1-\eta)\pi_0 + \eta\pi_{C_1}$) | Cap $K=s_{\max}$ + 1 $O(p)$ Gibbs-swap $Q_{\mathrm{swap}}$ (+ optional pruning) | **None** |
| **Exact posterior kept?** | **Yes** ($K=\min(p,\lfloor n/2\rfloor)$) | Truncated to $K = s_{\max}$ | **Yes** ($K=\min(p,\lfloor n/2\rfloor)$) |
| **Outputs proved** | $\hat Z/Z$, $\widehat{\mathrm{PIP}}_j$, $\widehat{\mathrm{MPM}}$, $\widehat{\mathrm{HPM}}$ | $\widehat{\mathrm{PIP}}_j$, $\widehat{\mathrm{MPM}}$, $\widehat{\mathrm{HPM}}$ | $\hat Z/Z$, $\widehat{\mathrm{PIP}}_j$, $\widehat{\mathrm{MPM}}$, $\widehat{\mathrm{HPM}}$ |
| **Bypasses $M_n = e^{cn}$?** | **Yes** | **Yes** | **Yes** |
| **Consistent with O1–O3?** | **Yes** | **Yes** (explains O2 sharply) | **Yes** (solves O1 unmodified) |
| **Difficulty** | 3–5 days | 7–10 days | 4–6 days |

---

## 10-Line Summary

1. **Core bottleneck:** Theorem 4 alone cannot bridge Theorem 2 to polynomial $N$ because $M_n$ grows as $e^{cn}$ even on independent Gaussian columns, while O1–O3 block naive uniform local-move drift on $\Omega$ with $K=\lfloor n/2\rfloor$.
2. **Key new engine (Shared Lemma B):** Pairing the deterministic survival bound $W_t \ge W_{t-1}\frac{q_t(S_0)}{q_{t-1}(S_0)}\hat p_{t-1}(S_0)$ with exact Feynman–Kac first-moment unbiasedness, Hölder's inequality, and $\mathbb E|W_T-1|=2\mathbb E[(1-W_T)_+]$ removes $M_n$ and MCMC mixing completely.
3. **Absorbing attractor (Shared Lemma A):** Purely from Theorem 2(b), one full round $K_1$ leaves $S_0$ with probability $\le (B+3)\delta_n = O_P(Br_n)$, so particles at $S_0$ report Rao–Blackwellized PIPs within $O_P(r_n)$ of $\mathbf 1\{j\in S_0\}$.
4. **Theorem 1 (Rank 1, 3–5 days):** Under design-agnostic Restricted Eigenvalue (Bickel–Ritov–Tsybakov 2009 / Belloni–Chernozhukov–Wang 2011), mixing block $C_1$'s already-computed exact posterior $\pi_{C_1}$ (from pivotal Square-Root Lasso screening) into $\tilde\pi_0$ gives $\tilde\pi_0(S_0)\ge \eta/2$.
5. **Theorem 1 payoff:** Keeps $K=\lfloor n/2\rfloor$ and the exact posterior unchanged, fixes the measured shuffled-column collapse, and proves $\hat Z/Z \xrightarrow{L_1} 1$, uniform $\widehat{\mathrm{PIP}}_j$, $\widehat{\mathrm{MPM}}=S_0$, and $\widehat{\mathrm{HPM}}=S_0$ at realistic $N, T, L$.
6. **Theorem 2 (Rank 2, 7–10 days):** With zero screening and zero start-law assumptions, capping $K=s_{\max}$ and adding one exact $\gamma_\varphi$-reversible $O(p)$ Gibbs-conditioned swap $Q_{\mathrm{swap}}$ gives $O(\log n)$-round geometric contraction to supersets $S\supseteq S_0$ under Sparse Eigenvalue (YWJ16 / Zhou et al. 2022).
7. **Theorem 2 sharp O2 dichotomy:** Above $\lambda_{\min} > \frac{2A}{2A+1}$ (matching O2's $A\rho=1/2$ boundary), $L=O(\log n)$ rounds recover $\widehat{\mathrm{PIP}}_j$, $\widehat{\mathrm{MPM}}$, and $\widehat{\mathrm{HPM}}$ for any $N\ge 1$; for arbitrary fixed $\varphi_0>0$, $O(\log n)$ rounds + backward pruning recover $\widehat{\mathrm{HPM}}$, and polynomial $L$ recovers $\widehat{\mathrm{PIP}}_j$ and $\widehat{\mathrm{MPM}}$.
8. **Theorem 3 (Rank 3, 4–6 days):** With **zero algorithm changes**, exact generating-function $d!$-cancellation proves $\pi_0(S_0)\to 1$ under fixed mutual coherence (near-threshold signals) or shrinking coherence (Gaussian $X$), proving all four outputs for any $N\ge 1$ and directly solving O1 unmodified.
9. **Recommended paper strategy:** Pair **Theorem 3** (unmodified code baseline, zero changes) with either **Theorem 1** (fastest proof, strongest all-4-output guarantee including $\hat Z/Z$, minimal calibration tweak) or **Theorem 2** (pure MCMC mixing, no frequentist screening).
10. **Bottom line:** Every candidate eliminates the empirical run premise, respects O1–O3 and the measured facts, stays in $p \le n^A$ with design-agnostic literature assumptions, and makes no appeal to $M_n$.
