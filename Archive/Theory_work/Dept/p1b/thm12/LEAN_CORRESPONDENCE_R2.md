# Lean correspondence check: rebased Pod 2 bundle (R0, R1, R2, R3) against the gated Lean route

Review sub-agent (Opus 5.5, high), 2026-12-09. Read-only. Nothing was built, no file outside this one was written, and nothing was committed.

- **Paper:** `theory/p1b-thm12-core-r2` @ `37774167`, `git diff origin/main HEAD -- Manuscript/`. The files are `A0r_frame.tex` (R0), `A2_thm2.tex` (R2), `A1_thm1.tex` (R1), `A0e_design.tex` (R3, plus the quadratic form of `lem:B-gram`) and the removal of `A2:weights`(d) in `A0t_tools.tex`. The paper branch changes no file under `Lean/`.
- **Lean:** gated commit `0452d4495` (cold FINAL PASS, NOTS job 3169840). It was read with `git show` / `git grep`. The branch tip `5699e7e96` differs from it only in `Lean/tasks/P1B_THM12/*` and in scripts (checked: 5 files, +181/−8, no source).
- **Pod notes used:** `HANDOFF.md`, `W_C2A.md` §6, `W_C2B.md` §6, `W_C2C.md` §5, `Lean/tasks/P1B_THM12/{PLAN,STATUS}.md`, `Lean/PAPER_DELTA.md` (row SH-O1a), `Lean/DECISIONS.md` (O1a), and the shape-change record of commit `5699e7e96`.

**Status key.**
- **SAME:** the same statement or step, with the same hypotheses and the same constant shape.
- **LEAN FINER:** Lean proves the paper's claim under weaker hypotheses, or with a better constant.
- **DOCUMENTED DIFFERENCE:** the result is the same but the route or an intermediate constant differs, and a Lean docstring or pod memo records the difference.
- **MISMATCH:** the paper claims something the Lean route does not prove, or uses a different hypothesis or constant shape.

All `file:line` references are at `0452d4495`, relative to `Lean/SmcBvs/`.

## 0. Summary

| Block | SAME | LEAN FINER | DOC. DIFF. | MISMATCH |
|---|---:|---:|---:|---:|
| R0 frame (`A0r:*`) | 8 | 5 | 0 | 0 |
| Thm 2 (R2: Parts B, C, D; `lem:B-gram`) | 21 | 1 | 1 | 0 |
| Thm 1 (R1: `lem:B-aux-core`, constants, Steps 0–5, O1a) | 21 | 1 | 3 | 0 |
| R3 (`lem:B-des`(v), `def:B-fd`, removals) | 4 | 0 | 0 | 0 |
| **Total (65 rows)** | **54** | **7** | **4** | **0** |

**There is no MISMATCH.** Every paper step is proved by the gated Lean route with the same hypotheses, or weaker ones. All printed constant shapes agree with Lean: $C_X^\circ=(\sqrt H+\sqrt{32})^2$ with $H=35(3A+5)+6$; $C_\star=(C_X^2+C_X/2+1)^{1/2}$; $c_H=1/(4C_\star^2)$; $C_1=33/C_\star^2$; $M_0=\max\{1,C_\star^2M_{0\star}\}$; $C_w=C_qC_\star^2+1$; the five $n_0$ conditions of Part C; and $C_w=C_q+1$ in Part D. The six locked headers are byte-identical (§5).

The four documented differences and the seven LEAN FINER rows are intermediate. None of them changes a statement, a hypothesis or a printed constant. §6 lists two optional paper wordings and two memo or Lean-doc staleness items. None of them blocks the bundle.

## 1. R0: the frame (`A0r_frame.tex`, §A.1.6)

| # | Paper step | Lean declaration(s) (file:line) | Status | Note |
|---|---|---|---|---|
| F1 | `A0r:sec`: setting ($CX=X$, all $p$ columns, $e\sim N_n(0,I)$, contrasts); (E; $\mathsf B$); (F; $g_0,q$) with $s_0\le\min(q,K)$; $c_D=g_0/(1+g_0)$ | `Frame.cD` Frame/Comp.lean:31; hypotheses `hnc` (non-constant columns), `hmu` (E), `hfl` / `FW` Design/B2.lean:51 (F); `capK` | SAME | Lean writes (F) as `∀ T, T.Nonempty → T.card ≤ q → g₀ ≤ λ_min`. Since $T\subseteq[p]$, this is the paper's $1\le|T|\le\min(q,p)$ |
| F2 | `A0r:joint`: the response-scale posterior, and $\Pi(S)=\ell(S)/\sum_\Omega\ell\le\ell(S)/\ell(S_0)$ | `postProb` Posterior/Basic.lean:49 (Bayes' formula by definition); `LX.ell` Dist/LemmaX/P1.lean:29; `TS.lr_eq` ThmS/FD/Frame.lean:206; `TS.postProb_le_sum_lr` ThmS/FD/Frame.lean:235; the rescaling $(\vartheta,\tau^2)\mapsto(s_y\vartheta,s_y^2\tau^2)$ is `frD_rescale` (private) Frame/TestDraw.lean:234 | SAME | No single Lean lemma states the joint posterior. It is the definition plus the closed form, and the rescaling is proved where it is used (test (b)). Lean's `ell` carries the normalised prior $w(\lvert S\rvert)/W_K$, so ratios are identical |
| F3 | `A0r:comp`(a): $\ell(S)/\ell(S\cup S_0)\le(2p\sqrt{n+1})^j$ with $j=\lvert S_0\setminus S\rvert$ | `Frame.comp_a` Frame/Comp.lean:126 | SAME | Lean states it as $(2p)^j(n+1)^{j/2}$ |
| F4 | `A0r:comp`(b): $Q^c_S\ge\lVert(I-P_S)y_c\rVert^2$; for $D\supseteq S_0$, $(I-P_D)y_c=(I-P_D)e_c$ and $Q^c_D\ge\lVert e_c\rVert^2-\lVert P_De_c\rVert^2$ | `Frame.comp_b_ge` Comp.lean:174; `Frame.comp_b_sup` Comp.lean:183 | SAME | |
| F5 | `A0r:comp`(c): under (F), for $D\supseteq S_0$ with $1\le\lvert D\rvert\le q$, $Q^c_D\le\lVert(I-P_D)e_c\rVert^2+\mathsf h$, $\mathsf h=(1+1/g_0)\lVert y_c\rVert^2/(n+1)$; empty case | `Frame.comp_c` Comp.lean:207; `Frame.comp_c_empty` Comp.lean:254; `Frame.hRem` Comp.lean:34 | LEAN FINER | Lean needs the floor on $D$ only, not (F) on the whole window |
| F6 | `A0r:comp`(d): $\lVert\theta^*\rVert^2\le n\mathsf B/g_0$; $Q^c_{S_0}\le\lVert e_c\rVert^2+\rho$, $\rho\le\bar\rho=\mathsf B(1+1/g_0)$ | `Frame.comp_d` Comp.lean:272; `Frame.rhoBar` Comp.lean:40 | SAME | Lean states the bound with $\bar\rho$ directly; the paper uses only $\bar\rho$ downstream (in $c_{\rm den}$). Lean needs the floor on $S_0$ only |
| F7 | `A0r:comp`(e): under (F), $D_{S\cup J}/D_S\ge[c_D(n+1)]^{\lvert J\rvert}$ for disjoint $S,J$ with $\lvert S\cup J\rvert\le q$, **and** $P_{S\cup J}-P_S$ is an orthogonal projection of rank $\lvert J\rvert$ | `Frame.comp_e` Comp.lean:315 (determinant; floor on $S\cup J$ only); rank: `TS.projDiff_trace` ThmS/FD/Chi.lean:197 (trace $\le\lvert T\setminus S\rvert$, no floor needed), `projDiff_isHermitian`, `projDiff_idem` | LEAN FINER | Lean does not use the "rank exactly $\lvert J\rvert$" clause. Its χ² step (`TS.chi_trunc` Chi.lean:74) needs only rank $\le\lvert J\rvert$ and $\lvert J\rvert\le\tau$. The paper's clause is true, since the floor gives full column rank on $S\cup J$. See §6 (P1) |
| F8 | `A0r:noise`: $\mathcal H_x(\bar d)$ = (N1) and (N2) for $1\le\lvert T\rvert\le\min(\bar d,p)$; $P_e(\mathcal H^c)\le3e^{-x}$ | `Frame.N1`, `Frame.N2`, `Frame.NoiseEvent` Frame/Noise.lean:22,25,31; `Frame.noiseEvent_bad_le` Noise.lean:185; `measurableSet_noiseEvent` :34 | SAME | Same union-bound level $z=x+k(1+\log p)$ |
| F9 | `A0r:noise`, last clause: under (E), $s_0\le\bar d$ and the smallness condition, $N/2\le\lVert y_c\rVert^2\le3(\mathsf B+1)N$, $b\in[b_-,b_+]$, $b_+=3b_0(\mathsf B+1)$, $\mathsf h\le\bar{\mathsf h}=3(\mathsf B+1)(1+1/g_0)$ | `Frame.noiseEvent_scale` Noise.lean:246; `Frame.hBar` Comp.lean:37; `Frame.bplusF` / `bplusF_eq_LX` Frame/Test.lean:35,37 | SAME | `LX.Bev _ (3B/2)` is $b\in[b_-,b_+]$, with $b_+=$ `LX.bplus (3B/2)` $=3b_0(\mathsf B+1)$, as `W_C2A` §6 item 3 asked |
| F10 | `A0r:test`(a): $\mathsf m_{b_+}(S_0;x)\ge c_{\rm den}D_{S_0}^{-1/2}\nu^{-1/2}\mathsf f(x)$ for every $x$, with the Gamma lower bound | `Frame.gamma_lower` Test.lean:150; `Frame.evidence_lower` Test.lean:322 ("for EVERY ε"); `cdenF`, `kappaF`, `Dn` Test.lean:44,41,58 | LEAN FINER | The paper assumes (E) and (F); Lean needs (E) and the floor on $S_0$ only. $c_{\rm den}$, $\kappa$ and $\mathsf D_n$ match the paper's formulas exactly |
| F11 | `A0r:test`(b): $E_e[\mathbf 1_{\mathcal G}(y_c)\Pi(\mathcal U)]\le\mathsf D_n\sum_\Omega w\int\mathbf 1_{\mathcal U}Q_{S,\theta,v}(\mathcal G)K_{b_-,S}$ for Borel $\mathcal G\subseteq\{b_-\le b\le b_+\}$ and a data-free Borel draw set $\mathcal U$ | `Frame.testing_draw_set` Frame/TestDraw.lean:825; `Frame.Qlaw`, `Qlaw_le_one` Frame/Qlaw.lean:18,22 | LEAN FINER | Floor on $S_0$ only. The draw set acts on the response-scale draw $(s_y\theta,s_y^2v)$, as in `A0r:joint`. Measurability of $\mathcal G$ and $\mathcal U$ are explicit hypotheses (the paper's "Borel") |
| F12 | `A0r:test`(c): the model-set form, bound $\mathsf D_n\sum_{\mathcal E}w$ | `Frame.testing_model_set` Test.lean:415 | LEAN FINER | Floor on $S_0$ only. $\mathcal G$ is given in noise coordinates, which is equivalent to the paper's response-coordinate $\mathcal G$ |
| F13 | Last sentence of `A0r:test`: $\mathsf D_n\le2\kappa^2\sqrt n(2p)^{s_0}(n+1)^{s_0/2}/c_{\rm den}$ | `Frame.Dn_le` Test.lean:349 | SAME | |

## 2. Theorem 2 (R2: `A2_thm2.tex` Parts B–D; `lem:B-gram`)

| # | Paper step | Lean declaration(s) (file:line) | Status | Note |
|---|---|---|---|---|
| T1 | `lem:B-gram`, first inequality of `eq:B-aux-centred`: $u^\top G_Tu\ge\frac n2(\Theta_Tu)^\top\mathrm{Corr}(x_T)(\Theta_Tu)$ on $\mathcal E_1\cap\mathcal E_2(q)$, $\lvert T\rvert\le q$ | `gram_quad_one` Design/B2.lean:156 | SAME | $\tilde u$ = zero-padding of $(\sigma_k/\hat s_k)u_k$ = $\Theta_Tu$ (`W_C2A` §6, new lemma 1) |
| T2 | `lem:B-gram`, second inequality and $\lambda_{\min}(G_T)\ge\frac n4\lambda_{\min}\{\mathrm{Corr}(x_T)\}$ | `gram_floor_one` B2.lean:232 (statement unchanged; now a corollary of `gram_quad_one`); `FW_of_Edes` B2.lean:625 | SAME | Lean writes the floor as $c_\psi/n\le\lambda_{\min}(\Gamma_T)\Rightarrow c_\psi/4\le\lambda_{\min}(G_T)$ for any $c_\psi>0$, which is the paper's form with $c_\psi=n\lambda_{\min}$ |
| T3 | `A2:design` (o), (i), (ii), (vii): $P(\mathcal A_n^c)\le5pe^{-c_2n/L^4}$; $p_{\rm ret}=p$, $\mathrm{supp}\,\theta^*=S_0$, $s_0\le K$; (E; $M_E=2\bar\kappa$) | `TS.PD.design_step` ThmS/Design.lean:174 (first conjunct, fields `nonconst`, `card_S0`, `S0_le_K`, `energy`); `ldes_window` Design/BR.lean:403; `Agood` Design.lean:57 | SAME | The onsets are $n\ge\max\{3,2s,n_B,n_{C_q+1}\}$ (`nWindow`, `nB`, `2*s`) |
| T4 | `A2:design`(iii): (F; $g_0=c_\psi/8$, $q_n$) | `design_step` field `floor` ← `DesConclusions` (iii) `FW … (cψ/8)` (BR.lean:377) ← `FW_of_Edes` | SAME | `gram_floor_one` gives $c_\psi/4$; `DesConclusions` records $g_0=c_\psi/8$, the paper's $c_\psi/4\ge g_0$ |
| T5 | `A2:design`(iv) (W): $s_0\le q_n\le\min\{p,(C_q+1)\log n\}$, and $q_n=p$ or $2^{q_n}\ge n^{s_0(A+1)+1}$ | `design_step` fields `window_lo`, `window_hi`, `window_tail`; `window_tail_bound` Design.lean:61; `card_le_qwin` BR.lean:352; `qwin_le_log` Design/LDes.lean:600; `qwin` B2.lean:36 | SAME | `qwin n p s A 1` $=\min\{p,\lceil C_q\log n\rceil\}$; the proof uses $C_q\log2=2s(A+2)+8$ |
| T6 | `A2:design`(vi) (SIG): $\min_\gamma\lVert\mu-X_S\gamma\rVert^2\ge4c\log n$ for $S\not\supseteq J_n$, $\lvert S\setminus S_0\rvert\le j_0$, $\lvert S\cup S_0\rvert\le q_n$; $c=C_\beta^2/16$; $J_n=S_0$ under A7′(b) | `signal_on_completion` (private) Design.lean:103 (via `gram_quad_one`, `rayleigh_supp`, `strong_coordinate` Design.lean:85); `design_step` field `sig` and the `BetaMinAt → Jsel = suppF` conjunct | SAME | Same route: $u_j=\theta^*_j$, A7′(a) on $D=S\cup S_0$, $(\sigma_j/\hat s_j)\theta^*_j=\sigma_j\beta^*_j$ (the sample sd cancels) |
| T7 | Class $\mathcal X_n(p)$: $\lvert S_0\rvert=s_0\le K$, $J^\circ\subseteq S_0$, (W), (E; $M$), (F; $g_0,q$), (SIG); $L_*=\max\{4C_*,32[s_0(A+1)+2]\}$ | `TS.FDClass` ThmS/FD/Defs.lean:38 (fields `card_S0`, `S0_le_K`, `J_sub`, `window_lo/hi/tail`, `energy`, `floor`, `sig`, `nonconst`); `TS.Lstar` Defs.lean:34; `TS.FDHyp` FD/Frame.lean:137 | SAME | |
| T8 | Constants and sequences: $\mathsf B_A$, $\tau_j$, $c_D$, $\bar{\mathsf h}$, $\delta_n$, $\upsilon_n$, $\epsilon_n$, $\varrho_n$, $c_\varrho$, $K_{s_0,a}$ | `TS.BA`, `tauJ`, `cDF`, `hBar`, `deltaN`, `upsN`, `epsN`, `rhoN`, `cRho` FD/Frame.lean:84–113; `TS.KS` FD/SuperExp.lean:27 | SAME | Every formula is identical |
| T9 | Good event $H=\mathcal H_{\log n}(q)$, $P_e(H^c)\le3/n$ | `TS.Good` FD/Good.lean:23; `TS.good_bad_le` Good.lean:31 | SAME | |
| T10 | (C.1) score ratio and $\pi(S)\le\ell(S)/\ell(S_0)$; (C.2) sandwich for $D\supseteq S_0$, $\lvert D\rvert\le q$ | `TS.lr_eq` FD/Frame.lean:206; `TS.postProb_le_sum_lr` :235; `Frame.comp_b_ge`, `comp_b_sup`, `comp_c` (F4, F5) | SAME | |
| T11 | `A2:ongood`(a) $\delta_n\le\frac12$, $\lVert e_c\rVert^2\le\frac32N$, $\lVert(I-P_D)e_c\rVert^2\ge N(1-\delta_n)$; (b) scale, $\mathsf h\le\bar{\mathsf h}$, $N/2\le a_D\le2n$; (c) $\lVert P_De_c\rVert^2\le\tau_j$, and $\le4C_*\log n$ for $\lvert D\rvert\le\min\{q,s_0+j_0\}$ | `TS.onGood_a` FD/OnGood.lean:162; `onGood_scale` :192; `onGood_b` :219; `onGood_c1J` :269; `chiJ_le_tauJ` :295; `onGood_c2` :320; `fd_Cstar_ge` :301; `aD` :116 | SAME | |
| T12 | `A2:supersums`: (C.3) pointwise on $H$; $E_e[\mathbf 1_H\Xi_{>a}]\le2e^{\bar{\mathsf h}}K_{s_0,a}\varrho_n^{a+1}$; $\varrho_n\le\min\{\frac12,c_\varrho r_n\}$ | `TS.lr_superset_le` FD/Super.lean:175; `superset_sum_le` Super.lean:265; `ups` Super.lean:32; `ups_expect` FD/SuperExp.lean:174; `rhoN_le_rN` SuperExp.lean:52; `fd_prior_count` SuperExp.lean:102; `TS.chi_trunc` Chi.lean:74 | LEAN FINER | The pointwise bound and the expectation are the same. In the χ² step the paper uses rank exactly $j$ ("$\chi^2_J\sim\chi^2_j$ exactly"); Lean uses rank $\le j$ and $j\le\tau_j$, so the window is needed only for the determinant. As in the paper, no independence of $H$ and $\chi^2_J$ is used: `ups` dominates $\Xi_{>a}$ on $H$ and is integrated unconditionally |
| T13 | `A2:sagainst`: on $H$, $\ell(S)/\ell(D)\le e^{2\bar{\mathsf h}}n^{-2}$ for $S\not\supseteq J^\circ$, $\lvert J'(S)\rvert\le j_0$, $\lvert D\rvert\le q$ | `TS.sagainst` FD/Under.lean:166; `DeltaS_ge_of_sig` Under.lean:117 ((SIG) is the class hypothesis); `u_score_sig` :91; `u_pd_exp` :136 | SAME | Same fit / signal-and-noise / conclusion steps (module docstring Under.lean:1–30) |
| T14 | Threshold $n_0$: $n\ge\max\{5,M+1\}$; $\delta_n\le\frac12$; $e^{2\epsilon_n}\le4$, $\varrho_n\le\frac12$; $c\log n\le2n$ | `TS.NCond` FD/Frame.lean:127 (fields `n5`, `nM`, `delta`, `eps`, `rho`, `clog`); `TS.exists_n0FD` FD/Threshold.lean:237 | SAME | The 5 conditions match one for one |
| T15 | Proposition `A2:FD`: $C_{\rm FD}$, $n_{\rm FD}$ in $(s_0,A,M,g_0,c,C_w)$; $E_eZ^{(iv)}\le C_{\rm FD}r_n$, and $E_eZ^{(i)}\le C_{\rm FD}r_n$ if $J^\circ=S_0$ | `TS.thmFD` FD/Main.lean:427; `TS.PD.FDConclusion` ThmS/Integrate.lean:40; `TS.Ziv`, `TS.Zi` Defs.lean:61,66 (set to 1 on a constant response) | SAME | `CFDc` (Main.lean:367) depends only on $(s_0,A,M,g_0)$, as the paper's proof says |
| T16 | Proof of `A2:FD`: $\mathcal L$/$\mathcal U$ split; $Z^{(iv)}\le\mathbf 1_{H^c}+\mathbf 1_H\pi(\mathcal L)+\mathbf 1_H\pi(\mathcal U)$; $Z^{(i)}$ adds $\mathbf 1_H\Xi_{>0}$ | `TS.Ziv_pointwise` FD/Assembly.lean:213; `Zi_pointwise` Assembly.lean:247; `postProb_mono`, `postProb_union_le` FD/Frame.lean:270,287 | SAME | |
| T17 | *Sizes* (window split, size tail): $\sum_{\mathcal L}w\le2^{s_0-q}$ (0 if $q=p$); `A0r:test`(c) on $\mathcal L$; $E_e[\mathbf 1_H\pi(\mathcal L)]\le(2^{s_0+1}\kappa^2/c_{\rm den})n^{-1/2}$ | `TS.sizes_expect_le` Assembly.lean:109; `a_tail_le` Assembly.lean:65; `Frame.prior_tail_window` Test.lean:532; `Frame.testing_model_set` (F12); `Frame.Dn_le` (F13) | SAME | Lean takes $\mathcal G=H$ in noise coordinates; the paper uses the closed set $\mathcal G$ in response coordinates with $\{y_c\in\mathcal G\}=H$. These are equivalent |
| T18 | *Underfitting*: at most $2^{s_0}$ models per completion; $\lvert J'\rvert\le j_0$ via `A2:sagainst`; $\lvert J'\rvert>j_0$ via `A0r:comp`(a); bound on $\pi(\mathcal U)$ | `TS.under_mass_le` FD/UnderMass.lean:77; `u_fibre_card` :36; `u_ratio_crude` :52; `underTerm` Assembly.lean:32 | SAME | Lean writes out the $e^{\bar{\mathsf h}}$ of $\Xi\le e^{\bar{\mathsf h}}\,\mathrm{ups}$ |
| T19 | *Expectations*: $(2p)^{s_0}(n+1)^{s_0/2}r_n^{j_0+1}\le2^{3s_0/2}n^{-1}(\log n)^{(j_0+1)/2}\le2^{3s_0/2}(j_0/e)^{j_0/2}r_n$; all terms are $O(r_n)$ | `TS.fd_expect` FD/Main.lean:378; `under_tail_expect` :176; `u_C_le` :152; `m_logtail` :55 (`(log n)^{(j+1)/2}/n ≤ j^{j/2} r_n`); `m_H_expect` :268; `m_bad_le` :139 | DOCUMENTED DIFFERENCE | Lean proves the last step with $j_0^{j_0/2}$, not $(j_0/e)^{j_0/2}$ (`m_logtail` docstring). The paper's sharper factor is the one-line maximum of $u^{j_0/2}e^{-u/2}$ at $u=j_0$. It sits inside the existential $C_{\rm FD}$, so no statement changes. See §6 (P2) |
| T20 | Part D, Steps 2–3: class constants $(s_0,A,M_E,g_0,c,C_w)$, $C_w:=C_q+1$; $(X,\theta^*,q_n,J_n)\in\mathcal X_n(p)$; $Z^{(a)}_n=Z^{(iv)}$ at $J^\circ=J_n$; $Z^{(b)}_n=Z^{(i)}$ | `design_step` (instantiation `FDClass n p s0 (qwin …) A (2κ̄) (cψ/8) (Cβ²/16) (Cq+1) X β (Jsel …)`); `TS.PD.lossIncl_eq_Ziv` Integrate.lean:138; `lossExact_le_Zi` Integrate.lean:151 | SAME | For $Z^{(b)}$, Lean proves only the needed $\le$ |
| T21 | Part D, Step 4: Fubini; $C^\circ$, $n^\circ$ as maxima over $s_0'\le s$; $C_E=C^\circ+1$; $n_E$; (D.1) | `TS.PD.lintegral_le_good` Integrate.lean:166; `TS.PD.expectation_bound` Integrate.lean:233 | SAME | $c>c_0(s,A)\ge L_*(s_0',A)$ via `Lstar_le_c0sel`, `c0sel_lt_of_Csel_lt` |
| T22 | Part D, Step 1 (unit noise), (M), Steps 5–8 (parts (a), (b), Cor 1, complements): verbatim from base | `thm_th_select` ThmS/Proof.lean:64, `cor_fixed_effects` Proof.lean:190 (bodies). Only lines 95–98 changed: `hFD` now feeds `thmFD` with the class constants $(2\bar\kappa, c_\psi/8, C_\beta^2/16, C_q+1)$ | SAME | Headers byte-identical (§5) |
| T23 | `A2:weights`(d) removed ($m^\sharp_n$, $R_m$, $C_m$); no size cutoff besides the window | Lean deletions: `msharp`, `Jsamp` (ThmS), `BM`, `FD/{SizeScale,SizeDen,SizeTail,GoodDefs,GoodG12,GoodG34}` (PLAN W2; STATUS) | SAME | No ThmS declaration at `0452d4495` mentions `msharp`. The `Jsamp` in `Cor2G/Part1/Select.lean` is Cor 2G's own object |

## 3. Theorem 1 (R1: `A1_thm1.tex`, `lem:B-aux-core`, constants, Steps 0–5; O1a)

| # | Paper step | Lean declaration(s) (file:line) | Status | Note |
|---|---|---|---|---|
| U1 | `eq:B-aux-CX`: $H=35(3A+5)+6$, $C_X^\circ=(\sqrt H+\sqrt{32})^2$, $C_{X,8}=2\cdot4^{\bar s}\kappa^2/c_{\rm den}$, $M_X=\max\{16,(A+1)\bar s,\frac12\log C_{X,8}\}$, $C'_w=(3A+6)(C_w+\bar s)+10$, $C_m=2e(3A+6)/c_D$ | `CX0` Dist/Tests/Main.lean:22; `CX8` (private) Main.lean:392; `M0 := max 16 (max ((A+1)s) (max 0 (log CX8 / 2)))` inside `lemmaX_tests` Main.lean:504; $C'_w$, $C_m$ inside `onsetCond` (private) Main.lean:25 | SAME | $H=105A+181$ (HQ invariant 4); `max 0` only guards $\log C_{X,8}<0$ |
| U2 | `eq:B-aux-nX`: four conditions; $n_X\ge\max\{10^8,2\bar s\}$; $n_X$ in $(\bar s,A,g_0,C_w)$ | `onsetCond` Main.lean:25 (same four inequalities, verbatim); `test_onset` Main.lean:32; `lemmaX_tests` (`max (10^8) (2s) ≤ n0`) | SAME | |
| U3 | `lem:B-aux-core`: $n\ge n_X$, $M_X\log n\le t\le\sqrt n$, $2\le p\le n^A$, $s_0\le\bar s$, (E; $\mathsf B$), (F; $g_0,q$), $s_0\le\min(q,K)$, $1\le q\le C_wt$, $q\ge p$ or $2^{-q}\le e^{-8t}$; $\mathcal U_t$ with $j_t=\lceil32t/\log n\rceil$; $P_e[\Pi(\mathcal U_t)>e^{-t/2}]\le2e^{-t/2}$ | `lemmaX_tests` Main.lean:488; `badX` Dist/LemmaX/Defs.lean:31 (with `C = CX0 A`, `C' = 32`) | SAME | The quantifier order is the paper's ($M_X$ first, then $\forall C_w\ \exists n_X$), so $C_w=C_qC_\star^2+1$ is admissible |
| U4 | "let $C_X$ be **any** number $\ge C_X^\circ$" (the lemma for every such $C_X$; reduction by monotonicity of $\mathcal U_t$) | Lean proves only $C_X=C_X^\circ$ (`CX0 A`) | DOCUMENTED DIFFERENCE | `W_C2B` §6 "Witnesses" records the $C_X$ choice. The $C_X\ge C_X^\circ$ extension is the one-line monotonicity in the paper's proof. Theorem 1 uses $C_X:=C_X^\circ$ (§A1:sec:const), exactly the Lean value |
| U5 | Step 1 (data event): $\mathcal G$ = (N1), (N2) at level $2t$ with $\bar d=\min(p,q+\bar s)$; $P_e(y_c\notin\mathcal G)\le3e^{-2t}$; $b\in[b_-,b_+]$ on $\mathcal G$ | `goodResponse` (private) Main.lean:83; `goodResponse_iff` :95; `goodResponse_meas` :87; `Frame.noiseEvent_bad_le`, `Frame.noiseEvent_scale` (F8, F9); `projection_bound` Main.lean:123 | SAME | |
| U6 | `A1:eq:WT`: $d_T\ge n/2$, $\lvert W_T-d_T\rvert\le10ud_T$ | `DT.resid_window` Dist/Tests/VarMean.lean:103; `QT`, `P1perp` VarMean.lean:15,18 | SAME | $d_T=\mathrm{tr}(P_{\mathbf 1^\perp}-P_T)=N-\mathrm{rank}\,P_T$ |
| U7 | Step 2 (reduction to tests): `A0r:test`(b) with $\mathcal G,\mathcal U_t$; models with $\lvert S\rvert>q$ use $\mathsf I_S\le1$ and the tail $\le2^{-q}\le e^{-8t}$ | `Frame.testing_draw_set` (F11); `Frame.prior_tail_window` at $S_0=\emptyset$ (Main.lean:357); `prior_mass_le` Main.lean:313 | SAME | |
| U8 | Step 3(b), variance test: $\lvert v-1\rvert>50u\Rightarrow Q_{S,\theta,v}(\mathcal G)\le e^{-8t}$ | `DT.test_var` VarMean.lean:206 | SAME | |
| U9 | Step 3(c), size test: $\int\mathbf 1\{\frac12\le v\le\frac32\}Q(\mathcal G)K\le(2e\mathsf R^2/(kc_Dn))^{k/2}\le(C_m\log n/n)^{k/2}\le n^{-k/4}<e^{-8t}$, with $\mathsf R^2=(3A+5)k\log n+6t$ | `DT.test_size_ball` Dist/Tests/Size.lean:429; `DT.gamma_add_one_ge` Size.lean:36; `size_power` (private) Main.lean:164 | DOCUMENTED DIFFERENCE | Same bound and constants. Lean's route differs (Size.lean header): Tonelli in $(\theta,z)$ and the volume of the $\theta$-ellipsoid $\{(\theta-\theta_0)^\top G(\theta-\theta_0)\le\mathsf R^2\}$, with $\det(G+I)/\det G\le c_D^{-k}$. The paper bounds the density of $P_Sx$ by $(\pi c_Dn)^{-k/2}$ and multiplies by the ball volume. Lean needs only $v\ge\frac12$ |
| U10 | Step 3(d), mean test: $\lVert X_S\theta-\mu\rVert^2>(\sqrt H+\sqrt{32})^2t$, $v\le\frac32$, $\lVert P_T(x-\mu_c)\rVert^2\le Ht$ $\Rightarrow Q(\mathcal G)\le e^{-8t}$ | `DT.test_mean` VarMean.lean:317 | SAME | |
| U11 | Cover: "by (b) and (c), or (b) and (d), $\mathsf I_S\le2e^{-8t}$" | `slice_le` (private) Main.lean:213; `testSlice`, `slice_of_pointwise` Main.lean:190–211 | LEAN FINER | Lean applies one test per $v$-slice (variance if $\lvert v-1\rvert>50u$, else size or mean), so $\mathsf I_S\le e^{-8t}$, without the factor 2 |
| U12 | Step 4 of the lemma: $\mathsf D_n\le C_{X,8}n^{1/2+(A+1)\bar s}\le e^{4t}$; Markov; $3e^{-2t}+5e^{-7t/2}\le2e^{-t/2}$ | `evidence_factor` (private) Main.lean:394; end of `lemmaX_tests` | SAME | |
| U13 | Constants: $C_X:=C_X^\circ$ and $M_X$ at $\bar s=s$, $(\mathsf B,g_0)=(M_E,c_\psi/8)$; $c_\star=\frac12$, $C_\star=(C_X^2+C_X/2+1)^{1/2}$, $C'_\star=33$, $M_{0\star}=M_X$, $C_w=C_qC_\star^2+1$, $n_{0\star}=n_X$; $C_\star\ge1$, $M_{0\star}\ge16$ | `dist1_good_tests` Dist/Dist1Tests.lean:38 (`Cs = √(CX²+CX/2+1)`, `M0s = M0`, `1 ≤ Cs`, `16 ≤ M0s`, $n_0=\max\{n_X,1600\}$); `thm_th_dist_window` ThmD/Proof.lean:45 (`lemmaX_tests` at `M := 2κ̄`, `g0 := cψ/8`; `Cw := Cq s A * Cs^2 + 1`) | SAME | $\max\{n_X,1600\}=n_X$ because $n_X\ge10^8$. No $C_T$ slack: `D1.dH_sq_good` is called with $C_T=0$ (Dist1Tests.lean:184) |
| U14 | Boxed constants: $c_H=1/(4C_\star^2)$, $M_0=\max\{1,C_\star^2M_{0\star}\}$, $C_1=33/C_\star^2$ | `thm_th_dist_window` Proof.lean:45 (`33 / Cs^2` chosen before `L`; `cH := 1/(4 Cs^2)`; `max 1 (Cs^2 * M0s)`) | SAME | $C_1$ is bound before $L$, so it depends only on $(s,A,c_\psi,\bar\kappa)$, as printed (HQ invariant 4) |
| U15 | Thresholds: $n_0^{\rm A}=\max\{n_{0\star},3,2s,n_B,\lceil6^{1/c_H}\rceil,n_R\}$; $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$ | `N M := max n0s (max (2s) (max (nB s A L) (max N6 (max NR (NM M)))))` in `thm_th_dist_window`; `exists_onset_six` ThmD/Numeric.lean:56; `exists_onset_design` Numeric.lean:77 ($10n^Ae^{-c_2n/L^4}\le n^{-c_HM}$ when $M\log n\le\sqrt n$); `exists_window_onset` Numeric.lean:25 ($n_M$, gives $n\ge3$); $n_{C_qM+1}$ via the `SubGaussianAt` / `NoNearCollinearityAt` hypotheses at $c=C_qM+1$ (companion) and their onsets in `thm_th_dist` Proof.lean:305 | SAME | |
| U16 | Arithmetic `A1:eq:arith`: $C_\star\sqrt{t/n}=\epsilon_n$, $33t/\log n=C_1M$, $e^{-t/2}=n^{-2c_HM}$ | `heps`, `hC1M`, `hexp` in `thm_th_dist_window` | SAME | |
| U17 | Step 0: $t\ge M_{0\star}\log n$, $t\le M\log n\le\sqrt n$; $q_n(M)\le C_wt$; $2^{-q_n(M)}\le e^{-8t}$ if $q_n(M)<p$ ($C_q\log2\ge8$) | `ht1`, `htM`, `ht2`, `hqw`, `htail`, `hcap` in `thm_th_dist_window` | SAME | |
| U18 | Step 1 (scale, `lem:B-scale`) | `TruthSeq.affine`; `postProb_affineY` Scale/Basic.lean:119; `dH_affine` Scale/Hellinger.lean:117; `S0_affine` Scale/Basic.lean:158; `iidLaw_affine` | SAME | |
| U19 | Step 2 (design event): `lem:B-des` at $q=q_n(M)$; $P(\mathcal E^{+c})\le5n^Ae^{-c_2n/L^4}$; (D1)–(D4) | `ldes_window` BR.lean:403 (applied in Proof.lean); `DesConclusions` BR.lean:377; the set `hG` in `thm_th_dist_window` (non-constant columns, $\lVert\mu\rVert^2\le n\cdot2\bar\kappa$, `FW … q (cψ/8)`, the raw $E_2$ inequality) | SAME | (D4) enters as `E2_raw` (U25) |
| U20 | Step 3 (noise given the design): $\mathcal I_t$ with $P(\mathcal I_t^c)\le2e^{-t}$; $\mathcal H_t$; Fubini; $P(\mathcal E^+\setminus\mathcal H_t)\le2e^{-t/2}$ | inside `dist1_good_tests`: `D1.noise_mean_tail` Dist/Dist1/Noise.lean:22; `lemmaX_tests`; product-space Tonelli (`Dist/Dist1/Prod`, `Meas`) | SAME | |
| U21 | Step 4, *Size*: $j_t\le33t/\log n$, so $\lvert S\rvert\le s_0+C_1M$ | `not_size_of_not_badX` (private) Dist1Tests.lean:21 | SAME | |
| U22 | Step 4, *Support*: $\lvert\mathrm{supp}\,u\rvert\le\min\{p,2s+j_t\}\le q_n(M)$, via $2s+33M/C_\star^2\le(2s+1)M\le C_qM\le q_n(M)$ (uses $C_\star^2\ge33$) | `supSize_le_qwin_O1` ThmD/E2Raw.lean:78; `window_O1` E2Raw.lean:52 | DOCUMENTED DIFFERENCE | Same conclusion with different arithmetic. Lean uses $t\le M\log n$ and $\log n\ge3$ to get $2s+\lceil32t/\log n\rceil\le\lceil C_qM\log n\rceil$ (E2Raw.lean docstring; PAPER_DELTA SH-O1a "window check $t\le M\log n$ in the caller"). The paper's route is valid: $C_\star^2\ge C_X^2\ge2500$ |
| U23 | Step 4, *Distance*: $d_H^2\le(v-1)^2+\bar\varepsilon^2/2+\lVert X_S\theta-\mu\rVert^2/(2n)\le(C_X^2+1+C_X/2)t/n=\epsilon_n^2$ via (D4) | `D1.dH_sq_good` Dist/Dist1/Pointwise.lean:60 (at `CT = 0`, with the `hE2` interface) | SAME | |
| U24 | Step 5: $\mathcal A_n\subseteq\mathcal E^{+c}\cup\mathcal I_t^c\cup(\mathcal E^+\setminus\mathcal H_t)$; $2e^{-t}+2e^{-t/2}\le3e^{-t/2}$; ($\alpha$) $n^{c_HM}\ge6$; ($\beta$) $5n^Ae^{-c_2n/L^4}\le\frac12n^{-c_HM}$ | `dist1_good_tests` conclusion ($3e^{-t/2}+P(\text{design}\notin G)$); `hnum`, `h6'`, `hR'` and the final `calc` in `thm_th_dist_window` | SAME | The design failure enters once |
| U25 | O1a: Thm 1 uses $\mathcal E_1\cap\mathcal E_2(q)$ (D4) with no transfer lemma | `E2_raw` E2Raw.lean:20 (on $E_2(q)$: $E(a+u^\top x)^2\le\frac2n\sum_i(a+u^\top x_i)^2$ for $\lvert\mathrm{supp}\,u\rvert\le q$); `dist1_good_tests` interface; no `Transfer` import in `ThmD/*`, `Dist/Dist1Tests.lean`, `Dist/Tests/*`, `Dist/Dist1/*` (grep at `0452d4495`; the only hits are comments saying the transfer numerics are gone) | SAME | Matches DECISIONS.md O1a and PAPER_DELTA SH-O1a in substance. The row text is partly stale (§6, L1) |

## 4. R3 (`A0e_design.tex`)

| # | Paper step | Lean declaration(s) (file:line) | Status | Note |
|---|---|---|---|---|
| V1 | `lem:B-des`(v) = (DG) only: $D_{S\cup J}/D_S\ge\{c_D(n+1)\}^{\lvert J\rvert}$ for disjoint $S,J$, $\lvert S\cup J\rvert\le q'$ | `DesConclusions` BR.lean:377, last conjunct (after `66d31b113`); `DG_of_Edes` B2.lean:637; `ldes_window` BR.lean:403 | SAME | The recorded "DesConclusions shape change" (`66d31b113`, noted in `5699e7e96`) removes exactly the (ND) and (W) fields. After it, the Lean conclusion is (i)–(iii), (iv)′, (DG), which is exactly the new paper (v). Consumers (`thm_th_dist_window` body, `ThmS/Design.lean`) already discarded both fields; guard 3 passed |
| V2 | `def:B-fd` reduced to (E; $\mathsf B$) and (C; $\mathsf B'$), before `lem:B-des`; (iv) "(E; $M_E$) and (C; $M_C$)" | `DesConclusions` (iv)′: $\lVert\mu\rVert^2\le n\cdot2\bar\kappa\sigma^2$ (E), $\lVert\theta^*\rVert^2\le\lVert\mu\rVert^2/(c_\psi/8)$ and $\le n(16\bar\kappa/c_\psi)\sigma^2$ (C, $M_C=M_E/g_0$); `FDClass.energy`; `Frame.comp_d` | SAME | |
| V3 | Removed: (ND; $c_D,m$), (W) of `lem:B-des`, $m_n(t)$ / `eq:B-mnt`, `eq:B-cutoff-window` | Deleted at `0452d4495`: `NDAvg`, `ND`, `ND_of_Edes`, `W_of_Edes`, `mcut`, `mcut_mono`, `window_arith`, `window_min_le`, `sqrt_inv_pow` (DEL-B `66d31b113`, `18f27e225`) | SAME | No SmcBvs source declaration mentions them; the only remaining hit is a docstring (§6, L2) |
| V4 | `lem:B-des` (P), (P$^+$), (i)–(iv) unchanged | `ldes_window` BR.lean:403 (`5 p e^{−c₂n/L⁴}`; the (i)–(iv)′ fields unchanged by the diff) | SAME | |

## 5. Locked headers

Each `theorem` line through its `:= by`, plus the docstring directly above it, was extracted at `origin/main` (`70c94d05`) and at `0452d4495` and compared byte for byte. Each declaration below was found once per revision.

| Declaration | File | Line (main → 0452) | Header byte-identical | Docstring identical |
|---|---|---|---|---|
| `thm_th_dist` | ThmD/Proof.lean | 269 → 305 | yes (sha256 `1d6c45446a26…`) | yes |
| `thm_th_dist_window` | ThmD/Proof.lean | 45 → 45 | yes (`1fcc81bef4e9…`) | yes |
| `thm_th_dist_window_density` | ThmD/Proof.lean | 310 → 346 | yes (`091de758e536…`) | yes |
| `thm_th_dist_density` | ThmD/Proof.lean | 330 → 366 | yes (`2bf759f2a4a6…`) | yes |
| `thm_th_select` | ThmS/Proof.lean | 64 → 64 | yes (`4f09a5eeec9e…`) | yes |
| `cor_fixed_effects` | ThmS/Proof.lean | 189 → 190 | yes (`d6ed8e12668c…`) | yes |

The whole files `ThmS/Statement.lean` and `ThmD/Statement.lean` are also byte-identical between the two revisions. This agrees with the gate's statement_guard: guard 2 found all 6 signatures identical, and guard 3 found 110 constants identical. The line shifts come only from the changed proof bodies above the headers.

## 6. Non-blocking items (no MISMATCH; nothing is required for the bundle)

**Paper side (optional wording only):**

- **P1 (`A2_thm2.tex`, proof of `A2:supersums`, and `A0r:comp`(e)).** The parenthetical "this is where the window is needed: beyond it $X_D$ may lose rank" and the clause "$P_{S\cup J}-P_S$ is an orthogonal projection of rank $\lvert J\rvert$" are true. Lean, however, uses the window only for the determinant bound; the truncated χ² moment is proved for rank $\le j$. The paper can stay as it is. If exact alignment is wanted, write "(this is where the window is needed: beyond it the determinant bound (e) may fail)" and keep the rest.
- **P2 (`A2_thm2.tex`, *Expectations*).** The factor $(j_0/e)^{j_0/2}$ is correct and sharper than Lean's $j_0^{j_0/2}$ (`m_logtail`). It feeds only the existential $C_{\rm FD}$. No change is needed. Writing $j_0^{j_0/2}$ would match the Lean constant literally.

**Memo and Lean-doc staleness (for the owners of those files; not paper text):**

- **M1 (`HANDOFF.md` §5 item 3 and `W_C2B.md` §6, "Entry points kept").** These still say that `lemmaX`, `dist1_good`, `TS.FDClass`, `TS.NCond`, `TS.FDHyp`, `TS.Ziv` and `TS.PD.FDConclusion` are "not deleted, moved or re-signed". At `0452d4495` the following has happened, with consumer evidence (Lean STATUS, `CONSUMER_EVIDENCE.md`; DEL-A `a163a5963`):
  - `lemmaX` and `dist1_good` are deleted, and `Dist/Dist1.lean` became `Dist/Dist1Tests.lean`.
  - `FDClass`, `NCond`, `FDHyp`, `Ziv` and `FDConclusion` are re-signed, as `W_C2A` §6 planned.

  Proposed fix: one line in `HANDOFF.md` §5(3) saying that the invariant was superseded by the Lean pod's deletions at `0452d4495`, citing `Lean/tasks/P1B_THM12/STATUS.md`.
- **L1 (`Lean/PAPER_DELTA.md` row SH-O1a; Lean side, not edited here).** The row still cites `Dist/Dist1.lean` `dist1_good`, the window "$\min\{p,s_0+m_n(t)\}\le q$", and "$C_T$ kept in $C_\star$ as slack". At `0452d4495`:
  - the route is `dist1_good_tests`;
  - the window is $q_n(M)$ through `supSize_le_qwin_O1`;
  - `dH_sq_good` is called with $C_T=0$;
  - $C_\star=(C_X^2+C_X/2+1)^{1/2}$, exactly the paper's.

  This is for the Lean pod's next doc pass.
- **L2 (`Lean/SmcBvs/Size/Tail.lean` module docstring; Lean side).** It still points to the deleted `mcut` and to `Dist/LemmaX/SizeTail.lean` / `SizeAux.lean`. This is a docstring only, with no declarations.

**Working-tree note.** This check is against the committed `HEAD` `37774167`. At about 19:51 CT, another session left uncommitted wording edits in `A0r_frame.tex` and `A1_thm1.tex` (this file did not make them). They:
- fix an explicit contrast basis $U$ with $U^\top U=I_N$, $UU^\top=C$;
- say that "$c$" in `A0r:joint` is not the contrast subscript;
- add "with the $g_0$ of (F)" in `A0r:noise`;
- say that the scale part is read with $(x,\mathsf e)$ in `lem:B-aux-core` Step 1;
- change "with $x=8t$" to "at the level $8t$".

None of these changes a row above. The explicit basis matches Lean's `LX.exists_contrastBasis` ($V^\top V=1$, $VV^\top=$ centring), as used in `Frame.testing_draw_set`.

**Reading of the brief:** "frame F1–F3" was read as the frame's setting and conditions, `A0r:joint` and `A0r:test` (rows F1, F2, F10–F13). All `A0r:*` items are covered in §1 either way.

## 7. 2c′ update (d23e0427)

Paper commit 2c′ is `d23e0427` (`theory/p1b-thm12-2cprime`), checked with `git diff 25606ee7 d23e0427 -- Manuscript/`. It touches `A1_thm1.tex` (rows U4 and U9) and makes a one-clause wording change in `A2_thm2.tex` (P1). The Lean side is still `0452d4495`, read only. (The manuscript diff `37774167..25606ee7` is the wording pass already recorded in the working-tree note of §6; no row changes from it.)

| # | New paper text (d23e0427) | Lean declaration(s) (file:line at 0452d4495) | Old status | **New status** |
|---|---|---|---|---|
| U4 | `eq:B-aux-CX` now defines $C_X:=(\sqrt H+\sqrt{32})^2$ with $H=35(3A+5)+6$, and `lem:B-aux-core` is stated at this $C_X$ only. Removed: "let $C_X$ be any number $\ge C_X^\circ$", the sentence "It is enough to take $C_X=C_X^\circ$ … $\mathcal U_t$ decreases …", and the separate choice "$C_X:=C_X^\circ$" in §A1:sec:const. No `C_X^\circ` is left in `Manuscript/` (git grep at d23e0427) | `CX0` Dist/Tests/Main.lean:22 (`(√(35(3A+5)+6) + √32)^2`); `lemmaX_tests` Main.lean:488 (`badX … (CX0 A) 32 t`); `dist1_good_tests` Dist/Dist1Tests.lean:38 (`CX := CX0 A`, `Cs = √(CX²+CX/2+1)`) | DOCUMENTED DIFFERENCE | **SAME** |
| U9 | Step 3(c), size test, now follows the Lean route: only $v\ge\frac12$ is used; on $\mathcal G$, $\lVert P_S(x-\mu_c)\rVert^2\le\mathsf R^2$; $P_S(x-\mu_c)=X_{c,S}(\theta-\theta_0)$ with $\theta_0=G_S^{-1}X_{c,S}^\top(\mu_c-\sqrt v\,g)$; θ-ellipsoid volume $\pi^{k/2}\mathsf R^k/\{\Gamma(\frac k2+1)\sqrt{\det G_S}\}$; slab density $\le(2\pi nv)^{-k/2}\sqrt{\det(G_S+I)}$; $\det(G_S+I)/\det G_S\le c_D^{-k}$; Tonelli in $(\theta,g)$ and $v$; $(2v)^{-k/2}\le1$, $\Gamma(z+1)\ge z^ze^{-z}$; same bound $(2e\mathsf R^2/(kc_Dn))^{k/2}\le(C_m\log n/n)^{k/2}\le n^{-k/4}<e^{-8t}$ | `DT.test_size_ball` Dist/Tests/Size.lean:429 (hypothesis `hv : 1/2 ≤ v`); `size_core` (private) Size.lean:171 (Tonelli on $(\theta,z)$, the ellipsoid, $P(m-\sqrt v\,e_c z)=A\theta_0$); `sz_arith` (private) Size.lean:74; `DT.gamma_add_one_ge` Size.lean:36; `size_power` (private) Main.lean:164; used in `slice_le` Main.lean:213 with `hvlo` only | DOCUMENTED DIFFERENCE | **SAME** |

**No other row changes status.**
- The `A2:supersums` parenthetical now reads "beyond it the determinant bound (e) may fail". This applies P1 of §6. Rows F7 and T12 stay LEAN FINER: the paper still states rank exactly $j$, and Lean uses rank $\le j$. The wording now matches the Lean reason for the window, and P1 is closed.
- U11 (the cover, "$\mathsf I_S\le2e^{-8t}$") is unchanged and stays LEAN FINER.
- T19 and U22 are unchanged and stay DOCUMENTED DIFFERENCE.
- No statement, hypothesis or printed constant of Thm 1, Cor 2(i), Thm 2 or Cor 1 changes. The six locked Lean headers are untouched; this is a zero-Lean commit.

**Updated totals (65 rows): SAME 56, LEAN FINER 7, DOCUMENTED DIFFERENCE 2 (T19, U22), MISMATCH 0.**

## 8. lem:B-gram ruling (Theory manager, 2026-12-09)

`gram_floor_one` (`Lean/SmcBvs/Design/B2.lean`): its statement (from `theorem gram_floor_one` to `:= by`) is byte-identical
at origin/main 374c3c9b and at lean/p1b-thm12 0452d4495 (same md5, b0bb6971…). So the floor that Cor 3 (A5_cor3.tex
l.465–466) cites is unchanged in Lean; the quadratic form is a new export.
