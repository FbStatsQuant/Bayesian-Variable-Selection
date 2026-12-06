## 0. Setting and notation (unchanged from the draft Â§3.1, restated so the statements below are self-contained)

- The observations $(x_i,y_i)$, $i\le n$, are i.i.d. copies of $(x,y)$, with $x\in\mathbb R^p$ in original units.
  $p$ is the raw dimension. It and the law of $(x,y)$ may depend on $n$. A constant is **fixed** if it does not depend
  on $n$.
- Truth (when A1 holds): $y=\alpha^*+x^\top\beta^*+\varepsilon$, $\varepsilon\sim N(0,\sigma_*^2)$, $S_0=\operatorname{supp}\beta^*$,
  $s_0=|S_0|$. $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$.
- **Standardised effect** of predictor $j$: $b_j:=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*$; $b_{\min}:=\min_{j\in S_0}b_j$ ($\min\emptyset:=+\infty$; v1.0.2, F16).
- $\Pi(\cdot\mid D_n)$: the exact posterior of $(S,\beta,\sigma^2)$ of the method as coded, mapped to original units. Its
  model marginal is $\Pi(S\mid D_n)$, with $\mathrm{PIP}_j=\Pi(j\in S\mid D_n)$, $\mathrm{HPM}=\arg\max_S\Pi(S\mid D_n)$
  (any tie rule) and $\mathrm{MPM}=\{j:\mathrm{PIP}_j>1/2\}$.
- A draw defines $f(x,y)=P_x(dx)\,\phi(y;\bar y+(x-\bar x)^\top\beta,\sigma^2)$.
  $d_H(f,g)=(1-\iint\sqrt{fg})^{1/2}$, which is Song & Liang's (SL's) distance divided by $\sqrt2$.
- $r_n:=\sqrt{\log n/n}$; $\epsilon_n:=\sqrt{M\log n/n}$ for a level $M\ge1$.
- **Sparse set:** a set of at most $c\log n$ predictors. A4 and A5 are required in this form: **for every fixed $c>0$
  there is $n_c$ such that, for $n\ge n_c$, they hold for all sets of at most $c\log n$ predictors**, with constants
  $L$, $c_\psi$ that do not depend on $c$. This replaces the draft's ambiguous "for all sufficiently large $n$"
  (l.74â€“75); $n_c$ is a property of the sequence of laws (Fable memo 1.3). The supplement states each theorem per
  $n$, with the explicit window $q_n(M)=\min\{p,\lceil C_qM\log n\rceil\}$. Each theorem uses only one window
  $c$; see `MASTER_PROOF_PLAN.md` Â§1, shared lemma L-DES.
- Exceptional data sets. The proofs work on data sets with at least two non-constant columns ($p_{\rm ret}\ge2$) and
  non-constant $y$. (The engine does run with a single retained column; that case is outside the proof domain.) Every
  probability statement counts the other data sets as failures (the draft's convention, Â§3.1).
- **Threshold convention.** Every "for $n\ge n_0$" below is a threshold that may depend on the fixed constants **and**
  on the sequence thresholds $n_c$ of A4â€“A5 at the one window $c$ the theorem uses (and on the index $n_\beta$ from which A7â€²(b) holds, if it holds only eventually; $n_\beta$ enters Thm S(b), Cor S1
  and Cor M1(ii)(b) only, and is displayed in Thm S note 5). No threshold depends on the constants alone, since a law sequence may violate
  A4â€“A5 for all $n<N$ with $N$ arbitrary (Plan Council R1: OPUS-1, NEON-1, SOL-4).

## 1. Final assumptions
