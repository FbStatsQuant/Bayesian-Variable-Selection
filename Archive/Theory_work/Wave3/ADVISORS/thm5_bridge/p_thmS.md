### Thm S â€” Selection consistency, headline (SL Thm 3; SL Thm S and Cor S1)

Let $c_0(s,A):=\max_{1\le s_0\le s}\max\{4C_*,\,32[s_0(A+1)+2]\}$, with $C_*$ the T03 proof constant, and
$C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)}$.

**(math)** Assume A1â€“A6 with $1\le s_0\le s$, and A7â€²(a). Fix a constant $C_\beta>C_{\rm sel}$.
- **(a) Inclusion of strong predictors, with no lower bound on the other effects.** Let
  $J_n:=\{j\in S_0:\ \varphi\,b_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}\}$, a deterministic set. Then
  $\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n)$. Hence $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$ (vacuous if $J_n=\emptyset$).
- **(b) Exact selection.** If also A7â€²(b) holds with this $C_\beta$ (from its index $n_\beta$ on), so that $J_n=S_0$ for $n\ge n_\beta$, then
  $$1-\Pi(S_0\mid D_n)=O_P(r_n),\qquad \max_{1\le j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le1-\Pi(S_0\mid D_n),$$
  and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$.

**(plain English)** (a) Every true predictor whose standardised effect clears the threshold by the factor $C_\beta/\varphi$ is
included with posterior probability close to one, however small the other effects are (A6 still applies). (b) If every true effect clears it,
the posterior concentrates on the exact true model at the rate $\sqrt{\log n/n}$. Every inclusion probability is then
near 1 for true predictors and near 0 for the others, and, with probability tending to one, the highest-probability
model and the median-probability model both equal the true model.
**Notes.** (1) $C_{\rm sel}$ is a proof constant and is labelled *not sharp*. Its value goes in the supplement.
At $s=5$, $A=2$ we have $c_0=775.55$ and $C_{\rm sel}=4\sqrt{c_0}\approx111.4$, uniformly over
$2\le p\le n^A$. At $p=n^2$ the requirement is asymptotically only $\sqrt{8c_0/2.5}\approx49.8$, because
$\log(p\sqrt n)=2.5\log n$ there. The packet's "about 49.8" is this $p=n^2$ value (`ASTRA_PHASE2.md` Â§2). Both
are in the units of A7â€²(b); they are two sufficient multipliers from the same conservative argument, in different
dimension regimes ($111.4$ for all $2\le p\le n^A$; $49.8$ only when $p=n^2$). In the main text, write "for every fixed $C_\beta$
larger than a constant $C_{\rm sel}(s,A)$ given in the supplement". (2) The inequality $C_\beta>C_{\rm sel}$ is strict;
the strictness is what gives a fixed $c>c_0$ uniformly in $p\ge2$ (`MASTER_PROOF_PLAN.md` S-2). (3) $J_n$ is defined
by **population** effects. The proof shows $J_n\subseteq J^{\rm sample}_n(c)$ on the design event. (4) $s_0=0$ is not
claimed (packet Â§5). (5) Meaning of $O_P$, with every starting index displayed. Let $n_{C_q+1}$ be the A4â€“A5 threshold at $c=C_q+1$. Let
$n_\beta$ be the least integer such that A7â€²(b) holds with this $C_\beta$ at every $n\ge n_\beta$ ($n_\beta=1$ if it
holds for all $n$); like $n_c$, it is a property of the sequence of laws. For every $\varepsilon>0$ there are
$K_\varepsilon$ and $n'_\varepsilon$, depending only on $\varepsilon$ and $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$
($n'_\varepsilon$ through $C_\beta$ also via $n\ge c/(c-c_0)$, [T03R] (C10)), such that:
part (a): $P^*\{1-\Pi(S\supseteq J_n\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$ for every
$n\ge n^{(a)}_\varepsilon:=\max\{n_{C_q+1},\,n'_\varepsilon\}$ ($n_\beta$ does not enter: $J_n$ is defined row by row
and may be empty);
part (b): $P^*\{1-\Pi(S_0\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$ for every
$n\ge n^{(b)}_\varepsilon:=\max\{n_{C_q+1},\,n_\beta,\,n'_\varepsilon\}$.
At a row $n<n_\beta$ with a true effect below the threshold, (b) claims nothing, and (a) still applies to
$J_n\subsetneq S_0$. The limit $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$ is along $n\ge n_\beta$.
A per-$n$ form (uniform over all laws satisfying the window condition at that $n$) is stated in the supplement only if
Lead-S proves the optional route S-4alt (`MASTER_PROOF_PLAN.md`). (6) One sentence in the paper: when $1\le s_0<p$ and $s_0+1\le K$, the rate cannot be improved by more than a
factor $\sqrt{\log n}$, since then $1-\Pi(S_0)\ge1/(1+\sqrt{n+1})$ for every data set in the proof domain (Prop. LB,
registry `claims.tsv:346`, PROVED-CHECKED; source `W3-POST/STATEMENT.md:101-104`). For $s_0=p$ or $s_0=K$ there is no
superset of $S_0$ in the model space and the bound does not apply. (7) Target for DEFINITIVE, not for Criterion 2: the
expectation form $E^*\{1-\Pi(S_0\mid D_n)\}=O(r_n)$ in (b), via `W3-POST2/lemmas/C_expectation.md` case (i) and the
per-$n$ bound $E\delta_n\le Cr_n+P(\mathcal A_n^c)$. It needs its own line check (Fable memo 4.3). It is not claimed for (a).

### Cor S1 â€” Fixed effects

**(math)** Assume A1â€“A6 with $1\le s_0\le s$, and A7â€²(a). If $b_{\min}\ge\underline b$ for a fixed $\underline b>0$ (a
**standardised** lower bound; a fixed raw effect with $\operatorname{sd}(x_j)\to0$ can be undetectable), the conclusions of
Thm S(b) hold. (Apply Thm S(b) with $C_\beta:=C_{\rm sel}+1$. Since $\log(p\sqrt n)\le(A+\tfrac12)\log n$, A7â€²(b) then holds at
every $n\ge3$ with $C_\beta\sqrt{(A+\tfrac12)\log n/n}\le\varphi\,\underline b$, so here $n_\beta\le n^*(\underline b,\varphi,A,s)$.)
**(plain English)** If every true standardised effect is at least a fixed size, the true model is recovered exactly.
**Note (nesting).** Cor S1 replaces the draft's Thm 3.2, but its hypotheses do not contain the old ones. The old
theorem assumed a fixed floor on one prescribed window of $5(A+1)(s_0+1)\log n$ predictors. Cor S1 assumes A4â€“A5 in
the "every fixed $c$" form, i.e. on **every** logarithmic window, while the old fixed floor gives A5 only for
$c\le5(A+1)(s_0+1)$. (The proof window $C_q\log n$ is not in general wider than the old one: at $s=s_0=5$, $A=2$ it is
$69.2\log n$ against $90\log n$.) This is a deliberate simplification (packet Â§2 drops the old form); no claim is made
that Cor S1 generalises the old theorem. *Supplement remark:* in the per-$n$ form with the single window $q_n(1)$, the old **design-window** conditions
(sub-Gaussian directions and the fixed floor on sets of at most $5(A+1)(s_0+1)\log n$ predictors) imply the new ones
(A4 and A5 on sets of at most $q_n(1)$, the latter with $c_\psi=\varphi^2$, and A7â€²(a)) at every $n\ge3$ with
$\min\{p,\lceil C_q\log n\rceil\}\le5(A+1)(s_0+1)\log n$, where $C_q$ is computed at $s$. A sufficient condition is
$C_q+1/\log n\le5(A+1)(s_0+1)$. It holds for $s=s_0\ge2$ and every $A\ge1$, and for $s=s_0=1$ when $A\ge1.1$ and $n\ge8$
(at $A=1.03$, for example, when $\log n\ge64$); it fails at every $n$ for $s=s_0=1$ with $A\le1.027$ (when $p>\lceil C_q\log n\rceil$), and it can fail when $s>s_0$. The effect conditions: the old
theorem assumed $b_j\le\bar b$ for every $j$ and $b_{\min}\ge\underline b$ (draft `03_theory.tex` l.103â€“105, 142â€“144). With A2
the first implies A6 with $\bar\kappa=s^2\bar b^2$ (v1.1; remark after A6), and the second is the hypothesis of Cor S1. So the
old effect conditions imply the new ones, and this remark concerns the design conditions only.

### Thm M â€” Misspecification: fixed candidates, any response law (SL Thm 4, Cor 2)
