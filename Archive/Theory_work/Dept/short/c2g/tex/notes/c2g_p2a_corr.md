# c2g_p2a — correspondence notes (version 4: citation desk wording, controller fixes, Astra review fixes)

Unit: `tex/c2g_p2a.tex`, Part II, from the transfer lemma through Step 5 of the family proposition. Writer: W1-D Opus 5.5
(effort high).

Old text: `Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex`, lines 6–322 (P2). New line numbers refer to
`c2g_p2a.tex` (version 2).

Kinds of change:
- T: tangent cut.
- D: duplicate removed.
- I: inlined.
- B: bookkeeping.
- W: writing.
- C: citation.
- X: explicitness fix.

## 1. Correspondence table

| Step (CP_A) | Old P2 | New | Kind | What changed |
|---|---|---|---|---|
| K22 heading | 6 | 2 | — | Label `A4:part2` kept. |
| K22 setup | 8-20 | 4-11 | W | Units, $U$, $G_n$, $H_n$ and (K) form one paragraph; the three `\paragraph` headings are dropped. (K) keeps label `A4:K`. $\gamma\to\chi$ (W2 rule 2). Content unchanged. |
| K22 Lemma Ref | 22-34 | 13-23 | W | Statement verbatim. Proof: the same item list, written as one sentence. |
| K23 Lemma Meas | 36-79 | 25-48 | D, B, X | Statement: stray "$c$" deleted (N2); failure set named $\mathsf F$, stated as a Borel set of values of $H_n$ on which $\Psi_i:=1$. Proof: N2's four sentences; the re-explanation of the method on the retained columns is cut (it is Section 2's definition, `sec:set-post`). Markers closed: `[P1] thm:T01i` → Section 2 + `lem:B-score`(a),(h); `L-SCALE` → `sec:set-dens` + `lem:B-scale`(f). **Astra finding 1:** the draw is named $(\vartheta_S,v_{\rm draw})$, with $b_{{\rm draw},j}:=\vartheta_j/\hat s_j$ on $S$ and $0$ elsewhere, and the fitted law has mean $\bar y+(x-\bar x)^\top b_{\rm draw}$ and variance $v_{\rm draw}$. This is as in old P2:68-70, and keeps the draw apart from the projection parameters $(\alpha,\beta,\sigma)$ and from Step 1's $t,v$. The centred cross-products come from the first row (the means) together with the other blocks of $H_n$ (the raw cross-products), as in old P2:49-50. |
| K24 Prop Transfer, statement | 81-94 | 48-61 | W | Verbatim except $\eta<\gamma\to\chi'<\chi$, $c_H=\chi'c_H^{\rm ref}$, $\varepsilon'=(\varepsilon/2C_K)^{1/\chi}$. |
| K24 Prop Transfer, proof (i) | 96-100 | 63-66 | W | Same argument. The inclusion $\{\Psi_1>n^{-c_HM}\}\subseteq B_n$ is justified by "$\chi'<1$". |
| K24 Prop Transfer, proof (ii) | 102-108 | 69-75 | X, W | **Gap fix (W2 rule 11; N2 Block 1).** (K) is applied to $E_i=\mathsf F\cup\{\Psi_i>K_{\varepsilon'}r_n\}$. The undefined $n^{(a)}_{\varepsilon'},n^{(b)}_{\varepsilon'}$ are replaced by Theorem 2's indices $\max\{n_{C_q+1},n'_{\varepsilon'}\}$ and $\max\{n_{C_q+1},n_\beta,n'_{\varepsilon'}\}$. **Astra improvement 2:** the three uses of `lem:B-post` now have one clause each. (d) gives $\max_{j\in J_n}(1-\PIP_j)\le1-\Pi(S\supseteq J_n\mid\DnC)$ off $E_2$; (a) is the PIP bound on every data set off $\mathsf F$; (b) gives $\HPM=\MPM=\SzC$ off $E_3$ once $K_{\varepsilon'}r_n<\tfrac12$ (as in old P2:105-108). "No expectation rate is claimed" is cut. |
| (cut) | 111 | — | T | "The size tail is inherited". |
| K25 (FG) | 114-129 | 76-89 | T, W | Provenance sentence 116 cut; line 128 is folded into the item name "Projection residual". Definition otherwise verbatim. Label `A4:fam` kept. |
| K25 Prop Family | 131-136 | 91-96 | W | Verbatim, $\gamma\to\chi$. |
| K25 roadmap | 138-139 | 100-101 | X, W | Adds that the $\chi$ of the statement is the exponent of (K) found here. The pointers `\S\ref{A4:fgfam}` and `\S\ref{A4:fj}` pointed to paragraph labels and printed the same number. They are replaced by "(b)--(d) are proved after Step 5" (controller). |
| K26 Step 1 | 141-152 | 101-109 | W | Same content, tightened. Label `A4:step1`. |
| K26 Lemma Kernel | 154-177 | 111-126 | W | Statement verbatim except "No condition on $p/n$ is used" (cut). Householder in one sentence: $R_\tau$ is the Householder reflection with $R_\tau\tau=\sqrt\ell e_1$ ($I$ if $\tau=\sqrt\ell e_1$), measurable in $\tau$. $\gamma_{n\times m}\to\mathsf N_{n\times m}$. |
| K26 (A4.1) | 179-185 | 128-137 | W | Same display (label `A4:comp`), split in two rows; the old 51pt overfull box is gone. |
| K27 (A4.2) | 187-198 | 139-145 | C | Display verbatim with $e^{-1/2}$ and $8$ (label `A4:gam`). The in-house proof is replaced by the citation desk's wording: `\citet[eq.~5.6.1]{DLMF}`, $1<(2\pi)^{-1/2}x^{1/2-x}e^x\Gamma(x)<e^{1/(12x)}$ for real $x>0$. Through $\Gamma(z+1)=z\Gamma(z)$ this gives $\sqrt{2\pi z}\,z^ze^{-z}<\Gamma(z+1)<\sqrt{2\pi z}\,e^{1/(12z)}z^ze^{-z}$, and the numeric checks $e^{-1/2}\le\sqrt{2\pi}$, $\sqrt{2\pi}e^{1/12}\le8$ finish it. |
| K27 (A4.3) + Lemma Dens | 200-223 | 146-162 | I, W | Lemma statement verbatim. (A4.3) is inlined in the proof, keeping its tag via `\AfourLab{chimax}{(A4.3)}`; same formula, same $m\ge4$, $z\ge1$; used here only. |
| (cut) | 225 | — | T | "This step uses ..." |
| K28 Lemma Low | 227-249 | 164-183 | W | Statement verbatim (label `A4:step3` kept). Proof the same; the last display is run into the text. |
| K29 Lemma Hoef | 251-269 | 186-195 | C | Statement verbatim. The proof is replaced by the citation desk's wording. (a) is `\citet[eq.~(4.16)]{Hoeffding1963}`, stated there for $X_i-\mu_i$ with $a_i\le X_i\le b_i$; here $\mu_i=0$. (b) is `\citet[Theorem~2, eq.~(2.6)]{Hoeffding1963}`, an upper tail, applied to $\pm(Y_i-\E Y_i)$ at $t=\tau/n$. |
| K29 Lemma Tail | 271-305 | 194-224 | T, C, W, B | Statement threshold written $n\ge64(k+1)^2$, identical to the old $\max\{2(k+1),64(k+1)^2\}$ for every $k\ge0$ (orchestrator's instruction). "This uses" lines 285, 294, 302 cut. In (2), "$a_n\le1$ from $\E U^2=\E V^2+a_n^2$" is stated where it is used (X), and the tail step is Chernoff's bound for $\pm\sum_i\xi_i$, as in old lines 290-291. There is no outside citation there. `lem:B-aux-subg`(i) was removed on the controller's instruction, and `A4:lemB`(c) is not used either, since its hypothesis $\E\mathsf x^2=1$ fails for $\xi$. Steps (1), (2), (3) keep their numbering; unit p2b cites step (3). |
| (cut) | 307-308 | — | T | Floor remark with an `\AfourImp` marker. |
| K30 Step 5 | 310-322 | 226-234 | B, W | N2's two-case form (§2(d)); case "no clip"/"upper clip" merged by $R^2:=\min\{\log(1/g)/(5+c_t),n/64\}$ and $e^{-c_tR^2}=\max\{g^\chi,e^{-c_tn/64}\}$. Same $C_K$, $c_K$, $\chi$. $n_K$ is written $64(k+1)^2$, which equals the old $\max\{k+6,24,64(k+1)^2\}$ for $k\ge0$. |

## 2. Named constants and numeric factors (all identical to the old text)

| Item | New | Old |
|---|---|---|
| (K): $C_K,c_K>0$, $\chi\in(0,1]$, $n_K$ | 9-11 | 17-19 ($\gamma\to\chi$) |
| $c_H=\chi'c_H^{\rm ref}$; $\varepsilon'=(\varepsilon/2C_K)^{1/\chi}$; $n\ge\log(2C_K/\varepsilon)/c_K$; $\tfrac12$ | 52-61, 72 | 86, 92, 108 |
| (FG): $k$, $C_0$, $c_0$, $a_0\in(0,1]$ | 79-89 | 119-129 |
| (A4.2): $e^{-1/2}$, $8$, $z\ge1$ | 139-144 | 188-190 |
| (A4.3): $m\ge4$, $e^{1/2}/(2\sqrt z)$, $e^{1/2}/\sqrt m$; $d-1\ge n-k-2\ge4$ | 158-160 | 200-204, 220 |
| $C_p=2e^{1/2}a_0^{-2}\max\{1,(2\pi a_0^2)^{-(k+1)/2}\}$, $n\ge k+6$ | 147-149 | 207-209 |
| $c_g=(2\pi)^{-(k+1)/2}e^{-2}/8$; $n\ge\max\{2(k+1),24\}$; $1\le R\le\sqrt n/8$; $16\sqrt z$; $12$; $\sqrt{d/32}$; $d/4\le d/2-3$; $4v^2+1$; $e^{-1}/8$, $e^{-2}/8$; $5R^2$ | 167-182 | 230-248 |
| Hoeffding: $(b-a)^2/8$, $c^2/2$, $2\exp\{-2\tau^2/(n\ell_Y^2)\}$ | 188-190 | 255-258 |
| $C_1$, $c_t$ (with $1138$), $C_t=2(k+1)+2$, $C_{\mathcal W}=2(k+1)^2$, $c_{\mathcal W}=c_0^2/\{8(k+1)^2(1+C_0^2)^2\}$ | 195-200 | 272-277 |
| $\tau_0=c_0/(2(k+1))$, $c_0/2$, $2\exp\{-n\tau_0^2/(2(1+C_0^2)^2)\}$; $\frac2{c_0n}$, $\frac{2(k+1)}{c_0}$; $2(k+1)\exp\{\cdot\}$ | 203-215 | 281-293 |
| $R/8$, $\frac34R\sqrt n$, $\tau=3R/(4\sqrt n)\le1$, $16\cdot640$, $1138$, $c^2=1+C_0^2$ | 217-223 | 296-301 |
| Step 5: $n_K=64(k+1)^2$, $\chi=c_t/(5+c_t)$, $n/64$, $C_K=\max\{C_p/c_g+C_t,e^{c_t},C_t+C_{\mathcal W}\}$, $c_K=\min\{c_{\mathcal W},c_t/64\}$ | 227-234 | 311-322 |

## 3. Lemmas removed, merged or inlined

- **No lemma removed.** All labels of P2 6-322 are kept: `A4:part2`, `A4:K`, `A4:lemRef`, `A4:lemMeas`,
  `A4:propTransfer`, `A4:fam`, `A4:propFamily`, `A4:step1`–`A4:step5`, `A4:lemKernel`, `A4:comp`, `A4:gam`,
  `A4:chimax` (now an inline tag), `A4:lemDens`, `A4:lemLow`, `A4:lemHoef`, `A4:lemTail`.
- **Inlined:** (A4.3), into the proof of `A4:lemDens`, its only use.
- **Cited instead of proved:**
  - `A4:lemHoef`. Used in `A4:lemTail` (1)–(3) and in the (FJ) Step 4 of p2b.
  - (A4.2). Used in (A4.3) and in `A4:lemLow`.

## 4. Unsure / open

1. **Missing bib entry.** `\citet[eq.~5.6.1]{DLMF}` needs a new `refs.bib` entry; the unit build prints "?". `Hoeffding1963` is already there.
2. **$\chi$ is overloaded.** $\chi$ is the exponent of (K), while $\chi^2_m$ and $\chi^2_d$ (the chi-square laws in Steps 2–3) keep their usual notation, as in §A.1. Flagged for the reviewers.
3. **Lemma Meas.** The four-sentence form leaves "$d_H$ is measurable in the draw and $H_n$" with Tonelli. A one-line reason is available if wanted: $1-d_H^2$ is a $P_{x_{\Cc}}\otimes dy$ integral of a function continuous in (draw, $x$, $\bar x$, $\bar y$, $\hat s$).
4. **`build.sh unit` fails on this Windows/MiKTeX machine.**
   - Cause: `TEXINPUTS` gets the POSIX `$(pwd)`, and MiKTeX does not resolve it, so `c2g_macros.tex` is not found.
   - Workaround used: `pwd() { builtin pwd -W; }; export -f pwd;` before the call.
   - Suggested fix: `root=$(pwd -W 2>/dev/null || pwd)` in `build.sh`.
5. Every justification of the old text is kept, in shorter words. No step was repaired with new mathematics, and no step was STOP-flagged.

## 5. Size

| | Lines | Words | Characters | Pages |
|---|---|---|---|---|
| Old, P2 6-322 | 317 | 2,397 | 22,476 | 6 (built alone with the same preamble) |
| New, `c2g_p2a.tex` (`count.py`) | 238 | 1,627 | 16,428 | 4 (5 for version 1) |

Ratio 0.73. The orchestrator allowed about 16,400 characters for the Astra fixes; the unit is 16,428. The unit build has tex errors: 0 and 0 overfull boxes.
