# L-FLOOR@1.0 — two-floor bridge B3′ (owner: Lead-S)

**LOCK v1.1 note (Lead-K, 2026-12-01).** A6 is now the bounded signal-to-noise ratio,
$\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma_*^2$. This file assumes A7′(a), under which the new A6 implies the old one,
$b_j\le\bar b$ for every $j$, with $\bar b:=\sqrt{\bar\kappa}/\varphi$ (`Dept/a6_snr/BRIDGE.md` Lemma BS; quoted in Step 2). **In
this file $\bar b$ denotes $\sqrt{\bar\kappa}/\varphi$**, so $M_E=2s^2\bar b^2=2s^2\bar\kappa/\varphi^2$. The edits are: this note, the
definition of $\bar b$ under Constants, the first sentence of Step 2 (ii), the constant list after (vii), and the crosswalk
sentence. No event, bound or step changes. Check record for these edits: council PASS at R2, 2026-12-01 (R1 Opus 8.6, Sol 8.4, Neon 8.3; R2 Opus 9.1, Sol 9.6, Neon 9.4; reviews in `Theory_work/Dept/a6_snr/COUNCIL_R1/`, `COUNCIL_R2/`).

**Status, as consumed by Thm S: PROMISING until the council N7-R2 PASS and the Manager's approval are recorded in the final status line of `Dept/wave2/S/PROOF.md` §8, DEFINITIVE thereafter.** Check record: (S-3′ Sol line check at `5da5aea7`: VERIFIED-WITH-AMENDMENTS, amendments applied. See Check record below. Text added after that check (deterministic interface, SOL-2 wording of (ii)) is checked in the OPUS-1 Sol delta check (`Dept/wave2/S/LINECHECK_SOL_DELTA.md`, head `437296c2`: VERIFIED-WITH-AMENDMENTS, 0 ERROR, amendments applied). Selection proof council R1 PASS on `b1527ade`, Manager 2026-11-28; the later changes (`b1527ade`→`6ebf8b7b`) are the scope of council N7-R2 part (B).)
Base: LOCK v1.0.1 (`dept/theory` f47c99eb). Interface: `Theory_work/Dept/wave1_plan/MASTER_PROOF_PLAN.md` §1 row L-FLOOR
(frozen). This file is the fresh statement **B3′** that replaces `Theory_work/Wave3/W3-DIST/work/E_bridges/B3.md`
(sha 2caeb0ea293b1e43, VERSION DRIFT, `RECONCILIATION.md` D16) for the selection proof. It is written forward and does
not cite B3; it re-uses B3's arithmetic (Steps 0, 3, 4) with the changes S-2, S-3 and amendment A-1 of the plan
built in. Consumers: Lead-S (`wave2/S/PROOF.md`), Lead-M (Cor M1(ii), applied to the candidate problem).

Conventions. Paper assumptions A1–A7′ as in `LOCKED_STATEMENTS.md` (= [LS]) §1. Paths relative to `Theory_work/`.
Shas: first 16 hex of the LF-normalised sha-256. Labels of the W3-DIST bridges are the W3-DIST reader labels; the
crosswalk (T-25) is: B1's (SG₁) and B2-core's (SG_q) = paper **A4** restricted to sets of size 1 and of size $\le q$
(B1/B2-core's $K$ = paper $L$); B2's (A4_q) = paper **A5** on sets of size $\le q$; B1(c)'s "reader (A5)"
$|\beta^*_j|\operatorname{sd}(x_j)\le\bar b\sigma_*$ = the old paper A6, which under LOCK v1.1 follows from paper **A6** and A7′(a) with $\bar b=\sqrt{\bar\kappa}/\varphi$ (Step 2); paper A2 gives $|\operatorname{supp}\beta^*|\le s$, and paper A2 and A3 together give [DIST] (A2). In full, paper A4/A5
correspond to [DIST] (A3)/(A4), and [DIST] (A5) is the old A6 (see above). B3's "(A4)" denotes the DIST logarithmic-window floor and "(A6)(a)" its old
bounded-window floor; here the bounded-window step uses paper A7′(a).

## Setting and notation

Unit-noise problem (after the reduction of `Dept/wave2/S/PROOF.md` Step 0, which uses L-SCORE(1)(e)): $\alpha^*=0$, $\sigma_*=1$, $y=x^\top\beta^*+\varepsilon$,
$\varepsilon\sim N(0,1)$ independent of $x$; so $b_j=|\beta^*_j|\operatorname{sd}(x_j)$. Raw design $X^r$ ($n\times p$,
rows i.i.d. copies of $x$); $C=I-\mathbf 1\mathbf 1^\top/n$; $\hat s_j^2=\|Cx^r_j\|^2/(n-1)$; on $\{p_{\rm ret}=p\}$:
$D_x=\operatorname{diag}(\hat s_j)$, $X=CX^rD_x^{-1}$ (centred, $\|x_j\|^2=n-1$), $\theta^*=D_x\beta^*$, $\mu=CX^r\beta^*=X\theta^*$,
$G_T=X_T^\top X_T$, $S_0=\operatorname{supp}\beta^*$, $s_0=|S_0|$, $K=\min(p,\lfloor n/2\rfloor)$.

Constants: $C_q=2(s(A+2)+4)/\log 2$; $q_n:=\min\{p,\lceil C_q\log n\rceil\}$ (window $q_n(1)$ of [LS] §0);
$\bar b:=\sqrt{\bar\kappa}/\varphi$ (LOCK v1.1; $\bar\kappa$ of A6, $\varphi$ of A7′(a)); $M_E:=2s^2\bar b^2=2s^2\bar\kappa/\varphi^2$; $\varphi_0:=\varphi/2$; $g_0:=c_\psi/8$; $j_0:=\lceil(2A+1)s_0\rceil+1$;
$c_0(s,A)$, $C_{\rm sel}(s,A)=4\sqrt{c_0(s,A)}$ as in [LS] Thm S; $c:=C_\beta^2/16$;
$m^\sharp_n$ = the data-free size cutoff of `Wave3/W3-POST/STATEMENT.md:36-37` computed from $(n,p,s_0)$;
$J_n:=\{j\in S_0:\varphi b_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}\}$ (population, deterministic);
$J^{\rm samp}_n(c):=\{j\in S_0:\theta^{*2}_j\ge c\log n/(n\varphi_0^2)\}$ (design-measurable).
$c_1=1/576$, $c_2=10^{-5}$ (B1, B2-core); $n_B(s,A,L)$ = the least integer $\ge3$ such that
$(C_q\sqrt n+1)(1+A\log n)\le c_2n/L^4$ for all $n\ge n_B$ (`Wave3/W3-DIST/work/E_bridges/B2.md` (e) with $M=1$).

Events (raw design only): $\mathcal E_1:=\{\tfrac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2\ \forall j\le p\}$ (B1);
$\mathcal E_2(q):=\{n^{-1}\sum_i(a+u^\top\zeta_i)^2\ge\tfrac12(a^2+\operatorname{Var}(u^\top\zeta))\ \forall a\in\mathbb R,\ \forall u
\text{ with at most } q \text{ nonzero entries}\}$ (B2-core, with $z=\zeta$); $\mathcal A_n:=\mathcal E_1\cap\mathcal E_2(q_n)$.
($\mathcal A_n$ is the L-DES event at level $M=1$.)

## Statement (B3′)

Assume A1 (unit noise), A2 with $1\le s_0\le s$, A3, A6, A7′(a). Fix $n$ with
$$n\ge\max\{3,\ 2s,\ n_B(s,A,L)\},\qquad\text{A4 and A5 hold at this } n \text{ on every set of at most } q_n \text{ predictors}\tag{H$_n$}$$
(by [LS] §0 and Step 0 below, (H$_n$) holds for every $n\ge\max\{3,2s,n_B,n_{C_q+1}\}$). Then:

- **(o) Probability.** $P(\mathcal A_n^c)\le4p\,e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$.

**Deterministic interface.** Items (i)–(vii) below hold on $\mathcal A_n$ already for $n\ge\max\{3,2s\}$ under the unit-noise
setting, A2 with $1\le s_0\le s$, A3, A6, A7′(a), positive finite population variances, and A5 through $q_n$ at this row. The current-row A4
window and $n_B$ enter the probability bound (o) only. In general response units, (v) reads
$(\hat s_j\beta_j^*)^2\ge\sigma_*^2b_j^2/2$ for every $j$.

On $\mathcal A_n$:
- **(i)** $p_{\rm ret}=p\ge2$; $\operatorname{supp}\theta^*=S_0$, $|\operatorname{supp}\theta^*|=s_0$, and $s_0\le K$.
- **(ii) (E; $M_E$):** $\|\mu\|^2\le nM_E$.
- **(iii) (F$_\lambda$; $\varphi_0$):** $\lambda_{\min}(G_{S_0\cup J}/(n-1))\ge\varphi_0^2$ for every $J\subseteq[p]\setminus S_0$ with
  $|J|\le j_0$ ($J=\emptyset$ included); and $0<\varphi_0\le\tfrac12$.
- **(iv) (F$_w$; $g_0$):** $\lambda_{\min}(G_{S_0\cup J})\ge g_0$ for every $J\subseteq[p]\setminus S_0$ with $|J|\le m^\sharp_n$; the
  sets used satisfy $|S_0\cup J|\le\min\{p,s_0+m^\sharp_n\}\le q_n$ (**clipped at $p$**, T-1).
- **(v)** $\theta^{*2}_j\ge b_j^2/2$ for every $j\le p$.
- **(vi) Fixed beta-min constant (KEY S-2).** If $C_\beta>C_{\rm sel}(s,A)$ then $c=C_\beta^2/16>c_0(s,A)\ge c_0(s_0,A)$ and
  $J_n\subseteq J^{\rm samp}_n(c)$. If moreover A7′(b) holds at this $n$ with this $C_\beta$, then $J_n=S_0$ and
  **BM($c$)** holds: $\min_{j\in S_0}\theta^{*2}_j\ge c\log n/(n\varphi_0^2)$.
- **(vii) Measurability.** $\mathcal A_n$ is $\sigma(X^r)$-measurable; on $\{p_{\rm ret}=p\}$, $(X,\theta^*)$ is a Borel function of
  $X^r$, and so is $J^{\rm samp}_n(c)$; $J_n$ is deterministic.

The constants $(M_E,\varphi_0,g_0,c)$ depend only on $(s,\bar\kappa,\varphi,c_\psi,C_\beta)$; they are common to all $n$, all
$p\in[2,n^A]$ and all $s_0\in\{1,\dots,s\}$.

## Results used (checked excerpts; notation normalised, omissions marked)

| ID | file @ sha | registry / check | statement used |
|---|---|---|---|
| W3-DIST:B1@1.0.3 | `Wave3/W3-DIST/work/E_bridges/B1.md` @ 9c06b7ffabb109ce | `INFRA/registry/claims.tsv:500` PROVED-CHECKED; Sol `L4_sol_E.md` VERIFIED; council R2 | "(a) K ≥ 1, and for n ≥ 3: P(𝓔₁ᶜ) ≤ 4p·exp(−c₁n/K⁴) with c₁ = 1/576. (b) On 𝓔₁ no column is constant in the sample: p_ret = p, and θ*_j = ŝ_jβ*_j ≠ 0 iff β*_j ≠ 0, so S₀ = supp β* … (c) Suppose in addition \|supp β*\| ≤ s and \|β*_j\|·sd(x_j) ≤ b̄σ* for every j … On 𝓔₁: ‖μ‖² ≤ 2s²b̄²σ*²(n − 1) ≤ n·(2s²b̄²)σ*²" (`B1.md:10-17`), under (SG₁) "E exp(λz_j) ≤ exp(K²λ²/2)" |
| W3-DIST:B2core@1.0.3 | `…/B2core.md` @ 77eaa30c4d7ba5ef | `claims.tsv:501` PROVED-CHECKED; Sol `L4_sol_E.md` VERIFIED | "If q′·log(ep/q′) ≤ c₂n/K⁴ with c₂ = 10⁻⁵, then P(𝓔₂(q)) ≥ 1 − exp(−c₂n/K⁴). On 𝓔₂(q), for every u with at most q nonzero entries, uᵀΣ̂^z u ≥ ½uᵀΓu" (`B2core.md:12-16`), under (SG_q) "E exp(λuᵀz) ≤ exp(K²λ²Var(uᵀz)/2)"; Remark (3): 𝓔₂(q) is measurable |
| W3-DIST:B2@1.0.3 | `…/B2.md` @ 5c1328b5bad99922 | `claims.tsv:502` PROVED-CHECKED; Sol `L4_sol_E.md` VERIFIED-WITH-AMENDMENTS (statement wording) | (a) "λ_min(G_T) ≥ c_ψ/4 ≥ g₀ for every T with 1 ≤ \|T\| ≤ q" under (A4_q) "λ_min(Corr(x_T)) ≥ c_ψ/n for every T ⊆ [p] with 1 ≤ \|T\| ≤ q", on 𝓔₁ ∩ 𝓔₂(q); the consequence $G_T=n\Lambda_T\hat\Sigma^z_T\Lambda_T$ of its proof, Λ_T = diag(sd(x_j)/ŝ_j) (`B2.md:19-24`, `:45-48`); (e) the probability bound and $n_B$ (`B2.md:32-35`) |
| W3-POST:Thm-1@1.0.2 (§0) | `Wave3/W3-POST/STATEMENT.md` @ 48d0db53bdb1adaa | `claims.tsv:344` (Thm 1, council C3). Fresh Sol line check of [T03R] E2(ii): VERIFIED, Lead-D, `Dept/wave2/D/council/LINECHECK_sol.md` §9, branch `dept/theory-w2-D` at `d5d91ff8`, 2026-11-28. | "for s₀ ≤ K, s₀ ≥ 1 and ω ≥ 0: m♯_n(ω) ≤ min{K, s₀ + ⌈(log C(p, s₀) + ((s₀+1)/2) log n + ω)/log 2⌉}" and "m♯_n := m♯_n(½ log n)" (`:36-39`, source [T03R] E2(ii), `claims.tsv:477-481` PROVED-CHECKED) |

## Proof

**Step 0 (window and onset).** For $n\ge3$, $\log n\ge1$, so $\lceil C_q\log n\rceil\le C_q\log n+1\le(C_q+1)\log n$: every
set of at most $q_n$ predictors is a sparse set with $c=C_q+1$. By A4–A5 ([LS] §§0–1, for every fixed $c>0$ there is
$n_c$), the window clause of (H$_n$) holds for $n\ge\max\{3,n_{C_q+1}\}$. Thus (H$_n$) holds for $n\ge\max\{3,2s,n_B,n_{C_q+1}\}$. In B1/B2-core terms: A4 with $w=e_j$ (a set of one predictor; $1\le(C_q+1)\log n$)
and $\operatorname{Var}(\zeta_j)=1$ is (SG₁) with $K=L$; A4 on sets of size $\le q_n$ is (SG$_{q_n}$) with $K=L$ (here
$\operatorname{Var}(u^\top\zeta)=u^\top\Gamma u$, $\Gamma=\operatorname{Corr}(x)$); A5 on sets of size $\le q_n$ is
$\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi/n$, i.e. (A4$_{q_n}$) of B2. A4's first clause gives
$\operatorname{Var}(x_j)\in(0,\infty)$. *[Lean: tier 1, arithmetic of the ceiling.]*

**Step 1 ((o)).** $q_n\le p$, so $q'=\min(q_n,p)=q_n$. By $n\ge n_B$ and B2(e) with $M=1$ (allowed, since $\sqrt n\ge\log n$ for every $n\ge1$, so $1\le\sqrt n/\log n$),
$q_n\log(ep/q_n)\le c_2n/L^4$. B1(a) and B2-core give
$P(\mathcal A_n^c)\le P(\mathcal E_1^c)+P(\mathcal E_2(q_n)^c)\le4pe^{-c_1n/L^4}+e^{-c_2n/L^4}$, and since $c_2\le c_1$ and
$p\le n^A$ (A3), this is $\le(4p+1)e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$. *[Lean: tier 3, axiom P3 (Bernstein + net), via B1, B2-core.]*

**Step 2 ((i), (ii), (v)).** On $\mathcal E_1$, B1(b): $p_{\rm ret}=p$ ($\ge2$ by A3) and $\operatorname{supp}\theta^*=\operatorname{supp}\beta^*=S_0$,
since $\hat s_j>0$. $s_0\le p$ because $S_0\subseteq[p]$, and $s_0\le s\le\lfloor n/2\rfloor$ because $n\ge2s$; so $s_0\le K$.
(ii): *the old A6 holds with $\bar b=\sqrt{\bar\kappa}/\varphi$ (LOCK v1.1).* With $w=(\beta^*_j\operatorname{sd}(x_j))_{j\in S_0}$ and A7′(a)
at $J=\emptyset$ ($S_0\ne\emptyset$), $\operatorname{Var}(x^\top\beta^*)=w^\top\operatorname{Corr}(x_{S_0})w\ge\varphi^2\|w\|^2=\varphi^2\sum_{j\in S_0}b_j^2$
(unit noise). By A6, $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa$. So $b_j^2\le\bar\kappa/\varphi^2=\bar b^2$ for every $j$
(`Dept/a6_snr/BRIDGE.md` Lemma BS). Then, by the deterministic calculation in the proof of B1(c) (`B1.md:67-70`), on $\mathcal E_1$: $\mu=\sum_{j\in S_0}\theta^*_jx_j$ with
$\|x_j\|=\sqrt{n-1}$ and $|\theta^*_j|=\hat s_j|\beta^*_j|\le\sqrt2\,\operatorname{sd}(x_j)|\beta^*_j|=\sqrt2\,b_j$, so by the triangle inequality
$\|\mu\|\le\sqrt{2(n-1)}\sum_{j\in S_0}b_j\le\sqrt{2(n-1)}\,s\bar b$ by A2 ($|S_0|\le s$) and $b_j\le\bar b$; hence
$\|\mu\|^2\le2s^2\bar b^2(n-1)\le nM_E$. Only the event $\mathcal E_1$ is used; no sub-Gaussian hypothesis enters (A4 enters (o)
only). (v): on
$\mathcal E_1$, $\theta^{*2}_j=\hat s_j^2\beta^{*2}_j\ge\tfrac12\operatorname{Var}(x_j)\beta^{*2}_j=\tfrac12b_j^2$ (T-11: $b_j$ uses the
**population** sd, $\theta^*_j$ the sample sd). *[Lean: tier 1 given the event.]*

**Step 3 ((iii); KEY S-3).** Let $J\subseteq[p]\setminus S_0$, $|J|\le j_0$, $T=S_0\cup J$ ($T\ne\emptyset$ as $s_0\ge1$).
*Size.* $|T|\le p$, and $|T|\le s_0+j_0\le s_0+(2A+1)s_0+2=(2A+2)s_0+2\le(2A+2)s+2$ (using $\lceil y\rceil\le y+1$). For
$n\ge3$: $C_q\log n\ge C_q\log3=2(sA+2s+4)\frac{\log3}{\log2}\ge3.16(sA+2s+4)\ge2sA+2s+2$ (coefficientwise:
$3.16\ge2$, $6.32\ge2$, $12.6\ge2$). Hence $|T|\le\min\{p,\lceil C_q\log n\rceil\}=q_n$. (This is the tightened window
$\min\{p,s_0+j_0\}$ of S-3; B3 used $(2A+3)s+2$.)
*Floor.* By the identity of B2, $G_T=n\Lambda_T\hat\Sigma^z_T\Lambda_T$ with $\Lambda_T=\operatorname{diag}(\operatorname{sd}(x_j)/\hat s_j)_{j\in T}$.
For $u\in\mathbb R^T$ put $\tilde u=\Lambda_Tu$ (padded by zeros, at most $|T|\le q_n$ nonzero entries). On $\mathcal E_2(q_n)$
(B2-core) and by A7′(a) (anchored: $T=S_0\cup J$, $|J|\le j_0$), with $\operatorname{Corr}(x_T)=\Gamma_T$:
$$u^\top G_Tu=n\,\tilde u^\top\hat\Sigma^z_T\tilde u\ \ge\ \tfrac n2\,\tilde u^\top\Gamma_T\tilde u\ \ge\ \tfrac n2\,\varphi^2\|\tilde u\|^2\ \ge\ \tfrac n4\,\varphi^2\|u\|^2,$$
the last step because $\|\tilde u\|^2=\sum_{j\in T}(\operatorname{Var}(x_j)/\hat s_j^2)u_j^2\ge\frac12\|u\|^2$ on $\mathcal E_1$. So
$\lambda_{\min}(G_T/(n-1))\ge\frac{n}{4(n-1)}\varphi^2\ge\varphi^2/4=\varphi_0^2$. Finally $\varphi\in(0,1]$ (A7′(a)), so
$0<\varphi_0\le\frac12$. *[Lean: tier 1 (Rayleigh quotient), given the event and A7′(a).]*
*The two floors are not merged (T-13):* A7′(a) is used only here, on the bounded window $\min\{p,s_0+j_0\}$; A5 is used
only in Step 4.

**Step 4 ((iv); A-1 built in).** Let $J\subseteq[p]\setminus S_0$, $|J|\le m^\sharp_n$, $T=S_0\cup J$. $m^\sharp_n$ is formed from
$(n,p,s_0)$ with $s_0\le K$ (Step 2), so the bound of W3P §0 applies with $\omega=\frac12\log n\ge0$, $s_0\ge1$. With
$\lceil y\rceil\le y+1$, $\log\binom p{s_0}\le s_0\log p\le s_0A\log n$ (A3) and $s_0\le s$:
$$s_0+m^\sharp_n\le2s_0+1+\frac{s_0A+\frac{s_0+2}2}{\log2}\log n\le2s+1+\frac{sA+\frac s2+1}{\log2}\log n .$$
Since $C_q\log n=\frac{2sA+4s+8}{\log2}\log n$ and $\frac{\log n}{\log2}\ge1$,
$C_q\log n-(2s+1+\frac{sA+s/2+1}{\log2}\log n)=\frac{sA+\frac72s+7}{\log2}\log n-(2s+1)\ge sA+\frac32s+6>0$.
So $s_0+m^\sharp_n\le\lceil C_q\log n\rceil$, and $|T|\le\min\{p,s_0+m^\sharp_n\}\le\min\{p,\lceil C_q\log n\rceil\}=q_n$. (The
unclipped inequality $s_0+m^\sharp_n\le q_n$ can fail when $q_n=p$; e.g. $p=2$, $s_0=1$, $n=100$: $m^\sharp_n=2$, $q_n=2$ — B3
Amendment A-1. Only the clipped form is used.) $T\neq\emptyset$ and $1\le|T|\le q_n$, so B2(a) on $\mathcal E_1\cap\mathcal E_2(q_n)$
gives $\lambda_{\min}(G_T)\ge c_\psi/4\ge g_0$ by its deterministic Rayleigh-quotient calculation (`B2.md:45-52`), using only the
event and the current-row A5 floor. *[Lean: tier 1 arithmetic + B2(a) (tier 3 via P3).]*

**Step 5 ((vi); KEY S-2).** Let $j\in J_n$, so $\varphi^2b_j^2\ge C_\beta^2\log(p\sqrt n)/n$. By (v) and $\varphi_0^2=\varphi^2/4$,
$$\theta^{*2}_j\,\frac{n\varphi_0^2}{\log n}\ \ge\ \frac{b_j^2}{2}\cdot\frac{\varphi^2}{4}\cdot\frac n{\log n}\ \ge\ \frac{C_\beta^2}{8}\cdot\frac{\log(p\sqrt n)}{\log n}\ \ge\ \frac{C_\beta^2}{16}=c,$$
because $\log(p\sqrt n)=\log p+\frac12\log n\ge\frac12\log n$ ($p\ge2$). So $j\in J^{\rm samp}_n(c)$ ($J_n\subseteq S_0$ by
definition). $C_\beta>C_{\rm sel}=4\sqrt{c_0(s,A)}$ is equivalent to $c=C_\beta^2/16>c_0(s,A)$ (T-6: strict), and
$c_0(s,A)=\max_{1\le s_0'\le s}c_0(s_0',A)\ge c_0(s_0,A)$ by the definition in [LS] Thm S. The constant $c$ does not depend
on $n$, $p$ or $s_0$. If A7′(b) holds at $n$ with this $C_\beta$, every $j\in S_0$ has $\varphi b_j\ge\varphi b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$,
so $J_n=S_0\subseteq J^{\rm samp}_n(c)\subseteq S_0$, which is BM($c$) with $\sigma_*=1$. *[Lean: tier 1.]*

**Step 6 ((vii); KEY S-5 part).** $\mathcal E_1$ is defined by finitely many continuous functions of $X^r$; $\mathcal E_2(q_n)$ is
measurable (B2-core Remark 3). On $\{p_{\rm ret}=p\}$, $X=CX^rD_x^{-1}$ and $\theta^*=D_x\beta^*$ are continuous in $X^r$
($\hat s_j>0$ there) and $\beta^*$ is deterministic; for each $j\in S_0$ the condition $\theta^{*2}_j\ge c\log n/(n\varphi_0^2)$ is Borel, so $J^{\rm samp}_n(c)$ is Borel as a map into
$2^{[p]}$ with its discrete σ-algebra. $J_n$
depends on $(\beta^*,\operatorname{sd}(x_j),\varphi,C_\beta,n,p)$ only. No response quantity enters (T-5). ∎

## What changed relative to B3 (for the line check S-3′)
1. Support size $s_0\in\{1,\dots,s\}$ (actual), not "exactly $s$ nonzero"; $m^\sharp_n$ from $(n,p,s_0)$ (A-2's $s_0$ rule).
2. (F$_\lambda$) from the **anchored** A7′(a) on $\min\{p,s_0+j_0\}$, not from an all-subsets floor on $(2A+3)s+2$.
3. (F$_w$) with the clip at $p$ (A-1), and a direct size bound for general $s_0\le s$ (B3 Step 0(2) did $s_0=s$ only).
4. BM-∞ (Step 5 of B3) replaced by the fixed constant $c=C_\beta^2/16$ and the population/sample strong-set inclusion.
5. No item-6 event $\mathcal A'_n$ and no replacement design: the consumer (`Dept/wave2/S/PROOF.md` Step 3) conditions on $X^r$
   and charges $\mathcal A_n^c$; nothing is claimed off $\mathcal A_n$ (A-2 is not needed on this route).

## Check record
- **S-3′ Sol line check** (gpt-6.2-sol high, commit 5da5aea7, 2026-11-28; `Dept/wave2/S/LINECHECK_SOL.md`): Steps 1, 2, 3, 5
VERIFIED; Steps 0, 4, 6 VERIFIED-WITH-AMENDMENTS (Step 0 onset sentence, SUBSTANTIVE; Step 4 "can fail", Step 6
membership indicators, NITPICK). All amendments applied in this version.
- Interface/quote audit: Astra (Lead-S adviser), 2026-11-28; fixes applied (deterministic interface paragraph, versioned
IDs, crosswalk, line ranges).
