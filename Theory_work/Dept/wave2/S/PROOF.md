# Thm S and Cor S1 — selection consistency (Wave 2, Lead-S)

**Status: PROMISING until the council N7-R2 PASS and the Manager's approval are recorded in the final status line of §8, DEFINITIVE thereafter.** Check coverage, by commit:
(1) council R1 (Opus 9.0, Sol 9.3, Neon 9.3, zero blockers) reviewed `b1527ade` = PROOF@0.2, and the Manager approved the route on 2026-11-28;
(2) the adopted R1 fixes (`b1527ade`→`437296c2`) were checked by the OPUS-1 Sol delta check of `5da5aea7`→`437296c2` (`LINECHECK_SOL_DELTA.md`: 25 VERIFIED, 6 VERIFIED-WITH-AMENDMENTS, 0 ERROR), and its amendments were applied at `6ebf8b7b`. No council scored this text before N7-R2: the range `b1527ade`→`6ebf8b7b` is the scope of council N7-R2 part (B);
(3) Step 6 = [LS] note (7) (`6ebf8b7b`→`94331e65`): its own Sol line check reviewed `6ebf8b7b`→`1a104165` (`LINECHECK_SOL_NOTE7.md`: 18 VERIFIED, 4 VERIFIED-WITH-AMENDMENTS, 0 ERROR), its amendments were applied at `94331e65`, and council N7-R1 reviewed `94331e65` (Opus 9.2, Sol 9.7, Neon 9.5, zero blockers);
(4) the status edits made after `94331e65` are the scope of council N7-R2 part (A). Its reviewed head, its scores and the Manager's ruling are recorded in the final status line of §8 when the round closes.
Records in §8 and `STATUS.md`.
**LOCK v1.1 edit (Lead-K, 2026-12-01; new A6 = bounded signal-to-noise ratio, $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma_*^2$).** In this
proof $\bar b$ is no longer an assumed constant: $\bar b:=\sqrt{\bar\kappa}/\varphi$, and $b_j\le\bar b$ for every $j$ follows from the new A6 and
A7′(a) (`Dept/a6_snr/BRIDGE.md` Lemma BS; L-FLOOR Step 2 (ii)). So $M_E=2s^2\bar b^2=2s^2\bar\kappa/\varphi^2$, and every dependence list
"$\bar b$" below reads "$\bar\kappa$" (with $\varphi$, which was already in the lists). The edits are: the note (5) quote, the L-FLOOR row of the
consumed table, the "Not consumed" note, Step 1 (constants $\kappa$), the dependence lists in the Route, Steps 3, 4, 6 and the T-14 row, and the
T-25 row. No step of the argument changes (change table: `Dept/a6_snr/CHANGES.md`). Check record for this edit: §8, last bullet.
**Version:** PROOF@0.4, 2026-11-28 (0.1 = 5da5aea7; 0.2 = b1527ade; 0.3 = 437296c2, with the delta-check amendments at 6ebf8b7b; 0.4 = Step 6 as reviewed by N7-R1 at 94331e65, plus the status edits ruled after N7-R1). **Base:** LOCK v1.0.1 = `dept/theory` f47c99eb
(`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` = [LS]; plan `MASTER_PROOF_PLAN.md` = [MPP] §2; checklist
`TRANSCRIPTION_CHECKLIST.md` = [TC]). Paths relative to `Theory_work/`. Shas: first 16 hex of the LF-normalised sha-256.

## Locked mathematical statements ([LS] §2, v1.0.1; the note (5) constant list as at LOCK v1.1), followed by an abridgment of note (5)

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
> Note (5) [abridged to its claim; full text [LS] l.283–296 at LOCK v1.1]: for every $\varepsilon>0$ there are $K_\varepsilon$ and $n'_\varepsilon$, depending only on
> $\varepsilon$ and $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$, such that
> part (a): $P^*\{1-\Pi(S\supseteq J_n\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$ for every
> $n\ge n^{(a)}_\varepsilon:=\max\{n_{C_q+1},\,n'_\varepsilon\}$;
> part (b): $P^*\{1-\Pi(S_0\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$ for every
> $n\ge n^{(b)}_\varepsilon:=\max\{n_{C_q+1},\,n_\beta,\,n'_\varepsilon\}$. The limit $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\to1$ is along $n\ge n_\beta$.

> **Cor S1.** **(math)** Assume A1–A6 with $1\le s_0\le s$, and A7′(a). If $b_{\min}\ge\underline b$ for a fixed $\underline b>0$ (a
> **standardised** lower bound; a fixed raw effect with $\operatorname{sd}(x_j)\to0$ can be undetectable), the conclusions of
> Thm S(b) hold. (Apply Thm S(b) with $C_\beta:=C_{\rm sel}+1$. Since $\log(p\sqrt n)\le(A+\tfrac12)\log n$, A7′(b) then holds at
> every $n\ge3$ with $C_\beta\sqrt{(A+\tfrac12)\log n/n}\le\varphi\,\underline b$, so here $n_\beta\le n^*(\underline b,\varphi,A,s)$.)

What is proved below: Thm S(a), (b) **in the note (5) form** (which implies the $O_P$ statements), Cor S1, and, for (b) only,
the **note (7) expectation form** (Step 6). Notes (1)–(4), (6) are checked in §6.

> Note (7) [LS] l.299–301 at LOCK v1.1: "Target for DEFINITIVE, not for Criterion 2: the expectation form $E^*\{1-\Pi(S_0\mid D_n)\}=O(r_n)$ in
> (b), via `W3-POST2/lemmas/C_expectation.md` case (i) and the per-$n$ bound $E\delta_n\le Cr_n+P(\mathcal A_n^c)$. It needs its own
> line check (Fable memo 4.3). It is not claimed for (a)."

## Consumes

| ID@version | file | check status | exact statement used |
|---|---|---|---|
| L-SCORE@1.0 | `Dept/wave2/shared/L-SCORE.md` | owner Lead-S; status per the final status line of §8; algebra on the checked P1/P3 spans and W3-DIST:B2@1.0.3; Sol line check VERIFIED | (1)(e): $\pi(\cdot\mid D_n)$ depends on the data only through $(X,y)$; unchanged by $y^r\mapsto(y^r-a\mathbf1)/\sigma$ (deterministic $a$, $\sigma>0$) and by replacing $X^r$ with $X$ |
| L-FLOOR@1.0 (B3′) | `Dept/wave2/shared/L-FLOOR.md` | status per the final status line of §8; S-3′ Sol line check VERIFIED-WITH-AMENDMENTS (applied) | items (o)–(vii) under (H$_n$), quoted in Step 1 (LOCK v1.1: L-FLOOR as edited for the new A6, $\bar b:=\sqrt{\bar\kappa}/\varphi$; items unchanged) |
| L-T03♯@1.0 | `Dept/wave2/shared/L-T03sharp.md` | citation file, status per the final status line of §8; sources PROVED-CHECKED (`claims.tsv:344`, `:477-481`) | conclusions (iv) (no beta-min) and (i) (under BM) along R1 sequences |
| L-RAND@1.0 | `Dept/wave2/shared/L-RAND.md` | status per the final status line of §8; KEY for this proof; Sol line check VERIFIED (Steps 1–3) | (U): for every $\eta>0$, common $K_\eta,N_\eta$ depending only on $(\eta,s_0,A,\kappa)$ give $P_e(Z^{\rm(iv)}>K_\eta r_n)\le\eta$ throughout $\mathcal X_n$ and $P_e(Z^{\rm(i)}>K_\eta r_n)\le\eta$ throughout $\mathcal X_n^{\rm BM}$ for every $n\ge N_\eta$ |
| L-POST@1.0 | `Dept/wave2/shared/L-POST.md` | status per the final status line of §8; restates C-PACK:SL0@1.0.1 (`claims.tsv:71` PROVED-CHECKED); Sol line check VERIFIED | 1 (PIP bound), 2 ($\pi(S_0)>\frac12\Rightarrow$ HPM = MPM = $S_0$), 4 ($1-\mathrm{PIP}_j\le\pi(S\not\supseteq J)$) |
| W2-APP:POST@1.0.7 | `Wave2/W2-APP/lemmas/L1_POST.md:58-66` @ 38d0d65010d1c3cc | PROVED-CHECKED, `claims.tsv:153`, council R3 | step (5): completes exceptional rows to a deterministic sequence, deduces a uniform conditional tail bound by contradiction, and integrates over the design. Used as the proof argument of L-RAND(U). |
| W3-POST2:C@1.0.7 (Prop. ER) | `Wave3/W3-POST2/STATEMENT.md:83-94` @ cb6c71d2b4fd81d6; `Wave3/W3-POST2/lemmas/C_expectation.md` @ 24ee17138fbafae7 (statement l.8–15, proof l.44–55) | `claims.tsv:362` "PROVED-CHECKED, conditional on W2-APP:POST" (W2-APP:POST is `claims.tsv:153` PROVED-CHECKED); K-BC VERIFIED-WITH-AMENDMENTS on v1, K2 VERIFIED on v2, councils C1 and C2 PASS | case (i), fixed design: there are $n_0,C$ depending only on $(s_0,A,\sigma_*^2,M,\varphi_0,c,g_0)$ such that for every $n\ge n_0$ and every fixed $(X,\theta^*)$ satisfying, at that $n$, $s_0\le K$, $2\le p\le n^A$, G, (E), (F$_0$), (F$_\lambda$), (F$_w$;$g_0$), BM($c$) with $c>c_0$: $E\delta_n\le Cr_n$ (Step 6 only) |
| W3-POST:Prop-LB@1.0.1 | `Wave3/W3-POST/STATEMENT.md:101-104` @ 48d0db53bdb1adaa; proof `…/LB_rate_lower_bound.md` @ 0bd7b77fc252403d | `claims.tsv:346` PROVED-CHECKED | on the proof domain, if $1\le s_0<p$ and $s_0+1\le K$, then $1-\Pi(S_0)\ge1/(1+\sqrt{n+1})$ (note (6) only; not used in the proof) |

Not consumed: L-SCALE (Lead-D) — the scale reduction needed here is only the model-marginal invariance L-SCORE(1)(e),
because every conclusion of Thm S is a statement about $\Pi(S\mid D_n)$; L-DES@1.0 (Lead-D, DEFINITIVE, LF SHA 30c2ababb7e4b1a6 at
`dept/theory` 94b7ee11; LOCK v1.1: L-DES@1.1 adds the signal event $\mathcal E_0$ and item (iv)′, which are also not consumed here). For $q=q_n(1)$, L-FLOOR (o)–(iv) derive the design-event probability and the design bounds used here from
B1/B2-core/B2 and the locked assumptions, using the checked [T03R] E2(ii) cutoff bound in (iv). Not cited as premise:
`P6_DISTC.md`, W3-POST:Cor-1R, `B3.md` (version drift; superseded by B3′ = L-FLOOR).

## Route (and the one deviation from [MPP] §2, flagged)

S-0 → S-1/S-2/S-3 (L-FLOOR) → S-5 → **S-4 via L-RAND(U)** → (a), (b) → S-6.
**Deviation (route only; no statement or assumption changes).** [MPP] S-4 transfers T03♯ along one law sequence (L-RAND
row, [W3P] item 6) and keeps the replacement design of [B3] Amendment A-2. That gives $O_P(r_n)$, but its constants
$K_\varepsilon,n'_\varepsilon$ are not given with class-uniform dependence by the sequence-level statement alone, while [LS] note (5) requires them to depend only on
$(\varepsilon,s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$. L-RAND part (U) proves the transfer **uniformly over the fixed-design class**
(by the diagonal argument of [POST] step (5), with an explicit witness keeping the class nonempty), which gives the note
(5) constants directly. Consequences: (i) S-0's subsequence split is replaced by a maximum over the finitely many
$s_0\in\{1,\dots,s\}$ (T-7); (ii) A-2 (replacement design) is not needed — off $\mathcal A_n$ nothing is claimed and
$\mathcal A_n^c$ is charged to the failure probability (T-24 N/A; route approved, Manager R1 11-28); (iii) no new probabilistic estimate is introduced
(this is not S-4alt; no S-4a tail bound).

## Proof

### Step 0 (reduction; S-0, S-5 part). *[Lean: tier 1.]*
Let $D_n=(X^r,y^r)$, $y^r=\alpha^*\mathbf1+X^r\beta^*+\varepsilon$, $\varepsilon\sim N_n(0,\sigma_*^2I_n)$ independent of $X^r$ (A1,
i.i.d. rows). Put $\tilde y^r:=(y^r-\alpha^*\mathbf1)/\sigma_*=X^r(\beta^*/\sigma_*)+e$, $e:=\varepsilon/\sigma_*\sim N_n(0,I_n)$,
independent of $X^r$. $\alpha^*,\sigma_*$ are deterministic (T-5). On the proof domain, L-SCORE(1)(e) leaves the model marginal unchanged:
$\Pi(S\mid X^r,y^r)=\Pi(S\mid X^r,\tilde y^r)$ for every $S$ (the original-units map of [LS] §0 acts on $(\beta,\sigma^2)$ only,
so it does not change the model marginal; PIP, HPM, MPM are functions of the model marginal). The new problem has
$\alpha^*=0$, $\sigma_*=1$, coefficients $\beta^*/\sigma_*$, the same support $S_0$, and the same standardised effects
$b_j=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*$; A1–A7′ are statements about $(x,b_j,S_0)$, the noise law and (A6 at LOCK v1.1) the ratio
$\operatorname{Var}(x^\top\beta^*)/\sigma_*^2=\operatorname{Var}(x^\top\beta^*/\sigma_*)$ of the signed linear predictor, so they hold for
it with the same constants. **From now on $\alpha^*=0$, $\sigma_*=1$, and $\beta^*$ denotes the rescaled coefficient $\beta^*/\sigma_*$** (the setting of L-FLOOR).
*Proof domain (T-10).* Data sets with $p_{\rm ret}<2$ or constant $y^r$ count as failures: define
$Z^{(a)}_n:=1-\Pi(S\supseteq J_n\mid D_n)$ and $Z^{(b)}_n:=1-\Pi(S_0\mid D_n)$ on the domain and $Z^{(a)}_n=Z^{(b)}_n:=1$ off it.
Both lie in $[0,1]$. Since $1\le s_0\le s$ (A2, T-4) the statements are about a nonempty $S_0$; $s_0=0$ is not claimed.

### Step 1 (design event; KEY S-1, S-2, S-3 = L-FLOOR). *[Lean: tier 3, axiom P3, via L-FLOOR.]*
Let $q_n=\min\{p,\lceil C_q\log n\rceil\}$, $\mathcal A_n=\mathcal E_1\cap\mathcal E_2(q_n)$ (L-FLOOR notation), and constants
$$\kappa:=(M_E,\varphi_0,g_0,c)=(2s^2\bar b^2,\ \varphi/2,\ c_\psi/8,\ C_\beta^2/16),\qquad\bar b:=\sqrt{\bar\kappa}/\varphi\ \text{(LOCK v1.1), so } M_E=2s^2\bar\kappa/\varphi^2,$$
which depend only on $(s,\bar\kappa,\varphi,c_\psi,C_\beta)$. Let $n\ge\max\{3,2s,n_B(s,A,L),n_{C_q+1}\}$. By L-FLOOR Step 0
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

### Step 2 (the posterior on $\mathcal A_n$ is the fixed-design posterior; S-5). *[Lean: tier 1 algebra; tier 2 for independence, the Gaussian null event and conditioning.]*
On $\mathcal A_n$ (so $p_{\rm ret}=p$): $Cy^r=CX^r\beta^*+Ce=XD_x\beta^*+Ce=X\theta^*+Ce$. The fixed-design data of L-RAND,
$(X,\ X\theta^*+e)$, has the same standardised pair: $C(X\theta^*+e)=X\theta^*+Ce$ (as $CX=X$), so the same $y$, and the same
$X$ (L-SCORE(1)(e), replacing $X^r$ by $X$). Hence on $\mathcal A_n$, for every $S$,
$$\Pi(S\mid D_n)=\pi_{X,\theta^*,e}(S)\qquad\text{on }\mathcal A_n\cap\{Cy^r\ne0\}.$$
On $\{Cy^r=0\}$ the data set is outside the proof domain and $Z^{(a)}_n=Z^{(b)}_n=1$ (Step 0); the event is null, so the
convention of L-RAND there plays no role.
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
$(\eta,s,A,\kappa)$, i.e. on $(\eta,s,A,\bar\kappa,\varphi,c_\psi,C_\beta)$. (This replaces the subsequence split of S-0, T-7: $s_0=s_0(n)$
may vary with $n$.) Let $n\ge\max\{3,2s,n_B,n_{C_q+1},N^\circ_\eta\}$ and $s_0=s_0(n)$. For a raw design $\xi\in\mathcal A_n$ set
$h_n(\xi,e)=\mathbf1\{Z^{\rm(iv)}(X(\xi),\theta^*(\xi),e)>K^\circ_\eta r_n\}$, and set $h_n(\xi,e)=0$ for $\xi\notin\mathcal A_n$ (so $(X,\theta^*)$, which is
defined only on $\{p_{\rm ret}=p\}\supseteq\mathcal A_n$, is never evaluated off $\mathcal A_n$). This is jointly Borel by Step 1 (L-FLOOR (vii)) and
the L-RAND kernel. By the independence of Step 2 and Fubini,
$$P\{\mathcal A_n\cap\{Z^{\rm(iv)}(X,\theta^*,e)>K^\circ_\eta r_n\}\}=E[h_n(X^r,e)]=E[\Phi_n(X^r)],\qquad
\Phi_n(\xi)=\int h_n(\xi,e)\,dP_e(e)\le\eta\,\mathbf1_{\mathcal A_n}(\xi),$$
by L-RAND(U) at the actual support size $s_0$, since $(X,\theta^*)\in\mathcal X_n$ on $\mathcal A_n$ (Step 1). Thus the fixed-design
upper-tail event restricted to $\mathcal A_n$ has probability at most $\eta$. The same argument holds with $Z^{\rm(i)}$ and
$\mathcal X^{\rm BM}_n$ at every such $n$ at which A7′(b) holds.

### Step 4 (assembly of (a) and (b); note (5)). *[Lean: tier 1 given Steps 1–3.]*
Fix $\varepsilon\in(0,1)$. Let $n_P(\varepsilon,A,L)$ be the least integer $\ge3$ with $5n^Ae^{-c_2n/L^4}\le\varepsilon/2$ for every $n\ge n_P$
(it exists: the left side tends to $0$ and is decreasing once $n\ge AL^4/c_2$). Put
$$K_\varepsilon:=K^\circ_{\varepsilon/2},\qquad n'_\varepsilon:=\max\{3,\ 2s,\ n_B(s,A,L),\ n_P(\varepsilon,A,L),\ N^\circ_{\varepsilon/2},\ \lceil c/(c-c_0(s,A))\rceil\},$$
which depend only on $\varepsilon$ and $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ (T-14; the last term displays the T03♯ onset $n\ge c/(c-c_0)$ of [T03R] (C10), as in [LS] note (5). Since $c/(c-c_0)$ is
increasing in $c_0<c$ and $c_0(s,A)\ge c_0(s_0,A)$, it covers $c/(c-c_0(s_0,A))$ for every $s_0\le s$; it depends on $(s,A,C_\beta)$
only, through $c=C_\beta^2/16$. The proof does not use this term separately: the bound of Step 3 already holds for
$n\ge N^\circ_{\varepsilon/2}$, and a larger threshold keeps it. $K_\varepsilon$ and $N^\circ$ are existence constants, not explicit). Let
$\mathcal D_n=\{p_{\rm ret}\ge2,\ Cy^r\ne0\}$ be the proof domain.

**(a).** Let $n\ge n^{(a)}_\varepsilon=\max\{n_{C_q+1},n'_\varepsilon\}$. By Steps 2–3 the failure event
$\mathcal D_n^c\cup(\mathcal D_n\cap\{1-\Pi(S\supseteq J_n\mid D_n)>K_\varepsilon r_n\})$ is contained, up to a null event, in $\mathcal A_n^c$ together with the
fixed-design upper-tail event $\{Z^{\rm(iv)}>K_\varepsilon r_n\}$ restricted to $\mathcal A_n$ (on $\mathcal A_n\cap\{Cy^r\ne0\}$ the data set is in $\mathcal D_n$ and
$Z^{(a)}_n\le Z^{\rm(iv)}$). By L-FLOOR (o) and Step 3 its probability is at most $P(\mathcal A_n^c)+\varepsilon/2\le\varepsilon$. So
$P^*\{1-\Pi(S\supseteq J_n\mid D_n)\le K_\varepsilon r_n\}\ge1-\varepsilon$, with every data set outside $\mathcal D_n$ counted as a failure (whatever
the size of $K_\varepsilon r_n$). $n_\beta$ is not used: $J_n$ is defined row by row and may be empty (then $Z^{(a)}_n=0$ in the domain).
This is the note (5) form, and it implies $\Pi(S\supseteq J_n\mid D_n)=1-O_P(r_n)$. By L-POST 4 (with $J=J_n$), for every
$j\in J_n$, $1-\mathrm{PIP}_j\le\Pi(S\not\supseteq J_n\mid D_n)$, so $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$ (vacuous if $J_n=\emptyset$).

**(b).** Assume A7′(b) with this $C_\beta$ for $n\ge n_\beta$, and let $n\ge n^{(b)}_\varepsilon=\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$. By
L-FLOOR (vi) at this $n$, $J_n=S_0$ and BM($c$) holds on $\mathcal A_n$, so $(X,\theta^*)\in\mathcal X^{\rm BM}_n$ there (Step 1), and
on $\mathcal A_n$, $Z^{(b)}_n=Z^{\rm(i)}(X,\theta^*,e)$ a.s. (Step 2). As in (a), the failure event
$\mathcal D_n^c\cup(\mathcal D_n\cap\{1-\Pi(S_0\mid D_n)>K_\varepsilon r_n\})$ is contained, up to a null event, in $\mathcal A_n^c$ together with the
fixed-design upper-tail event for $Z^{\rm(i)}$ restricted to $\mathcal A_n$; its probability is at most $P(\mathcal A_n^c)+\varepsilon/2\le\varepsilon$. Hence $1-\Pi(S_0\mid D_n)=O_P(r_n)$.
*PIP bound.* L-POST 1 with $\pi=\Pi(\cdot\mid D_n)$ (extended by $0$ off $\Omega$): for every data set in the domain,
$\max_{j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le1-\Pi(S_0\mid D_n)$ (deterministic, on the whole domain: a dropped column has $\mathrm{PIP}_j=0$, and $\Pi(S_0\mid D_n)=0$ when $S_0$ contains a
dropped column or $s_0>K$, so L-POST 1 applies with the zero extension).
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

### Step 6 (note (7): expectation form of (b) only; via W3-POST2:C case (i)). *[Lean: tier 3 (Prop. ER case (i); axioms P1, P2, P4) + tier 2 (Fubini).]*
**Claim.** Under the hypotheses of Thm S(b) there are $C^\circ$ and $n''$, depending only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$,
such that for every $n\ge\max\{n_{C_q+1},\,n_\beta,\,n''\}$
$$E^*\{1-\Pi(S_0\mid D_n)\}\le E^*Z^{(b)}_n\le C^\circ r_n+P(\mathcal A_n^c)\le C^\circ r_n+5n^Ae^{-c_2n/L^4},$$
hence $E^*\{1-\Pi(S_0\mid D_n)\}=O(r_n)$ along $n\ge n_\beta$. (Here $Z^{(b)}_n$ is the Step 0 loss, equal to $1$ off the proof domain, so the
first inequality holds for any measurable $[0,1]$-valued convention off the domain.) Nothing is claimed for (a), and nothing uniform over laws
is claimed: the display is the row-by-row bound named in [LS] note (7), and its onset involves $n_{C_q+1}$ and $n_\beta$, which are
properties of the law sequence, as in note (5).

*Proof.* (1) *Cited fixed-design bound.* Fix $s_0'\in\{1,\dots,s\}$ and let $n_0(s_0'),C(s_0')$ be the constants of W3-POST2:C case (i)
for $(s_0',A,\sigma_*^2=1,M_E,\varphi_0,c,g_0)$, the constants $\kappa$ of Step 1 (valid since $c>c_0(s,A)\ge c_0(s_0',A)$). Every
$(X,\theta^*)\in\mathcal X^{\rm BM}_n$ with support size $s_0'$ satisfies its hypotheses at $n$: the size conditions $s_0'\le K$,
$2\le p\le n^A$, and (E), (F$_\lambda$), (F$_w$;$g_0$), BM($c$) are the defining conditions of $\mathcal X^{\rm BM}_n$ (L-RAND Setting, which
uses the hypotheses of L-T03♯ = [W3P] Theorem 1, the ones named in case (i)); (F$_0$) is the case $J=\emptyset$ of (F$_\lambda$)
(`Wave3/W3-POST2/STATEMENT.md:24-25, 47`: line 24 imports the [W3P] hypotheses, line 25 defines (F$_0$), and line 47 records the implication); G holds for $e\sim N_n(0,I_n)$ with $\sigma_*^2=1$; and $\pi_{X,\theta^*,e}$ is the coded target of
[W3P] §0 used by Prop. ER (L-SCORE(1); $\alpha^*=0$). So for $n\ge n_0(s_0')$,
$\int Z^{\rm(i)}(X,\theta^*,e)\,dP_e(e)\le C(s_0')r_n$ for every such pair. Put $C^\circ:=\max_{s_0'\le s}C(s_0')$,
$n^\circ_E:=\max_{s_0'\le s}n_0(s_0')$; they depend only on $(s,A,\kappa)$, i.e. on $(s,A,\bar\kappa,\varphi,c_\psi,C_\beta)$.
(2) *Design event.* Let $n''=\max\{3,2s,n_B(s,A,L),n^\circ_E\}$ and $n\ge\max\{n_{C_q+1},n_\beta,n''\}$. By Step 1 and L-FLOOR (vi),
on $\mathcal A_n$, $(X,\theta^*)\in\mathcal X^{\rm BM}_n$ at the actual support size $s_0=s_0(n)$, and by Step 2,
$Z^{(b)}_n=Z^{\rm(i)}(X,\theta^*,e)$ almost surely on $\mathcal A_n$.
(3) *Integration.* As in Step 3, set $g_n(\xi,e):=Z^{\rm(i)}(X(\xi),\theta^*(\xi),e)$ for $\xi\in\mathcal A_n$ and $g_n(\xi,e):=0$ otherwise; it is jointly
Borel and $[0,1]$-valued (L-FLOOR (vii); L-RAND Setting). Since $0\le Z^{(b)}_n\le1$, by Step 2, independence and Fubini,
$$E^*Z^{(b)}_n\le E[g_n(X^r,e)]+P(\mathcal A_n^c)=E[\Psi_n(X^r)]+P(\mathcal A_n^c),\qquad\Psi_n(\xi)=\int g_n(\xi,e)\,dP_e(e)\le C^\circ r_n\mathbf1_{\mathcal A_n}(\xi),$$
by (1) at $s_0$. L-FLOOR (o) bounds $P(\mathcal A_n^c)$. Since $5n^Ae^{-c_2n/L^4}/r_n\to0$, there is an $n_{A,L}$ depending
only on $(A,L)$ such that $5n^Ae^{-c_2n/L^4}\le r_n$ for every $n\ge n_{A,L}$. Thus $E^*Z^{(b)}_n\le(C^\circ+1)r_n$ for every
$n\ge\max\{n_{C_q+1},n_\beta,n'',n_{A,L}\}$, which gives the claimed $O(r_n)$ bound. ∎ (note (7))
This is the route fixed by [LS] note (7). It uses the checked source that [MPP] S-4alt names for (b) (`MASTER_PROOF_PLAN.md`
l.104–106), but S-4alt is not taken: Steps 0–5 are unchanged and do not depend on Step 6, and the per-$n$ remark of [LS] note (5) is
not added.

## 5. Remarks
1. **Prop. LB** is not used; it gives note (6) (§6 below).
2. The posterior's original-units map is irrelevant for Thm S (model marginal only, Step 0). It matters for Thm D only.

## 6. Checklist ([TC]) and notes

| item | status | where |
|---|---|---|
| T-1 clip at $p$ | ✓ | L-FLOOR (iv), Step 4; Step 1 here |
| T-4 $s_0\ge1$ | ✓ | Step 0; A2 with $1\le s_0\le s$ |
| T-5 no response-dependent scaling | ✓ | Step 0 ($\alpha^*,\sigma_*$ deterministic); Step 2; L-FLOOR (vii); Step 6(3) integrates over independent unit Gaussian noise |
| T-6 strict $C_\beta>C_{\rm sel}$, $c_0$ maxed over $s_0$ | ✓ | L-FLOOR (vi), Step 5; Step 3 here |
| T-7 $s_0$ varying | ✓ (by max over $s_0$, not subsequences; route deviation) | Steps 3 and 6(1), taking maxima of both the constant and the onset over $1\le s_0'\le s$ |
| T-8 $J_n\subseteq J^{\rm samp}_n(c)$ on the design event | ✓ | L-FLOOR (vi); Step 2 |
| T-10 $p$ raw, proof domain, failures | ✓ | Step 0, Step 2; Step 4 (failure event includes $\mathcal D_n^c$ at every threshold); Step 6 bounds the loss extended by $1$ off the proof domain |
| T-11 population sd vs sample sd | ✓ | L-FLOOR (v), Step 2 |
| T-13 anchored A7′(a) vs A5 window; floors not conflated | ✓ | L-FLOOR Step 3 vs Step 4 |
| T-14 constants' dependence | ✓ | Step 4 ($K_\varepsilon,n'_\varepsilon$ on $(\varepsilon,s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$); $C_{\rm sel}$ on $(s,A)$; $K_\varepsilon$, $n'_\varepsilon$ are existence constants (not explicit) on this route. In Step 6, $C^\circ$ depends only on $(s,A,\bar\kappa,\varphi,c_\psi,C_\beta)$, and $n''$ may also depend on $L$ |
| T-17 terminology | ✓ | "high-dimensional", $p\le n^A$ only |
| T-18 status words | ✓ | The PROOF header and the five shared-lemma headers take their status word from the final status line of §8 (PROMISING while that line is PENDING; DEFINITIVE once it records the N7-R2 PASS and the Manager's ruling); prior results cited by registry row and sha where applicable |
| T-19 no nesting of old Thm 3.2 | ✓ | not claimed (Cor S1 proved from Thm S(b) only) |
| T-20 $C_{\rm sel}$ not sharp | ✓ | $C_{\rm sel}$ is a sufficient proof constant, not sharp. [LS] note (1), supplement only: at $s=5,A=2$, about 111.4 applies uniformly over $2\le p\le n^A$; about 49.8 is the separate asymptotic sufficient multiplier for $p=n^2$. Both multiply $\sqrt{\log(p\sqrt n)/n}$ in the condition on $\varphi b_{\min}$ |
| T-23, T-26 onsets | ✓ | (a): $n_{C_q+1}$; (b), Cor S1: plus $n_\beta$ (Steps 4–5); Step 6 uses $\max\{n_{C_q+1},n_\beta,n''\}$ |
| T-24 A-2 replacement design | N/A on this route: T-24 is scoped "only on the primary route S-4"; the route change was approved by the Manager (R1, 11-28). Nothing is claimed off $\mathcal A_n$ and $P(\mathcal A_n^c)$ is charged; the zero-extended integrand of Step 3 replaces A-2's completed pair for measurability | Route; Steps 3–4 and 6(3) (zero-extended integrand) |
| T-25 label crosswalk | ✓ | L-FLOOR conventions (paper A2+A3 = [DIST] (A2); A4/A5 = [DIST] (A3)/(A4); [DIST] (A5) = the old A6, derived here from the new A6 and A7′(a), LOCK v1.1; B3's "(A4)", "(A6)(a)") |
| T-27 Prop. LB conditions | ✓ | note (6) below |
| T-30 response and variance scales | ✓ | L-SCORE setting and (2)(b),(c): $Q_S$ uses standardised $y$, $Q^c_S=s_y^2Q_S$, and $b_0$ becomes $b_0s_y^2$ on the response scale; the coded $a_0=b_0=0.01$ are fixed throughout; Step 0 uses deterministic $\sigma_*$ |
| T-31 $E[m_b/f_0]=1$ only with data-free $b$ | ✓ | L-T03♯ remark (2). Step 6 also consumes Prop. ER, whose Lemma C2 uses the data-free $b_-$ in the numerator identity (`Wave3/W3-POST2/lemmas/C_expectation.md:35-36`). |
| T-33 unions outside $\Omega$ only through scores | ✓ | L-T03♯ remark (3). Prop. ER case (i) uses [T03R] (C8) for the underfitting sum over $S\in\Omega$ (`Wave3/W3-POST2/lemmas/C_expectation.md:45-53`). A comparison union outside $\Omega$ enters through its score. |
| T-2, T-3, T-9, T-12, T-15, T-16, T-21, T-22, T-28, T-29, T-32, T-34 | N/A (Thm D / M / M1 / Writing) | — |

**Notes of [LS] Thm S.** (1), (2): $C_{\rm sel}$ enters only through $c=C_\beta^2/16>c_0$ (strict, L-FLOOR Step 5). (3): Step 2.
(4): Step 0. (5): Step 4. (6): when $1\le s_0<p$ and $s_0+1\le K$, Prop. LB (`claims.tsv:346`) gives $1-\Pi(S_0)\ge1/(1+\sqrt{n+1})$
on the domain, so the rate is optimal up to $\sqrt{\log n}$ (T-27). (7): Step 6, for (b) only.

## 7. Lean tiers
Step 0: tier 1. Step 1: tier 3 (axiom P3 for B1/B2-core; arithmetic tier 1). Step 2: tier 1 (algebra) + measure-theoretic
independence (tier 2). Step 3: tier 2 (L-RAND: logic on the cited $O_P$ statement + Fubini). Step 4: tier 1. Step 5: tier 1. Step 6: tier 3 (W3-POST2:C case (i); axioms P1, P2 for the χ² facts and P4 for the Gamma/IG bounds) + tier 2 (Fubini). Prop. ER uses the fixed-$b$ marginal identity with data-free $b_-$ in Lemma C2 (`C_expectation.md:35-36`). The Lean plan assigns this identity to module 3b, by density normalisation and integration of a proper prior (`LEAN_PLAN.md:30`). G1(c) is the plan's conditional fallback for Gaussian density normalisation if Mathlib does not supply it (`LEAN_PLAN.md:48`). The design-event probability bound comes from Step 1 (axiom P3).
L-T03♯ itself: tier 3 (P1 and P2 for χ² facts; P4 for the Gamma/IG bounds in the cited selection core).

## 8. Check record and open items
- **Sol line check** (gpt-6.2-sol high, commit 5da5aea7): VERIFIED-WITH-AMENDMENTS, 14 VERIFIED / 7 VERIFIED-WITH-AMENDMENTS,
  no fatal gap (`Dept/wave2/S/LINECHECK_SOL.md`). Its three SUBSTANTIVE amendments (L-FLOOR Step 0 onset; Step 3 zero
  extension before Fubini; Step 4 failure event including $\mathcal D_n^c$) and its nitpicks are applied in PROOF@0.2.
- **Pre-council adviser reviews** (2026-11-28): Fable (math; no fatal gap; Remark 1 fix SUBSTANTIVE, applied, and Remark 1 then dropped by the Manager R1 ruling; N1–N8 applied),
  Astra (interfaces/checks; L-FLOOR deterministic interface, L-T03♯ exports (ii)/(iii), L-RAND (T) restated as the frozen
  item-6 citation with (Q) separate, zero-extension, T-10/T-20/T-24/T-25/T-30, source attribution; applied). Where Sol and
  Astra proposed different texts for the same T-10 gap, Sol's explicit $\mathcal D_n$ failure event was used (it needs no extra
  threshold $N_r$); Astra's $N_r$ device is unnecessary with it.

Council R1 PASS on `b1527ade`, with zero blockers. Manager R1 ruling (2026-11-28): the uniform-transfer route is APPROVED;
T-24 is N/A on this route; Remark 1 is dropped (per-$n$ form deferred, owner scope rule); L-RAND (U), (Q) are registered as
interface errata. See `STATUS.md` for the OPUS-1 delta-check record.
- **Step 6 (note (7))**: drafted by Lead-S at `c4cba264`; Fable (math: sound, N1–N3 wording) and Astra (interfaces: consumes row,
  T-31/T-33 scope, checklist evidence) applied at `1a104165`. Dedicated Sol line check (gpt-6.2-sol high) of `6ebf8b7b`→`1a104165`:
  VERIFIED-WITH-AMENDMENTS, 18 VERIFIED / 4 VWA (all NITPICK) / 0 ERROR (`LINECHECK_SOL_NOTE7.md`). Applied: N06, N11 verbatim
  (Fable agreed; N11 supersedes Fable N3); N05 in Astra's wording (adds the E2(ii) pointer); N22 with Fable's "axioms" wording and
  Astra's sourced module-3b sentence.
- **Council N7-R1** (owner order: full protocol; full review of Step 6 and the status claims, `6ebf8b7b`→`94331e65`): Opus 9.2,
  Sol 9.7, Neon 9.5, zero blockers, no new machinery (`council/N7_R1_TRIAGE.md`). Manager ruling 2026-11-28: Step 6 PASSES on the
  mathematics; ADOPT the four status items (check coverage by commit, shared-lemma headers, `STATUS.md` header, version history);
  DECLINE SOL-N7-1, OPUS-N7-3, NEON-N7-2; run N7-R2.
- **Council N7-R2** (fix-only, same seats). Scope: (A) the status edits made after `94331e65`; (B) the R1 fixes that had no council
  re-score, `b1527ade`→`6ebf8b7b` in `Dept/wave2/S/` and the shared files (L-FLOOR, L-RAND and L-T03♯ changed in that range; L-POST and L-SCORE did not), to be checked against the R1 findings (SOL-1, SOL-2,
  NEON-4, SOL-4/OPUS-3, Remark 1 removed, the L-FLOOR E2(ii) pointer) and the delta-check amendments.
- **Final status line (result of N7-R2): DEFINITIVE.** Council N7-R2 (fix-only) reviewed head `3def1282`: Opus 9.4, Sol 9.8, Neon 9.6; all twelve items RESOLVED; zero blockers, regressions or fatal errors (`council/N7_R2_TRIAGE.md`). Manager's approval: PASS, 2026-11-28. Thm S(a), Thm S(b) including note (7), Cor S1, and the five shared lemmas as consumed here are DEFINITIVE. This is the only line edited after N7-R2.
- **LOCK v1.1 edit (Lead-K, 2026-12-01; after the final status line above, which records v0.4).** New A6 (bounded signal-to-noise ratio).
  The edits are listed in the header note; they change the source of $b_j\le\bar b$ (now L-FLOOR Step 2 (ii) from the new A6 and A7′(a),
  with $\bar b:=\sqrt{\bar\kappa}/\varphi$) and the names in the dependence lists, and nothing else. Check record: council review of
  LOCK v1.1: PASS at R2, 2026-12-01 (R1 Opus 8.6, Sol 8.4, Neon 8.3; R2 Opus 9.1, Sol 9.6, Neon 9.4; `Dept/a6_snr/COUNCIL_R1/`, `COUNCIL_R2/`).
