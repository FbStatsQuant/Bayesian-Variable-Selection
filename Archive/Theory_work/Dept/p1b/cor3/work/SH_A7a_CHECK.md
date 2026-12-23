# SH — check of A7′(a) with φ = 1

Scope: `prop:B-Cbeta` (`appendix/B_assumptions.tex` l.334–345) says SH's design satisfies the hypotheses of
`thm:select`(b) with φ = 1. Those hypotheses include A7′(a). Proposition SH (`appendix/A5_cor3.tex`, `\label{A5:SH}`,
Remark 4) never checks A7′(a). This note checks it.

## 1. The condition and what it asks of this design

`sections/03_assumptions.tex` l.107–113:

> Put $j_0:=\lceil(2A+1)\sz\rceil+1$.
> (a) *Small-set floor, anchored at the true model.* For a fixed $\varphi\in(0,1]$,
> $\lmin\{\Corr(x_{\Sz\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $\Sz$
> (used with $\sz\ge1$, so $\Sz\cup J\ne\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is
> automatically at most $\min\{p,\sz+j_0\}$.

Reading of the terms:
- $\Corr(x_T)$ is the **population** correlation matrix of the design row $x$ for the coordinates in $T$. Under A1 the
  rows are i.i.d. copies of $x$ with law $\Px$, which may depend on $n$. A5's $\Corr(x_T)$ is the same object, and
  `A5_cor3.tex` l.28 writes $R=\Corr(x)=D_\sigma^{-1}\Sigma D_\sigma^{-1}$. It is not the sample correlation. So A7′(a) is a
  **deterministic** condition on $\Px$ at each $n$. No probability is involved.
- $\varphi$ is a fixed constant. The floor must hold at every $n$ in the range the theorem is used on.
  `thm:select` (`sections/04_main_results.tex` l.61) lists A7′(a) as a standing hypothesis with no starting index.
  Only A7′(b) has its own index $n_\beta$.
- In the candidate reading used by `cor:many`(ii)(b), `03_assumptions.tex` l.139 says A7′ is anchored at $\SzC$.

The design in SH and prop:B-Cbeta: $p=2$ (equivalently $\Cc=\{1,2\}$), $x\sim\Normal_2(0,I_2)$ at every $n\ge4$, and
$\bstar=\bC=(\beta_n,0)$ with $\beta_n=C_\beta\sqrt{\ell_n/n}>0$ because $C_\beta>0$. So $\Sz=\SzC=\{1\}$, $\sz=1$, and with
$A=1$ we get $j_0=\lceil 3\rceil+1=4$. The sets $J$ allowed are the subsets of $\{2\}$: $J=\emptyset$ and $J=\{2\}$.
The sets $\Sz\cup J$ to check are $\{1\}$ and $\{1,2\}$.

## 2. Proof that it holds with φ = 1

Fix $n\ge4$. The law of $x$ is $\Normal_2(0,I_2)$, so $\Var(x)=I_2$, each $\sd(x_j)=1$, and
$\Corr(x)=D_\sigma^{-1}\Sigma D_\sigma^{-1}=I_2$. A principal submatrix of $I_2$ is an identity matrix:
- $T=\{1\}$: $\Corr(x_T)=(1)$, so $\lmin=1$.
- $T=\{1,2\}$: $\Corr(x_T)=I_2$, so $\lmin=1$.

So $\lmin\{\Corr(x_{\Sz\cup J})\}=1=\varphi^2$ for every admissible $J$ with $\varphi=1\in(0,1]$. This holds exactly
at every $n\ge4$, which is every index in the statement. It holds for every $A$, because larger $j_0$ adds no new sets
when $p=2$. $\square$

**Strength.** It holds deterministically at every $n$ in the range. It does not hold only eventually or only with
probability tending to one. That is exactly what `thm:select`(b) needs, since A7′(a) has no starting index there. The
same argument gives the candidate reading anchored at $\SzC=\{1\}$ needed for `cor:many`(ii)(b).

**What not to cite.** Do not cite the SH "Facts" ($r_{12}\to0$, eigenvalues $(n-1)(1\pm r_{12})$ of $G_S$). They are
**sample** quantities and hold only in probability. A7′(a) is a population condition, so those facts would give the
wrong object and a weaker mode. The right fact is the design law, $\Corr(x)=R=I_2$. It is the same fact the proof
already uses for A5 ("$R=I$, so A5 holds with $c_\psi=1$").

## 3. Sentence and insertion point

Sentence (LaTeX, ≤ 2 lines, file macros):

```latex
A7$'$(a) holds with $\varphi=1$ at every $n\ge4$: $\SzC=\{1\}$, so the sets $\SzC\cup J$ are $\{1\}$ and $\{1,2\}$, and
$\Corr(x)=R=I_2$ gives $\lmin\{\Corr(x_{\SzC\cup J})\}=1$.
```

Insertion point: in the proof of `A5:SH`, under the existing opening head "Hypotheses:". Insert it right after this
sentence (verbatim; it spans l.698–699 at the time of this check):

> Hypotheses: A9$'$ with residual $\varepsilon$; $\zeta=x$ is standard Gaussian, so A4 holds with $L=1$; $R=I$, so A5 holds
> with $c_\psi=1$; $\Var(x^\top\bC)=\beta_n^2\le1$ for $n\ge4$ (A6); A10 with $s_{\Cc}=1$.

The new sentence goes between "A10 with $s_{\Cc}=1$." and "On a draw with $1\notin S$, …". This is in the proof,
outside the `proposition` body, and adds no new `\emph{...}` head. I chose it over "Facts." because Facts lists only
sample quantities that hold in probability (see §2).

Optional, at the editor's discretion and not required: the parenthetical list of hypotheses in the SH statement
("The hypotheses of (II-a) hold ($s_{\Cc}=1$, $A=1$, …)") could add "$\varphi=1$". This note proposes no edit inside the
proposition body.

## 4. Verdict

VERDICT: HOLDS. A7′(a) holds with φ = 1 exactly, and deterministically at every $n\ge4$, because the population
correlation of $x\sim\Normal_2(0,I_2)$ is $I_2$. This matches `thm:select`(b) and the candidate reading of
`cor:many`(ii)(b).
