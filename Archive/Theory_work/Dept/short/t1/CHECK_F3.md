# CHECK_F3: independent checks for CP-B (Team T1)

Checker: F3 (Fable 5.2, Claude Work). I wrote none of the text checked here. One section per part; updated as each
part is finished. Status line per part at its head.

| Part | Object | Verdict |
|---|---|---|
| A | tex core `A0i_cited_proofs.tex` l.402–683 on its merits, at $\kappa_0=\frac12$ | **CORRECT** (no error, no gap that affects the result; one cosmetic remark) |
| C | removal of the older misspecification branch, commit `a3d846e9` | **PASS** (one optional wording fix, C-F1; nothing blocks a rebase on it) |
| B1 | `tex/T1_core.tex` against A0d l.18–25, 48–73 and A0i l.141–160, 402–683 | **PASS WITH FIXES** (1 small required fix, 1 optional, notes stale on one label; a port condition) |
| B2 | `tex/T1_thm1.tex` against `A1_thm1.tex` l.1–455, `A0f_proof_D.tex`, THM1.md Part A | **PASS WITH FIXES** (1 small required fix; the theorem, notes 3, 5, 8 and Cor 2(i) follow as signed) |
| B3 | `tex/T1_contraction.tex` against A0d l.123–158, A0i l.684–813; `T1_alt_E2.tex` | **PASS** (1 optional clarification); alternate paragraph: mathematics CORRECT, its list needs 2 corrections |
| B4 | `tex/T1_design.tex` against A0d l.75–122, A0i l.18–48, 203–401, A0c l.292–315, A0e l.1–89 | **PASS WITH FIXES** (1 required fix: a false inequality sign at l.98; 1 optional) |
| B5 | `tex/T1_scale_hell.tex` against A0c l.128–291 | **PASS** (1 recommended one-clause addition) |

| Fix-check | fixes at `298f244f`; `tex_wp/T1_bridge.tex`; `tex_wp/postfix_cpb.py` | **PASS** on all three (section at the end); nothing to replace |
| O1a | `tex_wp/O1a/T1_contraction.tex`, `tex_wp/O1a/T1_thm1.tex`, remark `T1s:rem-sm` against Lean `84d9bdd7` | **PASS WITH FIXES** (three wording fixes, one required; section at the end) |
| CP-B gaps (Neon mechanical pre-check) | Prop S move (`c1ee9f97`), Prop C deletion, `CORRESPONDENCE_INDEX.md` (80 rows) | **PASS** (Prop S), **PASS** (Prop C), **PASS WITH FIXES** (correspondence: bookkeeping only; gating read covered by HQ's CP-B consultants) |

No unit fails. Required fixes, all one line each: B1-F1 (`T1_core.tex` l.103–104), B2-F1 (`T1_thm1.tex` l.96–97),
B4-F1 (`T1_design.tex` l.98). Everything else is optional or a note for the port.

---

## Part A. The tex core on its merits (`A0i_cited_proofs.tex` l.402–683)

**Status: done, 2026-12-09. Verdict: CORRECT.** Every inequality was re-derived by hand from the definitions in
`eq:B-aux-CX`, `eq:B-aux-nX`; the arithmetic was then run on 158,837 random parameter points
($\bar s\in\{0,\dots,8\}$, $\sz\le\bar s$, $A\in[1,6]$, $\mathsf B\le50$, $\mathsf B'\le100$, $\log n\in[8,60]$,
$M_X\log n\le t\le\sqrt n$, $2\le p\le n^A$): 0 failures. The auxiliary lemmas are taken as stated (A0i l.18–188,
`lem:B-score`); where the core uses one, I checked that the use matches the statement.

### A.1 Constants, onset and (`eq:B-aux-sandwich`) (l.408–440)

| Claim | Check | Verdict |
|---|---|---|
| $n_X$ finite | at $t=\sqrt n$: $\eta_1\sim2n^{-1/4}$, $t\log n/(n-1)\sim n^{-1/2}\log n$, so $\eta_2\to0$ and $\mathsf u_{n,t}\to1$ | CORRECT |
| $\eta_1+4t/(n-1)\le\eta_2$ | $\eta_2-\eta_1=(C_{X,1}C_{X,2}+4)t\log n/(n-1)$ and $(C_{X,1}C_{X,2}+4)\log n\ge4$ | CORRECT |
| $\eta_2\le\frac1{11}$ | $(n+2a_0)/(n-1)\ge1$ gives $1/(1-\eta_2)\le\mathsf u_{n,t}\le1+\frac1{8A+2}\le\frac{11}{10}$ ($A\ge1$) | CORRECT |
| $\mathsf c_A\mathsf u_{n,t}\le1-\frac1{8A+4}$ | $\frac{4A+1}{4A+2}\cdot\frac{8A+3}{8A+2}=\frac{8A+3}{8A+4}$ | CORRECT |
| $\sqrt{t/n}\le1/C_{X,7}\le\frac1{22}$ | $t/n\le n^{-1/2}\le C_{X,7}^{-2}$; $C_{X,7}=2(2b_++C_{X,6}+11)\ge22$ | CORRECT |
| $C_{X,5}t/(8n)\le1$ | $t/n\le C_{X,7}^{-2}\le(2C_{X,5})^{-2}$, so the left side is $\le1/(32C_{X,5})$ | CORRECT |
| $C_{X,7}\ge2C_{X,6}\ge2C_{X,5}\ge22$ | $C_{X,6}=C_{X,3}+2\sqrt{2C_{X,4}C_{X,5}}+C_{X,5}$; $C_{X,5}\ge48/\log2=69.2$ | CORRECT |
| monotone in $t$ | $\eta_1$, $\eta_2$ increase with $t$; $\mathsf u_{n,t}$ increases with $\eta_2<1$; so the conditions at $t=\sqrt n$ give them for $1\le t\le\sqrt n$ | CORRECT |
| dependence | $C_{X,1},C_{X,3},\dots,C_{X,7},C_X$ contain no $\bar s$ (functions of $(A,\mathsf B,\mathsf B')$ and $a_0,b_0$). $C_{X,2}$, $C_{X,8}$, $M_X$ are nondecreasing in $\bar s$. $n_X$: each condition of (`eq:B-aux-nX`) and the floor $\max\{e^8,2\bar s,4(\bar{\mathsf B}+1)\}$ is harder for larger $\bar s$ ($\eta_2$ through $C_{X,2}$), so the set of admissible onsets shrinks and $n_X$ is nondecreasing in $\bar s$ | CORRECT |

So "apply the lemma once at $\bar s=s$" gives the same $C_X$ as any $\bar s\le s$ and the largest $M_X$, $n_X$.

### A.2 Statement and notation (l.442–470)

- $\Sz\in\Om$: $\sz\le\bar s\le n/2$ and $\sz$ is an integer, so $\sz\le\lfloor n/2\rfloor$; $\sz\le p$. CORRECT.
- $\Pi(S)\le\mathsf q(S)/\mathsf q(\Sz)$ for $S\in\Om$: `lem:B-score`(a) with $2b_0+\SSq_S=(2\hat b+\mathsf Q_S)/s_y^2$; the factor
  $s_y^{2\bar a_n}$ is common to all models. CORRECT.
- $t\ge M_X\log n\ge\max\{16,\log n\}$, $\log n\ge8$ ($n\ge e^8$). CORRECT.
- $P_S\mathsf e=P_Se$, $\mathsf M^{(c)}_S\mathsf e=\mathsf M^{(c)}_Se$, $u^\top\mathsf e=u^\top e$ for $u\in\one^\perp$, and
  $(I-\mathsf M_S)\mu\in\one^\perp$. CORRECT.
- "the posterior probabilities below are continuous functions of $e$, hence measurable" (l.468). The claim is true
  (off $\{\mathsf y=0\}$ the model probabilities are continuous; for the conditional probabilities of $\mathcal U_t$
  given $S$, write the draw as at A0i l.765–767 and use that the boundaries $\{\norm{\cdot}^2=C_Xt\}$,
  $\{\abs{\sigma^2-1}=C_X\sqrt{t/n}\}$ are null for the fixed law of $(e',\mathsf G)$), but the text gives no argument.
  Only measurability is used, and it is proved in full where the lemma is applied (A0i l.759–769). **Cosmetic
  remark, not a gap in the result.**

### A.3 Step 1 (l.472–490): CORRECT

- $\frac12\mathsf z(\phi')-\mathsf z(\vartheta^*_S)\le\mathsf z(\vartheta^*_S+\phi')\le2\mathsf z(\phi')+2\mathsf z(\vartheta^*_S)$: $\mathsf z$ is a
  squared Euclidean norm of $(X_S\phi,\phi)$.
- With `lem:B-aux-ridge`(a) at $c=1$, $c=2$, $c=\frac12$ and $\mathsf z(\vartheta^*_S)\le n\bar{\mathsf B}$:
  $\mathsf e^\top(I-\mathsf M^{(1/2)}_S)\mathsf e-\bar{\mathsf B}\le\mathsf Q_S\le\mathsf e^\top(I-\mathsf M^{(2)}_S)\mathsf e+2\bar{\mathsf B}$; and
  $\mathsf Q_{\Sz}\le\norm{\mathsf e}^2+\bar{\mathsf B}$ at $\phi=\vartheta^*_{\Sz}$ (also when $\sz=0$: both sides are
  $\norm{\mathsf e}^2$).
- $0\preceq\mathsf W_J\preceq P_{\Sz\cup J}$: $\mathsf M^{(2)}_{\Sz}\preceq\mathsf M^{(1/2)}_{\Sz}\preceq\mathsf M^{(1/2)}_{\Sz\cup J}\preceq P_{\Sz\cup J}$
  (`lem:B-aux-ridge`(b)); hence eigenvalues in $[0,1]$ and range inside that of $P_{\Sz\cup J}$, rank $\le\sz+\abs J$.
- $0\le\mathsf Q_{\Sz}-\mathsf Q_{\Sz\cup J}\le e^\top\mathsf W_Je+3\bar{\mathsf B}$: upper bound at $S=\Sz$ minus lower bound at
  $S=\Sz\cup J$.

### A.4 Step 2 (l.492–530): CORRECT

| Claim | Recomputation |
|---|---|
| (G1) fails w.p. $\le2e^{-t}$ | $\norm{\mathsf e}^2\sim\chi^2_{n-1}$; `lem:B-aux-chi`(a) at $x=t$; $(n-1)\eta_1=2\sqrt{(n-1)t}+2t$ |
| (G2) fails w.p. $\le0.59e^{-t}$ | dof $\le k$; $\P(\chi^2>2k+3x)\le e^{-x}$ at $x=k(\log p+1)+t$; at most $p^k$ sets; $\sum_{k\ge1}e^{-k}=1/(e-1)=0.582$ |
| $2k+3x\le(3A+5)k\log n+3t$ | $2k+3x=k(5+3\log p)+3t$, $\log p\le A\log n$, $5\le5\log n$ |
| (G3) fails w.p. $\le1.17e^{-t}$ | variance $\norm{(I-\mathsf M_S)\mu}^2\le\mathsf d_S$ ($0\preceq I-\mathsf M_S\preceq I$); $2e^{-x_k}$ per set, $p^k$ sets, $2e^{-t-1}\sum_{k\ge0}e^{-k}=2/(e-1)\,e^{-t}=1.164e^{-t}$ |
| $\P_e(\mathcal G_t^c)\le4e^{-t}$ | $2+0.582+1.164=3.746$ |
| (2a) $\norm{\mathsf e}^2\le\frac{12}{11}(n-1)$ | (G1), $\eta_1\le\frac1{11}$ |
| (2a) $s_y^2\ge\frac12$ | (G3) at $S=\emptyset$ ($x_0=t+1$, $\mathsf d_\emptyset=\norm\mu^2$) and $2ab\le a^2+b^2$: $\norm{\mathsf y}^2\ge\norm{\mathsf e}^2-2(t+1)\ge(n-1)(1-\eta_1-\frac{4t}{n-1})\ge(n-1)(1-\eta_2)\ge\frac{10}{11}(n-1)$ |
| (2a) $s_y^2\le3(\mathsf B+1)$ | $2n\mathsf B\le3\mathsf B(n-1)$ for $n\ge3$; $\frac{24}{11}\le3$ |
| (2b) $\abs S\le m+\sz\le C_{X,2}t$ | $m+\sz\le3\sz+1+\{\sz(A+1)+5\}t/\log2$ (using $\log n\le t$); $3\sz+1\le(2\bar s+1)t+\bar st/\log2$ for $t\ge1$. Slack: $C_{X,2}$ has $A+2$ where $A+1$ would do |
| (2b) $\mathsf Q_S\ge(n-1)(1-\eta_2)$ | Step 1, $\mathsf M^{(1/2)}_S\preceq P_S$, (G1), (G2) at $T=S$ ($1\le\abs S\le\min\{p,m+\sz\}$), $3t+\bar{\mathsf B}\le4t\le4t\log n$ ($\bar{\mathsf B}\le M_X\le t$) |
| (2b) $\bar a_n/\mathsf Q_S\le\mathsf u_{n,t}/2$ | definition of $\mathsf u_{n,t}$ |
| (2c) $\sz+j_t\le m$ | $32/\log n\le4\le3/\log2=4.33$; $j_t\le\lceil3t/\log2\rceil\le\lceil\mathsf N(t)/\log2\rceil$; $\abs S\le K$ |
| (2c) $\abs S\log n\le34t$ | $\abs S\le\sz+1+32t/\log n$; $(\bar s+1)\log n\le2t$ ($\bar s=0$: $\log n\le t$; $\bar s\ge1$: $(A+1)\bar s\ge\bar s+1$) |
| (2c) $\norm{P_Se}^2\le C_{X,3}t$ | (G2): $C_{X,1}\cdot34t+3t$ |
| (2c) $x_{\abs S}\le C_{X,4}t$ | $\abs S(\log p+1)+t+1\le(A+1)\abs S\log n+2t\le\{34(A+1)+2\}t$ |

### A.5 Step 3 (l.532–561): CORRECT

- $2^{-m}\le2^{-\sz}(2p)^{-\sz}(n+1)^{-(\sz+2)/2}e^{-3t}$ when $m<K$: $m\ge\sz+\mathsf N(t)/\log2$ and $2^{-\mathsf N/\log2}=e^{-\mathsf N}$.
- $\E_e\mathsf H_t\le\sum_{k>m}\binom pkw(k)\le2^{-m}$: $\mathsf y$ has density $\mathsf f>0$ on $\one^\perp$, each
  $\mathsf m_{b_-}(S;\cdot)$ integrates to 1 (`lem:B-aux-mix`), at most $\binom pk$ models of size $k$,
  `lem:B-aux-tail`(a) ($m\ge0$ an integer). Markov gives $\P_e(\mathcal H_1^c)\le e^{-t}$.
- $\mathsf q(S)\le w(\abs S)\mathsf m_{b_-}(S;\mathsf y)/\mathsf C_n(b_-)$ on $\mathcal G_t$: $\hat b\ge b_-$ (2a) and the definition of
  $\mathsf m_c$. $\mathsf q(\Sz)\ge w(\sz)(n+1)^{-\sz/2}(2\mathsf x)^{-\bar a_n}$: $\mathsf D_{\Sz}\le(n+1)^{\sz}$, $\hat b\le b_+$,
  $\mathsf Q_{\Sz}\le\norm{\mathsf e}^2+\bar{\mathsf B}$.
- The display: $\mathsf f(\mathsf y)/\mathsf C_n(b_-)\cdot(2\mathsf x)^{\bar a_n}
  =\Gamma(a_0+\frac12)b_-^{-(a_0+1/2)}\,\mathsf x^{\bar a_n}e^{-\norm{\mathsf e}^2/2}/\Gamma(\bar a_n)$: the powers of $2$ and of
  $2\pi$ cancel exactly. Recomputed.
- $\mathsf x^a/\Gamma(a)\le a\,e^{\mathsf x}$: $\Gamma(a+1)\ge a^ae^{-a}$; $e^a(\mathsf x/a)^a=\exp\{a+a\log(\mathsf x/a)\}\le e^{\mathsf x}$.
  With $\mathsf x=b_++\bar{\mathsf B}/2+\norm{\mathsf e}^2/2$ the factor $e^{\norm{\mathsf e}^2/2}$ cancels against $\mathsf f$.
- $(n+1)^{\sz/2}\mathsf H_t/w(\sz)\le2(n+1)^{-1}e^{-2t}$ on $\mathcal H_1$: `lem:B-aux-tail`(b) and the bound on $2^{-m}$
  (the product is $2\cdot2^{-\sz}(n+1)^{-1}e^{-2t}$). $\bar a_n\le n+1$.
- $c_\sharp=2\Gamma(0.51)\,(0.005)^{-0.51}=51.845<52$. **The margin is 0.3%: the value depends on $a_0=b_0=0.01$
  exactly.** $t\ge5+\bar{\mathsf B}\ge\log52+b_++\bar{\mathsf B}/2$: $\log52=3.951$, $b_+=0.03(\mathsf B+1)$, and
  $1.019+\bar{\mathsf B}/2-0.03\mathsf B\ge0$.

### A.6 Step 4 (l.563–609): CORRECT

- $\mathsf q(S)\le(2p)^{\sz}(n+1)^{\sz/2}\mathsf q(S^+)$: `lem:B-aux-prior`(a) with $\abs{S^+}-\abs S\le\sz$;
  `lem:B-aux-det`(b); $\mathsf Q_{S^+}\le\mathsf Q_S$. At most $2^{\sz}$ sets $S$ per $S^+$. $\abs J>j_t$ because
  $\abs J\ge\abs S-\sz$. So $\Pi(\mathcal M_2)\le\mathsf A_n\mathsf Y_t$ on every data set with $\mathsf y\ne0$.
- $(1+x)^{\bar a_n}\le e^{\bar a_nx}$ with $x=(\mathsf Q_{\Sz}-\mathsf Q_S)/(2\hat b+\mathsf Q_S)\ge0$, then (2b) and Step 1.
- Gaussian chaos: $\mathsf c_A\mathsf u_{n,t}\mathsf W_J$ has at most $\sz+j$ nonzero eigenvalues, each
  $\le1-\frac1{8A+4}$; each factor $(1-\lambda)^{-1/2}\le(8A+4)^{1/2}$; $e^{\mathsf c_A\mathsf u_{n,t}3\bar{\mathsf B}/2}\le e^{3\bar{\mathsf B}/2}$.
- Jensen with (ND; $c_D,m$): the range $j_t<j\le\min\{m,p-\sz\}$ is inside $1\le j\le\min(m,p-\sz)$.
- `lem:B-aux-tail`(c) raised to the power $\mathsf c_A<1$: $\le2(j+1)^{\sz}$; $\binom{p-\sz}j^{1-\mathsf c_A}\le n^{A(1-\mathsf c_A)j}$.
- $A(1-\mathsf c_A)-\mathsf c_A/2=\frac{A}{4A+2}-\frac{4A+1}{2(4A+2)}=-\frac14$. $c_D^{-\mathsf c_Aj/2}\le c_D^{-j/2}$ ($c_D\le1$).
- $\mathsf v_n\le e^{-\bar s}n^{-1/8}$ (`eq:B-aux-nX`), $(j+1)^{\sz}\le e^{\bar sj}$, $n^{-1/8}\le e^{-1}\le\frac12$:
  $\sum_{j>j_t}\le2n^{-(j_t+1)/8}\le2e^{-4t}$ because $(j_t+1)\log n>32t$.
- $\mathsf A_n=4^{\sz}p^{\sz}(n+1)^{\sz/2}\le4^{\bar s}n^{(A+1)\bar s}\le4^{\bar s}e^t$.
- Markov at power $\mathsf c_A$: $(4^{\bar s}e^{2t})^{\mathsf c_A}\le4^{\bar s}e^{2t}$ (base $\ge1$), times
  $4e^{3\bar{\mathsf B}/2}(8A+4)^{\bar s/2}e^{-4t}$, equals $C_{X,8}e^{-2t}\le e^{-t}$ ($t\ge\log C_{X,8}$).

### A.7 Step 5 (l.611–634): CORRECT

- Expansion of $\mathsf Q_S$; (G3) with $\abs S\le m$ (2c); $\mathsf e^\top(I-\mathsf M_S)\mathsf e\ge\norm{\mathsf e}^2-\norm{P_Se}^2$.
- The bracket: $2\sqrt{2C_{X,4}/C_{X,5}}\le\frac12$ ($C_{X,5}\ge32C_{X,4}$), $C_{X,3}/C_{X,5}\le\frac18$,
  $\bar{\mathsf B}/C_{X,5}\le\frac18$; so it is $\ge\frac14$. The term $\bar{\mathsf B}\le\mathsf d_S\bar{\mathsf B}/C_{X,5}$ uses
  $\mathsf d_S>C_{X,5}t\ge C_{X,5}$ ($t\ge1$). **The source leaves this implicit; it is true** (the core writer's doubt).
- $2\hat b+\mathsf Q_{\Sz}\le2b_++\bar{\mathsf B}+\frac{12}{11}(n-1)\le2n$: with $\bar{\mathsf B}+1\le n/4$ the left side is
  $\le1.36n$.
- $(1+x)^{-\bar a_n}\le\exp\{-\frac n2x\log2\}$ for $x=C_{X,5}t/(8n)\le1$; $(\log2)C_{X,5}/16\ge3$ iff $C_{X,5}\ge48/\log2$.
- $\Pi(\mathcal M_3)\le2\cdot2(2p)^{\sz}(n+1)^{\sz/2}e^{-3t}\le4\cdot2^{\bar s}e^{-2t}\le e^{-t}$ ($4\cdot2^{\bar s}\le4^{\bar s+1}\le C_{X,8}\le e^t$).

### A.8 Step 6 (l.636–675): CORRECT

- Conditional laws: `lem:B-score`(h); $X_S\vartheta_S\mid\sigma^2\sim\Normal(\mathsf M_S\mathsf y,\sigma^2\mathsf M_S)$.
- Centre: $\norm{\mathsf M_Se}\le\norm{P_Se}$ ($\mathsf M_S=\mathsf M_SP_S$, $\mathsf M_S\preceq I$);
  $\norm{\mathsf M_S\mathsf y-\mu}^2\le2C_{X,3}t+2C_{X,5}t$.
- Scale: $\abs{\mathsf Q_S-\norm{\mathsf e}^2}\le C_{X,5}t+2\sqrt{2C_{X,4}C_{X,5}}\,t+C_{X,3}t=C_{X,6}t$;
  $\abs{2\hat b+\mathsf Q_S-n}\le2b_++1+C_{X,6}t+2\sqrt{(n-1)t}+2t\le(2b_++C_{X,6}+5)\sqrt{nt}$ for $1\le t\le n$.
- Variance: $\IG(\bar a_n,\beta)=\beta/\mathrm{Gamma}(\bar a_n)$, $\mathrm{Gamma}(a_0+\frac n2)=\mathsf G_1+\mathsf G_2$;
  three tails of $e^{-t}$; $\abs{2\mathsf G/n-1}\le2\sqrt{t/n}+4t/n\le6\sqrt{t/n}\le\frac6{22}$;
  $\abs{\sigma^2-1}\le\{(2b_++C_{X,6}+5)+6\}\sqrt{nt}/(n/2)=C_{X,7}\sqrt{t/n}\le1$.
- Coefficients: $2\abs S+3t\le68t+3t=71t$ ($\abs S\le34t$).
- $\norm{X_S\vartheta_S-\mu}^2\le2\sigma^2\cdot71t+2\cdot2(C_{X,3}+C_{X,5})t\le4(71+C_{X,3}+C_{X,5})t\le C_Xt$;
  $C_{X,7}\le C_X$. Failure $\le3e^{-t}+e^{-t}$.

### A.9 Step 7 (l.677–682): CORRECT

$\Pi(\mathcal U_t)\le3e^{-t}+4e^{-t}=7e^{-t}\le e^{-t/2}$ for $t\ge2\log7=3.9$;
$\P_e\{(\mathcal G_t\cap\mathcal H_1\cap\mathcal H_2)^c\}\le4e^{-t}+e^{-t}+e^{-t}=6e^{-t}\le2e^{-t/2}$ for $t\ge2\log3=2.2$.
Both hold with $t\ge16$.

### A.10 What $n\ge n_X$ and $M_X\log n\le t\le\sqrt n$ are used for (complete list)

| Hypothesis | Used in |
|---|---|
| $n\ge e^8$ | $\log n\ge8$: (2c); $n^{-1/8}\le\frac12$: Step 4 |
| $n\ge2\bar s$ | $\Sz\in\Om$ |
| $n\ge4(\bar{\mathsf B}+1)$ | Step 5 ($2\hat b+\mathsf Q_{\Sz}\le2n$) |
| $n^{1/8}\ge e^{\bar s}(8A+4)^{1/2}c_D^{-1/2}$ | Step 4 ($\mathsf v_n$) |
| $n^{1/2}\ge C_{X,7}^2$ | $\sqrt{t/n}\le1/C_{X,7}$: Step 6; $C_{X,5}t/(8n)\le1$: Step 5 |
| $\eta_2<1$, $\mathsf u_{n,t}\le1+\frac1{8A+2}$ at $t=\sqrt n$ | $\eta_2\le\frac1{11}$: (2a), (2b); $\mathsf c_A\mathsf u_{n,t}\le1-\frac1{8A+4}$: Step 4 |
| $t\ge16\log n$ | $t\ge16$: Step 7; $t\ge1$, $\log n\le t$ throughout |
| $t\ge(A+1)\bar s\log n$ | (2c); $\mathsf A_n\le4^{\bar s}e^t$; Step 5 |
| $t\ge\log C_{X,8}$ | Steps 4, 5 |
| $t\ge5+\bar{\mathsf B}$ | Step 3; $\bar{\mathsf B}\le t$ in (2b) |
| $t\le\sqrt n$ | (sandwich) only |

Nothing else is used. In particular no hypothesis on $t$ beyond the range enters, and $p\ge2$ enters only through the
auxiliary lemmas on the prior weights.

### A.11 The numbers HQ wants recorded ($A=c_\psi=\bar\kappa=1$, so $\mathsf B=2$, $\mathsf B'=16$, $\bar{\mathsf B}=18$, $b_+=0.09$)

| tex core | value | | `X.md` l.33–38 | value |
|---|---|---|---|---|
| $C_{X,1}=3A+5$ | 8 | | $C_A'=4A+6$ | 10 |
| $C_{X,2}$ | 8.21 ($\bar s=0$), 14.54 ($\bar s=1$) | | $C_m$ | same formula |
| $C_{X,3}=34C_{X,1}+3$ | **275** | | $C_P=C_A'C_d+4$ | 344 |
| $C_{X,4}=34(A+1)+2$ | 70 | | $C_x$ | 70 |
| $C_{X,5}$ | **2240** ($=32C_{X,4}$; $8C_{X,3}=2200$) | | $\Lambda$ | 2752 ($=8C_P$) |
| $C_{X,6}$ | 3635 ($\sqrt{2\cdot70\cdot2240}=560$) | | $C_Q$ | 4337.42 |
| $C_{X,7}$ | 7292.36 | | $C_v$ | 8697.08 |
| $C_X=4(71+275+2240)$ | **10,344** | | $C=4(68+4+344+2752)$ | **12,672** |
| $\log C_{X,8}$, $M_X$ | 28.39 ($\bar s=0$), 31.02 ($\bar s=1$) | | | |

Both reported values are confirmed. Also: $C_T=1120$ and $C_{\rm ct}=(C_X^2+C_X/2+1+C_T)^{1/2}=10{,}344.30$; the onset
contains $n\ge C_{X,7}^4=2.8\times10^{15}$ at these values. The two cores differ in $C_{X,1}$ against $C_A'$ (the
chi-square bound $2d+3x$ against $2d\log2+4x$), hence in every later constant, and in Step 3.

### A.12 Summary of Part A

- Errors: none. Gaps: none that touch the result.
- Remarks for the record: (1) l.468, continuity asserted without argument (measurability is what is used, and it is
  proved at l.759–769); (2) l.619, $\bar{\mathsf B}\le\mathsf d_S\bar{\mathsf B}/C_{X,5}$ uses $t\ge1$ silently; (3)
  $c_\sharp<52$ holds with a margin of 0.3% and only for $a_0=b_0=0.01$; (4) $C_{X,2}$ is larger than the argument
  needs ($A+2$ for $A+1$): harmless.

---

## Part C. Removal of the older misspecification branch (commit `a3d846e9` on `origin/dept/theory-a1-short`)

**Status: done, 2026-12-09. Verdict: PASS.** Read: the whole diff (`git show a3d846e9`), the report in the commit, the
twins in the post-commit tree, the three consumers. The pre-cut text of `lem:B-pop` and `lem:B-red` is the one I read
for the critical-path audit (`A0h_proof_M.tex` l.102–147, 486–536 at `pre-cut-misspec-branch`).

### C.1 Nothing deleted is used by a surviving proof: TRUE

- `git grep` over `Manuscript/jrssb_draft` at `a3d846e9` for all 27 removed labels (`lem:B-pop`, `-F1`, `-F2`, `-lil`,
  `-red`, `-aux-below`, the four remarks, `eq:B-M*`, `sec:B-proof-M`, `sec:theory-mis`, `eq:th-pseudo`, `thm:th-mis`,
  `cor:th-many`) and for `A0h_proof_M`: **no hit**. The only trace is the unused entry `Kolmogorov1933` in `refs.bib`
  (harmless).
- Prose check: no surviving `A0*.tex` file mentions a candidate set, a pseudo-true object, A8–A10 or the removed
  proofs outside comments. The nine deleted rows of the notation tables served the removed text only.
- The redirect targets exist in the post-commit tree: `A3:M0` (A3 l.155), `A3:R` (A3 l.574), `prop:B-Cbeta`
  (`B_assumptions.tex` l.242), `cor:coef`, `app:cor3`.
- `Lean/`: one hit, `Lean/LOG.md` l.85, a dated log line. No `.lean` file. Agreed that it stays.

### C.2 Twin `lem:B-pop` against `A3:M0`: same statement, clause by clause

| Clause | `lem:B-pop` (removed) | `A3:M0` (survives) | Same? |
|---|---|---|---|
| hypothesis | A8(a) | A8(a) | yes |
| (a) | unique minimiser for every $S\subseteq\mathcal C$; $\beta^S=\Sigma_S^{-1}c_{Sy}$; $\alpha_S=\E y-\mu_{x,S}^\top\beta^S$; $\sigma^2_S=\sigma_y^2-c_{Sy}^\top\Sigma_S^{-1}c_{Sy}$; $(\alpha_{\mathcal C},\beta^{\mathcal C})$ unique; $\sigma^2_{\mathcal C}\le\sigma^2_S\le\sigma_y^2$; $1-\rho^2_S\ge1-\rho^2_{\mathcal C}>0$ | the same, with $m_S$ for $\mu_{x,S}$ and $\tau_y^2$ for $\sigma_y^2$ (defined at A3 l.24–28); adds $\Gamma\succ0$ | yes (A3 is slightly stronger) |
| (b) | $\E u=0$, $\E(x_ju)=0$, i.e. $\E(\check xu)=0$; $\E u^2=\sigma^2_{\mathcal C}$ | the same, $Z$ for $\check x$ | yes |
| (c) | $S\supseteq\Sz^{\mathcal C}$: $(\alpha_S,\beta^S)=(\alpha_{\mathcal C},\beta^{\mathcal C}_S)$, $\sigma^2_S=\sigma^2_{\mathcal C}$ | the same, $T=\Sz^{\mathcal C}$ (A3 l.20) | yes |
| (d) | risk gap | the same | yes |
| (e) | log score, uniqueness of $f_0$ | the same | yes |

Consumer `A5_cor3.tex` l.32 (now `A3:M0`(a),(b)): it takes the uniqueness of the minimiser, from (a), and the display
`A5:normal` ($\E u=0$, $\E(x_ju)=0$, $\E u^2=\sigma^2_{\mathcal C}>0$), from (b) and (a). It gets exactly what it used.
Consumer l.21 is a list entry.

Recorded, not caused by the commit: A5 l.31–32 applies the lemma "in both parts (A8(a); A9$'$)", while the lemma, old
and new, is stated under A8(a). For Part II the uniqueness under A9$'$ is `A3:R`(o), and A5 adds in the next line that
the normal equations are immediate under A9$'$. The old pointer had the same looseness; the redirect neither creates
nor repairs it.

### C.3 Twin `lem:B-red` against `A3:R`: same statement, same letters

`A3:R` is typeset with `\item[(o)]` first, which does not advance the counter, so its remaining items are (a)–(e).
A3 l.663 itself refers to "the statements (o) and (a)–(d) of Lemma `A3:R`".

| Clause | `lem:B-red` | `A3:R` | Same? |
|---|---|---|---|
| setting | deterministic $\mathcal C_n$, $2\le\lvert\mathcal C\rvert\le n^A$, A9$'$ | the same, stated in the two lines before the lemma (A3 l.570–571) | yes |
| (o) | not present (uniqueness was in A0a's text and in `lem:B-pop`) | the target is well defined under A9$'$ | extra, harmless |
| (a) | i.i.d. pairs; Gaussian linear model for the candidates; A1 for the candidate problem, law may depend on $n$ | the same | yes |
| (b) | true density $f_0$, support $\Sz^{\mathcal C}$, effects $b^{\mathcal C}_j$ | the same | yes |
| (c) | A10 is A2 with $s=s_{\mathcal C}$; $2\le p_{\mathcal C}\le n^A$ is A3 | the same | yes |
| (d) | the posterior is the method's posterior on the candidate data; same proof domain and failure convention; every sampling event is $\{\Dn^{\mathcal C}\in\mathsf E\}$ and its probability is that under the law of the candidate data | the same, phrased for Theorems 1, 2 and Corollary 2 of the main text; adds the law $P'_n$ and bounded Borel losses | yes |
| (e) | A4, A5 inherited (same $L$, $c_\psi$, $n_c$); A6 inherited under the full-model A1, A6; A7$'$ not | the same; adds that A10 does not follow | yes |

Consumers. `A5_cor3.tex` l.607 uses (a), "the Gaussian linear model holds for the candidates": `A3:R`(a), "A9$'$, word
for word". `A1_thm1.tex` l.435–443 writes out its own items (a)–(d) with their one-line reasons; the pointer is a
parenthesis and the letters agree with `A3:R`(a)–(d). `A1_thm1.tex` l.150 names the lemma as a whole. Each gets what it
used.

Recorded: §A.2 now points forward to a lemma of §A.4. There is no circle: the proof of `A3:R` uses A9$'$, Section 2
and `A3:M0`(a), and nothing from Theorem 1 or Corollary 2(i). `T1_thm1.tex` should keep its items self-justified, as
`A1_thm1.tex` does, so that the pointer stays a convenience.

### C.4 The other redirects and rewordings

| Hunk | Check | Verdict |
|---|---|---|
| `A0e_design.tex` l.235: `lem:B-aux-below` → `prop:B-Cbeta` | Same example ($p=2$, $x\sim\Normal_2(0,I)$, one effect $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$) and the same conclusion (the posterior probability of the true model tends to $0$ in probability). The sentence says "a constant below $\sqrt2$ is not sufficient"; `prop:B-Cbeta` states exactly that, for Theorem 2(b), whose hypotheses are those of the older proposition | TRUE |
| `A0c_tools.tex` l.289–290: remark after `lem:B-hell` | At A5 l.135 the proof of Corollary 3 cites "`lem:B-hell`(a), the identity for the affinity of two normal laws", with target $f_0$, which is not the truth under A8. So the new sentence is true in substance. It is loose in one respect: what A5 uses is the affinity identity inside the proof of (a), not the inequality that (a) states. The statement of (a) with a target that is not the truth is used at `A4_cor2g_part1.tex` l.141 (Corollary 2G) | TRUE; optional fix C-F1 |
| `A0i_cited_proofs.tex` l.7: range `sec:B-design`–`sec:B-proof-S` | the proofs of A0i use no result of A0e, A0f, A0g | TRUE |
| `A0d_cited.tex` l.7–9: sentence on the proof of `thm:th-mis` deleted | it described the removed proof only | fine |
| `A0_preliminaries.tex`, `A0a_setting.tex` roadmaps | three surviving propositions, two surviving proof sections; the range `thm:th-dist`–`cor:th-fixed` exists | TRUE |
| `A0b_notation.tex`: one sentence, nine rows, caption | rows of removed objects only | fine |
| `A0a_setting.tex` l.161–245 cut | the file now ends with the paragraph after `cor:th-fixed`; `rem:th-thresholds` (still cited) is untouched | fine |
| `A5_cor3.tex` l.21, 32, 607; `A1_thm1.tex` l.150, 435 | §C.2, §C.3 | TRUE |

**C-F1 (optional, wording; `A0c_tools.tex` l.289–290 on `dept/theory-a1-short`).** Replace
"the proof of Corollary~\ref{cor:coef} (Appendix~\ref{app:cor3}) uses part~(a) with a target that is not the truth"
by
"the proofs of Corollary~\ref{cor:manyG} (Appendix~\ref{app:cor2g}) and of Corollary~\ref{cor:coef}
(Appendix~\ref{app:cor3}) use part~(a), the second through the affinity identity in its proof, with a target that is
not the truth".
The first clause of the same remark ("Part (b) is used only with $f^\dagger=f^*$, in the proof of
Proposition `thm:th-dist`") predates the commit and is replaced by `T1_scale_hell.tex`.

### C.5 Summary of Part C

PASS. The two twins carry every clause of the removed lemmas under the same letters; the three Cor 3 consumers and the
two §A.2 consumers get exactly what they used; no removed label or removed fact is used by surviving text; every
redirect is true. One optional wording fix (C-F1). I did not rebuild the PDF; the report's build figures (0 undefined
references, 243 → 231 pages) are the agent's.

---

## Part B. The new units against their sources

Method for every unit: the new file read line by line with the source beside it; each statement compared clause by
clause; each proof step matched to its source step; every constant and number compared; the notes' table checked row
by row. Line numbers are those of the files in `tex/` as I read them.

### B1. `T1_core.tex` (301 lines): **PASS WITH FIXES**

Sources: `A0d_cited.tex` l.18–25, 48–56, 67–72; `A0i_cited_proofs.tex` l.141–160, 402–683 (checked on its merits in
Part A).

**(i) Statements.**
- Fixed designs (l.3–9): the source's paragraph; $K$ is now defined here (same value). Same.
- Definition (l.11–26): (E; $\mathsf B$), (C; $\mathsf B'$), (ND; $c_D,m$) and $m_n(t)$ are the source's, symbol for
  symbol. (F$_\lambda$), (F$_w$), (BM), $j_0$, $J^{\rm samp}_n$ are not taken (older Theorem 2 only). Allowed cut.
- `lem:B-aux-ridge` (l.28–39): verbatim, (a), (b), general $c$.
- Constants (l.50–78): $C_{X,1},\dots,C_{X,8}$, $C_X$, $M_X$, $b_\pm$, $\mathsf c_A$, $\eta_1$, $\eta_2$,
  $\mathsf u_{n,t}$, the floor $\max\{e^8,2\bar s,4(\bar{\mathsf B}+1)\}$ and the three conditions of
  `eq:B-aux-nX`: every value equal to the source's. The only change is $\kappa_0=\frac12$ (R3 lifted):
  $n^{\kappa_0}\ge C_{X,7}^2$ is $\sqrt n\ge C_{X,7}^2$; "at $t=n^{1-\kappa_0}$" is "at $t=\sqrt n$";
  $t/n\le n^{-1/2}$. `eq:B-aux-sandwich`: the same four inequalities, the same five reasons.
- `lem:B-aux-core` (l.80–90): same hypotheses ($n\ge n_X$, $2\le p\le n^A$, $\sz\le\bar s$, (E), (C),
  (ND; $c_D,m_n(t)$)), range $M_X\log n\le t\le\sqrt n$, same $j_t$, same three clauses of $\mathcal U_t$ with $C_X$,
  same conclusion.

**(ii) Proof, step by step.** Notation, Steps 1–7, (G1)–(G3), (2a)–(2c), $\mathcal M_1$–$\mathcal M_4$,
$\mathcal H_1$, $\mathcal H_2$: all present, in the source's order, with the source's events, classes, constants and
counts ($4e^{-t}$; $0.59$, $1.17$; $7e^{-t}\le e^{-t/2}$; $6e^{-t}\le2e^{-t/2}$; $c_\sharp<52$; $71t$; $34t$).
Nothing is replaced. Three places differ from the source in wording:
- l.103–104 (the sentence on $e$ and $\mathsf e$): the source gives the vector identities $P_S\mathsf e=P_Se$,
  $\mathsf M^{(c)}_S\mathsf e=\mathsf M^{(c)}_Se$ and then the three invariant quantities; the new text keeps only the
  three quantities. The vector identity is used at l.265 ($\mathsf M_S\mathsf y-\mu=\mathsf M_Se-(I-\mathsf M_S)\mu$).
  **Fix B1-F1.**
- l.135 (G3): "the union over sizes" does not name the count of sets; the source did not either. Optional fix B1-F2.
- l.236–242 (Step 5): the source's two displays are one chain; the term $\bar{\mathsf B}\le\mathsf d_S\bar{\mathsf B}/C_{X,5}$
  is now justified by "$\mathsf d_S>C_{X,5}t\ge C_{X,5}$". Correct (Part A, §A.7), and clearer than the source.

**(iii) Cuts.** Roadmap (A0i l.402–406): tangent. $\kappa_0$: R3. Selection-only conditions: not this unit's. Displays
turned into inline text: no bound lost (checked each: $\eta$'s, $\mathcal U_t$, the $\mathsf W_J$ bound, the (2b)
chain, the $\mathcal H_2$ claim, the Scale bound). Nothing downstream breaks: the contraction bound uses the lemma's
conclusion and $j_t$; Cor 2G cites `lem:B-aux-ridge`(a), (b), which are verbatim.

**(iv) Notes' correspondence table (22 rows).** True row by row, with two corrections to make in the notes:
- Row "Conditions" and section (d) say the definition is labelled `T1s:def-fd` and that `def:B-fd` is "not carried".
  The file now has `\label{def:B-fd}` at l.11 (the lead's pointer edit). The notes are stale on this point.
- Row "Notation": "same three invariant quantities listed" is true; it should add that the vector identities were
  dropped (or B1-F1 restores them).

**(v) Clarity.** At least that of the source; Step 5 is clearer.

**Fixes.**
- **B1-F1 (required, small).** `T1_core.tex` l.103–104. Replace
  "All column spaces and $\mu$ lie in $\one^\perp$, so $\norm{P_Se}^2$, $e^\top\mathsf M^{(c)}_Se$ ($c>0$) and
  $e^\top(I-\mathsf M_S)\mu$ are unchanged when $e$ is replaced by $\mathsf e$."
  by
  "All column spaces and $\mu$ lie in $\one^\perp$, so $P_S\mathsf e=P_Se$ and
  $\mathsf M^{(c)}_S\mathsf e=\mathsf M^{(c)}_Se$ for every $c>0$; hence $\norm{P_Se}^2$, $e^\top\mathsf M^{(c)}_Se$ and
  $e^\top(I-\mathsf M_S)\mu$ are unchanged when $e$ is replaced by $\mathsf e$."
- **B1-F2 (optional).** l.135. Replace "the union over sizes gives" by "the union over the at most $p^k$ sets of each
  size $k\le m$, at level $x=x_k$, gives".
- **B1-N1 (notes).** `T1_core.notes.md` section (d) and the row "Conditions (E), (C), (ND)": the label is now
  `def:B-fd`.
- **Port condition (not a defect of the unit).** `def:B-fd` is now defined both here (l.11) and in
  `A0d_cited.tex` l.48, whose longer definition is still used by the selection branch (`lem:B-floor`, `prop:B-fd`,
  `lem:B-unif`, A0g) until the Theorem 2 team's deletion lands. The port must either land after that deletion, or keep
  one definition (the three conditions first, the selection conditions after) so that the label is defined once.

### B3. `T1_contraction.tex` (138 lines): **PASS**; `T1_alt_E2.tex`: mathematics CORRECT

(Read before B2 because `T1_thm1.tex` rests on this statement.) Sources: `A0d_cited.tex` l.123–158;
`A0i_cited_proofs.tex` l.684–813.

**(i) Statements.**
- `lem:B-aux-transfer` (l.1–13): verbatim, same $\eta_n^2(d,\delta)$. (I also checked the constant against the cited
  inequality: $4\,\mathsf S(2n)e^{-n\epsilon^2/4}\le\delta$ with $\mathsf S(2n)\le p^d(2n+1)^{2(d+1)}$ gives this
  $\eta_n^2$.)
- Setting (l.44–51): the source's law, with unit noise (R3). Two support symbols, as ruled: the population size
  $\sz=\abs{\supp\bstar}$ and the retained size $r=\abs{R\cap\supp\bstar}\le\sz$; "in (C), (ND) and $m_n(t)$ the true
  model is $\supp\vartheta^*$ and its size is $r$" is the source's sentence with the symbol named.
- `prop:B-contract` (l.53–75): the source's "Moreover" clause is now the statement: $c_{\rm ct}=\frac12$,
  $C'_{\rm ct}=33$, $C_{\rm ct}=(C_X^2+C_X/2+1+C_T)^{1/2}$, $C_T=4[34(A+7)+8]$, $M_{\rm ct}=M_X$, $n_{\rm ct}=n_X$ at
  $\bar s=\sz$ and $(A,\mathsf B,\mathsf B',\min\{c_D,1\})$: the values of A0d l.140–142 and A0i l.733–735, 801–802.
  Range $M_{\rm ct}\log n\le t\le\sqrt n$. Display `eq:B-contract`: verbatim, centred at the population $\sz$ (A0d
  l.125, 136). The four events and their probabilities, the good-event clause, "$t\ge16$": verbatim. General
  $\sigma_*^2$ and $\kappa_0$ are cut (R3 lifted); no surviving text cites them (only A0f and §A.2 cited this
  proposition, and both are replaced).

**(ii) Proof, step by step.** Transfer: traces, relative deviations ($N=2n$), all real parameters, integration: all
present; the bound variable $r$ is renamed $\tau$ and nothing else. Proposition: constants and events
($j_t$, $d_{\rm tr}=\min\{p,2\sz+j_t\}$, $\mathcal E^{\rm tr}_t$, $\mathcal E^{\rm int}_t$); the fixed design given
the design ($\yr$ decomposition, `lem:B-score`(e), (h), $\mathcal U_t$, $\mathcal E^{\rm post}_t$); measurability on
the strata of retained sets, Tonelli, Fubini; the pointwise bound; the bound on the good event; the probability bound
($e^{-t}+2e^{-t}+2e^{-t/2}$, $3e^{-t}\le e^{-t/2}$): all present, same events, same constants, same order. Checked in
particular:
- l.109–112: $\abs S\le r+j_t$ and $\abs{\supp u}\le\min\{p,\abs S+\sz\}\le\min\{p,r+j_t+\sz\}\le d_{\rm tr}$. Correct,
  and it is here that both symbols are needed ($u$ may be nonzero on removed columns of $\supp\bstar$).
- l.113–116: transfer at $c=4$ gives $\frac2n\sum\min\{1,\Delta_i^2/4\}+\eta_n^2\le\frac1{2n}\sum\Delta_i^2+\eta_n^2$.
- l.118–122: $\eta_n^2\le\frac4n\{(A+4)d_{\rm tr}\log n+4\log n+2t\}\le\frac4n\{34(A+4)+3\}t\le C_Tt/n$;
  $(2\sz+1)\log n\le2t$ holds because $M_X\ge\max\{16,(A+1)\sz\}$.
- l.126–129: $\abs S\le r+j_t\le\sz+33t/\log n$; $d_H^2\le(C_X^2+1+C_X/2+C_T)t/n$. This is the old
  `A1:lem:support` and the size part of `A1:lem:joint`, in one sentence. It holds on data sets with
  $2\le p_{\rm ret}<p$ as well.
- l.98–99: "which is $\P_e$-null for each such design" is new and true (the response is constant only if
  $\varepsilon$ lies on an affine line); it is what lets $\mathcal E^{\rm post}_t$ include "the response is not
  constant" at no cost. The source used it silently.
- The pointwise step is one isolated paragraph (l.107–124) and the next paragraph uses only its last sentence, as
  ruling 6 asks.

**(iii) Cuts.** General noise variance (A0i l.805–812), general $\kappa_0$: R3. Remark after the statement (A0d
l.156–158): tangent. Second definition of $\mathcal E^{\rm int}_t$: duplicate. Nothing downstream breaks.

**(iv) Notes' table (20 rows):** true row by row.

**(v) Clarity:** better than the source ($r$ against $\sz$; the constants in the statement).

**Optional clarification B3-F1** (`T1_contraction.tex` l.49–50; the writer's doubt 2). The source never says with
which $p$ the cutoff and (ND) are formed on a design that has lost columns. The proof applies the fixed-design lemma to
the retained design, so they are formed with its number of columns. To say so, replace "and its size is $r$;" by
"and its size is $r$, and $p$, $K$ are those of the retained design ($p_{\mathrm{ret}}$ and
$\min(p_{\mathrm{ret}},\lfloor n/2\rfloor)$);". Theorem 1 uses the conditions only on $\mathcal E_1$, where
$p_{\mathrm{ret}}=p$ and $r=\sz$, so nothing depends on this.

**`T1_alt_E2.tex` (alternate pointwise paragraph, not counted).**
- Mathematics: CORRECT. On $\mathcal E_1$ all columns are retained and $r=\sz$. A draw outside $\mathcal U_t$ has
  $\abs S\le\sz+j_t\le m_n(t)$ (the deterministic part of (2c): $32/\log n\le3/\log2$, $\abs S\le K$). For
  $t\le M\log n$, $\abs{\supp u}\le\min\{p,\sz+m_n(t)\}\le\min\{p,s+m_n(M\log n)\}\le q_n(M)$ by `prop:B-conc`(g).
  With $a'=a+u^\top\E x$, $w_j=u_j\sd(x_j)$: $\E_x\Delta^2=a'^2+\Var(w^\top\zeta)\le\frac2n\sum_i\Delta(x_i)^2$ on
  $\mathcal E_2(q_n(M))$, whose definition quantifies over every $a$ and every $q$-sparse $w$. Then
  $\E_x\min\{1,\Delta^2/4\}\le\frac1{2n}\sum_i\Delta_i^2$ and `lem:B-hell`(b). Each inequality closes.
- Its list of what else would change (header l.4–13): right on (2) the event and the remainder, (3) what leaves the
  proof, (4) Theorem 1's union bound and the check $t\le M\log n$. Two corrections:
  1. Item (1) says the proposition "gains A4 at the window". That is needed only if the bound on
     $\P\{\mathcal E_{\rm des}(q_n(M))^c\}$ is stated inside the proposition. If the probability stays in the
     remainder, as item (2) writes it, the proposition needs only positive finite variances (to define $\zeta$),
     $\sz\le s$ and the level $M$ with $t\le M\log n$; its constants do not change and nothing depends on $L$ or $M$.
     Items (1) and (2) should describe the same one of the two versions.
  2. Missing from the list: in `T1_thm1.tex` the event $\mathcal T_{1,t}$ disappears from the names (l.32), from
     $\mathcal G$ (l.116) and from the union bound (l.134–135; $2e^{-t}+2e^{-t/2}\le3e^{-t/2}$ still, so ($\alpha$),
     ($\beta$) and $n_0(M)$ are unchanged); the sentence "an arbitrary law $\Px$" of the setting changes; the three
     citations of the transfer lemma leave the bibliography and the introduction of the section that names them; the
     Lean transfer chain is dropped (the signed Lean statements are existential in $c_H$, $M_0$, $C_1$, so they stand).

### B2. `T1_thm1.tex` (222 lines): **PASS WITH FIXES**

Sources: `A1_thm1.tex` l.1–455; `A0f_proof_D.tex`; the statement at `A0a_setting.tex` l.75–90. Frozen statement:
`Theory_work/Dept/t1/THM1.md` Part A. Read together with `T1_contraction.tex`, `T1_core.tex` and the items of
`T1_design.tex` and `T1_scale_hell.tex` that it cites.

**Does the theorem follow? Yes.** Point by point:

| Point | Where | Check |
|---|---|---|
| Failure convention | l.17–19, 24–28 | A data set without a defined posterior is in $\mathfrak F_n$; display (1) is $P^*(\mathfrak F_n)\le n^{-c_HM}$. As signed (§1.1) |
| Centre of the size clause | l.29–31, 99–102 | The bad set of `eq:B-contract` is centred at the population $s_0$ (A0d l.125, 136; `T1_contraction.tex` l.61), so $B_n$ **is** that set at the constants of the theorem: no inclusion is needed. The passage to the retained size is inside the proposition ($\abs S\le r+j_t\le\sz+33t/\log n$). **Steps 3 and 5 close under this reading on data sets with $2\le p_{\rm ret}<p$**: on the good event the bound holds for them too, and in Step 5 they are in $\mathcal E_1^c\subseteq\mathcal E^{+c}$ anyway (l.137–140) |
| Constants at $\bar s=s$ | l.39–50 | $C_X$ has no $\bar s$; $M_X$, $n_X$ are nondecreasing in $\bar s$ (Part A, §A.1). So $C_\star=\max_kC^{(k)}$, $M_{0\star}=\max_kM_0^{(k)}$, $n_{0\star}=\max_kn_0^{(k)}$: the numbers of `A1_thm1.tex` l.157–158. For a law with $s_0=k\le s$ the proposition at its own $\bar s=k$ has the same $C_{\rm ct}$ and a wider range of $(n,t)$, so it holds on the range used here |
| $c_H$, $M_0$, $C_1$; $n_0^{\rm A}$, $n_0(M)$ | l.51–62 | Equal to `A1_thm1.tex` l.163–173 and to signed note 2: $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$, $n_0^{\rm A}$ a function of the constants (it contains 3 and $2s$) |
| Dependence | l.64–68 | $M_E$, $M_C$, $c_D$ are functions of $(c_\psi,\bar\kappa)$; the proposition's constants are functions of $(\bar s,A,\mathsf B,\mathsf B',c_D)$; so $c_H$, $M_0$, $C_1$ depend on $(s,A,c_\psi,\bar\kappa)$ only, and $L$ enters $n_B$, $n_R$ only. As signed (§1.2) |
| $t=M\log n/C_\star^2$, arithmetic | l.70–74, 95–97 | $C_\star\sqrt{t/n}=\epsilon_n$; $33t/\log n=C_1M$; $e^{-t/2}=n^{-2c_HM}$; $M_{0\star}\log n\le t\le M\log n\le\sqrt n$; $t\ge16$ |
| Step 1 (scale) | l.85–93 | `lem:B-scale`(d), (f) at $\mathsf E=[0,\epsilon_n]\subseteq[0,1]$, $\mathcal S=\{\abs S\le s_0+C_1M\}$, complement; $\mathfrak F_n$ is the same set of data sets; (e) keeps A1–A6 with the same constants and onsets; $\mathcal E_0$ unchanged |
| Step 4 (design event) | l.104–114 | Hypotheses of `lem:B-des` at $q=q_n(M)$ listed one by one; $P^*(\mathcal E^{+c})\le5n^Ae^{-c_2n/L^4}$; $\mathcal E^+\subseteq G_t$ through (i), (iv), (v)(W) with $0\le t\le M\log n$ |
| All of the old `lem:B-D-exc` | l.116–140 | (a): l.111, 138; (b): display `T1s:null` with the source's proof (affine line, density, Fubini); (c2): the inclusion at l.128–131; (c3): the union bound at l.132–136 with the design failure counted once; (c1): l.137–140 |
| Union bound | l.133–136 | $\mathfrak F_n\subseteq\mathcal E^{+c}\cup\mathcal T_{1,t}^c\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c)\cup\mathcal N$: the set identity uses $G_t^c\subseteq\mathcal E^{+c}$; the sum is $P^*(\mathcal E^{+c})+e^{-t}+2e^{-t}+2e^{-t/2}+0$, the source's terms in the source's order |
| ($\alpha$), ($\beta$) | l.141–146 | The source's two inequalities, with $\lceil6^{1/c_H}\rceil$ and $n_R(A,L,c_H)$ |
| Note 3 | `T1s:density`, l.151–165 | Each clause alone, same $c_H$, $M_0$, $n_0(M)$, exceptional set inside $\mathfrak F_n$. As signed; it replaces the older proposition as a consequence |
| Note 5 | `A1:lem:uniq`, l.167–187 | Statement and proof of the source; "so $s_0$ is a feature of the law" moved into the statement, as the signed note says it |
| Note 8 | l.189–195 | Borel–Cantelli applied to the measurable events of Step 5 that contain $\mathfrak F_n$ (cleaner than the source's "measurable cover"); covers both clauses |
| Corollary 2(i) | l.197–222 | Unique target from nonsingular $\Var(x_{\Cc})$; (a)–(d) with their one-line reasons; outer probability through the preimage; constants at $s_{\Cc}$, onset of the candidate A4, A5, $C_q$ at $s_{\Cc}$; $C_1$ free of $L$. As signed (§1.3). No pointer to the removed `lem:B-red` |

**(ii) Nothing replaced.** Same skeleton (Steps 0–5), same events, same union bound. What is gone is restatement:
(I-1)–(I-7), (R-a)–(R-d), `A1:lem:support`, `A1:lem:joint`, `prop:B-D-explicit`, the larger convention $F_n^+$, the
uniformity remark, the where-used table. `A1:lem:joint` is not lost: its content is the proposition's "bound on the
good event" (`T1_contraction.tex` l.126–131), now with the size clause in the conclusion.

**The `\todo` of `A1_thm1.tex` l.119 (HQ's condition): closed.** The restated forms no longer exist; what they
restated agrees with §A.1: $M_0^{(k)}\ge\max\{16,(A+1)k\}$ is $M_X$ at $\bar s=k$; the pointwise bound is
`lem:B-hell`(a), then the transfer at $c=4$, then `lem:B-hell`(b); 33 is $C'_{\rm ct}$.

**(iv) Notes' tables:** (a) true row by row (25 rows); (g), the fate of every outside reference, agrees with my own
scan of `jrssb_draft`. The symbol table has the row $r\leftrightarrow s_0^{\rm ret}$, which the transliteration needs.

**(v) Clarity:** better than the source.

**Fix B2-F1 (required, small).** `T1_thm1.tex` l.96–97. The source checks that the law is in the proposition's setting
(A0f l.143: "Assumptions A1–A3 give the setting of Proposition `prop:B-contract`"); the new Step 2 does not. Replace
"So Proposition~\ref{prop:B-contract} applies at $(n,t)$ with the constants of Section~\ref{A1:sec:const}."
by
"By A1--A3 the unit-noise law is of the form of Proposition~\ref{prop:B-contract} (i.i.d.\ rows, normal noise
independent of the design, $p\le n^A$), with $s_0\le s$. So the proposition applies at $(n,t)$ with the constants of
Section~\ref{A1:sec:const}."

**Notes for the port (not defects).**
- The labels dropped with A0f and the older statement (`thm:th-dist`, `sec:B-proof-D`, `eq:B-D-constants`) are still
  cited from `A0_preliminaries.tex`, `A0a`, `A0b`, `A0c` l.289, `A0d`, `A0e`: the redirects of notes §(g) must land in
  the same commit.
- `T1_thm1.tex` says $s_0^{\rm ret}$ where `T1_contraction.tex` says $r$: one symbol after the transliteration.

### B4. `T1_design.tex` (327 lines): **PASS WITH FIXES**

Sources: `A0d_cited.tex` l.75–122; `A0i_cited_proofs.tex` l.18–48, 203–401; `A0c_tools.tex` l.292–315;
`A0e_design.tex` l.1–89.

**(i) Statements.**
- Design events (l.3–20): $\mathcal E_1$, $\mathcal E_2(q)$, $\mathcal E_{\rm des}(q)$, $\mathcal E_0$,
  $\mathcal E^+_{\rm des}(q)$, $\hat\Sigma^\zeta$, $\Theta_T$, $c_1=1/576$, $c_2=10^{-5}$, $g_0=c_\psi/8$: the source's.
- `lem:B-aux-subg` (i)–(iv): verbatim.
- `prop:B-conc` (a)–(g): verbatim, general $q$, the measurability clause of (c) kept.
- `lem:B-window` (a), (b): verbatim, except that $C_q$ is taken from `\eqref{eq:csel}` (the lead's pointer edit).
  **Confirmed the same formula**: `sections/04_main_results.tex` l.52 has $C_q:=2\{s(A+2)+4\}/\log2$, as
  `rem:th-thresholds` (A0a l.130).
- `lem:B-des` (P), (P$^+$), (i)–(v), (DG), (ND), (W): the source's items under the source's letters; (ii) says "the
  inequality defining $\mathcal E_2(q)$" in place of the repeated display and keeps the "in particular" clause that
  Cor 3 cites; (iv) carries the alias (iv)$'$; (W) has $0\le t\le M\log n$, as the source lemma (A0e l.51).
  `A1_thm1.tex`'s "every real $t\le M\log n$" was its own restatement; the proof of Theorem 1 uses $t>0$.
- $M^{\rm sel}_E$ is not taken (older Theorem 2 only).

**(ii) Proofs, step by step.** All present, with the source's numbers, which I recomputed:
- (a): $\lambda=1/(64L^4)$ gives $-n/(512L^4)$; $\lambda=1/(96L^4)\le1/(4L^2)$ gives $-n/(576L^4)$; the mean gives
  $2e^{-n/(8L^2)}$; total $4e^{-n/(576L^4)}$; $d_j^2/\Var(x_j)<4n/\{3(n-1)\}\le2$ for $n\ge3$.
- (b): the Chernoff display for $\xi$ is replaced by "the same computation with $\xi_i$ in place of $\zeta_{ij}$";
  the hypotheses ($\E\xi_i^2=1$, the bound on the moment generating function, i.i.d.) are stated, so nothing is lost.
  Energy and Coefficients as in the source ((e) is used and "its proof does not use (b)").
- (c): Step 0 (finitely many sets, measurability), Step 1 (degenerate directions, kept in full), Step 2
  ($128L^4$; $\frac32(8L^2)^k$; $\lambda=1/(640L^4)$ gives $-n/(6400L^4)$; $\lambda=1/(384L^4)\le1/(16L^2)$ gives
  $-n/(768L^4)$), Step 3 ($21^{1+q'}$; $\rho_T\le10\sqrt2/9$; $0.736$; $0.54$), Step 4
  ($\log2+1+2\log21=7.78\le7.79$; $8.79\cdot10^{-5}\le1/6400$).
- (d), (f), (g): as in the source. (e): the source's two displays are one chain; each link checked
  ($u^\top G_Tu=n\,w^\top\hat\Sigma^\zeta w$ with $w=\Theta_Tu$; $a=-w^\top\bar\zeta$;
  $\frac n2\cdot\frac{c_\psi}n\norm w^2$; $\norm w^2\ge\frac12\norm u^2$ on $\mathcal E_1$).
- `lem:B-window`, `lem:B-des`: as in the source; the proof of (P) no longer repeats the arithmetic of (d).

**One error introduced (B4-F1).** l.98 reads "$\tfrac12<\tfrac34-\tfrac14<\mathsf w_j-\bar\zeta_j^2$". The first
sign is false: $\tfrac34-\tfrac14=\tfrac12$. The source has "$\mathsf w_j-\bar\zeta_j^2>\tfrac34-\tfrac14=\tfrac12$".
The conclusion drawn from it is right; it is a slip in merging two inequalities.

**The writer's doubt on (a).** `lem:B-aux-subg`(i) is stated for $\P(\abs Y>t)$ and applied to
$\P(\abs{\bar\zeta_j}\ge\tfrac12)$, in the source as here. The bound holds for "$\ge$" as well: the proof of (i) is
Markov's inequality, which gives $\P(Y\ge t)\le e^{-\lambda t}\E e^{\lambda Y}$. Optional fix B4-F2 says so.

**(iii) Cuts.** Remarks 1 and 2 after `lem:B-des` (clipping at $p$; the events are functions of the design): the
first repeats the condition of (ND), the second is at l.19. Roadmap of A0e, $M^{\rm sel}_E$, the sentence "only one
upper tail is needed". The remark "$M=1$ is always admissible" and the sentence on $q_n(1)$ are kept, as ordered.
Consumers: Cor 2G cites `lem:B-des` (i), (iii), (iv)$'$, (v) and the definitions of the events; Cor 3 cites (P$^+$),
(i), (ii), (iv): each is there with its letter and content.

**(iv) Notes' table (39 rows):** true row by row.

**(v) Clarity:** equal to the source.

**Fixes.**
- **B4-F1 (required).** `T1_design.tex` l.98. Replace
  "$\tfrac12<\tfrac34-\tfrac14<\mathsf w_j-\bar\zeta_j^2\le\mathsf w_j<\tfrac43$"
  by
  "$\tfrac12=\tfrac34-\tfrac14<\mathsf w_j-\bar\zeta_j^2\le\mathsf w_j<\tfrac43$".
- **B4-F2 (optional).** l.91. After "Lemma~\ref{lem:B-aux-subg}(i) for $\bar\zeta_j$ with $\mathsf c^2=L^2/n$" add
  "(its proof gives the same bound for $\P(\abs Y\ge t)$)".

### B5. `T1_scale_hell.tex` (137 lines): **PASS**

Source: `A0c_tools.tex` l.128–291.

**(i) Statements.** Setting, `lem:B-scale` (a)–(f) with its closing sentence, `lem:B-hell` (a) (general target, any
$\Px$) and (b) ("whether or not columns of $\supp\bstar$ have been removed"): verbatim. The A7$'$ clause of (e) is
kept.

**(ii) Proofs.** `lem:B-scale`: (a) same standardised data, `lem:B-score`(a), (g), (h), image under $\mathsf T$; (b)
the two identities; (c) the affine substitution, said in one sentence instead of the display `eq:B-hell-affine`, then
Tonelli for each $x$ and the same final display; (d) $F\circ\mathsf T=\tilde F$ and the image-measure formula; (e), (f)
as in the source. `lem:B-hell`: (a) measurability, the completing-the-square identity with its reason, the closed form
of the affinity, Tonelli, the split $1-\mathsf a_\sigma\mathsf a_\mu\le(1-\mathsf a_\sigma)+(1-\mathsf a_\mu)$,
$\mathsf a_\sigma\ge\mathsf a_\sigma^4=4\mathsf q/(1+\mathsf q)^2$, $1-e^{-u}\le\min\{1,u\}$; (b) the source's
computation, with "the model equation enters only through $\bar y^{\mathrm r}$". Every step present; nothing replaced.
The heading "Affinity of two normal laws", which Cor 3 cites by name, is kept.

**The writer's doubt on (e).** The statement says the ratio $\Var(x^\top\bstar)/\sigs^2$ is unchanged, and the proof,
in the source as here, does not write the one-line reason. It is written for the case used by Theorem 1 in the proof
of `lem:B-des`(iv) (`T1_design.tex` l.319–321), so nothing is missing for Theorem 1. The older proof of the density
proposition also wrote it (A0f l.150), and that text goes. Recommended addition B5-F1.

**(iii) Cuts.** The two sentences "Only deterministic … never applied with $(\bar y^{\mathrm r},s_y)$" (the setting
already says deterministic); the display `eq:B-hell-affine` (its label is cited nowhere else); the remark after
`lem:B-hell`, whose content ("no condition on $\Px$", "$\E_x\Delta^2$ may be infinite") is now the last sentence of
the proof of (a). Consumers: Cor 2G cites `lem:B-scale` (a)–(f) and `lem:B-hell` (a), (b); Cor 3 cites
`lem:B-hell`(a) and its affinity identity: all unchanged.

**(iv) Notes' table (24 rows):** true row by row.

**(v) Clarity:** equal to the source.

**B5-F1 (recommended, one clause).** `T1_scale_hell.tex` l.63–64. Replace
"Also $\abs{\tilde\beta_j}\sd(x_j)/\tilde\sigma=\abs{\beta^*_j}\sd(x_j)/\sigs$, and"
by
"Also $\abs{\tilde\beta_j}\sd(x_j)/\tilde\sigma=\abs{\beta^*_j}\sd(x_j)/\sigs$ and
$\Var(x^\top\tilde\beta)/\tilde\sigma^2=\Var(x^\top\bstar)/\sigs^2$ (Assumptions~A6 and~A7$'$(b)), and".

**Notes for the port.**
- With this unit in place the remark at `A0c_tools.tex` l.289–290 is gone, so fix C-F1 of Part C is no longer needed.
- The unit cites `eq:th-dens`, defined at `A0a_setting.tex` l.45. If the setting paragraphs of A0a are cut later, the
  citation goes to the Section 2 display `eq:dens` (`sections/02_model_method.tex` l.168).

### Part B, summary

| Unit | Verdict | Required | Optional / recommended |
|---|---|---|---|
| `T1_core.tex` | PASS WITH FIXES | B1-F1 (l.103–104: restore two vector identities) | B1-F2; notes stale on `def:B-fd` |
| `T1_thm1.tex` | PASS WITH FIXES | B2-F1 (l.96–97: one sentence, A1–A3 give the proposition's setting) | – |
| `T1_contraction.tex` | PASS | – | B3-F1 (which $p$ on a design that lost columns) |
| `T1_alt_E2.tex` | mathematics CORRECT | – | two corrections to its list of consequences |
| `T1_design.tex` | PASS WITH FIXES | B4-F1 (l.98: "$<$" must be "$=$") | B4-F2 |
| `T1_scale_hell.tex` | PASS | – | B5-F1 |

Across the five units: same statements, same events, same constants, same union bounds, same order of steps as the
sources; the only changes of content are the two rulings (unit noise and $\kappa_0=\frac12$; the display of the
contraction bound read with the population size, as A0d states it). No rival argument was introduced anywhere.

Not checked here: the transliterated copies in `tex_wp/`; the build of the assembled appendix; `REDIRECTS.md`,
`REMOVED_MERGED.md`, `SYMBOLS.md`, `T1_moved_to_appB.tex` (not released to me yet).

---

## Fix-check (branch `dept/theory-t1-short` @ `298f244f`)

**Status: done, 2026-12-09. Verdict: all three items PASS; nothing to replace.** Read: the whole of
`git diff c0c60397 298f244f -- Theory_work/Dept/short/t1/tex/` (five tex files), `tex_wp/T1_bridge.tex` with its notes
and `bridge_check.out`, `tex_wp/postfix_cpb.py` and the lines it changes.

### FC-1. The fixes in `tex/`: PASS

No change alters the content of a statement, a constant or an item letter. Hunk by hunk:

| File | Change | Verdict |
|---|---|---|
| `T1_core.tex` l.4–5 | the centring matrix $P^\perp_{\one}:=I_n-\one\one^\top/n$ is defined | right |
| `T1_core.tex` l.55 | line break in `eq:B-aux-CX`; every value as before | right |
| `T1_core.tex` l.104–106 | B1-F1 as prescribed | right |
| `T1_core.tex` l.137 | B1-F2 as prescribed | right |
| `T1_design.tex` l.91–93 | B4-F2 as prescribed | right |
| `T1_design.tex` l.99 | B4-F1: "$\tfrac12=\tfrac34-\tfrac14<\dots$" | right |
| `T1_design.tex` l.216–221 | display `eq:B-aux-centred` split over two lines; same chain | right |
| `T1_scale_hell.tex` l.49 | "the fitted density of the draw … is that of $\Normal\{\dots\}$" | right, and more exact than "the draw has law" |
| `T1_scale_hell.tex` l.64–65 | B5-F1 as prescribed | right |
| `T1_thm1.tex` l.79–115 | $q_n$ written out as $q_n(M)$ in seven places | right |
| `T1_thm1.tex` l.96–99 | B2-F1 as prescribed | right |
| `T1_thm1.tex` l.157–160 | the two displays of `T1s:density` on two lines; same statement | right |

The three that were not prescribed word for word:

- **`T1_contraction.tex` l.46–53 (setting).** Every clause is true.
  - "$\vartheta^*:=(d_j\beta^*_j)_{j\in R}$ … a removed column is constant in the sample, so $\mu=X\vartheta^*$":
    for a removed $j$, $P^\perp_{\one}\Xr_j=0$; for a retained $j$, $P^\perp_{\one}\Xr_j=d_jX_j$; so
    $P^\perp_{\one}\Xr\bstar=\sum_{j\in R}d_j\beta^*_jX_j$. This is the identity the proof uses at l.87–88.
  - "the true model is $\supp\vartheta^*$, its size is $r$": the source's sentence.
  - "$p$, $K$ there are $p_{\mathrm{ret}}$ and $\min(p_{\mathrm{ret}},\lfloor n/2\rfloor)$, as in the prior": agrees
    with Section 2, `eq:space` ($K:=\min(p_{\rm ret},\lfloor n/2\rfloor)$) and `eq:score`
    ($w(k)=\{2\binom{2p_{\rm ret}-1}{k}\}^{-1}$), and with what the proof does (the fixed-design lemma is applied to
    the retained design, l.84–86). (C) is in the list although it involves neither $p$ nor $K$: harmless.
  - "$A\ge1$": the standing range of $A$; the fixed-design lemma needs it.
- **`T1_scale_hell.tex` l.26–28, item (e).** "each of Assumptions A2–A6 and A7$'$ that holds for the original problem
  holds with the same constants for the transformed problem" is true, and it is what the proof of (e) shows. It does
  not weaken the item for its consumers: each applies (e) under assumptions it has (Theorem 1: A2–A6; Cor 2G:
  `lem:B-scale`(a), (e) for the model marginal). The letter and the rest of the item are unchanged.
- **`T1_thm1.tex`.**
  - Uniqueness lemma, l.177–183: "If $T\ne\emptyset$, then with $w_j:=\sd(x_j)\delta_j$, $0=\dots\ge\lmin\{\Corr(x_T)\}\norm w^2$,
    which forces $w=0$ … a contradiction. So $T=\emptyset$." Correct, and better than before: $\Corr(x_T)$ is now
    written only for a nonempty $T$, where the hypothesis $\lmin>0$ applies ($1\le\abs T\le2s$).
  - Step 1, l.87: "on a data set with a defined posterior" is the domain of `lem:B-scale`; the next sentence covers
    the other data sets. Correct.
  - Step 5, l.139–141: "on $\mathcal E_1$ every column has positive sample variance, so it is retained". Correct
    ($d_j^2\ge\Var(x_j)/2>0$), and it no longer leans on item (i) of the design lemma for the contrapositive.

### FC-2. `tex_wp/T1_bridge.tex`: PASS

- **Every row of the table is true.** Checked against `A0c_tools.tex` (`lem:B-score`(g), (h): $(\theta_S,v)$
  standardised, $\vartheta_S=s_y\theta_S$, $\sigma^2=s_y^2v$), `A0b_notation.tex` l.143–171 (coded truth
  $\vartheta^*=\DX\bstar$, $d_j$, the proof domain $\mathcal P_n$), `macros.tex` ($\SSq$ prints $\mathrm{SS}$, `\Dn`
  prints $\mathcal D_n$, `\pis{S}` prints $\pi(S\mid y)$) and the transliterated units ($\vartheta_S$, $\tau^2$,
  $\tilde y$ standardised; $\theta_S$, $v$ on the response scale; $\theta^*=D_x\bstar$, $\hat s_j$, $C$, $Q_S$, $D_S$,
  $D_n$).
- **The statement on the exchanged scales is right**, including its two consequences: `lem:B-score`(g) is about
  $(S,\vartheta_S,\tau^2)$ and (h) about $(S,\theta_S,v)$ with $\theta_S=s_y\vartheta_S$, $v=s_y^2\tau^2$. The
  sentence on the main text is true ($\theta_S\mid S,v,\tilde y$ at `sections/02_model_method.tex` l.119).
- **Completeness.** For each item the units cite (`lem:B-score` (a), (b), (d)–(h); `lem:B-aux-det`(b); `-chi`(a);
  `-prior`(a); `-tail`(a)–(c); `-mix`) every symbol of the statement and of its setting is either in a row, in the
  "same meaning" list, or defined inside the cited statement ($\mathsf r_g$, $\mathsf m_c$, $\mathsf C_n$,
  $\mathsf n_{S,v}$, $\mathrm{ig}_c$). I read the statements myself and found no symbol outside these three groups;
  this agrees with `bridge_check.out` (0 gaps).
- Two remarks, neither a fix that gates:
  1. The opening list names `lem:B-post`, which no unit of this section cites. Optional: delete
     "`\ref{lem:B-post},`" from l.5–6 so that "this section cites them" is exact.
  2. In the transliterated core, $\mathsf Q_S$ (sans serif, response scale, $=s_y^2Q_S$) stands next to $Q_S$. It is
     defined where it is used (`tex_wp/T1_core.tex` l.97–98), as $\mathsf Q_S$ against $\mathrm{SS}_S$ was before; a
     reader has what is needed, but the two letters are close.

### FC-3. `tex_wp/postfix_cpb.py` and its effect: PASS

- `tex_wp/T1_contraction.tex` l.14–41: the threshold of the transfer lemma is $r$ in all its occurrences (sets
  $W_{a,u,r}$, rationals $r_k\in[r+\epsilon_k,r+\epsilon_k+1/k]$, $\abs{a+u^\top x_i}>r_k-\epsilon_k\ge r$,
  $r_k\to r$). No clash: in this notation the retained size is $s_0^{\rm ret}$ (l.49) and $\tau^2$ is the standardised
  variance. The script asserts 17 tokens and touches nothing outside l.14–41.
- `tex_wp/T1_scale_hell.tex` (f), l.67: "$(S,\theta,v)\mapsto(S,\beta(\theta),\sigma^2)$, $\sigma^2=v$, is a
  bijection": correct (the original-units draw keeps $\sigma^2$).
- `tex_wp/T1_scale_hell.tex` l.38: "the same standardised vector $\tilde y=C\yr/s_y$": correct, and equal for the two
  responses ($C\tilde y^{\mathrm r}/(s_y/\sigma_\circ)=C\yr/s_y$).

### Not applied, noted

Agreed on both: Astra's major 3 is a cut that ruling R6 defers; and the set identity of Step 5,
$\mathcal G^c\cup\mathcal E^{+c}=\mathcal E^{+c}\cup\mathcal T_{1,t}^c\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c)$,
uses only $G_t^c\subseteq\mathcal E^{+c}$, so it holds whatever $\mathcal H_t$ is taken to be off $G_t$.

---

## O1a (gate; branch `dept/theory-t1-short` @ `83934cd5`)

**Status: done, 2026-12-09. Verdict: PASS WITH FIXES (three wording fixes; no mathematical defect).** Read:
`tex_wp/O1a/T1_contraction.tex` (114 lines) against `tex_wp/T1_contraction.tex`; `diff tex_wp/T1_thm1.tex
tex_wp/O1a/T1_thm1.tex`; `O1a.notes.md`; `prop:B-conc`(g) and the cutoff in `tex_wp/`; `git grep` on
`origin/dept/theory-a1-short` (`c5bb1840`); Lean on `origin/lean/thm1-short-o1` (`84d9bdd7`).

### O1a-1. The proposition: PASS (two wording fixes)

The proof proves exactly the statement. Step by step:

| Step | Check | Verdict |
|---|---|---|
| Setting (l.4–15) | adds "every $\Var(x_j)$ positive and finite", which the standardised rows and $\mathcal E_2(q)$ need; the rest is the checked text | right |
| Statement (l.17–40) | constants unchanged, none depends on $q$; new hypothesis: integer $q\ge1$ with $\min\{p,\sz+m_n(t)\}\le q$, $m_n(t)$ of the full design; remainder $3e^{-c_{\rm ct}t}+\Ps\{G_t^c\cup\mathcal E_{\rm des}(q)^c\}$ (one probability of a union, so the design failure is not counted twice); second event $\mathcal E_{\rm des}(q)$, with no probability bound claimed | right |
| $\mathcal E_{\rm des}(q)$ is an event (l.45–47) | $\mathcal E_1$: finitely many closed conditions; $\mathcal E_2(q)$: the finite intersection `eq:B-aux-E2`, whose derivation uses finite variances only, not A4 | right |
| Fixed design given the design; measurability and Fubini (l.50–71) | the checked text, unchanged | right |
| Retention (l.77–79) | "On $\mathcal E_{\rm des}(q)$ every column is retained (`lem:B-des`(i))". **The citation is legitimate**: item (i) has no hypothesis beyond the setting of the design events (i.i.d. rows, $2\le p\le n^A$, positive finite variances, $n\ge3$), and all of these hold here ($p\ge p_{\rm ret}\ge2$ on $G_t$; $n\ge n_X$). But it imports a lemma for a fact that is the definition of $\mathcal E_1$. Fix O1a-F2 | right; cleaner by the definition |
| $\abs S\le m_n(t)$ with no noise event (l.79–81) | $S\in\Om$ gives $\abs S\le K$; $\abs S\le s_0^{\rm ret}+j_t=\sz+j_t$; $32/\log n\le4\le3/\log2$ ($\log n\ge8$ from $n\ge n_X$), so $\sz+j_t\le\sz+\lceil\mathsf N(t)/\log2\rceil$. Deterministic; it does not claim $\sz+j_t\le m_n(t)$ | right |
| The two readings of $m_n(t)$ | In $G_t$ the cutoff is the retained design's (setting, l.12–14); in the condition on $q$ it is the full design's (l.22–23). The proof uses the condition only after retention, where the two coincide (l.78–79). Consistent, but l.22–24 use the same symbol in both senses two lines apart. Fix O1a-F1 | right; clarify |
| Support (l.81–82) | $\abs{\supp u}\le\min\{p,\sz+\abs S\}\le\min\{p,\sz+m_n(t)\}\le q$ | right |
| Second moment (l.82–89) | $\Delta(x)=a'+w^\top\zeta$, $\E_x\Delta^2=a'^2+\Var(w^\top\zeta)\le\frac2n\sum_i\Delta(x_i)^2$ on $\mathcal E_2(q)$; then `lem:B-hell`(b) | right (as in B3) |
| Good event (l.92–98) | $d_H^2\le(C_X^2+1+C_X/2)t/n\le C_{\rm ct}^2t/n$ as $C_T\ge0$; size clause as before | right |
| Probability (l.100–104) | $\Ps\{G_t^c\cup\mathcal E_{\rm des}(q)^c\}+2e^{-t}+2e^{-t/2}$; $2e^{-t}\le e^{-t/2}$ for $t\ge16$ | right |

### O1a-2. Theorem 1: PASS

- **Step 2's new check.** `prop:B-conc`(g) as stated (`tex_wp/T1_design.tex` l.74–75): "Under A2,
  $m_n(M\log n)+s\le\lceil C_qM\log n\rceil$ for all $n\ge2$ and $M\ge1$, and $m_n(t)$ is nondecreasing in $t$"; its
  proof says it holds "for every $p$ with $1\le p\le n^A$ and every $\sz\le s$ in the definition of $m_n$". So the
  $m_n$ of (g) is the cutoff formed from $(n,p,\sz)$ with the law's own support size, which is the full-design cutoff
  of the proposition's condition. With $\sz\le s$ (A2) and $t\le M\log n$:
  $\sz+m_n(t)\le s+m_n(t)\le s+m_n(M\log n)\le\lceil C_qM\log n\rceil$, hence $\min\{p,\sz+m_n(t)\}\le q_n(M)$.
  It gives exactly this.
- **Form of the law** (l.98–99): "the first sentence of A4" supplies the positive finite variances. Right.
- **Step 5.** $\mathcal G=G_t\cap\mathcal E_{\rm des}(q_n(M))\cap\mathcal I_t\cap\mathcal H_t$; with
  $G_t^c\subseteq\mathcal E^{+c}$ and $\mathcal E_{\rm des}(q_n(M))^c\subseteq\mathcal E^{+c}$,
  $\mathfrak F_n\subseteq\mathcal E^{+c}\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c)\cup\mathcal N$ and
  $P^*(\mathfrak F_n)\le P^*(\mathcal E^{+c})+2e^{-t}+2e^{-t/2}\le5n^Ae^{-c_2n/L^4}+3n^{-2c_HM}$. Right; the right side
  is the one ($\alpha$), ($\beta$) received before.
- **Unchanged, confirmed by the diff** (four hunks, nothing else): ($\alpha$), ($\beta$), $n_0^{\rm A}$, $n_0(M)$,
  `A1:eq:consts`, `A1:eq:arith`, Steps 0, 1, 3, 4, notes 3, 5, 8 and Corollary 2(i). $C_T$ stays in $C_{\rm ct}$, so
  $C_\star$, $c_H$, $M_0$, $C_1$, $M_{0\star}$, $n_{0\star}$ keep their values.

### O1a-3. Nothing else lost: PASS

- In the units (`tex_wp/O1a/*.tex`, `tex_wp/T1_core.tex`, `T1_design.tex`, `T1_scale_hell.tex`,
  `T1_moved_to_appB.tex`): no occurrence of `lem:B-aux-transfer`, $\mathcal T_{1,t}$, $d_{\rm tr}$, $\eta_n^2$ or "an
  arbitrary law".
- On `origin/dept/theory-a1-short` (`c5bb1840`): these, `prop:B-contract` and `eq:B-contract` occur only in
  `A0d_cited.tex`, `A0f_proof_D.tex`, `A0i_cited_proofs.tex`, `A1_thm1.tex` (all replaced by the units) and in two
  rows of the notation tables. **No later section** (`A2`–`A7`, `B_assumptions`, `B2_result_remarks`, `sections/`)
  cites the proposition, its display or the transfer lemma, and none uses a distribution-free form of it (no hit for
  "arbitrary law" or an equivalent phrase outside A0d l.92 and A0i l.670).
- For the port: `A0b_notation.tex` l.111 (the row with $\mathcal E^{\rm tr}_t$) and l.116 ($C_T$, which stays) need
  the one event removed; `A0i_cited_proofs.tex` l.8–9, 14 (the sentences naming Sauer's lemma and the transfer lemma)
  go; the keys `Sauer1972`, `AnthonyShaweTaylor1993`, `BoucheronBousquetLugosi2005` are cited nowhere else, so they
  leave the bibliography. The notes' §5 says the same.

### O1a-4. Paper against Lean: PASS (one wording fix in the remark)

Lean lines my verdict rests on, all at `84d9bdd7` (not built):
- `Lean/SmcBvs/Dist/Dist1.lean` l.79–95 (statement of `dist1_good`), l.98 and l.102 (its witnesses);
- `Lean/SmcBvs/ThmD/E2Raw.lean` l.20–24 (`E2_raw`), l.52–53 (`window_O1`), l.78–81 (`supSize_le_qwin_O1`);
- `Lean/SmcBvs/ThmD/Proof.lean` l.138–151 (the design set and the two lemmas feeding it), l.156, l.240–246 (the
  design failure counted once).

The correspondence stated in notes §6b is exact:

| | Lean | Paper (O1a) | Same? |
|---|---|---|---|
| Hypotheses on the law | unit noise ($\alpha=0$, $\sigma=1$), $2\le p\le n^A$, $\abs{S_0}\le s$, each coordinate in $L^2$ (l.82–83) | unit noise, $p\le n^A$, positive finite variances; $\bar s=\sz$ in the proposition, $s$ in Theorem 1 | yes; Lean asks finite second moments only, because the inequality is a hypothesis there |
| Design set | arbitrary $G$; on it: no constant column, (E), (C), `NDAvg` at `mcut n p |S0| (capK n p) t`, and the second-moment inequality (l.84–91) | $G_t\cap\mathcal E_{\rm des}(q)$: retention from $\mathcal E_1$, (E), (C), (ND; $c_D,m_n(t)$), and the inequality from $\mathcal E_2(q)$ | yes on the good set |
| Support bound | $\abs{\supp u}\le2s+\lceil32t/\log n\rceil$ (l.90) | $\abs{\supp u}\le\min\{p,\sz+m_n(t)\}\le q$ | different bounds, each covering every support the proof uses: a draw outside $\mathcal U_t$ on $\mathcal E_1$ has $\abs{\supp u}\le\min\{p,\sz+m_n(t),2\sz+j_t\}$ |
| Where the design event enters | in the caller: $G=\{\mathcal E^+_{\rm des}(q_n(M))\}$, with `E2_raw` and `supSize_le_qwin_O1` (`Proof.lean` l.138–151) | inside the proposition, as one of its four events | same content, placed one level apart |
| Remainder | $3e^{-t/2}+P\{X\notin G\}$ (l.95) | $3e^{-t/2}+P^*\{G_t^c\cup\mathcal E_{\rm des}(q)^c\}$ | yes |
| Conclusion | exceptional data or $e^{-t/2}<\Pi\{d_H>C\sqrt{t/n}\ \text{or}\ \abs S>\abs{S_0}+33t/\log n\}$ (l.92–94) | display `eq:B-contract` | yes, population centre and 33 in both |
| Witnesses | $C_T=4(34(A+9)+2)$, $M_{0s}=\max\{M_0,2s\}$, onset $\max\{n_X,1600\}$ (l.98, 102) | $C_T=4[34(A+7)+8]$, $M_X$, $n_X$ | differ, as the notes record; the signed Lean statements are existential |

`E2_raw` is the remark's centring step word for word ($a'=a+\sum_ju_jm_j$, $w_j=\mathrm{sd}_ju_j$; hypotheses: second
moments, positive variances, $\mathcal E_2(q)$, $\abs{\supp u}\le q$). `window_O1` is
$2s+\lceil32t/\log n\rceil\le\lceil C_qM\log n\rceil$ for $0\le t\le M\log n$, $M\ge1$, $\log n\ge3$, as the notes say.

**Remark `T1s:rem-sm`, sentence by sentence.** Sentence 1 (what the proof uses of $\mathcal E_2(q)$): true. Sentence 2
(the bound on $\abs{\supp u}$ on $\mathcal E_1$): true. Sentence 3, first half (each of the two support bounds covers
every support used): true. Sentence 3, last clause, "the inequality itself needs only finite second moments": true in
the sense meant (to state and use it, as in `dist1_good` l.83), but it reads as if the inequality held under finite
second moments alone. Fix O1a-F3.

### Fixes

- **O1a-F1 (recommended).** `tex_wp/O1a/T1_contraction.tex` l.24. Replace
  "$\ldots\cap(\mathrm{ND};c_D,m_n(t))$. Then"
  by
  "$\ldots\cap(\mathrm{ND};c_D,m_n(t))$, where (C), (ND) and this $m_n(t)$ are those of the retained design, as in
  the setting. Then".
- **O1a-F2 (recommended).** l.77–78. Replace
  "On $\mathcal E_{\rm des}(q)$ every column is retained (Lemma~\ref{lem:B-des}(i)), so"
  by
  "On $\mathcal E_1\supseteq\mathcal E_{\rm des}(q)$ every column is retained, because $\hat s_j^2\ge\Var(x_j)/2>0$
  for every $j$; so".
- **O1a-F3 (required, wording).** l.113. Replace
  "the inequality itself needs only finite second moments."
  by
  "to state and to use the inequality only finite second moments are needed; positive variances enter only in
  deducing it from $\mathcal E_2(q)$."

When the built SHA arrives I will re-read the same Lean lines against it.

### O1a re-check of the applied fixes (`git diff 83934cd5 cbc46619 -- tex_wp/O1a/*.tex`): PASS

- O1a-F1 and O1a-F2 are in as written. **Remark `T1s:rem-sm`, last sentences (l.112–116):** every clause is true (the
  proposition's window covers every support used; Lean has $\abs{S_0}\le s$ and assumes the inequality on its design
  set for $\abs{\supp u}\le2s+\lceil32t/\log n\rceil$, `Dist1.lean` l.83, 90, which covers $2\sz+j_t$; coordinates in
  $L^2$ make $\E_x(a+u^\top x)^2$ finite). One word overreaches: positive variances are used once more in the paper's
  proof, for retention on $\mathcal E_1$ (l.78, $\hat s_j^2\ge\Var(x_j)/2>0$). Optional, for exactness: replace
  "positive variances enter only in deducing the inequality from $\mathcal E_2(q)$" by "positive variances enter only
  in deducing the inequality from $\mathcal E_2(q)$ and retention from $\mathcal E_1$".
- **Step 3 of Theorem 1 (`O1a/T1_thm1.tex` l.106–107):** true (a lost column has $\hat s_j=0$, so the design is
  outside $\mathcal E_1\supseteq\mathcal E_{\rm des}(q_n(M))$, and that failure is in the proposition's remainder and
  in $\mathcal E^{+c}$ of Step 5). Nothing is lost: Step 3 needs no implication, since $B_n$ equals the display's set,
  and $s_0^{\rm ret}\le\sz$ is still used where it belongs, in the proposition's bound on the good event (l.93).

---

## CP-B gaps (Prop S, Prop C, correspondence)

**Status: done, 2026-12-09 (Neon mechanical pre-check; per HQ's ruling of 2026-12-09, the gating read of these three §8
items is covered by HQ's CP-B consultants).** Check of the three items outside Parts B1–B5, against git snapshots
`proof-thm1-original`, `298f244f` and `c1ee9f97` (and the frozen `tex/` files).

### Gap 1. Move of Proposition S to Appendix B (`c1ee9f97`): **PASS**

- **Exact diff** of `proof-thm1-original:Manuscript/jrssb_draft/appendix/A1_thm1.tex` l.457–547 (`A1:sec:slack`,
  `A1:lem:super`, `A1:prop:S`) against `c1ee9f97:Manuscript/jrssb_draft/appendix/B_assumptions.tex` l.205–295 (l.204 is
  the port comment): **only two lines differ**:
  1. l.459 → l.207: `"This section and the next prove commentary that accompanies Theorem~\ref{thm:dist}; nothing in the
     proof above depends on them."` → `"This section proves commentary on Theorem~\ref{thm:dist}; the proof in
     Section~\ref{app:thm1} does not depend on it."`
  2. l.462 → l.210: `"By Lemma~\ref{A1:lem:dep} it depends on $(s,A,c_\psi,\bar\kappa)$ only"` →
     `"By Section~\ref{A1:sec:const} it depends on $(s,A,c_\psi,\bar\kappa)$ only"`.
- Every mathematical statement, constant ($C_1=33/C_\star^2$, $c_H=1/(4C_\star^2)$, $C_1=132c_H$, $528$, $4$,
  $3^{-j}(n+1)^{-j/2}$, $2c_H$), qualifier (including $s\ge1$, $A\ge1$, $L\ge1$, $c_\psi>0$, $\bar\kappa>0$,
  $k_\circ+j\le K$, $p\ge2k_\circ+2j-3$), label and proof step matches **verbatim**.
- **Pointers and macros at `c1ee9f97`:** all 13 distinct `\ref`/`\eqref` targets in l.205–295 exist and match their
  cited items (`A1:sec:const` at `A1_thm1.tex:518`, `A1:eq:consts` at l.532, dependence paragraph l.545–549;
  `lem:B-score`(a),(c), `lem:B-aux-det`(b), proof of `lem:B-aux-prior` l.75; `thm:dist`, `eq:thm1`, `thm:select`,
  `cor:fixed`, `cor:many`, `app:thm1`, `A1:lem:super`). All macros (`\pret`, `\Cc`, `\lmin`, `\sigs`, `\bstar`, `\abs`,
  `\norm`) are defined globally in `macros.tex`/`main.tex`.
- **Reference in `B2_result_remarks.tex` l.24:** `(Proposition~\ref{A1:prop:S} in Appendix~\ref{app:assumptions}.)`
  accurately supports remark 4 (l.20–23: $s\ge1$, $C_1\ge2c_H$) and resolves to `B_assumptions.tex`.

### Gap 2. Deletion of Proposition C (`c1ee9f97`): **PASS**

- **Mathematical comparison** of `proof-thm1-original:A1_thm1.tex` l.548–664 (`A1:sec:A5`, `A1:prop:C`) against
  `c1ee9f97:B_assumptions.tex` l.88–159 (`prop:B-A5`): **same proposition and proof, no substantive difference.**
  - Same sequence ($n\ge3$, $p=n$, $x=(z,\dots,z)$, $z\sim\Normal(0,1)$, $\alpha^*=0$, $\bstar=0$, $\sigs=1$,
    $y=\varepsilon\sim\Normal(0,1)$ independent of $z$).
  - Clauses (i), (ii), (iii), (iv) match identically ($\nu=a_0+n/2=0.01+n/2$ is defined in `B_assumptions.tex` l.18,
    `eq:B-closed`; $T=\{1,2\}$ at $c=2$ is in proof (i) l.115–117; non-uniqueness of the A1 triple $(0,\beta,1)$ with
    $\sum_j\beta_j=0$ is promoted into `prop:B-A5`(iv)'s statement).
  - Item `(ii')` of `A1:prop:C` is folded into `(iii)` of `prop:B-A5` (statement l.101–102 and proof l.145–147, omitting
    only the middle term $\Pin{\abs S\ge k}$ between $\Pin{\abs S=k}$ and $\Pin{\abs S\ge1}$, which is trivial by
    monotonicity): no mathematical content is lost.
  - Commentary `A1_thm1.tex` l.665–680 ("Reading, and what is not claimed") is duplicated in `B_assumptions.tex`
    l.78–81 (Occam factor) and l.161–168 (growing copies vs one duplicated pair, concentration on $\emptyset$ at
    $2U_n/\sqrt n$, not claimed in exact form or for nearly collinear designs); only the five-word tangent "anything
    about the density clause in this example" is absent.
- **Orphaned-reference check:** `A1_thm1.tex` l.548–680 defines only two labels (`A1:sec:A5` l.548, `A1:prop:C` l.550).
  `git grep` on `c1ee9f97` across `Manuscript/jrssb_draft/` for `A1:prop:C`, `A1:sec:A5` and `Proposition[~ ]C` returns
  **0 hits**.

### Gap 3. Correspondence notes and `CORRESPONDENCE_INDEX.md` (80 rows): **PASS WITH FIXES** (bookkeeping only)

All 80 rows of `CORRESPONDENCE_INDEX.md` were checked against `proof-thm1-original:Manuscript/jrssb_draft/appendix/`,
`298f244f:Theory_work/Dept/short/t1/tex/` (plus `tex/T1_moved_to_appB.tex` for rows 20–21 and `B_assumptions.tex` for
row 22), `tex/T1_*.notes.md` and `REMOVED_MERGED.md`. **Every row points at the right mathematical text**, and all
non-blank mathematical lines of `A1_thm1.tex`, `A0f_proof_D.tex` and the five `tex/` units are covered (the only
uncovered prose line in the five new units is the bridge `On $\mathcal E_{\rm des}(q)$:` at `T1_design.tex:284`).

- **Required bookkeeping fix (1 label misplacement):**
  - `CORRESPONDENCE_INDEX.md` **rows 12 and 14**: row 12 lists `A1:eq:C5` under `A1_thm1.tex:222–256` (`A1:lem:joint`),
    but in `proof-thm1-original:A1_thm1.tex` `\label{A1:eq:C5}` sits at **l.324**, inside Step 5 (row 14,
    `A1_thm1.tex:314–354`). Move `` `A1:eq:C5` `` from row 12 to row 14 (`REMOVED_MERGED.md` row A1-15 already has it
    in `258–354`).
- **Minor line-range / wording slips in `CORRESPONDENCE_INDEX.md` (optional):**
  - Row 2: `A1_thm1.tex:23–27, 37–44` omits `\label{A1:sec:conv}` at l.21 (and `\end{itemize}` at l.45); write
    `21–27, 37–45` or note `A1:sec:conv` l.21.
  - Row 5: omits `\label{A1:sec:inputs}` (l.47). Row 6: Fate says "four statements" while Old lists five (the fifth,
    `lem:B-D-exc`, is inlined in rows 29–31).
  - Row 19: `A1_thm1.tex:425–453` stops one line before the end of the `\todo` at l.454 (same in `T1_thm1.notes.md`).
  - Row 25: `T1_thm1.tex:44–51` includes `\begin{equation}\label{A1:eq:consts}` on l.51; (R-b)/(R-c) end on l.50
    (inherited from `T1_thm1.notes.md` §(a)).
  - Row 29: cites the whole lemma `A0f_proof_D.tex:81–129` for `lem:B-D-exc`(a), whereas rows 30–31 cite sub-ranges
    (`T1_thm1.notes.md` gives `84–85, 99` for (a)).
  - Rows 36 & 41: `A0c_tools.tex:144–162` (`lem:B-scale`) and `216–230` (`lem:B-hell`) start at `\item` (a), excluding
    the `\begin{lemma}\label{...}` lines at **l.141** and **l.213** (collapse artifact from `T1_scale_hell.notes.md`;
    exact ranges are `141–163` and `213–232`).
  - Row 64: `A0i_cited_proofs.tex:409, 432–437, 444` misses $\kappa_0$ at l.429–430 and l.440, and cites l.444 instead
    of l.445 (`T1_core.notes.md` §(a) has the exact list: `408–409, 429–430, 432–434, 440, 445`).
  - Row 76: `T1_contraction.tex:55–76` stops one line before `\end{proposition}` at l.77 (`T1_contraction.notes.md`
    §(b) has `55–77`).
  - Rows 20–23 ("Checked by"): update from "not covered" to `third Fable, CHECK_F3.md (CP-B gaps)`.
- **Stale entries found in `REMOVED_MERGED.md` §3 during cross-check** (not in `CORRESPONDENCE_INDEX.md`, which is
  accurate on all four): A1.1-7 (`prop:B-conc`, l.72) still has `new location` `T1_design.tex:272 (lem:B-des)` instead
  of `T1_design.tex:53 (prop:B-conc)`; A1.1-8 (`prop:B-contract`, l.73) still says "keeps general $\kappa_0$, $\sigs^2$";
  A1.1-9 (`lem:B-des`, l.74) and A1.1-12 (l.77) still say "merged with `prop:B-conc`" / "merged under `lem:B-des`" and
  A1.1-12 lists only `T1_design.tex l.127-205` (Steps 0–4 of (c)) rather than the full proof `79–242`. Also minor fate
  wording differences ("inlined" vs "merged" at row 10/A1-11; "removed as duplicate" vs "merged" at row 12/A1-14).
