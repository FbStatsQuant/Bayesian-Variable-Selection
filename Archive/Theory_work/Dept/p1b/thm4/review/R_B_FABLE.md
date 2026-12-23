# Pod 4 commit-B stack: gating review (non-author Fable 5.2)

Stack `origin/theory/p1b-thm4-b` (head `1695eec25`), base `cd2b6f80c`. Each commit was read against its parent with `git diff`; nothing was checked out, A6 was not edited, nothing was committed.

| Commit | Verdict | BLOCKER | FIX | NIT |
|---|---|---|---|---|
| B-R1 `bad273d4` | **PASS** | 0 | 0 | 1 |
| B-R2 `2a9915ea` | **PASS** | 0 | 0 | 1 |
| B-R3 `d7191272` | **PASS-WITH-FIXES** | 0 | 2 | 2 |
| B-R4 `2431c4ba` | **PASS** | 0 | 0 | 0 |

There are also 3 notes on the memos and tooling (§6). None blocks a commit.

**What was and was not checked.**
- Checked: the mathematics of every changed sentence; the statement `thm:smc` (`sections/04_main_results.tex` l.444–536); every caller of the restated items inside A6; the A7 consumers; the memos' Lean claims against `origin/lean/thm4` at its current head `d42747274`.
- Checked independently with my own script on the five A6 blobs: labels, environment order and bodies, labelled displays, the 62 lock spans, the 55 `lean_cited.txt` strings, `\ref` targets, CRLF.
- Not re-run: the full PDF build and `lockcheck.sh` (both need a checkout). STACK.md reports 177 pp, 0/0/0/0.
- The base A6, `04_main_results.tex` and `A7_thm5.tex` at `cd2b6f80c` are identical to the current `origin/main` (`153ad7c0`), so no rebase is pending for these files.

Line numbers below are those of the A6 at the commit under review.

## 1. Structural checks (all four commits)

| Step | Lines | Labels (45) | Env order (16) | Env bodies changed | Labelled displays changed (13) | Lock spans | `lean_cited` | CRLF |
|---|---|---|---|---|---|---|---|---|
| base → R1 | 863 → 859 | all kept, none added | same | `A6:lem9` only | `A6:e-exb` only | 62/62 | 55/55 | yes |
| R1 → R2 | 859 → 856 | all kept; `A6:e-tail` moves before `A6:part4` | same | none | none | 62/62 | 55/55 | yes |
| R2 → R3 | 856 → 848 | all kept | same | none | none | 62/62 | 55/55 | yes |
| R3 → R4 | 848 → 844 | all kept | same | `A6:lemGauss` only | none | 62/62 | 55/55 | yes |

- No `\ref` or `\eqref` target was dropped or added in any commit, and none points to a missing label.
- R1–R3 touch only A6. R4 touches A6 and `tools/stepstable_exceptions.txt`.
- No "it can be shown"-style phrase was added.
- The changed environments and displays are exactly the ones each item is allowed to change (B_BRIEF).

## 2. B-R1 `bad273d4`: PASS

**Correctness.**
- New (b): for $0\le t\le T$ and $k=t+1$, the iteration applies (a) at $r=t,\dots,0$ with $(u_r,v_r)$, $u_{r-1}=\psi_+(u_r)$, $v_{r-1}=\psi_-(v_r)$. That is $t+1=k$ applications, and it ends at the constant $e^{Nc[Pu_{-1}-(1-P)v_{-1}]}$ because $A_{-1}=cP$ and $B_{-1}=c(1-P)$ do not depend on $t$. (a) is stated for every $0\le t\le T$ and all $u,v\ge0$, and $\psi_\pm\ge0$ on $[0,\infty)$, so every step is licensed. `A6:e-psi` at $j=k$ with $u<2/k$ closes it. Correct and complete.
- New (c): at $t=T-1$, $k=T$ ($T\ge1$ since a grid has at least one stage).
  - $h\equiv1$: $P=\bar\pi(1)=1$; $H^{0}=0$ by linearity, so $B_{T-1}=0$; `A6:e-tele` at $t=T$ with $H_T^1=1$ gives $A_{T-1}=z_{T-1}\eta_{T-1}(H_{T-1}^1)=z_T\Phi_T(1)=z_T$. (b) with $v=0$ is $\E e^{Nuz_T}\le\exp\{Ncu/(1-Tu/2)\}$ for $0\le u<2/T$.
  - $h\equiv0$: $P=0$, $A_{T-1}=0$, $B_{T-1}=z_T$ by the same computation. (b) with $u=0$ is $\E e^{-Nvz_T}\le\exp\{-Ncv/(1+Tv)\}$ for $v\ge0$.
  - Both are `A6:e-exc` exactly, with $T$ (not $T+1$).

**Statement constants.** `A6:e-exc` is byte-identical, so the second and third tails of Part 2 keep $\exp\{-\tfrac{2N}{TM_n}(\sqrt{1+\delta}-1)^2\}$ and $\exp\{-\tfrac{N}{TM_n}(1-\sqrt a)^2\}$, and the pooled versions keep $RN$. Lemma 10 (B) still uses $k=T+1$, so $\exp\{-Ns^2/(4(T+1)M)\}$, $\varepsilon_B$ and $E_2$ are unchanged.

**Callers.**
- `A6:e-exb`: one caller, Lemma 10 (B) inclusion upper (l.559), now "at $t=T$" with its local $k=T+1$. Valid. The lower case reuses it with $h=1-h_j$. Valid.
- `A6:e-exc`: l.517, 524, 527. Unchanged and valid.
- Lemma 9(c) in the worst-case paragraph (l.858): the new proof of (c) uses (a), `A6:e-tele` and Lemma 5 at $g=1$ only, so "use only (P1), (P2) and invariance" stays true.

**A7.** A7 cites none of `A6:lem9`, `e-exb`, `e-exc`. No A7-consumed item is touched.

**Lean memo: matches.** At `d42747274`, in `AbstractFeynmanKac.lean`:
- `Flow.Run.lem9` l.1029 has `(ht : t ≤ T)` and `hku : (t+1)*u < 2`; its right side is the new (b) for general tests.
- `lem9_conditional` l.964 and `lem9_iterate` l.983 are per horizon.
- `evidence_exp_plus` l.1066 and `evidence_exp_minus` l.1074 call `I.lem9 ht.le` with $(G_t,0)$ and $(0,G_t)$ at $t<T$.
- `Dynamics.evidenceMoments` l.1306 writes $T=t+1$ and applies both. This is "(c) is (b) at $t=T-1$".
- `lem10_B_upper` l.1547 calls `I.lem9 le_rfl` at l.1569. This is "(b) at $t=T$".

Lean delta 0 is correct: nothing is restated, merged, bypassed or made unused.

**NIT R1-N1 (l.512–513, optional).** In (c) the case $h\equiv0$ gives $B_{T-1}=z_T$ without saying why. It is the computation just done for $A_{T-1}$.
- old: `If $h\equiv0$, then $P=0$, $A_{T-1}=0$ and $B_{T-1}=z_T$, so (b)`
- new: `If $h\equiv0$, then $P=0$, $A_{T-1}=0$ and, in the same way, $B_{T-1}=z_T$, so (b)`

## 3. B-R2 `2a9915ea`: PASS

**Correctness.**
- `A6:e-tail` (body and label byte-identical, now at l.577 in Part 3): $\{\mathcal A_N>s\}$ is contained in the union over $r$ and $j$ of the four events of Lemma 10, since $\lvert W_r-1\rvert>s$ implies $W_r-1\ge s$ or $W_r-1\le-s$. The count is 2 evidence events and $2p$ inclusion events per island, $2R(p+1)$ in all. (H) gives the first bound for all $s>0$; (B) gives the second for $s\le1$. No independence is used.
- Part 3 at $s=\varepsilon_\ast$, against the statement's definition of $\varepsilon_\ast$:
  - if $\varepsilon_B\le1$ and $\varepsilon_B\le\varepsilon_H$, then $\varepsilon_\ast=\min=\varepsilon_B\le1$ and $N\varepsilon_B^2/(4(T+1)M)=\ell$, so the second bound is $2R(p+1)e^{-\ell}=\alpha$;
  - otherwise ($\varepsilon_B>1$, or $\varepsilon_B\le1$ and $\varepsilon_B>\varepsilon_H$) $\varepsilon_\ast=\varepsilon_H$ and $2N\varepsilon_H^2/(M^2(T+1))=\ell$, so the first bound is $\alpha$.
- On $\{\mathcal A_N\le\varepsilon_\ast\}$ all island errors are at most $\varepsilon_\ast$, and so are the pooled ones, which are means over $r$. This is the statement's "at most $\varepsilon_\ast$"; the old strict $\lvert W_r-1\rvert<\varepsilon_\ast$ was not needed.
- MPM: on this event $\lvert\widehat{\mathrm{PIP}}_j-\PIP_j\rvert\le\varepsilon_\ast<\lvert\PIP_j-1/2\rvert$, so the same side, strictly. Correct.
- PD-T4-1's case test and "Which case holds ... not by the run" are kept.

**Statement constants.** $\ell$, $\beta=e^{-\ell}$, $2R(p+1)$, $\varepsilon_H$, $\varepsilon_B$, $\varepsilon_\ast$ all come out exactly. Part 5(a) at $s=x/\sqrt N$ still gives $2R(p+1)\exp\{-2x^2/(M_n^2(T+1))\}$ and, for $x\le\sqrt N$, $2R(p+1)\exp\{-x^2/(4(T+1)M_n)\}$.

**Callers of `A6:e-tail`.** All sit after the new position, so there is no forward reference:
- Part 3 (l.583);
- Part 5 head (l.622) and 5(a) rate and Borel–Cantelli (l.624, 626);
- random calibration (a)–(c), "at each fixed calibration";
- guarded delivery, "the two bounds of Part 5(a)".

Lemma 12 lists $\mathcal A_N$ among the quantities of Sections `A6:struct`–`A6:part5`; it is now defined in `A6:part3`, inside that range. Part 5(c)'s "(last step of Part 3)" still points to the same-side argument.

**A7.** A7 cites neither `A6:e-tail` nor `A6:part3`/`A6:part5`. Untouched.

**Lean memo: matches, with one stale sentence (note M2, §6).** At `d42747274`:
- `AbstractFeynmanKac`: `part3` l.1685, `Dynamics.failure` l.1988 (evidence events closed, inclusion events open, as in Lemma 10), `simultaneous` l.1995, `simultaneous_bounds` l.2401.
- `Part123Bridge`: `good_errors` l.352, `part3_of_fk_run` l.415, `part5a_rates_of_fk_run` l.504 with its local `union_bound` at l.525 over the same `failure` family.
- `RandomCalibCore.ae_tendsto_zero_of_exp_tail` l.154.

So the Lean proves the shared display twice, as the memo says. Option A (0 lines) keeps an exact step map. Option B is sound as sketched.

**NIT R2-N1 (l.576, optional).** "which needs no independence" hangs after "in all".
- old: `By Lemma~\ref{A6:lem10} and the union bound over its events, $2+2p$ per island and $2R(p+1)$ in all, which needs no independence, for all $s>0$ and $N$,`
- new: `By Lemma~\ref{A6:lem10} and the union bound, which needs no independence, over its events ($2+2p$ per island, $2R(p+1)$ in all), for all $s>0$ and $N$,`

## 4. B-R3 `d7191272`: PASS-WITH-FIXES

**Correctness of the kernel sentence (l.754–757).** Lemma 1(b) with $X=\mathcal C$, $Y=U$ and $g(\mathfrak c,u):=h(\mathfrak c,\Psi(\mathfrak c,u))$:
- $g$ is product-measurable because $\Psi$ is (Lemma 12) and $h$ is measurable; it is bounded by hypothesis;
- $\bar g(\mathfrak c)=\E\,h(\mathfrak c,\Psi(\mathfrak c,U))=\int h(\mathfrak c,y)\,\mathcal K(\mathfrak c,dy)$ is measurable, and $\E[g(\mathcal C,U)\mid\mathcal C]=\bar g(\mathcal C)$ almost surely;
- $h=\mathbf 1_E$ gives that $\mathfrak c\mapsto\mathcal K(\mathfrak c,E)$ is measurable and that $\mathcal K(\mathcal C,\cdot)$ is the conditional law.

Correct. Lemma 1(b) is untouched, so A7's own use of it (A7 l.73–74) is unaffected.

**Coverage of Parts 1–4 (the memo's risk 1).** I checked each clause of the statement against "a mean of $h(\mathfrak c,\Psi)$ for $\Psi$ the vector of the $W_r$, $\widehat{\mathrm{PIP}}_{r,j}$ and pooled versions":

| Clause | $h$ | Covered |
|---|---|---|
| Part 1: $\E W_\ast=1$, $\E[W_r\widehat{\mathrm{PIP}}_{r,j}]=\PIP_j$ | coordinate, product | yes |
| Part 1: $\P(a\hat Z>Z)\le a$ | indicator | yes |
| Part 1: $0<W_\ast\le M_n$ | holds at every outcome | yes (pointwise) |
| Part 2: variances | $(W_\ast-1)^2$ with $\E W_\ast=1$ | yes, route kept |
| Part 2: tails | indicators; thresholds fixed or in $M_n$ | yes |
| Part 3: all errors at most $\varepsilon_\ast$ | indicator with threshold $\varepsilon_\ast(\mathfrak c)$ | yes, because $h$ may depend on $\mathfrak c$ |
| Part 3: MPM on that event | holds at every outcome of the event | yes (pointwise) |
| Part 3: mean-square and bias | $(y-\PIP_j)^2$, $y-\PIP_j$; "bounds" covers the two-sided bias | yes |
| Part 4 | separate paragraph | yes |

All integrands are bounded by constants of the data only ($M_n$, 1), so Lemma 1(b) applies with one bound for all $\mathfrak c$. No clause is lost against the base list.

**The event of Part 4 (l.762–766).** The head, the definition and measurability of $B_S^r$, the pointwise inclusion $\{S\notin\Sc\}\subseteq B_S^r$ and the lock span "The implication ... holds on every outcome" are verbatim. $\mathcal K(\mathfrak c,\{1\})=\{1-\pi_0(S)\}^D$ is Part 4 at fixed $\mathfrak c$; the conditional bound follows by the inclusion and the kernel property. Correct, but see FIX R3-F1.

**Part 5 (l.768–787).**
- $\sigma(\mathcal G)=\sigma((\mathcal G,N))$ since $N$ is deterministic, so conditioning on $\mathcal G$ is conditioning on the calibration of run $N$.
- (a): $\P(F_N\mid\mathcal G)=\mathcal K_N((\mathcal G,N),(s,\infty))\le2R(p+1)e^{-2Ns^2/(M^2(T(\mathcal G)+1))}$ is the kernel property with $h=\mathbf 1_{(s,\infty)}$ plus `A6:e-tail` at each fixed calibration. Integrating over $\{T(\mathcal G)=\tau\}\in\sigma(\mathcal G)$ gives the slice bound. The Borel–Cantelli step on the slice and the sum over $\tau$ are verbatim. The two rate bounds are the case $s=x/\sqrt N$, with $T=T(\mathcal G)$.
- (b): $\{\widehat{\mathrm{HPM}}\ne\mathrm{HPM}\}\subseteq\{\mathrm{HPM}\notin\Sc\}\subseteq B_{\mathrm{HPM}}^1$; $\P(B_N\mid\mathcal G)=\{1-\pi_0(\mathrm{HPM})\}^{N(T+L+5)}\le\{1-\pi_0(\mathrm{HPM})\}^N$, summable since $\pi_0(\mathrm{HPM})>0$. Correct.
- (c) and the "probability one iff conditional probability one" sentence are verbatim.
- (d): $Q_N^g=\mathcal K_N((g,N),\cdot)$ with $\Psi=\tilde V_N$ is the same object as before and keeps its defining phrase. Measurability in $g$ and the conditional-law property are the kernel sentence with $h=\mathbf 1_E$ (bounded). The convergence and pooled sentences are verbatim.

Nothing conditions on the whole sequence $(U^{(N)})_N$; each run is treated separately, as in the base.

**Statement.** The paragraph "Random calibration" of `thm:smc` is delivered clause by clause: parts 1–4 conditionally on the calibration; (a)–(c) almost surely and conditionally on $\mathcal G$; (d) for the conditional laws with $\Sigma$ at the realised grid and $L$, and $\Sigma/R$ pooled.

**A7.** "The event of Part 4" is kept as a head with its pointwise inclusions (A7 l.117–120). Lemma 12, its proof and the measurability induction (A7 l.100) are outside the hunk. `A6:guard` is untouched.

**Lean memo: matches.** At `d42747274`:
- `RandomCalibCore`: private `map_pair_restrict` l.11 and `measure_section` l.24; `condProbLE_of_indep` l.38, `condMeanLE_of_indep` l.51, `condMeanEq_of_indep` l.67, `condAbsMeanLE_of_indep` l.85; `measurable_condLaw` l.111 and `disintegrate_condLaw` l.118, with the kernel written `(P.map U).map (fun u => V (c,u))`; `ae_tendsto_zero_of_random_exp_tail` l.172, which slices on `G ⁻¹' (T_fn ⁻¹' {τ})`; `ae_eventually_not_of_random_geom_tail` l.202.
- `RandomGuardBridge`: `limits_of_rate` l.148, `random_calib_asymp_of_fixed` l.258 (rates by `condProbLE_of_indep` l.340–342; (d) by `measurable_condLaw` and `disintegrate_condLaw` l.358–362), `random_means` l.534, `random_weight_bounds` l.593, `random_pip_mse_bounds` l.707, `random_pip_bias_bounds` l.730, `scoreI` l.781, `random_score_bounds` l.813, `random_calib_fixedN_of_fixed` l.871.
- `Part5Bridge`: `condLawIsland_clt` l.1389, `condLawPool_clt` l.1405, `random_calib_part5d_clt` l.1423.
- `Statement`: `condLawIsland` l.656, `condLawPool` l.661.

The Lean is kernel-first already; delta 0 is correct. The Lean has four wrappers (probability, mean $\le$, mean $=$, $\lvert$mean$\rvert\le$) and no single "$\int h\,d\mathcal K=\E[h\mid\mathcal C]$" lemma; the memo's optional +5..+10 wrapper is the right description.

**FIX R3-F1 (l.764).** Part 5(b) cites "by the event of Part 4, $\P(B_N\mid\mathcal G)=\dots$", but the paragraph no longer states the equality $\P(B_S^1\mid\mathcal C)=\{1-\pi_0(S)\}^D$; the base did. Restore the middle terms, which also shows the two steps behind "so" (inclusion, then the kernel property).
- old: `so $\P(S\notin\Sc\mid\mathcal C)\le\{1-\pi_0(S)\}^{D}$ almost surely; with`
- new: `so $\P(S\notin\Sc\mid\mathcal C)\le\P(B_S^1\mid\mathcal C)=\mathcal K(\mathcal C,\{1\})=\{1-\pi_0(S)\}^{D}$ almost surely; with`

**FIX R3-F2 (l.772).** $\mathcal K_N$ is used in two displayed claims and in the definition of the lock-listed $Q_N^g$, but it is only named, not defined.
- old: `applies to that run, with kernel $\mathcal K_N$.`
- new: `applies to that run; $\mathcal K_N$ denotes its kernel $\mathcal K$, with $U^{(N)}$ in place of $U$.`

Neither site is a lock span or a `lean_cited` string. Neither fix changes a step, a constant or the Lean map.

**NIT R3-N1 (l.758, optional).** The base said the integrands are bounded "by constants that depend on the data only"; Lemma 1(b) needs one bound for all $\mathfrak c$. It follows from the last sentence of the proof of Lemma 12, but it costs four words to keep.
- old: `which is bounded as $0<W_\ast\le M_n$ and`
- new: `which is bounded by constants of the data only, as $0<W_\ast\le M_n$ and`

**NIT R3-N2 (no action).** A6 now has $K$ (size cap), $K_\varphi$, $\mathbf K_T$, $\mathsf K_t$ and $\mathcal K$. The memo's choice is the least bad; $\mathcal K$ and $\Psi$ are new to A6, and A7 does not use $\mathcal K$.

## 5. B-R4 `2431c4ba`: PASS

**Correctness.** The new `A6:lemGauss` assumes only $\chi_N(t)\to e^{-t^\top\Gamma t/2}$ for every $t$. Its unchanged proof shows that the limit is the characteristic function of $Y$ ((G3) and the definition of $\mathcal N_d(0,\Gamma)$) and then applies Lévy's continuity theorem \citep[Theorem 3.10.5]{Durrett2019}, which needs no moment or finite-support hypothesis. The two dropped hypotheses were used by nothing after A-F1.

**Callers of `A6:lemGauss`.**
- l.12 (method list): still accurate.
- Step 5 (l.686): the hypothesis it now needs is $\E e^{ia\cdot\tilde V_N}\to e^{-a^\top\Sigma a/2}$ for every $a$, proved just above. Valid.
- Pooled (l.689): characteristic function $\to e^{-a^\top(\Sigma/R)a/2}$, and $\Sigma/R$ is positive semidefinite. Valid.
- Random calibration (d) reaches it only through Section `A6:part5`(d). Valid.

The kept bound $\E\lvert V_N\rvert^2\le(p+1)(T+1)$ (l.680) is still needed by the Slutsky estimate. The dropped bound $T(M-1)+8p(T+1)M$ is used nowhere else in A6, A7 or the sections (grep).

**Statement.** Part 5(d) of `thm:smc` is unchanged in content: $\mathcal N_{p+1}(0,\Sigma)$, $\Sigma/R$ pooled, $\Sigma$ free of $N$.

**A7.** `A6:lemG` and `A6:lemGauss` have no consumer outside A6.

**Lean memo: matches.** At `d42747274`:
- `AbstractCltCore.gaussian_limit` l.1092 has exactly three hypotheses: `Γ.PosSemidef`, `∀ k, AEMeasurable (X k) (P k)`, and convergence of `charFun` to `gaussianCF Γ`. The paper statement is now one-to-one with it.
- Its users are l.1135 (`normalized_charFun`), l.1194 (`smc_vector_clt`), l.1225 (`pooled_limit`); then `Part5Bridge` l.209 and l.1004. None passes a finite-support or $L^2$ fact.
- `NormalBridge.lean` is not on `origin/lean/thm4`, as the memo says.
- The dead chain (`scaled_estimate_ms` l.275, `phase_perturbation` l.707, `vector_second_moment` l.1018, `vector_second_moment_of_horizons` l.1027) has no user outside itself on `lean/thm4` or `lean/thm5`. Its deletion is optional and independent of R4.

Lean delta 0 is correct.

## 6. Notes on the memos and tooling (no A6 change)

- **M1. Memo SHAs are behind the Lean head.** The memos read `origin/lean/thm4` at `9367a05c` (R1, R2) and `01a6244c1` (R3, R4). The head is now `d42747274` ("all 9 mains proved", 0 sorry, 25 modules). Every declaration and line number the memos cite, as listed in §§2–5, is still there at the same line. Re-confirm once more against the tag `lean-thm4-original` when it exists; no such tag is on origin today.
- **M2. One stale sentence in `R2_LEAN_MEMO.md` §3.** "`part5a_rates_of_fk_run` ... has no consumer outside its file" is no longer true: `MainFixed.lean` l.145 and `MainRandom.lean` l.46 call it. Option A is unaffected. Option B keeps its statement and changes only its proof, so the two callers are unaffected too.
- **M3. `stepstable` and the B stack.** The stack passes `lockcheck.sh` only with `STEPSTABLE=0`, as designed for commit B. With the default `STEPSTABLE=1` it fails from R1 on (`A6:lem9` body, `A6:e-exb` display), so the `A6:lemGauss` line that R4 adds to `stepstable_exceptions.txt` has no effect by itself. When B lands, either keep `STEPSTABLE=0` for B or move the stepstable base past B.

## 7. Drop-safety

The four items are in disjoint regions and each is valid on its own: R3's text cites `A6:e-tail` "at each fixed calibration", which holds with or without R2, and R4 does not depend on R1–R3. If the freeze rejects one item, the others stay correct; only the patch offsets change.

## 8. To make the stack merge-ready

1. Apply R3-F1 and R3-F2 (two one-clause edits in `A6:random`); rebuild; no re-review of R1, R2, R4 is needed.
2. Optional: R1-N1, R2-N1, R3-N1.
3. At the freeze: re-run §§2–5's Lean checks against `lean-thm4-original`, and correct the sentence of M2.
