# RESPONSE to Plan Council R1 (Lead-A), v0.4, 2026-11-28

Round 1 reviews: `R1_OPUS.md`, `R1_SOL.md`, `R1_NEON.md` (commit reviewed 7197d142). Triage: `R1_TRIAGE.md`.
**Manager rulings (binding):** blocking B1–B10 all ADOPTED (B10: keep $2b_0$ explicitly, note that it is absorbed by
the $O(1)$); all non-blocking items and the three open items ADOPTED; NEON-11(1) PARTIAL DECLINE (L-RAND stays the
primary route; S-4alt is optional, not mandatory).
Revised package: v0.4, `git diff e75f67c5 <R2 commit> -- Theory_work/Dept/wave1_plan/` (the R2 commit is named in the R2
dispatch). Files: [LS] = `LOCKED_STATEMENTS.md`, [MPP] = `MASTER_PROOF_PLAN.md`, [LEAN] = `LEAN_PLAN.md`,
[CHK] = `TRANSCRIPTION_CHECKLIST.md`.

## Blocking findings

| # | Findings | What was changed (where) |
|---|---|---|
| B1 | OPUS-1, NEON-1, SOL-4 | [LS] §0: new **threshold convention** bullet (no threshold depends on the constants alone; thresholds may depend on $n_c$ of A4–A5 at the one window used, and on the $n$ from which A7′(b) holds). [LS] A4, A5 carry the quantifiers themselves. Thm D note 2: $n_0(M)$ depends on $M$, the constants and $n_c$ at $c=C_qM+1$, and enforces $\sqrt n/\log n\ge M$, $n\ge3$. Thm S note 5 rewritten: $K_\varepsilon$ depends on $(\varepsilon,s,A,L,c_\psi,\bar b,\varphi,C_\beta)$; $n_\varepsilon=\max\{n_{C_q+1},n'_\varepsilon\}$; "T03♯ gives this per $n$" deleted; a per-$n$ remark only if S-4alt is proved. [MPP] S-1 states the full threshold. [CHK] T-23 ($c=C_qM+1$, $C_q+1$), T-26. |
| B2 | OPUS-2, NEON-6(1) | [MPP] §1 L-RAND rewritten verbatim from [W3P] item 6: $\varepsilon$ independent of $(X,\theta^*)$, $|\operatorname{supp}\theta^*|=s_0$ on $\mathcal A_n$, regime R1 along the sequence, common $c>c_0$; "$O_P$ uniform" replaced by "$O_P$ statements obtained by the diagonal tightness transfer of [POST] step (5)". S-4 restates both hypotheses. |
| B3 | NEON-6(2–5), SOL-6, SOL-7 | [MPP] §1: new **scale convention** paragraph (unit-noise statements, $\theta^*=D_x\beta^*/\sigma_*$, $Q_S$ standardised and defined, $Q^c_S=s_y^2Q_S$). L-DES: $q'=\min(q,p)$, A2/A6 for (iv), $n\ge\max\{3,n_B\}$, $1\le|T|\le q'$, all on one event. L-SCORE split into (1) score algebra (tier 1) and (2) the NIG conditional law with mean $nH_S^{-1}X_S^\top Y_c$, covariance $nvH_S^{-1}$, IG$(a_0+n/2,\,b_0s_y^2+Q^c_S/2)$, and the code's shape noted. L-FLOOR: unit-noise, with the $\sigma_*^2$ form at general $\sigma_*$; regime hypotheses $1\le s_0\le s$, $2\le p\le n^A$, $n\ge\max(3,2s)$, A5 on $q_n(1)$-sets. L-T03♯: unit-noise, threshold (C10). L-HELL: $\sigma_\dagger^2>0$, (H-id) added. L-SCALE: domain, $\sigma>0$, the truth map. |
| B4 | NEON-2, SOL-3, OPUS-12 | [LS] A9′ remark: now assumes $\operatorname{Var}(x_{\mathcal C})$ nonsingular for the equivalence and the jointly Gaussian claim; allows $\tau^2=0$; notes that without nonsingularity the equivalence fails. A9′ keeps nonsingularity (it defines the target $\beta^{\mathcal C}$ uniquely; Thm M's M-2 uses it), explained in "Why this form". Cor M1(ii) split into (a) under candidate A7′(a) and (b) adding candidate A7′(b), with explicit $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$ and units of $\sigma_{\mathcal C}$; Sol's $C_\beta<\sqrt2$ counterexample cited. [MPP] M-5 matches. |
| B5 | SOL-1, OPUS-3 | [LS] A7′ plain English: "a **sufficient** threshold for this posterior, not a limit for all methods"; the $\sqrt{\log p/n}$ part is the minimax order for polynomial $p$; the extra $\tfrac12\log n$ is the price of $g=n$; fixed $p$ caveat. |
| B6 | SOL-2, OPUS-8 | [LS] Thm S note 6: Prop. LB stated with $1\le s_0<p$, $s_0+1\le K$, data in the proof domain; cited by registry `claims.tsv:346` (PROVED-CHECKED), with the $s_0=p$ / $s_0=K$ exclusion explained. [CHK] T-27. |
| B7 | SOL-5 | [MPP] L-DES: A4 (and A5) required on the window **at this $n$**; i.i.d. rows; new output (v): (ND; $c_D$, $m$) with $c_D=g_0/(1+g_0)$ for $\min\{p,s_0+m\}\le q'$, by interlacing on the clipped unions (source [DIST] B2, l.400–408), plus (E), (C) and the domain event, all on the same event. D-2(4) uses it at $q=q_n(M)$. |
| B8 | SOL-8 | [MPP] L-SIZE split into L-SIZE-E (E1, E2; deterministic), L-SIZE-1a (Lemma 1a / 1a′ with their hypotheses: noise G, $\|\mu\|^2\le nM$, the $S_0$ floor or the reference bound, $s_0\le K$; consumer Thm S) and L-SIZE-S (Lemma S with (S-hyp), $n\ge3$, $t>0$, the admissible reference $B_T(\vartheta)\le B$, output $5e^{-t}+4e^{-c_Bn}$, nested in $m$; consumer Thm D), from `W3-DIST/work/C_size/S.md:31–41`. |
| B9 | NEON-8, SOL-13, OPUS-15, OPUS-16, OPUS-17 | [LEAN] rewritten: Phase 0 checks (SLLN name, Hoeffding, Gaussian API); shared modules 3a ScoreAlgebra, 3b NIG, 3c Hellinger, 3d Design, all built before Selection (4) and Misspec (5); G1 now includes (F4) $E\exp(z^\top Az/2)=\det(I-A)^{-1/2}$ and the normalisation for the NIG derivation, with exact citations; P1 with pairwise orthogonal ranges; P2(b) (truncated moment) derived or separately reviewed; P4 for real shape, consumers add L-T03♯ and Thm M; **P5 removed**: T.md's in-house Prop. R is derived (fallback axiom = the exact T.md inequality); P6 one-sided. Acceptance: item 3 MATCH rule; item 5 axiom fidelity + non-vacuity smoke test (initial list included); item 6 top-level theorem with the [LS] hypotheses and a discharge check. |
| B10 | NEON-7 (downgraded to non-blocking by ruling) | [MPP] M-2 display now keeps $2b_0$: $-\nu\log\frac{2b_0+Q_S}{2b_0+Q_{\mathcal C}}$. Note added: dropping $2b_0$ would reverse the inequality, since $Q_S\ge Q_{\mathcal C}$; the difference is $\nu\cdot O(1/n)=O(1)$ a.s. because $Q_{\mathcal C}/n\to1-\rho^2_{\mathcal C}>0$, so it is **absorbed by the display's $O(1)$**; the route is unchanged. [CHK] T-32. |

## Non-blocking findings (all ADOPTED)

| Finding(s) | Change |
|---|---|
| OPUS-4 (+ Sol open item 2) | [LS] Cor S1 nesting note: the true reason (A4–A5 on every fixed $c$ vs the old fixed floor up to $c=5(A+1)(s_0+1)$); the window comparison corrected (69.2 vs 90 at $s=5$, $A=2$); supplement remark (old ⇒ new except $s_0=A=1$, per-$n$ single window). |
| OPUS-5, NEON-5(iv), SOL-14 | $C_{\rm sel}$ depends on $(s,A)$ only: [LS] A7′(b) ($C_0\to C_{\rm sel}$), note 1 ("$s=5$, $A=2$"), [CHK] T-14; T-20 separates the two regimes (111.4 uniform; 49.8 at $p=n^2$ only). |
| OPUS-6, NEON-11(1) (partial decline) | [MPP] S-4 = primary L-RAND route for (a), (b); S-4alt optional per-$n$ spine; for (a) it needs new KEY step S-4a (Sol's sketch) with its own check; $\Pi_{\rm repl}$ written off $\mathcal A_n$; $m^\sharp_n$ formed with $n\ge2s$ on the completed-pair event (SOL-6). |
| OPUS-7, NEON-9(1), SOL-12 | [MPP] L-HELL cites `H.md` @ 1ca0d39c24eebd49, `claims.tsv:491` PROVED-CHECKED; the re-check is dropped. Prop. LB cited by `claims.tsv:346`. D-1 adds the statement-carrier fidelity comparison. |
| NEON-9(2) | [MPP] Lead-D risks: reconciliation via per-ticket `STATUS.md`; frozen files never edited. |
| OPUS-9, SOL-10 (data split) | [LS] A9′: "or chosen on independent data" removed from the assumption; a remark gives the conditional reading with uniform constants. [CHK] T-9. |
| OPUS-10, NEON-5(iii) | [LS] A4, A5, A6 state their quantifiers ($\exists L$/$c_\psi$/$\bar b$ fixed, $\forall c\,\exists n_c$); "positive finite variance"; "nonempty $T$"; A7′(a) used with $s_0\ge1$. |
| OPUS-11, NEON-10(2) | [CHK] T-23: $c=C_qM+1$. |
| OPUS-13, NEON-3, NEON-5(i, ii, v) | [LS] header v0.4, bar 8.5; $\phi(\cdot;\cdot,\sigma^2)$ at Thm M; pseudo-true objects defined in [LS] (before A8); $a_0=b_0=0.01$ fixed in §0 and in Thm D; T-21 wording fixed. |
| OPUS-14 | [MPP] L-DES threshold $n_B(s,A,L)$; $q=q_n(M)$ for D, $q_n(1)$ for S. |
| OPUS-16 | see B9 (G1/F4, P4 consumers, P6 one-sided, L-RAND tier 2). |
| OPUS-18 | [MPP] §0 table and M risks: Lead-M low–medium, 3–4 days to PROMISING. Lead-S risk low–medium until B3′ and the transfer are checked (Sol). |
| OPUS-19, NEON-10(3), SOL-14 | [CHK] T-25 … T-33 added (label crosswalk; $n_c$ dependence; Prop. LB hypotheses; one null set; Cor M1 units; scale conventions and $a_0=b_0=0.01$; data-free $b$ in $E[m_b/f_0]=1$; $2b_0$ and raw $Z_S$ in M; score-only use of unions outside the cap). T-2 marked D-specific; T-10 (proof domain); T-24 conditional on the primary route. D-2(3) adds $\sqrt n/\log n\ge M$. |
| NEON-4 | [LS] Thm S(a): "no lower bound on the other effects" / "however small (A6 still applies)"; §4 SL map. |
| NEON-11(2) | [MPP] D-4: Lemma X is cited as self-contained modulo [P1] (`lemmas/X.md:10-13`); V and S are not cited as separate premises of X. |
| NEON-11(3) | [LEAN] §3 item 3 (MATCH rule), §0 Phase 0 (`strong_law_ae`). |
| SOL-9 | [LS] §0 proof domain ($p_{\rm ret}\ge2$; the engine's one-column case is outside it); A8 plain English; Thm M plain English (a.s. limit); Cor S1 plain English (fixed standardised lower bound); Thm S(b) plain English (HPM = MPM with probability → 1). |
| SOL-10 | [LS] A5 plain English (residual-variance floor of order $1/n$); A6 (relative to noise; $\sigma_*\to0$ allowed); A9′ "Why this form" (sufficient; full rank defines the target); $\tau^2\ge0$. |
| SOL-11 | [MPP] L-FIX under A8(a), with the determinant-scale remainder and the ridge/RSS $O(1)$ statement; M-3 conditional variances $O(1/n)$, the fresh-$x$ cross term, plug-in intercept; M-4 odds with $Q_S=Q^c_S/s_y^2$ and IG rate $b_0s_y^2$. T-2 marked D-specific. |
| SOL-13 (remainder) | see B9 (Gamma real shape, fixed-$b$ identity by integration, P1 ranges, top-level discharge). |

## Open items (all three seats agreed; ADOPTED)
[LS] §5 now records the resolutions: anchored A7′(a) with the all-subsets sufficient form; Cor S1 non-nesting accepted
with the corrected reason; $C_{\rm sel}$ as "a constant given in the supplement, not sharp" in the main text.

## Not changed
- NEON-11(1): the per-$n$ spine is not made mandatory (Manager: PARTIAL DECLINE).
- The S/M/D effort ranges otherwise stand (all seats called them realistic).
