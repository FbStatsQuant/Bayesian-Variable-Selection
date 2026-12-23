# R2 (Theorem 2, Part C on the frame): notes for `draft/R2_partC.tex` (v2)

Drafter F-R2 (Fable 5.2, high), 2026-12-09. Nothing in `Manuscript/` or `Lean/` was edited; nothing committed.
v2 = v1 with the gating review `REVIEW_R0R2.md` applied (findings 2, 3, 4, 5, 6, 7), the frame switched to
`draft/R0_frame_tight.tex`, every OLD anchor re-aligned with HEAD (manuscript files as of commit 1b, 7c63018d;
unchanged by the later merge of main), and the manager's ruling on `A2:weights`(d) (removed in commit 2).
"Old" = Part C at HEAD, `A2_thm2.tex` 116–382. Line numbers of `A2_thm2.tex`, `A0e_design.tex`, `A0t_tools.tex`
are HEAD lines.

## 0. What the draft contains, and what was checked

- Section I: the new Part C (setting and class, Proposition `A2:FD`, good event, Lemma `A2:ongood`, Lemma
  `A2:supersums`, Lemma `A2:sagainst`, $n_0$, proof). Sections II–VI: old→new snippets for `A0e` (statement of
  `lem:B-gram`), Part B, Part D, the opening (roadmap; the size-cutoff paragraph is deleted) and `A0t`
  (`A2:weights`(d) removed).
- Mechanical checks: braces, environments, `$` and displays balance; LF only. Private build of HEAD with the tight
  frame `\input` after `A0e_design` and the new Part C spliced in (two `pdflatex` passes, no `bibtex`):
  **0 errors, 0 undefined references**, no overfull box in the frame or in Part C (the build has one overfull box
  that is already at HEAD: the display in the proof of `lem:B-gram`, `A0e_design.tex` 68–71, 28.7pt). Not done: a
  build with the snippets II–VI applied, and the full clean build of `build_check.sh`; both belong to the
  integration (commit 2a).
- Mathematics: derived by hand (§4) and passed by the non-author gating review (`REVIEW_R0R2.md`,
  PASS-WITH-FIXES; its fixes are applied, see its "Applied" section).

## 1. Old → new step map

| Old (HEAD lines) | New | Comment |
|---|---|---|
| Opening: "The size cutoff", (C.0) `A2:eq:cut`, $m^\sharp_n=m_n(0)$, $R_m$, $C_m$ (32–49) | deleted (snippet O-2) | the window $q$ is the only size cutoff |
| `A2:weights`(d) (`A0t_tools.tex` 215–219, proof 229–234) | **A2:weights(d) removed; cited only by the superseded signed THM2.md Part C** (snippets W-1, W-2) | label, title, opening sentence, (a)–(c) verbatim; `lock_check.py` "NOTE 2d" |
| `lem:B-gram`, floor form (`A0e_design.tex` 51–54) | display with both inequalities (snippet A-1); proof verbatim | the proof at HEAD already proves the quadratic form |
| Setting: class with (E), (F$_\lambda$), (F$_w$ to $m^\sharp_n$), $\mathcal X^{\rm BM}_n$, BM($c$), $J^{\rm samp}$ (118–136) | class of $(X,\theta^*,q,J^\circ)$ with (W), (E; $M$), (F; $g_0,q$), (SIG) | one class; $J^\circ\subseteq S_0$ is a parameter; BM is "$J^\circ=S_0$" |
| Proposition `A2:FD`, two suprema (138–143) | Proposition `A2:FD`, same label, same two losses $Z^{\rm(iv)}$, $Z^{\rm(i)}$ | constants in $(s_0,A,M,g_0,c,C_w)$; no $\varphi_0$ |
| Contrast coordinates, (C.1) (149–159) | frame `A0r:sec`, `A0r:joint`; (C.1) kept as a display | $y_c,e_c,\mu_c,Q^c_S,\ell$ are the frame's |
| Lemma `A2:sizetail`: (C.2), (C.3), Chebyshev scale event, numerator, Laplace window (C.4), assembly (163–212) | "Sizes" in the proof (7 lines): `A0r:test`(c) on $\mathcal L=\{|S\cup S_0|>q\}$, `A0t:weights` | no $m^\sharp_n$, $R_m$, $\{E'\le2N\}$, $\mathcal B_n$ |
| Good event (G1)–(G4), Lemma `A2:goodprob` (214–242) | $H=\mathcal H_{\log n}(q)$ of `A0r:noise` ((N1), (N2)); $P_e(H^c)\le3/n$ | (G3), (G4) follow from (N2) on the full block |
| $\delta_n$, $\bar\delta_n$; Lemma `A2:ongood` (a)–(d) (244–272) | $\delta_n$ (explicit in $C_w$); Lemma `A2:ongood` (a)–(c) | $E_n$, $\eta_n$ gone |
| $\upsilon_n$, $\epsilon_n$; Lemma `A2:supersums` (a), (b), $\Upsilon_n$, $q_n$, $c_q$ (273–307) | Lemma `A2:supersums`: $E_e[\mathbf 1_H\Xi_{>a}]\le2e^{\bar{\mathsf h}}K_{s_0,a}\varrho_n^{a+1}$; (C.3) | truncated first moment at dimension $j$; $\varrho_n$ replaces the second meaning of $q_n$ |
| Lemma `A2:sagainst` (a), (b), `A2:signal`, (C.5) (309–343) | `A0r:comp`(a); Lemma `A2:sagainst`: *Fit*, *Signal and noise*, *Conclusion* | signal from (SIG); no $J^{\rm samp}$, (F$_\lambda$), $E_n$ |
| Threshold $n_0$: 11 conditions (345–349) | 5 conditions (§3) | |
| Proof: `A2:assemble`, (C.6), (C.7), two bounds (351–382) | one proof: $\mathcal L$, $\mathcal U$, supersets; *Sizes*, *Underfitting*, *Expectations* | ONE assembly; $Z^{\rm(i)}$ adds $\mathbf 1_H\Xi_{>0}$ |

Part B (58–115): display loses $\varphi_0$; (iii) (F$_\lambda$) → (F; $g_0,q_n$); (iv) (F$_w$) → (W); (vi) → (SIG) and
"$J_n=S_0$ under A7$'$(b)"; (vii) loses $J^{\rm samp}_n$; the size-check paragraph (96–99) goes, its first half
kept as one sentence in the proof of (vi). Part D (403–431): Steps 2–3 use the class $(X,\theta^*,q_n,J_n)$ and
$Z^{(a)}_n=Z^{\rm(iv)}$ (an equality now); Step 4 names the constants $(s_0',A,M_E,g_0,c,C_q+1)$. (D.1), (M),
Steps 5–8, $C_E:=C^\circ+1$, $n_E:=\max\{3,2s,n_B,n^\circ,n_{A,L}\}$ are verbatim. Opening: the roadmap sentences on
Part B/C (14–21) are restated; commit 1b has no "Where each assumption enters" paragraph any more.

## 2. Labels

Kept (same label; content as in §1): `A2:partC`, `A2:FD`, `A2:ongood`, `A2:supersums`, `A2:sagainst`,
`A2:eq:C.1`, `A2:eq:C.2`, `A2:eq:C.3`, and `A2:weights` (items (a)–(c)), `lem:B-gram`, `eq:B-aux-centred`.

| Removed label | Consumers in `Manuscript/jrssb_draft` (grep at HEAD) |
|---|---|
| `A2:sizetail` | `A2_thm2.tex` only (proof of `A2:FD`) |
| `A2:goodprob` | `A2_thm2.tex` only |
| `A2:superset`, `A2:signal`, `A2:assemble` (phantom anchors) | none |
| `A2:eq:C.4`, `C.5`, `C.6`, `C.7` | `A2_thm2.tex` Part C only |
| A2:eq:cut (C.0) | Only A2_thm2.tex uses this label. Removing the cutoff paragraph and replacing Parts B and C removes its definition and all uses. |

No file other than `A2_thm2.tex` cites any Part B/C/D label of §A.3. Nothing outside `A2_thm2.tex` loses a label it
cites. Also:

- `A2:weights`(d): removed by ruling. Its only citation in the paper is `A2_thm2.tex` 49 ("… which is not used
  here"), deleted with the cutoff paragraph. Item (b) then has no citation either (it was used by the proof of (d)
  and by line 46); it stays verbatim under the lock. The lemma's title still reads "prior weights and the size
  cutoff" (not edited; flagged).
- After R2, `A2_thm2.tex` no longer cites `eq:B-mnt` (`A1_thm1.tex` 53) or `eq:B-cutoff-window`
  (`A0e_design.tex` 163); both stay for Theorem 1 until R1/R3.
- `A4_cor2g_part1.tex` (main) has its own $\varphi_0$, $J^{\rm samp}_n$, (F$_\lambda$), $\Upsilon_n$, $\mathcal G_n$; it
  cites nothing of §A.3. No redirect needed.
- Pod tools that name removed labels and must be regenerated after the commit: `tools/lean_map.py`,
  `tools/usage_map.py`.
- `A0t_tools.tex` 291 says "Part B of Section `app:thm2`": Part B keeps its heading.

## 3. Line counts, thresholds, constants

**Lines (physical).** Part C: **267 → 174** (−93, −35%); non-blank 232 → 151; characters 24,362 → 15,422 (−37%).
Other snippets, approximate: opening −19 (cutoff paragraph), Part B −3 (items −4, size check −5, proofs +6: the
proof of (SIG) is longer than the old (vi)), Part D 0, `A0t` −10. Private build of HEAD + tight frame + new Part C:
Part C runs from p. 69 to p. 73 (at HEAD, without the frame: p. 71 to p. 77), a saving of about 2.2–2.4 pp for
Part C; the cutoff paragraph and (d) add roughly 0.5 pp when the snippets are applied (not built). This is
**below the plan's estimate** (Part C to 100–115 lines, −2.9 to −3.6 pp): the class, the list of constants and the
three lemmas are written out in full.

Block by block (old → new lines): setting, proposition, notation 47 → 42; size-tail lemma 51 → 0; good event and
on-good 59 → 35; supersets 36 → 32; $S$ against completion 36 → 26; $n_0$ and proof 38 → 39 (7 are the sizes).

**Thresholds.** Part C has one, $n_0=n_{\rm FD}$: the least integer such that every $n\ge n_0$ satisfies

| Condition | Depends on | Used for |
|---|---|---|
| $n\ge5$ | — | $2\sqrt{n+1}\le n$, i.e. $(2p)^{s_0}(n+1)^{s_0/2}\le n^{s_0(A+1)}$ ($2n\le3N$ and $(n+2a_0)/(n-1)\le2$ need only $n\ge3$) |
| $n\ge M+1$ | $M$ | $a_D\le2b_++\frac32N\le2n$ |
| $\delta_n\le\frac12$, $\delta_n=2\sqrt{\log n/N}+[(3A+5)C_w+5](\log n)^2/N$ | $A,C_w$ | $\lVert e_c\rVert^2\le\frac32N$; $\lVert(I-P_D)e_c\rVert^2\ge N/2$; the scale condition of `A0r:noise` |
| $e^{2\epsilon_n}\le4$ (gives $\upsilon_n\le2$) and $\varrho_n\le\frac12$ | $s_0,A,g_0,C_w$ | $\varrho_n\le c_\varrho r_n$; $e^{\upsilon_n\mathsf h/2}\le e^{\bar{\mathsf h}}$; the geometric sum |
| $c\log n\le2n$ | $c$ | $\log(1+x)\ge x/2$ at $x=c\log n/(2n)$ |

All five are in $(s_0,A,M,g_0,c,C_w)$ only, deterministic, and hold for all large $n$ ($\delta_n\log n\to0$). Six of
the old eleven are gone. The frame adds none: `A0r:noise`'s scale condition is implied by $\delta_n\le\frac12$ and
$s_0\le q\le C_w\log n$; `A0r:test` holds for every $n\ge3$.
Theorem level (Part D, unchanged form): the design event needs $n\ge\max\{3,2s,n_B(s,A,L),n_{C_q+1}\}$;
$n^\circ:=\max_{s_0'\le s}n_{\rm FD}(s_0')$ at $(s_0',A,M_E=2\bar\kappa,g_0=c_\psi/8,c=C_\beta^2/16,C_w=C_q+1)$.
Thus $n^\circ$ depends only on $(s,A,\bar\kappa,c_\psi,C_\beta)$. Choose $n_{A,L}$ so $5n^Ae^{-c_2n/L^4}\le r_n$ for all
$n\ge n_{A,L}$. Put $n_E=\max\{3,2s,n_B(s,A,L),n^\circ,n_{A,L}\}$. Part (a) uses the separate onset $n_{C_q+1}$, and
part (b) also uses $n_\beta$.

**Constants.** $C_{\rm FD}$ is a sum of: $3$ (from $P_e(H^c)$); $2^{s_0+1}\kappa^2/c_{\rm den}$ (sizes; $\kappa$,
$c_{\rm den}$ of `A0r:test`, functions of $(M,g_0)$); $2^{s_0}e^{2\bar{\mathsf h}}(1+2e^{\bar{\mathsf h}}K_{s_0,0}c_\varrho)$;
$2^{5s_0/2+1}e^{\bar{\mathsf h}}K_{s_0,j_0}c_\varrho^{j_0+1}(j_0/e)^{j_0/2}$; and, for $Z^{\rm(i)}$, $2e^{\bar{\mathsf h}}K_{s_0,0}c_\varrho$.
The text does not print this formula ("let $C_{\rm FD}$ be the sum of these constants"), so the frozen remark
"$C_E$ is an existence constant" and Step 8's sentence stay true. $C_E$ and $n_E$ depend on
$(s,A,L,c_\psi,\bar\kappa,C_\beta)$, a sublist of the printed list $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$; the printed
sentence of Step 4 is kept verbatim.

**Printed constants: where each is used, and how tight.**

| Printed | Used in | Margin |
|---|---|---|
| $C_{\rm sel}=4\sqrt{c_0}$ | Part B (vi): $C_\beta>C_{\rm sel}\iff c=C_\beta^2/16>c_0$; (SIG) holds with exactly $4c\log n$ | exact: the factor 16 is $\frac12$ (isometry) $\times\frac12$ ($\log(p\sqrt n)\ge\frac12\log n$) $\times\frac14$ (the 4 of (SIG)) |
| $c_0\ge4C_*(k,A)$ | `A2:sagainst`: $N_S\le\lVert P_De_c\rVert^2\le[(3A+5)(s_0+j_0)+3]\log n\le4C_*\log n<c\log n$ | not tight: e.g. $s_0=A=1$: $43\le99.3$ |
| $c_0\ge32[k(A+1)+2]$ | `A2:sagainst`: $n^{s_0(A+1)-c/8}\le n^{-2}$ | not tight: the exponent is below $-3s_0(A+1)-8$ |
| $j_0=\lceil(2A+1)s_0\rceil+1$ | $\frac{j_0+1}2\ge s_0(A+\frac12)+1$ (tail beyond $j_0$); $j_0\ge3s_0+1$ (in $4C_*$) | first one exact up to the ceiling, as now |
| $C_q$, $n_{C_q+1}$ | Part B (iv): if $q_n<p$, $2^{q_n}\ge n^{2s(A+2)+8}\ge n^{s_0(A+1)+1}$ | not tight |

No printed constant had to be stretched. ST-1 ($C_{\rm sel}=2\sqrt{c_0}$) remains an option only.

## 4. The chain of inequalities

1. Class ⇒ frame hypotheses: (E; $M$), (F; $g_0,q$) including $1\le s_0\le\min(q,K)$.
2. On $H$, $n\ge n_0$ (`A2:ongood`): $\lVert e_c\rVert^2\le N(1+\delta_n)$; for $S_0\subseteq D$, $|D|\le q$:
   $\lVert P_De_c\rVert^2\le[(3A+5)C_w+3](\log n)^2$, so $\lVert(I-P_D)e_c\rVert^2\ge N(1-\delta_n)$; scale from
   `A0r:noise`; $N/2\le a_D\le6b_0(M+1)+\frac32N\le2n$; $\lVert P_De_c\rVert^2\le\tau_j$ or $\le4C_*\log n$.
3. Supersets: `A0r:comp`(e) (determinant, rank $j$); (C.2) twice gives $0\le Q^c_{S_0}-Q^c_D\le\chi^2_J+\mathsf h$;
   $2b+Q^c_D\ge N(1-\delta_n)$; $\nu/N=(n+2a_0)/(2N)$; $\chi^2_J\le\lVert P_De_c\rVert^2\le\tau_j$;
   `A2:chisq`(b) at dimension $j$; `A2:weights`(c); geometric sum. In (C.3) the left side is taken to be zero off
   $H$ (the point $y_c=0$ is outside $H$), so the bound holds for every $e$ and the expectation needs no independence.
4. Underfitting: $2b+Q^c_S\ge a_D+V_S$; $2b+Q^c_D\le a_D+\mathsf h$; $\nu/a_D\le2$; $\sqrt{V_S}\ge\sqrt{4c\log n}-\sqrt{N_S}$;
   $N_S<c\log n$; $(1+c\log n/(2n))^{-\nu}\le n^{-c/8}$; prior $\le(2p)^{s_0}$, determinant $\le(n+1)^{s_0/2}$.
5. Sizes: $\sum_{\mathcal L}w\le2^{s_0-q}$; `A0r:test`(c) with $\mathcal G=\{x\in\mathbb R^N:\text{(N1), (N2) hold at }x-\mu_c\}$; (W).
6. Assembly: at most $2^{s_0}$ models per completion; $j\le j_0$ against `A2:sagainst`, $j>j_0$ against `A0r:comp`(a)
   (for $y_c\ne0$); $(2p)^{s_0}(n+1)^{s_0/2}r_n^{j_0+1}\le2^{3s_0/2}(j_0/e)^{j_0/2}r_n$.
7. Part B (vi): $\mu-X_S\gamma=X_Du$, $u_j=\theta^*_j$; Gram inequality (first form); A7$'$(a) on $D$;
   $(\Theta_Du)_j=\beta^*_j\operatorname{sd}(x_j)$.

Frame facts used (`R0_frame_tight.tex`):

| Fact | Label | Hypotheses there |
|---|---|---|
| setting, $y_c=\mu_c+e_c$, $Q^c_S$, $b$, $\ell$; (E; $\mathsf B$); (F; $g_0,q$) | `A0r:sec` | (F) includes $s_0\le\min(q,K)$ |
| $\Pi(S)=\ell(S)/\sum_\Omega\ell\le\ell(S)/\ell(S_0)$ on $\Omega$ | `A0r:joint` | $y_c\ne0$ |
| $\ell(S)/\ell(S\cup S_0)\le(2p\sqrt{n+1})^j$, $j\le s_0$ | `A0r:comp`(a) | $y_c\ne0$ |
| $Q^c_S\ge\lVert(I-P_S)y_c\rVert^2$; $(I-P_D)y_c=(I-P_D)e_c$ | `A0r:comp`(b) | $D\supseteq S_0$ |
| $Q^c_D\le\lVert(I-P_D)e_c\rVert^2+\mathsf h$ | `A0r:comp`(c) | (F), $1\le|D|\le q$ |
| $D_{S\cup J}/D_S\ge[c_D(n+1)]^{|J|}$, rank of $P_{S\cup J}-P_S$ | `A0r:comp`(e) | (F), $|S\cup J|\le q$ |
| $\mathcal H_x(\bar d)$, $P_e\le3e^{-x}$; scale, $b_\pm$, $\bar{\mathsf h}$ | `A0r:noise` | (E), $s_0\le\bar d$, its scale condition |
| $E_e[\mathbf 1_{\mathcal G}(y_c)\Pi(\mathcal E)]\le\mathsf D_n\sum_{\mathcal E}w$; bound on $\mathsf D_n$ | `A0r:test`(c) | (E), (F), $0<b_-\le b_+$ |

Part C cites A0r:joint for the posterior normalization. Its use of A0r:test(c) also uses A0r:comp(d) and
A0r:test(a,b) through the proof of the testing lemma.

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
| `FD/SizeScale`, `FD/SizeDen`, `FD/SizeTail` | 178, 344, 352 | **replaced** by the frame's evidence bound and one call. Reused as they are: `Dist/LemmaX/P1.thmTa` (envelope), `P1.lemNum` (unit expectation of the numerator), `ContrastMarg`. New: `A0r:test`(a) for every $y$ (Gamma bound on $[\nu,\nu+\sqrt\nu]$; shared with R1), and the prior tail $\sum_{|S\cup S_0|>q}w\le2^{s_0-q}$ (from `Prior/Lemmas.lem_prior_c_tail`; `prior_tail_msharp` goes; `Prior/Lemmas.lem_prior_d`, the Lean form of `A2:weights`(d), stays in the frozen tree and is simply unused) |
| `FD/GoodDefs`, `FD/GoodG12`, `FD/Good` | 89, 178, 57 | **reduced** to (N1), (N2): `g1_bad_le`, `g2_bad_le`, `union_chi_le` reused with the size-dependent threshold $(3A+5)|T|\log n+3\log n$ (present G2 has the uniform one) |
| `FD/GoodG34` | 195 | **deleted** ((G3), (G4) follow from (N2) by `projDiff ≼ P_D`, one lemma) |
| `FD/OnGood` | 348 | **rewritten** (about half): `onGood_a`, `onGood_b` survive in the new form; `onGood_c`, `onGood_En`, `onGood_d` deleted |
| `FD/Super`, `FD/SuperExp` | 377, 248 | **reworked, same skeleton**: `superset_ratio` loses `fd_M_ge` / `fd_tdiff` (strong floor) and uses the ridge-fit upper bound at $g_0$; `ups`, `ups_expect`, `fd_prior_count`, `KS` kept with $\mathsf B_A$ for `CAF` and the range $j\le q-s_0$ |
| `FD/Under` | 396 | **reworked**: `under_ratio_crude` kept; `under_ratio_good`, `u_score` replaced by the two-line fit bound; `signal_lower` (from (F$_\lambda$)) deleted, (SIG) is a hypothesis; `under_ratio_signal` restated |
| `FD/UnderMass`, `FD/Assembly`, `FD/Main` | 232, 286, 373 | **reworked, shorter**: `u_fibre_card`, `under_mass_le` kept in form; `a_sum_Jsamp`, `signal_kappa`, `postProb_split_msharp` deleted; `Ziv_pointwise`, `Zi_pointwise` become one statement plus the superset term; `thmFD` proves the new `FDConclusion` |
| `FD/Threshold` | 294 | **reduced** (5 conditions; $\delta_n,\epsilon_n,\varrho_n$ are now definitions, not bounds) |
| `Design` | 221 | **reworked**: `design_step` returns the new `FDClass` at `q = qwin n p s A 1`, `J = Jsel`: floor from `ldes_window` (all $T$ in the window, already there as `hFW`), (W) from `card_le_qwin` (`Design/BR.lean` 352) and a few new lines of arithmetic on `qwin`, (SIG) from the quadratic-form Gram inequality (below) and `SelAssumptions`' A7$'$(a); the blocks $\theta^{*2}_j\ge b_j^2/2$, `Jsel ⊆ Jsamp`, `BM` are deleted |
| `Integrate` | 355 | **small**: `FDConclusion` restated; `lossIncl_le_Ziv` becomes an equality with `Ziv … (Jsel …)`; `lossExact_le_Zi` kept; `expectation_bound` instantiates `Cw := Cq + 1` |

**New Lean (not in the frozen tree).**
1. *Quadratic-form Gram inequality* (new statement of `lem:B-gram`, snippet A-1): export of the step `hS` inside
   `gram_floor_one` (`Design/B2.lean` 342–432): on `E1 ∧ E2 q`, for `T` non-empty with `|T| ≤ q` and `u : T → ℝ`,
   `n/2 * (w ⬝ᵥ Γ *ᵥ w) ≤ u ⬝ᵥ (G_T *ᵥ u)` with `w = pad (ũ)`, `ũ k = (σ k / dcol D k) * u k`. About 15–30 lines;
   `gram_floor_one` then becomes its corollary (its statement does not change, so Thm 1 and Cor 2G are unaffected).
2. *(SIG) from it* (about 60–100 lines): the variational identity $\min_\gamma\lVert\mu-X_S\gamma\rVert^2$ as a quadratic
   form of $G_D$ at a vector with $j$-th entry $\theta^*_j$ (`colSub_mulVec_split`, `u_mu_eq` exist), $\lambda_{\min}$
   of the correlation block from A7$'$(a), and $(\sigma_j/\hat s_j)\theta^*_j=\sigma_j\beta^*_j$.
3. *Frame items* shared with R1: `A0r:test`(a) and (c) (extends `P1.thmTa`, `P1.lemNum` with an event), and the
   window form of the noise event.

Order of work for a matched proof: (1) → new `FDClass`/`FDConclusion` → frame items → `OnGood` → `Super*` →
`Under` → `UnderMass`/`Assembly`/`Main` → `Design` → `Integrate` → rebuild `Proof`. The measurable majorant for the
outer expectation (`lintegral_le_good`) and the conventions for excluded data are untouched. Rough size, consistent
with PLAN: 1,100–2,100 lines reworked, net −750 to −1,450; not built, not estimated more finely here.

## 6. Open points and risks

1. **Gram inequality.** Resolved as the review asks: HEAD states `lem:B-gram` in the floor form; snippet A-1
   replaces its display by the two-inequality display (the floor is kept as "in particular"), and the proof stays
   verbatim. Lean exports only the floor: item 1 of §5.
2. **Size check in Part B (PRECHECK I6(v)).** Not needed for the proof in this formulation ((SIG) is stated only
   for $|S\cup S_0|\le q$, and Part C sends every other model to $\mathcal L$); kept as one parenthetical sentence
   at the end of the proof of (vi). The lead may keep or delete it.
3. **Frame.** Labels and symbols follow `R0_frame_tight.tex` (review fix 1 of `REVIEW_R0R2.md` does not change
   what Part C cites). If `A0r:noise` changes its family or scale condition, Lemma `A2:ongood`(b) is the only
   place to touch.
4. **Anchors.** Sections II–VI quote HEAD lines (manuscript as of 7c63018d). If commit 1b's review changes
   `A2_thm2.tex`, `A0e_design.tex` or `A0t_tools.tex` again, the line numbers must be re-located; the NEW texts do
   not depend on them.
5. **Length.** Part C is 174 lines, not 100–115 (§3).
6. The proof bound for $C_E$ includes a term proportional to $e^{3\bar{\mathsf h}}$, where
   $\bar{\mathsf h}=3(2\bar\kappa+1)(1+8/c_\psi)$. The product comes from the small-underfit comparison and the
   superset sum in (C.3).
7. **`A2:weights`.** After W-1, W-2 the title still says "and the size cutoff" and item (b) is uncited; both are
   left verbatim for the lock. A request to the Theory manager could tidy them.
8. **Out of scope, flagged:** `A0b` notation rows were not checked for single-proof symbols of the old Part C; the
   display in the proof of `lem:B-gram` at HEAD is 28.7pt overfull (commit 1b).
