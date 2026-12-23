# L-DES — design events (shared lemma; owner Lead-D)

**Status: v1.1 (Lead-K, 2026-12-01; LOCK v1.1): item (iv) is replaced by (iv)′ under the new A6 (bounded signal-to-noise ratio); proof in `Theory_work/Dept/a6_snr/BRIDGE.md` Lemma BR. Nothing else changes. Check record for v1.1: council PASS at R2, 2026-12-01 (R1 Opus 8.6, Sol 8.4, Neon 8.3; R2 Opus 9.1, Sol 9.6, Neon 9.4; reviews in `Theory_work/Dept/a6_snr/COUNCIL_R1/`, `COUNCIL_R2/`). Record of v1.0: DEFINITIVE v1.0 (Wave 2 Lead-D, 2026-11-28).** Reviewed with Thm D: council R1 of Thm D PASSED (Opus 9.3/9.0, Sol 9.5/9.2, Neon 9.3/9.2; 0 blocking), with the Lead-D Sol line check (`wave2/D/council/LINECHECK_sol.md`). v1.0 = v0.1 + pins (LC-10) + Lean note (R1 NEON-2). Base: LOCK v1.0.1 = `f47c99eb` on `dept/theory`.
Consumers: Thm D (Lead-D, $q=q_n(M)$), Thm S (Lead-S, $q=q_n(1)$), Cor M1 (Lead-M). Lean tier 3 (Bernstein: axiom P3; the net
argument is proved in Lean, §6). Cite as **L-DES@1.1** (items (i)–(iii), (v) and the events $\mathcal E_1$, $\mathcal E_2(q)$, $\mathcal E_{\rm des}(q)$ are those of L-DES@1.0, unchanged). Paths are relative to `Theory_work/Wave3/` unless they start with
`Theory_work/`. The labels are the paper's (A1–A6 of [LS]). The [DIST] labels are converted in §2 (checklist T-25).

## 1. Interface (verbatim from `MASTER_PROOF_PLAN.md` §1, frozen)

> Assume i.i.d. rows, A3 ($2\le p\le n^A$), $n\ge\max\{3,n_B(s,A,L)\}$ ($n_B$ of B2(e), defined for $q=q_n(M)$ with
> $1\le M\le\sqrt n/\log n$), and $q=q_n(M)$ for some $1\le M\le\sqrt n/\log n$ (Thm S: $M=1$). Put $q'=\min(q,p)$. Assume
> $q'\log(ep/q')\le c'n/L^4$ and A4 on sets of size at most $q'$ at this $n$. On one design event of probability at least
> $1-5p\,e^{-cn/L^4}$: (i) $\tfrac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2$ for every $j$, hence $p_{\rm ret}=p\ge2$; (ii) for
> every $a\in\mathbb R$ and every $w$ supported on at most $q'$ coordinates,
> $n^{-1}\sum_i(a+w^\top\zeta_i)^2\ge\tfrac12(a^2+\operatorname{Var}(w^\top\zeta))$; (iii) if A5 holds through $q'$ at this $n$,
> then $\lambda_{\min}(G_T)\ge g_0:=c_\psi/8$ for $1\le|T|\le q'$; (iv) under A2 and A6, $\|\mu\|^2\le2s^2\bar b^2\sigma_*^2n$ and
> $\|\theta^*\|^2\le2s\bar b^2\sigma_*^2$ in raw response units, giving [DIST]'s (E) and (C) after division of the response
> by $\sigma_*$, with $M_E=2s^2\bar b^2$ and $M_C=2s\bar b^2$, respectively; (v) under the A5 hypothesis of (iii),
> interlacing on the clipped comparison unions $S_0\cup J$ gives (ND; $c_D,m$), $c_D=g_0/(1+g_0)$, for every integer
> $m\ge0$ with $\min\{p,s_0+m\}\le q'$ (L-SCORE(1)). For Thm D use $q=q_n(M)$; for Thm S use $q=q_n(1)$. (The design event
> certifies the retained-column condition; nonconstant response follows separately under the Gaussian response law.)

**LOCK v1.1 note (2026-12-01).** Item (iv) of the frozen interface is stated under the old A6 ($b_j\le\bar b$). Under
LOCK v1.1, A6 is $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma_*^2$, and (iv) is superseded by **(iv)′** of §3: on the
design event $\mathcal E^+_{\rm des}(q)=\mathcal E_{\rm des}(q)\cap\mathcal E_0$, whose failure probability has the same bound
$5p\,e^{-c_2n/L^4}$, (E) and (C) hold with $M_E=2\bar\kappa$ and $M_C=16\bar\kappa/c_\psi$ (under A2, A4, A5, A6). The other
items are unchanged.

## 2. Sources (checked) and label crosswalk

| Source | File:lines | Checked sha | Registry | Check record |
|---|---|---|---|---|
| [DIST] B1, B2-core, B2 (statements) | `W3-DIST/STATEMENT.md:391–395, 396–399, 400–408` | `dd90dc79c3187892` | `claims.tsv:500, 501, 502` (W3-DIST:B1, B2core, B2 @1.0.3), PROVED-CHECKED; council R2 (Astra 9.3, Opus 9.2) | — |
| B1 (proof) | `W3-DIST/work/E_bridges/B1.md` (statement l.6–24) | `9c06b7ffabb109ce` | DEPS.tsv row B1 = OK | `W3-DIST/reviews/L4_sol_E.md`: VERIFIED |
| B2-core (proof) | `W3-DIST/work/E_bridges/B2core.md` (statement l.7–25) | `77eaa30c4d7ba5ef` | DEPS.tsv row B2-core = OK | `L4_sol_E.md`: VERIFIED |
| B2 (proof) | `W3-DIST/work/E_bridges/B2.md` (statement l.16–34; proof l.43–92) | `5c1328b5bad99922` | DEPS.tsv row B2 = OK | `L4_sol_E.md`: VERIFIED-WITH-AMENDMENTS (STATEMENT wording, applied in [DIST] v1.4) |

The "DRAFT (by this seat, unchecked)" headers of `B1.md:3`, `B2core.md:3` and `B2.md:3` are stale; the check states are
the rows above (T-18).

**Crosswalk (T-25).** [DIST] uses $K$ for the sub-Gaussian constant in B1, B2-core and B2. Elsewhere [DIST] uses $K$
for the model-size cap $\min(p,\lfloor n/2\rfloor)$. Here the paper's $L$ is used, so the source's $K$ of B1, B2-core
and B2 is replaced by $L$ throughout.

| Paper ([LS]) | Source |
|---|---|
| A4 on supports of size $\le q'$ at this $n$ (constant $L$) | (SG$_q$) of `B2core.md:10–12` with $K=L$; its $|{\rm supp}|=1$ case is (SG$_1$) of `B1.md:9–10` |
| A5 on nonempty $T$ with $|T|\le q'$ at this $n$ | (A4$_q$) of `B2.md:20`: $\lambda_{\min}(\operatorname{Corr}(x_T))\ge c_\psi/n$ |
| A2 ($s_0\le s$) | "$|\operatorname{supp}\beta^*|\le s$" of `B1.md:16` |
| A6 (LOCK v1.1: $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma_*^2$) | no source counterpart. The reader (A5) of `B1.md:16`, "$|\beta^*_j|\operatorname{sd}(x_j)\le\bar b\sigma_*$", is the old A6; B1(c) is no longer used on the density route (the selection route still uses its triangle inequality, with $\bar b=\sqrt{\bar\kappa}/\varphi$: L-FLOOR Step 2). On the density route (E) and (C) come from `Theory_work/Dept/a6_snr/BRIDGE.md` Lemma BR, which re-uses Lemma B1.1 and tail bound (2) of `B1.md:37–44, 52–54` |
| $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$ | $z_j$ of `B1.md:8`, `B2core.md:9` |

**From the paper's window to $q'$ (T-23, T-26).** $q'\le q_n(M)\le\lceil C_qM\log n\rceil\le C_qM\log n+1\le(C_qM+1)\log n$
for $n\ge3$, because $\log 3>1$. So A4 and A5 at the window $c=C_qM+1$ (respectively $c=C_q+1$ for Thm S) give the
hypotheses "A4 on sets of size at most $q'$ at this $n$" and "A5 through $q'$ at this $n$" for every
$n\ge n_{C_qM+1}$ (respectively $n\ge n_{C_q+1}$). The single-coordinate case needs $1\le c\log n$, which holds because
$c\ge1$ and $n\ge3$. Var$(\zeta_j)=1$, so A4 at $|{\rm supp}\,w|=1$ is (SG$_1$) exactly.

## 3. Statement (as consumed)

Let the rows $x_1,\dots,x_n$ be i.i.d. copies of $x\in\mathbb R^p$, with $2\le p\le n^A$, every
$\operatorname{Var}(x_j)\in(0,\infty)$, and $n\ge3$. Let $q\ge1$ be an integer and put $q':=\min(q,p)$. Put
$c_1:=1/576$, $c_2:=10^{-5}$ and $c=c':=c_2$. Define the design events
$$\mathcal E_1:=\{\tfrac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2\ \ \forall j\le p\},\qquad
\mathcal E_2(q):=\{n^{-1}\textstyle\sum_i(a+w^\top\zeta_i)^2\ge\tfrac12(a^2+\operatorname{Var}(w^\top\zeta))\ \ \forall a,\ \forall w:|{\rm supp}\,w|\le q\},$$
and $\mathcal E_{\rm des}(q):=\mathcal E_1\cap\mathcal E_2(q)$. These events are functions of $x_1,\dots,x_n$ only.

**The signal event (v1.1).** Let $u_i:=x_i^\top\beta^*$, $\bar u:=n^{-1}\sum_iu_i$ and $v_*^2:=\operatorname{Var}(x^\top\beta^*)$. Define
$$\mathcal E_0:=\Big\{\sum_{i=1}^n(u_i-\bar u)^2\le2(n-1)\,v_*^2\Big\},\qquad\mathcal E^+_{\rm des}(q):=\mathcal E_{\rm des}(q)\cap\mathcal E_0 .$$
$\mathcal E_0$ is also a function of $x_1,\dots,x_n$ only ($\beta^*$ is deterministic). It is used only for (iv)′.

**(P) Probability.** If A4 holds on supports of size $\le q'$ at this $n$, and $q'\log(ep/q')\le c_2n/L^4$, then
$P(\mathcal E_{\rm des}(q)^c)\le4p\,e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5p\,e^{-c_2n/L^4}$.
If $q=q_n(M)=\min\{p,\lceil C_qM\log n\rceil\}$ with $C_q=2(s(A+2)+4)/\log2$ and $1\le M\le\sqrt n/\log n$, the
condition $q'\log(ep/q')\le c_2n/L^4$ holds for every $n\ge n_B(s,A,L)$. Here $n_B$ is the least integer $\ge3$ such that
$(C_q\sqrt N+1)(1+A\log N)\le c_2N/L^4$ for all $N\ge n_B$. It does not depend on $M$.
**(P$^+$) (v1.1).** Under the hypotheses of the first sentence of (P), if also $s_0\le q'$, then
$P(\mathcal E_0^c)\le e^{-c_1n/L^4}$ and
$P(\mathcal E^+_{\rm des}(q)^c)\le(4p+1)e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5p\,e^{-c_2n/L^4}$ (BRIDGE Lemma BR (P0), (P)). For
$q=q_n(M)$, $M\ge1$, $n\ge3$ and A2, $s_0\le q'$ holds (BRIDGE §2.3 (1)).

On $\mathcal E_{\rm des}(q)$:
- **(i)** $\tfrac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2$ for all $j$. No column is constant in the sample, so
  $p_{\rm ret}=p\ge2$. Also $\theta^*_j=\hat s_j\beta^*_j\ne0$ iff $\beta^*_j\ne0$, so $S_0=\operatorname{supp}\beta^*$ is the
  same set on the retained columns.
- **(ii)** For all $a\in\mathbb R$ and all $w$ with $|{\rm supp}\,w|\le q'$:
  $n^{-1}\sum_i(a+w^\top\zeta_i)^2\ge\tfrac12(a^2+\operatorname{Var}(w^\top\zeta))$. In particular
  $w^\top\hat\Sigma^\zeta w\ge\tfrac12w^\top\operatorname{Corr}(x)w$.
- **(iii)** If A5 holds through $q'$ at this $n$: $\lambda_{\min}(G_T)\ge c_\psi/4\ge g_0:=c_\psi/8$ for every $T$ with
  $1\le|T|\le q'$.
- **(iv)′ (v1.1; replaces (iv)).** Let $s_0\le q'$ (true under A2 for $q=q_n(M)$). Under A6
  ($\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma_*^2$), on $\mathcal E_0$:
  $\|\mu\|^2\le2(n-1)\bar\kappa\sigma_*^2\le n\,M_E\sigma_*^2$ with $M_E:=2\bar\kappa$. If also A5 holds through $q'$ at
  this $n$, on $\mathcal E^+_{\rm des}(q)$: $\|\theta^*\|^2\le\|\mu\|^2/g_0\le n\,M_C\sigma_*^2$ with
  $M_C:=M_E/g_0=16\bar\kappa/c_\psi$. This is (E; $M_E$) and (C; $M_C$) in units of $\sigma_*^2$. After L-SCALE with
  $(a,\sigma)=(\alpha^*,\sigma_*)$ it is (E), (C) for the unit-noise problem ($\mathcal E_0$ and $\bar\kappa$ are unchanged
  by that reduction; BRIDGE §2.3 (2)).
  *Old item (iv) (LOCK ≤ v1.0.3, under A2 and the old A6 $b_j\le\bar b$; on $\mathcal E_1$):*
  $\|\mu\|^2\le2s^2\bar b^2\sigma_*^2(n-1)$ and $\|\theta^*\|^2\le2s\bar b^2\sigma_*^2$, i.e. $M_E=2s^2\bar b^2$, $M_C=2s\bar b^2$.
  It remains true as a statement about laws with bounded effects, and it is what the selection route uses, with
  $\bar b=\sqrt{\bar\kappa}/\varphi$ (L-FLOOR Step 2; BRIDGE Lemma BS).
- **(v)** Under the hypothesis of (iii):
  - (DG) For all disjoint $S,J\subseteq[p]$ with $|S\cup J|\le q'$, $D_{S\cup J}/D_S\ge[c_D(n+1)]^{|J|}$, with
    $c_D=g_0/(1+g_0)$. This holds for every anchor $S$.
  - (ND) For every integer $m\ge0$ with $\min\{p,s_0+m\}\le q'$, (ND; $c_D,m$) holds for $S_0$.
  - (W) With $q=q_n(M)$, A2 and $t\le M\log n$, $\min\{p,s_0+m_n(t)\}\le q_n(M)$, so (ND; $c_D,m_n(t)$) holds. Here
    $m_n$ is the cutoff of `W3-DIST/STATEMENT.md:67–68`.

## 4. Proof (by citation; every step is a checked source item, except (P$^+$) and (iv)′, whose proof is new and is in BRIDGE Lemma BR)

- (P), first sentence: B1(a) gives $P(\mathcal E_1^c)\le4p\,e^{-c_1n/L^4}$ for $n\ge3$ (`B1.md:13`). B2-core gives
  $P(\mathcal E_2(q)^c)\le e^{-c_2n/L^4}$ when $q'\log(ep/q')\le c_2n/L^4$ (`B2core.md:15`). Take a union bound. Since
  $c_2<c_1$ and $p\ge1$, $4p\,e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5p\,e^{-c_2n/L^4}$. This is B2(e) (`B2.md:32`).
- (P), second sentence: B2(e) (`B2.md:32–34`; proof l.90–92). The proof uses $q_n\le C_qM\log n+1\le C_q\sqrt n+1$
  (because $M\log n\le\sqrt n$) and $\log(ep/q_n)\le1+A\log n$.
- (i): B1(a), (b) (`B1.md:13–15`).
- (ii): the definition of $\mathcal E_2(q)$ (`B2core.md:14–17`). Every $w\in\mathbb R^p$ with at most $q$ nonzero
  entries has $|{\rm supp}\,w|\le q'$, so "at most $q$" and "at most $q'$" are the same condition.
- (iii): B2(a) (`B2.md:24`, proof l.45–52). The proof writes $G_T=n\Lambda_T\hat\Sigma^\zeta_T\Lambda_T$ and applies
  (ii), then A5 ($\lambda_{\min}\operatorname{Corr}(x_T)\ge c_\psi/n$), then $\hat s_j^2\le2\operatorname{Var}(x_j)$.
- (P$^+$) and (iv)′: `Theory_work/Dept/a6_snr/BRIDGE.md` Lemma BR, with a full proof there. In short: $\|\mu\|^2=\sum_i(u_i-\bar u)^2$.
  If $v_*=0$, $\mathcal E_0$ holds almost surely. If $v_*>0$,
  A4 on $S_0$ makes $(u-Eu)/v_*$ sub-Gaussian with constant $L$ and unit variance, so the upper-tail Chernoff bound of
  B1(a) (`B1.md:52–54`, with Lemma B1.1, `B1.md:37–44`) gives $P(\mathcal E_0^c)\le e^{-c_1n/L^4}$. For (C): if $s_0=0$,
  $\theta^*=0$; if $s_0\ge1$,
  $\|\mu\|^2=\theta^{*\top}_{S_0}G_{S_0}\theta^*_{S_0}\ge g_0\|\theta^*\|^2$ by (iii) with $T=S_0$, and $\|\mu\|^2$ is bounded by (E) on $\mathcal E_0$.
  (Old (iv): B1(c), `B1.md:16–19`: the triangle inequality $\|\mu\|\le\sum_{j\in S_0}|\beta^*_j|\hat s_j\sqrt{n-1}$ with
  $\hat s_j^2\le2\operatorname{Var}(x_j)$ and $|S_0|\le s$.)
- (v): (DG) is B2(b) (`B2.md:25`, proof l.54–69: spectral form $D_T=\prod\varphi(\lambda_l)$, Courant–Fischer interlacing,
  iteration). (ND) is B2(c) (`B2.md:26–27`, proof l.71–74): for $1\le j\le\min(m,p-s_0)$,
  $|S_0\cup J|\le\min\{s_0+m,p\}\le q'$. (W) is B2(d) (`B2.md:28–31`, proof l.76–88): $m_n(M\log n)+s\le\lceil C_qM\log n\rceil$
  for all $n\ge2$ and $M\ge1$, and $m_n$ is monotone in $t$. Lead-D re-verified the arithmetic of l.76–84 for this file:
  the bracket is $(2sA+4s+5)M-(sA+s+2)\ge sA+3s+3$. ∎

## 5. Fidelity notes for consumers

- **Clipping (T-1, T-33).** (v) only needs unions $S_0\cup J\subseteq[p]$. The condition is
  $\min\{p,s_0+m\}\le q'$, never "$s_0+m\le q'$", which fails when $q_n=p$ ([B3] Amendment A-1; `B2.md:6–12`). Unions
  with $|S_0\cup J|>K$ (outside $\Omega$) enter only through $D_{S_0\cup J}$ and the score. L-DES assigns them no
  posterior probability.
- **The (ND) power.** (ND) of [DIST] is the averaged form
  $\binom{p-s_0}{j}^{-1}\sum_J(D_{S_0}/D_{S_0\cup J})^{1/2}\le[c_D(n+1)]^{-j/2}$ (`W3-DIST/STATEMENT.md:60–61`). (DG) gives
  every summand.
- **Sharper floor.** The chain gives $c_\psi/4$. The interface keeps $g_0=c_\psi/8$, so $c_D$ matches [DIST]
  (`B2.md:13–14`).
- **Design-only event (T-5).** $\mathcal E_{\rm des}(q)$ is $\sigma(x_1,\dots,x_n)$-measurable (`B2core.md:24–25`, Remark 3).
  Consumers condition on it before the noise enters. The non-constant response is not part of the event. It holds
  $P^*$-a.s. under A1 (L-SCALE §5).
- **Thm S at $M=1$.** $\sqrt n/\log n\ge e/2>1$ for every $n\ge2$, so $M=1$ is always admissible. Then
  $q=q_n(1)$, and A4 and A5 are used at the window $c=C_q+1$.
- **(iv)′ uses A4 on $S_0$ only, and (C) uses the weak floor on $S_0$ only.** (E) needs $\mathcal E_0$ alone, not
  $\mathcal E_1$. (C) needs $\mathcal E_1$ (retained columns), $\mathcal E_2(q)$ and A5 through (iii) at $T=S_0$, and $\mathcal E_0$ for the energy bound (E) that it divides by $g_0$. The new
  (C) is of order $n$; the old one was of order 1. Consumers use only the form $\|\theta^*\|^2\le nM_C$ ([DIST]:56).
- **Design-only event.** $\mathcal E^+_{\rm des}(q)$ is $\sigma(x_1,\dots,x_n)$-measurable, like $\mathcal E_{\rm des}(q)$.
- **Who uses which event (v1.1).** Thm D and Cor M1(i) use $\mathcal E^+_{\rm des}(q_n(M))$. Thm S, Cor S1 and
  Cor M1(ii) keep $\mathcal A_n=\mathcal E_{\rm des}(q_n(1))$ and the old bound with $\bar b=\sqrt{\bar\kappa}/\varphi$ (L-FLOOR).

## 6. Lean note

Tier 3. B1 uses scalar sub-Gaussian moment bounds and a Chernoff argument for $\zeta_j^2-1$, which Lean can prove from
Mathlib's `mgf` API. The event $\mathcal E_0$ of (iv)′ uses the same scalar argument (upper tail only) for the one
variable $(u-Eu)/v_*$; the rest of (iv)′ is a Rayleigh quotient (tier 1). B2-core needs a $\tfrac1{10}$-net on the unit sphere of $R\subseteq\mathbb R^{1+q'}$ (at most $21^{1+q'}$
points; `B2core.md:67–70`) together with two-sided sub-exponential Chernoff tails for $n^{-1}\sum_iX_i^2$ (`B2core.md:57–66`;
the upper tail bounds $\|B_T|_R\|$ in the net step, l.72–75). Use P3 for the sub-exponential tail input and prove the
net argument in Lean, as `LEAN_PLAN.md` §2 requires. B2(a)–(d) are finite-dimensional linear algebra
(Courant–Fischer is in Mathlib as `Matrix.IsHermitian` eigenvalue lemmas) plus real arithmetic, which is tier 1.
