# R2 (Theorem 2, Part C on the frame): notes for `draft/R2_partC.tex`

Drafter F-R2 (Fable 5.2, high), 2026-12-09. Nothing in `Manuscript/` or `Lean/` was edited; nothing committed.
Written against: `PLAN.md` (R0, R2, §2.0, §6.4–6.6), `PRECHECK.md` (I1, I2, I5, I6), `draft/R0_frame.tex` as it
stood on 12-09 (labels `A0r:sec`, `A0r:comp`, `A0r:noise`, `A0r:test`), and the commit-1 working tree of
`A2_thm2.tex` / `A0e_design.tex` (Z1 done, Z2 pending). "Old" = Part C at HEAD (`A2_thm2.tex` 108–374).

## 0. What the draft contains, and what was checked

- Section I: the new Part C (setting and class, Proposition `A2:FD`, good event, Lemma `A2:ongood`, Lemma
  `A2:supersums`, Lemma `A2:sagainst`, $n_0$, proof). Sections II–V: old→new snippets for `A0e` (Gram
  inequality), Part B, Part D and the opening.
- Mechanical checks: braces, environments, `$` and displays balance; LF only. A private build of HEAD with the new
  Part C spliced in (two `pdflatex` passes, no `bibtex`, frame not yet `\input`) gives **0 errors**, no new overfull
  box, the only undefined references being the four `A0r:` labels. Not done: a build with the snippets of II–V
  applied (they depend on the final commit-1 text), and the full clean build of `build_check.sh`.
- Every inequality was derived by hand (the chain is in §4 below); no reviewer has read the draft yet.
- Manager's four fixes: (1) $\mathsf h\to\bar{\mathsf h}$ before every expectation: done, and said in the text;
  $C_{\rm FD}$ carries $e^{3\bar{\mathsf h}}$ (§3). (2) $1\le s_0\le\min(q,K)$ is in the class ((W) and
  $s_0\le K$) and stated; every completion $D\supseteq S_0$ is non-empty, so the $D=\emptyset$ case does not
  occur in Part C. (3) Section II of the draft adds the quadratic-form Gram inequality, with its proof line;
  §5 lists it as new Lean. (4) $m^\sharp_n$ does not occur in the new text.

## 1. Old → new step map

| Old Part C (HEAD lines) | New | Comment |
|---|---|---|
| Setting: class with (E), (F$_\lambda$), (F$_w$ to $m^\sharp_n$), $\mathcal X^{\rm BM}_n$, BM($c$), $J^{\rm samp}$ (110–128) | class of $(X,\theta^*,q,J^\circ)$ with (W), (E; $M$), (F; $g_0,q$), (SIG) | one class; $J^\circ\subseteq S_0$ is a parameter; `BM` is "$J^\circ=S_0$" |
| Proposition `A2:FD`, two suprema (130–135) | Proposition `A2:FD`, same label, same two losses $Z^{\rm(iv)}$, $Z^{\rm(i)}$ | constants now in $(s_0,A,M,g_0,c,C_w)$; no $\varphi_0$ |
| Contrast coordinates, (C.1) (141–151) | frame `A0r:sec`; (C.1) kept as a recalled display | $y_c,e_c,\mu_c,Q^c_S,\ell$ are the frame's |
| Lemma `A2:sizetail`: contrast marginals (C.2), envelope (C.3), Chebyshev scale event, numerator, Laplace window (C.4), assembly (155–204) | 6 lines "Sizes" in the proof: `A0r:test`(c) on $\mathcal L=\{|S\cup S_0|>q\}$ and `A0t:weights` | no $m^\sharp_n$, no $R_m$, no $\{E'\le2N\}$, no $\mathcal B_n$ |
| Good event (G1)–(G4), Lemma `A2:goodprob` (206–234) | $H=\mathcal H_{\log n}(q)$ of `A0r:noise` ((N1), (N2)); $P_e(H^c)\le3/n$ | (G3) → (N2) on the full block $S_0\cup J$; (G4) → (N2) and $4C_*$ |
| $\delta_n$, $\bar\delta_n$; Lemma `A2:ongood` (a)–(d) (236–264) | $\delta_n$ (explicit in $C_w$); Lemma `A2:ongood` (a)–(c) | (c) $E_n$ and (d) $\eta_n$ are gone |
| $\upsilon_n$, $\epsilon_n$; Lemma `A2:supersums` (a), (b), $\Upsilon_n$, $q_n$, $c_q$ (265–299) | Lemma `A2:supersums`: one statement, $E_e[\mathbf 1_H\Xi_{>a}]\le2e^{\bar{\mathsf h}}K_{s_0,a}\varrho_n^{a+1}$; (C.3) | direct truncated first moment at dimension $j$; $\varrho_n$ replaces the second meaning of $q_n$ |
| Lemma `A2:sagainst` (a) crude, (b) with *Fit*, *Signal* (`A2:signal`), *Noise*, (C.5) (301–335) | crude bound = `A0r:comp`(a); Lemma `A2:sagainst`: *Fit*, *Signal and noise*, *Conclusion* | signal from (SIG) (population), no $J^{\rm samp}$, no (F$_\lambda$), no $E_n$ |
| Threshold $n_0$: 11 conditions (337–341) | 5 conditions (§3) | |
| Proof: `A2:assemble`, (C.6), (C.7), bound for $Z^{\rm(iv)}$, bound for $Z^{\rm(i)}$ (343–374) | one proof: split $\mathcal L$, $\mathcal U$, supersets; *Sizes*, *Underfitting*, *Expectations* | ONE assembly; $Z^{\rm(i)}$ adds the single term $\mathbf 1_H\Xi_{>0}$ |

Part B (commit-1 text → R2): display loses $\varphi_0$; (iii) (F$_\lambda$) → (F; $g_0,q_n$); (iv) (F$_w$) → (W);
(vi) $\theta^{*2}_j\ge b_j^2/2$, $J_n\subseteq J^{\rm samp}_n$, BM($c$) → (SIG) and "$J_n=S_0$ under A7$'$(b)";
(vii) loses $J^{\rm samp}_n$; the size-check paragraph goes (its $s_0+j_0\le C_q\log n$ half survives as one sentence
in the proof of (vi)). Part D: Steps 2–3 use the class $(X,\theta^*,q_n,J_n)$ and
$Z^{(a)}_n=Z^{\rm(iv)}$ (an equality now); Step 4 names the constants $(s_0',A,M_E,g_0,c,C_q+1)$. (D.1), (M),
Steps 5–8, $C_E:=C^\circ+1$, $n_E:=\max\{3,2s,n_B,n^\circ,n_{A,L}\}$ are verbatim.

## 2. Labels

Kept (same label; content as in §1): `A2:partC`, `A2:FD`, `A2:ongood`, `A2:supersums`, `A2:sagainst`,
`A2:eq:C.1`, `A2:eq:C.2`, `A2:eq:C.3`.

| Removed label | Consumers in `Manuscript/jrssb_draft` (grep, HEAD and working tree) |
|---|---|
| `A2:sizetail` | `A2_thm2.tex` only (proof of `A2:FD`) |
| `A2:goodprob` | `A2_thm2.tex` only |
| `A2:superset`, `A2:signal`, `A2:assemble` (phantom anchors) | none |
| `A2:eq:C.4`, `C.5`, `C.6`, `C.7` | `A2_thm2.tex` Part C only |

No file other than `A2_thm2.tex` cites any Part B/C/D label of §A.3 (`A2:partB`, `A2:partC`, `A2:partD`,
`A2:design`, `A2:FD`, `A2:eq:C.*`, `A2:eq:D.1`, `A2:M`, `A2:ratelb`: zero outside hits). Nothing outside
`A2_thm2.tex` loses a label it cites. Also affected, not edited here:

- `A2:weights`(d) (`A0t_tools.tex` 215–219, 229–234): after R2 it has **no consumer** ($m^\sharp_n$ and `(d)` occur
  only there and in the old Part B/C). Its removal is R3 / PLAN §4; the lock checks the whole environment
  (`lock_check.py`, Pod 1 list), so it must be coordinated, not dropped silently.
- `A4_cor2g_part1.tex` (main) has its own $\varphi_0$, $J^{\rm samp}_n$, (F$_\lambda$), $\Upsilon_n$, $\mathcal G_n$: they
  are defined there and cite nothing of §A.3. No redirect needed.
- Pod tools that name removed labels and must be regenerated after the commit: `tools/lean_map.py` (rows 199–210),
  `tools/usage_map.py` (150–153).
- `A0t_tools.tex` 291 says "Part B of Section `app:thm2`": Part B keeps its heading.

## 3. Line counts, thresholds, constants

**Lines (physical, `A2_thm2.tex` wrapping).** Part C: **267 → 177** (−90, −34%); non-blank 232 → 154; characters
24,392 → 15,534 (−36%). Private build (HEAD + new Part C, no bibliography): 186 → 184 pages; Part D starts on p. 74
instead of 77 and §A.4 on p. 77 instead of 79, so Part C saves **about 2.2 pp** (5.75 → about 3.5). Part B/D/opening
snippets: about −10 lines more (size check −4, items (iii)–(vii) −3, proofs (iii)–(vii) about −1 net, Steps 2–3 −2).
This is **below the plan's estimate** (Part C to 100–115 lines, −2.9 to −3.6 pp): the class, the list of constants
and the three lemmas are written out in full, and every step is justified. Where the lead may still cut: the
recalled display (C.1) (3 lines, it repeats the frame), the two-line roadmap sentence after the proposition.

Block by block (old → new lines, each block with the sequences defined just before it): setting, proposition,
notation 47 → 45; size-tail lemma 51 → 0; good event and on-good 59 → 35; supersets 36 → 32; $S$ against
completion 36 → 26; $n_0$ and proof 38 → 39 (6 of them are the sizes).

**Thresholds.** Part C has one, $n_0=n_{\rm FD}$: the least integer such that every $n\ge n_0$ satisfies

| Condition | Depends on | Used for |
|---|---|---|
| $n\ge5$ | — | $2\sqrt{n+1}\le n$, i.e. $(2p)^{s_0}(n+1)^{s_0/2}\le n^{s_0(A+1)}$ ($2n\le3N$ and $(n+2a_0)/(n-1)\le2$ need only $n\ge3$) |
| $n\ge M+1$ | $M$ | $a_D\le2b_++\frac32N\le2n$ |
| $\delta_n\le\frac12$, $\delta_n=2\sqrt{\log n/N}+[(3A+5)C_w+5](\log n)^2/N$ | $A,C_w$ | $\lVert e_c\rVert^2\le\frac32N$; $\lVert(I-P_D)e_c\rVert^2\ge N/2$; the scale condition of `A0r:noise` |
| $e^{2\epsilon_n}\le4$ (gives $\upsilon_n\le2$) and $\varrho_n\le\frac12$ | $s_0,A,g_0,C_w$ | $\varrho_n\le c_\varrho r_n$; $e^{\upsilon_n\mathsf h/2}\le e^{\bar{\mathsf h}}$; the geometric sum |
| $c\log n\le2n$ | $c$ | $\log(1+x)\ge x/2$ at $x=c\log n/(2n)$ |

All five are in $(s_0,A,M,g_0,c,C_w)$ only, deterministic, and hold for all large $n$ ($\delta_n\log n\to0$). Six of
the old eleven are gone ($n\ge16$; $N\varphi_0^2\ge1$; $8(M+1)\le N\varphi_0^2$; $(12b_0+8)(M+1)+\dots\le N$;
$n\ge c/(c-L_*)$; $n/5\ge(s_0(A+1)+2)\log n$). The frame adds none: `A0r:noise`'s scale condition is implied by
$\delta_n\le\frac12$ and $s_0\le q\le C_w\log n$; `A0r:test` holds for every $n\ge3$.
Theorem level (Part D, unchanged form): $n\ge\max\{3,2s,n_B(s,A,L),n_{C_q+1}\}$ for the design event;
$n^\circ:=\max_{s_0'\le s}n_{\rm FD}(s_0')$ at $(s_0',A,M_E=2\bar\kappa,g_0=c_\psi/8,c=C_\beta^2/16,C_w=C_q+1)$, so
$n^\circ$ depends on $(s,A,\bar\kappa,c_\psi,C_\beta)$; $n_{A,L}$ ($5n^Ae^{-c_2n/L^4}\le r_n$); $n_E$ is their maximum.
$n_{C_q+1}$ and $n_\beta$ enter exactly as printed.

**Constants.** $C_{\rm FD}$ is a sum of: $3$ (from $P_e(H^c)$); $2^{s_0+1}\kappa^2/c_{\rm den}$ (sizes; $\kappa$,
$c_{\rm den}$ of `A0r:test`, functions of $(M,g_0)$); $2^{s_0}e^{2\bar{\mathsf h}}(1+2e^{\bar{\mathsf h}}K_{s_0,0}c_\varrho)$;
$2^{5s_0/2+1}e^{\bar{\mathsf h}}K_{s_0,j_0}c_\varrho^{j_0+1}(j_0/e)^{j_0/2}$; and, for $Z^{\rm(i)}$, $2e^{\bar{\mathsf h}}K_{s_0,0}c_\varrho$.
The text does not print this formula ("let $C_{\rm FD}$ be the sum of these constants"), so the frozen remark
"$C_E$ is an existence constant" and Step 8's sentence stay true. **New dependence to record:** $C_E$ contains
$e^{3\bar{\mathsf h}}$ with $\bar{\mathsf h}=3(2\bar\kappa+1)(1+8/c_\psi)$, and it no longer depends on $\varphi$; both are
inside the printed list $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ (a function of a sublist). The printed sentence
in Step 4 is kept verbatim.

**Printed constants: where each is used, and how tight.**

| Printed | Used in | Margin |
|---|---|---|
| $C_{\rm sel}=4\sqrt{c_0}$ | Part B (vi): $C_\beta>C_{\rm sel}\iff c=C_\beta^2/16>c_0$; (SIG) holds with exactly $4c\log n$ | exact: the factor 16 is $\frac12$ (isometry) $\times\frac12$ ($\log(p\sqrt n)\ge\frac12\log n$) $\times\frac14$ (the 4 of (SIG)); none to spare in the algebra |
| $c_0\ge4C_*(k,A)$ | `A2:sagainst`: $N_S\le\lVert P_De_c\rVert^2\le[(3A+5)(s_0+j_0)+3]\log n\le4C_*\log n<c\log n$ | not tight: e.g. $s_0=A=1$: $43\le99.3$ |
| $c_0\ge32[k(A+1)+2]$ | `A2:sagainst`: $n^{s_0(A+1)-c/8}\le n^{-2}$ | not tight: the exponent is below $-3s_0(A+1)-8$ |
| $j_0=\lceil(2A+1)s_0\rceil+1$ | $\frac{j_0+1}2\ge s_0(A+\frac12)+1$ (tail beyond $j_0$); $j_0\ge3s_0+1$ (in $4C_*$) | first one exact up to the ceiling, as now |
| $C_q$, $n_{C_q+1}$ | Part B (iv): if $q_n<p$, $2^{q_n}\ge n^{2s(A+2)+8}\ge n^{s_0(A+1)+1}$ | not tight |

So no printed constant had to be stretched. ST-1 ($C_{\rm sel}=2\sqrt{c_0}$) remains an option only: the 4 of (SIG)
is spent against the noise ($\sqrt{4c}-\sqrt c=\sqrt c$).

## 4. The chain of inequalities (for the line check)

1. Class ⇒ frame hypotheses: (E; $M$), (F; $g_0,q$), $1\le s_0\le\min(q,K)$.
2. On $H$, $n\ge n_0$ (`A2:ongood`): $\lVert e_c\rVert^2\le N(1+\delta_n)$; for $S_0\subseteq D$, $|D|\le q$:
   $\lVert P_De_c\rVert^2\le[(3A+5)C_w+3](\log n)^2$, so $\lVert(I-P_D)e_c\rVert^2\ge N(1-\delta_n)$; scale from
   `A0r:noise`; $N/2\le a_D\le6b_0(M+1)+\frac32N\le2n$; $\lVert P_De_c\rVert^2\le\tau_j$ or $\le4C_*\log n$.
3. Supersets: `A0r:comp`(e) (determinant, rank $j$); (C.2) twice gives $0\le Q^c_{S_0}-Q^c_D\le\chi^2_J+\mathsf h$;
   $2b+Q^c_D\ge N(1-\delta_n)$; $\nu/N=(n+2a_0)/(2N)$; $\chi^2_J\le\lVert P_De_c\rVert^2\le\tau_j$;
   `A2:chisq`(b) at dimension $j$; `A2:weights`(c); geometric sum. The bound (C.3) holds for every $e$ (its left
   side is 0 off $H$), so the expectation needs no independence.
4. Underfitting: $2b+Q^c_S\ge a_D+V_S$; $2b+Q^c_D\le a_D+\mathsf h$; $\nu/a_D\le2$; $\sqrt{V_S}\ge\sqrt{4c\log n}-\sqrt{N_S}$;
   $N_S<c\log n$; $(1+c\log n/(2n))^{-\nu}\le n^{-c/8}$; prior $\le(2p)^{s_0}$, determinant $\le(n+1)^{s_0/2}$.
5. Sizes: $\sum_{\mathcal L}w\le2^{s_0-q}$; `A0r:test`(c) with $\mathcal G=\mu_c+H$; (W).
6. Assembly: at most $2^{s_0}$ models per completion; $j\le j_0$ against `A2:sagainst`, $j>j_0$ against `A0r:comp`(a);
   $(2p)^{s_0}(n+1)^{s_0/2}r_n^{j_0+1}\le2^{3s_0/2}(j_0/e)^{j_0/2}r_n$.
7. Part B (vi): $\mu-X_S\gamma=X_Du$, $u_j=\theta^*_j$; Gram inequality (first form); A7$'$(a) on $D$;
   $(\Theta_Du)_j=\beta^*_j\operatorname{sd}(x_j)$.

Frame facts used, with the label in `R0_frame.tex` of 12-09:

| Fact | Label | Hypotheses there |
|---|---|---|
| setting, $y_c=\mu_c+e_c$, $\ell$, $\Pi(S)\le\ell(S)/\ell(S_0)$, $\lVert X_{c,S}\theta-\mu_c\rVert=\lVert X_S\theta-\mu\rVert$ | `A0r:sec` | $s_0\le K$ |
| $\ell(S)/\ell(S\cup S_0)\le(2p)^{s_0}(n+1)^{s_0/2}$ | `A0r:comp`(a) | every data set |
| $Q^c_S\ge\lVert(I-P_S)y_c\rVert^2$; $(I-P_D)y_c=(I-P_D)e_c$ | `A0r:comp`(b) | $D\supseteq S_0$ |
| $Q^c_D\le\lVert(I-P_D)e_c\rVert^2+\mathsf h$ | `A0r:comp`(c) | (F), $1\le|D|\le q$ |
| $D_{S\cup J}/D_S\ge\{c_D(n+1)\}^{|J|}$, rank of $P_{S\cup J}-P_S$ | `A0r:comp`(e) | (F), $|S\cup J|\le q$ |
| $\mathcal H_x(\bar d)$, $P_e\le3e^{-x}$; scale, $b_\pm$, $\bar{\mathsf h}$ | `A0r:noise` | (E), $s_0\le\bar d$, its scale condition |
| $E_e[\mathbf 1\{y_c\in\mathcal G\}\Pi(\mathcal E)]\le\mathsf D_n\sum_{\mathcal E}w$; bound on $\mathsf D_n$ | `A0r:test`(c) | (E), (F), $s_0\le q$ |

`A0r:joint`, `A0r:comp`(d), `A0r:test`(a), (b) are not cited by Part C (they are inside `A0r:test`(c)).

## 5. Lean-proof sketch (read-only; nothing in `Lean/` was touched or built)

Public declarations that must not move: `ThmS/Statement.lean` (all), `thm_th_select`, `cor_fixed_effects`
(`ThmS/Proof.lean`), the constants `j0sel`, `Cstar`, `c0sel`, `Csel`, `Cq`, `nWindow`. `FDConclusion`
(`ThmS/Integrate.lean` 41) and `FDClass` are internal and change.

| Module (`Lean/SmcBvs/ThmS/…`) | Lines | After R2 |
|---|---:|---|
| `Statement`, `Summaries`, `Reduce`, `Proof` | 137, 174, 165, 224 | **kept**; `Proof` only re-reads the new `expectation_bound` |
| `Consts` | 135 | **kept** (`Lstar_le_c0sel`, `c0sel_lt_of_Csel_lt`, Cor 1 arithmetic) |
| `FD/Chi` | 267 | **kept**: `chi_trunc` (needs $d\le\tau$: here $\tau_j=\mathsf B_Aj\log n\ge j$), `projDiff_*`, `chi_upper` |
| `FD/Defs` | 78 | **rewritten**: `FDClass` gets a window `q`, the floor `∀ T, 1 ≤ |T| ≤ q → g0 ≤ λ_min`, (W), and a target `J : Finset` with (SIG); `msharp`, `Jsamp`, `BM` deleted; `Ziv` takes `J`; `Zi`, `Lstar` kept |
| `FD/Frame` | 377 | **reduced**: `lr`, `lr_eq`, `postProb_le_sum_lr`, `PT`, `yc`, `bsc`, `chiJ`, `NS`, `VS`, `DeltaS` kept; `En`, `etaN`, `delta2N`, `rhoN`, `CmF`, `msharp_add_le` deleted; `NCond` 11 → 5 fields; `deltaN`, `upsN`, `epsN`, `qN` re-stated with `Cw`, $\mathsf B_A$ |
| `FD/SizeScale`, `FD/SizeDen`, `FD/SizeTail` | 178, 344, 352 | **replaced** by the frame's evidence bound and one call. Reused as they are: `Dist/LemmaX/P1.thmTa` (envelope), `P1.lemNum` (unit expectation of the numerator), `ContrastMarg`. New: `A0r:test`(a) for every $y$ (Gamma bound on $[\nu,\nu+\sqrt\nu]$; shared with R1), and the prior tail $\sum_{|S\cup S_0|>q}w\le2^{s_0-q}$ (from `Prior/Lemmas.lem_prior_c_tail`; the present `prior_tail_msharp` goes) |
| `FD/GoodDefs`, `FD/GoodG12`, `FD/Good` | 89, 178, 57 | **reduced** to (N1), (N2): `g1_bad_le`, `g2_bad_le`, `union_chi_le` reused with the size-dependent threshold $(3A+5)|T|\log n+3\log n$ (present G2 has the uniform one) |
| `FD/GoodG34` | 195 | **deleted** ((G3), (G4) follow from (N2) by `projDiff ≼ P_D`, one lemma) |
| `FD/OnGood` | 348 | **rewritten** (about half): `onGood_a`, `onGood_b` survive in the new form; `onGood_c`, `onGood_En`, `onGood_d` deleted |
| `FD/Super`, `FD/SuperExp` | 377, 248 | **reworked, same skeleton**: `superset_ratio` loses `fd_M_ge` / `fd_tdiff` (strong floor) and uses the ridge-fit upper bound at $g_0$; `ups`, `ups_expect`, `fd_prior_count`, `KS` kept with $\mathsf B_A$ for `CAF` and the range $j\le q-s_0$ |
| `FD/Under` | 396 | **reworked**: `under_ratio_crude` kept; `under_ratio_good`, `u_score` replaced by the two-line fit bound; `signal_lower` (from (F$_\lambda$)) deleted, (SIG) is a hypothesis; `under_ratio_signal` restated |
| `FD/UnderMass`, `FD/Assembly`, `FD/Main` | 232, 286, 373 | **reworked, shorter**: `u_fibre_card`, `under_mass_le` kept in form; `a_sum_Jsamp`, `signal_kappa`, `postProb_split_msharp` deleted; `Ziv_pointwise`, `Zi_pointwise` become one statement plus the superset term; `thmFD` proves the new `FDConclusion` |
| `FD/Threshold` | 294 | **reduced** (5 conditions; the $p$-free forms of $\delta_n,\epsilon_n,\varrho_n$ are now definitions, not bounds) |
| `Design` | 221 | **reworked**: `design_step` returns the new `FDClass` at `q = qwin n p s A 1`, `J = Jsel`: floor from `ldes_window` (all $T$ in the window, already there as `hFW`), (W) from `card_le_qwin` (`Design/BR.lean` 352) and a few new lines of arithmetic on `qwin` ($q\le(C_q+1)\log n$; $2^q\ge n^{C_q\log2}$ if $q<p$), (SIG) from the quadratic-form Gram inequality (below) and `SelAssumptions`' A7$'$(a); the blocks $\theta^{*2}_j\ge b_j^2/2$, `Jsel ⊆ Jsamp`, `BM` are deleted |
| `Integrate` | 355 | **small**: `FDConclusion` restated; `lossIncl_le_Ziv` becomes an equality with `Ziv … (Jsel …)`; `lossExact_le_Zi` kept; `expectation_bound` instantiates `Cw := Cq + 1` |

**New Lean (not in the frozen tree).**
1. *Quadratic-form Gram inequality* (PRECHECK I5): export of the step `hS` inside `gram_floor_one`
   (`Design/B2.lean` 342–432): on `E1 ∧ E2 q`, for `T` non-empty with `|T| ≤ q` and `u : T → ℝ`,
   `n/2 * (w ⬝ᵥ Γ *ᵥ w) ≤ u ⬝ᵥ (G_T *ᵥ u)` with `w = pad (ũ)`, `ũ k = (σ k / dcol D k) * u k`. About 15–30 lines;
   `gram_floor_one` then becomes its corollary (no change to its statement, so Thm 1 and Cor 2G are unaffected).
2. *(SIG) from it* (new, about 60–100 lines): the variational identity $\min_\gamma\lVert\mu-X_S\gamma\rVert^2$ as a
   quadratic form of $G_D$ at a vector with $j$-th entry $\theta^*_j$ (`colSub_mulVec_split`, `u_mu_eq` exist),
   $\lambda_{\min}$ of the correlation block from A7$'$(a), and $(\sigma_j/\hat s_j)\theta^*_j=\sigma_j\beta^*_j$.
3. *Frame items* shared with R1: `A0r:test`(a) and (c) (extends `P1.thmTa`, `P1.lemNum` with an event), and the
   window form of the noise event.

Order of work for a matched proof: (1) → new `FDClass`/`FDConclusion` → frame items → `OnGood` → `Super*` →
`Under` → `UnderMass`/`Assembly`/`Main` → `Design` → `Integrate` → rebuild `Proof`. The measurable majorant for the
outer expectation (`lintegral_le_good`) and the conventions for excluded data are untouched. Rough size, consistent
with PLAN: 1,100–2,100 lines reworked, net −750 to −1,450; not built, not estimated more finely here.

## 6. Open points and risks

1. **Host of the Gram inequality.** The working tree has it as Lemma `lem:B-gram` with both inequalities
   (`eq:B-aux-centred`); the manager's ruling is that commit 1 keeps the floor form only. Section II of the draft
   is written so that it is the commit-2 edit in that case and a no-op otherwise. Part B (vi) cites
   "the first inequality of `eq:B-aux-centred` (Lemma `lem:B-gram`)": one token to change if the host becomes
   `lem:B-des`(vi).
2. **Size check in Part B (PRECHECK I6(v)).** The pre-check asks to keep $s_0+j_0\le C_q\log n$. In this draft it is
   not needed for the proof: (SIG) is stated only for $|S\cup S_0|\le q$, and Part C sends every other model to
   $\mathcal L$. It is kept as one parenthetical sentence at the end of the proof of (vi) (it shows that the window
   clause of (SIG) excludes nothing); the lead may keep or delete it.
3. **Frame not final.** Labels and symbols follow `R0_frame.tex` of 12-09. If `A0r:noise` changes its family
   ($\bar d$) or its scale condition, Lemma `A2:ongood`(b) is the only place to touch; if `A0r:test`(c) is restated
   in terms of an event of $e$ rather than a set $\mathcal G$ of values of $y_c$, drop "$\mathcal G:=\mu_c+H$".
4. **Snippets against a moving text.** Sections III–V quote the commit-1 working tree of 12-09 (before Z2 and Z5
   are final). The NEW texts do not depend on it; the OLD anchors must be re-located when commit 1 lands.
5. **Length.** Part C is 177 lines, not 100–115 (§3). The saving is about 2.2 pp for Part C plus about 0.2 pp in
   Parts B/D.
6. **$C_E$.** Larger than before by the factor $e^{3\bar{\mathsf h}}$ (the weak floor replaces the strong one in the
   ridge error); allowed by the statement and by remark 1, but it is a real change of the proof constant.
7. **Not independently checked.** The mathematics follows PLAN §6.4–6.6 with the pre-check's corrections; the
   draft itself (in particular Lemma `A2:ongood`(a)–(c), the count "at most $2^{s_0}$ models per completion", and
   the Part B (vi) identity) has had no non-author read.
8. **Out of scope, flagged:** `A2:weights`(d) is now unused (R3); `A0b` notation rows were not checked for
   single-proof symbols of the old Part C; the "Notation" paragraph of the opening ("In Part C, $p$ stands for
   $p_{\rm ret}$") still holds.
