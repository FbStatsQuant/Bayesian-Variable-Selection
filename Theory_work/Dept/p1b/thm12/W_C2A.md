# Commit 2a: the fixed-design frame (R0, tight) and Theorem 2's core on it (R2)

Writer F-R2 (Fable 5.2, high), 2026-12-09. Base: manuscript files of 7c63018d (= main 611a1545). Nothing in
`Lean/`, `sections/`, `A1_thm1.tex` or any file outside the list below was touched. Not committed (the manager
commits). Sources: `draft/R0_frame_tight.tex` (reviewed and fixed), `draft/R2_partC.tex` v2, `draft/R2_NOTES.md` v2,
`REVIEW_R0R2.md` (PASS-WITH-FIXES, fixes applied), `PRECHECK.md`.

## 1. Files and gates

| File (`Manuscript/jrssb_draft/appendix/`) | Change | Lines +/− |
|---|---|---|
| `A0r_frame.tex` (new) | `draft/R0_frame_tight.tex` verbatim, with a three-line header comment | +82 |
| `A0_preliminaries.tex` | `\input{appendix/A0r_frame}` after `A0e_design`; one sentence in the overview | +4 / −1 |
| `A0e_design.tex` | `lem:B-gram`: statement with both inequalities; proof display on two lines (overfull fix) and one clause | +7 / −7 |
| `A0t_tools.tex` | `A2:weights`: item (d) and its proof removed | +1 / −11 |
| `A2_thm2.tex` | opening (roadmap, size-cutoff paragraph deleted), Part B, new Part C, Part D Steps 2–4 | +182 / −294 (506 → 394) |
| `A0b_notation.tex` | row of $e,\P_e,\E_e$ points to the frame; two rows added for the frame | +3 / −1 |

| Gate | Result |
|---|---|
| `python Theory_work/Dept/p1b/thm12/lock_check.py` (BASE 611a1545) | **LOCK CHECK PASS**: OK 1, OK 1b, **NOTE 2d** (`A2:weights` (d) removed as approved), OK 2 (26 protected labels identical), OK 3 (10 removed labels referenced nowhere), OK 5, OK 6 |
| `bash Theory_work/Dept/p1b/thm12/build_check.sh <private dir>` | **0 errors, 0 undefined references/citations, 0 multiply defined, 0 bibtex warnings; 186 pages** (base: 188) |
| "it can be shown" and variants in the touched files | none |
| Line endings (`file`) | LF in all six files |
| Overfull boxes | 3, all outside the touched files and already at base; the 28.7pt box in the proof of `lem:B-gram` is gone |

Placement of the frame: after `A0e_design` (so after `A0t`, whose lemmas it cites, and after the design lemmas
that supply its hypotheses), before the crosswalk lemmas. It is §A.1.6, Lemmas A.23–A.26; the crosswalks become
§A.1.7. No text refers to these numbers literally.

## 2. Old → new step map

**§A.1.**

| Old (base lines) | New |
|---|---|
| — | §A.1.6 `A0r:sec`: setting, contrasts, (E; $\mathsf B$), (F; $g_0,q$); Lemmas `A0r:joint`, `A0r:comp`(a)–(e), `A0r:noise`, `A0r:test`(a)–(c) |
| `lem:B-gram` (`A0e` 48–73): floor form $u^\top G_Tu\ge\frac n4\lambda_{\min}\{\operatorname{Corr}(x_T)\}\lVert u\rVert^2$ | $u^\top G_Tu\ge\frac n2(\Theta_Tu)^\top\operatorname{Corr}(x_T)(\Theta_Tu)\ge\frac n4\lambda_{\min}\{\operatorname{Corr}(x_T)\}\lVert u\rVert^2$; "In particular $\lambda_{\min}(G_T)\ge\dots$" as a sentence. Proof unchanged in content: its display is split over two lines and a clause says where the first inequality is read off |
| `A2:weights`(d) (`A0t` 215–219; proof 229–234) | **A2:weights(d) removed; cited only by the superseded signed THM2.md Part C.** Label, title, opening sentence, (a)–(c) verbatim |

**§A.3, opening (`A2_thm2.tex` 1–50).**

| Old | New |
|---|---|
| Plan, sentences on Parts B and C (14–21): strong floor (F$_\lambda$), weak floor up to the size cutoff, sample beta-min | A6 → energy; A5 → Gram floor $g_0$ on the window $q_n$; A7$'$(a) → the signal condition of `A2:design`(vi); A7$'$(b) → every true predictor strong; Part C on the frame, models split by whether the completion $S\cup S_0$ fits the window |
| "The size cutoff", (C.0) `A2:eq:cut`, $m^\sharp_n=m_n(0)$, $R_m$, $C_m$, the mention of `A2:weights`(d) (32–49) | deleted |

**Part B, Lemma `A2:design` (58–115).** (o), (i), (ii) and their proof: verbatim.

| Old | New |
|---|---|
| constants $q_n$, $\mathcal A_n$, $\varphi_0$, $c$ | $q_n$, $\mathcal A_n$, $c$ |
| (iii) (F$_\lambda$): $\lambda_{\min}(G_{S_0\cup J})\ge(n-1)\varphi_0^2$, $|J|\le j_0$ | (iii) (F; $g_0,q_n$): $\lambda_{\min}(G_T)\ge g_0$ for $1\le|T|\le q_n$ (from `lem:B-des`(iii)) |
| (iv) (F$_w$): floor $g_0$ on $S_0$ plus at most $m^\sharp_n$ nulls | (iv) (W): $s_0\le q_n\le\min\{p,(C_q+1)\log n\}$, and $q_n=p$ or $2^{q_n}\ge n^{s_0(A+1)+1}$ |
| (vi): $\theta^{*2}_j\ge b_j^2/2$; $J_n\subseteq J^{\rm samp}_n(c)$; BM($c$) under A7$'$(b) | (vi) (SIG): $c>c_0(s,A)$; $\min_\gamma\lVert\mu-X_S\gamma\rVert^2\ge4c\log n$ for $S\not\supseteq J_n$, $|S\setminus S_0|\le j_0$, $|S\cup S_0|\le q_n$; $J_n=S_0$ under A7$'$(b). Proof: `lem:B-gram` (first inequality), A7$'$(a) on $S\cup S_0$; the sample standard deviation cancels |
| (vii): $J^{\rm samp}_n(c)$ Borel | (vii): $q_n$, $J_n$ deterministic |
| "Size check for (iii) and (iv)" (96–99) | deleted; $s_0+j_0\le C_q\log n$ kept as one sentence at the end of the proof of (vi) |

**Part C (116–382 → 175 lines).**

| Old | New |
|---|---|
| class $\mathcal X_n(p)$ with (E), (F$_\lambda$), (F$_w$); $\mathcal X^{\rm BM}_n(p)$; $J^{\rm samp}$ | class of $(X,\theta^*,q,J^\circ)$ with (W), (E; $M$), (F; $g_0,q$), (SIG) |
| Proposition `A2:FD` (two suprema) | Proposition `A2:FD`: $E_eZ^{\rm(iv)}\le C_{\rm FD}r_n$, and $E_eZ^{\rm(i)}\le C_{\rm FD}r_n$ if $J^\circ=S_0$; constants in $(s_0,A,M,g_0,c,C_w)$ |
| contrast coordinates, (C.1) | frame `A0r:sec`, `A0r:joint`; display (C.1) |
| Lemma `A2:sizetail`, (C.2)–(C.4), scale event $\mathcal B_n$, $\{E'\le2N\}$ | "Sizes" in the proof: `A0r:test`(c) on $\mathcal L=\{S:|S\cup S_0|>q\}$, `A0t:weights` |
| good event (G1)–(G4), Lemma `A2:goodprob` | $H=\mathcal H_{\log n}(q)$ of `A0r:noise`, $P_e(H^c)\le3/n$ |
| Lemma `A2:ongood`(a)–(d), $E_n$, $\eta_n$ | Lemma `A2:ongood`(a)–(c); $\mathsf h\le\bar{\mathsf h}$ on $H$ |
| Lemma `A2:supersums`(a), (b); $\Upsilon_n$, the second $q_n$, $c_q$ | Lemma `A2:supersums`: $E_e[\mathbf 1_H\Xi_{>a}]\le2e^{\bar{\mathsf h}}K_{s_0,a}\varrho_n^{a+1}$; display (C.3) |
| Lemma `A2:sagainst`(a), (b); `A2:signal`; (C.5) | `A0r:comp`(a); Lemma `A2:sagainst`: $\ell(S)/\ell(S\cup S_0)\le e^{2\bar{\mathsf h}}n^{-2}$ on $H$ |
| $n_0$: 11 conditions | $n_0$: 5 conditions, all in $(s_0,A,M,g_0,c,C_w)$ |
| proof: `A2:assemble`, (C.6), (C.7), two bounds | one proof for both losses: *Sizes*, *Underfitting*, *Expectations* |

**Part D (403–431).** Steps 1, 5–8, (M), (D.1), $C_E:=C^\circ+1$, $n_E:=\max\{3,2s,n_B,n^\circ,n_{A,L}\}$ and the sentence
"which depend only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$": verbatim.

| Old | New |
|---|---|
| Steps 2–3: class built with $(s_0,A,M_E,\varphi_0,g_0,c)$; $(X,\theta^*)\in\mathcal X_n(p)$, $\in\mathcal X^{\rm BM}_n(p)$ under A7$'$(b) | class built with $(s_0,A,M_E,g_0,c,C_w)$, $C_w:=C_q+1$; $(X,\theta^*,q_n,J_n)\in\mathcal X_n(p)$, and $J_n=S_0$ under A7$'$(b) |
| $Z^{(a)}_n\le Z^{\rm(iv)}$ because $J_n\subseteq J^{\rm samp}_n(c)$ | $Z^{(a)}_n=Z^{\rm(iv)}$ at $J^\circ=J_n$ |
| Step 4: constants of `A2:FD` for $(s_0',A,M_E,\varphi_0,g_0,c)$, depending on $(s,A,\bar\kappa,\varphi,c_\psi,C_\beta)$ | for $(s_0',A,M_E,g_0,c,C_q+1)$, depending on $(s,A,\bar\kappa,c_\psi,C_\beta)$; `A2:FD` applied at the window $q_n$ and $J^\circ=J_n$ |

Differences from the reviewed draft, made during integration: (1) the statement of `lem:B-gram` has the floor as a
sentence, not inside the display (the one-line display of the draft was 80pt overfull); (2) Part C's first sentence
writes $\pi(S)=\pi_{X,\theta^*,e}(S)$ "for the model posterior of the data $(X,X\theta^*+e)$", the notation Part D
uses; (3) the proof of `lem:B-gram` has the clause "which contains the first inequality of (eq:B-aux-centred), as
$w_T=\Theta_Tu$".

## 3. Labels

**Added:** `A0r:sec`, `A0r:joint`, `A0r:comp`, `A0r:noise`, `A0r:test` (consumers: `A2_thm2.tex` Part C and opening,
`A0_preliminaries.tex`, `A0b_notation.tex`).

**Kept with new content:** `A2:FD`, `A2:ongood`, `A2:supersums`, `A2:sagainst`, `A2:eq:C.1`, `A2:eq:C.2`,
`A2:eq:C.3`, `A2:design` (items (iii), (iv), (vi), (vii)), `lem:B-gram`, `eq:B-aux-centred`.
A0b_notation.tex:67 also cites A2:design for $q_n=q_n(1)$. All other uses of these labels are within
A0e_design.tex and A2_thm2.tex.

**Removed (10), consumers at base:**

| Label | Consumers |
|---|---|
| `A2:sizetail`, `A2:goodprob` | `A2_thm2.tex` Part C only |
| `A2:superset`, `A2:signal`, `A2:assemble` (phantom anchors) | none |
| `A2:eq:C.4`, `A2:eq:C.5`, `A2:eq:C.6`, `A2:eq:C.7` | `A2_thm2.tex` Part C only |
| `A2:eq:cut` (C.0) | `A2_thm2.tex` only (opening, Parts B and C) |

`lock_check.py` OK 3 confirms that none is referenced anywhere. `A2_thm2.tex` no longer cites `eq:B-mnt`
(`A1_thm1.tex`) or `eq:B-cutoff-window` (`A0e_design.tex`); both remain for Theorem 1 until commit 2b / R3.

**Notation table (`A0b`).** No row existed for $m^\sharp_n$, $J^{\rm samp}$, (F$_\lambda$), BM($c$), $E_n$, $\eta_n$,
$\Upsilon_n$ (single-proof symbols were never listed), so nothing was stale. Changed: the row of $e$, $\P_e$, $\E_e$
now points to `A0r:sec` (its first definition). Added, in part 4: one row for $y_c,e_c,\mu_c,X_{c,S},P_S,Q^c_S,b,\ell(S)$
and one for (F; $g_0,q$), $\mathsf h$, $\bar{\mathsf h}$, $\mathcal H_x(\bar d)$, $\mathsf D_n$. Left for commit 2b / R3: the
rows of $m_n(t)$, (C; $\mathsf B'$), (ND; $c_D,m$) and $c_D$, which still describe Theorem 1's present core.

## 4. Pages

Full clean build (`build_check.sh`): **188 → 186 pages**. The frame costs about 1.3 pp (§A.1.6, pp. 61–63) and is
paid once; commit 2b (R1) reuses it. §A.3 now runs from p. 72 to p. 80 (Part B 72–74, Part C 74–77, Part D 77–80).
`A2_thm2.tex`: 506 → 394 lines (opening 50 → 33; Part B 65 → 62; Part C 267 → 175; Part D 121 → 121).
Part C is longer than the plan's 100–115 lines: the class, the constants and the three lemmas are written out in
full, with every step justified.

## 5. Constants and thresholds (unchanged statements)

- Printed constants used verbatim: $j_0$, $C_*$, $c_0$ (both branches), $C_{\rm sel}=4\sqrt{c_0}$, $C_q$, $n_{C_q+1}$.
  $C_\beta>C_{\rm sel}$ is $c=C_\beta^2/16>c_0$, and (SIG) holds with exactly $4c\log n$. The branch $4C_*$ pays the
  projected noise, the branch $32[k(A+1)+2]$ the prior and determinant; neither is tight.
- $n_{\rm FD}=n_0$: $n\ge\max\{5,M+1\}$; $\delta_n\le\frac12$; $e^{2\epsilon_n}\le4$ and $\varrho_n\le\frac12$; $c\log n\le2n$;
  all in $(s_0,A,M,g_0,c,C_w)$. $n^\circ$ depends only on $(s,A,\bar\kappa,c_\psi,C_\beta)$;
  $n_E=\max\{3,2s,n_B(s,A,L),n^\circ,n_{A,L}\}$. Part (a) uses the separate onset $n_{C_q+1}$, part (b) also $n_\beta$.
- The proof bound for $C_E$ includes a term proportional to $e^{3\bar{\mathsf h}}$, where
  $\bar{\mathsf h}=3(2\bar\kappa+1)(1+8/c_\psi)$ (from the small-underfit comparison, $e^{2\bar{\mathsf h}}$, times the
  superset sum, $e^{\bar{\mathsf h}}$). $\bar{\mathsf h}$ is a function of $(\bar\kappa,c_\psi)$, so $C_E$ and $n_E$ depend only
  on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ as printed (in fact not on $\varphi$). No value of $C_E$ is printed;
  "existence constant" stays true.

## 6. Lean note for R2 (final; read-only, nothing built)

**Statements.** Keep ThmS/Statement.lean and the public declaration headers of thm_th_select and
cor_fixed_effects byte-identical. Retain the public constants j0sel, Cstar, c0sel, Csel, Cq and nWindow.
This commit changes no Lean file, and the paper's statements are untouched (lock check 1). `FDClass`,
`FDConclusion` and everything in `ThmS/FD` are internal. The *proof body* of `thm_th_select` is not
byte-identical after the port: at `ThmS/Proof.lean` 95–98 it supplies `FDConclusion` with $\varphi/2$ through
the old `thmFD` interface.

| Module (`Lean/SmcBvs/ThmS/…`) | Lines | After R2 |
|---|---:|---|
| `Statement`, `Summaries`, `Reduce`, `Proof`, `Consts` | 137, 174, 165, 224, 135 | Keep the public statements, summaries, reduction and constants. Update the local hFD witness and the application of expectation_bound in the proof of thm_th_select for the new class parameters. |
| `FD/Chi` | 267 | **kept**: `chi_trunc` (needs $d\le\tau$; here $\tau_j=\mathsf B_Aj\log n\ge j$), `projDiff_*`, `chi_upper` |
| `FD/Defs` | 78 | **rewritten**: `FDClass` with a window `q`, the floor on every `T` with `1 ≤ |T| ≤ q`, (W), and a target `J` with (SIG); `msharp`, `Jsamp`, `BM` deleted; `Ziv` takes `J`; `Zi`, `Lstar` kept |
| `FD/Frame` | 377 | **reduced**: score ratio and posterior bounds kept (`lr`, `lr_eq`, `postProb_le_sum_lr`, `PT`, `yc`, `bsc`, `chiJ`, `NS`, `VS`); `En`, `etaN`, `delta2N`, `rhoN`, `CmF`, `msharp_add_le` deleted; `NCond` 11 → 5 fields |
| `FD/SizeScale`, `FD/SizeDen`, `FD/SizeTail` | 178, 344, 352 | Replace by the all-response evidence bound and the model-set testing bound. Reuse the contrast marginal, SmcBvs.LX.thmTa at parameter $3M/2$, and SmcBvs.LX.lemNum. |
| `FD/GoodDefs`, `FD/GoodG12`, `FD/Good` | 89, 178, 57 | **reduced** to (N1), (N2) with the size-dependent threshold |
| `FD/GoodG34` | 195 | **deleted** |
| `FD/OnGood` | 348 | **rewritten** (about half) |
| `FD/Super`, `FD/SuperExp` | 377, 248 | **reworked, same skeleton** (weak floor $g_0$ in the ridge error; $\mathsf B_A$; range $j\le q-s_0$) |
| `FD/Under` | 396 | **reworked**: `signal_lower` deleted ((SIG) is a hypothesis); two-line fit bound |
| `FD/UnderMass`, `FD/Assembly`, `FD/Main`, `FD/Threshold` | 232, 286, 373, 294 | **reworked, shorter**: one assembly, five threshold conditions |
| `Design` | 221 | **reworked**: `design_step` returns the new class at `q = qwin n p s A 1`, `J = Jsel` |
| `Integrate` | 355 | **small**: `FDConclusion` restated; `lossIncl_le_Ziv` becomes an equality; `Cw := Cq + 1` |

**New Lean lemmas.**
1. *Quadratic-form Gram inequality* (the new first inequality of `lem:B-gram`): export of the step `hS` inside
   `gram_floor_one` (`Design/B2.lean` 342–432): on `E1 ∧ E2 q`, for non-empty `T` with `|T| ≤ q` and `u : T → ℝ`,
   $\frac n2\,w^\top\Gamma w\le u^\top G_Tu$ with $w=\Theta_Tu$ padded by zeros. About 15–30 lines; `gram_floor_one`
   becomes its corollary with an unchanged statement (Theorem 1 and Cor 2G unaffected).
2. *(SIG) from it* (about 60–100 lines): $\min_\gamma\lVert\mu-X_S\gamma\rVert^2$ as a quadratic form of $G_D$ at a
   vector with $j$-th entry $\theta^*_j$; A7$'$(a) on $D$; $(\sigma_j/\hat s_j)\theta^*_j=\sigma_j\beta^*_j$.
3. Prove A0r:test(a) for every response and A0r:noise with its size-dependent projection bound. For the
   endpoints used by R2, LX.bplus $(3M/2)=3b_0(M+1)$ (frozen Lean has $\mathrm{bplus}(M)=b_0(2M+3)$,
   `Dist/LemmaX/Constants.lean` 37; the frame uses $b_+=3b_0(M+1)$). On the good event apply LX.thmTa at that
   parameter, use the new evidence bound, and bound the restricted numerator integral by its unrestricted value
   from LX.lemNum. This gives A0r:test(c). The full shared A0r:test(b) additionally uses the response-scale joint
   kernel and Tonelli for a fixed Borel draw set and response event.
4. *The deterministic remainder bound* $\mathsf h\le\bar{\mathsf h}=3(\mathsf B+1)(1+1/g_0)$ on the noise event
   (`A0r:noise`, last clause) and the ridge-fit upper bound at the weak floor (`A0r:comp`(c)); they replace
   `fd_M_ge`, `fd_tdiff`, `onGood_c`, `onGood_d`.
5. *Prior tail on the window*: $\sum_{|S\cup S_0|>q}w(|S|)\le2^{s_0-q}$ (from `Prior/Lemmas.lem_prior_c_tail`).
   The window tail replaces TS.prior_tail_msharp in ThmS/FD/SizeTail.lean. Keep SmcBvs.lem_prior_d in
   Prior/Lemmas.lean. It lower-bounds the normalized prior weight at the true size and is used by
   Dist/LemmaX/Far.lean.

Order for a matched proof: 1 → new `FDClass` / `FDConclusion` → frame items → `OnGood` → `Super*` → `Under` →
`UnderMass` / `Assembly` / `Main` → `Design` → `Integrate` → rebuild `Proof` with the declaration header of `thm_th_select` byte-identical.
Rough size (PLAN's estimate, not refined): 1,100–2,100 lines reworked, net −750 to −1,450.

## 7. Open points

1. The lemma title of `A2:weights` still reads "prior weights and the size cutoff", and its item (b) is no longer
   cited; both are verbatim for the lock.
2. The overview sentence in `A0_preliminaries.tex` says that the frame serves the proof of Theorem 2; commit 2b
   should add Theorem 1.
3. The parenthetical size check at the end of the proof of `A2:design`(vi) is not needed by the argument (kept at
   the pre-check's request); it can go.
4. No reviewer has read the integrated `.tex`; the reviews covered the drafts. The three integration-time
   differences are listed at the end of §2.

## 8. After the gating review (`REVIEW_C2A.md`, PASS-WITH-FIXES)

Findings 1–4 are applied in §3 and §6 above; nits 5 and 6 in `A0b_notation.tex` (row of the two (W)s),
`A0_preliminaries.tex` and `A2_thm2.tex` (`\Needspace{4\baselineskip}` before two headings). Gates rerun on top of
commit 2b: lock check PASS, build 0 errors / 0 undefined / 0 multiply defined, 184 pages.
