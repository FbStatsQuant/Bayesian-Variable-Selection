# Pod 2 pre-check of `PLAN.md` (R0, R1, R2, Z1(vi), Z3)

Independent pre-checker (Fable 5.2, non-author), 2026-12-09. Read: `CONTEXT.md`, `PLAN.md`, `04_main_results.tex`
(Thm 1, Thm 2, Cor 1, Cor 2(i), `eq:csel`), `03_assumptions.tex`, `B2_result_remarks.tex`, `B_assumptions.tex`
195–290, `A1_thm1.tex`, `A2_thm2.tex`, `A0e_design.tex`, `A0t_tools.tex`, and Lean `ThmS/Design.lean`,
`Dist/Dist1.lean` (statement of `dist1_good`), `Design/B2.lean` (`gram_floor_one`), `Design/BR.lean`
(`DesConclusions`, `ldes_window`), `ThmS/FD/Defs.lean` (`FDClass`, `msharp`). Every inequality of §6.1–6.7 was
re-derived by hand. Nothing was built or run.

## Verdicts

| Item | Verdict | Issues |
|---|---|---|
| R0 F1 | SOUND-WITH-FIXES | I1, I2 |
| R0 F2 | SOUND | note N1 |
| R0 F3 (§6.1, §6.2) | SOUND | note N2 |
| R1 (§6.3) | SOUND-WITH-FIXES | I3, I4 (presentation only; no failing inequality found) |
| R2 (§6.4–6.6) | SOUND-WITH-FIXES | I2, I5, I6 |
| Z1 incl. (vi) (§6.7) | SOUND-WITH-FIXES | I5, I7, I8 |
| Z3 | SOUND | note N3 |

No item is UNSOUND. No frozen sentence becomes false (table at the end).

## Issues

**I1. F1 and the frame's standing conditions (PLAN 118–123).** `A0t:ridgefit` needs $D\ne\emptyset$ and a floor
on $D$; the bound $\lVert\theta^*\rVert^2\le n\mathsf B/g_0$ needs the floor on $S_0$, i.e. $1\le s_0\le\min(q,p)$;
F3 needs $S_0\in\Omega$, i.e. $s_0\le K$. The frame lists $s_0\le K$ but not $s_0\le q$, and R1's hypothesis
"$q=p$ or $2^{-q}\le e^{-8t}$" does not state it. It is implied ($q<p$ gives $q\ge8t/\log2\ge\bar s$ for
$t\ge M_X\log n$), so nothing fails, but the lemma as worded has a gap.
*Fix:* add "$s_0\le\min(q,K)$" to the frame; treat $D=\emptyset$ (only $s_0=0$) in one clause:
$Q_\emptyset=\lVert y\rVert^2=\lVert e\rVert^2$, $\rho=0$, $D_\emptyset=1$, no $h$.

**I2. $h$ is random (PLAN 122, 174, 177–178, §6.4, §6.5).** $h=(1+1/g_0)\lVert y\rVert^2/(n+1)$ depends on $e$.
§6.5 takes an expectation of a bound that contains $e^{h}$ ("per size $2e^h(j+1)^{s_0}q_n^j$") and §6.4 ends with
"$e^{3h}n^{-2}$" as if deterministic. As written the step $E_e[\mathbf 1_H\,e^{h}e^{\chi^2_J/2}\mathbf 1\{\chi^2_J\le\tau_j\}]
\le e^{h}(e\mathsf B_A\log n)^{j/2}$ is not an inequality between numbers.
*Fix:* on $H_x$ (F2), $\lVert y\rVert^2\le3(\mathsf B+1)N$, so $h\le\bar h:=3(\mathsf B+1)(1+1/g_0)$; write $\bar h$
everywhere, and require $\upsilon_n\le2$ in the list of thresholds so that $e^{\upsilon_nh/2}\le e^{\bar h}$.
*Consequence to record:* $C_{\rm FD}$, hence $C_E$, gets the factor $e^{3\bar h}$ with $\bar h$ of order
$(\bar\kappa+1)(1+8/c_\psi)$ (the present proof has $\eta_n\lVert y\rVert^2=O(1/n)$ from the strong floor). This is
inside the printed dependence $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ and remark 1 on Thm 2 ("existence
constant") stays true. $C_{\rm FD}$ no longer depends on $\varphi_0$; a smaller set of dependences is allowed.

**I3. R1: the cover of $\mathcal U_t$ by (a)–(d) must be stated in order (PLAN 144–150).** (c) and (d) carry
"$\frac12\le v\le2$" / "$v\le2$"; a draw of $\mathcal U_t$ with $k\le q$ and $v>2$ is in neither. The cover is
correct only read sequentially: $k>q$ → (a); else $|v-1|>50u$ → (b); else $v\in[\frac12,\frac32]$ (needs
$50u\le\frac12$) and, because $C_X\ge50$, the draw is in $\mathcal U_t$ through the size or the mean clause → (c)
or (d). Also (d) needs $|T|\le q+s_0$ for the noise event, true only because $k\le q$ at that point.
*Fix:* one sentence with this order; say that the $v$-clause of $\mathcal U_t$ (threshold $C_X u$) is contained in
(b) (threshold $50u$) because $C_X\ge50$.

**I4. R1: constants and thresholds to be written out (PLAN 141–155, §6.2, §6.3).** All are in the constants only
and free of $t$ (checked), but the plan leaves them scattered. Needed list:
$M_X:=\max\{16,\ 2[(A+2)\bar s+\tfrac12],\ 2\log(2^{\bar s+1}C_{\rm den})\}$ (gives $\mathsf D_n\le e^t$,
$(2\bar s+1)\log n\le3t$, $M_{0\star}\ge16$); $n_X\ge\max\{10^8,2\bar s\}$ with: the $b$-bounds of F2 at $x=2\sqrt n$;
$C_w\sqrt n+\bar s\le n/2-1$ ($d_T\ge n/2$); $2C'_wn^{-1/4}\log n\le4$; $C_m\log n\le\sqrt n$.
$M_X$ now depends on $g_0$ (through $C_{\rm den}$) and $n_X$ on $C_w$; order of definition
$H\to C_X\to C_\star\to C_w:=C_qC_\star^2+1\to n_X$ (no circularity: $C_X$ is a function of $A$ alone).
The sentence of `A1:sec:const` "$M_{\rm ct},n_{\rm ct}$ nondecreasing in $\bar s$" must be kept true: define $n_X$
as the least integer from which the conditions hold for every $\bar s'\le\bar s$. In §6.3(c) the "$+\bar s$" in
$R^2$ is not needed ($T=S$ there): $R^2\le(3A+5)k\log n+6t\le(3A+5.2)k\log n$.

**I5. (vi) in its first form is not a statement of the frozen Lean (PLAN 73–74, 81, 169–171; §3.1).**
`gram_floor_one` (`Design/B2.lean` 342–346) concludes only $c_\psi/4\le\lambda_{\min}(G_T)$ from
$c_\psi/n\le\lambda_{\min}(\Gamma_T)$; the quadratic-form inequality
$u^\top G_Tu\ge\frac n2(\Theta_Tu)^\top\Gamma_T(\Theta_Tu)$ is the internal step `hS` (l. 423), not exported;
`DesConclusions` has (iii) as a floor only. So adding the first form to the statement of `lem:B-des` in the
zero-Lean commit contradicts §3.1 ("no statement of a Lean-proved lemma becomes stronger").
The first form is exactly what R2 needs: with the second form alone,
$\lVert(I-P_S)\mu\rVert^2\ge\frac n4\varphi^2\theta_j^{*2}\ge\frac n8\varphi^2b_j^2\ge c\log n$ (not $4c\log n$), and
then $\sqrt{V_S}\ge\sqrt{c\log n}-\sqrt{4C_*\log n}$, which is not $\ge\sqrt{c\log n}$-order for $c$ just above
$4C_*$: the fit step fails.
*Fix:* Commit 1 states (vi) as $\lambda_{\min}(G_T)\ge\frac n4\lambda_{\min}(\Gamma_T)$ only (this is
`gram_floor_one` at $c_\psi:=n\lambda_{\min}(\Gamma_T)$ when it is positive, trivial when it is $0$; enough for
(F$_\lambda$)); the first form is added with R2 and listed in R2's Lean hand-off (a 15-line re-export of `hS`).

**I6. R2: items to make explicit (PLAN 167–179, §6.4–6.6).** (i) Thresholds: $c\log n\le2n$ (for
$\log(1+x)\ge x/2$), $a_D\in[N/2,2n]$, $\upsilon_n\le2$, $e^{2\epsilon_n}\le4$, $q_n\le\frac12$, $2\sqrt{n+1}\le n$;
all in $(s_0,A,M,g_0,c)$. (ii) $\chi^2_J\sim\chi^2_j$ exactly needs $X_D$ of full column rank, i.e. $|D|\le q$:
true only after the split off of $\mathcal L$; say so. (iii) The superset sums run over $j\le q-s_0$ and over
$D\subseteq[p]$ inside $\Omega$ or not (as now). (iv) §6.4 total: the exponent is $-3k(A+1)-8$, so "$\le n^{-2}$"
is true with room; the $32[k(A+1)+2]$ branch is used with slack 4, the $4C_*$ branch without slack. (v) (SIG)
must be stated with "$|S\cup S_0|\le q$" and Part B must keep the size check $s_0+j_0\le C_q\log n$.

**I7. Pre-existing gap that Commit 1 leaves open (PLAN 84–86, §3.1).** Paper: $m^\sharp_n$ of `A2:weights`(d).
Lean: `msharp := mcut n p s0 (capK n p) 0` $=m_n(0)\ge m^\sharp_n$ (at $m=m_n(0)<K$,
$R_m\le\binom p{s_0}(2p)^{-s_0}(n+1)^{-(s_0+2)/2}\le n^{-(s_0+2)/2}$). So the paper's class $\mathcal X_n(p)$ is
larger than Lean's `FDClass` and `A2:FD` is stated on more designs than Lean's fixed-design theorem. Z1 does not
create this and its own Part B is at or below `design_step` ((E) $2\bar\kappa$, (F$_\lambda$) $(n-1)(\varphi/2)^2$,
(F$_w$) to $m^\sharp_n\le$ `msharp`, same probability bound). But Z2 is planned "only if R2 is not approved", and
R2 lands after Commit 1 with Lean rework.
*Fix:* take Z2 in Commit 1 unconditionally (zero-Lean, closes the gap); R2 deletes the cutoff later.

**I8. `A2:sampvar` (PLAN 75, §4 row).** "Statement verbatim; one sentence added" is a contradiction in terms, and
I did not find a generic one-variable upper-tail lemma exported in Lean (`E0_prob_sample`, `Design/BR.lean` 176,
is the $\mathcal E_0$ instance; `B1a_col` is per column). *Fix:* put the generic sentence in the proof of
`A2:sampvar` (or a remark), keep its statement verbatim; (P$^+$) cites the proof line. §6.7 itself is correct:
$\exp(-\lambda n/3+16n\lambda^2L^4)$ at $\lambda=1/(96L^4)$ is $e^{-n/(576L^4)}$, and $\frac43n\le2(n-1)$ iff $n\ge3$.

## Notes (verified, no change required)

**N1. F2.** Union bound: $2e^{-x}+e^{-x}\sum_{k\ge1}e^{-k}=2.582\,e^{-x}\le3e^{-x}$, any $x>0$; needs $p\le n^A$,
$\log n\ge1$; rank $P_T\in[1,|T|]$ and monotonicity in the degrees of freedom (`A2:chisq`(a)). Lower bound on $b$
through $\lVert y\rVert^2\ge W_{S_0}$ needs no cross term and uses $T=S_0$, which is in the family. "$q\le C_wx$" is
not used by the $b$-bounds (it is used in R1 for $d_T\ge n/2$).

**N2. F3.** §6.1: the cancellation against $\mathsf C_n(c)$ is right ($N/2+h_0=\nu$); $x^\nu e^{-x}\le\nu^\nu e^{-\nu}$;
$\Gamma(\nu)\ge e^{-1/2}\nu^{\nu-1/2}e^{-\nu}$ by the stated second-order bound on $[\nu,\nu+\sqrt\nu]$; $\nu\le n$.
Holds for every $y$. §6.2: the posterior is $\propto w\,N_N(y;X_S\theta,vI)K_{b,S}$ with $\mathrm{IG}(h_0,b)$ (the
factor $v^{-1/2}$ from the direction $\mathbf 1$; Jacobians free of $S$); both envelope directions are right;
Tonelli applies: integrand $\ge0$, $G$ Borel in $y$, $\mathcal U_t$ defined through $(\mu,s_0)$ only, $K_{b_-,S}$
free of $y$; the point $y=0$ (no defined posterior) has $b=0<b_-$, so it is outside $G$. Needs $S_0\in\Omega$.

**N3. Z3.** The present `prop:B-contract` is more general than `dist1_good` (lost columns, any $q$, general
$(\mathsf B,\mathsf B',c_D)$); the merged proof is the instance $G=\mathcal E^+$, on which Lean's five interface
conditions hold (`ldes_window`). Nothing becomes stronger. $\mathcal E^+$ is Borel (closed conditions), not open;
the open set is $\{p_{\rm ret}=p\}$. Proof constants already differ from Lean's and stay so: paper
$C_T=4[34(A+7)+8]$, $M_{\rm ct}=M_X$, $n_{\rm ct}=n_X$; Lean $C_T=4(34(A+9)+2)$, `max M0 (2s)`, `max nX 1600`.
The theorem's constants are existential in Lean, so this is harmless; the one-layer rewrite should not claim Lean's
values.

**N4. R1, line by line.** (a) `A0t:weights`(a) at $m=q$; empty if $q=p$ or $q\ge K$. (b) $d_T=N-\operatorname{rank}P_T$;
$|W_T/d_T-1|\le u(4\sqrt2+2C'_wn^{-1/4}\log n)\le10u$; $(1+10u)/(1+50u)\le1-20u$ iff $u\le1/50$;
$(1-10u)/(1-50u)\ge1+40u$ always; lower tail at $x=8t$ needs $d\ge0.08n$; upper tail $8ud+32u^2d\le40ud$. One-sided
tests, correct tails. (c) mixture covariance $v(I-\mathsf M_S)^{-1}$, eigenvalues $\ge\frac12c_Dn$ on
$\operatorname{col}X_S$ of dimension $k$ (floor on $S$, $k\le q$); density times ball volume
$(R^2/(c_Dn))^{k/2}/\Gamma(\frac k2+1)$; $k>32t/\log n$ gives $n^{-k/4}<e^{-8t}$; all $\theta$ are in the set, so
integrating $\theta$ out is legitimate. (d) $H=35(3A+5)+6$; Gaussian tail $e^{-32t/(2v)}$, $v\le2$. Sum
$\mathsf D_n(1+3\cdot2)e^{-8t}\le7e^{-7t}$; $3e^{-2t}+7e^{-6.5t}\le2e^{-t/2}$. Uniform in
$M_X\log n\le t\le\sqrt n$. Edge cases: $s_0=0$ ($T=S$, $\mathsf D_n=2C_{\rm den}\sqrt n$), $q=p$, $K$ binding,
$S=\emptyset$: all pass. Theorem level: $2^{-q}\le e^{-(2s(A+2)+8)t}$; $2s+33M/C_\star^2\le C_qM$.
The conclusion of `lem:B-aux-core` (display, $\mathcal U_t$, $j_t$, $e^{-t/2}$, $2e^{-t/2}$) is unchanged; its
hypotheses and the values of $C_X,M_X,n_X$ change. No consumer outside `A1_thm1.tex` (grep).

**N5. R2, line by line.** (SIG): $\tilde u_j=\beta^*_j\operatorname{sd}(x_j)$, $\frac n2\varphi^2b_j^2\ge\frac{C_\beta^2}4\log n=4c\log n$.
Noise: $(3A+5)(k+j_0)+3\le4C_*(k,A)$ (e.g. $k=A=1$: $43\le99.3$). Fit: $\nu/a_D\le3$, $n^{-c/8}$. Supersets:
determinant $[c_D(n+1)]^{-j/2}$ from the weak floor on $D$, `A2:chisq`(b) at dimension $j$, rate $r_n$ at $j=1$;
(C.7) exponent $\frac{j_0+1}2\ge s_0(A+\frac12)+1$ unchanged. Sizes: $2^{s_0-q}\mathsf D_n\le Cn^{-7.5}$; empty if
$q=p$. $C_{\rm sel}$, $c_0$ (both branches), $C_q$, $j_0$, $C_*$ are used verbatim and suffice.

## Frozen sentences

| Sentence | After the plan |
|---|---|
| $c_H=1/(4C_\star^2)$, $C_1=33/C_\star^2$, $C_1=132c_H$, $C_1\le33$ (`B_assumptions` 209–210) | true: $c_\star=\frac12$, $C'_\star=33$ ($j_t\le33t/\log n$), $C_\star^2=C_X^2+C_X/2+1\ge1$ |
| $M_{0\star}\ge16$, $C_1M\ge528$, $c_HM\ge4$ (211–212) | true if $M_X\ge16$ is kept in the maximum (I4) |
| $C_1$ depends on $(s,A,c_\psi,\bar\kappa)$ only, by `A1:sec:const` (210) | true ($C_\star$ is a function of $A$); keep both labels |
| Thm 1 remark 2: one window $\min\{p,\lceil C_qM\log n\rceil\}$; $n_0(M)$ = $M\log n\le\sqrt n$ + constants-only conditions, among them $n\ge3$, $n\ge2s$ | true: R1 uses A4–A5 on $q_n(M)$ only; thresholds free of $t$; keep $2s$ in $n_0^{\rm A}$ |
| Thm 1 statement: $c_H,M_0,C_1$ in $(s,A,L,c_\psi,\bar\kappa)$ | true ($M_0$ now through $C_{\rm den}(\bar\kappa,c_\psi)$) |
| Thm 2 statement and remark 1: $C_E,n_E$ in $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$; $K_\varepsilon=C_E/\varepsilon$ | true (I2 records the new $c_\psi$-dependence); (M) kept |
| Thm 2 remark 4 (rate lower bound), remark 2 ($C_{\rm sel}\ge45.25$), Cor 1 | untouched |

## Not checked

Page, line and Lean-size estimates; Z2, Z4–Z6, R3 and §4 beyond a grep of the labels to be removed (no consumer
outside `A1`/`A2` except those §4 lists); `SCOUT_*`, `LEAN_MAP.md`; `lem:B-hell`; `ThmD/Proof.lean`; whether Lean
exports a generic one-variable sample-variance tail (I8).
