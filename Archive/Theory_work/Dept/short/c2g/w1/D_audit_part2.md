# W1-D — Audit of `A4_cor2g_part2.tex` (Part II, the proofs of the remarks, the counterexample)

Worker: Opus 5.5 (CT), effort high. Date: 2026-12-08. Branch `dept/theory-c2g-short`, read-only except this file.
Target: `Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex` (731 lines). In this file, `P2:n` means line n of that file.
Other paths are relative to `Manuscript/jrssb_draft/` unless stated otherwise. Every line count is in tex lines,
blank lines included unless stated.

**Owner rule (charter §0).** Everything in §2 stays inside the route. Anything that changes a sub-argument or a
claim of the paper is in §6 (OPTIONS), or is flagged "orchestrator decides".

---

## 0. Key findings (read first)

1. **The paper's notation and remark numbering differ from the proof.**
   - The statement (`sections/04_main_results.tex:294-299`) writes $\chi$, $\chi'$, while the proof writes $\gamma$ (the
     exponent in (K)) and $\eta$ (`P2:17-19`, `P2:85-86`, `P2:315`, `P2:426`). The text never says $\chi=\gamma$. This is a
     clarity gap; fixing it costs 0 lines.
   - $\gamma$ is also used for the Gaussian law $\gamma_{n\times m}$ at `P2:174-175`.
   - "Remark 1–5" in `P2:481-616` follows the numbering of `b1/COR2G.md` §A. The paper's remarks are
     `appendix/B2_result_remarks.tex:128-202`, numbered **1–6** and grouped differently (map in §1.3). `P2:554`
     ("Remark 5(b)") and `P2:594` ("the first remark") both point at that mismatched numbering.
2. **The counterexample duplicates Appendix B.** `appendix/B_assumptions.tex:475-509` (Proposition `prop:B-R2`) already
   states the Law, all of part (a) **with its proof**, and parts (b),(c), and it sends the reader to
   `A4:propCounter` (`B_assumptions.tex:508`). Three blocks are near-verbatim copies of it:
   - `P2:623-627` (Law), `P2:629-644` (`A4:lemHyp` and its proof) and `P2:646-660` (the statement of `A4:propCounter`);
   - the "Reading" paragraph `P2:727-731`, which copies `B_assumptions.tex:464-470` and `B_assumptions.tex:511-514`.

   Only the proof `P2:662-725` is new. Saving ≈ 48 lines, with no loss.
3. **Lemma `A4:lemSZ` (`P2:500-536`) re-proves a bound that the size clause of Theorem 1 already contains.**
   - `A4:lemRef` makes $G_n$ satisfy A1–A6. Theorem 1 (`04_main_results.tex:23-34`) then gives
     $\Ps[\Pi\{\abs S>s_0+C_1M\}>n^{-c_HM}]\le n^{-c_HM}$.
   - Taking $M=\max\{M_0,M'/c_H\}$ and $n$ with $s_0+C_1M\le CM'\log n$ gives (SZ; $C$) for every $C\ge1$, in 4 lines.
   - The in-house proof instead rests on a fixed-design size-tail lemma ("L-SIZE-S@1.0", `P2:515`) that is **not ported
     anywhere in the appendix**. That is a genuinely missing step.
   - The cross-check `P2:542-550` carries 5 more import markers.
   - Charter §3.2 lists "the same bound proved twice, also against Thm 1" as an audit target. Saving ≈ 44 lines, and
     7 of the 16 markers close. I list it as in-route, but because it replaces the proof of a remark,
     **the orchestrator decides** (§2, row T-SZ).
4. **The `\todo` at `P2:708` is already proved in §A.1.**
   - The `\todo` asks for "the determinant lower bound under a floor on $\lambda_{\min}$". That is `lem:B-score`(d)
     (`appendix/A0c_tools.tex:48ff`): $\mathsf D_{S\cup\{j\}}/\mathsf D_S\ge\upsilon_n(\lambda)$.
   - With $\lambda\ge N/2$: $\upsilon_n(N/2)=\frac{(n+1)N/2+1}{N/2+1}\ge(n+1)(1+2/N)^{-1}$, which is the bound used.
5. **Exact citations** (detail in §3):
   - **Exact:** Hoeffding (1963) for `A4:lemHoef` (already in `refs.bib`); DLMF 5.6.1 / Abramowitz–Stegun 6.1.38 for
     (A4.2), as a weakening that reproduces the constants $e^{-1/2}$ and $8$ exactly.
   - **Not exact:** Robbins (1955), which covers integers only, while $z=m/2-1$ can be a half-integer; and the textbook
     inversion theorem in $\R^2$, for which I could not verify an $\R^2$ statement with a number.
6. **The intermediate constants appear nowhere outside `P2`.** $C_p,c_g,c_t,C_t,C_{\mathcal W},c_{\mathcal W},C_K,c_K,n_K,
   C_{\rm sz},I_{\rm FJ}$ and the number 1138 occur only in `P2`; a grep of the whole tree finds no other occurrence.
   - The statement quotes only $\chi$, what it depends on, and $c_H=\chi'c_H^{\rm ref}$.
   - $\chi=\gamma=c_t/(5+c_t)$ (`P2:315`), so $c_t$ must not change. $C_p$, $c_g$, $C_K$ may be presented differently, but the
     audit below keeps them identical.

---

## 1. Block table

Marks:
- **ON-PATH:** needed for Part II as stated in `04_main_results.tex:290-319`.
- **REMARK-PATH:** proves a claim made elsewhere in the paper; the claim is quoted.
- **OFF-PATH:** no claim depends on it.
- **DUP:** duplicates text that already exists elsewhere in the paper.

### 1.1 Transfer lemma (`P2:1-111`)

| Lines | # | Block | Role | Mark |
|---|---|---|---|---|
| 1-5 | 5 | file comments, `\AfourImp` macro | — | OFF (housekeeping; macro goes once markers close) |
| 6-9 | 4 | heading, units, $U=\epsC/\sigC$ | notation | ON |
| 11-12 | 2 | reference experiment $G_n$ | definition | ON |
| 14-15 | 2 | statistic $H_n$ | definition | ON |
| 17-20 | 4 | inequality (K) | the hinge of Part II | ON |
| 22-27 | 6 | `A4:lemRef` statement | $G_n$ satisfies Thm 1/2 hypotheses | ON (also used by `A4:lemSZ`) |
| 29-34 | 6 | proof of `A4:lemRef` | | ON |
| 36-46 | 11 | `A4:lemMeas` statement | losses are the same measurable functions of $H_n$ | ON |
| 48-79 | 32 | proof of `A4:lemMeas`, items 1–4 | measurability bookkeeping | ON (over-explicit, see §2) |
| 81-94 | 14 | `A4:propTransfer` statement | | ON; the last sentence `P2:90-92` (constants $K_{\varepsilon'},n'_{\varepsilon'}$) is REMARK-PATH for B2 rem. 5, `B2_result_remarks.tex:184-186`: "The thresholds are those of the Gaussian reference together with the index from which the comparison holds, and $\OP$ is read as in Theorem~\ref{thm:select}, with constants that depend also on the family." It is also the form the proof needs. |
| 96-109 | 14 | proof of `A4:propTransfer` | | ON |
| 111 | 1 | "The size tail is inherited..." | no claim (Part II claims no size clause, Note 7) | OFF (cut; it is also misleading) |

### 1.2 Family proposition (`P2:114-427`)

| Lines | # | Block | Role | Mark |
|---|---|---|---|---|
| 114 | 1 | heading | | ON |
| 116 | 1 | "(A definition used for ... Remark 5(c))" | provenance prose | OFF |
| 118-129 | 12 | definition of (FG) | intermediate family through which (FG-0), (FG-H) go | ON (also REMARK-PATH: B2 rem. 4, third bullet, `B2:173-182`) |
| 131-136 | 6 | `A4:propFamily` (a)–(d) | | ON |
| 138-139 | 2 | roadmap | | ON (compress) |
| 141-152 | 12 | Step 1 setup ($O$, $O_\perp$, $t,\ell,v$) | | ON |
| 154-158 | 5 | `A4:lemKernel` statement | single use (A4.1); reused by reference in the (FJ) Step 1 | ON |
| 160-177 | 18 | proof of `A4:lemKernel` (Householder) | | ON |
| 179-185 | 7 | comparison (A4.1) | | ON |
| 187-191 | 5 | Step 2 heading, (A4.2) | | ON |
| 192-198 | 7 | proof of (A4.2) | in-house Stirling bounds | ON (citable, §3) |
| 200-204 | 5 | (A4.3) $\sup f_m$ | used only in `A4:lemDens` | ON |
| 206-212 | 7 | `A4:lemDens` statement | | ON |
| 214-223 | 10 | proof of `A4:lemDens` | | ON |
| 225 | 1 | "This step uses..." | commentary | OFF |
| 227-232 | 6 | Step 3, `A4:lemLow` statement | used in (FG) and (FJ) | ON |
| 234-249 | 16 | proof of `A4:lemLow` | | ON |
| 251-252 | 2 | Step 4 heading | | ON |
| 254-259 | 6 | `A4:lemHoef` statement | | ON |
| 261-269 | 9 | proof of `A4:lemHoef` | textbook Hoeffding | ON (citable, §3) |
| 271-278 | 8 | `A4:lemTail` statement | | ON |
| 280-305 | 26 | proof of `A4:lemTail`, parts (1)–(3) | | ON, except 285, 294, 302 ("This uses...", 3 lines) OFF |
| 307-308 | 2 | "Without the eigenvalue floor..." + import marker | no claim anywhere | OFF |
| 310-322 | 13 | Step 5, optimising $R$, $(C_K,c_K,\gamma)$ | | ON |
| 325-349 | 25 | (b): (FG-0) ⊂ (FG) | | ON; 349 ("conditional mean ... nonlinear") OFF |
| 351-357 | 7 | (c): (FG-H) ⊂ (FG) | | ON; 356-357 "No bound on level probabilities ... levels not used" supports "$\chi$ depends only on $C_0$" in FG-H (half a line is worth keeping) |
| 360-362 | 3 | (FJ) assumptions restated | | ON (compress: FJ is defined at `sections/03_assumptions.tex:277-281`) |
| 364-367 | 4 | FJ Step 1 (Jacobian) | | ON |
| 369-371 | 3 | Step 2 preamble ("only analytic facts used...") | | ON; 1 line is commentary |
| 373-378 | 6 | (2a) a sum of three terms has a bounded density | | ON |
| 380-386 | 7 | (2b) $I_6\le(2\pi)^2M_3$ | | ON |
| 388-394 | 7 | (2c) $\rho_\delta<1$ | | ON |
| 396-400 | 5 | (2d) near the origin | | ON |
| 402-415 | 14 | (2e) density of $(T_n,V_n)$, smoothing + inversion | | ON |
| 417-427 | 11 | FJ Steps 3–5 (already by reference) | | ON |

"This uses..." commentary inside the (FJ) block: `P2:378` (tail), `394`, `400`, `415` (tail), `423`. Together about 4
lines, all OFF.

### 1.3 Remark-path material (`P2:429-731`)

Map from the numbering of `P2` to the paper's remarks in `B2_result_remarks.tex`:

| `P2` | Paper remark | Paper lines |
|---|---|---|
| Rem 1 | rem. 4, first Extensions bullet | B2:167-168 |
| Rem 2 | rem. 1 | B2:129-142 |
| Rem 3 | rem. 2 | B2:148-151 |
| Rem 4 | rem. 5 | B2:184-186 |
| Rem 5(a) | rem. 4, second Extensions bullet | B2:169-172 |
| Rem 5(b) | rem. 4, last sentence of third bullet | B2:180-182 |
| Rem 5(c) | rem. 4, third Extensions bullet | B2:173-180 |

`P2:429-731`:

| Lines | # | Block | Claim it proves (file:line, quote) | Mark |
|---|---|---|---|---|
| 429-439 | 11 | "Why a bounded density is not enough" ($t_3$) | `sections/03_assumptions.tex:285-286`: "A bounded density without bounded support is not enough: a standardised $t_3$ residual is not covered." `B_assumptions.tex:553`: "Not covered ... such as a standardised $t_3$." | REMARK-PATH (weak): "is not covered" is true by definition of FJ. Only "not enough", read as "(K) fails", needs this proof. |
| 442-444 | 3 | intro to the limits | B2:156-162 | REMARK-PATH |
| 446-450 | 5 | (L1) lattice residual | B2:158-159: "It fails for jointly Gaussian candidates with a fixed independent residual on a lattice"; `B_assumptions.tex:555-557` | REMARK-PATH |
| 452-478 | 27 | (L2) sign designs, Odlyzko | B2:159-160: "and for independent sign-valued candidates, at least twice as many as observations, with a fixed independent residual whose fourth moment differs from the normal value $E\tres^{\,4}=3$"; `B_assumptions.tex:557-559` | REMARK-PATH |
| 481 | 1 | heading | | — |
| 483 | 1 | Rem 1 (A9$'$ ⇒ (K)) | B2:167-168: "Under A9$'$ it holds trivially, and Part~II then gives Corollary~\ref{cor:many}(i) without its size clause..." | REMARK-PATH |
| 485-487 (half) | 2 | Rem 2(a), full cap | B2:129-131: "If $\mbar\ge\min\{\abs{\Cc},\lfloor n/2\rfloor\}$, then $\Piw=\Pi$ ... only when $\abs{\Cc}\le c_w\log n$." Also `B_assumptions.tex:533-535` | REMARK-PATH |
| 487-489 | 3 | Rem 2(a), example $p=\bar m_n=2$ with (L1) | no claim anywhere | OFF |
| 491-495 | 5 | (A4.4) bridge inequality | B2:131-132: "$\Pi(B\mid\DnC)\le\Piw(B\mid\DnC)+\Pi(\abs S>\mbar\mid\DnC)$"; `B_assumptions.tex:530-531` | REMARK-PATH (one line; B2 states it itself) |
| 497-498 | 2 | definition of (SZ) | | REMARK-PATH |
| 500-536 | 37 | `A4:lemSZ` ((SZ) for $G_n$) | B2:134: "Such a bound is known under A9$'$"; `B_assumptions.tex:532` | REMARK-PATH; **duplicates Theorem 1's size clause** (finding 3) |
| 538-540 | 3 | "registered form" note | none | OFF |
| 542-550 | 9 | "A second derivation (a cross-check, not the proof)" | none ("is not relied on") | OFF |
| 552-565 | 14 | `A4:lemSZK` ((SZ) under (K)) | B2:134-135: "and for the laws to which the comparison behind Part~II applies"; `B_assumptions.tex:532-533` | REMARK-PATH; the second claim (in probability under Rem 5(b)) is OFF, since no paper text claims it |
| 567-585 | 19 | `A4:propBridge` | B2:132-137: "Part~I reaches $\Pi$ only with a bound on the last term that matches the error level required ... There it returns nothing new"; `B_assumptions.tex:531-532` | REMARK-PATH. It uses the internal $5n^{-4c_HM}$ of `A4_cor2g_part1.tex:628`, not the statement of Part I. |
| 587-589 | 3 | "In probability" + "$M'=\max\{1,c_HM\}$ would not suffice" | none | OFF |
| 591-594 | 4 | (c) "What is known" | restates B2:134-138 | OFF (restatement) |
| 596-597 | 2 | Rem 3 + import marker | B2:148-151 is proved in Part I (`part1`), not here | OFF (a pointer) |
| 599 | 1 | Rem 4 = `A4:propTransfer`(ii) | B2:184-186 | REMARK-PATH (pointer) |
| 601-606 | 6 | Rem 5(a), local departure | B2:169-172: "...the conclusions of Part~II hold on any admissible design."; `B_assumptions.tex:559-560` | REMARK-PATH |
| 608-614 | 7 | Rem 5(b), fourth-moment variant | B2:180-182: "If the bound $\abs v\le C_0$ is replaced by $\sup_nE\tres^{\,4}<\infty$, only a weaker comparison holds: it gives part~(ii), and part~(i) in probability, without the polynomial bound." | REMARK-PATH |
| 616 | 1 | Rem 5(c), wider (FG) | B2:173-180: "The conclusions of Part~II hold." | REMARK-PATH |
| 619 | 1 | heading of the counterexample | | REMARK-PATH |
| 621 | 1 | "The family below contains the example..." | | OFF |
| 623-627 | 5 | Law | DUP of `B_assumptions.tex:476-481` | DUP → cut |
| 629-644 | 16 | `A4:lemHyp` + proof | DUP of `prop:B-R2`(a) and its proof, `B_assumptions.tex:483-488` and `498-506`; the label is never referenced | DUP → cut |
| 646-660 | 15 | `A4:propCounter` statement | DUP of `prop:B-R2`(b),(c), `B_assumptions.tex:489-494`, `511-513`; its own item (c) is OFF | DUP → cut; keep the label on the proof (`B_assumptions.tex:508` cites it) |
| 662-725 | 64 | proof of `prop:B-R2`(b),(c) | `B_assumptions.tex:508` ("The proof is given in Appendix~A"); `03_assumptions.tex:230-232`: "it cannot simply be dropped, since for $A(\vk-1)>\tfrac12$ there are laws that satisfy every other hypothesis ... for which exact selection fails"; B2:141-142 | REMARK-PATH (the exponent $A(v-1)-\tfrac12$ and $n^{3/2}$ are claimed at `B_assumptions.tex:490`, `494`) |
| 727-731 | 5 | "Reading" + import marker G-c | DUP of `B_assumptions.tex:464-470`, `513-514` | OFF/DUP → cut |

---

## 2. In-route audit table

Same route; savings are in tex lines.

### 2.1 Transfer lemma

| Id | Location | What | Proposed action | Save | Risk |
|---|---|---|---|---|---|
| T-not | `P2:17-19`, `85-86`, `315`, `426`; statement `04_main_results.tex:294-299` | $\gamma,\eta$ in the proof vs $\chi,\chi'$ in the statement | Rename $\gamma\to\chi$, $\eta\to\chi'$ throughout (or one clause "$\chi:=\gamma$"). Rename the Gaussian law $\gamma_{n\times m}$ (`P2:174`) to $\mathsf N_{n\times m}$. | 0 | none (clarity gain) |
| T-ref | `P2:22-34` | `A4:lemRef`, 12 lines, 3 uses | Keep as a lemma. Compress the proof into a single sentence listing A1–A7$'$ ("A1 by construction, A2 = A10, A3–A5 and A7$'$(a) concern $P_{x_\Cc}$, A6 is the candidate A6, A7$'$(b) is the candidate A7$'$(b), $f^*=f_0$"). | 4 | none |
| T-meas | `P2:36-79` | `A4:lemMeas`, 44 lines. Item 2 (`P2:54-66`) re-explains that the method runs on the retained columns with $\pret$, which **is already the definition** in `sections/02_model_method.tex:54-131` (eq:standardise, eq:HS, eq:score, all written with $\pret$). Item 4 (`P2:76-78`) is one idea in 3 lines. | Keep the statement (≈6 lines). Proof in ≈10 lines: (1) $H_n$ gives $\bar x,\bar y$, the centred cross-products, $\hat s$, hence $\mathsf R_{\rm ret}$, $\pret$ and the failure set; (2) the posterior of Section 2 (eq:standardise–eq:score; `lem:B-score`(e)) is a function of these; (3) $d_H(f,f_0)$ is measurable in the draw and $(\bar x,\bar y,\hat s)$ by eq:th-dens and `lem:B-scale`(f), Tonelli; $\Psi_2,\Psi_3$ are finite sums of $\pi(S)$; (4) the fixed parameters are common to both experiments. This closes the import markers at `P2:58`, `70`. | 26 | low |
| T-prop | `P2:81-109` | The statement (ii) restates all the Part II(ii) conclusions (5 lines). The proof of (ii) repeats them again. "(in its explicit-constant form)" (`P2:97`) points at nothing extra, since Thm 1 is already explicit. `P2:108` "No expectation rate is claimed" repeats the statement. | Statement (ii): "the conclusions of Part II(ii) hold, and the constants of Thm 2 'Meaning of $\OP$' serve with $\varepsilon'=(\varepsilon/2C_K)^{1/\gamma}$ ...". Proof: keep the (K) step; cite `lem:B-post`(a),(b),(d) once. | 7 | low |
| T-111 | `P2:111` | "The size tail is inherited" | Cut | 1 | none |

### 2.2 Family proposition, Steps 1–5

| Id | Location | What | Proposed action | Save | Risk |
|---|---|---|---|---|---|
| F-def | `P2:116-129` | Provenance sentence (`116`); "The condition is on the projection residual" (`128`) | Cut the provenance sentence and merge 128 into the definition | 2 | none |
| F-road | `P2:138-139` | roadmap | One line | 1 | none |
| F-ker | `P2:141-177` | `A4:lemKernel` is single-use (A4.1, plus the FJ Step 1 by reference). The Householder construction is spelled out (`P2:163-166`, 4 lines). "No condition on $p/n$ is used" (`157`) is commentary. | Inline it as a numbered display inside Step 1 (keep a label for the FJ reference). Replace 163-166 by "let $R_\tau$ be the Householder reflection sending $\tau$ to $\norm\tau e_1$ ($R_\tau=I$ if $\tau=\norm\tau e_1$), measurable in $\tau$". Cut 157. | 8 | low |
| F-gam | `P2:187-204` | (A4.2) proved in-house (7 lines); (A4.3) is a separate display used once | Cite DLMF 5.6.1 for (A4.2) (§3.2), keeping (A4.2) **as displayed** with $e^{-1/2}$ and $8$ so that $C_p,c_g$ do not change. Inline (A4.3) into the proof of `A4:lemDens`. | 9 | low (the citation gives stronger constants; the weakening takes one clause) |
| F-dens | `P2:206-225` | `A4:lemDens` is fine; `225` is commentary | Cut 225; tighten | 3 | none |
| F-low | `P2:234-249` | The proof of $\log(1+u)-u\ge-u^2$ takes 3 lines | Give it in one line (derivative $u(1+2u)/(1+u)$) | 2 | none |
| F-hoef | `P2:254-269` | `A4:lemHoef`, textbook Hoeffding (16 lines) | State it as a 3-line fact citing Hoeffding (1963) (§3.1); drop the proof | 12 | none (exact citation, already in the bib) |
| F-tail | `P2:271-305` | Three "This uses ..." lines (`285`, `294`, `302`). In (2), the tail step "So $\P\{\ldots\}\le2\exp$" is `lem:B-aux-subg`(i) applied to $n^{-1/2}\sum\xi_i$; cite it instead of re-deriving. Thresholds: $n\ge\max\{2(k+1),64(k+1)^2\}$ is just $n\ge64(k+1)^2$. | Cut the 3 lines; cite `lem:B-aux-subg`(i); simplify the threshold | 5 | none |
| F-307 | `P2:307-308` | Floor remark + import marker | Cut (no claim) | 2 | none |
| F-nK | `P2:311` and the statements of the lemmas | $n_K=\max\{k+6,24,64(k+1)^2\}=64(k+1)^2$, since $64(k+1)^2\ge\max\{k+6,24,2(k+1)\}$ for $k\ge0$ | Put one threshold $n\ge64(k+1)^2$ in all of Steps 2–5. Same value of $n_K$. | 1 | none |
| F-fg0 | `P2:325-349` | Item 4 tightens. Notation: $m$, $b_0,b_1$, $L_G$ vs FG-0's $g$, $\mu_0,\mu_1$ (`03_assumptions.tex:250-254`). `349` is commentary. | Align the notation with the paper's FG-0 ($g$, $\mu_0$, $\mu_1$); cut 349 | 3 | none |
| F-fgh | `P2:351-357` | Notation $c(H)$, $d$, $H$ vs FG-H's $g(F)$, $\vartheta$, $F$ (`03_assumptions.tex:263-266`) | Align the notation; keep "the number of levels and the level probabilities are not used" (this supports "$\chi$ depends only on $C_0$") | 1 | none |

### 2.3 (FJ) Fourier bound

| Id | Location | What | Proposed action | Save | Risk |
|---|---|---|---|---|---|
| J-pre | `P2:360-371` | FJ re-stated (3 lines); "only analytic facts used" (1 line) | Refer to FJ in `sec:asm-gen`; name $M_f$, $c_U$, $\Sigma_\xi$ in one line | 3 | none |
| J-2c | `P2:388-394` | $\phi\to0$ at infinity is proved by disjoint balls plus $I_6<\infty$ (3 lines) | **Within the route:** (2a) already shows that $\xi_1+\xi_2+\xi_3$ has an integrable (bounded) density, so the Riemann–Lebesgue lemma gives $\phi^3\to0$, hence $\phi\to0$. Same step and conclusion, the cited lemma states exactly that, and the Lipschitz bound stays for (2d). Orchestrator decides (it is a one-line citation in place of a 3-line in-house sub-argument). | 2 | low |
| J-uses | `P2:378`, `394`, `400`, `415`, `423` | "This uses ..." commentary | Cut | 4 | none |
| J-345 | `P2:417-427` | FJ Steps 3–5 are already by reference; Step 4 re-does two Hoeffding tails | Write Step 5 once for a generic tuple $(C_p,c_g,C_t,c_t,C_{\mathcal W},c_{\mathcal W})$ in §Step 5 and let (FJ) set $C_{\mathcal W}=0$. Step 4 stays (2 lines, citing `A4:lemHoef`). | 3 | none |

**Not a duplicate (checked).** "Steps 3–5 repeated for (FJ)": they are **not** re-proved, only referenced. The real
duplication inside Part II is small; the large savings are measurability (T-meas), the textbook lemmas (F-hoef, F-gam),
Step 1 (F-ker), and the remark/counterexample material.

**Constants (checked).** None of the proposed actions changes $c_t$, so $\chi=\gamma=c_t/(5+c_t)$ is unchanged. $C_p$,
$c_g$, $C_t$, $C_{\mathcal W}$, $c_{\mathcal W}$, $C_K$, $c_K$, $n_K$ keep their values (F-nK only simplifies how $n_K$ is
written). $c_H=\chi'c_H^{\rm ref}$ is untouched. I line-checked Steps 2–5, (b), (c), (2a)–(2e), (L1), (L2), the $t_3$
computation, Rem 5(a),(b) and the counterexample steps (2)–(6); I found **no mathematical error**. Notes:
- $\sqrt{2d}/\sqrt{d-1}\le2$ holds for $d\ge2$.
- $16\cdot640/9=1137.8\le1138$.
- The upper-clip case of Step 5 is covered by $C_t+C_{\mathcal W}$.

### 2.4 Remark-path blocks (compressed, kept)

| Id | Location | What | Proposed action | Save | Risk |
|---|---|---|---|---|---|
| T-SZ | `P2:497-550` | `A4:lemSZ` re-proves the size bound for $G_n$ via an **unported** lemma (`P2:515`). Its "registered form" note and cross-check (`538-550`) are OFF. | Replace it by "By `A4:lemRef` and the size clause of Theorem 1 applied to $G_n$ at $M:=\max\{M_0,M'/c_H\}$: for $n$ with $s_0+C_1M\le CM'\log n$, the event of (SZ) lies in the event of Theorem 1, so (SZ; $C$) holds for every $C\ge1$." Cut 538-550. This closes 7 import markers. **Orchestrator decides** (dedup against Thm 1, charter §3.2; it replaces the in-house proof of a remark). | 44 | low (the Thm 1 statement is signed) |
| T-SZK | `P2:552-565` | `A4:lemSZK`; its second claim (Rem 5(b), in probability) is claimed nowhere | Keep the first claim (5 lines); cut the second claim and the "in probability" paragraph `587-589` | 9 | none |
| T-br | `P2:567-594` | `A4:propBridge` (19 lines) plus "What is known" (4 lines, a restatement of B2:134-138) | Compress `propBridge` to ≈10 lines; cut 591-594 | 13 | low |
| R-23 | `P2:485-489`, `596-599` | The Rem 2(a) example (OFF); Rem 3 pointer with marker (OFF); Rem 4 pointer | Cut the example and Rem 3. Renumber Rem 1–5 to the paper's B2 numbering (§1.3), or label by topic. | 6 | none |
| R-5 | `P2:601-616` | Rem 5(a),(b),(c) | Keep. Tighten (b) by 1 line. | 1 | none |
| C-dup | `P2:619-660`, `727-731` | Law, `A4:lemHyp`, the statement of `A4:propCounter`, and "Reading" duplicate `prop:B-R2` (finding 2) | Header "Proof of Proposition `prop:B-R2`(b),(c)" with `\label{A4:propCounter}` kept on it; first line "Let the law be that of Proposition `prop:B-R2`; by its part (a), $\SzC=\{1\}$, ...". Cut the rest. | 48 | none (`B_assumptions.tex:508` keeps a valid target) |
| C-prf | `P2:662-725` | Proof of the counterexample: notation preamble (4 lines). (2) and (3) use Chebyshev plus union bounds. (4) includes a one-line Mills-ratio proof. (5) cites `\todo`/import markers. | Close the markers by citation: `\todo` 708 → `lem:B-score`(d); 710 (D5) → part1's (D5) item `\Ar{D5}` (`A4_cor2g_part1.tex:128`, itself carrying an open `\todo` at 130, owned by W1-A/B); 712-713 (D1),(D4) → `\Ar{D1}`, `\Ar{D4}` (`part1:114`, `125`). Tighten (2)-(3) by ≈6 lines and (5) by ≈4. | 12 | low |
| L-2 | `P2:452-478` | (L2), 27 lines. Item 1 (equal Gram ⇒ orthogonal $Q$) is standard linear algebra; item 3 (the $2^j$ count) is Odlyzko's lemma, which is in the same paper as the cited theorem; item 5 (enumeration) is 6 lines. | Compress items 1, 3, 5 (keep the argument) | 5 | low |
| t3 | `P2:429-439` | $t_3$ | Keep if "not enough" stays at `03_assumptions.tex:285` (tighten by 2 lines); otherwise see option O6 | 2 | none |

---

## 3. Exact citations (charter §0.3)

### 3.1 `A4:lemHoef` (`P2:254-269`): Hoeffding — EXACT

Reference: W. Hoeffding (1963), *Probability inequalities for sums of bounded random variables*, JASA 58(301), 13–30.
- (a) is inequality **(4.16)**: for $\E Y=0$ and $a\le Y\le b$, $\E e^{hY}\le e^{h^2(b-a)^2/8}$. Same hypotheses, same
  constant. The "in particular $\abs Y\le c$" clause is $b-a=2c$.
- (b) is **Theorem 2**, which requires independence only, $a_i\le X_i\le b_i$:
  $\P\{\bar X-\mu\ge t\}\le\exp\{-2n^2t^2/\sum(b_i-a_i)^2\}$. With $t=\tau/n$ and $b_i-a_i=\ell_Y$ this is
  $e^{-2\tau^2/(n\ell_Y^2)}$, and the factor 2 comes from applying it to $-X$. Exact.
- **Bib:** `Hoeffding1963` is already in `refs.bib:909` (cited in `A6_thm4.tex:16`).
- **Saving:** 12 lines (proof plus lemma wrapper).
- **LATER:** `A6_thm4.tex:460-468` (`A6:lemHoeff`) re-proves the same lemma for finitely-valued $Y$. It can cite the same
  (4.16) (the T-team that owns Thm 4 decides).

### 3.2 (A4.2) Gamma bounds (`P2:188-198`)

- **Robbins (1955), "A remark on Stirling's formula", AMM 62:26–29: NOT exact.** It is stated for integer $n!$, while the
  use has $z=m/2-1$ and $z=d/2-1$, which are half-integers for odd $m$, $d$.
- **NIST DLMF §5.6, eq. 5.6.1: EXACT as a weakening.** It states $1<(2\pi)^{-1/2}x^{1/2-x}e^{x}\Gamma(x)<e^{1/(12x)}$ for
  real $x>0$; Abramowitz–Stegun 6.1.38 states the same. With $\Gamma(z+1)=z\Gamma(z)$ this becomes
  $\sqrt{2\pi}\sqrt z\,z^ze^{-z}\le\Gamma(z+1)\le\sqrt{2\pi}e^{1/(12z)}\sqrt z\,z^ze^{-z}$.
  - Since $\sqrt{2\pi}\ge e^{-1/2}$ and, for $z\ge1$, $\sqrt{2\pi}e^{1/12}\approx2.72\le8$, (A4.2) follows **with its
    constants $e^{-1/2}$ and $8$ unchanged**, so $C_p$ and $c_g$ do not move.
  - Formula verified via the MaRDI DLMF mirror (DLMF:5.6.E1); the DLMF page itself was not opened.
- **Bib:** neither DLMF nor Abramowitz–Stegun is in `refs.bib` (grep). Add one entry.
- **Saving:** 8 lines.

### 3.3 Fourier steps in (FJ)

- **(2b) via Plancherel: NOT the same step.**
  - Plancherel for the bounded integrable density $f_Y$ of $Y=\xi_1+\xi_2+\xi_3$ gives
    $\int\abs{\phi}^6=\int\abs{\phi_Y}^2=(2\pi)^2\int f_Y^2\le(2\pi)^2M_3$: the same conclusion and constant.
  - The in-house step instead uses the symmetrisation $Y-Y'$ and Gaussian smoothing. Citing Plancherel replaces that
    micro-argument, not a step "as done".
  - Source: e.g. Folland, *Real Analysis* (2nd ed., 1999), §8.3, Plancherel theorem; the theorem number (8.29?) is
    unverified. Not in the bib.
  - Saving ≈ 3 lines. → Option O9.
- **(2c) $\phi\to0$ via Riemann–Lebesgue applied to $\phi^3$: EXACT for the step "φ vanishes at infinity".**
  - The input is the integrable density from (2a). Source: e.g. Folland (1999), Thm 8.22(f) (numbering unverified), or
    Durrett (2019), Section 3.3 (in the bib, `refs.bib:892`).
  - Saving 2 lines (row J-2c).
- **(2e) inversion step (integrable ch.f. in $\R^2$ ⇒ bounded continuous density $\le(2\pi)^{-2}\norm{\phi_n}_1$):
  NOT verified as an exact citation.**
  - Durrett (2019) Section 3.3 states it for $\R$. I could not confirm a numbered $\R^k$ statement in Durrett §3.10, and
    the 5th-edition theorem number was not verifiable online.
  - Bhattacharya & Rao (1976), *Normal Approximation and Asymptotic Expansions*, §4, is the likely exact source;
    numbering unverified.
  - The in-house proof (`P2:407-414`) is 8 lines and self-contained. Saving if cited ≈ 6. → Option O9; keep in-house
    unless a verifier confirms an exact $\R^k$ statement.

### 3.4 Other candidates

- **Mills-ratio lower bound (`P2:697`): EXACT, but saves nothing.** R. D. Gordon (1941), Ann. Math. Statist. 12,
  364–366, gives $\frac{x}{1+x^2}\phi(x)\le1-\Phi(x)$ for $x>0$. The in-house proof is a 1-line parenthesis. Citing saves
  about 0.5 line and costs a new bib entry (not in `refs.bib`). Recommendation: keep it in-house.
- **Laurent–Massart.** Already used through `lem:B-aux-chi`(a) (`A0i_cited_proofs.tex:97`; bib `refs.bib:707`) at
  `P2:437` and `P2:681`. Nothing to add.
- **Odlyzko (1988).** Already cited (`P2:457`; `refs.bib:881`, "On subspaces spanned by random selections of ±1
  vectors", JCTA 47(1):124–133). The bib file flags the title as "supplied from memory, must be checked"; it matches my
  recollection.
  - The theorem quoted is Odlyzko's main theorem ($k\le n-10n/\log n$; probability $4\binom k3(3/4)^n+O((7/10)^n)$).
  - The "$2^j$ sign vectors in a $j$-dimensional subspace" fact (item 3) is the classical *Odlyzko lemma* of the same
    paper. Citing it saves 1 line; the lemma number is unverified.

---

## 4. TODO / import markers in `P2`

There are 16 occurrences: 1 macro definition, 14 `\AfourImp` and 1 `\todo`.

| Line | Text | Class | Closure | Block mark |
|---|---|---|---|---|
| 4 | `\providecommand{\AfourImp}[1]{\todo{import: #1}}` | macro | delete once every marker is closed | — |
| 58 | `[P1] thm:T01i, stated for every valid input` | missing cross-ref | Section 2 definition (`02_model_method.tex:54-131`: eq:standardise, eq:HS, eq:score, all in $\pret$) + `lem:B-score`(a),(e) | ON |
| 70 | `PM proof, the scale-reduction lemma L-SCALE §3` | missing cross-ref | `lem:B-scale`(f) (`A0c_tools.tex:141`) and eq:th-dens (`A0a_setting.tex:45`) | ON |
| 308 | `the array of the proposal, §4.2, showing the floor is needed` | provenance | delete with `P2:307-308` | OFF |
| 515 | `L-SIZE-S@1.0, §3.1` | **genuinely missing step** (no ported fixed-design size-tail lemma with (S-hyp) in §A.1; checked `A0*.tex`) | disappears under T-SZ (Thm 1 size clause); otherwise it must be ported from `Theory_work` (L-SIZE-S) | REMARK |
| 538 | `[DIST] Lemma S` | provenance | delete with `P2:538-540` | OFF |
| 543 | `[X] §0` | provenance | delete (cross-check) | OFF |
| 544 | `[D] §6 Steps 0--2, 4` | provenance | delete | OFF |
| 544 | `[X] §4` | provenance | delete | OFF |
| 546 | `[X] §2, §4` | provenance | delete | OFF |
| 547 | `[DIST] size cutoff` | provenance | delete | OFF |
| 596 | `port the cross-reference of the statement of Remark 3 once Part I labels are fixed` | missing cross-ref | delete with Rem 3 (R-23); if kept, point to `part1` (`A4:s2`, `A4:s3`) | OFF |
| 708 | `\todo{port: the determinant lower bound under a floor on λmin}` | missing cross-ref; the proof exists | `lem:B-score`(d) (`A0c_tools.tex`) with $\lambda\ge N/2$ (finding 4) | REMARK |
| 710 | `(D5)` | missing cross-ref | `\Ar{D5}` (`A4_cor2g_part1.tex:128`; note that (D5) itself has an open `\todo` at `part1:130`, owned by W1-A/B) | REMARK |
| 712 | `(D1)` | missing cross-ref | `\Ar{D1}` (`part1:114`) | REMARK |
| 713 | `(D1) and (D4)` | missing cross-ref | `\Ar{D1}`, `\Ar{D4}` (`part1:114`, `125`) | REMARK |
| 730 | `G-c, a6_snr/gauss/COUNTEREXAMPLE_CHECK: decide whether to port or cite` | provenance/decision | delete with "Reading" (C-dup); a second instance is not claimed anywhere | OFF |

By block: ON-PATH 2 (58, 70); REMARK-PATH 5 (515, 708, 710, 712, 713); OFF-PATH 8 (308, 538, 543, 544×2, 546, 547,
596, 730; that is 9 occurrences, since 544 has two); plus the macro. After §2 every marker is closed. The (D5)
dependence is shared with the part 1 workers.

---

## 5. Estimated length after an in-route rewrite

| Group | Lines now | Target | Notes |
|---|---|---|---|
| ON: transfer (`6-110`) | 105 | ≈ 65 | T-ref, T-meas, T-prop, T-not |
| ON: family + (FG) + Steps 1–5 (`114-322`) | 209 | ≈ 155 | F-def … F-nK |
| ON: (FG-0), (FG-H) (`325-357`) | 33 | ≈ 29 | |
| ON: (FJ) (`360-427`) | 68 | ≈ 56 | J-*; inversion kept in-house |
| **ON-PATH total** | **≈ 415** (content; 420 raw minus OFF lines) | **≈ 305** | −27 % |
| REMARK: $t_3$, (L1), (L2) (`429-478`) | 50 | ≈ 43 | |
| REMARK: proofs of the remarks (`481-616`) | ≈ 110 (content, excluding OFF) | ≈ 45 with T-SZ, ≈ 85 without | T-SZ, T-SZK, T-br, R-* |
| REMARK: counterexample proof (`662-725`) | 64 | ≈ 54 | C-prf, plus a 2-line header |
| **REMARK-PATH total** (one "Proofs of the remarks" unit) | **≈ 224** | **≈ 142** (≈ 182 without T-SZ) | |
| OFF-PATH, cut | ≈ 47: `111`, `116`, `225`, `285`, `294`, `302`, `307-308`, the FJ "uses" lines, `487-489`, `538-550`, `587-589`, `591-594`, `596-597`, `621`, `727-731` | 0 | |
| DUP, cut (counterexample vs `prop:B-R2`) | 36 (`623-660`) | 0 | |
| Header/comments | 5 | 2 | |
| **File** | **731** | **≈ 450** (≈ 490 without T-SZ) | −38 % (−33 %) |

---

## 6. Owner OPTIONS (not done; each changes a sub-argument or a claim of the paper)

| # | Option | Saving (on top of §5) | Text elsewhere that must change | Risk / value |
|---|---|---|---|---|
| O1 | Drop the bridge with its exact levels (`A4:propBridge`, and `A4:lemSZK` too). Keep only the one-line inequality (already in B2:131-132) and "the size bound holds under A9$'$ (Cor 2(i)) and under (K) (transfer of Thm 1's size clause)". | ≈ 20 (≈ 60 if T-SZ is not adopted) | B2:132-137: soften "matches the error level required ... returns nothing new" to a qualitative sentence; `B_assumptions.tex:531-533` | Low value: B2 itself says the bridge "returns nothing new". Low risk. |
| O2 | Drop (L2) (sign designs, Odlyzko) | ≈ 22 | B2:159-160, `B_assumptions.tex:557-559`, Plain-English of `b1/COR2G.md` §A ("Limits of Part II" is signed text) | It is the second "limit" of the transfer device; the owner signed it. Medium value. |
| O3 | Drop Rem 5(b), the fourth-moment variant | 7 | B2:180-182 (last sentence of the third bullet) | Small saving; low value |
| O4 | Drop Rem 5(a), the local departure | 6 | B2:169-172, `B_assumptions.tex:559-560` | Small saving; it is a cheap, nice extension, so keep |
| O5 | Move the counterexample proof next to `prop:B-R2` (Appendix B) | 0 lines; one place | `B_assumptions.tex:508` | Structure only |
| O6 | Reword `03_assumptions.tex:285` ("is not enough") to "FJ asks for bounded support; a standardised $t_3$ residual is not covered", then cut the $t_3$ paragraph | 9 | `03_assumptions.tex:285-286` | It loses the fact that (K) fails for $t_3$; that fact is claimed nowhere explicitly |
| O7 | Drop the counterexample entirely | ≈ 54 | `prop:B-R2`(b),(c); `03_assumptions.tex:230-232`; B2:141-142 | **Not recommended**: it is the only justification that R2's bound cannot be dropped |
| O8 | T-SZ, if HQ reads it as "replacing an in-house proof" | — | — | Listed here only as a fallback: if rejected, port L-SIZE-S (marker 515), adding ≈ 25 lines |
| O9 | Cite Plancherel for (2b) and an $\R^k$ inversion theorem for (2e) | ≈ 9 | bib entries (Folland / Bhattacharya–Rao) | Each changes a micro-argument; the inversion theorem number is unverified. Low value. |
| O10 | Define (FG) by reference to the wider family in B2:173-180 | ≈ 8 | B2:173-180 must gain "$\E\tres^2=1$" (implicit in "standardised") and "the law of $(\omega,v)$ may change with $n$" | It moves the ON-PATH definition into a remark: a clarity risk |

---

## 7. Summary (15 lines)

1. `P2` is 731 lines: ≈ 415 ON-PATH, ≈ 224 REMARK-PATH, ≈ 47 OFF-PATH, 36 duplicating Appendix B, and 5 lines of comments.
2. In-route target: ≈ 450 lines (−38 %); ON-PATH ≈ 305 (−27 %), REMARK-PATH ≈ 142.
3. **Biggest cut (48 lines): the counterexample.** The Law, `A4:lemHyp` and the statement of `A4:propCounter`, plus
   "Reading", duplicate `prop:B-R2` in `B_assumptions.tex:475-514`. Keep only the proof, under the label `A4:propCounter`.
4. **Second (44 lines): `A4:lemSZ`.** It re-proves Theorem 1's size clause for $G_n$, through a fixed-design lemma that
   was never ported (`P2:515`); 4 lines from Thm 1 + `A4:lemRef` suffice. The orchestrator decides (dedup vs. owner rule).
5. **ON-PATH savings:** `A4:lemMeas` (−26; the posterior on retained columns is Section 2's definition), Step 1 (−8),
   Gamma bounds (−9), Hoeffding (−12), "This uses…" commentary (−8).
6. **Notation and numbering:** the proof uses $\gamma/\eta$ where the statement has $\chi/\chi'$, and $\gamma$ also
   names a Gaussian law. FG-0/FG-H notation differs from `03_assumptions`. "Remark 1–5" follows `COR2G.md`, not the
   paper's B2 remarks 1–6.
7. **Citations:**
   - Exact: Hoeffding 1963 ((4.16), Thm 2; in the bib); DLMF 5.6.1 / A&S 6.1.38 for (A4.2), reproducing $e^{-1/2}$ and
     $8$ (not in the bib).
   - Not exact: Robbins 1955 (integers only).
   - Riemann–Lebesgue for $\phi\to0$ is exact for that step.
   - Not verified: Plancherel (a different micro-argument) and the $\R^2$ inversion theorem; both are options only.
   - Gordon's Mills ratio is exact but saves nothing.
8. Intermediate constants appear only in `P2`. The route keeps $c_t$, so $\chi=c_t/(5+c_t)$ and $c_H=\chi'c_H^{\rm ref}$
   are unchanged.
9. Of the 16 markers:
   - 9 are OFF-PATH provenance notes, deleted with their blocks.
   - 2 are ON-PATH cross-references: Section 2's equations with `lem:B-score`, and `lem:B-scale`(f) with eq:th-dens.
   - The `\todo` at 708 is `lem:B-score`(d); (D1), (D4), (D5) are part 1's items, and (D5) still has an open `\todo`
     at `part1:130`.
   - Marker 515 is a genuinely missing step, which T-SZ removes.
10. I line-checked Steps 2–5, (FG-0), (FG-H), (FJ) (2a)–(2e), (L1), (L2), $t_3$, Rem 5(a),(b) and the counterexample:
    no mathematical error found.
11. One small simplification: $n_K=\max\{k+6,24,64(k+1)^2\}$ is just $64(k+1)^2$.
12. Owner options: drop the levelled bridge (O1, ≈20), (L2) (O2, ≈22), the fourth-moment variant (O3, 7), or the
    $t_3$ paragraph after rewording `03_assumptions:285` (O6, 9). Dropping the counterexample (O7) is not recommended.
13. `propBridge` uses Part I's internal $5n^{-4c_HM}$ (`part1:628`), not its statement. Any shortening of Part I must
    keep that bound or adjust the bridge.
14. LATER: `A6:lemHoeff` (`A6_thm4.tex:460`) re-proves Hoeffding's lemma, and could cite Hoeffding 1963 (4.16).
15. Nothing was edited except this file; no commit.
