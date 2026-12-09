# c2g_p2a — correspondence notes

Unit: `tex/c2g_p2a.tex`, Part II, from the transfer lemma through Step 5 of the family proposition. Writer: W1-D Opus 5.5
(effort high).

Old text: `Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex`, lines 6–322 (P2). New line numbers refer to
`c2g_p2a.tex`.

Kinds of change:
- T: tangent cut.
- D: duplicate removed.
- I: inlined.
- B: bookkeeping.
- W: writing.
- C: citation.
- X: explicitness fix.

## 1. Correspondence table

| Step (CP_A) | Old P2 lines | New lines | Kind | What changed |
|---|---|---|---|---|
| K22 heading | 6 | 2 | — | Same heading and label `A4:part2`. |
| K22 setup | 8-20 | 4-12 | W | Units, $U$, $G_n$, $H_n$ and (K) are merged into one paragraph; the three `\paragraph` headings are dropped. (K) keeps label `A4:K`. Its exponent $\gamma$ is renamed $\chi$ (W2 rule 2). Content unchanged. |
| K22 Lemma Ref | 22-34 | 14-26 | W | Statement verbatim. The proof is the same list (A1, A2, A3–A5 with A7$'$(a), A6, A7$'$(b), $f^*$), written as one sentence. |
| K23 Lemma Meas, statement | 36-46 | 28-37 | X, W | Stray symbol "$c$" deleted from the parameter list (N2 Block 1). The failure set is now named $\mathsf F$ and stated as a Borel set of values of $H_n$, with $\Psi_i:=1$ on $\mathsf F$ (old: "read as 1 on data sets with $\pret<2$ or a constant response"). "Same function in both experiments" now covers $\mathsf F$ too. |
| K23 Lemma Meas, proof | 48-79 | 39-53 | D, B, X | Old items 1–4 become N2's four sentences. Item 2's re-explanation of the method on the retained columns (standardisation, prior weights, cap) is cut: it is Section 2's definition (`sec:set-post`). Markers closed: `[P1] thm:T01i` (P2:58) → Section 2 + `lem:B-score`(a),(h); `L-SCALE` (P2:70) → `sec:set-dens` + `lem:B-scale`(f). Response-scale notation $(\vartheta_S,\sigma^2)$ follows `lem:B-score`(h), replacing the unexplained $(\theta,v)$. |
| K24 Prop Transfer, statement | 81-94 | 55-68 | W | Verbatim except $\eta<\gamma\to\chi'<\chi$, $c_H=\chi'c_H^{\rm ref}$, $\varepsilon'=(\varepsilon/2C_K)^{1/\chi}$. |
| K24 Prop Transfer, proof (i) | 96-100 | 70-75 | W | Same argument. Adds "$\supseteq\mathsf F$" (since $\Psi_1=1$ there). "(in its explicit-constant form)" is dropped. |
| K24 Prop Transfer, proof (ii) | 102-108 | 77-83 | X | **Gap fix (W2 rule 11, CP_A §6.3.2, N2 Block 1).** (K) is now applied to $E_i=\mathsf F\cup\{\Psi_i>K_{\varepsilon'}r_n\}$. The undefined $n^{(a)}_{\varepsilon'},n^{(b)}_{\varepsilon'}$ are replaced by Theorem 2's starting indices $\max\{n_{C_q+1},n'_{\varepsilon'}\}$ and $\max\{n_{C_q+1},n_\beta,n'_{\varepsilon'}\}$. "No expectation rate is claimed" is cut (the statement says so). The rest is the same argument. |
| (cut) | 111 | — | T | "The size tail is inherited" (CP_A §3). |
| K25 heading | 114 | 87 | — | Label `A4:fam`. |
| K25 (FG) | 116-129 | 89-100 | T, W | Provenance sentence 116 cut. Line 128, "The condition is on the projection residual", is folded into the item name "Projection residual". Definition otherwise verbatim. |
| K25 Prop Family | 131-136 | 102-107 | W | Verbatim, with $\gamma\to\chi$. |
| K25 roadmap | 138-139 | 109-111 | X | Adds the clause that the $\chi$ of the statement is the exponent of (K): $c_t/(5+c_t)$ for (FG) and $c_t^{\rm FJ}/(5+c_t^{\rm FJ})$ for (FJ). Refs to `A4:fgfam`, `A4:fj` (unit p2b) kept. |
| K26 Step 1 | 141-152 | 113-122 | W | Same content. "(only the law of $(x,y^G)$ matters)" cut. Label `A4:step1`. |
| K26 Lemma Kernel | 154-177 | 124-145 | W | Kept as a lemma. "No condition on $p/n$ is used" cut. Householder construction kept with its check ($2\mathsf u^\top\tau=\norm{\mathsf u}^2$), written in 3 lines. $\gamma_{n\times m}\to\mathsf N_{n\times m}$ (W2 rule 2). |
| K26 (A4.1) | 179-185 | 147-157 | W | Same display (label `A4:comp`), now split over two lines with `split`. This also removes the old 51pt overfull box. |
| K27 (A4.2) | 187-198 | 158-164 | C | Display kept verbatim, with $e^{-1/2}$ and $8$ (label `A4:gam`). The 7-line in-house proof is replaced by one sentence citing `\citet[eq.~5.6.1]{DLMF}` (W2 rule 11). |
| K27 (A4.3) | 200-204 | 164-168 | W | Verbatim (label `A4:chimax`). |
| K27 Lemma Dens | 206-223 | 169-186 | W | Statement verbatim. Proof the same, tightened. |
| (cut) | 225 | — | T | "This step uses ..." |
| K28 Lemma Low | 227-249 | 188-209 | W | Statement verbatim (label `A4:step3` kept). Proof the same. The proof of $\log(1+u)-u\ge-u^2$ is one parenthesis (vanishes at 0; derivative $u(1+2u)/(1+u)$). |
| K29 Lemma Hoef | 251-269 | 211-218 | C | Statement verbatim. The proof is replaced by the citation Hoeffding (1963), inequality (4.16) and Theorem 2 (W2 rule 11). |
| K29 Lemma Tail | 271-305 | 220-251 | T, C, W | Statement verbatim. "This uses" lines 285, 294, 302 cut. In (2), the step "$a_n\le1$ from $\E U^2=1$" is now stated where it is used (X), and the Chernoff step cites `lem:B-aux-subg`(i) (it was implicit). Steps (1), (2), (3) keep their numbering; the (FJ) unit cites step (3). |
| (cut) | 307-308 | — | T | Floor remark with an `\AfourImp` marker. |
| K30 Step 5 | 310-322 | 253-266 | B, W | Same three-case argument and constants. $n_K$ is written $64(k+1)^2$, with the old form $\max\{k+6,24,64(k+1)^2\}$ shown as equal (W2 rule 11). $\gamma\to\chi$. |

## 2. Named constants and numeric factors (all identical)

| Constant / factor | New line | Old line | Status |
|---|---|---|---|
| (K): $C_K,c_K>0$, $\chi\in(0,1]$, $n_K$ | 9-11 | 17-19 | identical ($\gamma\to\chi$) |
| $c_H=\chi'c_H^{\rm ref}$; $M_0$, $c_H^{\rm ref}$ of Thm 1 | 56-60 | 82-86 | identical ($\eta\to\chi'$) |
| $\varepsilon'=(\varepsilon/2C_K)^{1/\chi}$, $n\ge n_K$, $n\ge\log(2C_K/\varepsilon)/c_K$ | 66-67 | 92 | identical ($\gamma\to\chi$) |
| $\tfrac12$ (HPM/MPM threshold) | 82-83 | 107-108 | identical |
| (FG): $k$, $C_0$, $c_0$, $a_0\in(0,1]$ | 90-97 | 119-126 | identical |
| (A4.2): $e^{-1/2}$, $8$, $z\ge1$ | 159-161 | 189-190 | identical |
| (A4.3): $m\ge4$, $e^{1/2}/(2\sqrt z)$, $e^{1/2}/\sqrt m$ | 163-168 | 200-204 | identical |
| $C_p=2e^{1/2}a_0^{-2}\max\{1,(2\pi a_0^2)^{-(k+1)/2}\}$; $n\ge k+6$; $d-1\ge n-k-2\ge4$ | 170-173, 183 | 207-209, 220 | identical |
| $c_g=(2\pi)^{-(k+1)/2}e^{-2}/8$; $n\ge\max\{2(k+1),24\}$; $1\le R\le\sqrt n/8$; $5R^2$ | 191-192 | 230-231 | identical |
| Lemma Low internals: $16\sqrt z$, $d\ge n/2\ge12$, $\sqrt{d/32}$, $d/4\le d/2-3$, $\tfrac12$, $4v^2+1$, $e^{-1}/8$, $e^{-2}/8$, $e^{-4R^2}$ | 199-208 | 239-248 | identical |
| Hoeffding: $(b-a)^2/8$, $c^2/2$, $2\exp\{-2\tau^2/(n\ell_Y^2)\}$ | 214-216 | 255-258 | identical |
| $C_1=\max\{1,C_0\}$; $n\ge\max\{2(k+1),64(k+1)^2\}$ | 221 | 272 | identical |
| $c_t$, $C_t=2(k+1)+2$, $C_{\mathcal W}=2(k+1)^2$, $c_{\mathcal W}=c_0^2/\{8(k+1)^2(1+C_0^2)^2\}$ | 225-226 | 276-277 | identical |
| $\tau_0=c_0/(2(k+1))$, $c_0/2$, $2\exp\{-n\tau_0^2/(2(1+C_0^2)^2)\}$ | 230-233 | 281-284 | identical |
| $\frac2{c_0n}$, $\frac{2(k+1)}{c_0}$, $2(k+1)\exp\{-c_0R^2/(4(k+1)C_1^2(1+C_0^2))\}$ | 236-242 | 287-293 | identical |
| $R/8$, $\frac34R\sqrt n$, $\tau=3R/(4\sqrt n)\le1$, $16\cdot640$, $1138$, $c^2=1+C_0^2$ | 244-249 | 296-301 | identical |
| Step 5: $n_K=64(k+1)^2$ ($=\max\{k+6,24,64(k+1)^2\}$), $\chi=c_t/(5+c_t)$, clip $[1,n/64]$, $C_K=\max\{C_p/c_g+C_t,e^{c_t},C_t+C_{\mathcal W}\}$, $c_K=\min\{c_{\mathcal W},c_t/64\}$ | 254-266 | 311-322 | identical (same value of $n_K$, simpler form) |

## 3. Lemmas removed, merged or inlined

- No lemma removed. Every old label of P2 6-322 is kept:
  - `A4:part2`, `A4:K`, `A4:lemRef`, `A4:lemMeas`, `A4:propTransfer`;
  - `A4:fam`, `A4:propFamily`;
  - `A4:step1`–`A4:step5`, `A4:lemKernel`, `A4:comp`, `A4:gam`, `A4:chimax`;
  - `A4:lemDens`, `A4:lemLow`, `A4:lemHoef`, `A4:lemTail`.
- `A4:lemHoef`'s proof is replaced by a citation. The lemma is used in `A4:lemTail` (1), (2), (3) and in the (FJ) Step 4 (unit p2b).
- (A4.2)'s proof is replaced by a citation. It is used in (A4.3) and in `A4:lemLow`.
- The unused paragraph labels of the old three paragraphs (reference experiment, statistic, inequality (K)) had no labels, so nothing is lost there.

## 4. Points I was unsure about / open

1. **Bib entry missing.** `\citet[eq.~5.6.1]{DLMF}` needs a new `refs.bib` entry, since `refs.bib` has no DLMF. It shows as "?" in the unit build. `Hoeffding1963` is already in `refs.bib`.
2. **Notation clash.** With $\gamma\to\chi$, $\chi$ (the exponent) and $\chi^2_m$, $\chi^2_d$ (chi-square laws, Steps 2–3) share a letter. I kept $\chi^2$ for the chi-square laws, as in the old text and in §A.1 (`lem:B-aux-chi`); the subscripted square keeps them visually distinct.
3. **Lemma Meas, measurability of $\Psi_1$.** The minimal proof says "$d_H(f,f_0)$ is jointly measurable in the draw and $H_n$" and then uses Tonelli, as N2's sentence 3 does. This is the old item 3 compressed. If a reviewer wants it, the one-line reason is: $1-d_H^2$ is an integral, over $P_{x_{\Cc}}\otimes dy$, of a function continuous in (draw, $x$, $\bar x$, $\bar y$, $\hat s$).
4. **Lemma Tail (2).** I added "(Lemma `lem:B-aux-subg`(i))" for the sub-Gaussian tail step. This is a citation of an existing §A.1 item for a step the old text did implicitly. It does not change the constant: $\mathsf c^2=C_1^2(1+C_0^2)$ gives exactly $2\exp\{-\tau^2/(2C_1^2(1+C_0^2))\}$.
5. **Build script problem (not mine to fix).**
   - What fails: on this Windows/MiKTeX machine, `bash Theory_work/Dept/short/c2g/tex/build.sh unit c2g_p2a` stops with "File `c2g_macros.tex` not found". The cause is that `TEXINPUTS` gets the POSIX path `/c/Users/...` from `$(pwd)`, which MiKTeX does not resolve. The `old` build is unaffected because it does not need `$here`.
   - What works: running the script with `pwd() { builtin pwd -W; }; export -f pwd;` exported first. With that, the unit compiles: **5 pages, tex errors: 0, 0 overfull boxes**.
   - Suggestion for the orchestrator: use `root=$(pwd -W 2>/dev/null || pwd)` in `build.sh`.
6. **Length.** 266 lines against the target of about 215. Lemma statements and every displayed constant are kept verbatim, as the rules require. The rest is close to minimal at the old line width (about 120–130 characters, the same profile as the old file). A further ≈10 lines would need merging the Step 5 cases (N2's two-case form, same constants); I left the three cases as they were, for the line-by-line check.

## 5. Line counts

- Old P2 6-322: 317 lines, **6 pages** (built alone with the same preamble).
- New `c2g_p2a.tex`: **266 lines** (−51, −16 %), **5 pages**.
