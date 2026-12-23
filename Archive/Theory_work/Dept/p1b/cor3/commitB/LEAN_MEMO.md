# Commit B: memo for the Lean Dept

**From:** Theory Pod 5, card B. **Paper base:** commit A (7a667e7e9). **Lean ref read:** `origin/lean/cor3` f67c9f81b.
**Patch:** `commitB/B_PATCH.diff`. It is staging only, applied after the Cor 3 Lean cold FINAL and the manager's go.

**Summary.**
- **No Lean proof line has to change.** Every changed paper step is already proved by an existing Lean declaration.
- Two paper labels disappear: `A5:PZ` and `A5:SB`. Lean keeps `lemma_A5_PZ` and `lemma_A5_SB` as helpers.
- Docstrings, CP1 lines and PLAN lines that cite them, the old (II-b) Step 2 letters or $C_R$, and the old (I-b) Step 3
  route go stale (§4). That is a docs-only sweep.
- Two recorded deviations, D-W3-1 and D-Ib1/D-Ib2, now **vanish**: the paper adopts the Lean route. The R18
  deviation narrows to the intercept clause only.

## 1. Old → new step map (paper)

| paper, commit A | paper, commit B | Lean route |
|---|---|---|
| Lemma `A5:PZ` (own lemma) | 2 lines of Cauchy–Schwarz inside the proof of `A5:HL` | unchanged: `lemma_A5_HL` calls `lemma_A5_PZ` |
| Lemma `A5:SB` (own lemma) | paragraph *Small ball.* of the proof of `A5:ID` | unchanged: `lemma_A5_ID` calls `lemma_A5_SB` |
| `A5:ID`: explicit $\eta_0$, $K_0$, $K_0^2\eta^2$ display; "in particular" with $\eta(\epsilon)$ | "for every $\epsilon>0$ there is $\eta(\epsilon)>0$ …" with three bounds ($b$, $v$, intercept $a$); $\eta_0$, $K_0$ moved into the proof | `lemma_A5_ID` has exactly this form minus the intercept (R18) |
| C(ii) | **unchanged**: (2b) was skipped because N5(a) needs the covariance identity | D-PC1 stays a recorded deviation |
| (I-b) Step 3: C(iv) 2nd display, $A_n^{-1}\to\Sigma_S^{-1}$, centred scores | C(iv) 1st display (normal equations), floor $H_S\succeq\tfrac12n^2\lmin(R)I$, uncentred Chebyshev on $x_{ij}u_i$ and $u_i$ | = Lean's D-Ib1/D-Ib2 route |
| (II-b) Step 2: (a) Floor … (f) Together, $C_R$, Markov, $K_\varepsilon=2C_R/\varepsilon$ | (a) Design, (b) Noise event, (c) Bound on the event (Centre/Spread/Together), (d) Conclusion; $K_R=K(t_\varepsilon)$, the same expression as Lean's `Kdet` at $t_\varepsilon$ ($n_R$ differs: see "Constant correspondence"), union bound | = Lean's D-W3-1 route (`IIb_STEP2_NOTES.md` §3–4) |

## 2. Lean delta

**Bypassed by the paper but still used elsewhere in Lean.** Keep these; no change.
- `Hl.lemma_A5_PZ` (`Cor3/Hellinger.lean` ~l.80). It has no paper label now. It is used by `lemma_A5_HL` (call at ~l.284).
- `Hl.lemma_A5_SB` (~l.437), with `augmented_gram_posDef` (~l.402) and `exists_energy_tail_radius` (~l.407). It has no
  paper label now. It is used by `lemma_A5_ID` (call at ~l.535).

**Unused, with no Lean counterpart to retire.** The paper drops these objects; Lean never had them.
- The paper's $C_R=((24+32\bar\kappa)s+4\bar\kappa)/\varphi^2$, $E[R_n1_{\mathcal E}]\le C_R$, the Markov line and
  $K_\varepsilon=2C_R/\varepsilon$ (old (II-b) Step 2 (c)–(f)).
- The convergence $A_n^{-1}\to\Sigma_S^{-1}$ in (I-b) Step 3. `A5:SL`(e) is no longer cited by (I-b); it is still used
  by N4(i) and N5(a), (b), which are paper-only remarks with no Lean file.
- `A5:N`(a) inside (II-b) Step 2 (old (d), prior shrinkage). Lean never used it there.

**Nothing in Lean becomes dead code.**

## 3. Changed paper step → the Lean declaration that already proves it

| paper step (B) | Lean declaration (file, approx. line) |
|---|---|
| HL proof, the PZ step $\P(W^2>\omega^2/2)\ge\omega^4/(4\E W^4)$ | `lemma_A5_PZ` (Hellinger.lean ~80), used in `lemma_A5_HL` (~319, call ~284) |
| ID proof, *Small ball.* ($\Gamma\succ0$, $t_0$, $\rho_0$, $p_0$) | `lemma_A5_SB` (~437); `augmented_gram_posDef` (~402); `exists_energy_tail_radius` (~407) |
| ID statement, for every $\epsilon$ an $\eta(\epsilon)$; bounds on $b$ and $v$ | `lemma_A5_ID` (~523). The intercept clause $\abs{a-\alpha}\le\epsilon$ is not in Lean (R18); the paper uses it only in the reading (B2 remark 8), not in any Lean-gated part |
| (I-b) Step 3: C(iv) via `A5:exact`, $H_S(\bar\theta_S-\theta^\circ)=nX_S^\top u-(G_S+I)\theta^\circ$ | `ib_ystd_eq` (PartIb.lean ~112), `Hmat_mulVec_slabMean_sub` (PostCond.lean ~365), used in `ib_model_bound` (PartIb ~350; centre block ~441–689) |
| $X_S^\top u=\hat D_S^{-1}(\sum x_{iS}u_i-\bar x_S\sum u_i)$ | `ib_cov_eq` (~154) |
| uncentred Chebyshev, A8(b) | `ib_cheb` (~894; `ThmM.lilW`, `lilV`) |
| SL(a), (c): $\bar x_S=O(1)$, $\hat s_j^2\in[\Sigma_{jj}/2,2\Sigma_{jj}]$, floor | `IbGood` (~289: $\abs{\bar x_j-m_j}\le1$, $\hat d_j^2$ bounds), `ib_gram_quad` (~231), `ib_eventually_good` (~835) |
| $\norm{(G_S+I)\theta^\circ}=O(n)$; $\lambda_{\min}(H)\norm\delta\le\norm r$ | `ib_Aof_sq_le`, `ib_AofT_sq_le` (~189–211), `ib_r_sq_le` (~274), `ib_sq_le_of_Hmul` (~261) |
| $n\norm{\hat D_S^{-1}\bar\theta_S-\bC_S}^2=\OP(1)$ | `ib_model_bound` (`hcentre`, ~670), `coef_Ib` (~950) |
| (II-b) Step 2, all of (a)–(d) | sentence-by-sentence table in `IIb_STEP2_NOTES.md` §3: `TS.PD.design_step`, `iib_noise_le` (~643), `iib_dot_tail` (~598), `iib_z_bound` (~142), `iib_core_bound` (~361), `Kdet` (~200), `iib_exists_t` (~981), `RnCoef_isBigO_one` (~1026), etc. (PartIIb.lean) |

**Differences between the paper and Lean that remain** (constants and bookkeeping only; nothing to change in Lean):
- (I-b) Step 3. The paper's floor uses SL(c), $\lmin(G_S)\ge n\lmin(R)/2$; Lean's `ib_gram_quad` uses $(n-1)\lmin(R)/2$.
  The paper works on the response scale; Lean works with $\tilde y=Y_c/s_y$. Lean squares the residual,
  $\norm r^2\le3(\dots)$; the paper uses the triangle inequality. The rates are identical.
- (II-b) Step 2. See `IIb_STEP2_NOTES.md` §6: the paper uses a one-sided $\chi^2$ bound but prints Lean's
  $(2+2s)e^{-t}$; the paper keeps $\sigma_{\mathcal C}$ rather than reducing to unit noise; $K(t)$ and `Kdet` are the same
  expression, but $n_\varepsilon$, $n_R$ and so the starting index differ (next section). The paper bounds its own $R_n$;
  Lean bounds `RnCoef`, and the paper's $R_n$ is at most `RnCoef` (D-PC1/D-PC2).
- (II-b) Step 2 uses **A5**. Lean: `TS.PD.design_step` (`ThmS/Design.lean`:97) needs `nWindow … ≤ n`, takes the window
  form of A5 from it (`window_of_le`) and passes it to `ldes_window` (`Design/BR.lean`:407) as `h2`. Paper: through the
  index $n_{C_q+1}$, the onset of A4 and A5 at the window; since r2 the end of (d) says so. A7′(b) is not used (both).

## Constant correspondence ($K_R$, $n_R$)

Paper = `appendix/A5_cor3.tex` after r2 (= `commitB/A5_B.tex`). Lean = `origin/lean/cor3` f67c9f81b,
`Lean/SmcBvs/Cor3/PartIIb.lean` unless another file is named. Notation: $s=s_{\mathcal C}$, $\rho=\varphi^2/4$; Lean
instantiates `Kdet s M φ0 t` at $M=2\bar\kappa$, $\varphi_0=\varphi/2$, so $q=\varphi_0^2=\rho$.

| object | paper (A5 line) | Lean (declaration : line) | relation |
|---|---|---|---|
| $t_\varepsilon$ | $\max\{1,\log(4(1+s)/\varepsilon)\}$ (l.502) | witness of `iib_exists_t` : 984, $\max\{1,\log(4(s+1)/\varepsilon)\}$; used at `RnCoef_isBigO_one` : 1040 | equal |
| $K(t)$ | $128st/\rho^2+256\bar\kappa/\rho^3+\{32\bar\kappa+16s^2(6\bar\kappa+4+3t)\}/\rho$ (l.499) | `Kdet` : 200, $(128stq+128M+16Mq^2+16s^2(3M+4+3t)q^2)/q^3$ | equal (expand with $q=\rho$, $M=2\bar\kappa$) |
| $K_R$ | $K(t_\varepsilon)$ (l.503) | `Kdet sC (2*κbar) (φ/2) t` in `RnCoef_isBigO_one` : 1042 | equal as an expression; the paper's $K_R$ bounds the paper's $R_n$, Lean's bounds `RnCoef` $\ge R_n$ |
| floor | $\lmin(G_T)\ge(n-1)\rho$ (l.465) | `hfl : (n-1)*(φ/2)^2 ≤ lambdaMin …` in `iib_red_bound` : 911 (from `hcl.floor_lam ∅` : 906) | equal |
| $n_\varepsilon$ | least $n$ with $5N^Ae^{-c_2N/L^4}\le\varepsilon/2$ for all $N\ge n$ (l.504) | `ND` = $\max\{3,N_{\rm des},\lceil2/\varepsilon\rceil+1\}$, witness of `iib_exists_design_onset` : 1002 ($N_{\rm des}$ from `exists_onset_design`, `ThmD/Numeric.lean`:77) | differ; both law-free; paper $\le$ Lean (`ND` has the defining property, and $n_\varepsilon$ is the least such index) |
| $n_R$ | $\max\{4,2s,n_B(s,A,L),n_\varepsilon\}$ (l.505) | `max (2*sC) (max (nB sC A L) ND)` in `RnCoef_isBigO_one` : 1042 | differ; both law-free; paper $\le\max\{4,\text{Lean}\}$ ($n_B$ is the same: `nB`, `Design/B2.lean`:708) |
| starting index | $\max\{n_{C_q+1},n_R\}$ (l.510) | `max (nWindow tr sC A L cψ) nR` : 1035 (`nWindow` = $n_{C_q+1}$, `ThmS/Statement.lean`:57) | differ through $n_R$ only |

The signed (II-b) asserts only that law-free $K_R$, $n_R$ **exist** (`04_main_results.tex` l.397–416), so the paper and
Lean each prove it with their own values, and nothing in the paper changes on this point.

## 4. Lean-side lines that cite removed labels or replaced wording (`git grep origin/lean/cor3`)

**`A5:PZ` / `A5:SB`.** The labels are gone. Suggested docstring text: "(paper: step inside the proof of `A5:HL`)" or
"(… of `A5:ID`)".
- `Lean/SmcBvs/Cor3/Hellinger.lean:78`: `/-- A5:PZ, including non-Borel representatives …`
- `Lean/SmcBvs/Cor3/Hellinger.lean:401`: `/-- The Gram matrix in A5:SB is positive definite …`
- `Lean/SmcBvs/Cor3/Hellinger.lean:436`: `/-- A5:SB. Uniform small-ball probability …`
- `Lean/CP1_cor3.md:312–313`: file list "Lemmas `A5:A`, `A5:V`, `A5:PZ`, `A5:M4`, `A5:HL` …, `A5:SB`, `A5:ID`"
- `Lean/CP1_cor3.md:373`: the same list
- `Lean/tasks/COR3/PLAN.md:42`: row 2, "Lemmas `A5:A`, `A5:V`, `A5:PZ`, `A5:M4`, `A5:HL`, `A5:SB`, `A5:ID`"
- `Lean/tasks/COR3/THEORY_LOCKS.md`: L30, L33 (labels gone), S07, S10 (the paper side becomes "step in HL / ID proof"),
  R17. Also L34/S11/R18: the ID statement now has no $\eta_0$, $K_0$.

**Old (II-b) Step 2 wording** ("(a) Floor", items (b)–(f), $C_R$, Markov, "A5 C.7 Step 2", $n\varphi^2/4$):
- `Lean/SmcBvs/Cor3/PartIIb.lean:31` ("paper (a) "Floor""), `:33–37` ("paper (b), (d), … (c), (e)", "paper (b)", "paper (f)").
  New letters: (a) Design, (b) Noise event, (c) Bound on the event, (d) Conclusion.
- `Lean/SmcBvs/Cor3/PartIIb.lean:44–55`: the deviation **D-W3-1** is now the paper's own route and can be reduced to
  "paper follows this route since commit B". `:52` ("`A5:C`(ii) is an identity there; only its order … is used")
  stays true.
- `Lean/CP1_cor3.md:171` ("A5 C.7 Step 2"), `:324–326` (row 7: "`λ_min(G_T) ≥ n φ²/4`, the expectation bound
  `E[R_n 1_𝓔] ≤ C_R` and Markov"), `:385–392` (D-W3-1, "the same deterministic sub-bounds (a)–(f)").
- `Lean/tasks/COR3/PLAN.md:47`: row 3, "`λ_min(G_T) ≥ nφ²/4`, Tonelli expectation `E[R_n · 1_`…".
- `Lean/tasks/COR3/MEMO_IIb_STEP2.md:132–139`: this was the request memo. It is fulfilled now; nothing to change.
- Hypothesis lists that omit A5 although the Lean route uses it (docs only): `PartIIb.lean:51` ("A3, the window A4, A6,
  A7′(a), A9′, A10") and lock rows I23, K19. Suggested: "the window A4 and A5". `MEMO_IIb_STEP2.md:17–20` already
  lists A5.
- `THEORY_LOCKS.md` I23, K19, K22 (see `B_NOTES.md` §4).

**Old (I-b) Step 3 wording** ($A_n^{-1}\to\Sigma_S^{-1}$, centred scores):
- `Lean/SmcBvs/Cor3/PartIb.lean:41–46`: D-Ib1 and D-Ib2 are now the paper's route. Their text ("The paper bounds
  `‖A_n⁻¹ ĉ_{Su}‖` via `A_n⁻¹ → Σ_S⁻¹`", "The paper centres `x_{iS}` at `m_S`") becomes stale.
- `Lean/CP1_cor3.md:394–398`: D-Ib1, D-Ib2, same.
- `THEORY_LOCKS.md` I17, I13 (Step 3 now cites SL(a), (c), not (e)).

**C(ii).** Unchanged in the paper, so `PostCond.lean:33`, `:583`, `:653` and `CP1_cor3.md:399` (D-PC1) stay
accurate.

**Stale line numbers (already U5-type).** `PartIb.lean:11–12` cites A5 l.371–426, 308–345, 266–307, 250–265. After
commit B, (I-b) is at about l.324–371, SL at about 271–307, C at about 229–269, and Q at about 215–227.

**Printed Lemma numbers.** These shift by −1 (M4, HL) or −2 (ID onwards, including all of §A.7). See `B_NOTES.md` §6.
No Lean file or lock cites an A5 Lemma A.k number (the `REUSE_MAP.md` hits are THM2's own numbering).

## 5. Lean proof sketch where Lean has to change

None. All changes go the other way: the paper moves toward the Lean routes, (I-b) Step 3 and (II-b) Step 2, and
toward the Lean statement of ID. The folded lemmas stay as Lean helpers, as the Lean lead intends.

If the Lean Dept later wants **R18** closed fully, it could add the intercept clause to `lemma_A5_ID`. The bound
$(a-\alpha)^2\le\norm h^2\le K_0^2\eta^2$ already sits inside its proof, since $h$ includes $h_0=a-\alpha_{\mathcal C}$.
It would be one more conjunct, `|a − alphaC Q| ≤ ε`, from the same $\norm h^2$ bound. This is optional and not
required by any gated statement.

## Renumbering (Lemma A.k shift caused by B1/B2; Theory manager check, 2026-12-09)

The theorem counter is shared across Appendix A. Removing `A5:PZ` and `A5:SB` shifts every later number:

| label | after A | after B |
|---|---|---|
| `A5:M4`, `A5:HL` | A.72, A.73 | A.71, A.72 |
| `A5:ID` … `A5:N5` | A.75 … A.82 | A.73 … A.80 |
| all of §A.6 and later in Appendix A (`A6:lem0` … `A7:propX`, incl. `A6:def-island`) | A.83 … A.105 | A.81 … A.103 (−2) |

Section, subsection and equation numbers do not change.

**Grep, by the Pod 5 manager.** Pattern: `Lemma|Proposition|Corollary|Definition` + `A.k`, plus a bare `A.71`–`A.105`.
- origin/lean/thm4: `Lean/CP1_thm4.md`, `Lean/tasks/THM4/*`, `Lean/SmcBvs/Thm4/*`. **No hit.**
- origin/lean/thm5: `Lean/tasks/THM5/*`, `Lean/SmcBvs/Thm5*` (no `CP1_thm5.md` on the branch). **No hit.**
- The rest of `Lean/` on both branches has only Thm 2 citations (Lemma A.2, A.4(a), A.5(d), A.6, in
  `CP1_thm2.md`, `PAPER_DELTA_thm2.md`, `STATUS_thm2.md`, `ThmS/FD/*.lean`). These are below A.71 and are not affected.
- Pod 4 and Pod 6 lock tooling (origin/theory/p1b-thm4-b, p1b-thm5-B, p1b-thm5-B-r1: `lockspans.txt`,
  `stepstable*.py/txt`, `approved_hunks.txt`): **no hit**. These lock lists key on labels, not numbers.
- Informational only: `Theory_work/Dept/p1b/thm5/plan/REVIEW_A.md:16` (on p1b-thm4-b, p1b-thm5-B, -B-r1) records that
  `A6:def-island` resolved to "(A.84)" in a past build. After B it prints as A.82. This is a historical review record,
  not a lock; refresh it at the Thm 5 trim stage if wanted.

**Verdict: no Lean or lock list cites a shifted number, so full B ships (Theory manager ruling).**

## A5:C(ii) as an upper bound: skipped (Theory manager AGREED)
N5(a) takes the limit of C(ii)'s covariance equality, so an upper bound would break it. The change would also save 0 lines
and still not match Lean's Markov form (`postProbCond_le_of_wsq`, factor 2, floor λ). D-PC1 stays a recorded deviation.
