# MASTER PROOF PLAN: Wave 2 (Lead-S, Lead-M, Lead-D) and the hand-off to Wave 3 (Lead-L) — Lead-A v1.0 LOCKED, 2026-11-28

**Status: LOCKED v1.0 (2026-11-28). Plan Council PASSED at R3 (all seats ≥ 8.0 plan, 0 blocking); Manager rulings in `council/RESPONSE_R1.md`, `council/RESPONSE_R2.md`, `council/R3_TRIAGE.md`.** The statements proved here are those of `LOCKED_STATEMENTS.md` (= [LS]).
**LOCK v1.1 note (Lead-K, 2026-12-01; this plan is otherwise left as locked at v1.0).** [LS] v1.1 replaces A6 (bounded effects, $b_j\le\bar b$) by the bounded signal-to-noise ratio $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma_*^2$. Where this plan writes $\bar b$ or "the paper's A6 is [DIST] (A5)" (the L-DES and L-FLOOR rows of §1, S-1, S-3, M-5, D-1), read: on the density route, (E; $2\bar\kappa$) and (C; $16\bar\kappa/c_\psi$) come from L-DES(iv)′ on the event $\mathcal E_{\rm des}(q)\cap\mathcal E_0$, and [DIST] (A5) is not assumed; on the selection route, $\bar b:=\sqrt{\bar\kappa}/\varphi$ is derived from the new A6 and A7′(a), so $(E;2s^2\bar b^2)=(E;2s^2\bar\kappa/\varphi^2)$; the candidate A6 is inherited from the full-model A1 and A6. Details: `Theory_work/Dept/a6_snr/BRIDGE.md`, `CHANGES.md`.
Paths are relative to `Theory_work/Wave3/` unless they start with `Theory_work/` or `Docs/`.
Aliases: [P1] = T01/T02 `PROOF_v3.tex`, [P3] = T03 `PROOF_v2.tex` (both pinned under
`Theory_work/Old_Projects/New_BVS_Headquarters/branch_snapshots/main@c4ef0dc/Docs/Theory/proofs/`);
[T03R] = `W3-T03ACC/sources/W1-T03R/PROOF.md` (council-accepted, pinned; `W3-T03ACC/REPORT.md` §2);
[W3P] = `W3-POST/STATEMENT.md`; [DIST] = `W3-DIST/STATEMENT.md`; [B3] = `W3-DIST/work/E_bridges/B3.md`.
Check states: `W3-DIST/DEPS.tsv` and `Theory_work/Dept/wave1_plan/RECONCILIATION.md`. A statement counts as
checked only where its row says so.

## 0. Milestones and what "PROMISING" means (owner's definition of done, Criterion 2)

A theorem's proof is **PROMISING** when four things hold.
1. A forward-written route exists in one file, `Theory_work/Dept/wave2/<lead>/PROOF.md`, in which every key step marked
   **KEY** below is written in full. Other steps may cite a checked source by file:line, with the exact statement
   used quoted.
2. No known fatal gap. Every open sub-step is listed with the reason it is believed true.
3. The lead's own Sol line check of the KEY steps is attached.
4. The route has been reviewed by its council (Opus + Sol + third seat, per POLICIES §1b as in force), with no open
   blocking issue. Its scores are recorded; the 8.5 bar is NOT required at this milestone.

**DEFINITIVE** means every reviewer scores ≥ 8.5 and every step is written or cited as checked (POLICIES §1b, the
headline bar). Lean follows only after DEFINITIVE.

| Lead | Theorem(s) | KEY steps | Target for PROMISING | Then DEFINITIVE |
|---|---|---|---|---|
| Lead-S | Thm S (a), (b); Cor S1 | S-1, S-2, S-3, S-5 | 2–3 days after launch | 3–6 person-days total plus review |
| Lead-M | Thm M (i)–(iii); then Cor M1 | M-1, M-2, M-3, M-4 | 3–4 days (new proof; risk low–medium) | 4–7 person-days plus review |
| Lead-D | Thm D | D-1, D-2, D-3 | 2–4 days | 4–8 person-days plus review |

The three leads are independent. Cor M1 waits for Thm D and Thm S to reach PROMISING; it is one paragraph. Lead-M
writes it.

## 1. Shared lemmas: interface contract

Each shared lemma has one owner. The owner writes it once, in `Theory_work/Dept/wave2/shared/<ID>.md`. Others cite it
by ID@version and never re-prove it. The interface (hypotheses → conclusion) is frozen by this plan.
**Scale convention for every interface below (R1: NEON-6, SOL-6, SOL-7).** Statements marked *unit-noise* are on the
problem after L-SCALE: $\alpha^*=0$, $\sigma_*=1$, response-scale coefficient $\theta^*=D_x\beta^*/\sigma_*$ with
$D_x=\operatorname{diag}(\hat s_j)$; a consumer working at general $\sigma_*$ multiplies every $\theta^{*2}$ threshold by $\sigma_*^2$.
$Q_S$ is always the **standardised** score $Q_S=\tilde y^\top\tilde y-n\,\tilde y^\top X_SH_S^{-1}X_S^\top\tilde y$ ($\tilde y$ the standardised
response, $X$ the standardised design); $Q_S^c=s_y^2Q_S$ is its response-scale version. A lead who needs a
change raises it with Lead-A or the Manager; it is not changed silently. "Source" is where a checked proof already
exists.

| ID | Interface (hypotheses → conclusion) | Source (checked) | Owner | Consumers | Lean tier |
|---|---|---|---|---|---|
| **L-POST** posterior summaries | For any probability $\pi$ on the models and any $S_0$: $\max_j|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le1-\pi(S_0)$; $\pi(S_0)>\tfrac12\Rightarrow\mathrm{HPM}=\mathrm{MPM}=S_0$; $\sup_{h:2^{[p]}\to[0,1]}|\sum_S\pi(S)h(S)-h(S_0)|=1-\pi(S_0)$. Deterministic. | `Theory_work/Wave1C/C-PACK/lemmas/I4_SL_corollaries.md` SL0 (l.20–38), SL1 (l.39–50); L-LEAN `T21HPM.lean` | Lead-S | S, M, M1 | 1 (full proof) |
| **L-SCORE** coded score | (1) *Score (tier 1).* The coded model weight is $\pi(S\mid y)\propto\varpi(S)D_S^{-1/2}(2b_0+Q_S)^{-\nu}$ on $\Omega=\{S:|S|\le K\}$ over the retained columns, with $D_S=\det H_S/\det(G_S+I)$, $H_S=(n+1)G_S+I$, $\nu=a_0+n/2$, $a_0=b_0=0.01$ ([W3P] §0, l.16–30). $1\le D_S\le(n+1)^{|S|}$; $Q_{S'}\le Q_S$ for $S\subseteq S'$; interlacing: $D_{S\cup\{j\}}/D_S\ge((n+1)\lambda+1)/(\lambda+1)$, $\lambda=\lambda_{\min}(G_{S\cup\{j\}})$. (2) *Conditional posterior (tier 2, axiom G1).* Given $S$, with $Y_c$ the centred response on the original scale and $v$ the response-scale variance: $\theta_S\mid v,S\sim N(nH_S^{-1}X_S^\top Y_c,\ n v H_S^{-1})$ (standardised columns), $v\mid S\sim$ IG$(a_0+n/2,\ b_0s_y^2+Q_S^c/2)$, $Q_S^c=s_y^2Q_S$. The code's shape $a_0+n/2$ is kept as coded (it is not the $(n-1)$-dimensional likelihood's shape; record the difference). | [W3P] §0; [P1] `lem:spec`; [P3] `lem:det`, `lem:smoother`; [DIST] B2 (l.400–408) | Lead-S | S, D, M | 1 (score algebra) / 2 (NIG form) |
| **L-SCALE** scale reduction | Domain: $p_{\rm ret}\ge2$, $y$ non-constant; $a\in\mathbb R$, $\sigma>0$ deterministic. Pathwise, $\Pi(\cdot\mid x,y)$ is the image of $\Pi(\cdot\mid x,\tilde y)$, $\tilde y=(y-a)/\sigma$, under $(S,\theta,v)\mapsto(S,\sigma\theta,\sigma^2v)$; truth maps as $(\alpha^*,\beta^*,\sigma_*^2)\mapsto((\alpha^*-a)/\sigma,\beta^*/\sigma,\sigma_*^2/\sigma^2)$; plug-in intercepts transform affinely; $d_H$ is preserved draw by draw. No response-dependent scaling (checklist T-5). | [DIST] B0 (l.385–390), W3-MISR R′(a′) "PROVED-CHECKED; council R2" | Lead-D | D, S, M1 | 1 |
| **L-HELL** Hellinger reduction | For Gaussian conditionals sharing the $x$-marginal, with target variance $\sigma_\dagger^2>0$: $d_H^2(f_{S,\theta,v},f^\dagger)\le(v/\sigma_\dagger^2-1)^2+E_x\min\{1,\Delta(x)^2/(4\sigma_\dagger^2)\}$, $\Delta$ = the difference of the conditional means. Deterministic; $f^\dagger$ may be $f^*$ or $f_0$. Plus the in-sample identity (H-id): with plug-in intercept, $n^{-1}\sum_i\Delta_i^2=\bar\varepsilon^2+\|\hat\mu-\mu\|^2/n$ (used by Thm D only, D-2(2)). | `W3-DIST/work/B_transfer/H.md` @ sha 1ca0d39c24eebd49, registry `claims.tsv:491` PROVED-CHECKED (Sol line check `L3_sol_B.md` VERIFIED; council R2 Astra 9.3, Opus 9.2). The "not line-checked" note at [DIST] l.325 is stale (RECONCILIATION D4). | Lead-D | D, M(i) | 2 (Gaussian affinity, axiom G1) |
| **L-DES** design events | Assume i.i.d. rows, A3 ($2\le p\le n^A$), $n\ge\max\{3,n_B(s,A,L)\}$ ($n_B$ of B2(e), defined for $q=q_n(M)$ with $1\le M\le\sqrt n/\log n$), and $q=q_n(M)$ for some $1\le M\le\sqrt n/\log n$ (Thm S: $M=1$). Put $q'=\min(q,p)$. Assume $q'\log(ep/q')\le c'n/L^4$ and A4 on sets of size at most $q'$ at this $n$. On one design event of probability at least $1-5p\,e^{-cn/L^4}$: (i) $\tfrac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2$ for every $j$, hence $p_{\rm ret}=p\ge2$; (ii) for every $a\in\mathbb R$ and every $w$ supported on at most $q'$ coordinates, $n^{-1}\sum_i(a+w^\top\zeta_i)^2\ge\tfrac12(a^2+\operatorname{Var}(w^\top\zeta))$; (iii) if A5 holds through $q'$ at this $n$, then $\lambda_{\min}(G_T)\ge g_0:=c_\psi/8$ for $1\le|T|\le q'$; (iv) under A2 and A6, $\|\mu\|^2\le2s^2\bar b^2\sigma_*^2n$ and $\|\theta^*\|^2\le2s\bar b^2\sigma_*^2$ in raw response units, giving [DIST]'s (E) and (C) after division of the response by $\sigma_*$, with $M_E=2s^2\bar b^2$ and $M_C=2s\bar b^2$, respectively; (v) under the A5 hypothesis of (iii), interlacing on the clipped comparison unions $S_0\cup J$ gives (ND; $c_D,m$), $c_D=g_0/(1+g_0)$, for every integer $m\ge0$ with $\min\{p,s_0+m\}\le q'$ (L-SCORE(1)). For Thm D use $q=q_n(M)$; for Thm S use $q=q_n(1)$. (The design event certifies the retained-column condition; nonconstant response follows separately under the Gaussian response law.) | [DIST] B1 (l.391–395), B2-core (l.396–399), B2 (l.400–408, which derives (ND)); `work/E_bridges/B1.md`, `B2core.md`, `B2.md` (B2 (e) and [B3] (vii) give $n_B$) | Lead-D | D, S, M1 | 3 (Bernstein and the net argument: axiom P3) |
| **L-FLOOR** two-floor bridge (B3′) | *Unit-noise.* Hypotheses: A1–A6, $1\le s_0\le s$, $2\le p\le n^A$, $n\ge\max(3,2s)$, A7′(a), A5 on $q_n(1)$-sets at this $n$; on the L-DES event with $q=q_n(1)$: A7′(a) ⇒ $(F_\lambda;\varphi_0)$, $\varphi_0^2=\varphi^2/4$, on $S_0\cup J$, $|J|\le j_0$ (window $\min\{p,s_0+j_0\}$); A5 ⇒ $(F_w;g_0)$, $g_0=c_\psi/8$, on $S_0\cup J$, $|J|\le m^\sharp_n$, clipped at $p$; for each $j$, $\theta^{*2}_j\ge b_j^2/2$ (at general $\sigma_*$: $\theta^{*2}_j\ge\sigma_*^2b_j^2/2$ with $\theta^*=D_x\beta^*$). Hence $\varphi b_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ with $C_\beta>C_{\rm sel}$ ⇒ $\theta^{*2}_j\ge c\log n/(n\varphi_0^2)$ for the fixed $c=C_\beta^2/16>c_0$ (KEY S-2). | [B3] Steps 0, 3, 4 (checked items), Step 5 to be replaced; Amendments A-1, A-2 | Lead-S | S, M1 | 3 |
| **L-T03♯** fixed-design selection core | *Unit-noise* (equivalently: noise $N(0,\sigma_*^2I_n)$ with $\sigma_*$ fixed, thresholds carrying $\sigma_*^2$). Regime R1 ($s_0\ge1$ fixed, $2\le p\le n^A$, $s_0\le K$), noise G, $(E)$, $(F_\lambda)$, $(F_w)$: (iv) for fixed $c>c_0$, $\Pi(S\not\supseteq J^{\rm samp}_n(c))=O_P(r_n)$, with $J^{\rm samp}_n(c)=\{j:\theta^{*2}_j\ge c\sigma_*^2\log n/(n\varphi_0^2)\}$; under BM$(c)$, (i) $1-\pi(S_0)=O_P(r_n)$ and (ii), (iii). Thresholds: $n\ge c/(c-c_0)$ ((C10)). | [T03R] §6 (l.159–209), council-accepted (`W3-T03ACC/REPORT.md` §2: three blind Sol line checks VERIFIED); [W3P] Thm 1 items 1–5 | Lead-S (cite; do not re-prove) | S, M1 | 3 (deterministic assembly; χ² facts as axioms P1, P2) |
| **L-RAND** random-design transfer | (Verbatim from [W3P] item 6.) Let $(X,\theta^*)$ be random with **$\varepsilon$ independent of $(X,\theta^*)$** (conditionally on $(X,\theta^*)$, $\varepsilon\sim N(0,\sigma_*^2I_n)$, $\sigma_*$ fixed; unit-noise after L-SCALE), and suppose there are $(X,\theta^*)$-measurable events $\mathcal A_n$ with $P(\mathcal A_n)\to1$ on which **$|\operatorname{supp}\theta^*|=s_0$** and (E), $(F_\lambda)$, $(F_w)$ hold with common constants $(M,\varphi_0,g_0)$, in regime R1 along the sequence, and BM holds with a common $c>c_0$. Then the L-T03♯ conclusions (i)–(iv) hold under the joint law of $(X,\theta^*,\varepsilon)$, as $O_P$ statements obtained by the diagonal tightness transfer of [POST] step (5). Without BM, (iv) and [W3P] 5(a), 5(b) hold. | [W3P] Thm 1 item 6 (l.95–100); [POST] step (5) (`Theory_work/Wave2/W2-APP/lemmas/L1_POST.md`) | Lead-S | S, M1 | 2 |
| **L-SIZE** size tail (three sub-interfaces; R1/R2 SOL-8) | **L-SIZE-E** (E1, E2): the exact BB(1,p) tail and $s_0\le m^\sharp_n(\omega)\le\min\{K,s_0+\lceil(\log\binom p{s_0}+\tfrac{s_0+1}2\log n+\omega)/\log2\rceil\}$ for $s_0\le K$, $s_0\ge1$, $\omega\ge0$. Deterministic. **L-SIZE-1a** (Lemma 1a / 1a′). Fix $n\ge3$ and a design with centred columns of squared norm $n-1$, $p\ge2$. Assume G and $\|\mu\|^2\le nM$. In 1a take $T=S_0\in\Omega$ and assume the source floor $\lambda_{\min}(X_{S_0}^\top X_{S_0}/(n-1))\ge\varphi_0^2$ for nonempty $S_0$. In 1a′ take any design-fixed $T\in\Omega$ admitting $\vartheta$ with $X_T\vartheta=\mu$ and $\|\vartheta\|^2\le nM'$. In each branch put $h=|T|$, $q_k=\binom pk w(k)$, $R_m^T=\sum_{k=\max(m+1,0)}^K q_k/w(h)$ and $m_n^T(\omega)=\min\{m\in\mathbb Z:m\ge h,\ R_m^T\le n^{-(h+1)/2}e^{-\omega}\}$. The normalisation is $\pi(|S|>m)=R_m^T(n+1)^{h/2}\sqrt n\,\Theta^T_{n,m}$, with $\Theta^T_{n,m}=0$ when $R_m^T=0$. Apply the explicit $\sup_m P_\varepsilon(\Theta^T_{n,m}>L)$ bound of [W3P] Lemma 1a with $C_\Lambda$ in 1a, or of `L1a_size_tail.md:10–19` with $C'_\Lambda=1/\sqrt2+1/2+(M+M')/(2\sigma_*^2)$ in 1a′. In both bounds take $L>c_\sharp^2$ as in [W3P] l.46–47. Thus for deterministic $\omega_n$, $\pi(|S|>m_n^T(\omega_n))=O_P(e^{-\omega_n})$; here $(1+1/n)^{h/2}$ is bounded since $h\le K\le n/2$. For $T=S_0$, $m_n^T=m_n^\sharp$. Consumer: Thm S. **L-SIZE-S** (Lemma S). Fix $n\ge3$ and $X$ with centred columns of squared norm $n-1$, $p\ge2$. Under G′ let $y^{\rm r}=\alpha^*\mathbf1+f+\varepsilon$, with fixed $f\in\mathbb R^n$, $\varepsilon\sim N_n(0,\sigma_*^2I_n)$, $\sigma_*^2>0$, $\mu=(I-\mathbf1\mathbf1^\top/n)f$ and $\|\mu\|^2\le nM$. Take a design-measurable reference $T\in\Omega,\vartheta\in\mathbb R^T$ satisfying $B_T(\vartheta):=\|\mu-X_T\vartheta\|^2+(\|X_T\vartheta\|^2+\|\vartheta\|^2)/n\le B$. Use $R_m^T$ as defined above and the coded posterior at $b=b_0s_y^2$, $b_0=0.01$. Under G′ the centred Gaussian response has $s_y>0$ almost surely. For each $t>0$, with $P_\varepsilon$-probability at least $1-5e^{-t}-4e^{-c_Bn}$, one has $\pi(|S|>m)\le e^{-t}$ simultaneously for all integers $m$ satisfying $\log R_m^T+\tfrac12\log D_T+\tfrac12\log n+C_S(1+\sqrt t+t/\sqrt n)\le-2t$, taking $\log0=-\infty$. Here $C_S$ depends only on $(\sigma_*^2,M,B)$, and $c_B=\min\{1/150,\sigma_*^2/(288M)\}$ for $M>0$, with $c_B=1/150$ for $M=0$. The exact-reference condition $X_T\vartheta=\mu$ belongs to 1a′; Lemma S allows approximation error and charges it in $B_T$. Consumer: Thm D. | [T03R] §1–2 (E1, E2); [W3P] Lemma 1a (l.40–55), 1a′ (`lemmas/L1a_size_tail.md`); [DIST] Lemma S (l.342–354), `W3-DIST/work/C_size/S.md:16–44` | Lead-D | D, S | 1 (E) / 3 (1a, S) |
| **L-FIX** fixed-dimension a.s. score asymptotics (NEW) | Under A8(a), on one a.s. event $\Omega_0$, for every $S\subseteq\mathcal C$ simultaneously: $Q_S/(n-1)\to1-\rho_S^2$ ($\rho^2_S$ the population $R^2$ of the best linear predictor from $(1,x_S)$); $G_S/n\to\operatorname{Corr}(x_S)\succ0$; $\log D_S=|S|\log(n+1)+O(1)$ (determinant scale: $\log\det H_S-\log\det(G_S+I)-|S|\log(n+1)=O(1)$); the ridge changes $Q^c_S$ relative to $\mathrm{RSS}_S$ by $O(1)$ (smoother eigenvalues $n\lambda/((n+1)\lambda+1)$, gap $O(1/n)$ per unit of $\|Y_c\|^2=O(n)$); the sample-moment map to raw units and the plug-in intercept converge. | none (new; SLLN) | Lead-M | M | 2 (SLLN is in Mathlib) |
| **L-LIL** score LIL (NEW) | Under A8(a), if $E(Z_j^2u^2)<\infty$ for all coordinates, with **raw uncentred** $Z=(1,x_{\mathcal C}^\top)^\top$ and $u=\varepsilon_{\mathcal C}$ (so $E(Zu)=0$ by the normal equations), then $\|\sum_{i\le n}Z_iu_i\|=O(\sqrt{n\log\log n})$ a.s. (coordinatewise one-sided LIL). | Hartman–Wintner LIL (named axiom P6, one-sided form) | Lead-M | M(iii) | 3 |

Lean tiers: 1 = deterministic, fully provable now; 2 = needs Mathlib probability that exists (SLLN, Gaussian measure);
3 = consumes a named, cited probability axiom (`LEAN_PLAN.md` §2).

## 2. Lead-S: selection (Thm S, Cor S1)

Route (packet §3.1; Astra Phase 2 §1; Fable Phase 2 §2). This is a **composition** of checked parts plus one modified
bridge. Write it **forward as one proof** (packet §6): no diff chains in the deliverable; cite [T03R] and [P3] by label
for the unchanged fixed-design steps.

- **S-0 (reduction).** By L-SCALE take $\alpha^*=0$, $\sigma_*=1$. Split the sequence $n$ into the finitely many
  subsequences on which $s_0\in\{1,\dots,s\}$ is constant. $O_P$ statements along each subsequence combine into one,
  since there are finitely many. This handles Regime R1's "$s_0$ fixed" against A2's "$s_0\le s$" (checklist T-7).
- **S-1 (KEY: design event).** Define $\mathcal A_n=\mathcal E_1\cap\mathcal E_2(q_n)$ with $q_n=\min\{p,\lceil C_q\log n\rceil\}$
  (L-DES at level $M=1$). Show $P(\mathcal A_n^c)\le5n^Ae^{-c_2n/L^4}\to0$ ([B3] Step 6 (vii)). On $\mathcal A_n$:
  $p_{\rm ret}=p$; $|\operatorname{supp}\theta^*|=s_0$; $(E;2s^2\bar b^2)$; $(F_w;c_\psi/8)$ on $S_0\cup J$ with
  $|S_0\cup J|\le\min\{p,s_0+m^\sharp_n\}\le q_n$ ([B3] Step 0 and Amendment A-1: **clip at $p$**). The threshold for $n$ is $\max\{n_{C_q+1},n_B,c/(c-c_0),2s,3\}$, with
  $n_{C_q+1}$ the A4–A5 sequence threshold ([LS] §0 threshold convention). This is the design and comparison threshold for (a). In the assembly for (b), also take the maximum with $n_\beta$, the onset of A7′(b) for the stated $C_\beta$.
- **S-2 (KEY: new B3 step 5 with a fixed $c$).** On $\mathcal A_n$, $\theta^{*2}_j\ge b_j^2/2$. For $j\in J_n$ (the
  population strong set), $\varphi^2b_j^2\ge C_\beta^2\log(p\sqrt n)/n$, and $\log(p\sqrt n)\ge\tfrac12\log n$, so with
  $\varphi_0^2=\varphi^2/4$:
  $$\theta_j^{*2}\,\frac{n\varphi_0^2}{\log n}\ \ge\ \frac{\varphi^2b_j^2}{8}\cdot\frac{n}{\log n}\ \ge\ \frac{C_\beta^2}{8}\cdot\frac{\log(p\sqrt n)}{\log n}\ \ge\ \frac{C_\beta^2}{16}=:c\ >\ c_0$$
  exactly when $C_\beta>C_{\rm sel}=4\sqrt{c_0}$. The constant is common to all $n$ and all $p\ge2$. Hence
  $J_n\subseteq J^{\rm samp}_n(c)$ on $\mathcal A_n$ ($J_n$ is deterministic), and under A7′(b), BM$(c)$ holds with this
  common $c$. This replaces the last sentence of [B3] Step 5 (BM-∞) and the envelope clause of Step 6 (packet §2.2).
- **S-3 (KEY: small-set floor on the tightened window).** On $\mathcal A_n$, A7′(a) (anchored: $S_0\cup J$, $|J|\le j_0$;
  sizes $\le\min\{p,s_0+j_0\}$) gives $(F_\lambda;\varphi_0)$, $\varphi_0^2=\varphi^2/4$, on every $S_0\cup J$ with $|J|\le j_0$ ([B3] Step 3, with
  the window $(2A+3)s+2$ replaced by $\min\{p,s_0+j_0\}$; Step 0(1) still puts these sets inside $q_n$). Check that
  $0<\varphi_0\le\tfrac12$.
- **S-3′ (KEY: fresh line check of the modified bridge B3′).** [B3] is headed "DRAFT (by this seat, unchecked)" and is
  written for BM-∞ and exactly $s$ nonzero coefficients (Fable memo R1). B3′ = [B3] with S-2, S-3 and amendments A-1, A-2
  is a new statement and gets its own cross-family (Sol) line check before the PROMISING review.
- **S-4 (assembly via L-RAND; the primary route, Manager ruling R1).** On $\mathcal A_n$ the hypotheses of L-T03♯ hold
  with common constants $(M,\varphi_0,g_0,c)=(2s^2\bar b^2,\varphi/2,c_\psi/8,C_\beta^2/16)$, and $|\operatorname{supp}\theta^*|=s_0$;
  $\varepsilon$ is independent of $(X,\theta^*)$ by A1 (S-5). By L-RAND, T03♯(iv) gives
  $\Pi(S\not\supseteq J^{\rm samp}_n(c))=O_P(r_n)$, hence $\Pi(S\not\supseteq J_n)\le\Pi(S\not\supseteq J^{\rm samp}_n(c))+\mathbf 1_{\mathcal A_n^c}$,
  which is (a). Under A7′(b), T03♯(i)–(iii) give (b), with L-POST for the PIPs, the HPM and the MPM. Keep the
  replacement-design device of [B3] Amendment A-2 verbatim: off $\mathcal A_n$ (where $p_{\rm ret}\ne p$ is possible) the
  bound is stated for the replacement posterior $\Pi_{\rm repl}$, and the event $\mathcal A_n^c$ is charged to the failure
  probability; form $m^\sharp_n$ only with $n\ge2s$ on the measurable completed-pair event. A-2 is applied on each S-0 subsequence with its
  actual support size $s_0$ (not the global $s$, which may exceed $p$): $m^\sharp_n$ is formed from $(n,p,s_0)$, and on
  $\{p_{\rm ret}\ne p\}$ the completed pair uses a deterministic admissible $n\times p$ design and a truth with exactly $s_0$
  nonzeros, feasible since $s_0\le p$ and $s_0\le\lfloor n/2\rfloor$. L-RAND is applied on the completed pair's measurable
  interface event, which contains $\mathcal A_n$; the posteriors agree on $\mathcal A_n$, so the transfer back costs at most $P(\mathcal A_n^c)$.
- **S-4alt (optional per-$n$ spine; Fable R1; not mandatory).** Write one per-$n$ bound conditional on $(X,\theta^*)$ over
  the design event and integrate; nothing response-dependent enters before conditioning, and A-2 becomes unnecessary.
  For (b): $E\delta_n\le Cr_n+P(\mathcal A_n^c)$ (`W3-POST2/lemmas/C_expectation.md:8-15`, case (i)). For (a) there is **no
  checked per-$n$ source**: S-4alt needs a new KEY step **S-4a** (a per-$n$ tail bound for $\Pi(S\not\supseteq J^{\rm samp}_n(c))$
  from the T03♯ items (C2), (C5), (C8), (C10) with item-specific tail bounds and Markov, maxed over the finitely many
  $s_0$; Sol R1 sketch), with its own cross-family line check. If Lead-S takes S-4alt, [LS] Thm S note 5 may add the
  per-$n$ remark; otherwise it stays in sequence form.
- **S-5 (KEY: independence and measurability).** Verify that no step uses a response-dependent scaling before
  conditioning on the design (checklist T-5): $\theta^*=D_x\beta^*/\sigma_*$ is design-measurable, $J^{\rm samp}_n(c)$ is
  design-measurable, and $J_n$ is deterministic. Verify that the noise is independent of $(X,\theta^*)$ under A1.
- **S-6 (Cor S1).** $b_{\min}\ge\underline b$ fixed ⇒ $\varphi b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for all large $n$
  (because $\log(p\sqrt n)/n\le(A+\tfrac12)\log n/n\to0$), for any $C_\beta$. Apply (b).
- **Risks.** Low–medium until B3′ (S-3′) and the transfer are checked. Known traps: the window clip at $p$ (T-1);
  population vs sample strong sets (S-2); $s_0$ varying (S-0); the $n_c$ dependence of the threshold (T-26).
  The fixed-design core is accepted; nothing new is probabilistic on the primary route.
- **Not in scope for Criterion 2:** the sharpened constant (packet §5; needs Astra's extra design estimate); $s_0=0$.

## 3. Lead-M: misspecification under A8 (Thm M), then Cor M1

Route (packet §3.2; Fable Phase 1 §B.3; Astra Phase 1; draft Conj. 3.6(a) proof path,
`Theory_work/Dept/song_assumptions/THEOREM_DEFINITIONS.md` l.215–219). The model space is finite: $2^{|\mathcal C|}$
models, and $K=|\mathcal C|$ once $n\ge2|\mathcal C|$, so every model has a fixed positive prior. Write everything on the
a.s. event $\Omega_0$ of L-FIX (and of L-LIL in (iii)), and argue pathwise.

- **M-1 (KEY: L-FIX, a.s. score asymptotics; under A8(a)).** By the SLLN, the sample means and covariances of $(x_{\mathcal C},y)$
  converge a.s. On the standardised scale, $Q_S/(n-1)\to(1-\rho_S^2)$. Also $G_S/n\to\operatorname{Corr}(x_S)\succ0$
  (A8 nonsingular), so $\log D_S=|S|\log(n+1)+O(1)$ a.s. (determinant scale, L-FIX), and
  $Q^c_S-\mathrm{RSS}_S=O(1)$ a.s. on the response scale. The
  exceptional event (a constant column or response) eventually fails a.s., since $\operatorname{Var}(x_j)>0$ and
  $\operatorname{Var}(y)\ge\sigma^2_{\mathcal C}>0$. Write the explicit error terms, because M-2 and M-4 need their
  orders.
- **M-2 (KEY: inclusion via a fixed risk gap).** If $S\not\supseteq S_0^{\mathcal C}$, then
  $\sigma_S^2>\sigma^2_{\mathcal C}$ (uniqueness of $\beta^{\mathcal C}$, since $\operatorname{Var}(x_{\mathcal C})\succ0$),
  i.e. $\rho_S^2<\rho^2_{\mathcal C}$. Compare $S$ with $\mathcal C$:
  $\log\frac{\pi(S\mid y)}{\pi(\mathcal C\mid y)}\le O(1)+\tfrac{|\mathcal C|}2\log(n+1)-\nu\log\frac{2b_0+Q_S}{2b_0+Q_{\mathcal C}}$
  (keep $2b_0$: dropping it would reverse the inequality, since $Q_S\ge Q_{\mathcal C}$; the difference is
  $\nu\cdot O(1/n)=O(1)$ a.s. because $Q_{\mathcal C}/n\to1-\rho^2_{\mathcal C}>0$, so it is absorbed in the $O(1)$; R1 NEON-7), where
  $\nu\log\frac{2b_0+Q_S}{2b_0+Q_{\mathcal C}}=\tfrac n2\log\frac{1-\rho_S^2}{1-\rho^2_{\mathcal C}}(1+o(1))\to\infty$ linearly in $n$. So
  every such $S$ has posterior mass $\to0$ a.s., which proves (ii). This is almost sure, a strengthening of SL Cor 2.
- **M-3 (KEY: density; tied supersets are the crucial case).** Every superset of $S_0^{\mathcal C}$ has the same limiting
  score per observation, so M-2 cannot rank them. Density must therefore be proved separately within each containing
  model, then summed over the finite family (adviser memo, item 6). For $S\supseteq S_0^{\mathcal C}$ the population best linear predictor from $(1,x_S)$ is
  $(\alpha_{\mathcal C},\beta^{\mathcal C}|_S)$, with residual variance $\sigma^2_{\mathcal C}$ (the normal equations for
  $S$ are a subset of those for $\mathcal C$). The conditional NIG posterior given $S$ (L-SCORE(2)) has mean $\to$ the pseudo-true
  value and conditional **variances** $O(1/n)$ a.s.; map back to raw units with the a.s. convergent sample moments (continuity). Apply
  L-HELL with $f^\dagger=f_0$ and $E\|x_{\mathcal C}\|^2<\infty$: $\Pi(d_H(f,f_0)>\epsilon\mid S,D_n)\to0$ for each such
  $S$. Combined with M-2 over finitely many models, this proves (i). Care points: the plug-in intercept
  $\bar y-\bar x^\top\beta$; the IG$(a_0,b_0)$ prior on the standardised scale (rate $b_0s_y^2$ in raw units); the
  truncation $\min\{1,\cdot\}$ in L-HELL, which turns the mean error into a bounded dominated quantity; at a fresh $x$
  the raw prediction error contains the cross term between the coefficient error and the sample predictor centring
  ($\bar x-Ex$), which → 0 a.s.; check convergence of the plug-in intercept and bound the population mean-error second
  moment directly. One null set for all $\epsilon$: rational $\epsilon$ plus monotonicity (T-28).
- **M-4 (KEY: exclusion).** For $S\supsetneq S_0^{\mathcal C}$, with $T=S_0^{\mathcal C}$: in the sample
  $y-\alpha_{\mathcal C}\mathbf 1-X_{\mathcal C}\beta^{\mathcal C}=u$ exactly ($u_i=\varepsilon_{\mathcal C,i}$). Since
  $\alpha_{\mathcal C}\mathbf 1+X_T\beta^{\mathcal C}_T$ lies in both column spans, the exact (ridge-free) gain is
  $\mathrm{RSS}_T-\mathrm{RSS}_S=u^\top(P_{Z_S}-P_{Z_T})u\le u^\top P_{Z_S}u=(Z_S^\top u)^\top(Z_S^\top Z_S)^{-1}(Z_S^\top u)$,
  where $Z_S=[\mathbf 1,X_S]$ is **raw and uncentred**. Then $Z_S^\top u=\sum_iZ_{i,S}u_i$ is an i.i.d. sum with mean 0
  (normal equations), and L-LIL gives $\|Z_S^\top u\|=O(\sqrt{n\log\log n})$. Also $(Z_S^\top Z_S/n)^{-1}\to(EZ_SZ_S^\top)^{-1}$
  (SLLN; nonsingular by A8). So the gain is $O(\log\log n)$ a.s. This form (adviser memo, item 6) avoids applying an
  i.i.d. LIL to empirically centred products. The coded score is on the standardised scale: write the odds with
  $Q_S=Q^c_S/s_y^2$; the IG rate on the response scale is $b_0s_y^2=O(1)$ a.s. (T-30). $Q^c_S-\mathrm{RSS}_S=O_{\rm a.s.}(1)$
  (L-FIX). So the ridge correction is $O(1)$, the prior
  ratio is $O(1)$, and the Occam factor is $-\tfrac12|S\setminus T|\log n+O(1)$. Hence $\pi(S\mid y)/\pi(T\mid y)\to0$
  a.s.; with (ii), $\Pi(S_0^{\mathcal C}\mid D_n)\to1$ a.s., and L-POST gives HPM = MPM eventually.
  Moment bookkeeping: the intercept coordinate needs $Eu^2<\infty$ (automatic); the others need
  $E(x_j^2u^2)<\infty$, which is exactly the hypothesis of (iii).
- **M-5 (Cor M1).** Under A9′, the rows $(x_{\mathcal C,i},y_i)$ satisfy A1 with $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$;
  A10 is A2 for that problem; $|\mathcal C|\le n^A$ is A3. With the candidate A4–A6, apply Thm D; with candidate A7′(a)
  apply Thm S(a), and with candidate A7′(b) and $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$ apply Thm S(b), all verbatim, in the
  units of $\sigma_{\mathcal C}$ (T-29). Here $f_0$ is the true joint density of $(x_{\mathcal C},y)$. Record that $\mathcal C$ is deterministic
  (checklist T-9). Prose rule (R2 SOL-3): "stands in for a missing predictor" and "cancelled effect" describe the target
  $S_0^{\mathcal C}$ (via $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ under A1). Any claim that the method keeps or drops such a
  candidate must carry (ii)(a) or (ii)(b) (T-34).
- **Risks.** Low–medium: a new proof with no checked source for L-FIX or L-LIL, and four care points in M-3 (the
  data-dependent rate $b_0s_y^2$, the plug-in intercept, the map to raw units, one null set for all $\epsilon$). Everything
  is elementary (Fable R2 checked the leading terms: the ridge difference between nested
  supersets is $O(\log\log n/n)$ before the factor $\nu/(2b+Q)=O(1)$). Watch: (1) M-1's uniformity over the finitely many $S$ (fine pathwise); (2)
  the ridge in $Q_S$ vs the exact projection in M-4; (3) no use of a Gaussian likelihood identity (e.g. $E^*[m_b/f_0]=1$)
  anywhere, because the law is arbitrary.
- **Optional (not Criterion 2):** the in-probability version for a law that changes with $n$, with a risk gap
  $\ge C\log n/n$ (Fable Phase 1 §D.2 option 4).

## 4. Lead-D: density (Thm D)

Route (packet §3.3). This is a **transcription** of [DIST] Theorem A(i) (l.185–191). Theorem A(i) = DIST-1 (1.1)
(l.74–91) + bridges B0, B1, B2 (l.385–408). The proof chain is checked in `W3-DIST/DEPS.tsv`; Astra Phase 1 re-read
the decisive steps and found no gap (`lemmas/X.md:63–180`, `work/B_transfer/T.md:76–166`, `lemmas/DIST12.md:23–77`,
`B2.md`, `ASSEMBLY.md`).

- **D-1 (KEY: assumption translation).** Map the paper's A1–A6 onto [DIST] (A1)–(A5) (reader version, l.173–180): the
  paper's $L$ is [DIST]'s $K$ (sub-Gaussian constant); the paper's "sparse set for every fixed $c$" covers [DIST]'s
  window $q_n=\min\{p,\lceil C_qM\log n\rceil\}$ at each fixed $M$; the paper's A2+A3 is [DIST] (A2); the paper's A6 is
  [DIST] (A5). Full label crosswalk: paper A4/A5/A6 = [DIST] (A3)/(A4)/(A5); paper A2+A3 = [DIST] (A2); [B3]'s "(A4)"
  and "(A6)(a)" are DIST labels (B3 Remark 1) (T-25). State and prove the constant bookkeeping ($c_H$, $M_0$, and
  $n_0(M)$, which depends on $n_c$ of A4–A5 at $c=C_qM+1$ and enforces $\sqrt n/\log n\ge M$ and $n\ge3$). Compare the
  [DIST] statement carrier with the checked proof files (statement-carrier fidelity; RECONCILIATION §2).
- **D-2 (KEY: the three survival items).** Show explicitly, with line references: (1) the capped comparison window covers
  $\min(p,m+s_0)$, with unions clipped at $p$ (T-1); (2) the sample-mean term $\bar\varepsilon^2$ appears in the
  population distance, via Lemma H's in-sample identity $n^{-1}\sum\Delta_i^2=\bar\varepsilon^2+\|\hat\mu-\mu\|^2/n$
  ([DIST] l.326–327; L-HELL (H-id)) (T-2); (3) $n_0$ may depend on $M$, so the statement is for each fixed $M\ge M_0$,
  with $\sqrt n/\log n\ge M$ (T-3). (4) (ND; $c_D$, $m_n(t)$) at $t=M\log n/C^2$ is L-DES(v) with $q=q_n(M)$ (B2:
  $\lceil C_qM\log n\rceil\ge m_n(M\log n)+s$). Keep the posterior-size cutoff $d_1$ of `DIST12.md:23–64` separate from
  $q_n$, and keep the weakening from $n^{-2c_HM}$ to $n^{-c_HM}$ explicit when absorbing the prefactor and the design failure.
- **D-3 (KEY: exceptional events and $p_{\rm ret}$).** The domain event $\{p_{\rm ret}\ge2\}$, columns dropped, and a
  constant response: all inside the failure probability, uniformly ([DIST] l.28–33, reader Remark (3), l.264).
- **D-4.** Assemble forward: L-SCALE → L-DES → DIST-1 at $t=M\log n/C^2$ → Theorem A(i). Cite Lemma X (self-contained
  modulo [P1]: it proves the instances of Lemma V(a), the size tail and the good-model bound that it uses, `lemmas/X.md:10-13`),
  Lemma T, and L-SIZE-S by ID@version and checked sha from DEPS.tsv / the registry; write the assembly (Remarks (1)–(4), l.261–267) in full.
- **D-5 (optional).** The a.s. corollary for $c_HM>1$ (Borel–Cantelli), as a remark.
- **Risks.** Low–medium. Fable led W3-DIST, so the D line check must be non-Fable (Sol). The transcription is long
  (Lemma X is the core). Header/registry reconciliation goes into per-ticket `STATUS.md` notes; the frozen proof files
  are never edited (§5 item 6).

## 5. Common requirements for every Wave 2 proof file

1. A header with: the statement (verbatim from [LS]), the version, and a status line using only these words: DRAFT /
   PROMISING (council-reviewed, scores) / DEFINITIVE (council ≥ 8.5). No "PROVED (by this seat, unchecked)" without a
   check record.
2. A consumes table: every cited result, with its ID@version, its recorded check status, and the exact statement used.
3. A pass against `TRANSCRIPTION_CHECKLIST.md` before review (tick every item or mark it N/A).
4. A Lean annotation per step: tier 1/2/3, and the axiom used (`LEAN_PLAN.md` §2), so Lead-L can start from the paper
   proof.
5. POLICIES §14: scratch only under `.rc_tmp/`; Codex workers never delete and never write outside the worktree.
6. Citing old proof files (`RECONCILIATION.md`, worker W1): cite each by registry claim + **checked sha**, never by its
   header. 33 of 39 headers are stale (registry PROVED-CHECKED, sha = checked sha). The reconciliation notes go in a
   per-ticket `STATUS.md`, **never** into the frozen files (that would break `verify_accepted.py`). Two files have VERSION
   DRIFT: (i) `W3-DIST/work/E_bridges/B3.md` (current 2caeb0ea…, checked 47ffb2b6…) is superseded by B3′, and its fresh
   cross-family check is S-3′; (ii) `W3-DIST/work/D_output/P6_DISTC.md` (current 14c14197…, checked 0b0b1556…) feeds
   only Cor C, which is not one of our targets. Wave 2 must not cite it. If Cor C is wanted later, it first needs one
   Sol line check at :71–72 and :158. W3-POST:Cor-1R (unchecked) is not a premise of any target; do not cite it.

## 6. Order and staffing (proposal to the Manager)

- Launch Lead-S, Lead-M and Lead-D together as soon as the Plan Council clears (the pace rule allows 2–3 concurrent
  leads). If the Manager wants two, pause Lead-D first: Thm D is already proved and needs only transcription.
- Each lead: Opus 5.5 high, with Sonnet and Sol workers. Reuse the department's dedicated Fable 5.2 and Astra 6.2
  advisers (thread ids in `README.md`); spawn no new adviser.
- Shared-lemma owners (§1) write their lemmas in the first day, so the other leads can cite them by ID@version.
