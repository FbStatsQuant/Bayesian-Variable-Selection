Overall: The mathematical arguments for parts 1–4 and Remark 4.1 are sound, complete, and faithful to the `v3.1.1` engine, requiring one notation fix in Lemma 5 (`[important]`) and six minor repairs covering equation numbering, code-bridge details, domain/edge-case wording, and citations.

### CN-1 `[important]` — Notation collision for $\gamma_0, \gamma_1, \gamma_s$ breaks lines 271–272 of Lemma 5
- **Location:** §1.1 (lines 56–57), §3.2 (line 265), Lemma 5 proof (lines 271–273).
- **Problem:** Section 1.1 defines $\gamma_0(S) = \varpi(S)\prod_b r_b(S\cap C_b)$ (total mass $\bar Z_0$) and $\gamma_\varphi = \gamma_0 e^{\varphi d}$ for $\varphi\in[0,1]$ (so $\gamma_1 = \varpi\,\mathrm{BF}$, total mass $\bar Z_1$). Section 3.2 then redefines $\gamma_s(g) := \pi_0 Q_1\cdots Q_s g$ with $\gamma_0 = \pi_0$ (total mass $1$) and $\gamma_1$ of total mass $\zeta_1$. Inside the proof of Lemma 5, both meanings are used in consecutive lines: line 271 writes "$t=0$ holds since $\gamma_0=\pi_0=q_0$, $\zeta_0=1$", while line 272 writes
  $$q_{t-1}(x)\bar G_t(x)=\frac{\gamma_0(x)e^{\xi_{t-1}d(x)}e^{\Delta_t(d(x)-b)}}{\bar Z_{\xi_{t-1}}},$$
  which holds only under the §1.1 meaning of $\gamma_0$ (under $\gamma_0=\pi_0$ the right-hand side is off by a factor of $\bar Z_0$).
- **Why it matters:** A core lemma proof uses the same symbol $\gamma_0$ for two different measures in adjacent lines, making the displayed identity literally false under the local definition in §3.2.
- **Concrete fix:** Rename the rescaled Feynman–Kac unnormalised measures in §3.2–§3.7 to $\Gamma_s(g):=\pi_0 Q_1\cdots Q_s g$ (with $\Gamma_0=\pi_0$), reserving $\gamma_\varphi$ exclusively for the unnormalised tempered weights of §1.1.

### CN-2 `[minor]` — Misnumbered equation `(3.12)` and forward reference in Remark 4.1(e)
- **Location:** §2 Remark 4.1(e) (line 199), §3.7 (lines 363, 375, 379, 387, 404).
- **Problem:** Equation tags jump from `(3.4)` (line 363) to `(3.12)` (line 375), then revert to `(3.5)` (line 379) and `(3.6)` (line 387). In addition, Remark 4.1(e) in §2 points to `(3.12)` for $\Sigma$ before the internal proof notation ($\zeta_t,\mu_t,H_t^f$) is introduced.
- **Why it matters:** Out-of-order numbering (a unification artefact) hinders cross-referencing, and Remark 4.1(e) should signpost where $\Sigma$ is defined.
- **Concrete fix:** Renumber sequentially: `(3.5)` for $\mathcal V(f,g)$ and $\Sigma$ (line 375), `(3.6)` for the $L^2$ consistency bound (line 379), and `(3.7)` for the one-stage characteristic-function bound (line 387); update the references on lines 199 and 404 (and write "given explicitly in §3.7 (3.5)" in Remark 4.1(e)).

### CN-3 `[minor]` — Code-bridge details: O1(i)–(ii) are verified in the code, and post-island guard checks are omitted
- **Location:** §1.5 (I3) (line 115), §1.6 (lines 128, 141), §3.8 (line 410), §5 O1(i)–(ii) (line 440).
- **Problem:**
  1. §1.5 (I3) and §5 O1(i)–(ii) leave `v3_start.h` (before line 153) and the neighbour-graph construction in `v3_blocks.h` unchecked. Direct inspection of the engine code confirms both: `v3_start.h:76–151` (`build_tables`, `build_start`) computes the exact $r_b$, $e_b$, $F_b$, $\bar Z_0$ (via `lk[k] = D.logprior[k] + st.logF[J][k]`), and conditional CDFs of Lemma 0, and `draw_pi0` (`v3_start.h:168–173`) skips blocks with $j_b=0$ in step (iii) where the unique subset is $\emptyset$; `v3_blocks.h:149–173` (`neighbour_graph`) excludes self-loops (`l != j`) and explicitly symmetrises the graph (`N[j].push_back(l); N[l].push_back(j);`, sorted and deduplicated).
  2. §1.6 (line 141) and §3.8 (line 410) cite only the bridge-stage guard check `v3_engine.h:335–338`, omitting the island-partial break and the two post-island guard checkpoints in `v3_core.cpp:451, 459, 480` (after `local_search` and after `ls0`). Those checkpoints also only set `status = "resource_limit"` and do not alter particles, weights, increments, or the ledger on completion, so the §3.8 argument remains valid.
- **Why it matters:** Closing already-true code premises strengthens model fidelity, and listing all guard checkpoints inside `cpp_final_run` makes the §3.8 transfer claim accurate to the code.
- **Concrete fix:** Update §1.5 (I3), §1.6, and §5 O1(i)–(ii) with the verified line ranges `v3_start.h:76–151` and `v3_blocks.h:149–173` (noting the $j_b=0$ skip in Lemma 0 alongside the $s_b=0$ skip), and cite `v3_core.cpp:451, 459, 480` alongside `v3_engine.h:335–338` in §1.6 and §3.8.

### CN-4 `[minor]` — Block-table domain $|U|\le K$ in §1.1 and Lemma 0
- **Location:** §1.1 (line 55), Lemma 0 (line 64).
- **Problem:** Line 55 writes $r_b(U)=\mathrm{BF}(U)>0$ for all $U\subseteq C_b$, and Lemma 0 sums over $U\subseteq C_b$, $|U|=j$, even though $\mathrm{BF}$ is only defined on $\Omega=\{S:|S|\le K\}$ and §1.1 does not restrict $|C_b|\le K$. (In production $|C_b|\le B=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)\le\min(\lfloor n/2\rfloor,p)=K$ for every $n\ge3,p\ge1$; for general partitions with $|C_b|>K$, `v3_start.h:92, 107` skips $|U|>K$ and caps $j\le\min(|C_b|,K)$.)
- **Why it matters:** Without the $|U|\le K$ restriction, $r_b(U)$ invokes $\mathrm{BF}(U)$ outside $\Omega$ when a partition has a block larger than $K$.
- **Concrete fix:** Restrict line 55 to $U\subseteq C_b$ with $|U|\le K$ (noting that production blocks satisfy $|C_b|\le B\le K$), and restrict $e_b(j)$ in Lemma 0 to $0\le j\le\min(|C_b|,K)$.

### CN-5 `[minor]` — Four local precision slips (Remark 4.0, Lemma 1(a), §3.1 filtration, §3.7 Step 4)
- **Location:** §1.6 Lemma 1(a) (line 149), §2 Remark 4.0 (lines 188–190), §3.1 (line 214), §3.7 Step 4 (line 391).
- **Problem:**
  1. *Remark 4.0 (lines 188–190):* Calls $\mathbb P(\hat Z_r/Z\le a)\le (M_n-1)/(M_n-a)$ "all that unbiasedness gives", whereas unbiasedness and positivity alone give no upper bound $<1$; the inequality uses unbiasedness *together with* $\hat Z_r/Z\le M_n$. Also, the remark opens with $\hat Z$ and switches to $\hat Z_r$ in the display, even though the identical bound holds for the pooled $\hat Z/Z$ (since $0<\hat Z/Z\le M_n$ and $\mathbb E[\hat Z/Z]=1$).
  2. *Lemma 1(a) (line 149):* Defines $\mathcal G_n=\sigma(U_1,\dots,U_n)$ without stating $\mathcal G_0$ trivial for $n=0$, which is needed when $\tau=0$ (the first operation).
  3. *§3.1 (line 214):* Defines $\mathcal F_t$ for $0\le t<T$ as generated by all operations "up to the end of the stage-$t$ rounds", whereas stage $0$ has no rounds (only the start draws $X_0^{1:N}$).
  4. *§3.7 Step 4 (line 391):* Invokes "bounded convergence" for $\mathbb E|e^{-\theta^2 v_t^N/2}-e^{-\theta^2 v_t/2}|\to0$ when Step 2 proves only $v_t^N\to v_t$ *in probability* (valid because the integrand is bounded by $2$, i.e. bounded convergence in probability).
- **Why it matters:** None affects correctness of the theorem, but tightening these four sentences removes ambiguity for a referee.
- **Concrete fix:** (1) State the Remark 4.0 bound for both $\hat Z_r/Z$ and $\hat Z/Z$ and write "this is all that unbiasedness and the upper bound $M_n$ give"; (2) specify $n\ge0$ with $\mathcal G_0$ trivial in Lemma 1(a); (3) write "$\mathcal F_0=\sigma(X_0^{1:N})$, and for $1\le t<T$..." in §3.1; (4) write "bounded convergence in probability (integrand $\le2$)" in §3.7 Step 4.

### CN-6 `[minor]` — Citation verification (O7) and Chopin covariance identity (O8)
- **Location:** §3.5 (line 318), §3.7 (lines 395, 404), §5 O7–O8 (lines 446–447), §6 (lines 454–465).
- **Problem:**
  1. *O7:* Web check against Chapter 2 of van der Vaart (1998) confirms **Theorem 2.13** (Lévy's continuity theorem) and **Lemma 2.8** (Slutsky's lemma). However, the numbering "Lemma 2.2" for Hoeffding's lemma in Boucheron, Lugosi and Massart (2013) could not be confirmed from an authoritative primary copy (secondary citations vary). Since Lemma 7 is proved in full in the text and Hoeffding (1963) (DOI `10.1080/01621459.1963.10500830`, verified) is already cited, keeping an unverified lemma number in BLM (2013) is unnecessary.
  2. *O8:* The identification of Chopin's (2004) eq. (9) covariance with the inclusion block $(\Sigma_{kl})_{k,l\ge1}$ is left unverified in O8, although it follows in a few lines: for $f=h_j-\mathrm{PIP}_j$ we have $\mu_t(H_t^f)=0$ for all $t$, so setting $w_t:=q_t/q_{t-1}=\bar G_t/(\zeta_t/\zeta_{t-1})$ and $\tilde H_t:=M\zeta_t H_t^f$ ($\tilde H_T=f$, $\tilde H_{t-1}=w_t\mathsf K_t\tilde H_t$) yields $\mathcal V(f,f)=\bar\pi(f^2)+\sum_{t=0}^{T-1}q_t\big(w_{t+1}^2(\mathsf K_{t+1}\tilde H_{t+1})^2\big)$, which matches Chopin's backward recursion $\tilde V_{s+1}(\phi)=V_s(\mathsf K_{s+1}\phi)+\mu_{s+1}(\phi^2)$ and $V_{s+1}(\phi)=\tilde V_{s+1}(w_{s+2}\phi)$ using $q_s K_s=q_s$ and $q_T\mathbf K_T=\bar\pi$.
- **Why it matters:** Keeps every theorem/lemma number strictly verified and closes O7 and O8.
- **Concrete fix:** Mark van der Vaart (1998) Theorem 2.13 and Lemma 2.8 as verified; for Boucheron, Lugosi and Massart (2013) cite Chapter 2 without the unverified "Lemma 2.2" tag (or omit it since Hoeffding 1963 and the in-text proof suffice). Optionally include the 4-line recursion check in §3.7 to close O8.

### CN-7 `[minor]` — Sharpness of Part 2 when $N<T$ and Part 4 dependent-island exponential bound
- **Location:** §2 Theorem 4 Part 2 (line 176), Part 4 (line 181), Refinements (line 202).
- **Problem:** Part 2 is stated for all $N\ge1$ as $\operatorname{Var}(\hat Z_r/Z)\le T(M_n-1)/N$, which is strictly weaker than the one-line proved bound (R1), $(M_n-1)\min\{1,T/N\}$ (and divided by $R$ for independent islands), whenever $N<T$. Likewise, Part 4 states the exponential bound $\exp\{-RN(T+L+5)\Pi(S\mid D_n)/M_n\}$ only in the independent-islands line, though the one-island version $\exp\{-N(T+L+5)\Pi(S\mid D_n)/M_n\}$ follows identically.
- **Why it matters:** Preserving `THM4.md`'s displayed inequalities is a deliberate editorial choice (§0), so this is not an error, but for sharpness the judge should note that the proof supports the strictly tighter $\min\{1,T/N\}$ factor in the small-$N$ regime permitted by "$N\ge1$".
- **Concrete fix:** Either keep `THM4.md`'s display unchanged and add a brief pointer in Part 2 to `(R1)` for $N<T$, or fold $\min\{1,T/N\}$ into Part 2 (and add the matching exponential bound on the first display of Part 4 if desired).
