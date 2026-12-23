# Pod 5 commit B-r2: gate review (non-author Fable)

VERDICT: PASS

Required fixes: **none**. Six optional nits are at the end; none touches the proof.

**Ruling on $K_R$:** the worker is right. In the B-r2 text the paper's $K_R$ and Lean's `KR` are the same expression,
hence the same number for the same $(s_{\mathcal C},\bar\kappa,\varphi,\varepsilon)$. What differs is $n_\varepsilon$,
so $n_R$, so the starting index. Details in item (b).

**Reviewed.** `git diff origin/main -- Manuscript/jrssb_draft/appendix/A5_cor3.tex` on `theory/p1b-cor3-B-r2` @
56a8776a6 (270 lines, 6 hunks; byte-identical to `commitB/B_PATCH.diff`; `commitB/A5_B.tex` is byte-identical to the
live A5, 752 lines, LF). I wrote none of this text, edited no `.tex`, `Lean/` or `commitB/` file, and made no commit.

**The r2 delta is one sentence.** The text that `GATE_B.md` passed (`A5_B.tex` at 70519d572, sha1 `20de963d9c49`)
differs from the current A5 in exactly two places: N1 at l.355–356 (applied after that gate) and the r2 sentence at
l.510–512. I diffed the two files.

**During the review `origin/main` moved** from 70c94d056 to 09088e08a (one commit, `Theory_work/Wave3/HQ_DECISIONS.md`
only). The A5 diff and the merge-base (70c94d056) are unchanged; I re-ran the lockcheck after the move.

## What I did, and what I did not

- Read the full diff, `GATE_B.md` with its ERRATUM, `R2_NOTES.md`, `LEAN_MEMO.md`, `B_NOTES.md`,
  `IIb_STEP2_NOTES.md`, and the (II-b) section of A5 (l.436–520) in full.
- Read the cited results at this HEAD: Lemmas `lem:B-window`, `lem:B-gram`, `lem:B-des` with proofs
  (`A0e_design.tex`), `A2:chisq`, `A2:scalar` (`A0t_tools.tex`), `A3:R`, `A3:M0`, `T1s:null`, `A5:C`, `A5:SL`, the
  conventions (P1)–(P4), and the signed text (`04_main_results.tex` l.56, 87–91, 395–416).
- Re-derived every inequality of (II-b) Step 2 and (I-b) Step 3 by hand, independently of `GATE_B.md`.
- Read at `origin/lean/cor3` (b3251bb33; it differs from the memos' f67c9f81b only in `tasks/COR3/STATUS.md`):
  `PartIIb.lean` (header, `Kdet`, `iib_core_bound`, `iib_det_bound`, `iibNoiseBad`, `iib_noise_le`, `iib_red_bound`,
  `iib_Rn_tail`, `iib_exists_t`, `iib_exists_design_onset`, `RnCoef_isBigO_one`, `coef_IIb_rates`, `coef_IIb`),
  `PostCond.lean` (D-PC1, D-PC2, `lamS`, `meanW`, `cW`, `condWSq`, `RnCoef`), `ThmS/Design.lean` (`window_of_le`,
  `design_step`), `Design/BR.lean` (`ldes_window`), `ThmS/Statement.lean` (`nWindow`), `ThmD/Numeric.lean`
  (`exists_onset_design`), `Design/B2.lean` (`NBcond`, `nB`).
- Ran the lockcheck and a full build (items (e), (f)).
- **Not done.** I did not compile Lean. I did not re-verify A5 passages outside the diff, except where a changed
  passage leans on them. In `IIb_STEP2_NOTES.md` §4 I checked the rows that the "Constant correspondence" table
  repeats, not Lean's intermediate constants (the `iib_alg_*` rows). I did not build `origin/main` as a baseline;
  its page count is taken from the HQ log.

## (a) A5 is never said or implied to be unused. Confirmed.

**The new sentence (A5 l.510–512) is correct.**
> **A5** enters through $n_{C_q+1}$, the onset of the candidate A4 and A5 at the window $c=C_q+1$
> (Lemma `lem:B-window`(a)); A7$'$(b) is not used; A9$'$ enters through the normality of the residual given the design.

- The signed text defines $n_{C_q+1}$ as "the index from which A4 and A5 hold on sets of at most $(C_q+1)\log n$
  predictors" (`04_main_results.tex` l.56).
- Lemma `lem:B-window`(a) (`A0e_design.tex` l.30–34) says: when A4 and A5 are in force, for $n\ge n_{C_qM+1}$, "their
  onset at the window $c=C_qM+1$", A4 holds on supports of at most $q_n(M)$ predictors and A5 holds for every $T$
  with $1\le\abs T\le q_n(M)$. At $M=1$ this is the sentence. The citation is exact.
- "The candidate A4 and A5" is the paper's own term (Lemma `A3:R`(e)). A5 for the candidate problem is a standing
  hypothesis of (II-b): l.438 takes the hypotheses of (II-a), and l.431–434 lists the candidate A5 among them.
- $C_q$ is computed at $s_{\mathcal C}$ (l.456), so the window is the one the signed statement names.

**It matches Lean.**
- `nWindow` (`ThmS/Statement.lean`:57) is the least index from which `SubGaussianAt` and `NoNearCollinearityAt` both
  hold at $c=C_q+1$: the joint onset of A4 and A5.
- `iib_red_bound` calls `TS.PD.design_step` (`PartIIb.lean`:882) with `hnW : nWindow … ≤ n`. `design_step`
  (`ThmS/Design.lean`:97) gets `⟨hSG, hNC⟩` from `window_of_le` and passes `hNC`, the window A5, to `ldes_window`
  (`Design/BR.lean`:407) as `h2`; the body of `ldes_window` consumes it (`h2 T hT hcard`).
- So in Lean, as in the paper, A5 enters through the window index. For the record: the facts that Step 2 then takes
  from the design event (no constant column, `E1`, `floor_lam ∅`, `energy`) do not rest on `hNC`; `floor_lam` is
  proved from A7$'$(a). That agrees with the paper, where the cited parts of `lem:B-des` and `lem:B-gram` do not
  assume A5. The sentence says "enters through $n_{C_q+1}$", which is exactly this.

**A7$'$(b) is still stated as unused, and correctly.** A5 l.511. Step 2 uses no beta-min condition and its index has
no $n_\beta$; `RnCoef_isBigO_one` has no `BetaMinAt` binder (D-W3-1 met).

**Grep of the A5 diff** (added lines; `unused|not used|does not use|do not use|only|not need|without`):
| line | text | about |
|---|---|---|
| 461–462 | "$\mathcal E$ depends on the candidate design only" | the event, not hypotheses |
| 505 | "$K_R$ and $n_R$ depend only on $(s_{\mathcal C},A,L,\bar\kappa,\varphi)$ and $\varepsilon$" | constants; true |
| 507 | "a data set without a defined posterior" | the failure event |
| 511 | "A7$'$(b) is not used" | correct |

Whole file: the other hits are l.538 ("this is not used in the proof", on the misspecified target) and l.565 (a
remark). No sentence says or implies that A5 is unused. I also grepped `sections/` and `appendix/` for a claim that
A5 is not needed; the only hits concern uniqueness in Theorem 1 (`A1_thm1.tex` l.538, `B_assumptions.tex` l.155).

**Hypothesis lists for (II-b).**
| where | status |
|---|---|
| A5 l.438–441 (hypotheses of (II-b)) | A5 included, through (II-a) |
| A5 Step 2, bold tags | A3, A4 (l.461), A7$'$(a), A6 (l.466–467), A9$'$, A10 (l.469–475), **A5** (l.510), A9$'$ (l.506, 511) |
| `IIb_STEP2_NOTES.md` §5 l.115–134 | lists "A5 (window)"; "A5 is used" with both routes |
| `IIb_STEP2_NOTES.md` §7 I23, §8 | "not exhaustive: A5 also enters"; "does not remove A5 from Step 2" |
| `B_NOTES.md` l.112 (I23), l.57 | "A5 enters through $n_{C_q+1}$"; B-window in the cite list |
| `LEAN_MEMO.md` l.64–66, l.110–112 | "(II-b) Step 2 uses A5"; Lean-side lists that omit A5 are flagged for the Lean Dept |
| `GATE_B.md` §2 | says "A5 is not used"; the ERRATUM at its end withdraws it |
| `STATE.md` l.58, l.124–125 | "same hypotheses", "the hypotheses are unchanged" (log lines; neither says A5 is unused) |

Memo grep (`unused|not used|does not use|one binder|without A5` and A5 near `only|not`): no remaining claim that A5
is unused. Every hit is either "A7$'$(b) is not used" or one of the corrected sentences.

## (b) The constant table (`LEAN_MEMO.md`, "Constant correspondence"). Every row is right.

Notation: $s=s_{\mathcal C}$, $\rho=\varphi^2/4$; Lean calls `Kdet s M φ0 t` at $M=2\bar\kappa$, $\varphi_0=\varphi/2$.

| object | paper (A5) | Lean (`PartIIb.lean`) | my finding |
|---|---|---|---|
| $t_\varepsilon$ | l.502, $\max\{1,\log(4(1+s)/\varepsilon)\}$ | :984, `max 1 (Real.log (4 * (sC + 1) / ε))`; used at :1040 | equal |
| $K(t)$ | l.499 | `Kdet` :200 | equal (below) |
| $K_R$ | l.503, $K(t_\varepsilon)$ | :1042, `Kdet sC (2 * κbar) (φ / 2) t` | equal as an expression and as a number |
| floor | l.465, $\lmin(G_T)\ge(n-1)\rho$ | :911, `(n - 1) * (φ / 2) ^ 2 ≤ lambdaMin …`, from `hcl.floor_lam ∅` :906 | equal |
| $n_\varepsilon$ | l.504, least $n$ with $5N^Ae^{-c_2N/L^4}\le\varepsilon/2$ for all $N\ge n$ | :1002, `ND` $=\max\{3,N_{\rm des},\lceil2/\varepsilon\rceil+1\}$ | differ; both law-free; paper $\le$ Lean |
| $n_R$ | l.505, $\max\{4,2s,n_B,n_\varepsilon\}$ | :1042, `max (2*sC) (max (nB sC A L) ND)` | differ; both law-free; paper $\le\max\{4,\text{Lean}\}$ |
| starting index | l.506, 510, $\max\{n_{C_q+1},n_R\}$ | :1035, `max (nWindow tr sC A L cψ) nR` | differ through $n_R$ only |

- **$K(t)$.** With $q=\varphi_0^2=\rho$:
  $(128stq+128M+16Mq^2+16s^2(3M+4+3t)q^2)/q^3=128st/q^2+128M/q^3+16M/q+16s^2(3M+4+3t)/q$, and $M=2\bar\kappa$ gives
  $128st/\rho^2+256\bar\kappa/\rho^3+\{32\bar\kappa+16s^2(6\bar\kappa+4+3t)\}/\rho$, the display at l.499. I also
  compared the two formulas numerically on $10^5$ random $(s,\bar\kappa,\varphi,\varepsilon)$ at $t=t_\varepsilon$:
  the largest relative difference is $10^{-15}$ (rounding).
- **$n_B$ is the same object.** `NBcond` (`Design/B2.lean`:654) is $(C_q\sqrt N+1)(1+A\log N)\le c_2N/L^4$ and `nB`
  (:708) is the least integer $\ge3$ from which it holds: the definition in the proof of `lem:B-des`(P).
- **`nWindow` $=n_{C_q+1}$**: see (a).
- **$n_\varepsilon\le$ `ND`.** `exists_onset_design` (`ThmD/Numeric.lean`:77) at $c=M=1$ gives
  $10n^Ae^{-c_2n/L^4}\le1/n$ for $n\ge N_{\rm des}$, and $n\ge\lceil2/\varepsilon\rceil+1$ gives $1/n\le\varepsilon/2$.
  So every $n\ge$ `ND` satisfies the paper's inequality, and $n_\varepsilon$, the least such index, is at most `ND`.
  This follows from the proof of `iib_exists_design_onset`; its statement gives the bound for integers
  $p\le n^A$ only (nit R1).

**The $K_R$ question, settled from the sources.**
- Paper, B-r2: $K_R:=K(t_\varepsilon)$ (l.503), with $K(t)$ at l.499 and $t_\varepsilon$ at l.502.
- Lean: `RnCoef_isBigO_one` supplies `Kdet sC (2 * κbar) (φ / 2) t` (:1042), where `t` is the witness of
  `iib_exists_t`, namely $\max\{1,\log(4(s+1)/\varepsilon)\}$ (:984).
- These are the same function of $(s,\bar\kappa,\varphi,\varepsilon)$. **The worker is right: $K_R$ is equal.**
- "Differs numerically" is true of the paper as it stands on main, which is what the Lean verifier had: commit A
  prints $K_\varepsilon=2C_R/\varepsilon$ with $C_R=((24+32\bar\kappa)s+4\bar\kappa)/\varphi^2$. At
  $s=\bar\kappa=\varphi=1$, $\varepsilon=0.1$ that is $1200$, against $26967.7$ for `Kdet`. Commit B replaces it by
  Lean's expression, so after B only $n_\varepsilon$, $n_R$ and the starting index differ.
- Two qualifications, both already in the memo or harmless:
  1. The paper's chain proves the smaller bound
     $64st/\rho^2+64\bar\kappa/\rho^3+\{2\bar\kappa+8s(4\bar\kappa+4+3t)\}/\rho$ and then enlarges it to $K(t)$,
     term by term. The printed constant is Lean's by choice.
  2. Equal constants bound different objects: the paper's $R_n$ and Lean's `RnCoef` (item (c)). Lean's `KR` is the
     witness of an existential in a proof; the Lean statement fixes no value.
- **The paper does not change on this point.** The signed (II-b) says "there is $R_n=\OP(1)$" and reads $\OP$ as in
  Theorem `thm:select` (l.411–416). It prints no $K_R$ and no $n_R$, and "same $K_R$, $n_R$, index" means the signed
  text and its index rule, which both proofs deliver: law-free $K_R$, $n_R$, starting index $\max\{n_{C_q+1},n_R\}$,
  no $n_\beta$.

## (c) Lean's R is an upper bound of the paper's $R_n$. Confirmed; the wording is right everywhere.

**From the definitions.**
- Paper (`A5:tv`): $R_n=\tfrac n{\sigma_{\mathcal C}^2}\E[\norm{\beta-\beta^{\mathcal C}}_{\rm st}^2\mid S=T,\Dn]$ on a
  data set with a defined posterior and $\pi(T)>0$; $R_n:=0$ otherwise.
- Lean (`PostCond.lean`:903): `RnCoef` $=\tfrac n{\sigma^2}\,$`condWSq D S₀ sd β (lamS D S₀)` when the posterior is
  defined and $\sigma>0$; $0$ otherwise. `condWSq` $=2\,$`meanW` $+2\,$`cW`$\cdot\abs S\,n\,\E[v\mid S,\Dn]/\lambda$, with
  `meanW` $=\sum_j\{\sd(x_j)(\bar b_j-b_j)\}^2$, `cW` $=\sum_{j\in S}\{\sd(x_j)/\hat s_j\}^2$ and
  $\lambda=(n+1)\max\{0,\lmin(G_S)\}+1=\lmin(H_S)$.
- By Lemma `A5:C`(ii) with the weights $\sd(x_j)$, the paper's conditional mean is
  `meanW` $+\,n\,\E[v\mid T,\Dn]\sum_{j\in T}\{\sd(x_j)/\hat s_j\}^2[H_T^{-1}]_{jj}$, and $[H_T^{-1}]_{jj}\le1/\lambda$.
  So it is at most `meanW` $+$ `cW`$\,n\,\E[v]/\lambda\le\tfrac12\,$`condWSq` (as $\abs T\ge1$).
- Hence $R_n\le\tfrac12\,$`RnCoef` $\le$ `RnCoef` where the paper's $R_n$ is not $0$, and $R_n=0\le$ `RnCoef`
  elsewhere (`RnCoef_nonneg`). The two are not equal in general.
- This is a hand check from the two definitions. Lean does not define the paper's $R_n$ and has no theorem
  "$R_n\le$ `RnCoef`"; its D-PC2 docstring states the inequality.

**Wording.**
- A5: the word "Lean" does not occur (0 hits). Every $R_n$ there is the paper's own. Nothing to relate.
- `IIb_STEP2_NOTES.md` l.140–143: "The paper's $R_n$ is at most Lean's `RnCoef` (… an upper bound of it by
  construction)". Right.
- `IIb_STEP2_NOTES.md` l.96, 98 and `LEAN_MEMO.md` l.62–63, l.78: "Lean's bounds `RnCoef`, which is $\ge$ the
  paper's $R_n$"; "the paper's $R_n$ is at most `RnCoef`". Right.
- Grep of the memos for `RnCoef`, "Lean's $R$" and `equal|identical|same|exactly` near `R_n`/`RnCoef`: no sentence
  equates the two. The remaining "equal"/"identical" hits are about $K(t)$, $t_\varepsilon$, $K_R$, the floor and
  rates, where equality holds. `B_NOTES.md` K22, "$K_R=K(t_\varepsilon)$ (= `Kdet`)", equates constants, not
  remainders, and is true.

## (d) The earlier GATE_B findings still hold for the new text.

**Correctness of the changed steps.** I re-derived them; all hold.
- *(II-b) Step 2 preamble.* $\abs T\le s_{\mathcal C}<C_q\le C_q\log n$ and $\abs T\le\abs{\mathcal C}$ give
  $\abs T\le q_n(1)$; A4 at the window from $n_{C_q+1}$ (`lem:B-window`(a)); the size condition of (P) for
  $n\ge n_B$ at $M=1\le\sqrt n/\log n$; (P$^+$) with $\bstar=\beta^{\mathcal C}$ gives
  $\Ps(\mathcal E^c)\le5\abs{\mathcal C}e^{-c_2n/L^4}$.
- *(a).* `lem:B-des`(i); `lem:B-gram` with A7$'$(a) at $J=\emptyset$ gives $\lmin(G_T)\ge n\rho\ge(n-1)\rho$;
  `lem:B-des`(iv) gives $\norm\mu^2\le2(n-1)\bar\kappa\sigma_{\mathcal C}^2$.
- *(b).* $X_j^\top u\sim\Normal(0,\sigma_{\mathcal C}^2(n-1))$ and `A2:scalar`(i) give $2e^{-t}$; `A2:chisq`(a) with
  $d=n-1$ gives $e^{-t}$; the union is $(2k+1)e^{-t}\le(2+2s_{\mathcal C})e^{-t}$.
- *(c).* $\Lambda\ge(n^2-1)\rho\ge n^2\rho/2$; $\norm\vartheta^2\le2\bar\kappa/\rho$; $\norm g^2\le2s_{\mathcal C}tn$;
  $H_Tw=ng-\tfrac n{n+1}\vartheta$; the three terms of the $n\norm z^2$ display are
  $32s_{\mathcal C}t/\rho^2$, $32\bar\kappa/(n^3\rho^3)$ and $\bar\kappa/\rho$; $s_y^2\le(4\bar\kappa+4+3t)\sigma_{\mathcal C}^2$
  for $n\ge3$; $R_n\le2n\norm z^2+8s_{\mathcal C}s_y^2/(\rho\sigma_{\mathcal C}^2)\le K(t)$.
- *(d).* $(2+2s_{\mathcal C})e^{-t_\varepsilon}\le\varepsilon/2$; the failure set lies in
  $\{\text{constant response}\}\cup\mathcal E^c\cup(\mathcal E\setminus\mathcal N_{t_\varepsilon})$, of probability at
  most $\varepsilon$ for $n\ge\max\{n_{C_q+1},n_R\}$. This is the signed reading of $\OP$.
- *(I-b) Step 3* (with N1). Normal equations from `A5:C`(iv); $X_S^\top u=\hat D_S^{-1}(\sum_ix_{iS}u_i-\bar x_S\sum_iu_i)$;
  Chebyshev with $\Var(u_i)=\sigma_{\mathcal C}^2$ and $\E(x_{ij}u_i)^2<\infty$ by A8(b); `A5:SL`(a), (c) give the
  $O(n)$ bound and $H_S\succeq\tfrac12n^2\lmin(R)I$; so $\norm{\bar\theta_S-\theta^\circ}=\OP(n^{-1/2})$.
- *PZ in HL, SB in ID, reworded ID.* Unchanged since `GATE_B.md` §1.3–1.4; I re-read the hunks and agree.
- The lemmas these steps cite are unchanged on main since commit A, except `A3_thm3.tex`. There `A3:R`(a) and
  `A3:M0`(a), (b) still state what A5 l.16, 26, 507, 535 take from them.

**Hypotheses of (II-b) Step 2** (this table replaces `GATE_B.md` §2).
| used | where |
|---|---|
| A3 | setting of `lem:B-des`; $5n^Ae^{-c_2n/L^4}$; $\pret\ge2$ |
| A4 at the window $c=C_q+1$ | `lem:B-des`(P), (P$^+$) |
| A5 at the window $c=C_q+1$ | through $n_{C_q+1}$, the joint onset (`lem:B-window`(a)); stated at l.510–511 |
| A6 | `lem:B-des`(iv) |
| A7$'$(a), $J=\emptyset$ | floor |
| A9$'$ | Gaussian residual independent of the design; constant response is null |
| A10 | $k\le s_{\mathcal C}$ |
| $\abs T\ge1$ | `lem:B-gram` |

A7$'$(b) is not used. No new assumption enters: all of these are standing hypotheses of (II-b).

**Locked files: no printed constant or index changes.**
- `git diff origin/main --name-only`: under `Manuscript/` only `appendix/A5_cor3.tex`; nothing under `Lean/`;
  `Theory_work/Dept/cor3/COR3.md` is not in the diff.
- Fixed-string grep of `sections/*.tex`, `appendix/B_assumptions.tex`, `appendix/B2_result_remarks.tex`:
  no hit for `K_R`, `n_R`, `C_R`, `4/\varphi^2`, `\varphi^2/4`, `\max\{5`, `Paley`, `Zygmund`, `mall ball`,
  `Lemma PZ`, `Lemma SB`, `K_0`, `\eta_0`, `A5:PZ`, `A5:SB`, `A5:ID`, `A5:HL`, `t_\varepsilon`, `n_\varepsilon`.
  `K_\varepsilon` hits `04_main_results.tex` l.87, 89, 219, 221, 801–803 and `B2` l.37: the generic constant of
  the "Meaning of $\OP$" paragraphs, the same lines as in `GATE_B.md` §3.
- `COR3.md` Part A (l.32–213): no hit for the same tokens.

**Consumers.**
| consumer | status |
|---|---|
| (II-b) Step 3, l.514–520 | "indices of the input and of Step 2" agrees with $\max\{n_{C_q+1},n_R\}$ |
| Lemma N4(ii), l.701–706 | uses $\mathcal E$ (preamble) and $\sd(x_j)^2/\hat s_j^2\ge\tfrac12$ ((a)); both are there |
| N5(b), l.735–739 | the inline identity $(n-1)\hat c_{Su}=\sum_i\tilde x_{iS}u_i-n(\bar x_S-m_S)\bar u$ is correct |
| Remark 5 afterword, l.708–709 | still true: A8(b) enters only through the Chebyshev step |
| Reading, l.530–531 | $h$, $K_0$, $\eta$ are in the proof of Lemma ID, which the sentence now names |
| (I-a) | uses only $\eta(\epsilon)$ of the reworded ID |

**No `\ref` to a removed label.** `A5:PZ` and `A5:SB` occur nowhere in `Manuscript/`. The only A5 label referenced
outside A5 is `A5:SH` (`A3_thm3.tex` l.575, `B_assumptions.tex` l.345), which is kept. The build has no undefined
reference (item (f)).

**Readability.** None of "it can be shown", "clearly", "one checks", "obviously", "straightforward", "trivially",
"routine", "easily" occurs in A5. The new sentence names where A5 enters and cites the lemma that says so.
Nits N2–N8 of `GATE_B.md` were not applied and stay open as optional.

## (e) Lockcheck

`STEPSTABLE=0 bash Theory_work/Dept/p1b/cor3/tools/lockcheck.sh` prints
`LOCKCHECK PASS (base 70c94d056d3f2b52c86280582a0e7368e4bb999d)`, exit 0. Run twice: before and after `origin/main`
moved. With `STEPSTABLE=0` this is the scope check only (nothing outside A5 and the pod folder differs from the base).

## (f) Full build

Scratch copy of `Manuscript/jrssb_draft` at HEAD, no stale aux files; pdflatex → bibtex → pdflatex ×3, all exit 0.

| errors | undefined refs | undefined cites | multiply-defined labels | "rerun" after last pass | overfull boxes | pages |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 | 3 | 175 |

- The three overfull boxes are in `A0e_design.tex` l.71, `A4_cor2g_part2.tex` l.480–485 and `A6_thm4.tex` l.489:
  the same three as in `GATE_B.md` §7, none in A5.
- `lem:B-window` resolves (Lemma A.20). Printed numbers: `A5:M4` A.71, `A5:HL` A.72, `A5:ID` A.73, `A5:Q` A.74,
  `A5:N5` A.80, `A6:lem0` A.81, as `LEAN_MEMO.md` predicts. §A.6 starts on p.113 (its first subsubsection on p.114) and §A.7 on p.126.
- 175 pages equals the count the HQ log records for main after Pod 3 commit B (I did not build main myself).
  `GATE_B.md` reported 176 for both A and B at the older main.

## `R2_NOTES.md`, checked claim by claim

Every claim I could test holds: the location and text of the paper change, the before/after rows for the memos, the
grep results, the lockcheck, the build numbers, the byte identities of `A5_B.tex` and `B_PATCH.diff`, and all Lean
line numbers in the table. Two of its open issues are now closed: `GATE_B.md` carries the ERRATUM, and
`commitB/IIb_STEP2.tex` carries a STALE header.

## Required fixes

None.

## Optional nits (memos and records only, except R4)

**R1 (`LEAN_MEMO.md` l.80, `IIb_STEP2_NOTES.md` l.99; reason for $n_\varepsilon\le$ `ND`).** The statement of
`iib_exists_design_onset` bounds $5p\,e^{-c_2n/L^4}$ for integers $p\le n^A$; the paper's index is defined with
$N^A$. Replace "(`ND` has the defining property, and $n_\varepsilon$ is the least such index)" by
> (by the proof of `iib_exists_design_onset`, $10n^Ae^{-c_2n/L^4}\le1/n\le\varepsilon/2$ for $n\ge$ `ND`, so `ND` has
> the defining property; $n_\varepsilon$ is the least such index)

**R2 (HQ log).** `Theory_work/Wave3/HQ_DECISIONS.md`, entry "2026-12-09 evening", says the verifier's note (b) is
"$K_R$ and $n_R$ differ numerically". For the B-r2 text only $n_R$ (and the starting index) differ; $K_R$ differs
only against commit A's $2C_R/\varepsilon$. HQ may annotate. No change to B.

**R3 (stale staging lines).** `IIb_STEP2_NOTES.md` l.3 and `B_NOTES.md` §0 still name `commitB/IIb_STEP2.tex` as the
splice source; `B_NOTES.md` l.119–120 says "I did not run lockcheck; A5 was not touched" (r1, and "A5" there is the
file); `R2_NOTES.md` open issues 2 and 3 are closed. One line each would mark them as historical.

**R4 (A5 l.391, (II-a) Step 1; outside the diff).** It reads "$n_{C_qM+1}$, the onset of the candidate A4 at the
window", while (II-b) now reads "the onset of the candidate A4 and A5". Both describe $n_c$, which the signed text
defines by A4 and A5 together. If a later pass harmonises: `the onset of the candidate A4 and A5 at the window
$c=C_qM+1$`. This is commit-A text and not a finding against B.

**R5 (Lean side, for the Lean Dept; already in `LEAN_MEMO.md` §4).** `PartIIb.lean`:51 and lock rows I23, K19 list
"A3, the window A4, A6, A7$'$(a), A9$'$, A10" without A5. Docs only; suggested "the window A4 and A5".

**R6.** `GATE_B.md` nits N2–N8 remain open and optional. The one I would still apply in a polish pass is N3 (l.460,
"true for every $n\ge3$").
