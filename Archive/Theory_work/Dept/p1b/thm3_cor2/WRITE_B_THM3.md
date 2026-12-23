# Commit B, Theorem 3 part: write record (lead theorist, Fable 5.2)

2026-12-09, final version after the non-author reviews R5 (B1) and R6 (B2). File edited:
`Manuscript/jrssb_draft/appendix/A3_thm3.tex` only. Everything from `\subsubsection{Lemma R` to the end of the file
is byte-identical to commit B `2dd6102a`. Statements and assumptions are untouched. Not committed.

## Result

Base = main `daa0cf7f` (commit A, A3 = 611 lines) + B3 + the notes nit = A3 with 585 lines. This is the commit-B
tree with the B1 and B2 hunks reverted.

| Variant | A3 lines | Change | Thm 3 part, pages | §A.4, pages | Paper |
|---|---|---|---|---|---|
| main `daa0cf7f` (commit A) | 611 | | 7.84 | 10.57 | 182 |
| base (main + B3 + nit) | 585 | −26 | 7.84 | 10.25 | 182 |
| **B1 alone** on base | 603 | **+18** | 8.15 (+0.31) | 10.50 | 182 |
| **B2 alone** on base | 575 | **−10** | 7.62 (−0.22) | 10.06 | 181 |
| **B1 + B2 + B3** (working tree) | 593 | +8 on base | 7.92 (+0.08) | 10.26 | 182 |

Pages are heading positions read from the built PDF (about ±0.05).

By block. B1: inputs sentence (l.80–81) 0; Lemma P 14 → 14; (i) Steps 2–4 32 → 50 (+18). B2: (I-3) 5 → 5; Lemma F1
−4; F2(b) 0 (one reference renumbered); (ii) 22 → 24; (iii) Step 2 23 → 15.

**Commit B does not shorten the paper.** B2 saves 10 lines. B1 costs 18: the tail route needs the two tail bounds
with their proofs, the good sets, the uniform bound over good draws and the passage $t\to\infty$. My estimate in
FABLE_THM3 §9 (0 to −10 lines for B1) was wrong in sign. B1's case is the Lean saving only.

Checks: B1 + B2, B1 alone and B2 alone were each built in full: **0 errors, 0 undefined references, 0 undefined
citations, 0 multiply-defined** (B1 + B2 with `tools/build.sh`; 0 overfull boxes in A3).
`tools/lockcheck.sh daa0cf7f`: **PASS**.

## Review fixes applied to the paper (R5 nits 3 and 4; nothing else)

- l.80–81: "Section A.4.8 applies the Hellinger bound, Lemma `lem:B-hell`(a), and proves the two tail bounds used
  there."
- Step 2 of (i): probabilities are written with the paper's $\mathbb P$, so $P$ is the projection only; (T2) is
  stated for a projection of rank $q\le r$, and its proof says that $\norm{P\mathsf z}^2$ is chi-square with $q$
  degrees of freedom, so $\E e^{\norm{P\mathsf z}^2/4}=2^{q/2}\le2^{r/2}$. Step 3 applies it "with $r=\abs S$".
- Step 4 of (i): "for this fixed $S$ and $t$ the same bound applies to every good draw"; "for the empty model the
  term multiplied by $\kappa_n$ is zero"; "$\Phi_n(t)$ depends on the data, on $S$ and on $t$, not on the draw".

## Patches

`patches/B1_thm3_tails.patch` (3 hunks) and `patches/B2_thm3_logodds.patch` (5 hunks), relative to the base above.
Tested with `git apply --check` and `git apply` on the base file: B1 alone, B2 alone, B1 then B2, B2 then B1. Each
result is byte-identical to the built variant; both orders give the working tree. The B2 patch did not change in
this round.

## B1 and B2 are disjoint

- **B1:** the inputs sentence (l.80–81); Lemma P (l.111–124: the moment clause becomes "$B_S/v$ has the gamma law with
  shape $\nu$ and rate 1"); Steps 2–4 of (i). Step 1 of (i), `A3:split` and `A3:draw` are unchanged. B1's text does
  not cite Lemma F1.
- **B2:** item (I-3) (l.87–91, "determinant ratios and ridge fit"); Lemma F1 (item (ii) and its proof removed; the old
  (iii) is now (ii)); the reference in the proof of F2(b); the whole of §`A3:sec-ii`; Step 2 of (iii).

## Old → new step map

**(i) (B1).**

| Old (commit A) | New |
|---|---|
| Step 1: `lem:B-hell`(a), plug-in intercept, `A3:draw`, $e_n$, $\kappa_n$ | unchanged |
| Step 2: $\E[(v-\sigC^2)^2\mid S]\to0$ from the inverse-gamma mean and variance | Step 2: two tail bounds with proofs, (T1) gamma law, (T2) projected Gaussian vector. Step 3, "Variance": good set $\mathcal V_t$ of conditional mass $\ge1-2e^{-t}$; once $\nu>2t$, $\sup_{\mathcal V_t}\abs{v-\sigC^2}=:r_n(t)\to0$ |
| Step 3: trace identity `A3:cond`; mean limit; spread bound | Step 3, "Coefficients": the same mean limit for $\bar b_S$; $X_S(\theta_S-\bar\theta_S)\sim N(0,v\mathsf M_S)$, $\mathsf M_S\preceq P_{X_S}$; by (T2), $\norm{X_S(\theta_S-\bar\theta_S)}^2\le v(2\abs S\log2+4t)$ off a conditional event of mass $\le e^{-t}$; on good draws $\norm{b_S-\bar b_S}^2\le s_n(t)\to0$ |
| Step 4: posterior mean `A3:hellmean` $\to0$, Markov | Step 4: every good draw has $d_H^2\le\Phi_n(t)$ (`A3:good`), $\Phi_n(t)\to0$; eventually $\Pi\{d_H>\epsilon\mid S,\Dn\}\le3e^{-t}$; $\limsup\le3e^{-t}$ for every $t$, so the limit is 0 |

**(ii) (B2).**

| Old | New |
|---|---|
| Log-odds against $\Cc$, written out | Display `A3:logodds` for any pair $(S,U)$; determinant ratios from (I-3) = `A2:smoother`(e) |
| $\varrho_n(S)$ from the RSS bounds, with $2.02$; midpoint $1+\eta_S/2$; index $N_S$ | $q_S/q_{\Cc}\to\sigma^2_S/\sigC^2>1$ from F2(b) (third limit) and M0(a), (d) |
| `A3:ex`: explicit exponential bound | `A3:ex`: $\limsup n^{-1}\log\pi(S)\le-\frac12\log(\sigma^2_S/\sigC^2)<0$ |

**(iii) Step 2 (B2).**

| Old | New |
|---|---|
| Log-odds against $T$, written out | `A3:logodds` with $U=T$ |
| F1(ii) twice: $d\log(n+1)-\abs S\log2$ | nested ratio: $-\frac12\log(D_S/D_T)\le-\frac d2\log\frac{n+1}2$ |
| $g_n$ display | unchanged |
| denominator floor from index $N''_S$; $C_{1,P}$, $C_{2,P}$ | $\nu/q_S\to1/\{2(1-\rho^2_\Cc)\}$, bounded |
| `A3:odds` with $C_{1,P}\log\log n+C_{2,P}$ | `A3:odds` with $(\nu/q_S)\,g_n$; $\to-\infty$ because $\log\log n/\log(n+1)\to0$ |

## Labels and citations

- **Removed (internal, no reference left):** `A3:cond`, `A3:hellmean` (B1).
- **Added (internal):** `A3:good` (B1), `A3:logodds` (B2).
- **Lemma F1 after B2:** items (o), (i), (ii), where (ii) is the old (iii)
  ($\mathrm{RSS}^{\rm std}_S\le Q_S\le\mathrm{RSS}^{\rm std}_S+2$). Uses renumbered: proof of F2(b), (iii) Step 2. No
  file outside A3 cites an item of F1.
- **New citations, read-only.** B1: `A2:smoother`(b). B2: `A2:smoother`(e) through (I-3). No reference to the proof
  of Corollary 2G.

## Lean-proof sketch

**Sources (R5 finding 1).** `ThmM` **is on main**: main `daa0cf7f` and the tag `lean-thm3-original` (`afd0e99a`) hold
the identical `Lean/SmcBvs/ThmM/` tree, imported by the root `Lean/SmcBvs.lean`. So every `ThmM` line number below is
valid on both. The baseline modules differ slightly between the two: **line numbers of baseline modules below are
those of main `daa0cf7f`** (at the tag the same declarations sit a few lines later, and `postNum_eq_sum` is in
`CondLaw.lean` instead of `ModelMass.lean`). No module other than the root imports `ThmM`.

### B1

**Target.** Re-prove `ThmM.tendsto_postProb_slice_hellinger_zero` (`ThmM/PartI.lean:446`) with its type unchanged.
`thm_mis_partI_of_partII` (`PartI.lean:476`, caller at l.492) and `Proof.lean` then compile as they are.

**Conditional versus joint (R5 finding 2).** The paper bounds the *conditional* probability
$\Pi\{d_H>\epsilon\mid S,\Dn\}\le3e^{-t}$. The Lean target is the *joint slice* $\Pi(S,\ d_H>\epsilon\mid\Dn)$. Both
come from one mass inequality, which is what Lean should prove and keep to the last step:
`modelMass D S E ≤ ofReal (3 * exp (-t)) * modelMass D S ⊤`. Dividing by the positive finite total evidence
`postNum D ⊤` gives the joint bound $3e^{-t}\,\pi(S)\le3e^{-t}$; dividing by the positive model mass
`modelMass D S ⊤` would give the paper's conditional bound. These are identities at each fixed $n$; they hold also
when $\pi(S)\to0$. Lean needs only the first.

**Verified declarations it uses.**

| Step | Declarations |
|---|---|
| Gamma tail of $v$ given $S$ | `SmcBvs.LX.igMeasure_tail` (`Dist/LemmaX/CondLaw.lean:51`), for $\nu,\beta,t>0$: it bounds by $2e^{-t}$ the mass of the **complement of the variance good set** on positive draws, $\{\nu+\sqrt{2\nu t}+t\le\beta/v\ \vee\ \beta/v\le\nu-\sqrt{2\nu t}\}$. No hypothesis on the data. From `gammaMeasure_upper`, `gammaMeasure_lower` (`Probability/ChiSquare.lean:380, 386`). The paper's (T1) and $\mathcal V_t$. |
| Gaussian tail of $\theta$ given $(S,v)$ | `SmcBvs.LX.cond_theta` (`CondLaw.lean:292`), from `gauss_tail_generic` (`:175`), for $n\ge1$, $v>0$, $t\ge0$: the inner integral over $\{v(2\abs S\log2+4t)<\norm{A(\theta-m_S)}^2\}$ is $\le e^{-t}$ times the full inner integral; it holds for $S=\emptyset$. The paper's (T2), same threshold. |
| Mass inequality | Template `SmcBvs.LX.good_cond` (`Dist/LemmaX/Good.lean:534–613`). Its hypotheses are specific to Lemma X; its proof after the construction of the bad variance set transfers to any event `E` that fails on good draws: pointwise in $v$ by `cond_theta`, then `cond_law_integral` (`Posterior/ClosedForm.lean:371`), `igMeasure_Ioi` (`:343`), `inner_u` (`:295`), `joint_eq` (`:290`), `bPost_pos` (`:236`). For measurability of the inverse-gamma density use the existing `ThmM.measurable_igDens` (`PostP.lean:44`), so no import of `Good.lean` is needed. `lintegral_mono` needs no measurability of `E`. |
| Normaliser | `SmcBvs.LX.postNum_eq_sum` (`Dist/LemmaX/ModelMass.lean:25`), `postNum_univ_pos_lt_top` (`ClosedForm.lean:413`); copy the model-membership split and the final `ENNReal.div_le_of_le_mul`, `ENNReal.toReal_mono` from the present `postProb_slice_hellinger_le` (`PostP.lean:968–996`), including the zero terms at the other models. |
| Good draw ⇒ small distance | `ThmM.draw_hell_sq_le` (`PostP.lean:666–677`) bounds the draw by the response variance $s_y^2v$ and the standardised $\norm{\theta-m_S}^2$. `gram_quad_of_univ` (`PartI.lean:43–58`, valid for every $S$, also empty), rewritten with `gram_eq_Aof` (`ClosedForm.lean:162`) and `quad_G` (`LinAlg/Ridge.lean:133`), gives $\norm{\theta-m_S}^2\le\norm{A(\theta-m_S)}^2/g$. On the variance good set use the two endpoints of $s_y^2v$ with `BS = sy^2 * bPost` (`PostP.lean:377`); the maximum of the two endpoint errors avoids a supremum over draws. |
| Limits on $\Omega_0$ | kept: `tendsto_eN`, `tendsto_kappaN`, `tendsto_betaBar_S`, `tendsto_meanErr` (`PartI.lean:308–399`), `lemma_F2_a/b/c`, `lemma_M0_c`. $B_S/\nu\to\sigC^2$: the body of `tendsto_condMeanV` (`PartI.lean:237–275`) with $\nu$ for $\nu-1$. New: $\sqrt{2\nu t}/\nu\to0$, and "eventually $\nu>2t$". |
| Conclusion | for $\eta>0$ take $t$ with $3e^{-t}<\eta$; eventually the slice is $\le3e^{-t}$; with `postProb_nonneg` this is `Tendsto … (𝓝 0)`. |

**Bypassed `ThmM` declarations.** R5 checked the consumers: the only references from surviving code are the three in
the body being replaced (`PartI.lean:456, 458, 466`).
- `PostP.lean` l.42–190, except `measurable_igDens` (kept, see above): `igMeasure_Iic`, `igMeasure_univ`,
  `igMeasure_isProb`, `ig_ae_pos`, `ig_integral_eq`, `Gamma_sub_one`, `ig_moment_one`, `ig_moment_two`,
  `ig_integrable_id`, `ig_integrable_sq`, `ig_variance`.
- `PostP.lean` l.210–372: `exp_scale_ineq`, `quad_nonneg_of_posDef`, `continuous_quad`, `tendsto_slope_rpow`,
  `lintegral_quad_gauss_le`, `lintegral_sqnorm_gauss_le`.
- `PostP.lean` l.387–518: `nuPost_gt_two`, `joint_nonneg`, `lintegral_joint_theta`, `quad_Hmat_ge`,
  `theta_lintegral_le`.
- `PostP.lean` l.700–996: `condMeanV`, `condVarV`, `hellMeanBound`, `PsiV`, `bound_alg`, `PsiV_eq`,
  `integrable_PsiV`, `integral_PsiV`, `hellMeanBound_nonneg`, `PsiV_nonneg`, `lintegral_ig_PsiV`,
  `postProb_slice_hellinger_le`.
- `PartI.lean` l.236–296 and l.400–443: `tendsto_condMeanV`, `tendsto_condVarV`, `tendsto_spread`,
  `tendsto_hellMeanBound_zero`.
- `PostP.lean` `gram_quad_empty`, `gram_quad_of_le_lambdaMin` (l.1001–1013): already without a code caller (only
  documentation mentions them); `gram_quad_of_univ` suffices.

**Kept and still used:** `lemma_H`, `measurable_igDens`, `BS`, `betaBar`, `betaBar_eq_betaOrig`, `eN`, `kappaN`,
`meanErr`, `ex_delta_sq_le`, `sum_betaOrig_sub_sq`, `delta_sq_le`, `draw_hell_sq_le`, `PostP` §8 (`KS…`,
`betaBar_eq`); `PartI` §1–3 (`gram_quad_of_univ`, `postProb_le_add_sum`, `postProb_hellinger_le_split`, `LcC`, `dmC`,
`gN` and their lemmas), `tendsto_one_div_sub_one` (used at `PartI.lean:344`).

**Size (source estimate, no build).** R5 counted 846 gross removable lines (741 in the four `PostP` spans, 105 in
`PartI`). New ≈ 270–390. Net ≈ −456 to −576; planning range −450 to −600. Risk Medium: the ENNReal mass step and the
"eventually, for every good draw" statement.

### B2

**The frozen Lean already proves the two terminal limits that B2 needs; no new Lean proof is required for B2**
(R6, source review; compilation, statement lock and axiom checks remain with the Lean verifier).

- **(ii).** `ThmM.tendsto_postModel_zero_of_not_superset` (`PartII.lean:175–245`) takes the limit of the actual ratio
  $(2b_0+Q_S)/(2b_0+Q_\Cc)$ from `lemma_F2_b` and the gap of `lemma_M0_d` (l.187–222), then uses a fixed midpoint
  with the parameterised bound `postModel_le_exp` (l.84–88). **Lean proves exponential decay using a fixed
  midpoint.** The sharp $\limsup$ in the revised display `A3:ex` follows by applying the existing bound for each
  parameter $1<m<L$ and letting $m\uparrow L$, where $L=\sigma^2_S/\sigC^2$; the selected $m=(1+L)/2$ alone gives a
  weaker exponent. The terminal theorem proves the zero limit that (ii) needs. If the verifier wants the displayed
  coefficient in Lean, record it as an intermediate statement.
- **(iii) Step 2.** `ThmM.tendsto_postModel_zero_of_ssuperset` (`PartIII.lean:193–394`; l.229–237, 267–301, 311–394)
  verifies the support conclusion with the comparator $T$, the gain of `rssRaw_gain_le` (`:110`), the same
  inequality $\log t\le t-1$, **the older determinant bound** ($d\log(n+1)-\abs S\log2$, from two one-model bounds)
  **and an eventual denominator floor** with `mul_log_le_quarter` (`:169`). The assembly starts at l.428.

**Optional simplification that B2 permits** (−60 to −140 lines; plausible, unmeasured):
- one comparison lemma from `log_scoreW` (`PartII.lean:65`), `scoreW_pos` (`:53`), `lemma_F1_o` (`ScoreF1.lean:406`),
  for any pair $(S,U)$;
- determinant ratios: `Dfac_ratio_le` (`LinAlg/SpectralDet.lean:458`) for the comparison with the full model;
  `Dfac_ratio_ge_lambdaMin` (`:487`) with $g=1$ and the F1(i) floor of the larger model for strict supersets, also
  for $T=\emptyset$; `Dfac_ratio_ge` (`:466`) if the intermediate $f(1)^d$ is wanted. The bridge is definitional:
  `Aof_eq_colSub`, `DS_eq_Dfac_colSub` (`Cor2G/DetFacts.lean:632, 637`, both `rfl`), applied as at l.654–658 there.
  (`ThmM` does not import `Cor2G/DetFacts` today; the two `rfl` lemmas can be restated locally.);
- `Tendsto` of $\nu/q_S$ from `lemma_F2_b`, and $\log\log n=o(\log n)$ from `Real.isLittleO_log_id_atTop`, in place of
  the floor and of `mul_log_le_quarter`.

**Bypassed if that simplification is done:** `postModel_le_exp`, `half_mul_log_succ_le` (`PartII.lean:84, 152`),
`mul_log_le_quarter` (`PartIII.lean:169`), each used only by the terminal limit of its own module.
**Types that must not change:** the two terminal limits, `thm_mis_partII`, `thm_mis_partIII`, `lemma_F1_o`,
`lemma_F1_iii` (keep this Lean name; it is the paper's F1(ii) after the renumbering), `rssRaw_gain_le`, `lemma_L`.

**The F1(ii) declarations, now without a paper item** (`ScoreF1.lean:443–484`, 42 lines):

| Declaration | Proof callers at the tag |
|---|---|
| `F1_half_le_f` (`:445`) | `lemma_F1_ii_lower` only |
| `lemma_F1_ii_upper` (`:451`) | `lemma_F1_ii` only |
| `lemma_F1_ii_lower` (`:460`) | `lemma_F1_ii` only |
| `lemma_F1_ii` (`:480`) | `PartII.lean:113–114` (in `postModel_le_exp`), `PartIII.lean:289–290` (in `tendsto_postModel_zero_of_ssuperset`) |

The four have **no other proof callers at the tag**. The library entry point `Lean/SmcBvs.lean` imports the `ThmM`
modules, and those imports allow the deletions once both callers are replaced. If the frozen proofs are kept,
`lemma_F1_ii` stays as a helper: the two one-model bounds **suffice for both terminal limits** (subtracting them
gives $d\log(n+1)-\abs S\log2$ in (iii)); the paper's sharper $d\log2$ comes from the nested-model ratio.

## Review outcome

R5 (B1) and R6 (B2): PASS-WITH-FIXES; the paper mathematics passes. R5 findings 1–2 and R6 findings 1–3 are
incorporated in the Lean sketch above; R5 nits 3–4 are applied in the paper. The hand-off memo is `HANDOFF.md`.
