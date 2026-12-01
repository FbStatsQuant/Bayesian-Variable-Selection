# Thm D — Consistency of the fitted density: proof (Wave 2, Lead-D)

**Status: v1.1 (Lead-K, 2026-12-01; LOCK v1.1 = new A6, bounded signal-to-noise ratio).** v1.1 = v1.0 with the source of
(E; $M_E$), (C; $M_C$) changed from L-DES(iv) (old A6) to L-DES(iv)′ = `Theory_work/Dept/a6_snr/BRIDGE.md` Lemma BR:
$M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$, design event $\mathcal E^+_{\rm des}=\mathcal E_{\rm des}\cap\mathcal E_0$ with the same
probability bound. The edits are in §0, §1 (L-DES row), §3.1, §3.3, §5 (the design event $\mathcal E^+_{\rm des}$), §6 (Theorem
D.1, Steps 0, 1, 4, 5), §6.3 (4), §6.4 and §10 (T-14, T-25); no other step changes (change table:
`Theory_work/Dept/a6_snr/CHANGES.md`). Check record for v1.1: council PASS at R2, 2026-12-01 (R1 Opus 8.6, Sol 8.4, Neon 8.3; R2 Opus 9.1, Sol 9.6, Neon 9.4; reviews in `Theory_work/Dept/a6_snr/COUNCIL_R1/`, `COUNCIL_R2/`).
**Record of v1.0: DEFINITIVE v1.0 (2026-11-28).** Council R1 PASSED (Opus 9.3/9.0, Sol 9.5/9.2, Neon 9.3/9.2; 0 blocking;
Manager ruling PASS, no R2). v1.0 = v0.2 (Sol line check fixes and the joint union bound, `council/RESPONSE_v02.md`)
+ the R1 adopted annotation fixes (`council/RESPONSE_R1.md`). Base: LOCK v1.0.1 = `f47c99eb` on `dept/theory`
(`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` = [LS], `MASTER_PROOF_PLAN.md` = [MPP] §4 D-1…D-5,
`TRANSCRIPTION_CHECKLIST.md` = [TC]). Author: Lead-D (Claude Opus 5.5). Reconciliation notes: `STATUS.md` (this directory).
Paths are relative to `Theory_work/Wave3/` unless they start with `Theory_work/`. [DIST] = `W3-DIST/STATEMENT.md`.

## 0. Statement (verbatim from [LS] §2 at LOCK v1.1, l.241–254)

> **Thm D — Consistency of the fitted density.** Assume A1–A6. There are fixed constants $c_H>0$ and $M_0$, depending
> only on $s,A,L,c_\psi,\bar\kappa$ (with $a_0=b_0=0.01$ fixed), such that, for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
> $$P^*\big[\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}>n^{-c_HM}\big]\le n^{-c_HM},\qquad \epsilon_n=\sqrt{M\log n/n}.$$
> **Notes.** (1) The quantifier order is "for each fixed $M\ge M_0$, for $n\ge n_0(M)$" (packet §4). The source (W3-DIST
> Theorem A(i)) has one $n_0$ for all $M\le\sqrt n/\log n$, on the bounded-effects sub-class for which it is stated (old
> A6; v1.1); the paper does not claim that. (2) For level $M$
> the proof uses A4–A5 on the single window $q_n=\min\{p,\lceil C_qM\log n\rceil\}$, $C_q=2(s(A+2)+4)/\log2$, which is a
> sparse set with $c=C_qM+1$ (since $\lceil C_qM\log n\rceil\le(C_qM+1)\log n$ for $n\ge3$). Hence $n_0(M)$ depends on $M$,
> the constants above, and the threshold $n_c$ of A4–A5 at $c=C_qM+1$; it also enforces $\sqrt n/\log n\ge M$ (the range
> of [DIST] Theorem A) and $n\ge3$. (3) Optional corollary (supplement): $\Pi\{d_H>\epsilon_n\mid D_n\}\to0$ almost surely
> when $c_HM>1$ (Borel–Cantelli).

The objects $\Pi(\cdot\mid D_n)$, $f$, $d_H$, $P^*$, $\zeta$, $b_j$ and the exceptional-data convention are those of
[LS] §0 (l.45–71 at LOCK v1.1). Constants and assumptions A1–A6 are those of [LS] §1 (l.77–123 at LOCK v1.1); A6 is
$\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.

**What is proved here.** Theorem D.1 below gives the constants explicitly (§3), then proves Thm D (§6). The forward
route is
$$\text{L-SCALE}\ \to\ \text{L-DES}(q=q_n(M))\ \to\ \text{DIST-1 (1.1) at }t=M\log n/C_\star^2\ \to\ \text{Thm D}.$$
[DIST] Theorem A(i) is the same assembly, done once for all $M\le\sqrt n/\log n$. It is cited as a cross-check (§6.4),
not as a premise.

## 1. Consumes table

All shas are LF-normalised sha256, first 16 hex (`tr -d '\r' | sha256sum`). Each was recomputed on this branch on
2026-11-28 and equals its checked sha (DEPS.tsv column 5). Check states come from the registry
`Theory_work/INFRA/registry/claims.tsv` and from `W3-DIST/DEPS.tsv`, never from file headers (most headers are stale;
`STATUS.md` §2, [TC] T-18).

| ID@version | Role | Statement used (file:lines) | Proof file @ checked sha | Check status (registry / DEPS) |
|---|---|---|---|---|
| **W3-DIST:DIST-1@1.0.3**, display (1.1) | display (1.1) and the good event of its proof | [DIST]:74–80 (quoted in §2.1) and `DIST12.md:50–63` (§D.4, used in §5(c) and §6 Step 5) | `lemmas/DIST12.md` §D.0–D.5 @ `111c31af7990b881` | `claims.tsv:484` PROVED-CHECKED, council R2 (Astra 9.3, Opus 9.2); DEPS row TC/DIST-1 OK (Sol `L6_sol_DIST12.md`, `D1_sol_diff.md`, `D5_sol_diff.md`, `D6_sol_diff.md`: VERIFIED at this sha) |
| W3-DIST:X@1.0.2 (Lemma X) | premise of DIST-1 (cited through DIST-1) | [DIST] §3, `claims.tsv:495` span | `lemmas/X.md` §0–§8 @ `15d23ee7a05e96a1` | PROVED-CHECKED; DEPS row X OK (Astra `L1_astra_X.md` VERIFIED v0.3; `BR1_astra_break.md` NOT BROKEN; Sol `D1_sol_diff.md` v0.4) |
| W3-DIST:T@1.0.2 (Lemma T) | premise of DIST-1 | [DIST]:328–340 | `work/B_transfer/T.md` @ `193cdc8145e724e8` | PROVED-CHECKED; DEPS row T OK (Sol `L3_sol_B.md` VERIFIED) |
| W3-DIST:H@1.0.2 = **L-HELL@1.0** | premise of DIST-1; D-2(2) | [DIST]:322–326; `H.md:35–40` | `work/B_transfer/H.md` @ `1ca0d39c24eebd49` | PROVED-CHECKED; DEPS row H OK (Sol `L3_sol_B.md` VERIFIED) |
| W3-DIST:B0@1.0.3 = **L-SCALE@1.0** | Step 1 (scale) | [DIST]:385–390; `B0.md:19–37` | `work/E_bridges/B0.md` @ `e60274f7fb68242a` | PROVED-CHECKED; DEPS row B0 OK (Sol `L4_sol_E.md` VERIFIED) |
| W3-MISR:R′@1.0.2 (a), (a′) | premise of B0 | `W3-MISR/STATEMENT.md:70–77` | `W3-MISR/lemmas/R_reduction.md` @ `99ee5fcefde1fe44` (statement file `84eb0f27000da51c`) | `claims.tsv:412` PROVED-CHECKED, council R2 (Sol 9.2, Opus 8.9) |
| W3-DIST:B1@1.0.3, B2core@1.0.3, B2@1.0.3 = **L-DES@1.1** (B1(c) is replaced by `Theory_work/Dept/a6_snr/BRIDGE.md` Lemma BR = L-DES(iv)′; v1.1) | Step 4 (design events) | [DIST]:391–408; `B1.md:6–24`, `B2core.md:7–25`, `B2.md:16–34` | `B1.md` @ `9c06b7ffabb109ce`, `B2core.md` @ `77eaa30c4d7ba5ef`, `B2.md` @ `5c1328b5bad99922` | PROVED-CHECKED; DEPS rows B1, B2-core, B2 OK (Sol `L4_sol_E.md`) |
| W3-DIST:Thm-A@1.0.3 (i) | cross-check only (§6.4) | [DIST]:185–191 | `work/E_bridges/ASSEMBLY.md` §1 @ `e2bb6ed765be030f` | `claims.tsv:488` PROVED-CHECKED; DEPS row R/Theorem-A OK (Sol `L4_sol_E.md`, `D1_sol_diff.md`) |
| [DIST] statement carrier | definitions §0 | [DIST]:17–70 @ `dd90dc79c3187892` | — | display (1.1) and Thm A(i) are byte-identical to the Sol-checked carrier `1662ba905918bb90` (Sol line check §8; §2.3) |
| Locked T01 [P1] | premises of Lemma X (through DIST-1) | as listed at `X.md:31` | [P1] `PROOF_v3.tex` (pinned, [MPP] aliases) | locked |
| **L-SIZE-S@1.0** (Lemma S) | **companion, not a premise** | [DIST]:342–348; `work/C_size/S.md:16–44` | `S.md` @ `956fdbb925c113a5` | PROVED-CHECKED (`claims.tsv:493`); see §2.4 for why it is not on the chain |

## 2. Fidelity of the cited core

### 2.1 The cited display

DIST-1, [DIST]:74–80:
> There are constants c ∈ (0, 1], C, C′, M₀, n₀ such that, in (RD), for every n ≥ n₀ and every real t with
> M₀ log n ≤ t ≤ n^{1−κ₀}:
> P*[ Π( d_H(f, f*) > C√(t/n) or |S| > s₀ + C′t/log n | D_n ) > e^{−ct} ]
> ≤ 3e^{−ct} + P*( 𝒟_nᶜ ∪ (E; M)ᶜ ∪ (C; M′)ᶜ ∪ (ND; c_D, m_n(t))ᶜ ).   (1.1)

The constants may depend on $(s_0^{\rm r},A,\sigma_*^2,M,M',\kappa_0)$ and on $c_D$, where (ND) is assumed
([DIST]:69–70). The proof (`DIST12.md:50–63`) gives **$c=\tfrac12$ and $C'=33$**, with
$C=(C_X^2+C_X/2+1+C_T)^{1/2}$ and $C_T=4[34(A+7)+8]$.

### 2.2 Reading conventions (from `ASSEMBLY.md:33–43`, part of the checked assembly)

- **(R-a) Per-$n$, law-uniform.** The constants of (1.1) do not depend on the law of the data. At each fixed $n\ge n_0$,
  (1.1) holds for every law satisfying (RD) at that $n$ ([DIST]:24–26). A triangular array is allowed: $P_x$, $p$,
  $\alpha^*$, $\beta^*$ and $\sigma_*$ may change with $n$.
- **(R-b) Raw sparsity.** (RD) fixes $|\operatorname{supp}\beta^*|=s_0^{\rm r}$. At each $n$ apply (1.1) with
  $s_0^{\rm r}:=|\operatorname{supp}\beta^*|\in\{0,\dots,s\}$ and take the worst constant over these $s+1$ values. This is
  [LS] A2 ("constants are maxima over this range").
- **(R-c) Monotonicity.** (1.1) stays true if $c$ is decreased, $C,C'$ are increased, or $M_0,n_0$ are increased. The interface
  constants are not moved: (1.1) is applied at the fixed values $M=M_E$, $M'=M_C$ and $c_D=g_0/(1+g_0)$ of §3.3
  (§6, Step 2). So one may assume $C,C'\ge1$.
- **(R-d) Scale.** By L-SCALE, every event below is the same whether it is described with $y$ or with
  $\tilde y=(y-\alpha^*\mathbf1)/\sigma_*$. So (1.1) is applied at $\sigma_*^2=1$ and $\kappa_0=\tfrac12$.

### 2.3 Statement-carrier fidelity ([MPP] D-1, last sentence; RECONCILIATION l.184)

The current [DIST] has sha `dd90dc79c3187892`. Sol's last diff check (`reviews/D3_sol_diff.md:1`) read
`1662ba905918bb90`. The Lead-D Sol line check (`council/LINECHECK_sol.md` §8) recovered that exact file from Git
(`e252caa5`) and compared it byte by byte. **Display (1.1) (l.75–77) and Thm A(i) (l.185–189) are identical in the
two carriers.** The difference is:
- the three pre-Lean wording patches, relative to the pre-T5 carrier `70b367001c7509ab`
  (`Theory_work/Wave3/PRE_LEAN_PASS/T5/`): T5-R1 (l.96–97), T5-R2 (l.78, "Equivalently" → "In particular (dropping
  the size clause)") and T5-R4 (l.152, the exceptional-data wording used in §5), with the T5 changelog row at l.497;
- the intervening v1.4.9–v1.4.10 edits and review-trail wording: version header, rate gloss (l.85–87), DIST-C sentence
  (l.295), Lemma X route summary (l.359–366), its consumes entry (l.423) and changelog rows (within l.449–496)
  (`W3-DIST/LOG.md:360–367`, `reviews/DIFFS_D4.patch`, `reviews/DIFFS_R1_to_R2.patch`).

Thm D uses none of the changed lines except l.152 (T5-R4), which §5 cites (with l.151) for the exceptional-set
convention. Line 78 lies in the span [DIST]:74–80 of §1 but is commentary after the display. The two cited theorem
displays keep their D3 text.

### 2.4 Why L-SIZE-S is not on the chain

DEPS.tsv row TC/DIST-1 lists its premises as "H, T, X". Lemma X is self-contained modulo [P1]: it proves the
instance of the size tail it uses (`X.md:10–13`; §4 "X4(a) — sizes above $m_n(t)$ (the instance of Lemma S needed)",
`X.md:138–147`). Thm D has no size clause. So L-SIZE-S (Lemma S) is cited only as the companion statement of the size
tail with an approximate reference, which Thm D does not use. DIST-1's own size clause is used only through the
event inclusion of §6, Step 3, where it is dropped.

DIST12 consequence (e) (the posterior predictive) cites `work/D_output/P6_DISTC.md`, which has VERSION DRIFT
([MPP] §5 item 6). Thm D uses display (1.1) and the good event of its proof (`DIST12.md` §D.4, l.50–64; Lemma D-3.1(c)). It never uses consequence (e).

## 3. D-1 (KEY): assumption translation and constants

### 3.1 Crosswalk ([TC] T-25)

| Paper ([LS]) | [DIST] (reader, l.173–180; i.i.d. sampling l.136–138) | Remark |
|---|---|---|
| A1 | (A1) | identical. $\sigma_*$ may depend on $n$; (RD) fixes $\sigma_*^2$, and L-SCALE reduces to $\sigma_*=1$ at each $n$ |
| A2 ($s_0\le s$) + A3 ($2\le p\le n^A$, $A\ge1$) | (A2) | identical |
| A4 at window $c$, constant $L\ge1$ | (A3) on $q_n$, constant $K$ | $L=K$. A4's first sentence ("positive finite variance") is (A3)'s. [DIST] uses $K$ for this constant only in §1R and B1–B2; elsewhere $K$ is the cap $\min(p,\lfloor n/2\rfloor)$ ([DIST]:269, Remark (8)) |
| A5 at window $c$ ($n\lambda_{\min}\operatorname{Corr}(x_T)\ge c_\psi$, $T\ne\emptyset$) | (A4) on $q_n$ ($\lambda_{\min}\operatorname{Corr}(x_T)\ge c_\psi/n$) | identical on each $T$ |
| A6 ($\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma_*^2$; LOCK v1.1) | none | [DIST] (A5), $|\beta^*_j|\operatorname{sd}(x_j)\le\bar b\sigma_*$, is the old A6. With (A2) it implies the new A6 with $\bar\kappa=s^2\bar b^2$ (any $\bar\kappa>0$ if $s=0$), not conversely. The chain below does not use (A5): its only role in [DIST] is B1(c), which gives (E) and (C), and those now come from L-DES(iv)′ (BRIDGE Lemma BR) |

Two symbol clashes are not the paper's. `X.md` §0 defines $\bar b:=0.04(M+\sigma^2)$, an internal bound on $2b$
(`X.md:35,94`; it is not the $\bar b$ of the old A6). In `X.md:23` and `DIST12.md:13`, $s:=s_0^{\rm r}$ is the actual raw sparsity used in the transfer level (§4(4)).

### 3.2 The window and its onset ([TC] T-23, T-26)

**Lemma D-1.1.** Let $M\ge1$, $n\ge3$ and $q_n(M):=\min\{p,\lceil C_qM\log n\rceil\}$. Then
$q_n(M)\le(C_qM+1)\log n$. Hence, for $n\ge n_{C_qM+1}$ (the A4–A5 onset at $c=C_qM+1$):
- [DIST] (A3) holds on $q_n(M)$ with $K=L$;
- [DIST] (A4) holds on $q_n(M)$;
- [DIST] (A3) holds for single predictors (as B1 needs).

*Proof.* $\lceil u\rceil\le u+1$, and $1<\log3\le\log n$, so
$\lceil C_qM\log n\rceil\le C_qM\log n+\log n=(C_qM+1)\log n$. Every $u$ with at most $q_n(M)$ nonzero entries
is therefore supported on at most $(C_qM+1)\log n$ predictors. A4 at $c=C_qM+1$, $n\ge n_c$, gives
$E\exp(\lambda u^\top\zeta)\le\exp(L^2\lambda^2\operatorname{Var}(u^\top\zeta)/2)$, which is (A3). A5 at the same $c$
gives $\lambda_{\min}\operatorname{Corr}(x_T)\ge c_\psi/n$ for $1\le|T|\le q_n(M)$, which is (A4). Single predictors:
$1\le c\log n$ because $c\ge1$ and $n\ge3$. ∎

Here $n_c$ is a property of the law sequence ([LS] §0, threshold convention). If A4 and A5 have different onsets,
$n_c$ is the larger. The onset is not a constant of the bound.

**Lemma D-1.2.** For $M\ge1$ put $n_M:=\min\{N\ge8:\sqrt N/\log N\ge M\}$. Then $\sqrt n/\log n\ge M$ for every $n\ge n_M$.

*Proof.* $g(u)=\sqrt u/\log u$ has $g'(u)=(\log u-2)/(2\sqrt u\log^2u)>0$ for $u>e^2$, and $e^2<8$. So $g$ is
increasing on $[8,\infty)$ and $g\to\infty$, which makes $n_M$ finite. For $n\ge n_M$, $g(n)\ge g(n_M)\ge M$. ∎

### 3.3 Constants

**Master constants.** Evaluate DIST-1 (1.1) at:
- $\sigma_*^2=1$ and $\kappa_0=\tfrac12$;
- $M=M_E:=2\bar\kappa$ and $M'=M_C:=M_E/g_0=16\bar\kappa/c_\psi$ (L-DES(iv)′; v1.0 had $2s^2\bar b^2$ and $2s\bar b^2$);
- $c_D:=g_0/(1+g_0)$ with $g_0:=c_\psi/8$;
- the worst case over $s_0^{\rm r}\in\{0,\dots,s\}$ (R-b), enlarged (R-c).

This gives $c_\star=\tfrac12$, $C_\star\ge1$, $C'_\star\ge1$, $M_{0\star}$ and $n_{0\star}$. All are functions of
$(s,A,\bar\kappa,c_\psi)$ only. In particular $L$ does not enter them, and $a_0=b_0=0.01$ are fixed inside Lemma X
($b_\pm$, $\kappa$, $c_{\rm IG}$; `X.md:31`). For orientation (not used): $M_{0\star}\le16+4(1+s)(A+1)+3(M_E+M_C)/2$
(`X.md:39–41`, at $\sigma^2=1$).

**Theorem constants.**
$$c_H:=\frac{c_\star}{2C_\star^2}=\frac1{4C_\star^2},\qquad M_0:=\max\{1,\ C_\star^2M_{0\star}\}.$$
These depend only on $(s,A,c_\psi,\bar\kappa)$, a fortiori only on $(s,A,L,c_\psi,\bar\kappa)$, as Thm D requires ([TC] T-14).

**Threshold.** Let $c_1:=1/576$ and $c_2:=10^{-5}$ (B1, B2-core). Define:
- $n_B(s,A,L)$ := the least integer $\ge3$ with $(C_q\sqrt N+1)(1+A\log N)\le c_2N/L^4$ for all $N\ge n_B$ (`B2.md:33–34`);
- $n_R(A,L,c)$ := the least integer $\ge3$ with $10N^A\exp(-c_2N/L^4+c\sqrt N)\le1$ for all $N\ge n_R$. This is finite
  because the exponent is $-c_2N/L^4+O(\sqrt N)$ and $N^A=e^{A\log N}$ (`ASSEMBLY.md:57–58`);
- $n_0^{\rm A}:=\max\{n_{0\star},\,3,\,2s,\,n_B(s,A,L),\,\lceil6^{1/c_H}\rceil,\,n_R(A,L,c_H)\}$, which depends only on
  $(s,A,L,c_\psi,\bar\kappa)$;
- $$n_0(M):=\max\{n_0^{\rm A},\ n_{C_qM+1},\ n_M\}.$$

$n_0(M)$ depends on $M$ only through the A4–A5 onset $n_{C_qM+1}$ and through $n_M$ ([TC] T-3, T-26).

## 4. D-2 (KEY): the survival items

**(1) Window clipped at $p$ ([TC] T-1, T-33).** (1.1) needs (ND; $c_D,m_n(t)$). That interface constrains only
$1\le j\le\min(m_n(t),p-s_0)$, that is, unions $S_0\cup J\subseteq[p]$ of size $\le\min\{p,s_0+m_n(t)\}$
([DIST]:60–61). L-DES(v)(W), which is B2(d) (`B2.md:28–31`, proof l.76–88), gives
$m_n(M\log n)+s\le\lceil C_qM\log n\rceil$ for all $n\ge2$ and $M\ge1$, and $m_n$ is nondecreasing in $t$. So
$\min\{p,s_0+m_n(t)\}\le q_n(M)$ for every $t\le M\log n$. The clipped form is the one used, never
"$s_0+m_n\le q_n$", which fails when $q_n=p$ (`B2.md:6–12`; [B3] Amendment A-1).

Inside Lemma X the same clipping appears in three places:
- (N2) is used for $1\le|T|\le\min(p,m_n(t)+s_0)$ (`X.md:84`).
- The comparison in §3 Step 4 has $|J'|\le\min(m_n(t),p-s_0)$ (`X.md:123`).
- The comparison set $S'=S\cup S_0$ "possibly $\notin\Omega$" enters only through the score
  $\ell(S')=w(|S'|)D_{S'}^{-1/2}(2b+Q^c_{S'})^{-\nu}$, with $b=b_0s_y^2$ and $Q^c$ the contrast form, which is defined for every
  $S\subseteq[p]$ (`X.md:23`, which sets $Q_S:=Q^c_S$). The ratio
  bound $\ell(S)/\ell(S')$ (`X.md:124–128`) assigns $S'$ no posterior probability (T-33).

**(2) The intercept term $\bar\varepsilon^2$ ([TC] T-2).** The paper's $f$ has mean $\bar y+(x-\bar x)^\top\beta$
([LS] §0), which is $\hat a+x^\top b$ with the plug-in intercept $\hat a=\bar y-\bar x^\top b$ (L-SCALE item 6). By
L-HELL (H-id), `H.md:39`, $n^{-1}\sum_i\Delta_i^2=\bar\varepsilon^2+\|\hat\mu-\mu\|^2/n$. The sample mean of the noise
therefore enters the in-sample distance, and through Lemma T the population distance. DIST-1 keeps it in two places:
- (D.3), `DIST12.md:43–48`: $d_H^2\le(v/\sigma^2-1)^2+(\bar\varepsilon^2+\|\hat\mu-\mu\|^2/n)/(2\sigma^2)+\eta_n^2(d_1,e^{-t})$.
- The intercept event $\mathcal I_t=\{\bar\varepsilon^2\le2\sigma^2t/n\}$, `DIST12.md:39–41`, with
  $P^*(\mathcal I_t^c)\le2e^{-t}$.

Lemma X controls only $e=U^\top\varepsilon$, so $\mathcal I_t$ is separate. Its $2e^{-t}$ is inside the $3e^{-ct}$ of
(1.1) (`DIST12.md:61–63`).

**(3) $n_0$ depends on $M$ ([TC] T-3).** §3.3 makes $n_0(M)$ explicit. Thm D is stated for each fixed $M\ge M_0$ and
all $n\ge n_0(M)$, and $n\ge n_M$ enforces $M\le\sqrt n/\log n$ (Lemma D-1.2). The stronger uniform-in-$M$ form of
[DIST] Thm A(i) is not claimed (Thm D note 1). The reason is that under the paper's A4–A5 the onset $n_{C_qM+1}$
depends on $M$.

**(4) (ND) is L-DES(v) with $q=q_n(M)$; two sparsity levels kept apart.** At $t=M\log n/C_\star^2\le M\log n$, the
interface (ND; $c_D,m_n(t)$) is L-DES(v)(W) with $q=q_n(M)$. It holds on the design event
$\mathcal E_{\rm des}(q_n(M))$ under A5 through $q_n(M)$ (Lemma D-1.1). There are two different sparsity levels:
- **$q_n(M)$** is the population window on which A4–A5 are assumed. It bounds the comparison unions
  $S_0\cup J$ in (ND).
- **$d_1:=\min\{p_{\rm raw},2s_0^{\rm r}+\lceil32t/\log n\rceil\}$** (`DIST12.md:25`, which writes $s$ for
  $s_0^{\rm r}=|\operatorname{supp}\beta^*|$, `DIST12.md:13`; Thm D's $s$ is only an upper bound for it) is the deterministic level at which Lemma T
  transfers the sample distance to the population distance. Lemma T needs no condition on $P_x$
  ([DIST]:328–340). Its event $\mathcal T_{1,t}$ costs $e^{-t}$, inside the $3e^{-ct}$.

Nothing in the chain requires $d_1\le q_n(M)$ or the reverse.

**The exponent weakening is explicit.** (1.1) at $t=M\log n/C_\star^2$ yields $e^{-c_\star t}=n^{-2c_HM}$. Absorbing
the prefactor 3 and the design failure costs one factor 2 in the exponent: §6, Step 5 turns $3n^{-2c_HM}+(\text{design})$
into $\le n^{-c_HM}$.

## 5. D-3 (KEY): exceptional events and $p_{\rm ret}$ ([TC] T-10)

The proof domain is $\{p_{\rm ret}\ge2\}\cap\{y\text{ non-constant}\}$ ([LS] §0). Outside it the proof does not use the
posterior (the engine does run with one retained column, [LS] §0), and the probability in Thm D counts the data set as
a failure: $\Pi\{\cdot\mid D_n\}$ is read as 1
([LS] §0; [DIST]:151–152 after T5-R4). Write $\mathcal D_n:=\{p_{\rm ret}\ge2\}$ for the domain event in the
remainder of (1.1) ([DIST]:31).

The proof uses a larger exceptional set, as [DIST]:152 does: every data set with $p_{\rm ret}<p$ (some column constant
in the sample) is also counted as a failure. Since $p\ge2$ (A3), $\mathcal D_n^c\subseteq\{p_{\rm ret}<p\}$, so the
exceptional set is $\{p_{\rm ret}<p\}\cup\{y\text{ constant}\}$. Let
$$\mathfrak E_n:=\{\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}>n^{-c_HM}\},\quad\text{with }\Pi\{\cdot\mid D_n\}\text{ read as 1 on }\{p_{\rm ret}<p\}\cup\{y\text{ constant}\}.$$
Two facts fix what the larger set costs.
- The event in Thm D (read with [LS] §0: failures are $p_{\rm ret}<2$ or $y$ constant) is a subset of $\mathfrak E_n$,
  because reading a posterior probability as 1 on more data sets only adds data sets. So
  $P^*(\mathfrak E_n)\le n^{-c_HM}$ proves Thm D.
- The data sets with $2\le p_{\rm ret}<p$ lie in $\mathcal D_n$, so the remainder event of (1.1) need not contain them.
  The statement of (1.1) therefore does not pay for them. The design event does:
  $\{p_{\rm ret}<p\}\subseteq\mathcal E_1^c$, with $\mathcal E_1$ the first design event of L-DES §3 (Lemma D-3.1(a)).
  Lemma D-3.1(c) and §6, Step 5 count the design failure once.

**Lemma D-3.1.** Let $\mathcal E^+_{\rm des}:=\mathcal E^+_{\rm des}(q_n(M))=\mathcal E_1\cap\mathcal E_2(q_n(M))\cap\mathcal E_0$ (L-DES §3; v1.1: the signal event $\mathcal E_0$ is included, and the superscript $+$ is kept throughout this section and §6; in §6, $q_n$ stands for $q_n(M)$) and
$\mathcal N:=\{y\text{ constant}\}$. Then:
(a) On $\mathcal E^+_{\rm des}$, $p_{\rm ret}=p\ge2$ and $S_0=\operatorname{supp}\beta^*$. So
$\{p_{\rm ret}<2\}\cup\{p_{\rm ret}<p\}\subseteq\mathcal E_1^c\subseteq\mathcal E^+_{\rm des}^c$.
(b) Under A1, $P^*(\mathcal N)=0$.
(c) Work in the unit-noise problem (§6, Step 1). Let $n\ge n_0^{\rm A}$ and $M_{0\star}\log n\le t\le\sqrt n$, so that
(1.1) applies with the master constants of §3.3. Let
$G_t:=\mathcal D_n\cap(E;M_E)\cap(C;M_C)\cap(ND;c_D,m_n(t))$; its complement is the remainder event of (1.1). Let
$\mathcal G:=G_t\cap\mathcal T_{1,t}\cap\mathcal I_t\cap\mathcal H_t$ be the good event of the proof of (1.1)
(`DIST12.md:50–63`). Let $\mathrm{Bad}_t$ be the bad set of (1.1) with the master constants (displayed in §6, Step 3).
Then:
- (c1) The convention is invoked exactly on $\{p_{\rm ret}<p\}\cup\mathcal N$, and
  $\{p_{\rm ret}<p\}\cup\mathcal N\subseteq\mathcal E^+_{\rm des}^c\cup\mathcal N$.
- (c2) On $(\mathcal G\cap\mathcal E^+_{\rm des})\setminus\mathcal N$ the posterior is defined, the convention is not
  invoked, and $\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-c_\star t}$.
- (c3) $P^*(\mathcal G^c\cup\mathcal E^+_{\rm des}^c)\le3e^{-c_\star t}+P^*(G_t^c\cup\mathcal E^+_{\rm des}^c)$.

*Proof.* (a) is L-DES(i) (B1(a), (b), `B1.md:13–15`). (b) Condition on the design. Given $x$,
$y=\alpha^*\mathbf1+X^r\beta^*+\varepsilon$ is constant iff $\varepsilon\in\{c\mathbf1-\alpha^*\mathbf1-X^r\beta^*:c\in\mathbb R\}$,
an affine line in $\mathbb R^n$, $n\ge2$. This line is Lebesgue-null, and $\varepsilon\sim N_n(0,\sigma_*^2I)$ has a
density, so the conditional probability is 0. $\varepsilon$ is independent of $x$, so Fubini gives $P^*(\mathcal N)=0$
(`B0.md:118–119`, Remark 3). (c) The events are those of the proof of (1.1), run at this $n$ with $s_0^{\rm r}=|\operatorname{supp}\beta^*|$ (R-b),
$\sigma_*^2=1$ and the interface constants of §3.3. All line numbers are in `DIST12.md`.
- $G_t$ is the design-measurable event of l.51.
- $\mathcal T_{1,t}$ is the transfer event of l.28–29. It depends on the design only, and
  $P^*(\mathcal T_{1,t}^c)\le e^{-t}$.
- $\mathcal I_t=\{\bar\varepsilon^2\le2t/n\}$ (l.40), with $P^*(\mathcal I_t^c)\le2e^{-t}$.
- $\mathcal H_t$ is the event that the posterior gives mass at most $e^{-t/2}$ to the bad set of Lemma X (l.52–54), and
  $P^*(G_t\cap\mathcal H_t^c)\le2e^{-t/2}$ (l.55). Take $\mathcal H_t$ to fail on $G_t^c\cup\mathcal N$.
  Its value on $G_t^c$ drops out of $G_t\cap\mathcal H_t^c$, and $P^*(\mathcal N)=0$ by (b).

(c1) The first claim is the definition of the convention in this section. By (a),
$\{p_{\rm ret}<p\}\subseteq\mathcal E_1^c\subseteq\mathcal E^+_{\rm des}^c$.

(c2) On $\mathcal E^+_{\rm des}$, $p_{\rm ret}=p\ge2$ by (a). Off $\mathcal N$, $y$ is non-constant. So the posterior is
defined and the convention is not invoked. On $\mathcal G$, l.56–61 give posterior mass at most $e^{-t/2}$ to the bad
set of (1.1) written with the proof constants $C$ and $C'=33$ of this instance. The master constants satisfy
$C_\star\ge C$ and $C'_\star\ge C'$ (R-b, R-c), so $\mathrm{Bad}_t$ is a subset of that set. Also $c_\star=\tfrac12$.
Hence $\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-t/2}=e^{-c_\star t}$.

(c3) $\mathcal G^c=G_t^c\cup\mathcal T_{1,t}^c\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c)$. Hence
$$\mathcal G^c\cup\mathcal E^+_{\rm des}^c=(G_t^c\cup\mathcal E^+_{\rm des}^c)\cup\mathcal T_{1,t}^c\cup\mathcal I_t^c\cup(G_t\cap\mathcal H_t^c),$$
and the union bound gives
$P^*(\mathcal G^c\cup\mathcal E^+_{\rm des}^c)\le P^*(G_t^c\cup\mathcal E^+_{\rm des}^c)+e^{-t}+2e^{-t}+2e^{-t/2}$.
Here $t\ge M_{0\star}\log n\ge16>2\log3$ (l.21), so $3e^{-t}\le e^{-t/2}$ (l.63). The last three terms are therefore at
most $3e^{-t/2}=3e^{-c_\star t}$. This is the count of l.62 with $G_t^c\cup\mathcal E^+_{\rm des}^c$ in place of $G_t^c$.
No independence between the events is used. ∎

## 6. D-4: forward assembly (proof of Thm D)

**Theorem D.1.** Let $c_H$, $M_0$ and $n_0(M)$ be as in §3.3. Assume A1–A6 with constants $(s,A,L,c_\psi,\bar\kappa)$. Fix
$M\ge M_0$ and $n\ge n_0(M)$. Then $P^*(\mathfrak E_n)\le n^{-c_HM}$. This is Thm D.

*Proof.* Fix $M\ge M_0\ (\ge1)$ and $n\ge n_0(M)$. Put $t:=M\log n/C_\star^2$ and $q_n:=q_n(M)$.

**Step 0 (hypotheses at this $n$).**
- $n\ge3$ and $n\ge2s$.
- By Lemma D-1.1 ($n\ge n_{C_qM+1}$), [DIST] (A3) and (A4) hold on $q_n$, with $K=L$.
- [DIST] (A1) and (A2) are A1 and A2+A3 (§3.1). [DIST] (A5) is not assumed and not used; A6 enters in Step 4 only.
- By Lemma D-1.2 ($n\ge n_M$), $M\le\sqrt n/\log n$.

**Step 1 (scale; L-SCALE with $(a,\sigma)=(\alpha^*,\sigma_*)$).** By L-SCALE items 4 and 6, $\mathfrak E_n$ is the same
set of data sets whether it is defined from $(x,y)$ and $f^*$ or from $(x,\tilde y)$ and the unit-noise truth
$\tilde f^*$. By L-SCALE item 5 the reduced rows are i.i.d. from A1 with $\tilde\alpha=0$, $\tilde\beta=\beta^*/\sigma_*$
and $\tilde\sigma^2=1$, with the same $P_x$ and support. A2–A6 hold with the same constants (for A6:
$\operatorname{Var}(x^\top\tilde\beta)=\operatorname{Var}(x^\top\beta^*)/\sigma_*^2\le\bar\kappa$; the event $\mathcal E_0$ is the same for both problems). Under the convention of §5
the exceptional sets coincide too, since $p_{\rm ret}$ depends on $x$ only and $\tilde y$ is constant iff $y$ is. From
here on, $\sigma_*=1$ and $\alpha^*=0$.

**Step 2 (range of $t$).** $t\ge M_{0\star}\log n$, because $M\ge M_0\ge C_\star^2M_{0\star}$. Also
$t\le M\log n\le\sqrt n=n^{1-\kappa_0}$, because $C_\star\ge1$, $M\le\sqrt n/\log n$ and $\kappa_0=\tfrac12$. And
$n\ge n_{0\star}$. So (1.1), with the master constants of §3.3, applies at $(n,t)$, uniformly over laws (R-a).

**Step 3 (event inclusion).** $C_\star\sqrt{t/n}=\sqrt{M\log n/n}=\epsilon_n$. Hence
$\{d_H(f,f^*)>\epsilon_n\}\subseteq\{d_H(f,f^*)>C_\star\sqrt{t/n}\ \text{or}\ |S|>s_0+C'_\star t/\log n\}=:\mathrm{Bad}_t$,
and $\Pi\{d_H>\epsilon_n\mid D_n\}\le\Pi(\mathrm{Bad}_t\mid D_n)$ for every data set on which the posterior is
defined (under the convention of §5, both sides are read as 1 on $\{p_{\rm ret}<p\}\cup\mathcal N$). Also $e^{-c_\star t}=\exp(-c_\star M\log n/C_\star^2)=n^{-2c_HM}\le n^{-c_HM}$. Therefore
$$\mathfrak E_n\subseteq\{\Pi(\mathrm{Bad}_t\mid D_n)>e^{-c_\star t}\},$$
with the right side read under the convention of §5. On $\{2\le p_{\rm ret}<p\}\setminus\mathcal N$, §5 reads the mass as 1, while (1.1)
uses the actual posterior mass ([DIST]:31,150–152). Step 5 therefore uses the good event of `DIST12.md:61`.

**Step 4 (remainder; L-DES with $q=q_n(M)$).** By Step 0, L-DES applies at this $n$:
- A4 on supports $\le q_n$;
- $n\ge\max\{3,n_B\}$;
- $1\le M\le\sqrt n/\log n$, so $q_n\log(ep/q_n)\le c_2n/L^4$ (L-DES (P));
- $s_0\le q_n$ (L-DES (P$^+$)), so A4 applies to vectors supported on $S_0$. Indeed $s_0\le p$ because
  $S_0\subseteq[p]$, and $s_0\le s<C_q\le C_qM\log n$ because $M\ge1$ and $n\ge3$; so
  $s_0\le\min\{p,\lceil C_qM\log n\rceil\}=q_n$. (The bound $s$ itself may exceed $p$, so "$s\le q_n$" is not claimed.)

On $\mathcal E^+_{\rm des}(q_n)$ (Lemma D-3.1) the following hold:
- $\mathcal D_n$ (L-DES(i));
- (E; $M_E$) and (C; $M_C$) (L-DES(iv)′, unit noise; A2, A6, and A5 through $q_n$ for (C));
- (ND; $c_D,m_n(t)$), because $t\le M\log n$ (L-DES(v)(W); A5 through $q_n$).

So the remainder event of (1.1) is contained in $\mathcal E^+_{\rm des}(q_n)^c$. By L-DES (P$^+$) and $p\le n^A$,
$$P^*\big(\mathcal D_n^c\cup(E;M_E)^c\cup(C;M_C)^c\cup(ND;c_D,m_n(t))^c\big)\le(4p+1)\,e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}.$$

**Step 5 (collect; one joint union bound).** Let $G_t$ and $\mathcal G$ be the events of Lemma D-3.1(c) at this
$(n,t)$ (`DIST12.md:50–63`). The lemma applies, because $n\ge n_0^{\rm A}$ and Step 2 gives
$M_{0\star}\log n\le t\le\sqrt n$.

*Inclusion.* Take a data set in $(\mathcal G\cap\mathcal E^+_{\rm des}(q_n))\setminus\mathcal N$. By Lemma D-3.1(c2) the
posterior is defined, the convention of §5 is not invoked, and $\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-c_\star t}$. By
Step 3, $\Pi\{d_H>\epsilon_n\mid D_n\}\le\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-c_\star t}=n^{-2c_HM}\le n^{-c_HM}$. So the
data set is not in $\mathfrak E_n$. Hence
$$\mathfrak E_n\subseteq\mathcal G^c\cup\mathcal E^+_{\rm des}(q_n)^c\cup\mathcal N.$$

*The design failure is counted once.* By Step 4, $G_t^c\subseteq\mathcal E^+_{\rm des}(q_n)^c$, so
$G_t^c\cup\mathcal E^+_{\rm des}(q_n)^c=\mathcal E^+_{\rm des}(q_n)^c$. By Lemma D-3.1(b) and (c3), then L-DES (P$^+$) with
$p\le n^A$ (as in Step 4),
$$P^*(\mathfrak E_n)\le P^*\big(\mathcal G^c\cup\mathcal E^+_{\rm des}(q_n)^c\big)\le3e^{-c_\star t}+P^*\big(\mathcal E^+_{\rm des}(q_n)^c\big)\le3n^{-2c_HM}+5n^Ae^{-c_2n/L^4}.$$
This is the right side of (1.1) with its remainder replaced by $P^*(\mathcal E^+_{\rm des}(q_n)^c)$. The statement of
(1.1) is not added to $P^*(\mathcal E^+_{\rm des}(q_n)^c)$: that would count the design failure twice.
- ($\alpha$) $3n^{-2c_HM}\le\tfrac12n^{-c_HM}$ iff $n^{c_HM}\ge6$. This holds because $M\ge1$ and $n\ge\lceil6^{1/c_H}\rceil$.
- ($\beta$) $M\log n\le\sqrt n$ gives $n^{-c_HM}=e^{-c_HM\log n}\ge e^{-c_H\sqrt n}$. Also $n\ge n_R(A,L,c_H)$ gives
  $10n^Ae^{-c_2n/L^4}\le e^{-c_H\sqrt n}$. Hence $5n^Ae^{-c_2n/L^4}\le\tfrac12n^{-c_HM}$.

Therefore $P^*(\mathfrak E_n)\le n^{-c_HM}$. The bound holds at each $n\ge n_0(M)$ for every law satisfying A1–A6
at that $n$, with the given constants and with A4–A5 holding on $q_n(M)$ (R-a). ∎

### 6.1 Remark (1): general radii (not part of Thm D)

The same proof with $t:=n\epsilon^2/C_\star^2$ gives
$P^*[\Pi(d_H>\epsilon\mid D_n)>e^{-c_Hn\epsilon^2}]\le e^{-c_Hn\epsilon^2}$ for $M_0\log n/n\le\epsilon^2\le n^{-1/2}$, provided
A4–A5 hold on the window of level $M'=n\epsilon^2/\log n$, namely $\min\{p,\lceil C_qn\epsilon^2\rceil\}$ ([DIST]:261–262;
`ASSEMBLY.md:88–92`). Under the paper's A4–A5, that window is a sparse set with fixed $c$ only if $n\epsilon^2/\log n$
stays bounded. So this form is not claimed in the paper.

### 6.2 Remark (2): the range $M\le\sqrt n/\log n$

In terms of $M$, DIST-1's range $t\le n^{1-\kappa_0}$ at $\kappa_0=\tfrac12$ is $M\le C_\star^2\sqrt n/\log n$, because
$t=M\log n/C_\star^2$. The restriction $M\le\sqrt n/\log n$ is stricter, since $C_\star>1$ (§2.1), and it implies that
range: $t\le M\log n\le\sqrt n$ (Step 2). It is also what gives $q_n\log(ep/q_n)\le c_2n/L^4$ through L-DES (P) in
Step 4, and what makes ($\beta$) of Step 5 work. A smaller $\kappa_0$ would widen the range of $t$ (ceiling $n^{1-\kappa_0}$) and may enlarge $n_{0\star}$ (`X.md` §0
conditions (b), (c), (e), (f) are stated at $t=n^{1-\kappa_0}$).

### 6.3 Remarks (3) and (4): the design event and the constants

(3) Under A4 for single predictors, with probability $\ge1-4p\,e^{-c_1n/L^4}$ no column is constant in the sample. Then
$p_{\rm ret}=p$ and $s_0=|\operatorname{supp}\beta^*|$ (L-DES(i); B1(a), (b)). This is the only place where "removed
predictors" are excluded, and it is a design event.

(4) $c_H=c_\star/(2C_\star^2)$ and $M_0=\max\{1,C_\star^2M_{0\star}\}$ are the constants of the (A4) route of
`ASSEMBLY.md` §1 (l.52–58; [DIST]:264–266): the **formulas** are those of that route, evaluated at the new energy
budgets $(M_E,M_C)=(2\bar\kappa,16\bar\kappa/c_\psi)$ in place of $(2s^2\bar b^2,2s\bar b^2)$. [DIST] Thm A(i) states the same
display with its final reader constants, which also cover the sentence without (A4) (`ASSEMBLY.md:100–106, 192–195`)
and are evaluated at the old budgets. No ordering between the reader's constants and $(c_H,M_0,n_0^{\rm A})$ is
claimed (v1.1: the two are evaluated at different budgets). The size constant $C_1=\max\{C'_\star/C_\star^2,\ \dots\}$ belongs to Thm A(ii) and
is not needed here. The dependence of $M_0$ on $(s,A,\bar\kappa,c_\psi)$ is not made explicit beyond the orientation bound in
§3.3 ([DIST]:267, Remark (5)).

### 6.4 Cross-check against [DIST] Theorem A(i)

[DIST] Theorem A(i) ([DIST]:185–189) gives the display of Thm D with its final reader constants (§6.3 (4)), for
all $n$ and $M$ above its own thresholds with $M\le\sqrt n/\log n$. Its hypothesis is that (A1)–(A5) hold with the window $q_n$ of this $M$. Lemma D-1.1
and Lemma D-1.2 turn the paper's A1–A5 **and the old A6** ($b_j\le\bar b$, which is [DIST] (A5)) into exactly that hypothesis for $n\ge\max\{n_{C_qM+1},n_M\}$. So Thm A(i),
restricted to one fixed $M$, also proves Thm D **for laws with bounded effects**, with its constants in place of $(c_H,M_0)$. Under LOCK v1.1 this
covers only that sub-class of A6 (the laws with $b_j\le\bar b$, for which one may take $\bar\kappa=s^2\bar b^2$, or any $\bar\kappa>0$ if $s=0$), with the reader's own constants and thresholds; for the other laws
allowed by the new A6 the cross-check is not available, and the proof is the forward assembly above. Thm D only asserts that
such constants exist. Our proof uses the (A4) route of `ASSEMBLY.md:46–86`, with the shared-lemma IDs in place of the
bridge names and the joint event bound of §6 Step 5, so that the paper's proof depends on DIST-1 plus the shared
lemmas only.

## 7. D-5 (optional remark): almost-sure convergence

Assume that all $D_n$, $n\ge1$, are defined on one probability space $(\Omega',\mathcal F,P^*)$ (for example, the first $n$
rows of one i.i.d. sequence; a triangular array needs such a coupling). Fix $M\ge M_0$ with $c_HM>1$. Then
$\sum_{n\ge n_0(M)}P^*(\mathfrak E_n)\le\sum_nn^{-c_HM}<\infty$. By Borel–Cantelli, $P^*$-a.s. only finitely many
$\mathfrak E_n$ occur, so $\Pi\{d_H(f,f^*)>\epsilon_n\mid D_n\}\le n^{-c_HM}\to0$ for all large $n$. Since $\epsilon_n\to0$,
the posterior contracts a.s. at the rate $\epsilon_n$. The supplement may state this as Thm D note 3. No coupling is
assumed in Thm D itself.

## 8. Lean annotation (per step; `LEAN_PLAN.md` §2 tiers)

| Step | Content | Tier | Axioms / external |
|---|---|---|---|
| §3.2 D-1.1, D-1.2 | ceiling bound; monotonicity of $\sqrt u/\log u$ | 1 | none (`Real.log` monotonicity, derivative sign) |
| §3.3 | constant bookkeeping | 1 | none |
| §4 D-2(1) | window arithmetic (= L-DES(v)(W), B2(d)) | 1 | none |
| §4 D-2(2) | (H-id) | 1 | none (linear algebra) |
| §5 D-3.1 | (a) by L-DES; (b) null affine line, Fubini; (c) event algebra and a union bound on the DIST-1 good event | 2 for (b); 1 for (a), (c) given L-DES and the DIST-1 good-event interface | Gaussian density on ℝⁿ; `MeasureTheory.Measure.addHaar` of a proper subspace is 0 |
| §6 Steps 1–5 | assembly | 1 | Given L-SCALE (tier 1), L-DES (tier 3, P3) and the tier-3 DIST-1 good-event lemma (`DIST12.md` §D.4, Lemma D-3.1(c)). At each $(n,t)$ in the range of that lemma, the failure probabilities for $\mathcal T_{1,t}^c$, $\mathcal I_t^c$ and $G_t\cap\mathcal H_t^c$ are at most $e^{-t}$, $2e^{-t}$ and $2e^{-t/2}$, respectively. On $G_t\cap\mathcal T_{1,t}\cap\mathcal I_t\cap\mathcal H_t$, the ordinary posterior gives $\mathrm{Bad}_t$ mass at most $e^{-t/2}$. |
| DIST-1 (cited) | Lemmas H, T, X | 3 | H: G1(a) (Gaussian affinity). T: class count and Prop. R derived in Lean from Cantelli, Hoeffding (Mathlib) and Sauer–Shelah (P5 is removed, `LEAN_PLAN.md` §2; any fallback axiom needs council review). X: G1(b) (F4), P1 (Cochran), P2 (χ² tails), P4 (real-shape Gamma/inverse-gamma tails) and the locked [P1] T01 identities |
| §7 | Borel–Cantelli | 1 | `MeasureTheory.measure_limsup_eq_zero` |

## 9. Lead's Sol line check of the KEY steps

Requested from a fresh gpt-6.2-sol seat (cross-family; Fable led W3-DIST, [MPP] §4 Risks). Scope:
- D-1: §3, including the crosswalk, Lemmas D-1.1 and D-1.2, and the constants.
- D-2: §4 (1)–(4) against the cited lines.
- D-3: §5.
- The forward assembly §6.
- The three fidelity points: T-31 (data-free $b$ in `X.md` §4), T-33 (`X.md:123`), and the T5 carrier diff (§2.3).

Record: `council/LINECHECK_sol.md` (gpt-6.2-sol high, 2026-11-28): VERIFIED-WITH-AMENDMENTS, 12 findings (0 FATAL,
0 MAJOR, 12 MINOR), all fixed in v0.2 (`council/RESPONSE_v02.md`). Item 9 (L-SIZE-E E2(ii), for Thm S) VERIFIED.

## 10. Transcription checklist pass ([TC])

| ID | Verdict | Where |
|---|---|---|
| T-1 | ✓ clipped window $\min\{p,s_0+m\}\le q_n$; never $s_0+m\le q_n$ | §4 (1); L-DES §5 |
| T-2 | ✓ $\bar\varepsilon^2$ via (H-id) and $\mathcal I_t$ | §4 (2); L-HELL §3 |
| T-3 | ✓ $n_0(M)$ | §3.3, §4 (3) |
| T-4 | N/A (selection only; Thm D covers $s_0=0$) | — |
| T-5 | ✓ deterministic $(\alpha^*,\sigma_*)$; design events are $\sigma(x)$-measurable | §6 Step 1; L-SCALE §5; L-DES §5 |
| T-6 – T-9 | N/A (selection / misspecification) | — |
| T-10 | ✓ $p$ raw, $p_{\rm ret}=p$ on $\mathcal E_1$; domain $p_{\rm ret}\ge2$, $y$ non-constant; $\{p_{\rm ret}<p\}$ charged once to design failure, constant $y$ null | §5 D-3.1(a)–(c), §6 Step 5 |
| T-11 | N/A (selection units) | — |
| T-12 | ✓ $d_H^2=1-\int\sqrt{fg}$ = SL's$/2$; $e^{-c_\star t}=n^{-2c_HM}$ at $t=M\log n/C_\star^2$, i.e. SL's $e^{-c\,n\epsilon_n^2}$ becomes $n^{-cM}$ | §0, §6 Step 3; L-HELL §5 |
| T-13 | N/A | — |
| T-14 | ✓ $c_H,M_0$ depend on $(s,A,c_\psi,\bar\kappa)$ only, with $a_0=b_0=0.01$ inside Lemma X | §3.3 |
| T-15 – T-16 | N/A (Thm M) | — |
| T-17 | ✓ "high-dimensional" only ($p\le n^A$) | whole file |
| T-18 | ✓ status DEFINITIVE v1.0 after council R1; stale headers reconciled in `STATUS.md`, not in frozen files | header; `STATUS.md` |
| T-19 – T-22 | N/A | — |
| T-23 | ✓ onset $n_{C_qM+1}$ via $\lceil C_qM\log n\rceil\le(C_qM+1)\log n$, $n\ge3$ | Lemma D-1.1 |
| T-24 | N/A (S-4) | — |
| T-25 | ✓ crosswalk; $L=K$; the $\bar b$ and $s$ clashes in X.md; the new A6 has no [DIST] label (v1.1) | §3.1 |
| T-26 | ✓ onset at $c=C_qM+1$; $\sqrt n/\log n\ge M$ via $n_M$; onsets kept apart from constants | §3.2, §3.3 |
| T-27 – T-29 | N/A | — |
| T-30 | ✓ IG rate $b_0s_y^2$ on the response scale, $b_0$ on the standardised scale ([DIST]:36–37); $Q_S$ standardised ([MPP] §1 scale convention); Lemma X works with $b=b_0s_y^2$ and handles it on $\mathcal B_n$ | §2; T-31 row |
| T-31 | ✓ (Sol line check §6: VERIFIED-WITH-AMENDMENTS; the identity passes; LC-11 applied) $E[m_b/f_0]=1$ is used only at the data-free $b_-=b_0\sigma^2/2$ (`X.md:143`, `lem:num`); the numerator-to-posterior comparison uses the sandwich $b_-\le b\le b_+$ on $\mathcal B_n$ (`X.md:94`, 146, 229). The data-dependent $b=b_0s_y^2$ also enters the score ratios (`X.md:103–106, 124`) and the conditional law of $v$ (`X.md:164–166`); `lem:num` is never applied at it | §9 |
| T-32 | N/A | — |
| T-33 | ✓ $S\cup S_0$ ("possibly $\notin\Omega$") enters only through its score $\ell$ | §4 (1) |
| T-34 | N/A | — |

## 11. Numerical evidence (not a proof step)

TH_PREP §4b on main (`Theory_work/Dept/prep/TH_PREP.md` @ `c3892758`, l.301–309; Engineering TH-CHECKS P2, 13,600
fits) found $d_H<\sqrt{s_0\log p/n}$ in all 136 settings, failed fits included. The median $d_H/\epsilon$ was
0.10–0.56. The size cap never bound (E5). Caveats: the radius there is $\sqrt{s_0\log p/n}$, not $\epsilon_n$; the
view was list-only (within-model spread ignored); and on S2 the check is weak ($\epsilon=0.83$). This is consistent
with Thm D and is not used in the proof.

## 12. Open items

None. Council R1 passed (`council/TRIAGE_R1.md`, `council/RESPONSE_R1.md`); the Sol line check is closed (§9). Every
step is written here or cited at a checked sha.

Check record (owner rule, 2026-11-28): the R1 fixes were re-scored FIX-ONLY by the same council seats. D-R2: Opus 9.4/9.2, Sol 9.7/9.5, Neon 9.7/9.6; R1 items 4/4 RESOLVED; one blocker, SOL-R2-1 (a check-record text in `shared/L-SIZE.md` and `STATUS.md`), fixed (`council/TRIAGE_R2.md`, `council/RESPONSE_R2.md`). D-R3: Opus 9.4/9.3, Sol 9.7/9.5, Neon 9.7/9.7; 2/2 RESOLVED; 0 blocking (`council/TRIAGE_R3.md`). Manager ruling PASS. This replaces "no R2" in the status line; no statement, bound, constant or proof step changed after v0.2.
