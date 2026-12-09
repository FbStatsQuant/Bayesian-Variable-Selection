# F2: Theorem 1 + Corollary 2(i) — freedom map, skeleton, and the same proof in its shortest form (CP-A)

Agent F2 (Fable 5.2), 2026-12-08, branch `dept/theory-t1-short`. Scope after TEAM_BRIEF §9 (owner rule): **same
mathematical proof, only shorter**. Alternative architectures are listed in §5 as owner options and nothing is built on
them. Read in full: BRIEF, TEAM_BRIEF (§1–§9), `THM1.md` A–C, [D12], `X.md`, `A1_thm1.tex`, `A0c`, `A0d`, `A0e`, `A0f`,
`A0i` l.1–813, Lean `ThmD/Proof.lean`, `CP1_thm1_size.md`, [LS] v1.3 §0 and Thm D; skimmed `A0i` l.815–1000 (Theorem 2's
fixed-design lemma), `ZA_assembly.md`, `N1_routes.md`. Lengths are tex lines; 60 lines ≈ 1 page (A0: 3,438 lines on
56 pp; A1: 680 lines on 12 pp). Paths: `Manuscript/jrssb_draft/appendix/`.

## 1. Freedom map: what the signed statement pins and what it leaves free

**Pinned** (THM1.md §1.1–§1.4, notes 1, 2, 3, 5, 7, 8; [LS] v1.3 Thm D; Lean `thm_th_dist`, `thm_th_dist_window`, the
two `_density` forms).

| # | Pinned item | Source |
|---|---|---|
| P1 | Hypotheses A1–A6 as in the ledger; A4, A5 in the form "for every fixed $c$ there is $n_c$, sets of at most $c\log n$ predictors". Lean window form: only second moments, positive variances, and A4, A5 **at the current $n$** on the window $c=C_qM+1$ | Part B; `thm_th_dist_window` |
| P2 | The posterior (standardisation, $K$, slab, $\mathrm{IG}(0.01,0.01)$, prior on $S$), the plug-in law $f$ of a draw, $d_H$ with its normalisation | §1.1 |
| P3 | Display (1): one posterior probability of the event "$d_H>\epsilon_n$ **or** $\lvert S\rvert>s_0+C_1M$"; radius exactly $\sqrt{M\log n/n}$ (no constant in front); centre $s_0=\lvert\operatorname{supp}\beta^*\rvert$ (population, at the current $n$); the same exponent $c_HM$ at both levels; outer probability; data sets without a defined posterior are failures | §1.2; Lean rows Z5–Z9 |
| P4 | Existence and dependence of the constants: $c_H>0$, $M_0\ge1$, $C_1>0$ functions of $(s,A,L,c_\psi,\bar\kappa)$; $C_1$ free of $L$ (Lean: `∃ C1` before `∀ L`; `cH`, `M0` after `L`) | §1.2; Z2, Z3 |
| P5 | Quantifiers: $M\ge M_0$ fixed first, then $n\ge n_0(M)$ | note 1 |
| P6 | Threshold: $C_q=2(s(A+2)+4)/\log2$ explicit; A4–A5 used on the one window $q_n(M)=\min\{p,\lceil C_qM\log n\rceil\}$; $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$ with $n_0^{\rm A}$ a function of the constants (it includes $n\ge3$, $n\ge2s$) and $n_M$ enforcing $M\log n\le\sqrt n$. Lean: `∃ N : ℝ → ℕ` chosen before the laws | §1.2, note 2; Z10 |
| P7 | Note 3 (each clause alone, same $c_H,M_0,n_0(M)$, same exceptional set; density-only = [LS] v1.1; the Lean `_density` mains). Note 5 ($s_0=0$ covered; uniqueness under A2, A5 for $n\ge n_0(M)$). Note 8 (a.s. form when $c_HM>1$, one probability space, both clauses) | §1.5 |
| P8 | Corollary 2(i): hypotheses A9′, A10, candidate A4–A6; display (2) centred at $\lvert S_0^{\mathcal C}\rvert$; constants at $s_{\mathcal C}$ | §1.3 |

**Left free by the statement** (each is an internal choice of the proof):
- the values of $c_H$, $M_0$, $C_1$ and the relations between them ($C_1=132c_H$, $M_0\ge16C_\star^2$: note 4, commentary);
  that $c_H$, $M_0$ are free of $L$ (true in the proof, not claimed);
- the definition of $n_0^{\rm A}$ ($n_{0\star}$, $n_B$, $\lceil6^{1/c_H}\rceil$, $n_R$) and the exact definition of $n_M$;
- the level parametrisation $t=M\log n/C_\star^2$; every intermediate constant: $C_{X,1},\dots,C_{X,8}$, $C_X$, $M_X$,
  $n_X$, $C_T$, $32/33$, $C_\star$, $C'_\star$, $c_\star=\tfrac12$, $c_1=1/576$, $c_2=10^{-5}$, $g_0=c_\psi/8$, $M_E$, $M_C$,
  $c_D$, the power $(4A+1)/(4A+2)$, $\kappa_0$;
- the good event and its factors ($\mathcal E_1,\mathcal E_2(q),\mathcal E_0$; $\mathcal E^{\rm if},\mathcal E^{\rm tr},
  \mathcal E^{\rm int},\mathcal E^{\rm post}$; (G1)–(G3), $\mathcal H_1$, $\mathcal H_2$); the three-part bad set
  $\mathcal U_t$ and its radii; the interfaces (E), (C), (ND) and the cutoff $m_n(t)$ (subject to P6: all sets used lie in
  $q_n(M)$); the order of the union bounds; the larger failure convention ($p_{\rm ret}<p$ charged as failure);
- the measurability route: because of $P^*$, a measurable majorant of the failure set is all that is needed;
- the organisation into lemmas, their generality ($\kappa_0$, $\sigma_*$, arbitrary $P_x$, dropped columns), and where
  they sit (§A.1 or §A.2).

The owner rule (§9) forbids using most of this freedom (events, decomposition, union-bound order stay). The map says
what the statement allows; §3 uses only: generality, constants, organisation, duplication.

**Ambiguities, for the manager.**
- **Q1 (constants).** "Frozen constants": does it cover only what the signed text displays ($C_q$, the window $C_qM+1$,
  $a_0=b_0=0.01$, the dependence sets), or also the proof's boxed formulas $c_H=1/(4C_\star^2)$, $M_0=\max\{1,C_\star^2M_{0\star}\}$,
  $C_1=33/C_\star^2$ and the commentary values ($132$, $33$, $528$)? Later texts quote them: Corollary 3 ([T1] C.7, last
  paragraph) and the paper's Corollary 2G, which cites Theorem 1 "in its explicit-constant form" (per ZA). §3 keeps all
  boxed formulas; only the unprinted value of $C_X$ (hence of $C_\star$) would move under item B2(b) below.
- **Q2 (threshold).** Is the formula of $n_0^{\rm A}$ frozen, or only "a function of the constants"? §3 keeps the formula.
- **Q3 (commentary).** Propositions S and C (A1 l.455–680, 226 lines ≈ 3.8 pp) are not signed. Are they inside the
  length target? ZA reports that Proposition C is also proved in `B_assumptions.tex`.
- **Q4 (place).** May items that only Theorem 1 uses (fixed-design lemma, transfer, contraction bound) move from §A.1
  to §A.2? This changes no mathematics and takes ≈ 5.5 pp out of the 56-page §A.1.

## 2. The present proof on one page

Chain (paper form). $\Rightarrow$ marks what each link delivers to the next.

| # | Link | Where | Lines (pp) |
|---|---|---|---|
| 1 | Posterior algebra: $\Pi(S)\propto w\,\mathsf D_S^{-1/2}(2b_0+\mathrm{SS}_S)^{-(a_0+n/2)}$, conditional laws, $\mathsf D_S$, ridge fit | `lem:B-score`, A0c l.35–126 | 92 (1.5) |
| 2 | Scale reduction to $\alpha^*=0$, $\sigma_*=1$ | `lem:B-scale`, A0c l.128–211 | 84 (1.4) |
| 3 | Window $q_n(M)\le(C_qM+1)\log n$; $n_M$ | `lem:B-window`, A0c l.292–315 | 24 (0.4) |
| 4 | Design event $\mathcal E_1\cap\mathcal E_2(q)\cap\mathcal E_0$: statement, proof (sub-Gaussian facts, net), restatement $\Rightarrow$ columns kept, Gram floor $g_0$ on $q$-sparse sets, (E; $M_E$), (C; $M_C$), (ND; $c_D,m_n(t)$) | A0d l.75–121; A0i l.18–47, 203–400; `lem:B-des` A0e l.1–88 | 47 + 228 + 88 = 363 (6.0) |
| 5 | Auxiliary lemmas of the core (determinants, $\chi^2$, prior weights ×2, ridge forms, mixture density) | A0i l.49–188 | 135 (2.2) |
| 6 | **Fixed-design lemma** (`lem:B-aux-core`): constants; noise event (G1)–(G3); four model classes $\mathcal M_1$ (larger than $m_n(t)$: first moment), $\mathcal M_2$ (between $s_0+j_t$ and $m$: fractional moment with (ND)), $\mathcal M_3$ (small, far: likelihood), $\mathcal M_4$ (small, near: conditional laws) $\Rightarrow$ $P_e[\Pi(\mathcal U_t)>e^{-t/2}]\le2e^{-t/2}$ | A0i l.408–682 | 273 (4.5) |
| 7 | Transfer, sample to population, on $d$-sparse directions (VC relative deviations) | `lem:B-aux-transfer`, A0i l.684–730 | 47 (0.8) |
| 8 | Hellinger bound and in-sample identity | `lem:B-hell`, A0c l.213–290 | 78 (1.3) |
| 9 | **Assembly 1**: contraction bound with remainder (`prop:B-contract`): four events, inclusion "bad set $\subseteq\mathcal U_t$", union bound; general $\sigma_*$, $\kappa_0$ | A0d l.123–158; A0i l.402–406, 732–813 | 123 (2.0) |
| 10 | **Assembly 2**: density-only Proposition th-dist: reading conventions, constants, larger failure convention, `lem:B-D-exc`, Steps 0–5 | A0a l.75–90; A0f (all) | 16 + 216 (3.9) |
| 11 | **Assembly 3**: Theorem 1: conventions, "results used" (I-1)–(I-7), constants, support lemma, joint lemma, Steps 0–5 again, remark, table | A1 l.1–376 | 376 (6.3) |
| 12 | Notes 3, 5, 8; Corollary 2(i) | A1 l.378–453 | 75 (1.2) |
| 13 | Commentary (values of the constants, Propositions S and C) | A1 l.455–680 | 226 (3.8) |
| | **Total** | | **≈ 2,130 (≈ 35.5 pp)**; without commentary ≈ 1,900 (≈ 32 pp) |

Where the length sits: the three assemblies (links 9–11) take **731 lines ≈ 12 pp, one third of the total**, and carry
no estimate of their own. The mathematics is in links 4 (6 pp), 5–6 (6.7 pp) and 7–8 (2.1 pp). Working proofs:
`THM1.md` 995 lines, [PD] 492, [D12] 97, `X.md` 234, [DES] 166. Lean: the import closure of the four mains is at most
≈ 18,000 lines (everything outside `ThmS/`); `Dist/LemmaX*` 6,301, `Dist/Transfer*` 1,306, `Design/*` 2,365,
`ThmD/*` 850.

How the three assemblies relate (checked line by line): link 9 already proves the joint bound with the size clause
(display `eq:B-contract`, $C'_{\rm ct}=33$). Link 10 applies it, drops the size clause by an inclusion (A0f Step 3) and
adds `lem:B-D-exc` to count the design failure once under a larger failure convention. Link 11 repeats Steps 0–5 of
link 10 with the clause kept, and re-proves the good-event inclusion of link 9 as `A1:lem:joint`. A1 says so itself
("unchanged from … Step 1", "Step 4 unchanged, written out", "cross-check").

## 3. Same proof, shortest form

### 3.1 The proof in outline (every step is a present step)

Shared tools kept in §A.1: `lem:B-score`, `lem:B-scale`, `lem:B-window`(a), `lem:B-hell`, the design lemma (sub-Gaussian
facts + `prop:B-conc` with `lem:B-des` merged into it), the auxiliary lemmas (determinants, $\chi^2$, prior weights,
ridge forms, mixture density). Only for Theorem 1, in this order:

1. **Definitions**: (E; $\mathsf B$), (C; $\mathsf B'$), (ND; $c_D,m$), $m_n(t)$, $j_t=\lceil32t/\log n\rceil$.
2. **Lemma X (fixed design, unit noise)**, hypotheses and conclusion as now, for $M_X\log n\le t\le\sqrt n$. Proof:
   Step 1 (signal and noise), Step 2 (noise event (G1)–(G3) and (2a)–(2c)), Steps 3–6 ($\mathcal M_1$–$\mathcal M_4$),
   Step 7.
3. **Lemma T (transfer)** as now.
4. **Proposition (contraction bound)**, unit noise: for $n\ge n_X$ and $M_X\log n\le t\le\sqrt n$,
   $$P^*\Big[\Pi\big\{d_H>C_\star\sqrt{t/n}\ \text{or}\ \lvert S\rvert>s_0^{\rm ret}+33t/\log n\ \big|\ D_n\big\}>e^{-t/2}\Big]\le3e^{-t/2}+P^*\big((\mathcal E^{\rm if}_t)^c\big),$$
   proved as now: the four events, the posterior event with its measurability, the inclusion (size: $32\to33$; sparsity
   $\lvert\operatorname{supp}u\rvert\le d_{\rm tr}$; distance by Lemma T and `lem:B-hell`), the union bound.
5. **Constants**: $(\mathsf B,\mathsf B',c_D)=(M_E,M_C,g_0/(1+g_0))$, $\bar s=s$; $C_\star=(C_X^2+C_X/2+1+C_T)^{1/2}$;
   the boxed $c_H$, $M_0$, $C_1$; $n_0^{\rm A}$, $n_0(M)$; two sentences on dependence.
6. **Proof of Theorem 1** (the Steps 0–5 of A0f, with the event of the theorem). Step 0: what holds at $n\ge n_0(M)$.
   Step 1: scale. Step 2: $t=M\log n/C_\star^2$ is in the range. Step 3: $C_\star\sqrt{t/n}=\epsilon_n$,
   $33t/\log n=C_1M$, $e^{-t/2}=n^{-2c_HM}$ and $s_0^{\rm ret}\le s_0$, so the failure event of the theorem is contained in
   the event of the display. Step 4: $\mathcal E^+_{\rm des}(q_n(M))\subseteq\mathcal E^{\rm if}_t$ and
   $P^*(\mathcal E^{+c}_{\rm des})\le5n^Ae^{-c_2n/L^4}$. Step 5: the display, then ($\alpha$), ($\beta$).
7. **Notes 3, 5, 8** and **Corollary 2(i)**.

Step 5 uses the display itself, as A0f's opening paragraph announces. The display has one remainder, so the design
failure is counted once without `lem:B-D-exc` (ZA, finding 1; I checked the inclusion: off the proof domain a data set
has $p_{\rm ret}<2$, which is in $(\mathcal E^{\rm if}_t)^c$, or a constant response, which is null inside the proof of
Lemma X).

### 3.2 Old ↔ new correspondence

Kinds: T = TANGENT, D = DUPLICATE, I = INLINE, B = BOOKKEEPING, W = WRITING, C = EXACT-CITATION.

| # | Step | Present: where, lines | New form, target lines | Kind | Why the mathematics is unchanged |
|---|---|---|---|---|---|
| K0 | Conventions; "results used" (I-1)–(I-7) | A1 l.1–45 (45); l.47–150 (104) | 14 lines of notation ($B_n$, $\mathfrak F_n$); each lemma cited where it is used | D, T | (I-1)–(I-7) restate statements of A0c, A0d, A0e, A0i; (c2), (c3) are declared cross-checks. No step is touched |
| K1 | Scale reduction | `lem:B-scale` (84); applied in A0i l.805–812, A0f Step 1 and (R-d), A1 Step 1 (≈ 32) | Lemma ≈ 60; applied once (Step 1, 6 lines); the contraction bound stated for unit noise | D, T, W | Same lemma, same role, same $(a_\circ,\sigma_\circ)=(\alpha^*,\sigma_*)$. Three applications become one. General $\sigma_*^2$ in the contraction bound is never consumed |
| K2 | Window and range | `lem:B-window` (24); A0f Step 0; A1 Step 0 | (a) ≈ 10 (shared with Theorem 2); (b) inlined in Step 0 (2 lines) | D, I | Same inequality $q_n(M)\le(C_qM+1)\log n$, same $n_M$ |
| K3 | Design event, probability | A0d l.75–121 (47); A0i l.18–47 (30), l.203–400 (198); `lem:B-des` A0e l.1–88 (88) | One statement in front of its proof (≈ 34); sub-Gaussian facts ≈ 28; proof ≈ 160 | D, T, W | Same events $\mathcal E_1$, $\mathcal E_2(q)$, $\mathcal E_0$, same bounds $4pe^{-c_1n/L^4}$, $e^{-c_1n/L^4}$, $e^{-c_2n/L^4}$, same net argument. Cut: the statement given three times (A0d, A0e, (I-3)); the pass-through proof of `lem:B-des`; three remarks; the upper-tail bound proved in (a) and again in (b). Label `lem:B-des` kept (Corollaries 2G, 3) |
| K4 | Interfaces (E; $M_E$), (C; $M_C$), (ND; $c_D,m_n(t)$) on the design event | Def. A0d l.48–73 (12 on path); A0f Step 4 (11); A1 Step 4 and (I-6) (36) | Definitions once (10); verification once (Step 4, 8 lines) | D, W | Same three conditions, same constants, same verification ($\mathcal E_0$ and A6; floor at $T=S_0$; window arithmetic (g)) |
| K5 | Lemma X: constants | A0i l.408–440 (33) | ≈ 20 | B, T | See B2, B3. Every inequality used is still checked from the definitions; dependence sets unchanged |
| K6 | Lemma X: statement, notation | A0i l.442–470 (29) | ≈ 22 | T, W | $t\le\sqrt n$ in place of $t\le n^{1-\kappa_0}$ (only $\kappa_0=\tfrac12$ is consumed) |
| K7 | Step 1: signal and noise | l.472–490 (19) | ≈ 14 (≈ 9 with B5) | W | Same three bounds on $\mathsf Q_S$, $\mathsf Q_{S_0}$, $\mathsf Q_{S_0}-\mathsf Q_{S_0\cup J}$ |
| K8 | Step 2: noise event, (2a)–(2c), partition | l.492–530 (39) | ≈ 32 | W | Same event, $P_e(\mathcal G_t^c)\le4e^{-t}$, same four classes |
| K9 | Step 3: $\mathcal M_1$ | l.532–561 (30) | ≈ 25 | W | Same first-moment argument with the mixture density, same $\mathcal H_1$ |
| K10 | Step 4: $\mathcal M_2$ | l.563–609 (47) | ≈ 40 | W | Same reduction $S\mapsto S\cup S_0$, same fractional moment, (ND) with Jensen, same $\mathcal H_2$ |
| K11 | Steps 5, 6, 7: $\mathcal M_3$, $\mathcal M_4$, conclusion | l.611–682 (72) | ≈ 59 | W | Same thresholds, same conditional laws, same count $7e^{-t}\le e^{-t/2}$, $6e^{-t}\le2e^{-t/2}$ |
| K12 | Auxiliary lemmas of the core | A0i l.49–188 (135) | ≈ 105 | D, W | `lem:B-aux-prior` and `lem:B-aux-tail` both start from $w(k+1)/w(k)$; tail(b) is prior(a) at $k=0$; tail(c) contains prior(b). One lemma. Shared with Theorem 2 and Corollary 2G |
| K13 | Transfer | l.684–730 (47) | ≈ 40 | W | Same VC argument and citations (Sauer; relative deviations). Stays a lemma: its method differs from everything around it |
| K14 | Hellinger bound, in-sample identity, intercept event | `lem:B-hell` (78); $\mathcal E^{\rm int}_t$ inside link 9 | ≈ 62 (≈ 54 with a citation) | W, C? | Same bound. The closed form of the affinity of two normal laws (12 lines) may be cited if CIT finds it stated exactly. Part (a) keeps its general target (Theorem 3) |
| K15 | Contraction bound (assembly 1) | A0d l.123–158 (36); A0i l.402–406, 732–813 (87) | Statement ≈ 16; proof ≈ 60 | T, D, W | Same four events, same inclusion, same union bound $e^{-t}+2e^{-t}+2e^{-t/2}$. Cut: general $\sigma_*^2$ (9 lines; K1), general $\kappa_0$, the relay "Moreover …" of the constants |
| K16 | Assembly 2 and 3 | A0f (216); A1 l.152–376 (225) | Proof of Theorem 1, Steps 0–5: ≈ 50 | D, T, I | See B1. One run of Steps 0–5. Removed copies: `A1:lem:joint` (third copy of the inclusion of K15); `lem:B-D-exc`(c3) (second copy of the union bound of K15); (b) (null constant response, already in Lemma X). Tangents: (R-a)–(R-d), the larger failure convention, the uniformity remark, the table of assumptions |
| K17 | Constants of the theorem | A0f l.28–45 (18); A1 l.152–196 (45) | ≈ 12 | B, D, I | Same boxed formulas, same $n_0^{\rm A}$, $n_0(M)$. $C_X$ does not depend on $\bar s$ and $M_X$, $n_X$ are nondecreasing in it, so "maximum over $k\le s$" is the lemma at $\bar s=s$. `A1:lem:dep` becomes two sentences |
| K18 | Collect: ($\alpha$), ($\beta$) | A0f Step 5; A1 Step 5 | inside K16 | D | Same two inequalities, once |
| K19 | Note 3; Proposition th-dist | A1 l.380–383 (4); A0a l.75–90 (16) | 3 + 3 | D | The density-only statement is the monotonicity of the posterior in the event (as in Lean `density_failure_subset`). Label `thm:th-dist` kept for A0h (redirect list) |
| K20 | Note 5 (uniqueness) | A1 l.385–410 (26) | ≈ 11, as a paragraph | I, W | Same argument: $\operatorname{Var}(x_T^\top\delta_T)=0$ with $\lvert T\rvert\le2s$ inside the A5 window |
| K21 | Note 8 (almost sure) | A1 l.412–421 (10); A0f Remark (8) | ≈ 5 | D, W | Same Borel–Cantelli step; the second copy goes |
| K22 | Corollary 2(i) | A1 l.423–453 (31) | ≈ 10 | D, W | Item 1 kept. Items 2–4 are `lem:B-red`(a)–(d) (A0h, kept) and "apply Theorem 1". The todo goes |
| K23 | Commentary | A1 l.455–680 (226) | 0 on the path (Q3) | T | Nothing in the proof uses it |

`lem:B-score` (92 → ≈ 80, W) is shared with every result and is not T1's to restructure.

### 3.3 Borderline questions, decided

**B1. Proving Theorem 1 once and deleting the second run (A0f against §A.2): a duplicated step. Yes.**
- The two runs have the same steps in the same order with the same lemmas; A1 documents the identity step by step.
- The only difference is the event: A0f weakens the display of the contraction bound to $\{d_H>\epsilon_n\}$; A1 keeps
  the event the display already has. Keeping it is the original step, not a new one.
- The density-only statement follows from the joint one with the same $c_H$, $M_0$, $n_0(M)$ and the same exceptional
  set (note 3). Lean is already built this way: one proof, two one-line corollaries, no counterpart of `lem:B-D-exc`,
  `A1:lem:support` or `A1:lem:joint`.
- Which run survives: A0f's skeleton (apply the display), with the event of the theorem. Step numbers 0–5 stay, which
  matters because the paper's Corollary 2G cites "Step 1" (ZA).
- Condition: `thm:th-dist` keeps a three-line statement (cited four times in A0h), and A0h's proof of the old
  `cor:th-many`(i) is redirected to Corollary 2(i). Both go on the LATER redirect list.

**B2. Fewer constants than $C_{X,1},\dots,C_{X,8}$: bookkeeping, in two grades.**
- (a) *Values kept.* Inline the constants used once ($C_{X,6}$; $C_{X,1}=3A+5$ written out). Saves ≈ 4 lines. No value
  moves. Certainly allowed.
- (b) *Values coarsened.* $C_{X,4}\le C_{X,3}$, so one constant $c_1:=34(3A+5)+3$ bounds both $\lVert P_Se\rVert^2/t$ and
  $x_{\lvert S\rvert}/t$. With $\Lambda:=\max\{32c_1,\,8\bar{\mathsf B},\,48/\log2\}$ in place of $C_{X,5}$: $C_{X,6}\le2\Lambda$,
  $C_{X,7}:=2(2b_++2\Lambda+11)$ and $C_X:=\max\{4(71+c_1+\Lambda),\,C_{X,7}\}$. Ten names become seven
  ($C_{X,2}$, $c_1$, $\Lambda$, $C_{X,7}$, $C_X$, $C_{X,8}$, $M_X$). Each new constant dominates the one it replaces and
  every use is an upper bound or the threshold between $\mathcal M_3$ and $\mathcal M_4$ (any value at least the maximum
  works; the bracket in Step 5 is still at least $\tfrac14$). Saves ≈ 13 lines. No step, event or dependence set changes; the boxed formulas and note 4 stay true word for word
  ($C_1=132c_H$, $C_1\le33$, $M_0\ge16C_\star^2$ do not depend on the value of $C_X$). The unprinted value of $C_\star$
  moves. I count this as bookkeeping; it waits on Q1.

**B3. Lemma X and the contraction bound only at the generality consumed: a tangent cut. Yes, with one exception.**
- $\kappa_0\in(0,1)$: only $\kappa_0=\tfrac12$ is used. Cut ($t\le\sqrt n$; the condition on $n_X$ becomes $\sqrt n\ge C_{X,7}^2$).
- General $\sigma_*^2$ in the contraction bound: Step 1 of the theorem has already set $\sigma_*=1$. Cut (also a
  duplicate of K1).
- Reading conventions (R-a)–(R-d) and the maximum over $k\le s$: they exist only because the bound is stated more
  generally than it is used. Cut (K17).
- Exception: keep $\mathsf B$, $\mathsf B'$, $c_D$ as symbols in Lemma X. A statement about a fixed design should not
  carry $\bar\kappa$ and $c_\psi$, and substituting them saves nothing. Their values are fixed once, in "Constants".
- To check before writing: that no later paper proof cites Lemma X or the contraction bound at $\kappa_0\ne\tfrac12$ or
  $\sigma_*\ne1$. In the tex, `lem:B-aux-core`, `lem:B-aux-transfer` and `prop:B-contract` are cited only in A0b, A0d,
  A0f, A0i, A1 (grep), so the answer should be no.

**B4. Single-use lemmas.**

| Lemma | Used by | Inline? |
|---|---|---|
| `lem:B-D-exc` (a), (b), (c) | A0f, A1 | Gone: (a) is one clause of the design lemma, (b) is inside Lemma X, (c) is cross-checks |
| `A1:lem:support` | A1 | Yes: one sentence in Step 3 ($S_0^{\rm ret}\subseteq S_0$) |
| `A1:lem:joint` | A1 | Gone (copy of K15) |
| `A1:lem:dep` | A1 | Yes: two sentences in "Constants" |
| `A1:lem:uniq` (note 5) | A1 | Yes: a paragraph |
| `lem:B-window`(b) | Theorem 1 | Yes: Step 0 |
| `lem:B-des` | A0f, A1; Corollaries 2G, 3 | Merge into the design lemma; keep the label |
| `prop:B-contract` | Theorem 1 only, once A0f is gone | **Keep as a proposition.** It is the main lemma of the assembly; the proof of the theorem stays at 50 lines and reads as A0f does now. Inlining would save ≈ 15 lines and make the proof one long argument |
| `lem:B-aux-core`, `lem:B-aux-transfer` | `prop:B-contract` | No: main lemmas |
| Definitions (C), (ND), $m_n(t)$ | Lemma X | Move next to Lemma X (Q4) |

**B5. One more borderline item: the matrix $\mathsf W_J$ of Step 1.** Step 4 uses $\mathsf W_J$ only through
$0\preceq\mathsf W_J\preceq P_{S_0\cup J}$ (eigenvalues in $[0,1]$, rank at most $s_0+j$). The proof already has
$\mathsf Q_{S_0}\le\lVert\mathsf e\rVert^2+\bar{\mathsf B}$ (Step 1) and
$\mathsf Q_S\ge\lVert\mathsf e\rVert^2-\lVert P_Se\rVert^2-\bar{\mathsf B}$ ((2b)). Subtracting gives
$\mathsf Q_{S_0}-\mathsf Q_{S_0\cup J}\le\lVert P_{S_0\cup J}e\rVert^2+2\bar{\mathsf B}$, and Step 4 runs unchanged with
$P_{S_0\cup J}$ in place of $\mathsf W_J$. This drops an intermediate bound that is sharper than what is used (§8.1 lists
"sharper than needed" as OFF); no event, class, moment or union bound changes. Saving ≈ 5 lines and one display. I would
allow it; a strict reader may call it a changed estimate, so it needs the lead's ruling. Not counted in §4.

Not proposed: replacing (ND) by the per-set bound (DG) (it changes an interface; 5 lines); narrowing (G3) to
$\lvert S\rvert\le s_0+j_t$ (it changes an event).

**Lean.** The Lean proof already has the shape of §3.1: `dist1_good` is the display with remainder, and
`ThmD/Proof.lean` is one assembly. So this shortening is mostly a paper matter. Lean deltas for the Lean Dept: the
regrouped constants if B2(b) (`Dist/LemmaX/Constants.lean`, 398 lines; `Dist1/Numeric.lean`, 166); $\kappa_0$ if Lean
carries it; `Contrast*.lean` (401 lines) if B5. The signed Lean statements are untouched.

## 4. Target, and where the rule bites

**Target for the same-proof form** (60 lines per page; commentary K23 not counted on either side).

| Part | Present | Target |
|---|---|---|
| Only Theorem 1 uses it: K0, K4–K11, K13, K15–K22 | ≈ 1,140 lines ≈ 19 pp | ≈ 450 lines ≈ 7.5 pp |
| Shared tools on the path: `lem:B-score`, K1 (lemma), K2, K3, K12, K14 | ≈ 780 lines ≈ 13 pp | ≈ 540 lines ≈ 9 pp |
| **Total** | **≈ 1,920 lines ≈ 32 pp** | **≈ 990 lines ≈ 16.5 pp** |

- With today's placement (Lemma X, Lemma T and the contraction bound stay in §A.1): §A.2 goes from 12 pp (8.2 pp
  without the commentary) to **≈ 2 pp** (≈ 110 lines: notation, constants, Steps 0–5, notes, corollary), and the part
  of §A.1 on Theorem 1's path from ≈ 24.5 pp to **≈ 14.5 pp**.
- With Q4 (those three items move to §A.2): §A.2 ≈ 7.5 pp, §A.1 on the path ≈ 9 pp; §A.1 loses ≈ 15 pp in all (A0f,
  the three moved items, the merged restatements).
- About 620 of the ≈ 930 lines saved come from the assemblies and what hangs on them (K0, K15–K22). The estimates
  themselves (K5–K14) shrink by about one fifth; they are already tight. K3 shrinks by more because its statement is
  printed three times. All targets are estimates from line counts, not from a written draft.

**Order of work.** (1) Rulings on B1 and Q1–Q4. (2) K16–K18: write the one proof of Theorem 1 from A0f; check the
redirect list (A0h, Corollary 2G's citations of "Step 1" and the constants, Corollary 3). (3) K15, K5–K11 at the
consumed generality. (4) K3–K4 with the T2 lead (the design lemma is shared). (5) K12, K14, K1 (writing only).

**Check first.** (i) Every use of `thm:th-dist`, `lem:B-D-exc`, `prop:B-contract`, `lem:B-des` in A0h, A4, A5 and in
the working proofs COR2G.md, COR3.md, since B1 removes or restates them. (ii) That the display covers the failure
convention exactly (done above; ZA agrees). (iii) $C_X$ free of $\bar s$ (true in the tex: $C_{X,2}$ and $C_{X,8}$
carry $\bar s$, and neither enters $C_X$).

**The three places where the rule bites hardest** (savings that exist only as route changes; details in §5).
1. **Transfer.** The design event already contains the inequality the transfer needs, without remainder; the VC lemma
   and $C_T$ stay only because the proof must not be replaced (O1).
2. **Three design events where one would do.** $\mathcal E_1$ and $\mathcal E_0$ follow from a two-sided form of
   $\mathcal E_2(q)$ whose upper half the present proof of $\mathcal E_2(q)$ already establishes (O2).
3. **Theorem 1's and Theorem 2's fixed-design lemmas.** Same decomposition, two techniques, two proofs of the
   large-model step. This is the largest remaining block of §A.1 and of Lean (O3).

## 5. Owner options (route changes; listed, not adopted, nothing built on them)

**O1. Transfer from the design event.** On $\mathcal E_2(q)$, for $u$ supported on at most $q$ predictors,
$E_x(a+u^\top x)^2\le\tfrac2n\sum_i(a+u^\top x_i)^2$ (write $a+u^\top x=\tilde a+w^\top\zeta$). With
$\lvert\operatorname{supp}u\rvert\le2s_0+j_t\le q_n(M)$ this gives
$d_H^2\le(\sigma^2-1)^2+\tfrac12\{\bar\varepsilon^2+\lVert\hat\mu-\mu\rVert^2/n\}$ with no $\eta_n^2$. Saves Lemma T
(≈ 45 lines, 0.75 pp), $C_T$, the event $\mathcal E^{\rm tr}_t$, and `Dist/Transfer*` in Lean (1,306 lines). Route change:
it replaces the proof of the transfer step and removes an event. N1 found the same independently.

**O2. One two-sided design event.** Step 3 of the proof of `prop:B-conc`(c) also gives
$n^{-1}\sum_i(a+w^\top\zeta_i)^2\le\tfrac52\{a^2+\operatorname{Var}(w^\top\zeta)\}$ on the same event. Then the column
scales ($w=e_j$), the signal energy ($w=\beta^*\circ\operatorname{sd}$) and the Gram floor follow on that one event,
with probability $e^{-c_2n/L^4}$ and no factor $p$. Saves `prop:B-conc`(a) and the probability part of (b) for
Theorem 1 (≈ 55 lines). Route change: a different good event. Shared: Theorem 2 needs $d_j^2\le2\operatorname{Var}(x_j)$
exactly (it enters $C_{\rm sel}$, a signed constant), so a joint version needs a finer net.

**O3. One fixed-design frame for Theorems 1 and 2.** `lem:B-aux-core` and `lem:B-aux-fd` share the noise event, the
bounds on $\mathsf Q$, the large-model step (two different derivations of the same denominator bound) and the superset
step (fractional moment against truncated first moment). Theorem 2's truncated moment also gives Theorem 1's cut
$s_0+\lceil32t/\log n\rceil$ (checked in outline: the Occam factor $(C\log n/n)^{j/2}$ over $j>j_t$ is at most $e^{-8t}$).
Estimated saving ≈ 80–110 lines of §A.1 and ≈ 2,000 Lean lines (`LemmaX/Moment.lean` alone is 1,369). Route change: a
replacement proof of Step 4, and a joint T1–T2 rewrite.

**O4. A smaller noise event and no interface (C).** (G3) can be replaced by Cauchy–Schwarz inside
$\operatorname{col}(X_{S\cup S_0})$ using (G2): $\mathsf Q_S\ge\tfrac12\mathsf d_S+\lVert\mathsf e\rVert^2-2\lVert P_{S\cup S_0}e\rVert^2$.
(C; $M_C$) can be replaced by the ridge bound of `lem:B-score`(f) with the floor $g_0$ on $S_0$. Saves ≈ 15–20 lines and
≈ 300–500 Lean lines. Route change: a different good event and one interface fewer.

**O5. A general posterior-contraction theorem (judgment only; CIT-B checks).** Not an exact citation. The posterior is
not the posterior of a fixed prior in an i.i.d. model (empirical standardisation, prior scale $b_0s_y^2$, plug-in
intercept); Ghosal–Ghosh–van der Vaart (2000, Theorem 2.1) and Ghosal–van der Vaart (2017, Theorems 8.9, 8.11) conclude
convergence in probability, without the two levels $n^{-c_HM}$; Castillo–Schmidt-Hieber–van der Vaart (2015) has known
variance, Laplace-type slabs, a fixed design, bounds in expectation, and a size bound that is a multiple of $s_0$.

**O6. Statement-level options** (weaker conclusions; not shortenings under the charter). In-sample prediction and
variance in place of $d_H$: removes K13, K14, the intercept event and most of K1 (≈ 2.5 pp). The form without A5 with
size $s_0+O(M\log n)$: removes $\mathcal M_2$ and (ND).

## 6. Risks of the same-proof form

- **Later results.** Corollary 2G (paper) cites Theorem 1's constants, "Step 1" and the design events; Corollary 3
  cites `lem:B-des`, `lem:B-hell`, `lem:B-red`; A0h cites `thm:th-dist`. All are kept or redirected (B1, B4); the list
  must be checked before any label is removed.
- **Shared tools.** `lem:B-score`, `lem:B-scale`, `lem:B-hell`, `prop:B-conc`, the auxiliary lemmas: writing changes
  only, with the T2 lead for K3 and K12.
- **Frozen statement.** Not touched. Under B2(a) every constant keeps its value. Under B2(b) only the unprinted value
  of $C_X$ moves (Q1).
- **Rigour.** No estimate is replaced. The removed pieces are copies, cross-checks and unused generality; what they
  duplicated is still proved once.
