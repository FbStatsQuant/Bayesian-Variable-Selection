# Commit B staging: (II-b) Step 2, $R_n=O_P(1)$, on Lean's route

**File:** `commitB/IIb_STEP2.tex`. It replaces everything in `appendix/A5_cor3.tex` from the line
`\emph{Step 2 ($R_n=\OP(1)$).}` up to (not including) `\emph{Step 3 (conclusions).}`. Find both lines with grep. The
file is being edited in place, so line numbers move: HEAD 3dbb815 has l.516–582; the live tree on 12-09 has l.478–543.
In the live tree a co-worker has already deleted the closing "Only the first two moments …" sentence. The replacement
covers the whole span, so it applies to either version.

**Sources.**
- HQ ruling (D-W3-1).
- `origin/lean/cor3:Lean/SmcBvs/Cor3/PartIIb.lean` (1303 lines) and `PostCond.lean` (D-PC1, D-PC2).
- Lean lead memo `acf812328:Lean/tasks/COR3/MEMO_IIb_STEP2.md`, followed where it differs from my first derivation (see §8).
- THEORY_LOCKS I23, I24, K19, K21, K22.

**Build check.** I spliced the file into a scratch copy of the manuscript and ran latexmk. Result: exit 0, no undefined
references or control sequences, and no overfull box inside Step 2 (three overfull boxes elsewhere were already there).
Every label used exists: `lem:B-des`, `lem:B-gram`, `A2:scalar`, `A2:chisq`, `A5:C`, `A5:exact`, `A3:R`, `T1s:null`.

## 1. Old → new step map

| old (HEAD l.516–582) | new | change |
|---|---|---|
| preamble: $q_n(1)$, $\mathcal E=\mathcal E^+_{\rm des}(q_n(1))$, $n\ge\max\{5,2s,n_B,n_{C_q+1},4/\varphi^2\}$, hypotheses of B-des, $P(\mathcal E^c)$ | preamble | same event and same bound. The index list becomes $\{n_{C_q+1},4,2s,n_B\}$: the $5$ and $4/\varphi^2$ terms are gone and $4$ is added (§6). The "on $\mathcal E$" bullet list moves into (a) |
| bullets "on $\mathcal E$" + (a) Floor, $\lambda_{\min}(G_T)\ge n\varphi^2/4\ge1$ | **(a) Design** | floor is now $(n-1)\varphi^2/4$ (memo), cited from Lemma B-gram rather than re-derived; "$\ge1$" is gone |
| (b) Reduction, $\|\beta-\beta^{\mathcal C}\|_{\rm st}^2\le2\|\theta-\theta^\circ\|^2$, A5:C(ii)+(iv) | **(c)**, the "Together" and "Centre" sentences | same facts, used pointwise on the event |
| (c) Sampling error, $E\|nH^{-1}X^\top u\|^2$ | **(b) Noise event** + **(c) Centre** | **replaced**: the event bound $(X_j^\top u)^2\le2t\sigma^2(n-1)$ plus the operator floor and shift $w=z+\vartheta/(n+1)$ |
| (d) Prior shrinkage, eigenvalues $\le2/(n+1)$, population $\|\theta^\circ\|^2$ bound | **(c) Centre** | **replaced**: the shift absorbs the shrinkage term. $\|\vartheta\|^2$ is bounded through the sample floor and energy on $\mathcal E$; Lemma A5:N is no longer used |
| (e) Spread, $E[v]\le2s_y^2$, $E[s_y^2\mid\text{design}]$ | **(c) Spread** | $E[v]\le2s_y^2$ kept; the bound on $s_y^2$ now holds on $\mathcal N_t$, not in expectation |
| (f) Together, cross term, $C_R$, $E[R_n1_{\mathcal E}]\le C_R$, Markov, $K_\varepsilon=2C_R/\varepsilon$, "first two moments" | **(c) Together** + **(d) Conclusion** | **replaced**: $R_n\le K(t)$ on the event; $t_\varepsilon$, $K_R=K(t_\varepsilon)$, $n_R$; a union bound replaces Markov. The "two moments" sentence is replaced by "A9′ enters through the normality of the residual given the design" |

The letters are now (a) Design, (b) Noise event, (c) Bound on the event (with Centre, Spread and Together), and
(d) Conclusion. The old letters (a)–(f) are not kept. Old (a) became new (a); old (b), (c), (d), (e) and the first half of
(f) became new (c); the second half of old (f) became new (d); new (b) is new material.

## 2. Line counts

| | source lines | words | characters |
|---|---|---|---|
| current Step 2 (HEAD) | 67 (+1 blank) | 423 | 5143 |
| current Step 2 (live tree, closing sentence already cut) | 66 (+1 blank) | 397 | 5005 |
| **new** `IIb_STEP2.tex` | **56** | 429 | 5066 |

The step is 11 source lines shorter and about the same in words and characters. It does not get much shorter, because
the new route adds the noise event (b) and the explicit choice of $t_\varepsilon$ and $n_R$. Old (c), (d) and (f) used more
display. I did not measure the rendered length reliably.

## 3. Sentence → Lean declaration (`PartIIb.lean` unless noted)

| new text | Lean |
|---|---|
| preamble: $\mathcal E$, index $\max\{n_{C_q+1},2s,n_B\}$, $P(\mathcal E^c)\le5pe^{-c_2n/L^4}$ | `TS.PD.design_step` (called at :882), binders `hnW hnB hn2s` (:868), `nB_spec` (:876, gives $n\ge3$), `hPdes` (:936) |
| (a) columns retained, $\tfrac12\le\hat s_j^2/\mathrm{Var}\le2$, $\|X_j\|^2=n-1$ | `hcl.nonconst`, `E1` = `hX.1.1` (:904–905), `iib_col_dot_self` :454 |
| (a) floor $(n-1)\rho$ | `hcl.floor_lam ∅` (:906–914); `FDClass.floor_lam` (`ThmS/FD/Defs.lean`:53), at $\varphi_0=\varphi/2$ |
| (a) energy $\|\mu\|^2\le2(n-1)\bar\kappa\sigma^2$ | `hcl.energy` ($\le nM$, $M=2\bar\kappa$, unit noise) (:923) |
| (b) $u\sim N(0,\sigma^2I)$ given the design | unit-noise law `D1.iidLaw_apply` inside `iib_iidLaw_le` :755 (after `RnCoef_affineY` :827) |
| (b) event $\mathcal N_t$ | complement of `iibNoiseBad` :591. Lean's $\|C\varepsilon\|^2$ clause is two-sided; `iib_u_bound` :523 converts it |
| (b) $P\{(X_j^\top u)^2>2t\sigma^2(n-1)\}\le2e^{-t}$ | `iib_dot_tail` :598 (`gaussianReal_abs_gt_le_sigma`) |
| (b) $\|Cu\|^2$ tail | `LX.tail_N1` (used in `iib_noise_le` :664) |
| (b) union bound $(2+2s)e^{-t}$ | `iib_noise_le` :643 |
| (c) posterior defined, $T\in\Omega$, $\pi(T)>0$ | `hD` via `exceptional_noiseData_iff` (:553), `c3_sy_pos` |
| (c) $X_T\theta^\circ=\mu$; $Y_c=\mu+Cu$ | `iib_Aof_theta` :473, `iib_noise_Y` :495 |
| (c) $g=X_T^\top u$ (centred columns), $\|g\|^2\le2tk(n-1)$ | `iib_At_eC` :509, `hg` (:572–582) |
| (c) $\Lambda=\lambda_{\min}(H_T)\ge(n^2-1)\rho\ge n^2\rho/2$ | `lamS`, `quad_Hmat_ge_lamS` (:381), `hlam` (:401), `iib_alg_lam` :225 |
| (c) $(n-1)\rho\|\vartheta\|^2\le\|\mu\|^2/\sigma^2$ | `hT` (:394), `iib_alg_qT` :231 |
| (c) Centre: $H_Tz=ng-(G_T+I)\vartheta$ | `Hmat_mulVec_slabMean_sub` (`PostCond.lean`; used :379) |
| (c) shift $w$, $\Lambda^2\|w\|^2\le\|H_Tw\|^2$, bound on $\|z\|^2$ | `iib_H_shift` :129, `iib_sq_le_of_floor` :103, `iib_z_bound` :142 |
| (c) display for $n\|z\|^2$ | `iib_alg_hc` :238, `iib_alg_nc` :220, `iib_alg_Z` :250 |
| (c) Spread: $E[v]\le2s_y^2$; bound on $s_y^2$ | `condMeanV_le_two` (:416), `hsy2` (:417–425), inside `iib_alg_B` :286 |
| (c) Spread: $n\,\mathrm{tr}H_T^{-1}\le nk/\Lambda$ | D-PC1's $|S|\,n\,E[v]/\lambda$ term (`condWSq`, `PostCond.lean`:595) |
| (c) $\|\beta-\beta^{\mathcal C}\|_{\rm st}^2\le2\|\theta-\theta^\circ\|^2$ | `iib_meanW_le` :165 ($\mathrm{mW}\le2\|z\|^2$), `hcW` (:407, $\mathrm{cW}\le2|T|$) |
| (c) final display, $K(t)$ | `iib_alg_A` :270, `iib_alg_B` :286, `iib_alg` :328, `Kdet` :200, `iib_core_bound` :361, `iib_det_bound` :539 |
| (d) $t_\varepsilon$ | `iib_exists_t` :981 |
| (d) $n_\varepsilon$ | `iib_exists_design_onset` :998 |
| (d) $K_R$, $n_R$, starting index | `RnCoef_isBigO_one` :1026 (`refine ⟨Kdet …, max (2*sC) (max nB ND)⟩` :1042; index `max (nWindow …) nR` :1035) |
| (d) response constant is null | `D1.const_y_null` (:663) |
| (d) inclusion and integration over designs | `iib_red_bound` :865, `iib_iidLaw_le` :755 (Tonelli; `iib_measurableSet_noiseBad` :702), `iib_Rn_tail` :940, `Cor2.pstar_setOf_le` (:1049) |

## 4. Constants

Here $s=s_{\mathcal C}$, $\rho=\varphi^2/4$ (Lean: $q=\varphi_0^2$ with $\varphi_0=\varphi/2$), and $M_{\rm Lean}=2\bar\kappa$.

| constant in new text | value in new text | Lean value | match |
|---|---|---|---|
| design-failure bound | $5\lvert\mathcal C\rvert e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$, $c_2=10^{-5}$ | $5p\,e^{-c_2n/L^4}$ | yes |
| floor | $\lambda_{\min}(G_T)\ge(n-1)\rho$ | $(n-1)(\varphi/2)^2$ | yes |
| energy | $\|\mu\|^2\le2(n-1)\bar\kappa\sigma^2$ | $\le nM=2\bar\kappa n$ (unit noise) | paper is tighter by $(n-1)$ vs $n$; it is Lemma B-des(iv) verbatim |
| noise event | $(X_j^\top u)^2\le2t\sigma^2(n-1)$; $\|Cu\|^2\le\sigma^2\{2(n-1)+3t\}$ | $2t\|X_j\|^2$; $2(n-1)+3t$ | yes |
| noise failure probability | $(2+2s)e^{-t}$ (internally $1+2s$; see §6) | $(2+2s)e^{-t}$ | yes, as printed |
| $\Lambda$ lower bound | $n^2\rho/2$ | $n^2q/2$ (`iib_alg_lam`) | yes |
| $\|\vartheta\|^2$ | $\rho\|\vartheta\|^2\le2\bar\kappa$ | $q\|\theta^\circ\|^2\le2M=4\bar\kappa$ | paper is tighter (it uses $2(n-1)\bar\kappa$) |
| $\|g\|^2$ | $\le2tk(n-1)\le2stn$ | `h3`: $\le k\cdot2t(n-1)$ | yes |
| $n\|z\|^2$ | $\le32st/\rho^2+32\bar\kappa/\rho^3+\bar\kappa/\rho$ | $\le32st/q^2+64\bar\kappa/q^3+8\bar\kappa/q$ | paper is tighter (it uses $n/(n+1)^2\le1/4$ and the bound $2\bar\kappa$) |
| $s_y^2$ | $\le(4\bar\kappa+4+3t)\sigma^2$ | $\le3M+4+3t=6\bar\kappa+4+3t$ | paper is tighter |
| $n\,\mathrm{tr}H_T^{-1}$ | $\le2s/(n\rho)$ | $\mathrm{cW}\cdot|T|n/\lambda$ with $\mathrm{cW}\le2|T|$ | the paper uses its exact trace, which is smaller |
| intermediate bound on $R_n$ (not printed; checkable) | $64st/\rho^2+64\bar\kappa/\rho^3+[2\bar\kappa+8s(4\bar\kappa+4+3t)]/\rho$ | — | — |
| $K(t)$ | $128st/\rho^2+256\bar\kappa/\rho^3+[32\bar\kappa+16s^2(6\bar\kappa+4+3t)]/\rho$ | `Kdet sC (2κ̄) (φ/2) t` $=(128stq+128M+16Mq^2+16s^2(3M+4+3t)q^2)/q^3$ | equal as an expression (expanded with $M=2\bar\kappa$). The paper's $K(t)$ bounds the paper's $R_n$; Lean's bounds `RnCoef`, which is $\ge$ the paper's $R_n$ |
| $t_\varepsilon$ | $\max\{1,\log(4(1+s)/\varepsilon)\}$ | `iib_exists_t`: $\max\{1,\log(4(s+1)/\varepsilon)\}$ | equal |
| $K_R$ | $K(t_\varepsilon)$, of order $\log(1/\varepsilon)$ | `Kdet … t` | equal as an expression (same caveat as $K(t)$) |
| $n_\varepsilon$ | the least $n$ with $5N^Ae^{-c_2N/L^4}\le\varepsilon/2$ for every $N\ge n$ | $N_\varepsilon=\max\{3,N_{\rm des},\lceil2/\varepsilon\rceil+1\}$, a sufficient index for the same inequality | differ; both law-free. Paper $\le$ Lean ($N_\varepsilon$ has the paper's defining property, and the paper's index is the least one) |
| $n_R$ | $\max\{4,2s,n_B(s,A,L),n_\varepsilon\}$ | $\max\{2s,n_B,N_\varepsilon\}$ | differ; both law-free. Paper $\le\max\{4,\text{Lean}\}$; the paper adds $4$ (§6) |
| starting index | $\max\{n_{C_q+1},n_R\}$ | `max (nWindow …) nR` | differ through $n_R$ only ($n_{C_q+1}=$ `nWindow`); both law-free apart from $n_{C_q+1}$ |

The full table with Lean line numbers is in `LEAN_MEMO.md`, section "Constant correspondence ($K_R$, $n_R$)".

In expanded form, $K(t)=2048\,st/\varphi^4+16384\,\bar\kappa/\varphi^6+[128\bar\kappa+64s^2(6\bar\kappa+4+3t)]/\varphi^2$.

The paper prints Lean's `Kdet` as $K(t)$. The paper's own chain gives the smaller intermediate bound in the table, and the
final display closes the gap "term by term" ($64\le128$, $64\le256$, $2\le32$, $8s(4\bar\kappa+\dots)\le16s^2(6\bar\kappa+\dots)$).
This was a choice to keep $K(t)$, $t_\varepsilon$ and $K_R$ identical to Lean's expressions ($n_R$ still differs; see the
table). If HQ prefers the tight constant, replace $K(t)$ by the
intermediate bound; that is a one-line edit, and the lock would then record paper $K\le$ `Kdet`.

## 5. Hypotheses

The new text uses (all standing hypotheses of (II-b)):
- **A3**: $|\mathcal C|\le n^A$ in $P(\mathcal E^c)$, and $|\mathcal C|\ge2$.
- **A4 (window, $c=C_q+1$)**: through Lemma B-des.
- **A5 (window, $c=C_q+1$)**: through the index $n_{C_q+1}$, the joint onset of the candidate A4 and A5 (Lemma
  B-window(a)). Since r2 the text says so at the end of (d).
- **A6**: Lemma B-des(iv).
- **A7′(a)** with $J=\emptyset$: the floor.
- **A9′**: a Gaussian residual independent of the design, so the response is constant with probability 0, together with i.i.d. rows.
- **A10**: $k\le s$.
- $|T|\ge1$: a hypothesis of (II-b), needed for Lemma B-gram ($1\le|T|$).

This is the list of I23 and the HQ ruling, plus A5. **A7′(b) is not used**, and the text says so.

**A5 is used.** It is a standing hypothesis of (II-b) (A4–A6 for the candidate problem). Lean's Step 2 uses it:
`TS.PD.design_step` (`ThmS/Design.lean`:97) takes `hnW : nWindow … ≤ n`, gets the window form of A5 from it
(`window_of_le`), and passes it to `ldes_window` (`Design/BR.lean`:407) as hypothesis `h2`. The paper's Step 2 uses A5
through the index $n_{C_q+1}$, which the signed text defines as the onset of A4 and A5 at the window. The parts of
Lemmas B-des and B-gram that the paper cites ((P), (P$^+$), (i), the energy half of (iv); B-gram) do not list A5 among
their own hypotheses; B-des(iii) and (v) do, and the paper does not cite them. The signed statement is unaffected.

The signed statement (`sections/04_main_results.tex` l.354–423) does not print $K_R$, $n_R$, $C_R$, $5$ or
$4/\varphi^2$, and it is untouched.

## 6. Where the paper states something Lean takes as a premise or black box, or where they differ

1. **$R_n$ itself.** The paper keeps its exact $R_n$ (`A5:tv`; Step 1 unchanged, K21 unchanged). The paper's $R_n$ is
   at most Lean's `RnCoef` (D-PC1/D-PC2: `RnCoef` is an upper bound of it by construction). The new text bounds the
   paper's $R_n$ directly, using A5:C(ii) as an identity and $\mathrm{tr}H_T^{-1}\le k/\Lambda$. `RnCoef` is never
   introduced in the paper, so Step 1 needs no change.
2. **Floor.** The paper proves it on the page from Lemma B-gram and A7′(a). Lean takes it from `FDClass.floor_lam`
   (Theorem 2 infrastructure). It is the same inequality; the paper's B-gram gives $n\varphi^2/4$, which is weakened to
   $(n-1)\varphi^2/4$ to match.
3. **$\chi^2$ law of $\|Cu\|^2/\sigma^2$.** The paper states it as a classical fact ($C$ is an orthogonal projection of
   rank $n-1$) and uses the one-sided Laurent–Massart bound, Lemma `A2:chisq(a)`, which gives $e^{-t}$. Lean uses the
   two-sided `LX.tail_N1`, which gives $2e^{-t}$. So the paper's union bound is $(1+2s)e^{-t}$; it prints the weaker
   $(2+2s)e^{-t}$ to keep $t_\varepsilon$ identical.
4. **Gaussian tail of $X_j^\top u$.** The paper uses Lemma `A2:scalar(i)` (Chernoff bound for a sub-Gaussian variable
   with $\kappa^2=\sigma^2(n-1)$). Lean uses `gaussianReal_abs_gt_le_sigma`.
5. **Measurability and Tonelli.** The paper says "integrating (b) over the designs in $\mathcal E$". This implicitly uses
   two facts: $\mathcal N_t$ is measurable in (design, noise), and the failure set is *contained* in a measurable set,
   so $R_n$ itself need not be measurable ($\Ps$ is the outer probability). Lean proves both (`iib_measurableSet_noiseBad`,
   `iib_iidLaw_le`). The paper leaves this at the level of the old text, which also wrote $\Ps(R_n>K)$.
6. **Unit-noise reduction.** Lean needs `RnCoef_affineY`. The paper carries $\sigma_{\mathcal C}$ through the normalised
   $\vartheta,z,g$ instead, so the reduction is not needed (memo §2 allows this).
7. **$n\ge4$.** Lemma A5:C is stated for $n\ge4$, so $4$ is in the paper's index list. Lean's `condMeanV_le_two` needs
   only $n\ge3$, which comes from $n_B$. The extra $4$ is law-free and harmless. To drop it, restate A5:C(i)–(ii) for
   $n\ge3$: the proof of (i) already says "for $n\ge3$"; only the variance formula needs $\nu>2$, that is $n\ge4$.
8. **Constant response is null.** The paper cites A3:R(a) and `T1s:null`, as the old text did. Lean uses `D1.const_y_null`.

**Blockers: none.** Everything the Lean route uses has a paper counterpart already in the appendix: Lemmas B-des(P$^+$,
i, iv), B-gram, A2:scalar(i), A2:chisq(a), A5:C(i, ii, iv), A3:R(a), and `A5:exact`.

## 7. Lock-list items whose content changes

- **I23** (II-b Step 2): items (a)–(f) (Floor … Together) become (a) Design, (b) Noise event, (c) Bound on the event
  (Centre, Spread, Together), and (d) Conclusion. The line range moves. The lock's hypothesis list (A3, A4 window, A6,
  A7′(a), A9′, A10) is not exhaustive: A5 also enters, through $n_{C_q+1}$ (paper) and `design_step`/`ldes_window`
  (Lean); the r2 text names it. A7′(b) is still unused (stated in the text). — **changed by HQ ruling**
- **K19** (starting index of item 3): unchanged in form, $\max\{n_{C_q+1},n_R\}$ with law-free $K_R,n_R$, and no $n_\beta$.
  On the paper side, the "A5 l.516–521, 579–582" text now gives $n_R=\max\{4,2s,n_B,n_\varepsilon\}$ explicitly, and the
  $5$ and $4/\varphi^2$ terms are gone. — **changed by HQ ruling** (paper wording only; the Lean side is unchanged)
- **K21** (form of $R_n$): **unchanged**. Step 1 and `A5:tv` are untouched; the paper keeps its exact $R_n$.
- **K22** ($C_R$, $K_\varepsilon$ of Step 2): **changed by HQ ruling**. In detail:
  - $C_R=((24+32\bar\kappa)s+4\bar\kappa)/\varphi^2$ is **removed**.
  - $E[R_n1_{\mathcal E}]\le C_R$ is **removed**.
  - The Markov step $P^*(R_n>K)\le C_R/K+P^*(\mathcal E^c)$ is **replaced** by $P^*(\text{fail})\le P(\mathcal E^c)+(2+2s)e^{-t}$.
  - $K_\varepsilon=2C_R/\varepsilon$ is **replaced** by $K_R=K(t_\varepsilon)$, with $K=$ `Kdet`$(s,2\bar\kappa,\varphi/2,\cdot)$ and
    $t_\varepsilon=\max\{1,\log(4(s+1)/\varepsilon)\}$; it is of order $\log(1/\varepsilon)$.
  - "$\lambda_{\min}(G_T)\ge n\varphi^2/4$ (l.536–538)" becomes $\ge(n-1)\varphi^2/4$.
  - The index list $\{5,2s,n_B,n_{C_q+1},4/\varphi^2\}$ becomes $\{n_{C_q+1},4,2s,n_B,n_\varepsilon\}$.
  - Kept: $\mathcal E=\mathcal E^+_{\rm des}(q_n(1))$, $q_n(1)=\min\{|\mathcal C|,\lceil C_q\log n\rceil\}$, and
    $P^*(\mathcal E^c)\le5|\mathcal C|e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$.
  - The "Keep" column should now read: $K$ depends only on $(s,\bar\kappa,\varphi,t)$; $R_n\le K(t)$ on
    $\mathcal E\cap\mathcal N_t$; $P(\mathcal N_t^c\mid\text{design})\le(2+2s)e^{-t}$.
- **I24** (Step 3): **unchanged**. "The starting indices are those of the input and of Step 2" is still true.

Other text that cites Step 2: Remark (ii) of the readings (live l.~732, "On the event $\mathcal E$ of
Section~\ref{A5:IIb} …") uses $\mathcal E$ and $\mathrm{sd}(x_j)^2/\hat s_j^2\ge\tfrac12$. Both are still provided, in the
preamble and in (a). Lemma A5:N4(ii)'s proof cites $\mathcal E$ too, and $\mathcal E$ is unchanged.

## 8. Differences from the memo (memo followed unless stated)

- **Floor.** My first draft used $n\varphi^2/4$ from B-gram. I switched to the memo's $(n-1)\varphi^2/4$, so
  $\Lambda\ge n^2\rho/2$ as in `iib_alg_lam`.
- **$K$.** My first draft used the paper's tight constant. I switched to printing `Kdet` exactly, with the tight chain
  shown as the middle step of the display.
- **Not followed: citing Lemma A2:design.** The memo's §3 design facts are exactly Lemma `A2:design` (o), (ii), (iii),
  Theorem 2's (E) and (F$_\lambda$). The text cites B-des and B-gram instead: they state exactly the facts used, and
  A2:design also assumes A2 in place of A10. A5 is used either way (through $n_{C_q+1}$; Lean through `design_step`), so
  this choice does not remove A5 from Step 2. The inequalities are the same.
- **(N2) one-sided.** See §6.3. The printed probability is the memo's $(2+2s)e^{-t}$.
- **Paper carries $\sigma_{\mathcal C}$** instead of reducing to unit noise. The memo §2 allows this.
- **The paper's $R_n$ is kept**, as the memo §1 and the manager's point 4 allow. Step 1 is unchanged.
