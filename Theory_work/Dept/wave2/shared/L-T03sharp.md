# L-T03♯@1.0 — fixed-design selection core (owner: Lead-S; **cite, do not re-prove**)

**Status, as consumed by Thm S: PROMISING until the council N7-R2 PASS and the Manager's approval are recorded in the final status line of `Dept/wave2/S/PROOF.md` §8, DEFINITIVE thereafter.** Check record: see the Check record section; selection proof council R1 PASS on `b1527ade`; the only change between `b1527ade` and `94331e65` (check-record provenance at `6ebf8b7b`) is in the scope of council N7-R2 part (B). (Citation file, no new mathematics.) The cited result is PROVED-CHECKED. Base: LOCK v1.0.1 (f47c99eb).
Interface: `Theory_work/Dept/wave1_plan/MASTER_PROOF_PLAN.md` §1 row L-T03♯ (frozen). Consumers: Thm S (via L-RAND), Cor M1.
Paths relative to `Theory_work/Wave3/`.

| source | sha (LF) | check record |
|---|---|---|
| [T03R] `W3-T03ACC/sources/W1-T03R/PROOF.md` §6, l.160–203 (T03♯); §1–2 (E1, E2, T02(i♯)) | 1497376391655759 | `INFRA/registry/claims.tsv:477-481` (W3-T03ACC:T03S.1–5) PROVED-CHECKED; council R1 (astra 9.5, opus 9.4, MANIFEST 9714aea4…); three blind Sol line checks LC-A/B/C VERIFIED (`W3-T03ACC/REPORT.md` §2; `RECONCILIATION.md` T1) |
| [W3P] `W3-POST/STATEMENT.md` Theorem 1, l.63–90 (hypotheses, items 1–3 and 5(a),(b)) | 48d0db53bdb1adaa | `claims.tsv:344` W3-POST:Thm-1 PROVED-CHECKED; council C3 (astra 8.8, opus 8.7) |

## Statement (unit noise; transcribed from [W3P], with notation normalised and $\sigma_*^2=1$)
**Fixed design.** $X\in\mathbb R^{n\times p}$ is the standardised retained design ($CX=X$, $\|x_j\|^2=n-1$), $\theta^*\in\mathbb R^p$,
$S_0=\operatorname{supp}\theta^*$, $s_0=|S_0|$, $\mu=X\theta^*$; the response is $y^r=\alpha^*\mathbf 1+X\theta^*+e$ with $e\sim N_n(0,I_n)$
(**G**); $\pi$ is the coded posterior (L-SCORE(1)). $r_n=\sqrt{\log n/n}$; $j_0=\lceil(2A+1)s_0\rceil+1$; $m^\sharp_n$ is the
data-free cutoff from $(n,p,s_0)$ ([W3P] l.36–39).

**Regime R1** ([W3P] l.63–64): "Triangular array, n → ∞; s₀ ≥ 1 fixed; 2 ≤ p = p_n ≤ n^A … for a fixed A ≥ 1 (p ≫ n
allowed); s₀ ≤ K eventually; σ*² > 0 fixed; G."

**Hypotheses** ([W3P] l.66–76, fixed constants $0<\varphi_0\le1$, $0<g_0<\infty$, $0\le M<\infty$):
"(E) energy: ‖μ‖² ≤ nM. (F_λ) … λ_min(X_{S₀∪J}ᵀX_{S₀∪J}/(n−1)) ≥ φ₀² for every J ⊆ [p]∖S₀ with |J| ≤ j₀ (J = ∅
included) … (F_w) … λ_min(X_{S₀∪J}ᵀX_{S₀∪J}) ≥ g₀ for every J ⊆ [p]∖S₀ with |J| ≤ m♯_n … (BM) … BM(c):
θ*²_min ≥ cσ*² log n/(nφ₀²) with a fixed c > c₀(s₀, A) := max{4C_*, 32[s₀(A + 1) + 2]}."

**Conclusions used** ([W3P] l.80–81, 87–90; = [T03R] §6 conclusions (i), (iv), l.168):
- **(iv) [no beta-min]** "for fixed c > c₀ and J_n(c) := {j ∈ S₀ : θ*²_j ≥ cσ*² log n/(nφ₀²)}, π(S ⊉ J_n(c)) = O_P(r_n)".
  We write $J^{\rm samp}_n(c)$ for this $J_n(c)$. Consequently $\max_{j\in J^{\rm samp}_n(c)}(1-\mathrm{PIP}_j)=O_P(r_n)$,
  vacuously for the empty set. Also without BM ([W3P] 5(a), l.87–88): $\pi(S\supsetneq S_0)=O_P(r_n)$.
- **(i)** "Under (BM): δ_n = 1 − π(S₀) = O_P(r_n)."
- Under BM($c$), also ([T03R] l.168): **(ii)** for every data set $\max_j|\mathrm{PIP}_j-\mathbf1\{j\in S_0\}|\le1-\pi(S_0)$, and
  $P(\mathrm{MPM}=S_0)\to1$; **(iii)** for any global HPM $S^\dagger$, $P(S^\dagger\ne S_0)\le2E[1-\pi(S_0)]\to0$, and on
  $\{\pi(S_0)>\frac12\}$, $S_0$ is the strict global score maximiser (convergence only; no expectation rate).

Here, as in R1, the statements hold along every sequence $(X_n,\theta^*_n)_{n\ge N_0}$ of fixed designs that satisfies
(E), (F$_\lambda$), (F$_w$) (and BM($c$) for (i)) at every $n\ge N_0$, with common constants $(A,s_0,M,\varphi_0,g_0,c)$; the
probability is over $e$ only. The proof's thresholds depend on $(s_0,A,\varphi_0,\sigma_*^2,M,g_0)$ and $c$, including
$n\ge c/(c-c_0)$ ([T03R] l.170, (C10) l.201).

**Remarks for consumers.** (1) $\alpha^*$ is irrelevant (L-SCORE(1)(e)). (2) The identity $E[m_b/f_0]=1$ is used inside
T02(i♯) only with the data-free $b_-$ ([T03R] l.93), never with $b_0s_y^2$ (checklist T-31). (3) Comparison unions $S\cup S_0$
outside $\Omega$ enter only through their scores ([T03R] (C6)(a), (C8)), never as posterior masses (T-33).
*Lean: tier 3 (deterministic assembly; P1 and P2 for χ² facts, P4 for the Gamma/IG bounds in the cited selection core).*

## Check record
Astra (Lead-S adviser, 2026-11-28) checked the quotes, line references, shas and registry rows. The original Sol check
covered the two rate inputs (`Dept/wave2/S/LINECHECK_SOL.md`, "L-RAND — source scope"). The additions are checked in
`Dept/wave2/S/LINECHECK_SOL_DELTA.md`. No new mathematics to check.
