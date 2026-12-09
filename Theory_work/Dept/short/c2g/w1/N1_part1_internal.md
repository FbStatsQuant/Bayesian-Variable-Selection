# W1-N1 Independent Audit: Internal Duplication and Dead Weight in Part I (`A4_cor2g_part1.tex`)

**Scope:** `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex` (961 lines), checked against the frozen statement in `Manuscript/jrssb_draft/sections/04_main_results.tex:234-329`, the charter `Theory_work/Dept/short/C2G_BRIEF.md` (§0–§3), and all downstream references across `Manuscript/jrssb_draft/` (including `A4_cor2g_part2.tex`).
**Frozen constants untouched throughout:** $c_H = 1/(4C_\star^2)$, $M_0$ (and the entire §2.1 chain defining $C_\star$, $C_5$, $M_{0\star}$), $C_{\rm sel}$, $c_0^\varkappa$, $C_*$, $j_*$, and the rate $r_{n,\varkappa}$ (as well as $C_{\mathfrak q}$).

---

## 1. §2.4 vs §3.3: Superset Fractional-Moment Bounds

### 1.1 Line-by-line comparison

Both §2.4 (`A4_cor2g_part1.tex:521-565`) and §3.3 (`A4_cor2g_part1.tex:768-828`) bound sums of Bayes factors $\mathrm{BF}_J := \ell(S_J)/\ell(S_0)$ over $J \subseteq [p]\setminus S_0$, $1 \le \abs J = j \le \bar\jmath := \min(\mbar, p-s_0)$, via pointwise reduction to $\|\mathsf W_J\|^2$ on the good event, Lemma `A4:lemSC`(c) at a fractional power $\gamma \in (0,1]$, prior-combinatorial summation via (D3), and Markov's inequality.

| Step | §2.4 (`A4_cor2g_part1.tex`) | §3.3 (`A4_cor2g_part1.tex`) | Identical or bookkeeping diff? |
| :--- | :--- | :--- | :--- |
| **Exact $\mathrm{BF}_J$ & $\log(1+u)\le u$** | `:525-528`: drops $2b>0$ via $\frac{2b+Q_{S_0}}{2b+Q_{S_J}}\le\frac{Q_{S_0}}{Q_{S_J}}$, gets $\exp\{\frac{\nu}{Q_{S_J}}(Q_{S_0}-Q_{S_J})\}$. | `:776,779`: keeps $2b+Q_{S_J}\ge Q_{S_J}$ and applies $\log(1+x)\le x$, gets $\exp\{\frac{\nu}{2b+Q_{S_J}}(t_{S_J}-t_{S_0})\}$. | **Literally identical** ($Q_{S_0}-Q_{S_J}=t_{S_J}-t_{S_0}$ and $b>0$ gives $2b+Q_{S_J}\ge Q_{S_J}$). |
| **Determinant factor** | `:529`: $(D_{S_0}/D_{S_J})^{1/2}\le[c_D(n+1)]^{-j/2}$ by (DG). | `:777`: $(D_{S_0}/D_{S_J})^{1/2}\le[c_D(n+1)]^{-j/2}$ by (DG). | **Literally identical.** |
| **Numerator via (D10)** | `:529-530`: floor $g=g_0$ (WF) + (E2$'$) ($\|y_c\|^2\le 2N(M_E+1)$); drops $\frac{n}{n+1}$ before multiplying by $\frac{\nu}{Q_{S_J}}\le\frac{1+\varepsilon_3}{2}$, obtaining ridge term $\frac{1+\varepsilon_3}{2}\rho_w$. | `:777-781`: floor $g=N\varphi_0^2$ (F$_\lambda$) + (S2) ($\|y_c\|^2\le 4n(M_E+1)$); keeps $\frac{n}{n+1}$ so $\frac{\nu n}{(n+1)Q_{S_J}}\le\frac{\upsilon_n}{2}$ and ridge term $\le \rho_n$ by (3.1). | **Same step, two inputs:** floor $g\in\{g_0, N\varphi_0^2\}$. Keeping $\frac{n}{n+1}$ in §2.4 is strictly tighter ($\upsilon_n(t) = \frac{n}{n+1}(1+\varepsilon_3) < 1+\varepsilon_3$). |
| **Denominator $Q_{S_J}$** | `:530` via (E3$'$): $Q_{S_J}\ge N(1-\varepsilon_2)$, $\varepsilon_2 = 44K^2\sqrt{t/n} + 1.5C_N(q\log n+t)/n$. | `:778-779` via (S3): $Q_{S_J}\ge N(1-\tilde\delta_n)$, $\tilde\delta_n = 44K^2\sqrt{\log n/n}+1.5C_N(q+1)\log n/n$. | **Literally identical:** $\tilde\delta_n \equiv \varepsilon_2(\log n)$ character for character. |
| **$\chi_J^2 \to \|\mathsf W_J\|^2$** | `:530-531` via (E5$'$): $\chi_J^2\le(1+5\delta_n)\|\mathsf W_J\|^2 + \omega_n$, where $\omega_n = O((\log n)^3/\sqrt n)$ is $j$-independent. | `:781-782` via (S4): $\chi_J^2\le(1+5\delta_n)\|\mathsf W_J\|^2 + j\omega_n^{\rm s}$, where $\omega_n^{\rm s} = O((\log n)^{5/2}/\sqrt n)$ is multiplied by $j$. | **Bookkeeping only:** (E5$'$) already holds on $\mathcal E_{\log n}\supseteq\mathcal G_n$, and $\omega_n \to 0$ is $j$-independent (stronger than $j\omega_n^{\rm s}$ for large $j$, still $o(1)$ for $j=1$). |
| **Excess factor $(1+\varepsilon_3)(1+5\delta_n)$ vs $1+\varepsilon'_n$** | `:531,535-537`: absorbed into the moment power $\lambda_2 := \lambda(1+\varepsilon_3)(1+5\delta_n)$ because $1-\lambda\varkappa=\vartheta/(2A+1)$ is $O(1)$. | `:782-784`: peeled off via truncation $\|\mathsf W_J\|^2\le\bar\varkappa_n\tau_j$ into $e^{j\varepsilon^\flat_n}$, leaving the power at $\lambda_n=(1-1/\log n)/\bar\varkappa_n$. | **Key bookkeeping difference.** Because $\varepsilon'_n(t) = O(\log n/\sqrt n)$ and $R_{0,j}^2 \le C_R^2(\log n)^2$ in *both* sections, $\frac{\varepsilon'_n(t)}{2}\|\mathsf W_J\|^2 \le \frac{\varepsilon'_n(t)}{2}C_R^2(\log n)^2 = O((\log n)^3/\sqrt n)\to 0$ is $j$-independent and works identically in **both** §2.4 and §3.3! |
| **Truncation radius in Lemma SC(c)** | `:534-535`: $R_{0,j} = \{\bar\varkappa_n(2j+3x_j)\}^{1/2} \le C_R\log n$, $R_{0,j}^2\ge 4j$. | `:808-809`: $(\bar\varkappa_n\tau_j)^{1/2}$ with $\tau_j=C_Aj\log n \ge 2j+3x_j$ at $t=\log n$; also $\le C_R\log n$. | **Bookkeeping only:** $R_{0,j}$ at $t=\log n$ works verbatim in §3.3 (eliminating $C_A$ and $\tau_j$). |
| **Moment bound (Lemma SC(c))** | `:538-539`: $\E[\mathbf 1_{\mathcal E_t}\mathrm{BF}_J^\lambda]$ using $(1-\lambda_2\bar\varkappa_n)^{-j/2}+e^{-2R_{0,j}^2}\le 2\Gamma^{j/2}$. | `:808-811`: $\E[(\Upsilon_n^{>j_1})^{\lambda_n}]$ using $(1-\lambda_n\bar\varkappa_n)^{-j/2}+e^{-2R_{0,j}^2}\le 2(\log n)^{j/2}$. | **Same inequality:** $(1-\gamma\bar\varkappa_n)^{-j/2}+e^{-2R_{0,j}^2}\le 2(1-\gamma\bar\varkappa_n)^{-j/2}$. |
| **Sum over $\abs J=j$ via (D3)** | `:543-547`: $\binom{p-s_0}{j}[\frac{w(s_0+j)}{w(s_0)}]^\lambda \le 2(j+1)^{s_0} n^{Aj(1-\lambda)}$ (drops $2^{-\lambda j}$ and replaces $p$ by $n^A$). | `:812-814`: $\binom{p-s_0}{j}[\frac{w(s_0+j)}{w(s_0)}]^{\lambda_n}\le 2(j+1)^{s_0}(2^{-\lambda_n}p^{1-\lambda_n})^j$ (keeps $2^{-\lambda_n}$ and $p$). | **Literally identical** if the unified bound keeps $2^{-\gamma}p^{1-\gamma}$ (then §2.4 drops $2^{-\lambda}\le 1$ and uses $p\le n^A$). |
| **Tail sum over $j>j_1$** | `:548-552`: $j_1=\lceil C_jt/\log n\rceil$ grows with $t$; uses $(j+1)^{s_0}\le e^{s_0(j_1+1)}e^{s_0i}$ and $e^{s_0}\tilde q\le\frac12$ to get $2e^{-4t}$. | `:813-815`: $j_1\in\{0,j_*\}$ is $O(1)$; uses $\mathfrak q_n\le\frac12$ to get $K_{s_0,j_1}\mathfrak q_n^{j_1+1}$. | **Genuinely distinct** (4 lines in §2.4, 2 lines in §3.3); stay at the call sites. |
| **Markov at power $\gamma$** | `:562-564`: applied to $A_n V > e^{-t}$ at power $\lambda$. | `:817`: applied to $\Upsilon_n^{>j_1} > \Theta\,\mathfrak q_n^{(j_1+1)/\lambda_n}$ at power $\lambda_n\ge\frac12$. | **Same step** at two thresholds; 1 line at each call site. |

### 1.2 Can ONE lemma serve both places with every named constant unchanged?

**Yes.** Peeling the $o(1)$ excess $\frac{\varepsilon'_n(t)}{2}\|\mathsf W_J\|^2$ off via the common truncation bound $\|\mathsf W_J\|\le C_R\log n$ (as §3.3 already does, rather than absorbing it into $\lambda_2$) unifies **both** the pointwise bound and the Lemma SC(c) fractional-moment summation into a single lemma parameterized by $(t, g, \mathsf r, \gamma)$, while keeping **every named constant unchanged** ($c_H, M_0, C_\star, C_5, M_{0\star}, \Gamma, C_j, \rho_w, C_{\rm sel}, c_0^\varkappa, C_*, j_*, r_{n,\varkappa}, C_{\mathfrak q}$).

### 1.3 Proposed statement of the unified lemma

Define once (with $1 \le t \le (\log n)^2$ and $\varepsilon_2(t) := 44K^2\sqrt{t/n} + 1.5C_N(q\log n+t)/n \le \frac12$):
$$\upsilon_n(t) := \frac{1+(0.02n+1)/(n^2-1)}{1-\varepsilon_2(t)},\qquad 1+\varepsilon'_n(t) := \upsilon_n(t)(1+5\delta_n),\qquad \zeta_n(t) := \frac{\upsilon_n(t)}{2}\omega_n + \frac{\varepsilon'_n(t)}{2}C_R^2(\log n)^2.$$
Note that $\varepsilon_2(t), \upsilon_n(t), \varepsilon'_n(t), \zeta_n(t)$ are nondecreasing in $t$ and $\zeta_n((\log n)^2) = O((\log n)^3/\sqrt n) \to 0$.

> **Lemma (`A4:lemSup`, Superset fractional moment).** Let $n \ge \max\{n_{\rm base}, n_c\}$, $1 \le t \le (\log n)^2$, and $\bar\jmath := \min(\mbar, p-s_0)$. Suppose $\mathcal E \subseteq \mathcal E_t$ is an event on which either $s_0=0$ (set $\mathsf r:=0$) or there exist a floor $g>0$ with $\lambda_{\min}(G_{S_0})\ge g$ and a deterministic $\mathsf r \ge 0$ such that $\frac{\nu}{2b+Q_{S_J}}\frac{n}{n+1}\frac{\|y_c\|^2}{(n+1)g} \le \mathsf r$ for every $J\subseteq[p]\setminus S_0$ with $1\le\abs J\le\bar\jmath$. With $R_{0,j} := \{\bar\varkappa_n(2j+3x_j)\}^{1/2}$ ($x_j = j(\log p+1)+t$) and
> $$a_j := \frac{w(s_0+j)}{w(s_0)}[c_D(n+1)]^{-j/2}e^{\mathsf r + \zeta_n(t)},\qquad \Upsilon_t^{>k} := \sum_{j=k+1}^{\bar\jmath}\sum_{\abs J=j} a_j\,e^{\|\mathsf W_J\|^2/2}\mathbf 1\{\|\mathsf W_J\|\le R_{0,j}\},$$
> we have:
> 1. *(Pointwise on $\mathcal E$.)* For every $J\subseteq[p]\setminus S_0$ with $1\le\abs J=j\le\bar\jmath$, $\mathrm{BF}_J \le a_j e^{\|\mathsf W_J\|^2/2}\mathbf 1\{\|\mathsf W_J\|\le R_{0,j}\}$; hence $\sum_{k<\abs J\le\bar\jmath}\mathrm{BF}_J \le \Upsilon_t^{>k}$ for every integer $k\ge 0$.
> 2. *(Fractional moment.)* For every $\gamma\in(0,1]$ with $\gamma\bar\varkappa_n < 1$ and every integer $k\ge 0$, with $Q(\gamma) := 2^{-\gamma}p^{1-\gamma}[c_D(n+1)]^{-\gamma/2}(1-\gamma\bar\varkappa_n)^{-1/2}$,
>    $$\E\big[(\Upsilon_t^{>k})^\gamma\big] \le 4\,e^{\gamma(\mathsf r+\zeta_n(t))} \sum_{j=k+1}^{\bar\jmath} (j+1)^{s_0}\,Q(\gamma)^j.$$

**Check of both instantiations (all frozen constants preserved):**
- **§2.4:** $t$ in (2.1), $\mathcal E = \mathcal E_t$, $g=g_0$, $\mathsf r = \frac{\upsilon_n(t)}{2}\rho_w$ (by (E2$'$), $\|y_c\|^2\le 2N(M_E+1)$), $\gamma=\lambda$, $k=j_t:=\lceil C_jt/\log n\rceil$. With $\lambda\bar\varkappa_n\le 1-\vartheta/(4A+2)$ and $\frac{\upsilon_n((\log n)^2)}{2}\rho_w + \zeta_n((\log n)^2)\le\rho_w$, we have $e^{\lambda(\mathsf r+\zeta_n(t))}\le e^{\rho_w}$ and $Q(\lambda) \le (\Gamma/c_D)^{1/2}n^{-\vartheta/(2\varkappa)} = \tilde q$ (dropping $2^{-\lambda}\le 1$, $c_D^{-\lambda/2}\le c_D^{-1/2}$, $p\le n^A$). The 4-line geometric tail gives $\E[(\Upsilon_t^{>j_t})^\lambda]\le 8e^{\rho_w}e^{-4t}$, reproducing $C_5 = 16\cdot 4^s e^{\rho_w}$ and $M_{0\star}$ verbatim.
- **§3.3:** $t=\log n$, $\mathcal E = \mathcal G_n$, $g=N\varphi_0^2$, $\mathsf r = \rho_n$ (by (3.1)), $\gamma=\lambda_n=(1-1/\log n)/\bar\varkappa_n$, $k=j_1\ge 0$. With $\rho_n+\zeta_n(\log n)\le 1$, we have $e^{\lambda_n(\mathsf r+\zeta_n(\log n))}\le e$ and $Q(\lambda_n) = 2^{-\lambda_n}p^{1-\lambda_n}[c_D(n+1)]^{-\lambda_n/2}(\log n)^{1/2} =: \mathfrak q_n^{\rm new} \le \mathfrak q_n$ (strictly tighter because $e^{\lambda_n\varepsilon^\flat_n}$ disappears!). Then $(\mathfrak q_n^{\rm new})^{1/\lambda_n} \le \frac12 e^{1.2} c_D^{-1/2} e^{4A\varkappa} r_{n,\varkappa} \le C_{\mathfrak q}r_{n,\varkappa}$ ($\frac12 e^{1.2}\approx 1.66 < e$), and $\E[(\Upsilon_{\log n}^{>j_1})^{\lambda_n}] \le 4e\,K_{s_0,j_1}(\mathfrak q_n^{\rm new})^{j_1+1}$ reproduces Lemma 3.3(a)–(c) verbatim.

### 1.4 Intermediate sequences and threshold conditions affected

- **Eliminated completely (8 sequences + 1 constant):**
  - $\varepsilon_3$ (`:428,445,491,531`) $\to$ merged into $\upsilon_n(t)$.
  - $\lambda_2$ (`:430,445,451,535-537`) $\to$ no longer needed ($\lambda$ is used directly).
  - $\tilde\delta_n$ (`:662,664,672,682,707,741,745-746,779,837,850`) $\to$ literally $\varepsilon_2(\log n)$.
  - $C_A, \tau_j$ (`:645,665-668,709,749-752,757,772,784,787,808-809`) $\to$ replaced by $R_{0,j}$ and $C_R\log n$.
  - $\Delta_n^{\rm s}, \omega_n^{\rm s}$ (`:665-669,671-672,710,751-752,758,782`) $\to$ replaced by $\Delta_n, \omega_n$ (note $\Delta_n$ and $\Delta_n^{\rm s}$ have the same $O((\log n)^2/\sqrt n)$ order, so $\Delta_n/\sqrt{C_*\log n}\to 0$ still gives $\iota_n\to 0$ in (S5)).
  - $\varepsilon^\flat_n$ (`:668,672,677,684,773,803`) $\to$ absorbed into the $j$-independent $\zeta_n(\log n)$.
- **Kept / lightly updated:** $\omega_n$ (kept unchanged, now used in both §2 and §3); $\rho_w$ (kept unchanged, frozen in $C_5$); $\rho_n$ (kept unchanged, also used in (U2)/(U3)); $\tilde q$ (kept unchanged); $\mathfrak q_n$ (simplified by dropping $e^{\lambda_n\varepsilon^\flat_n}$); $\upsilon_n(t), \varepsilon'_n(t)$ (generalized from $t=\log n$ to general $t$, plus $\zeta_n(t)$).
- **Threshold conditions restated:**
  - $n_{\rm I}$(b) (`:439`): add $\varepsilon_2((\log n)^2)\le\frac12$ (and the (E2$'$) upper bound condition $\varepsilon_1((\log n)^2)+3C_N(s\log n+(\log n)^2)/N\le 1$, see §2 below).
  - $n_{\rm I}$(d) (`:444`): drop $\varepsilon_2\le\frac12$ and $\varepsilon_1+6C_Nt/N\le\frac12$ (now subsumed by (b)).
  - $n_{\rm I}$(e) (`:445`): replace `$\lambda_2\le 1$, $\lambda_2\bar\varkappa_n\le 1-\vartheta/(4A+2)$, $(1+\varepsilon_3)(\rho_w+\omega_n)\le 2\rho_w$` by `$\lambda\bar\varkappa_n\le 1-\vartheta/(4A+2)$ and $\frac{\upsilon_n((\log n)^2)}{2}\rho_w + \zeta_n((\log n)^2)\le\rho_w$` (neither depends on $t$!).
  - $n_{\rm I}$(f) (`:446`): unchanged.
  - $n_{\rm II}$ (`:682-684`): drop $\tilde\delta_n\le\frac12$ (in $n_{\rm I}$(b)); replace $\rho_n\le 1$ and $\varepsilon^\flat_n\le 0.1$ by $\rho_n+\zeta_n(\log n)\le 1$ (which implies $\rho_n\le 1$ as $\zeta_n\ge 0$); update $\iota_n$ to use $\Delta_n$ instead of $\Delta_n^{\rm s}$.

### 1.5 Net saving, risk, and Owner Rule assessment

- **Net saving:** **~50–55 tex lines** (replacing ~23 lines in §2.4 Steps 1–3, ~27 lines in §3.3 Lemmas 3.2 & 3.3(a), and ~16 lines of duplicate sequence/threshold definitions in §2.2 & §3.1, minus ~20 lines for `A4:lemSup` and ~8 lines for the two instantiations; disjoint from (S4) counted in §2 below).
- **Risk:** **Very low.** Every inequality is elementary, holds for $s_0=0$ (in §2.4) as well as $s_0\ge 1$ (in §3.3), and preserves all frozen constants verbatim. The only numerical check to keep explicit in the rewrite is $\zeta_n((\log n)^2) = O((\log n)^3/\sqrt n)\to 0$ and $\frac12 e^{1.2}<e$.
- **Owner Rule check:** **Within the Owner Rule.** This merges two copies of the exact same computation (good event $\to$ (DG)+(D10)+Lemma PR $\to$ Lemma SC(c) $\to$ (D3) sum) without changing the good event, decomposition, union-bound order, or any constant/rate. The sole micro-shift is peeling $\varepsilon'_n(t)$ off via the truncation $\|\mathsf W_J\|\le C_R\log n$ in §2.4 (already used on the same truncation event in §3.3) instead of absorbing it into $\lambda_2$; this is pure bookkeeping compression. *(Note: if an ultra-strict reading insisted on keeping $\lambda_2$ in §2.4, only the pointwise bound up to $\chi_J^2$ could be shared, forfeiting ~25 lines of the saving.)*

---

## 2. Lemma 2.2 (`A4:lem2.2`) vs Lemma 3.1 (`A4:lem3.1`)

### 2.1 Item-by-item correspondence

| Lemma 3.1 item (`:702-712`) | Correspondence in Lemma 2.2 (`:484-495`) at $t=\log n$ | Status |
| :--- | :--- | :--- |
| **(S1)** `:702-704` | $\pret=p$, $S_0\in\Om^w$, (WF), (DG), (E) are **exact copies of (E0)** (`:484`). $\theta_j^{*2}\ge (b_j^{\Cc})^2/2$ is a 1-line consequence of $\hat s_j^2/\operatorname{Var}(x_j)\ge\frac12$ already listed in §1.2 (`:269`). **(F$_\lambda$)** uses A7$'^\varkappa$(a) and $s+j_*\le q$. | Split: fold $\theta_j^{*2}\ge(b_j^{\Cc})^2/2$ into (E0); keep only **(F$_\lambda$)** in Lemma 3.1. |
| **(S2)** `:705-706` | $\abs{\|e\|^2-N}\le 29K^2\sqrt{n\log n}$ is **literally (E1$'$)** (`:485`); $\|P_Te\|^2\le C_N(\abs T+1)\log n$ is **literally (N2$'$)** (`:486`); $\|y_c\|^2\le 4n(M_E+1)$ and $b\le 6b_0(M_E+1)$ are **weaker than (E2$'$)** (`:489`, $\|y_c\|^2\le 2N(M_E+1)$, $2b\le 4b_0(M_E+1)=\bar b$). | **100% redundant** once (E2$'$) holds on $1\le t\le(\log n)^2$! |
| **(S3)** `:707-708` | $Q_S\ge N(1-\tilde\delta_n)$ is **literally (E3$'$)** (`:490`, since $\tilde\delta_n\equiv\varepsilon_2(\log n)$); $s_y^2\ge\frac12$, non-constant $y$, $b>0$ are **literally the lower half of (E2$'$)** (`:489`). | **100% redundant** once $\varepsilon_2((\log n)^2)\le\frac12$ is in $n_{\rm I}$(b)! |
| **(S4)** `:709-710` | $\|\mathsf W_J\|^2\le\bar\varkappa_n\tau_j$ is a weaker form of (S) (`:461`); $\chi_J^2\le(1+5\delta_n)\|\mathsf W_J\|^2+j\omega_n^{\rm s}$ is a **duplicated variant of (E5$'$)** (`:495`, $\chi_J^2\le(1+5\delta_n)\|\mathsf W_J\|^2+\omega_n$). | **100% redundant** with (S) + (E5$'$) at $t=\log n$. |
| **(S5)** `:711` | $N_S\le\varkappa(1+\iota_n)C_*\log n$ (uses (G4$'$) and $C_*$). | **Genuinely new to §3** (simplify by using $\Delta_n$ from (E5$'$) instead of $\Delta_n^{\rm s}$). |
| **(S6)** `:712` | $J_n\subseteq J_n^{\rm samp}$; $J_n=S_0$ under A7$'$(b). | **Genuinely new to §3.** |

**Key verification for lifting (E2$'$) and (E3$'$) to all $1 \le t \le (\log n)^2$:**
1. Move $\varepsilon_2((\log n)^2)\le\frac12$ and $\varepsilon_1((\log n)^2) + 3C_N(s\log n+(\log n)^2)/N \le 1$ into $n_{\rm I}$(b) (neither depends on $t$; the second is weaker at $t=(\log n)^2$ than existing (d)'s $\varepsilon_1+6C_Nt/N\le\frac12$).
2. Prove (E3$'$) *before* (E2$'$): $Q_S\ge\|e\|^2-\|P_Se\|^2\ge N(1-\varepsilon_2(t))\ge N/2$ for all $1\le t\le(\log n)^2$.
3. Then the lower half of (E2$'$) follows in half a line (as in (S3) `:746`): $Ns_y^2 = \|y_c\|^2 \ge Q_{S_0}\ge N/2$ (by $t_{S_0}\ge 0$ in (D1)), so $s_y^2\ge\frac12$ and $b>0$.
4. For the upper half of (E2$'$): by (N3$'$) at $S=\emptyset$ and (N2$'$), $2\abs{\mu_c^\top e} \le 2\|\mu\|\sqrt{C_N(s_0\log n+t)} \le \frac13\|\mu\|^2 + 3C_N(s\log n+t)$, so $Ns_y^2 \le \frac43 nM_E + N(1+\varepsilon_1(t)+3C_N(s\log n+t)/N) \le 2N(M_E+1)$ (since $\frac43 n/N < 1.34 < 2$ for $n\ge e^8$). This holds for **every** $1\le t\le(\log n)^2$ (including $s_0=0$ and $t=\log n$), giving $\|y_c\|^2\le 2N(M_E+1) < 4n(M_E+1)$ and $2b\le 4b_0(M_E+1)=\bar b < 12b_0(M_E+1)$ — strictly stronger than (S2) in both (3.1) and (U2)(ii)!

### 2.2 Structure of the unified "Consequences on the good event" lemma

- **Master Lemma `A4:lem2.2` (Consequences on $\mathcal E_t$):**
  - *(Part (a), for every $n\ge\max\{n_{\rm I},n_c\}$ and every $1\le t\le(\log n)^2$):* (E0) (adding $\theta_j^{*2}\ge (b_j^{\Cc})^2/2$), (E1$'$), (N2$'$), (N3$'$), (E3$'$), (E2$'$) ($\frac12\le s_y^2\le 2(M_E+1)$, $0<2b\le\bar b$), and (E5$'$).
  - *(Part (b), for $t$ in (2.1)):* (E4$'$).
- **Slimmed Lemma `A4:lem3.1` (Selection event $\mathcal G_n$):**
  - States $\P(\mathcal G_n^c)\le 12/n$ and that on $\mathcal G_n\subseteq\mathcal E_{\log n}$, **all items of Lemma `A4:lem2.2`(a) hold at $t=\log n$**, together with the three selection-specific consequences **(F$_\lambda$)**, **(S5)**, **(S6)**, plus the 1-line ridge bound (3.1) (`:862-864`).

### 2.3 Net saving and risk

- **Net saving:** **~32–36 tex lines** (Lemma `A4:lem3.1` drops from 68 lines `:699-766` to ~36 lines by deleting (S1) overlap, (S2), (S3), (S4), plus ~2 lines saved in Lemma 2.2 by deriving $s_y^2\ge\frac12$ from (E3$'$) and ~2 lines in (S5) using $\Delta_n$). *(Option, already in text at `:737-738`: replacing the 9-line $\mathcal E_3$ proof of (F$_\lambda$) `:728-736` by the 2-line $\mathcal E_2(q)$ proof already printed at `:737-738` saves an additional 5–7 lines with zero route change, since $\mathcal E_3\subseteq\mathcal E_2(q)$ is already proved in Lemma E3(ii).)*
- **Risk:** **Nil.** Every inequality in Lemma 2.2(a) at $t=\log n$ is equal to or strictly stronger than (S1)–(S4), and no frozen constant changes.

---

## 3. Dead Weight, Tangents, and Sub-item Audit

Every label and sub-item in `A4_cor2g_part1.tex` was searched across the entire `Manuscript/jrssb_draft/` tree (including `A4_cor2g_part2.tex`).

### 3.1 Explicit audit of items flagged in the brief

- **Lemma `A4:cor3.4` (`:824-827`):** **0 uses anywhere in Part I or Part II.** §3.5 (`:936,946`) bounds $\Upsilon_n^{>0}$ directly via Lemma `A4:lem3.3`(b)–(c) at $j_1=0$. **CUT.**
- **Remark `A4:remSC` (`:353-360`):**
  - (1) $d+2\sqrt{dx}+2x\le 2d+3x$: used at `:475,719` (trivial AM-GM; inline 1 clause in Lemma SC(b)).
  - (2) $\varkappa<\frac32\Rightarrow R_0^2\le 48(d+x)$: used implicitly (uncited) at `:474,718` (inline 1 clause in Lemma SC(b)).
  - (3) range necessity, (4) restating hypotheses already on `:284`, (5) fixed-radius variant $R=(\log n)^2$: **0 uses; pure tangents/commentary. CUT.**
- **Lemma B(c) (`:184,199`):** **ON-PATH — used twice**, at `:248` (Lemma E3, $\bar u_T$) and `:472` (Lemma 2.1, $n\bar\varepsilon^2\le 2K^2t$ in (N1$'$)). **KEEP** (already 2 lines). (Note also: Lemma B(b) is used externally by `A4_cor2g_part2.tex:299`.)
- **(D1)–(D11) sub-claim audit (`:114-170`):**
  - **(D1)** (`:114-117`): all 3 sub-claims used (Part I `:160,169,505,511,527,568,744,746,842,854`; Part II `:712-713`). Close `\todo` `:117` in 2 lines.
  - **(D2)** (`:118-119`): both sub-claims used ($1\le D_S\le(n+1)^{\abs S}$ at `:574`; $D_T/D_S$ at `:169,855` and Part II `:707`). **KEEP.**
  - **(D3)** (`:120-124`): all 4 sub-claims used ($w(k)/w(k')$ at `:168,855`; binomial ratio at `:543,812`; $1/w(s_0)$ and $\sum_S w(\abs S)=1$ at `:574-575`). *Closure note for `\todo` `:124`:* $\sum_{k=0}^p\binom{p}{k}/\binom{2p-1}{k}=2p\int_0^1(1-u)^{p-1}du=2$ proves $\sum_S w(\abs S)=1$ in 1 line (and even `lem:B-aux-tail`(a)'s $\le 2$ already suffices at `:575` since $2^{s_0+2}\le C_5\le e^t$).
  - **(D4)** (`:125-127`): used at `:274,569` and Part II `:713`. **KEEP.**
  - **(D5)** (`:128-130`): lower bound used at `:856`; **both** upper and lower bounds used in Part II `:710`; upper bound with general floor $g$ **subsumes (D10)**! Close `\todo` `:130` in 2 lines from (D1) and merge (D10) into (D5).
  - **(D6)** (`:131-133`): used once at `:871` (single-use; state with general floor $g$ or inline at (U3)).
  - **(D7)** (`:134-136`): 1st item (PIP) used at `:951`, 2nd item ($\pi(S_0)>\frac12$) used at `:956`; **3rd item (`$1-\PIP_j\le\pi(S\not\supseteq J)$ for $j\in J$`, `lem:B-post`(d)) has 0 uses** (Cor 2G(ii)(a) makes no PIP claim). **CUT 3rd item.**
  - **(D8)** (`:137-146`): single-use at `:615`; ON-PATH (keep tighter or inline into §2.8).
  - **(D9)** (`:147-156`): single-use at `:583,589`; ON-PATH. *Closure note for `\todo` `:156`:* `lem:B-aux-chi`(a) ($\P(\chi^2_d>2d+3x)\le e^{-x}$) **already closes `:156` with zero change to $C_X$**, because at `:590` $\abs S\log n\le C_dt$ and $\log n\ge 8$ give $2\abs S+3t\le (2C_d/\log n+3)t < (2C_d+4)t$! Only the 2 Gamma tail bounds (`:155`) need porting.
  - **(D10)** (`:157-163`): used at `:529,777`; literal specialization of (D5)'s upper bound. **MERGE into (D5).**
  - **(D11)** (`:164-170`): used at `:555,833`; ON-PATH. (Cut its restatement **(U1)** at `:832-833`.)

### 3.2 Complete dead-weight and tangent table

| Location (`A4_cor2g_part1.tex`) | Lines | Content | Used by | Action | Est. saving |
| :--- | :---: | :--- | :--- | :--- | :---: |
| `:21-25` | 5 | `\paragraph{Where the two assumptions on the residual enter.}` | None | Cut (OFF-PATH motivation) | 5 |
| `:29-36` | 8 | `\paragraph{Results used as inputs.}` (defensive meta-prose) | None (list only) | Compress to 2-line lemma list | 6 |
| `:38-48` | 11 | `\paragraph{Symbols.}` (Part II collision disclaimers + local defs + unused $e_1$) | Part I standing symbols only | Compress to 2 lines (move Part II note to Part II) | 9 |
| `:87-91` | 5 | Verbose derivation of (0.1) + "The law of $e$ is never used below" | Trivial 1-line algebra | Compress to 2 lines | 3 |
| `:135` | 1 | 3rd sub-claim of (D7) ($1-\PIP_j\le\pi(S\not\supseteq J)$) | **None** | Cut (dead weight) | 1 |
| `:157-163` | 7 | (D10) as standalone proved item | `:529,777` | Merge as 1-line specialization of (D5) | 5 |
| `:276-279` | 4 | Meta-commentary on `lem:B-des` hypotheses | None | Compress to 1 line | 3 |
| `:301` | 1 | `(Part (c) is proved before (b), which uses it.)` | None | Cut after swapping (b)/(c) | 1 |
| `:353-360` | 8 | Remark `A4:remSC` items (1)–(5) | (1)–(2) only (AM-GM / $\varkappa<\frac32$) | Cut Remark; inline (1)–(2) in 1 line in Lem SC | 7 |
| `:390` | 1 | Commentary after Lemma PR ("The second term of $\rho$...") | None | Cut (OFF-PATH) | 1 |
| `:394-396` | 3 | §2 intro comparison to Gaussian core + `\Aimp` | None | Compress to 1 line (close `\Aimp`) | 2 |
| `:414-415` | 2 | Numerical example `At $\varkappa=1$: $\lambda=\dots$, $\Gamma=8A+4$, $C_j=32$.` | **None** | Cut (OFF-PATH example) | 2 |
| `:467-468` | 2 | Parenthetical in Lemma 2.1 forward-referencing §3 | None | Cut once (a)–(c) are clean | 2 |
| `:532,540-541` | 3 | Commentary in §2.4 ("weak floor...", "Nothing is conditioned on...") | None | Cut (OFF-PATH) | 3 |
| `:606` | 2 | Commentary after Prop 2.7 (`$\E[m_b(S)/f_0]=1$`) | None | Cut (OFF-PATH) | 2 |
| `:619-620` | 2 | Commentary in §2.8 on uncapped posterior | None | Cut (OFF-PATH) | 2 |
| `:635-639` | 5 | §3 intro comparison + `\Aimp` + commentary | None | Compress to 1 line (close `\Aimp`) | 4 |
| `:737-738` | 2 | Alternative proof of (F$_\lambda$) via $\mathcal E_2(q)$ | Redundant duplicate | Cut (2 lines) — *or* adopt to replace `:728-736` (+5 more lines) | 2 |
| `:820-822` | 3 | `\emph{Where the rate comes from.}` | None | Cut (OFF-PATH commentary) | 3 |
| `:824-827` | 4 | **Lemma `A4:cor3.4`** (Superset mass, summed) | **None** (0 uses) | **Cut (dead weight)** | 4 |
| `:832-833` | 2 | **(U1)** restatement of (D11) | `:905,919` | Cut; cite (D11) directly | 2 |
| `:878-880` | 3 | Commentary after (U3) ("This is where $C_{\rm sel}$ enters...") | None | Cut (OFF-PATH) | 3 |
| `:882-892` | 11 | **Variant (a cross-check, not used by the proof)** + `\Aimp` `:890` | **None** (explicitly unused) | **Cut (dead weight; closes `\Aimp` `:890`)** | 11 |
| `:919-922` | 4 | `\emph{This is where the enlarged floor is needed.}` | None | Cut (OFF-PATH commentary) | 4 |
| **Total** | **99** | *(disjoint from §1–§2 merges; includes §0 compression)* | | | **87** |

*(Note: of the 87 lines above, ~60 lines are pure dead weight/OFF-PATH cuts and ~27 lines are §0 compression / (D10)→(D5) merge. Closing the remaining 4 substantive `\todo`s in §0.4 (`:117,124,130,155`) adds back ~8 lines.)*

---

## 4. Forward References and Reordering

Every non-roadmap forward reference and out-of-order dependency in `A4_cor2g_part1.tex`:

1. **Lemma 3.2 (`:780`) $\to$ equation `(3.1)` of §3.4 (`:862-864`):** Lemma 3.2 explicitly forward-cites `(3.1)` (`which uses only $\nu\le n$ and (S2)`).
   - **Fix:** State and prove the 1-line inequality `(3.1)` inside §3.2 (right after Lemma 3.1 / definition of $\rho_n$), before both §3.3 and §3.4.
2. **Lemma SC(b) vs (c) (`:292-351`):** Statement puts tail (b) before truncated MGF (c); line `:301` apologizes `(Part (c) is proved before (b), which uses it.)`, and proofs run (a), (c), (b).
   - **Fix:** Swap (b) and (c) in the statement of Lemma SC so statement and proof run in strict topological order (a) $\to$ (b) MGF $\to$ (c) tail.
3. **Lemma 3.3(a) vs (b) (`:792-818`):** Statement puts moment bound (a) before $\mathfrak q_n \le \frac12$ (b); proof proves (b) first because (a) uses $\mathfrak q_n \le \frac12$.
   - **Fix:** Put the $\mathfrak q_n$ bound first (as (a)), then the moment and Markov tail (as (b)).
4. **(D5) and (D6) (`:128-133`) $\to$ $\varphi_0, \eta_n$ in §3.1 (`:650`):** (D5) uses $\varphi_0$ and defines $\eta_n := 1/((n+1)N\varphi_0^2)$ 522 lines before $\varphi_0$ is defined (and §3.1 re-defines $\eta_n$ identically at `:650`); (D6) also uses $\varphi_0$ and defines $\Delta_S$ (re-defined at `:655`).
   - **Fix:** State (D5) and (D6) with a generic floor $g>0$ (matching (D1) and subsuming (D10)); instantiate $g=N\varphi_0^2$ in §3.
5. **§0.2–§0.3 (`:95,108-109`) and §3 (`:659,681,694,716,740`) $\to$ §2.2–§2.3 ($\mathcal E_t$, $n_{\rm I}$(a)–(c), Lemmas 2.1–2.2):** Putting the shared event $\mathcal E_t$, shared sequences $(\delta_n, C_R, \bar\varkappa_n, \Delta_n, \omega_n)$, and shared threshold conditions (a)–(c) inside §2 forces forward refs from `:95,109,448,467-468,481-482` and awkward caveats ("these three do not refer to (2.1)", "§3 uses this at $t=\log n$").
   - **Fix (recommended reordering, zero proof change):** Place a brief **§1.5 (Shared good event and superset fractional moment)** at the end of §1 containing: common window $q$ & shared sequences ($\delta_n, C_R, \bar\varkappa_n, \varepsilon_1, \varepsilon_2, \upsilon_n, \varepsilon'_n, \Delta_n, \omega_n, \zeta_n$), common onset $n_{\rm base}$ (current (a)–(c) + $\varepsilon_2((\log n)^2)\le\frac12$ + (E2$'$) upper condition), $\mathcal E_t$, Lemma 2.1, Lemma 2.2(a), and unified `A4:lemSup`. Then §2 contains only Part I(i)-specific constants/onsets/(E4$'$) and §2.4–§2.8, and §3 contains only Part I(ii)-specific constants/onsets/$\mathcal G_n$ and §3.3–§3.5.
6. **§1.2 (`:270-274`) vs §2.1 (`:402`):** $M_E, M_C, B, g_0, c_D$ are defined in §1.2 and re-defined verbatim in §2.1. Define once in §1.2 and refer back in §2.1.
7. **Lemma 2.2 proof (`:506-511`):** Ordering (E3$'$) before (E2$'$) lets $s_y^2\ge\frac12$ follow in half a line from $Q_{S_0}\ge N/2$.

---

## 5. Notation Collisions and Shrinking the "Symbols" Paragraph

| Symbol | Colliding meanings in `A4_cor2g_part1.tex` (with lines) | Minimal renaming |
| :--- | :--- | :--- |
| $c$ | (1) window multiplier $c=c_w+s$ (`:107,453,631,960`); (2) ridge $c=1$ (`:116,127`); (3) sub-Gaussian param $c\ge 1$ & $\mathsf c=8c^2$ in Lem B (`:178-199,246,309,471`); (4) $c:=C_\beta^2/16$ in §3.1 (`:648-652,685,763,871`); (5) vector $c\in\R^T$ in (F$_\lambda$) (`:729-737`, explicit collision apology at `:729`!). | Rename vector $c\in\R^T$ at `:729-737` to $a\in\R^T$ (removes apology). Write $n_{c_w+s}$ (as `:624` already does) instead of $n_c$, dropping standalone $c=c_w+s$. |
| $t$ | (1) MGF dummy in (R1)/Lem B (`:65,178,199`); (2) $t_S=y_c^\top M_Sy_c$ (`:76,159,746,776-778,854,857`); (3) event level $t$ (`:44,225-266,418-629,659`); (4) vector $t$ in Part II (`:44`). | Use $u$ for the MGF dummy at `:65,178,199`. Keep $t$ for level and $t_S$ (subscripted, matches §A.1). Leave Part II's $t$ to Part II. |
| $v$ | (1) posterior variance draw $v$ (`:43,54,79,97,139,147-151,583-594,616`); (2) Bernstein param $v=160c^4$ in Lem B(b) (`:193-197`); (3) whitened block $\mathsf v$ (`:214-286,373-384`); (4) Part II statistic (`:43`). | Rename $v:=160c^4$ at `:193-197` to $v_0$. Keep $v$ (variance) and $\mathsf v$ (block). |
| $q$ | (1) window $q=\lfloor(c_w+s)\log n\rfloor$ (`:45,106-107,225-285,365-366,425-515,612-613,662-757`); (2) geometric bases $\tilde q$ (`:546-551`) and $\mathfrak q_n$ (`:677,793-815,909`); (3) Part II probability (`:45`). | Keep $q$ for the window; use $Q(\gamma)$ in `A4:lemSup` (and keep $\tilde q, \mathfrak q_n$ distinct). |
| $e$ | (1) contrast noise $e=U^\top\varepsilon$ (`:45-46,81-91,126,159-162,369-376,485-581,654-873`); (2) coordinate vectors $e_1, e_j$ (`:46,257`; $e_1$ has **0 uses** in Part I!); (3) Euler's $e$ everywhere. | Drop unused $e_1$ from `:46`; write "the $j$-th coordinate vector $\mathbf e_j$" inline at `:257`. |
| $U$ | (1) $n\times N$ contrast matrix $U$ (`:46-47,73-91,376`); (2) standardised residual $U$ in Part II (`:47`); (3) model set $\mathcal U$ (`:896-933`). | Keep $U$ in Part I (only 8 lines in §0–§1); let Part II declare its own $U$. |
| $\lambda$ | (1) MGF param in Lem B (`:180-197`); (2) power in Lem SC(c) & $\lambda_{\rm LM}$ (`:296-349`); (3) fixed power $\lambda$ & $\lambda_2$ in §2 (`:24,403-451,534-563`); (4) $\lambda_S:=\mathsf L_S/t$ in §2.5 (`:567,571`!); (5) $\lambda_n$ in §3 (`:676-684,790-909`); (6) `(F_\lambda)` & `\lmin`. | Drop $\lambda_2$ (via `A4:lemSup`). Rename $\lambda_S$ (`:567,571`) to $u_S$. Use $\gamma$ for the free power in Lem SC(c) and `A4:lemSup`, reserving $\lambda$ (§2.1) and $\lambda_n$ (§3.1). |
| $\Delta$ | (1) $\Delta_S=\|(I-P_S)\mu_c\|^2$ (`:132,655,871-873`); (2) mean discrepancy $\Delta(x)$ (`:139-146,610-616`); (3) $\Delta_n$ (`:429-433,517-518`); (4) $\Delta_n^{\rm s}$ (`:665-671,751-758`). | Drop $\Delta_n^{\rm s}$. Rename $\Delta_n$ (4 uses) to $h_n$. Keep $\Delta(x)$ (matches `lem:B-hell`) and $\Delta_S$ (matches Thm 2). |
| $J$ | (1) added set $J=\mathsf D\setminus\mathsf A$ / superset $S_J$ (`:218-220,271,366-390,461-563,655-815`); (2) missing true vars $J(S)=S_0\setminus S$ (`:131-170,653-945`); (3) false positives $J'(S)=S\setminus S_0$ (`:555-904`); (4) frozen $J_n, J_n^{\rm samp}$ (`:651-945`); (5) dead-weight $J$ in (D7) (`:135`). | Cut dead-weight $J$ in (D7). Keep $J_n$ (frozen) and $J(S), J'(S), J$ (standard in paper's selection proof; functional arguments distinguish them). |
| $j_1$ | (1) level-dependent cutoff $j_1:=\lceil C_jt/\log n\rceil$ in §2 (`:424,548-563`); (2) free integer parameter $j_1\ge 0$ in §3 (`:657,787-827,936`). | Rename §2's cutoff to $j_t := \lceil C_jt/\log n\rceil$; keep $j_1$ (or $k$) as the free integer in `A4:lemSup` and §3. |
| $\rho$ | (1) ridge bias $\rho'$ (`:126,274`); (2) net radius $\rho\in(0,1)$ (`:203-205`); (3) Schur score vector $\rho$ in Lem PR (`:383-390`); (4) ridge bounds $\rho_w$ (`:402-563`) and $\rho_n$ (`:650-946`). | Rename net radius (`:203-205`) to $r$ and Lem PR vector (`:383-390`) to $\mathsf r_{\rm PR}$ (or $\tilde{\mathsf s}$); reserve $\rho', \rho_w, \rho_n$ for ridge terms. |

**Resulting "Symbols" paragraph (2 lines instead of 11 lines at `:38-48`; saving 9 lines):**
Add one sentence at the top of `A4_cor2g_part2.tex` ("Part II uses its own local notation; symbols from Part I do not carry over"), drop the premature announcements of local symbols ($\mathsf b, \mathsf W, \Theta, (\mathsf A, \mathsf D)$, unused $e_1$), and replace `:38-48` with:
> \textbf{Standing notation (Part I).} $N:=n-1$, $s:=s_{\Cc}$, $s_0:=\abs{S_0}\le s$, $K_{\rm cap}:=\min\{p,\lfloor n/2\rfloor\}$, $K$ and $L$ are the constants of (R1) and A4, $b:=b_0s_y^2$, and $\mathsf L_S:=\mu_c^\top(I-M_S)\mu_c$.

---

## 6. Shortest In-Route Length Estimate and Top Three Savings

### 6.1 Section-by-section budget (current section boundaries)

| Section | Current lines (`A4_cor2g_part1.tex`) | Target lines | Net saving | Main drivers |
| :--- | :---: | :---: | :---: | :--- |
| Header & Intro (`:1-26`) | 26 | ~17 | −9 | Cut "Where two assumptions enter" (−5), drop `\Aimp` (−1), trim roadmap (−3). |
| §0 Conventions & (D1)–(D11) (`:27-172`) | 146 | ~113 | −33 | Shrink "Results"/"Symbols" (−15), trim §0.1–§0.3 (−12), merge (D10)→(D5) & cut (D7) 3rd item (−6), net of +8 lines closing `\todo`s `:117,124,130,155`. |
| §1 Four tools (`:173-391`) | 219 | ~197 | −22 | Cut Rem `A4:remSC` (−7), swap Lem SC (b)/(c) (−1), tighten LM algebra & §1.2 commentary (−9), cut Lem PR comment & minor (−5). |
| §2 Part I(i) (`:392-632`) | 241 | ~205 | −36 | Unified `A4:lemSup` in §2.4 (−7), drop $\varepsilon_3,\lambda_2$ & simplify $n_{\rm I}$ (−9), streamline Lem 2.1–2.2 (−6), cut commentary/example/`\Aimp` (−14). |
| §3 Part I(ii) (`:633-961`) | 329 | ~204 | −125 | Replace Lem 3.2 & 3.3(a) via `A4:lemSup` + cut Cor 3.4 & prose (−39), cut (S1) overlap & (S2)–(S4) (−34), cut (U3) Variant, (U1) & commentary (−28), drop 8 sequences in §3.1 (−16), trim intro/§3.5 (−8). |
| **Total Part I** | **961** | **~736** | **~225 (23.4%)** | **Realistic range: 710–745 lines** (−215 to −250 lines; −5 more if using the in-file $\mathcal E_2(q)$ proof of (F$_\lambda$)). |

*(Boundary note: if the shared good event $\mathcal E_t$, Lemma 2.1, Lemma 2.2(a), and `A4:lemSup` (~95 lines) are relocated to §1.5 per §4 item 5, the totals stay identical with §1 $\approx 292$ lines and §2 $\approx 110$ lines.)*

### 6.2 Three largest disjoint savings

1. **Cutting dead weight, OFF-PATH commentary, Remark `A4:remSC`, unused Lemma `A4:cor3.4`, and the (U3) Variant cross-check:** **~60 lines** (itemized in §3.2; also closes `\Aimp` `:890` and several intro `\Aimp`s).
2. **Merging §2.4 Steps 1–3 and §3.3 Lemmas 3.2–3.3(a) into one `A4:lemSup` + eliminating 8 redundant intermediate sequences ($C_A, \tau_j, \tilde\delta_n, \varepsilon_3, \lambda_2, \Delta_n^{\rm s}, \omega_n^{\rm s}, \varepsilon^\flat_n$):** **~54 lines** (disjoint from (S4) in #3).
3. **Unifying Lemma `A4:lem2.2` and Lemma `A4:lem3.1` (lifting (E2$'$)–(E3$'$) to $1\le t\le(\log n)^2$ and deleting (S1) overlap, (S2), (S3), (S4)):** **~34 lines** (+5–7 lines if adopting the in-file $\mathcal E_2(q)$ proof of (F$_\lambda$)).

---

## 12-Line Summary

1. **§2.4 vs §3.3 merge (~54 lines saved):** Both run the same (DG)+(D10)+Lemma PR+Lemma SC(c)+(D3) computation; peeling the $o(1)$ excess $\varepsilon'_n(t)\|\mathsf W_J\|^2/2$ via $\|\mathsf W_J\|\le C_R\log n$ in both sections yields one parameterized lemma `A4:lemSup` serving both §2.4 and §3.3 with every frozen constant ($c_H, M_0, C_\star, C_5, M_{0\star}, C_{\rm sel}, c_0^\varkappa, C_*, j_*, r_{n,\varkappa}, C_{\mathfrak q}$) untouched.
2. **Sequences eliminated:** The merge eliminates 8 redundant sequences ($C_A, \tau_j, \tilde\delta_n \equiv \varepsilon_2(\log n), \varepsilon_3, \lambda_2, \Delta_n^{\rm s}, \omega_n^{\rm s}, \varepsilon^\flat_n$) and simplifies $n_{\rm I}$(d)–(e) and $n_{\rm II}$; it stays within the Owner Rule (same event, decomposition, constants, and union-bound order).
3. **Lemma 2.2 vs Lemma 3.1 (~34 lines saved):** Moving $\varepsilon_2((\log n)^2)\le\frac12$ and the (E2$'$) upper condition into $n_{\rm I}$(b) makes (E0)–(E3$'$) and (E5$'$) hold for all $1\le t\le(\log n)^2$, rendering (S2), (S3), (S4), and the (E0) part of (S1) 100% redundant; Lemma 3.1 shrinks to $\P(\mathcal G_n^c)\le 12/n$ plus only (F$_\lambda$), (S5), (S6), and (3.1).
4. **Dead weight verified across full manuscript (~60 lines saved):** Lemma `A4:cor3.4` (`:824-827`, 4 lines), the (U3) Variant cross-check (`:882-892`, 11 lines + `\Aimp`), Remark `A4:remSC`(3)–(5) (`:353-360`, 7 lines net after inlining AM-GM/$\varkappa<\frac32$), the 3rd sub-claim of (D7) (`:135`), (U1) (`:832-833`), the $\varkappa=1$ example (`:414-415`), and ~30 lines of OFF-PATH commentary have zero downstream uses and can be cut.
5. **Verified ON-PATH (do not cut):** Lemma B(c) is used twice (`:248,472`); Lemma B(b) is used in Part II (`:299`); both sides of (D5) are used in Part II (`:710`) and (D5)'s upper bound subsumes (D10) (`:157-163`, saving 5 lines).
6. **Free `\todo` closures:** `lem:B-aux-chi`(a) ($\P(\chi^2_d>2d+3x)\le e^{-x}$) already closes `\todo` `:156` with $C_X$ unchanged (since $\log n\ge 8\Rightarrow 2\abs S+3t<(2C_d+4)t$), and $2p\int_0^1(1-u)^{p-1}du=2$ closes `\todo` `:124` in 1 line.
7. **Forward references fixed:** Move 1-line `(3.1)` (`:862`) into §3.2 (removes Lemma 3.2's forward ref `:780`); swap Lemma SC (b)/(c) and Lemma 3.3 (a)/(b); state (D5)–(D6) with generic floor $g$ (removes `:128` forward ref to $\varphi_0,\eta_n$); optionally place shared $\mathcal E_t$ + Lemma 2.2(a) + `A4:lemSup` in §1.5.
8. **Notation cleanup (~9 lines saved in "Symbols"):** Move Part II letter-reuse disclaimers (`:43-47`) to Part II, drop unused $e_1$ and premature local symbol declarations, rename vector $c$ (`:729`) $\to a$, $\lambda_S$ (`:567`) $\to u_S$, $\Delta_n$ $\to h_n$, §2's $j_1$ $\to j_t$, and net/PR $\rho$'s $\to r, \mathsf r_{\rm PR}$; "Symbols" shrinks from 11 lines to 2.
9. **In-route length target (current boundaries):** 961 $\to$ **~736 lines** (range 710–745, saving **~225 lines / 23.4%**, net of +8 lines to close open `\todo`s): Header 26$\to$17, §0 146$\to$113, §1 219$\to$197, §2 241$\to$205, §3 329$\to$204.
10. **Top three disjoint savings:** (1) dead weight / OFF-PATH commentary / Cor 3.4 / Rem SC / (U3) Variant (~60 lines); (2) unified `A4:lemSup` + 8 eliminated sequences (~54 lines); (3) Lemma 2.2 / Lemma 3.1 unification (~34 lines).
11. **Optional extra saving (in-file, zero route change):** Replacing the 9-line $\mathcal E_3$ proof of (F$_\lambda$) (`:728-736`) by the 2-line $\mathcal E_2(q)$ proof already printed at `:737-738` saves an additional 5–7 lines.
12. **Risk assessment:** Low across all recommendations; every constant, rate, good event, and logical step of the signed proof is preserved, and the 10 open `\todo`/`\Aimp` markers in Part I are all cleanly closed.
