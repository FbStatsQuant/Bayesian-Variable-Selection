# Thm S and Cor S1 — selection consistency (Wave 2, Lead-S)

**Status: DRAFT** (forward proof complete; KEY steps written in full; Sol line check and council pending).
**Version:** PROOF@0.1, 2026-11-28. **Base:** LOCK v1.0.1 = `dept/theory` f47c99eb
(`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` = [LS]; plan `MASTER_PROOF_PLAN.md` = [MPP] §2; checklist
`TRANSCRIPTION_CHECKLIST.md` = [TC]). Paths relative to `Theory_work/`. Shas: first 16 hex of the LF-normalised sha-256.

## Statements (verbatim from [LS] §2, v1.0.1)

> **Thm S.** Let $c_0(s,A):=\max_{1\le s_0\le s}\max\{4C_*,\,32[s_0(A+1)+2]\}$, with $C_*$ the T03 proof constant, and
> $C_{\rm sel}(s,A):=4\sqrt{c_0(s,A)}$.
>
> **(math)** Assume A1–A6 with $1\le s_0\le s$, and A7′(a). Fix a constant $C_\beta>C_{\rm sel}$.
> - **(a) Inclusion of strong predictors, with no lower bound on the other effects.** Let
>   $J_n:=\{j\in S_0:\ \varphi\,b_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}\}$, a deterministic set. Then
>   $\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n)$. Hence $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$ (vacuous if $J_n=\emptyset$).
> - **(b) Exact selection.** If also A7′(b) holds with this $C_\beta$ (from its index $n_\beta$ on), so that $J_n=S_0$ for $n\ge n_\beta$, then
>   $$1-\Pi(S_0\mid D_n)=O_P(r_n),\qquad \max_{1\le j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le1-\Pi(S_0\mid D_n),$$
>   and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$.
>
> Note (5) [abridged to its claim; full text [LS] l.229–240]: for every $\varepsilon>0$ there are $K_\varepsilon$ and $n'_\varepsilon$, depending only on
> $\varepsilon$ and $(s,A,L,c_\psi,\bar b,\varphi,C_\beta)$, such that
> part (a): $P^*\{1-\Pi(S\supseteq J_n\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$ for every
> $n\ge n^{(a)}_\varepsilon:=\max\{n_{C_q+1},\,n'_\varepsilon\}$;
> part (b): $P^*\{1-\Pi(S_0\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$ for every
> $n\ge n^{(b)}_\varepsilon:=\max\{n_{C_q+1},\,n_\beta,\,n'_\varepsilon\}$. The limit $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$ is along $n\ge n_\beta$.

> **Cor S1.** Assume A1–A6 with $1\le s_0\le s$, and A7′(a). If $b_{\min}\ge\underline b$ for a fixed $\underline b>0$ (a
> **standardised** lower bound; a fixed raw effect with $\operatorname{sd}(x_j)\to0$ can be undetectable), the conclusions of
> Thm S(b) hold. (Apply Thm S(b) with $C_\beta:=C_{\rm sel}+1$. Since $\log(p\sqrt n)\le(A+\tfrac12)\log n$, A7′(b) then holds at
> every $n\ge3$ with $C_\beta\sqrt{(A+\tfrac12)\log n/n}\le\varphi\,\underline b$, so here $n_\beta\le n^*(\underline b,\varphi,A,s)$.)

What is proved below: Thm S(a), (b) **in the note (5) form** (which implies the $O_P$ statements), and Cor S1. Notes (1)–(4),
(6) are checked in §6. Note (7) (expectation form) is a DEFINITIVE target and is **not** claimed here.

## Consumes

| ID@version | file | check status | exact statement used |
|---|---|---|---|
| L-SCORE@1.0 | `Dept/wave2/shared/L-SCORE.md` | DRAFT (owner Lead-S); algebra on checked [P1]/[P3]/B2 | (1)(e): $\pi(\cdot\mid D_n)$ depends on the data only through $(X,y)$; unchanged by $y^r\mapsto(y^r-a\mathbf1)/\sigma$ (deterministic $a$, $\sigma>0$) and by replacing $X^r$ with $X$ |
| L-FLOOR@1.0 (B3′) | `Dept/wave2/shared/L-FLOOR.md` | DRAFT; **S-3′ Sol line check pending** | items (o)–(vii) under (H$_n$), quoted in Step 1 |
| L-T03♯@1.0 | `Dept/wave2/shared/L-T03sharp.md` | cite-only; sources PROVED-CHECKED (`claims.tsv:344`, `:477-481`) | conclusions (iv) (no beta-min) and (i) (under BM) along R1 sequences |
| L-RAND@1.0 | `Dept/wave2/shared/L-RAND.md` | DRAFT; KEY for this proof; **Sol line check pending** | (U): uniform fixed-design bound over the class $\mathcal X_n$ ($\mathcal X_n^{\rm BM}$) for $n\ge N_\eta(s_0,A,\kappa)$ |
| L-POST@1.0 | `Dept/wave2/shared/L-POST.md` | DRAFT; restates SL0 (`claims.tsv:71` PROVED-CHECKED) | 1 (PIP bound), 2 ($\pi(S_0)>\frac12\Rightarrow$ HPM = MPM = $S_0$), 4 ($1-\mathrm{PIP}_j\le\pi(S\not\supseteq J)$) |
| Prop. LB | `Wave3/W3-POST/STATEMENT.md:101-104` @ 48d0db53bdb1adaa; proof `…/LB_rate_lower_bound.md` @ 0bd7b77fc252403d | `claims.tsv:346` PROVED-CHECKED | note (6) only (not used in the proof) |

Not consumed: L-SCALE (Lead-D) — the scale reduction needed here is only the model-marginal invariance L-SCORE(1)(e),
because every conclusion of Thm S is a statement about $\Pi(S\mid D_n)$; L-DES (Lead-D) — its content for $q=q_n(1)$ is
derived directly from the checked bridges B1/B2-core/B2 inside L-FLOOR (o)–(iv); when L-DES@1.0 is published, L-FLOOR
(o)–(iv) will cite it instead (interface identical: the L-DES event at $M=1$ is $\mathcal A_n$). Not cited as premise:
`P6_DISTC.md`, W3-POST:Cor-1R, `B3.md` (version drift; superseded by B3′ = L-FLOOR).

## Route (and the one deviation from [MPP] §2, flagged)

S-0 → S-1/S-2/S-3 (L-FLOOR) → S-5 → **S-4 via L-RAND(U)** → (a), (b) → S-6.
**Deviation (route only; no statement or assumption changes).** [MPP] S-4 transfers T03♯ along one law sequence (L-RAND
row, [W3P] item 6) and keeps the replacement design of [B3] Amendment A-2. That gives $O_P(r_n)$, but its constants
$K_\varepsilon,n'_\varepsilon$ would depend on the sequence, while [LS] note (5) requires them to depend only on
$(\varepsilon,s,A,L,c_\psi,\bar b,\varphi,C_\beta)$. L-RAND part (U) proves the transfer **uniformly over the fixed-design class**
(by the diagonal argument of [POST] step (5), with an explicit witness keeping the class nonempty), which gives the note
(5) constants directly. Consequences: (i) S-0's subsequence split is replaced by a maximum over the finitely many
$s_0\in\{1,\dots,s\}$ (T-7); (ii) A-2 (replacement design) is not needed — off $\mathcal A_n$ nothing is claimed and
$\mathcal A_n^c$ is charged to the failure probability (T-24 N/A); (iii) no new probabilistic estimate is introduced
(this is not S-4alt; no S-4a tail bound).

## Proof

### Step 0 (reduction; S-0, S-5 part). *[Lean: tier 1.]*
Let $D_n=(X^r,y^r)$, $y^r=\alpha^*\mathbf1+X^r\beta^*+\varepsilon$, $\varepsilon\sim N_n(0,\sigma_*^2I_n)$ independent of $X^r$ (A1,
i.i.d. rows). Put $\tilde y^r:=(y^r-\alpha^*\mathbf1)/\sigma_*=X^r(\beta^*/\sigma_*)+e$, $e:=\varepsilon/\sigma_*\sim N_n(0,I_n)$,
independent of $X^r$. $\alpha^*,\sigma_*$ are deterministic (T-5). By L-SCORE(1)(e) the model marginal is unchanged:
$\Pi(S\mid X^r,y^r)=\Pi(S\mid X^r,\tilde y^r)$ for every $S$ (the original-units map of [LS] §0 acts on $(\beta,\sigma^2)$ only,
so it does not change the model marginal; PIP, HPM, MPM are functions of the model marginal). The new problem has
$\alpha^*=0$, $\sigma_*=1$, coefficients $\beta^*/\sigma_*$, the same support $S_0$, and the same standardised effects
$b_j=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*$; A1–A7′ are statements about $(x,b_j,S_0)$ and the noise law, so they hold for
it with the same constants. **From now on $\alpha^*=0$, $\sigma_*=1$** (the setting of L-FLOOR).
*Proof domain (T-10).* Data sets with $p_{\rm ret}<2$ or constant $y^r$ count as failures: define
$Z^{(a)}_n:=1-\Pi(S\supseteq J_n\mid D_n)$ and $Z^{(b)}_n:=1-\Pi(S_0\mid D_n)$ on the domain and $Z^{(a)}_n=Z^{(b)}_n:=1$ off it.
Both lie in $[0,1]$. Since $1\le s_0\le s$ (A2, T-4) the statements are about a nonempty $S_0$; $s_0=0$ is not claimed.

### Step 1 (design event; KEY S-1, S-2, S-3 = L-FLOOR). *[Lean: tier 3, axiom P3, via L-FLOOR.]*
Let $q_n=\min\{p,\lceil C_q\log n\rceil\}$, $\mathcal A_n=\mathcal E_1\cap\mathcal E_2(q_n)$ (L-FLOOR notation), and constants
$$\kappa:=(M_E,\varphi_0,g_0,c)=(2s^2\bar b^2,\ \varphi/2,\ c_\psi/8,\ C_\beta^2/16),$$
which depend only on $(s,\bar b,\varphi,c_\psi,C_\beta)$. Let $n\ge\max\{3,2s,n_B(s,A,L),n_{C_q+1}\}$. By L-FLOOR Step 0
($\lceil C_q\log n\rceil\le(C_q+1)\log n$ for $n\ge3$) and A4–A5 at $c=C_q+1$, (H$_n$) holds (T-23, T-26). L-FLOOR gives:
(o) $P(\mathcal A_n^c)\le5n^Ae^{-c_2n/L^4}$; and **on $\mathcal A_n$**: (i) $p_{\rm ret}=p\ge2$, $\operatorname{supp}\theta^*=S_0$, $s_0\le K$;
(ii) (E;$M_E$); (iii) (F$_\lambda$;$\varphi_0$) on $S_0\cup J$, $|J|\le j_0$ (anchored A7′(a), window $\min\{p,s_0+j_0\}$; T-13), with
$0<\varphi_0\le\frac12$; (iv) (F$_w$;$g_0$) on $S_0\cup J$, $|J|\le m^\sharp_n$, sizes clipped at $p$ (T-1); (v) $\theta^{*2}_j\ge b_j^2/2$ (T-11);
(vi) $c>c_0(s,A)\ge c_0(s_0,A)$ (T-6) and $J_n\subseteq J^{\rm samp}_n(c)$ (T-8), with $J_n=S_0$ and BM($c$) if A7′(b) holds at $n$;
(vii) $\mathcal A_n\in\sigma(X^r)$, and on $\{p_{\rm ret}=p\}$ the pair $(X,\theta^*)$ and $J^{\rm samp}_n(c)$ are Borel functions of $X^r$;
$J_n$ is deterministic. Here $X=CX^rD_x^{-1}$, $\theta^*=D_x\beta^*$.

Consequently, with the notation of L-RAND (class at support size $s_0=s_0(n)$, constants $\kappa$; note $c>c_0(s_0,A)$ as
L-RAND requires): **on $\mathcal A_n$, $(X,\theta^*)\in\mathcal X_n$; if A7′(b) holds at $n$, $(X,\theta^*)\in\mathcal X^{\rm BM}_n$.**
Indeed $X$ is centred with $\|x_j\|^2=n-1$ (definition of the standardisation, $p_{\rm ret}=p$), $2\le p\le n^A$ (A3),
$|\operatorname{supp}\theta^*|=s_0\le K$ by (i), and (E), (F$_\lambda$), (F$_w$), BM are (ii), (iii), (iv), (vi). (The (F$_w$) of
L-T03♯ quantifies over $|J|\le m^\sharp_n$ with $m^\sharp_n$ formed from $(n,p,s_0)$, exactly as in (iv).)

### Step 2 (the posterior on $\mathcal A_n$ is the fixed-design posterior; S-5). *[Lean: tier 1.]*
On $\mathcal A_n$ (so $p_{\rm ret}=p$): $Cy^r=CX^r\beta^*+Ce=XD_x\beta^*+Ce=X\theta^*+Ce$. The fixed-design data of L-RAND,
$(X,\ X\theta^*+e)$, has the same standardised pair: $C(X\theta^*+e)=X\theta^*+Ce$ (as $CX=X$), so the same $y$, and the same
$X$ (L-SCORE(1)(e), replacing $X^r$ by $X$). Hence on $\mathcal A_n$, for every $S$,
$$\Pi(S\mid D_n)=\pi_{X,\theta^*,e}(S)\qquad\text{(both sides read as the point mass at }\emptyset\text{ on the null event }\{Cy^r=0\}).$$
$\{Cy^r=0\}$ is null: $Ce$ has a nondegenerate Gaussian law on the $(n-1)$-dimensional space $\mathbf 1^\perp$ and is
independent of $X^r$. Off this null event, on $\mathcal A_n$, $D_n$ is in the proof domain, so
$Z^{(a)}_n=\pi_{X,\theta^*,e}(S\not\supseteq J_n)$ and $Z^{(b)}_n=Z^{\rm(i)}(X,\theta^*,e)$ there. By (vi) and monotonicity
($J_n\subseteq J^{\rm samp}_n(c)$ implies $\{S\not\supseteq J_n\}\subseteq\{S\not\supseteq J^{\rm samp}_n(c)\}$),
$$Z^{(a)}_n\le Z^{\rm(iv)}(X,\theta^*,e)\qquad\text{a.s. on }\mathcal A_n .$$
Independence (A1): $e$ is independent of $X^r$, hence of $\mathcal A_n$ and of the Borel functions $(X,\theta^*)$,
$J^{\rm samp}_n(c)$ of $X^r$ (L-FLOOR (vii)). No response-dependent quantity enters $\mathcal A_n$, $X$, $\theta^*$ or
$J^{\rm samp}_n(c)$ (T-5); $s_y$ enters only through $y$, inside the posterior, after conditioning.

### Step 3 (uniform transfer; KEY S-4 via L-RAND). *[Lean: tier 2.]*
For $s_0'\in\{1,\dots,s\}$ and $\eta>0$ let $K_\eta(s_0'),N_\eta(s_0')$ be the constants of L-RAND(U) for the class with
support size $s_0'$ and constants $\kappa$ (valid since $c>c_0(s,A)\ge c_0(s_0',A)$). Put
$K^\circ_\eta:=\max_{s_0'\le s}K_\eta(s_0')$, $N^\circ_\eta:=\max_{s_0'\le s}N_\eta(s_0')$; they depend only on
$(\eta,s,A,\kappa)$, i.e. on $(\eta,s,A,\bar b,\varphi,c_\psi,C_\beta)$. (This replaces the subsequence split of S-0, T-7: $s_0=s_0(n)$
may vary with $n$.) Let $n\ge\max\{3,2s,n_B,n_{C_q+1},N^\circ_\eta\}$ and $s_0=s_0(n)$. Conditioning on $X^r$ (Fubini, as in
L-RAND Step 3, using the independence of Step 2):
$$P\{\mathcal A_n\cap\{Z^{\rm(iv)}(X,\theta^*,e)>K^\circ_\eta r_n\}\}=E\big[\mathbf 1_{\mathcal A_n}\,\Phi_n(X^r)\big],\quad
\Phi_n(\xi)=P_e\{Z^{\rm(iv)}(X(\xi),\theta^*(\xi),e)>K^\circ_\eta r_n\}\le\eta\ \text{ on }\mathcal A_n,$$
by L-RAND(U) at support size $s_0$, since $(X,\theta^*)\in\mathcal X_n$ there (Step 1). The same holds with $Z^{\rm(i)}$ and
$\mathcal X^{\rm BM}_n$ at every such $n$ at which A7′(b) holds.

### Step 4 (assembly of (a) and (b); note (5)). *[Lean: tier 1 given Steps 1–3.]*
Fix $\varepsilon\in(0,1)$. Let $n_P(\varepsilon,A,L)$ be the least integer $\ge3$ with $5n^Ae^{-c_2n/L^4}\le\varepsilon/2$ for every $n\ge n_P$
(it exists: the left side tends to $0$ and is decreasing once $n\ge AL^4/c_2$). Put
$$K_\varepsilon:=K^\circ_{\varepsilon/2},\qquad n'_\varepsilon:=\max\{3,\ 2s,\ n_B(s,A,L),\ n_P(\varepsilon,A,L),\ N^\circ_{\varepsilon/2}\},$$
which depend only on $\varepsilon$ and $(s,A,L,c_\psi,\bar b,\varphi,C_\beta)$ (T-14; the T03♯ threshold $n\ge c/(c-c_0)$ is inside
$N^\circ$, through $c=C_\beta^2/16$).

**(a).** Let $n\ge n^{(a)}_\varepsilon=\max\{n_{C_q+1},n'_\varepsilon\}$. By Steps 2–3 and L-FLOOR (o),
$$P^*\{Z^{(a)}_n>K_\varepsilon r_n\}\le P(\mathcal A_n^c)+P\{\mathcal A_n\cap\{Z^{\rm(iv)}>K_\varepsilon r_n\}\}\le\tfrac\varepsilon2+\tfrac\varepsilon2=\varepsilon .$$
So $P^*\{1-\Pi(S\supseteq J_n\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$ (in the domain $Z^{(a)}_n=1-\Pi(S\supseteq J_n)$; off it $Z^{(a)}_n=1$,
counted as failure). $n_\beta$ is not used: $J_n$ is defined row by row and may be empty (then $Z^{(a)}_n=0$ in the domain).
This is the note (5) form, and it implies $\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n)$. By L-POST 4 (with $J=J_n$), for every
$j\in J_n$, $1-\mathrm{PIP}_j\le\Pi(S\not\supseteq J_n\mid D_n)$, so $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$ (vacuous if $J_n=\emptyset$).

**(b).** Assume A7′(b) with this $C_\beta$ for $n\ge n_\beta$, and let $n\ge n^{(b)}_\varepsilon=\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$. By
L-FLOOR (vi) at this $n$, $J_n=S_0$ and BM($c$) holds on $\mathcal A_n$, so $(X,\theta^*)\in\mathcal X^{\rm BM}_n$ there (Step 1), and
on $\mathcal A_n$, $Z^{(b)}_n=Z^{\rm(i)}(X,\theta^*,e)$ a.s. (Step 2). As in (a),
$P^*\{1-\Pi(S_0\mid D_n)>K_\varepsilon r_n\}\le P(\mathcal A_n^c)+\varepsilon/2\le\varepsilon$. Hence $1-\Pi(S_0\mid D_n)=O_P(r_n)$.
*PIP bound.* L-POST 1 with $\pi=\Pi(\cdot\mid D_n)$ (extended by $0$ off $\Omega$): for every data set in the domain,
$\max_{j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le1-\Pi(S_0\mid D_n)$ (deterministic; $p_{\rm ret}=p$ on $\mathcal A_n$, and if
$p_{\rm ret}<p$ the dropped columns have $\mathrm{PIP}_j=0$; this is used only on $\mathcal A_n$).
*HPM, MPM.* Let $\varepsilon\in(0,1)$ and $n\ge n^{(b)}_\varepsilon$ with in addition $K_\varepsilon r_n<\frac12$ (true for all large $n$, as
$r_n\to0$). On $\{Z^{(b)}_n\le K_\varepsilon r_n\}$ the data set is in the domain and $\Pi(S_0\mid D_n)>\frac12$, so by L-POST 2,
$\mathrm{HPM}=\mathrm{MPM}=S_0$ (for every tie rule). Hence $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-\varepsilon$ for all large $n$; as
$\varepsilon$ is arbitrary, $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$ along $n\ge n_\beta$. ∎ (Thm S)

### Step 5 (Cor S1; S-6). *[Lean: tier 1.]*
Take $C_\beta:=C_{\rm sel}(s,A)+1>C_{\rm sel}$. For $n\ge3$ and $p\le n^A$, $\log(p\sqrt n)\le(A+\frac12)\log n$. If
$b_{\min}\ge\underline b$ then for every $j\in S_0$, $\varphi b_j\ge\varphi\underline b$, and $\varphi\underline b\ge C_\beta\sqrt{(A+\frac12)\log n/n}$
implies $\varphi b_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}$, i.e. A7′(b) at $n$. Since $\log n/n$ is decreasing on $n\ge3$, the
condition $C_\beta^2(A+\frac12)\log n/n\le\varphi^2\underline b^2$ holds for every $n\ge n^*$, where $n^*=n^*(\underline b,\varphi,A,s)$ is the least
integer $\ge3$ at which it holds (it exists as $\log n/n\to0$; $C_\beta$ depends on $(s,A)$ only). So $n_\beta\le n^*$, and Thm S(b)
applies with $n^{(b)}_\varepsilon\le\max\{n_{C_q+1},n^*,n'_\varepsilon\}$. ∎ (Cor S1)

## 5. Remarks (not claimed in [LS]; for the Manager)
1. **Per-$n$ form (by-product).** L-RAND(U) and Steps 1–4 use the hypotheses only at the row $n$ itself: the bound
   $P^*\{Z_n>K_\varepsilon r_n\}\le\varepsilon$ holds at every $n\ge n'_\varepsilon$ for **every** law satisfying, at that $n$, A1–A3, A6,
   A7′(a) (and A7′(b) for (b)) and A4–A5 on all sets of at most $q_n(1)$ predictors. This is the per-$n$ form that [LS] note (5)
   allows "only if Lead-S proves the optional route S-4alt". It is obtained here without S-4alt and without a new tail
   bound; whether to add the supplement remark is the Manager's ruling. It is **not** claimed in this file's statement.
2. **Prop. LB** is not used; it gives note (6) (Step 6 below).
3. The posterior's original-units map is irrelevant for Thm S (model marginal only, Step 0). It matters for Thm D only.

## 6. Checklist ([TC]) and notes

| item | status | where |
|---|---|---|
| T-1 clip at $p$ | ✓ | L-FLOOR (iv), Step 4; Step 1 here |
| T-4 $s_0\ge1$ | ✓ | Step 0; A2 with $1\le s_0\le s$ |
| T-5 no response-dependent scaling | ✓ | Step 0 ($\alpha^*,\sigma_*$ deterministic); Step 2; L-FLOOR (vii) |
| T-6 strict $C_\beta>C_{\rm sel}$, $c_0$ maxed over $s_0$ | ✓ | L-FLOOR (vi), Step 5; Step 3 here |
| T-7 $s_0$ varying | ✓ (by max over $s_0$, not subsequences; route deviation) | Step 3 |
| T-8 $J_n\subseteq J^{\rm samp}_n(c)$ on the design event | ✓ | L-FLOOR (vi); Step 2 |
| T-10 $p$ raw, proof domain, failures | ✓ | Step 0, Step 2 |
| T-11 population sd vs sample sd | ✓ | L-FLOOR (v), Step 2 |
| T-13 anchored A7′(a) vs A5 window; floors not conflated | ✓ | L-FLOOR Step 3 vs Step 4 |
| T-14 constants' dependence | ✓ | Step 4 ($K_\varepsilon,n'_\varepsilon$ on $(\varepsilon,s,A,L,c_\psi,\bar b,\varphi,C_\beta)$); $C_{\rm sel}$ on $(s,A)$ |
| T-17 terminology | ✓ | "high-dimensional", $p\le n^A$ only |
| T-18 status words | ✓ | headers DRAFT; old files cited by registry row + sha |
| T-19 no nesting of old Thm 3.2 | ✓ | not claimed (Cor S1 proved from Thm S(b) only) |
| T-20 $C_{\rm sel}$ not sharp | ✓ | not used beyond its definition; values 111.4 / 49.8 are [LS] note (1), supplement only |
| T-23, T-26 onsets | ✓ | (a): $n_{C_q+1}$; (b), Cor S1: plus $n_\beta$ (Step 4, Step 5) |
| T-24 A-2 replacement design | N/A on this route (nothing claimed off $\mathcal A_n$; $\mathcal A_n^c$ charged) | Route; Step 4 |
| T-25 label crosswalk | ✓ | L-FLOOR conventions |
| T-27 Prop. LB conditions | ✓ | note (6) below |
| T-31 $E[m_b/f_0]=1$ only with data-free $b$ | ✓ (inside T03♯ only) | L-T03♯ remark (2) |
| T-33 unions outside $\Omega$ only through scores | ✓ (inside T03♯ only) | L-T03♯ remark (3) |
| T-2, T-3, T-9, T-12, T-15, T-16, T-21, T-22, T-28, T-29, T-30, T-32, T-34 | N/A (Thm D / M / M1 / Writing) | — |

**Notes of [LS] Thm S.** (1), (2): $C_{\rm sel}$ enters only through $c=C_\beta^2/16>c_0$ (strict, L-FLOOR Step 5). (3): Step 2.
(4): Step 0. (5): Step 4. (6): when $1\le s_0<p$ and $s_0+1\le K$, Prop. LB (`claims.tsv:346`) gives $1-\Pi(S_0)\ge1/(1+\sqrt{n+1})$
on the domain, so the rate is optimal up to $\sqrt{\log n}$ (T-27). (7): not claimed.

## 7. Lean tiers
Step 0: tier 1. Step 1: tier 3 (axiom P3 for B1/B2-core; arithmetic tier 1). Step 2: tier 1 (algebra) + measure-theoretic
independence (tier 2). Step 3: tier 2 (L-RAND: logic on the cited $O_P$ statement + Fubini). Step 4: tier 1. Step 5: tier 1.
L-T03♯ itself: tier 3 (χ² facts as axioms P1, P2).

## 8. Open items (to be closed before PROMISING)
1. Sol line check of the KEY steps: L-FLOOR (S-3′), L-RAND (U)/(T), Steps 1–4 here. Record to be attached as
   `wave2/S/LINECHECK_SOL.md`.
2. Council R1.
3. Manager ruling on the route deviation (Lemma U instead of the sequence transfer + A-2) and on Remark 1.
