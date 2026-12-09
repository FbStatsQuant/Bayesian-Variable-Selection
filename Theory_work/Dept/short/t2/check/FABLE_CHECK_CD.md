# Independent Fable check, Parts C and D of `THM2_SHORT.md` (F5)

Checker: F5 (Fable; wrote none of the text). Text checked: `Theory_work/Dept/short/t2/THM2_SHORT.md` at commit
e26669cb, lines 386–714 ("short"), against the signed `Theory_work/Dept/t2/THM2.md` lines 432–783 and 271–279
("signed"). Parts A–B (short 122–385) were read for the interfaces only. I did not read `check/FABLE_CHECK_AB.md` or
`check/ASTRA_CPB.md`. No file was edited; no git state was changed.

## 1. Verdict

**PASS WITH FIXES.** Parts C and D are the signed proof, complete and correct as written: 0 ERROR, 0 GAP. One RULE
finding, which sits outside lines 386–714 (§5 and the preamble misdescribe how Lemma C.1(a) is proved), and 6 MINOR
findings (wording, numbering, the table). None changes a statement, an inequality or a constant.

## 2. Findings

| id | severity | short line | signed line | finding | exact fix |
|---|---|---|---|---|---|
| R1 | RULE | 726–728; also 10–12, 140–141, 718 | 918–926 | §5 says "Citations used in the proof: **none** in the main text of §4. One exact citation is offered as an alternative for Lemma C.1(a) (marked there …)". In the frozen text the two tail bounds of Lemma C.1(a) are proved **only** by the citation (l.431–433); nothing is "marked" as an alternative. Lines 10–12 ("every lemma it uses is proved in it") and 140–141 ("Every lemma is proved here. The only facts used without proof are elementary") say the same false thing. HQ's ruling (directive 18, D6; `WRITE_PLAN.md` l.19–20) is that the citation is adopted in the main text; the file must say so. | l.726–728: "**Citations used in the proof: one.** The two tail bounds of Lemma C.1(a) are inequalities (4.3) and (4.4) of Laurent and Massart (2000), *Ann. Statist.* 28, §4.1, p. 1325 (decision D6 of CP-A). No other step of §4 uses a citation." l.11–12: "every lemma it uses is proved in it, except the two chi-square tail bounds of Lemma C.1(a), which are cited". l.140–141: "Every lemma is proved here, except the two tail bounds of Lemma C.1(a) (cited). The only other facts used without proof are elementary and are listed in §5." l.718: delete "the moment generating function and" (the chi-square moment generating function was used only in the signed proof of C.1(a), signed l.477–480; the density is still used in C.1(b)). |
| m1 | MINOR | 431–433 | 477–481 | "inequalities (4.3) and (4.4) of Laurent and Massart …, with $D=d$ and unit weights". (4.3), (4.4) are stated for a chi-square with $D$ degrees of freedom and have no weights; the weights $a_i$ belong to Lemma 1, (4.1), (4.2), of that paper. The mathematics is right. | "…, with $D=d$." (drop "and unit weights"), or "…, that is, Lemma 1 there with $a_i=1$". |
| m2 | MINOR | 445–446 | 494–496 | "This is the integral of Lemmas A.1 and A.2 at dimension $a=N$": Lemma A.2 is stated for the working model only (dimension $n$, shape $a_0$); what is used is Lemma A.1 at $a=N$ and the gamma integral in the **proof** of Lemma A.2 (short l.176). I re-derived (C.2) from these two: the normalisation $(2\pi)^{-N/2}\,b'^{0.51}\Gamma(\nu)/\Gamma(0.51)$ and the exponent $0.51+N/2=\nu$ are right. | "By Lemma A.1 ($a=N$, $\mathsf A=X_{c,S}$, $Y=x$) and the gamma integral in the proof of Lemma A.2 ($\mathfrak a=0.51+N/2=\nu$, $\mathfrak b=b'+Q^c_S(x)/2$), with $Q^c_S(x):=x^\top(I-\mathsf M_S)x$," |
| m3 | MINOR | 141–142; 589–590, 609–610 | 575, 620, 633 | The numbering note lists A.7, B.4, B.5(v) but not that there is no Lemma C.5, C.8, C.9, and that (C.5), (C.6), (C.7) are display tags. Line 609–610 reads "Lemma C.6(a) and (C.6)" in one sentence. | Add to l.141–142: "there is no Lemma C.5, C.8 or C.9 (C.5 is step (a) of Lemma C.6; C.8 is in Lemma C.7(b); C.9 is the first paragraph of the proof of Theorem FD, displays (C.6), (C.7))". Optional: rename the tags (C.6), (C.7) to (C.8), (C.9). |
| m4 | MINOR | 541–542 | 587–588 | "so $(\upsilon_n-1)C_A\log n\le2\log2$ for $n\ge n_0$" uses $\delta_n\le\bar\delta_n$ (l.503) silently; the $n_0$ condition is on $\bar\delta_n$. | Insert "and $\delta_n\le\bar\delta_n$" after "since $\delta_n\le\frac12$". |
| m5 | MINOR | 7 | — | Line 7 says the changes are "listed item by item in `CORRESPONDENCE.md`". That file does not exist at e26669cb. | Assemble it before CP-B (see §5 below for the corrections to the C–D table). |
| m6 | MINOR | `write/PART_CD.md` 344–497 | — | The writer's table: (1) its "new lines" are lines of `PART_CD.md`, not of `THM2_SHORT.md` (add 385); (2) table (i-d) has no row for the onset $n_{C_q+1}$, nor for $n\ge3$, $n\ge2s$; (3) row "Lemma C.6(a), proof … kept" should be "compressed" (the truncation now gives $2^j$ through the $n_0$ condition); (4) row "Lemma C.8(b) → 189–191" should be 189–193 (the Conclusion ends at 193); (5) the Lean column is empty. | See §5. |

Not findings (checked, recorded for the lead):
- The restated lemmas are exactly those of the HQ-signed plan (`CP_A.md` §4.2 l.120, l.127–129; §4.3 l.156–162):
  C.2 stated at $m^\sharp_n$ only; C.4(c) with $N/2\le E_n\le2N$; C.4(d) with $B\ge N/2$ and "$\le8(M+1)/(N\varphi_0^2)\le1$";
  $\Upsilon_n$, $q_n$ with $2^j$; C.7(b) at $L=L_*$. I found no restatement beyond that list.
- The symbol $q_n$ means two things (Lemma B.5, short l.325, 630; Lemma C.6, short l.527, 583). The signed text has
  the same clash (signed l.364, 591). No action under the same-proof rule.
- `CP_A.md` l.120 says $\upsilon_n$ loses its name; the short text keeps it (l.540). Harmless.

## 3. Coverage

"Full" = every statement compared with the signed one (hypotheses, conclusion, constants, quantifiers, index ranges)
and every displayed inequality and arithmetic step re-derived from the short text alone.

| signed item (signed lines) | short lines | checked | result |
|---|---|---|---|
| Setting, classes, (E), (F$_\lambda$), (F$_w$), BM($c$), losses, Borel remark (434–450) | 388–404 | full | as signed; 434–441, 448–450 identical by diff |
| Theorem FD (452–454) | 406–408 | full | identical by diff; both classes, both losses, $2\le p\le n^A$ |
| Contrast coordinates; (C.1) for sets outside $\Omega$ (459–467) | 414–421 | full | as signed ("$b>0$" folded in) |
| Notation $J(S)$, $J'(S)$, $S'$, $\eta_n$, $C_A$, $\tau_j$ (468–470) | 422–424 | full | identical by diff |
| Lemma C.1(a), (b) (472–483) | 426–435 | full, except the paper itself (§6) | statement identical; $2\sqrt{dx}\le d+x$, monotonicity in $d$, (b) and its proof kept; citation states (4.3), (4.4) exactly as I know them |
| Lemma C.2 (485–525) | 437–478 | full | six steps kept; own Chebyshev scale event $\mathcal B_n$ and $\{E'\le2N\}$; no use of $\mathcal G_n$; $n\ge16$; $(8+24M)/(n-1)$; $e^{-N/8}$; $R_{m^\sharp_n}\le n^{-(s_0+2)/2}$; $C_T$ as signed. Re-derived: $E\Delta^2\le(2+6M)/N$; $\mathcal B_n^c\subseteq\{\lvert\Delta\rvert>\frac12\}$; $\rho\le\bar\rho$ (needs $n\ge3$); $\lvert F''\rvert\le5.63N\le6N$; $F\ge-3$; (C.4); $1.957N\le2N$; $\frac1{n-1}\le\frac3{2\sqrt n}$; $e^{-N/8}\le\frac8{\sqrt n}$; $\sum_{\mathcal E}w(\lvert S\rvert)=w(s_0)R_{m^\sharp_n}$ |
| Good event (G1)–(G4) (527–535) | 480–488 | full | identical by diff; the size restriction $\lvert S\rvert\le m^\sharp_n$, $\lvert J'(S)\rvert\le j_0$ in (G4) is there |
| Lemma C.3 (537–547) | 490–500 | full | identical by diff; $2/n+1/n+1/n+1/n$; $C_Ak\log n$; $C_*\log n$ re-derived |
| $\delta_n$, $\delta''_n$, $\rho_n$ (551–555) | 502–503 | full | $\delta_n$ as signed; $\bar\delta_n$ is the signed bound; $C_m$ is that of Lemma A.5(d) (short l.226) |
| Lemma C.4(a)–(d) (557–573) | 505–522 | full | (a), (b) as signed. (c): $E_n\ge\lVert e_c\rVert^2\ge N(1-\delta_n)\ge N/2$; $E_n\le12b_0(M+1)+N+3\sqrt{N\log n}+8(M+1)\le2N$ by the $n_0$ condition. (d): $\frac{8n^3(M+1)}{(n+1)^2N^2\varphi_0^2}\le\frac{8(M+1)}{N\varphi_0^2}\le1$ |
| Lemma C.5 (575–585) | 530, 534–541 | full | inlined as step (a) of C.6; determinant, numerator, denominator as signed; $\frac{\nu n}{(n+1)N}=\frac12(1+\frac{0.02n+1}{n^2-1})$ |
| $\epsilon_n$; Lemma C.6 (587–602) | 524–549 | full | see §4.3 below |
| Lemma C.7(a) (605, 608–610) | 552, 555–557 | full | as signed |
| Lemma C.7(b), C.8(a), (b), (C.5) (606–631, 659–662) | 553–554, 557–578 | full | order Fit, Signal, Noise, Conclusion; both sign cases in Fit; $\frac14$, $\frac18$, $\frac n5$, $\frac1{32}$; $L=L_*$; $n\ge c/(c-L_*)$; result $e\,n^{-2}$ |
| Lemma C.9 (633–645) | 587–596 | full | family bound (C.6) for a collection $\mathcal U$, expectation (C.7); same two cases $\lvert J'\rvert\le j_0$, $\lvert J'\rvert>j_0$; $2^{s_0}-1$ in the argument, $2^{s_0}$ in the display, as signed |
| Threshold $n_0$ (650–657) | 580–583 | full | see §4.3 |
| Proof of Theorem FD: $Z^{\rm(iv)}$ (666–673) | 598–605 | full | (C.6) applied to each $\mathcal U_j$, $j\in J^{\rm samp}$, sum over $j$ with the factor $s_0$: **as signed, no direct sum over the union** |
| Proof of Theorem FD: $Z^{\rm(i)}$ (675–681) | 607–613 | full | (C.6) applied once to all small underfitting models under BM($c$); superset term $e\Upsilon_n$; $n_{\rm FD}:=n_0$ |
| Remarks 549, 647–648, 663–664; recap 683–687 | — | full | cut; explanatory only, no step rests on them |
| Step 1; losses (693–703) | 619–628 | full | word-level diff: no claim dropped |
| Steps 2, 3 (705–721) | 630–643 | full | one step; class membership through B.5 (i)–(iv), (vi); $J_n\subseteq J^{\rm samp}_n(c)$; independence. Cut: one closing clause |
| Step 4, (D.1) (723–735) | 645–656 | full | zero extension off $\mathcal A_n$; maximum over $s_0'\le s$; $C_E$, $n_E$ as signed. Cut: the by-product sentence |
| Step 5 (737–747) | 658–669 | full | Markov argument is (M); index $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$; $n_\beta$ not used; $J_n=\emptyset$ kept. Cut: two closing remarks (approved, `CP_A.md` l.121) |
| Step 6 (749–760) | 671–681 | full | (M) with $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$; 755–760 identical by diff |
| Step 7, Corollary 1 (762–766) | 683–687 | full | identical by diff |
| Lemma A.7 (271–279) | 690–698 | full | identical by diff apart from the prefix "*Note 3.*"; "no predictor dropped" kept; $(p-s_0)(s_0+1)-(2p-1-s_0)=(s_0-1)(p-s_0-1)$ |
| Step 8, notes 3, 5, 7, 8 (769–782) | 700–713 | full | note 5 identical by diff (strict inequalities, every $q\in(0,1)$); note 7 points to (M); note 8 identical |

### The 16 places the writer marked as doubtful (`write/PART_CD.md` l.522–570)

| # | place | my result |
|---|---|---|
| 1 | C.4(c), $N/2\le E_n\le2N$ | Correct. The only uses of the bounds on $E_n$ are C.4(d) at $B=E_n$ (short l.565) and the cap $E_n\le2N$ (l.566); both use exactly $N/2$ and $2N$, in the signed text too (signed l.573, 617). |
| 2 | C.4(d), $B\ge N/2$ | Correct; the signed proof line (signed l.573) already uses only $B\ge N/2$. The two uses: $B=2b+Q^c_S\ge N(1-\delta_n)\ge N/2$ (l.539–540) and $B=E_n$ (l.565). Every signed $\rho_n$ or $e^{\rho_n}$ (signed l.577, 584, 594, 607, 614, 624, 636, 641, 643, 662, 669, 677) now reads 1 or $e$; each is covered by $8(M+1)\le N\varphi_0^2$. |
| 3 | C.6, new $\Upsilon_n$, $q_n$ | Correct; see §4.3. $c_q$, $K_{s_0,j_1}$ and the final bounds $q_n\le\min\{\frac12,c_qr_n\}$, $E_e\Upsilon_n^{>j_1}\le2K_{s_0,j_1}q_n^{j_1+1}$ are unchanged. |
| 4 | $n_0$, condition 8 | Correct reading; see §4.3. |
| 5 | C.7(b) | Correct. The signed C.7(b) is the display at l.568 with 1 for $\rho_n$; the signed C.8(b) is used only at $L=L_*$ in the signed text (signed l.660–661). The explicit link "$V_S/8\ge\frac{L_*}{32}\log n$" (l.577) is the content of the signed C.8(b) statement. |
| 6 | C.2, weights $w$ for $\varpi$; only $m=m^\sharp_n$ | Correct; the normalisation cancels in every ratio. The restriction to $m^\sharp_n$ is in the signed plan (`CP_A.md` l.156); the signed text uses C.2 only there (signed l.671). |
| 7 | C.2, contrast marginals | Correct; wording fix m2. |
| 8 | A.5(d) | Present in the short text (l.222–226) with $R_m$, $m^\sharp_n$, $C_m$, under $1\le s_0\le K$, $p\le n^A$, $A\ge1$: all hold in the class. |
| 9 | C.1(a) by citation | Statement and locator agree with the paper as I know it; not opened (§6). Wording fix m1. Integer $d\ge1$ suffices: uses are $d=N$ (C.2, G1), $d\le k$ (G2), $d=j$ (G3), $d\le s_0$ (G4). |
| 10 | Setting, null event | Correct; it carries signed l.446–447, 464–465, 657. |
| 11 | (M) | Correct; see the Part D rows above. |
| 12 | Step 5 cuts | Correct. The excluded-data-set case with $J_n=\emptyset$ is covered by (M), since (D.1) holds whatever $J_n$ is. "For every tie rule" stays at l.680. |
| 13 | Note 3 "Steps 2–3"; note 7 | Correct. |
| 14 | Family bound, tags (C.6), (C.7) | Correct; see m3 for the numbering note. |
| 15 | Steps 1–4, wording | Word-level diff against the signed text: no index, hypothesis or equality dropped. |
| 16 | Interfaces | Correct; see §4.4. |

## 4. Constants, thresholds and interfaces

### 4.1 The frozen constants, end to end

| constant | where it enters (short lines) | check |
|---|---|---|
| $j_0(k)=\lceil(2A+1)k\rceil+1$ | §1.1 l.42; A7′(a) l.120; B.5(iii) l.335–336 and the size check l.366–367; Setting l.389; (F$_\lambda$) l.394; (G4) l.488 and its count l.498–500; C.4(c) l.508; C.7(b) l.553; split of (C.6) l.592–594; exponent of (C.7) l.596 | $\frac{j_0+1}2\ge s_0(A+\frac12)+1$ holds because $j_0\ge(2A+1)s_0+1$; it gives $n^{As_0}(n+1)^{s_0/2}n^{-(j_0+1)/2}\le2^{s_0/2}n^{-1}$. Unchanged. |
| $C_*(k,A)$ | §1.1 l.43; Setting l.389; (G4) l.488, derived l.499–500; Noise l.575 | $2s_0+3x\le C_*\log n$ re-derived. Unchanged. |
| $c_0(s,A)$, $L_*(s_0,A)$ | §1.1 l.43; B.5(vi) l.339–340; Setting l.389; Step 2–3 l.636; Step 4 l.646; Signal l.573; Noise l.575; Conclusion l.577 | $4C_*$: $N_S\le\frac14\Delta_S$. $32[s_0(A+1)+2]$: $V_S/8\ge(s_0(A+1)+2)\log n$. Strict $c>L_*$: $n\ge c/(c-L_*)$. Unchanged. |
| $C_{\rm sel}=4\sqrt{c_0}$ | §1.1 l.44; B.5(vi) l.378 ($C_\beta>C_{\rm sel}\iff c=C_\beta^2/16>c_0$); Part D l.617; Step 7 l.683 | Unchanged. |
| $C_q$ | §1.1 l.44; B.5 l.325–328, size check l.366–369 | $s_0+j_0\le C_q\log n$ and $s_0+m^\sharp_n\le C_q\log n$ re-derived. Does not enter Part C. Unchanged. |
| $n_{C_q+1}$ | l.45; B.5 l.327–328; Steps 2–3 l.631; Step 4 l.648, (D.1) l.656; Step 5 l.665; Step 6 l.673–674, 680; notes 3, 5, 8 l.704, 706, 713 | Outside $n_E$, as signed. |
| $n_\beta$ | l.55, 120; (D.1) l.656; Step 6 l.671–675, 680; Step 7 l.686 ($n_\beta\le n^*$); note 5 l.706 | Outside $n_E$, as signed; not used in (a) (l.666). |
| $C_E=C^\circ+1$ | l.654; (D.1) l.656; (M) l.658; Step 6 l.681; note 5 l.709 | $C^\circ=\max_{s_0'\le s}C_{\rm FD}(s_0')$. $C_{\rm FD}$ is built from $C_T(s_0,M,\varphi_0)$, 5, $s_0$, $2^{s_0}$, $K_{s_0,0}$, $K_{s_0,j_0}$, $c_q(A,g_0)$, $j_0$: the same expression as in the signed text, since the bounds $q_n\le c_qr_n$ and $E_e\Upsilon_n^{>j_1}\le2K_{s_0,j_1}q_n^{j_1+1}$ are unchanged. **$C_E$ is unchanged.** |
| $n_E=\max\{3,2s,n_B,n^\circ,n_{A,L}\}$ | l.654 | $n^\circ=\max_{s_0'\le s}n_0(s_0',A,M_E,\varphi_0,g_0,c)$. See 4.2: every $n_0$ condition is free of $p$ and of the law. $n_0$ may be **larger** than the signed $n_0$, because the half-bound is now on the larger $q_n$ (accepted in `CP_A.md` l.128–129); $n_E$ is an existence constant. |
| dependence of $C_E$, $n_E$ | l.648, 655 | $C^\circ$, $n^\circ$: $(s,A,M_E,\varphi_0,g_0,c)=(s,A,\bar\kappa,\varphi,c_\psi,C_\beta)$. $n_B$: $(s,A,L)$. $n_{A,L}$: $(A,L)$. Together $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$: **preserved**. In Corollary 1, $C_\beta=C_{\rm sel}(s,A)+1$, so $(s,A,L,c_\psi,\bar\kappa,\varphi)$ (note 8). |
| $c_1=1/576$, $c_2=10^{-5}$ | B.2, B.3, B.5(o) l.330; Step 4 l.653; note 3 l.703 | In my half only through $5n^Ae^{-c_2n/L^4}$. Unchanged. |
| $M_E$, $\varphi_0$, $g_0$, $c=C_\beta^2/16$ | B.5 l.325; Steps 2–3 l.631–636; Step 4 l.646 | Unchanged. |

### 4.2 Thresholds on $n$ in Parts C and D

The $n_0$ list (short l.582–583) and where each condition is used. Each depends only on $(s_0,A,M,\varphi_0,g_0,c)$;
none contains $p$.

| # | condition (short) | signed form | used at (short) | checked |
|---|---|---|---|---|
| 1 | $n\ge16$ | same | C.2 l.467–468; also $n\ge5$ at l.576, $n\ge4$ at l.567 | yes |
| 2 | $N\ge4\log n$ | same | (G1) l.493 | yes |
| 3 | $3\sqrt{\log n/N}\le1$ | same | C.4(a) l.512 | yes |
| 4 | $\bar\delta_n\le\frac12$ | same expression | C.4(b) l.513; l.541 | yes |
| 5 | $N\varphi_0^2\ge1$ | same | C.4(c) l.516 | yes |
| 6 | $(12b_0+8)(M+1)+3\sqrt{N\log n}\le N$ | $\delta''_n\le1$ (the same inequality times $N$) | C.4(c) l.520 | yes |
| 7 | $8(M+1)\le N\varphi_0^2$ | $\rho_n\le1$ | C.4(d) l.522 | yes |
| 8 | $\big(\bar\delta_n+\frac{0.02n+1}{n^2-1}\big)C_A\log n\le\log2$ | $e^{2\epsilon_n}\le4$ with $\epsilon_n$ replaced by its bound | C.6(a) l.541–543 | yes, §4.3 |
| 9 | $q_n\le\frac12$ (new $q_n$) | $q_n\le\frac12$ (signed $q_n$) | C.6(b) l.546, 549 | yes; stronger than the signed condition |
| 10 | $n\ge c/(c-L_*)$ | same | Signal l.573 | yes |
| 11 | $n/5\ge(s_0(A+1)+2)\log n$ | same | Conclusion l.577 | yes |

No step of Part C uses a threshold that is missing from the list. Part D: $n\ge\max\{3,2s,n_B,n_{C_q+1}\}$ (l.631);
$n^\circ$ (l.647–648); $n_{A,L}$ (l.653); $n_E$ (l.654); $n'_\varepsilon$ (l.658–659); $n_\beta$; $n^*$ (l.686): all as signed.

### 4.3 The new $\Upsilon_n$, $q_n$ and the condition that replaces "$e^{2\epsilon_n}\le4$"

Write $\gamma_n:=\frac{0.02n+1}{n^2-1}$. From $\upsilon_n=\frac{1+\gamma_n}{1-\delta_n}$: $\upsilon_n-1=\frac{\delta_n+\gamma_n}{1-\delta_n}\le2(\delta_n+\gamma_n)$,
by $\delta_n\le\frac12$ (condition 4 and $\delta_n\le\bar\delta_n$). With $\delta_n\le\bar\delta_n$ (Lemma A.5(d), which uses $p\le n^A$) and
condition 8: $(\upsilon_n-1)C_A\log n\le2(\bar\delta_n+\gamma_n)C_A\log n\le2\log2$. In the signed notation
$\epsilon_n=(\upsilon_n-1)C_A\log n/2$, so this is $\epsilon_n\le\log2$, that is $e^{2\epsilon_n}\le4$: **exactly the signed condition**, with
the signed bound of $\epsilon_n$ (signed l.587–588) written out. It is uniform in $p\le n^A$: $\bar\delta_n$ depends on
$(s_0,A,n)$ only, $\gamma_n$ on $n$, $C_A$ on $A$. What the proof uses (l.543): on (G3), $\chi^2_J\le C_Aj\log n$, so
$\frac{\upsilon_n-1}2\chi^2_J\le j\log2$ and $e^{\upsilon_n\chi^2_J/2}\le2^je^{\chi^2_J/2}$; with the determinant factor this is
$e\,a_Je^{\chi^2_J/2}$, $a_J=\frac{w(s_0+j)}{w(s_0)}\big[\frac{4(1+1/g_0)}{n+1}\big]^{j/2}$. Correct.

Part (b): $q_n^2=c_q^2r_n^2\frac n{n+1}\le c_q^2r_n^2$ with no further condition; $q_n\le\frac12$ is condition 9, on the new
$q_n$, which depends on $(A,g_0,n)$ only. By Lemma C.1(b) and Lemma A.5(c),
$\sum_{\lvert J\rvert=j}a_J(eC_A\log n)^{j/2}\le2(j+1)^{s_0}2^{-j}(4q_n^2)^{j/2}=2(j+1)^{s_0}q_n^j$. Correct. The new $\Upsilon_n$ is the
signed one with $2^j$ for $e^{j\epsilon_n}$, so it is at least the signed one; every later display ((C.6), (C.7), the two
bounds in the proof of Theorem FD) has the signed form.

### 4.4 Interfaces with Parts A–B and §1–§2

Every item cited from lines 386–714 exists in the short text and says what is used:
Lemma A.1 (general dimension $a$; minimum formula, l.156–160); Lemma A.2 and the gamma integral in its proof
(l.170–180); Lemma A.3(i), (ii) (l.185–187); Lemma A.4(b), (c) (needs $k\ge1$: met), (d), (e) in its three forms
(l.196–202); Lemma A.5 opening ratio, (a), (c), (d) with $R_m$, $m^\sharp_n$, $C_m$ (l.218–226); Lemma A.6(1), (2), (3)
with the extension by zero (l.239–244); Lemma B.5 (o), (i), (ii), (iii), (iv), (vi), (vii), with $q_n$, $n_B$,
$(M_E,\varphi_0,g_0,c)$ and the sentence on A4, A5 at $n\ge\max\{3,2s,n_B,n_{C_q+1}\}$ (l.323–344). Nothing in my half
cites B.4, B.5(v) or a "§8". "Lemma B.5 gives (o)–(vii)" (l.632) is a range without (v): consistent with l.142.
Lemma A.7 is stated and proved at l.690–698 and used at l.701, 705. §1–§2: the loss convention (l.39–41) at
l.628; "Meaning of $O_P$" (l.64–67) at l.658–666, 674; A1 at l.619–620, 642; A3 at l.635; A7′(b) at l.671.
§3 (l.131–135) names "Steps 1, 3, 4": Step 3 is now inside "Steps 2–3"; consistent.

### 4.5 Boundary cases (signed §6.3)

- $p=s_0$: every sum over $J\subseteq[p]\setminus S_0$ is empty; $\Upsilon_n=0$; $w(s_0+j)$ is only formed for existing $J$. Covered.
- $s_0=K$: (C.1) and Lemma C.6(a) hold for sets inside $\Omega$ or not (l.420, 530); Lemma C.7(a) for $S'$ outside $\Omega$;
  posterior masses only for sets in $\Omega$ (l.587, 599, 608). Covered. Lemma A.7 does not apply (l.705).
- $m^\sharp_n+s_0>p$: sets are subsets of $[p]$ ((G2) l.486); (F$_w$) through B.5(iv). Covered.
- Constant predictor; constant response: outside $\mathcal A_n$ (charged $P(\mathcal A_n^c)$, loss 1, l.628, 651); null on
  $\mathcal A_n$ (l.400–401, 639). Covered.
- $s_0$ changing with $n$: maxima over $s_0'\le s$ (l.645–647), "at the support size $s_0(n)$" (l.652). Covered.
- $J_n=\emptyset$ (l.668–669); $J^{\rm samp}=\emptyset$ (l.598). Covered.
- Rows $n<n_\beta$: (b) is claimed along $n\ge n_\beta$ only; (a) does not use $n_\beta$ (l.666). Covered.

## 5. The correspondence table (`write/PART_CD.md` l.338–497)

- **Rows.** Every signed item of lines 432–783 and 271–279 has a row in (i-a), including the four cut remarks, the
  recap, the duplicate at 656–657 and the cut sentences of Steps 3, 4, 5. No signed item is missing.
- **Line ranges.** `PART_CD.md` l.1–328 is identical to `THM2_SHORT.md` l.386–713 (checked by diff). All "new lines"
  in (i-a)–(i-d) are `PART_CD.md` lines: **add 385** in `CORRESPONDENCE.md`. With that shift I checked all 64 rows of
  (i-a) and all rows of (i-b), (i-d): the signed ranges and the new ranges are right, with one exception: row
  "Lemma C.8(b)", new 189–191, should be 189–193.
- **Kinds.** True as stated, with one exception: "Lemma C.6(a), proof: kept" should be "compressed". The rows marked
  "kept, verbatim" that I compared by diff are verbatim (Setting 434–441; 448–450; Theorem FD; notation 468–470;
  C.1 statement; scale event; denominator; good event; C.3; losses; Step 7; note 5; note 8; A.7 apart from the prefix).
- **Events (i-b).** All twelve are listed with the signed probability; none changes. Complete for my half.
- **Thresholds (i-c), (i-d).** The eleven $n_0$ conditions are listed, old form and new form, correctly. Missing in
  (i-d): a row for **$n_{C_q+1}$** (signed l.706, 726, 734, 739, 751–752, 759, 773, 775, 782; short l.631, 648, 656,
  665, 673–674, 680, 704, 706, 713; unchanged) and for $n\ge3$, $n\ge2s$ (signed l.706; short l.631; unchanged).
  The row for $n_\beta$ lists two uses; the others are short l.656, 674, 680, 706.
- **Lean column.** Empty in all four tables. HQ's ruling 4.3 asks for the Lean declaration in each row at CP-B; it
  has to be merged from `check/LEAN_DECLS.md`, which I did not check.

## 6. What I could not check

1. **The Laurent–Massart paper itself.** I had no access to it. From memory: Laurent and Massart (2000), *Ann.
   Statist.* 28, Lemma 1 with (4.1), (4.2), followed by the chi-square form (4.3)
   $P(U-D\ge2\sqrt{Dx}+2x)\le e^{-x}$ and (4.4) $P(D-U\ge2\sqrt{Dx})\le e^{-x}$ for every $x>0$, on p. 1325. The short
   text states exactly these. The section number and page are not verified by me.
2. **Lean.** No declaration was compared with the text.
3. **`CORRESPONDENCE.md`.** It does not exist at the frozen commit; I checked the writer's table instead.
4. **Parts A and B.** I read the statements my half cites and re-derived the two size checks of B.5 that feed $C_q$;
   I did not check their proofs (F4's half).
5. **The tex port and the manuscript.** Not read.

## 7. Re-check of v1.1 (98db3b49)

Text: `THM2_SHORT.md` at commit 98db3b49 (the working tree is identical to it). My half is now lines 392–725; §5
starts at 726. Line numbers below are those of v1.1. Signed = `Theory_work/Dept/t2/THM2.md`.

**Final verdict for Parts C and D on v1.1: PASS.** No objection. 0 ERROR, 0 RULE, 0 GAP, 0 MINOR open in the text.

### 7.1 Lemma C.6, back to the signed form (l.530–557 against signed l.575–602)

| passage (v1.1) | signed | result |
|---|---|---|
| $\upsilon_n$, $\epsilon_n$ (l.530–532) | 577, 587–588 | Same definitions. The domain "for $n$ with $\bar\delta_n\le\frac12$" makes $1-\delta_n\ge\frac12$, so $\upsilon_n\ge1$ is defined and $\upsilon_n-1=\frac{\delta_n+\gamma_n}{1-\delta_n}\le2(\delta_n+\gamma_n)$, $\gamma_n=\frac{0.02n+1}{n^2-1}$. The bound of $\epsilon_n$ is $(\bar\delta_n+\gamma_n)C_A\log n$: it depends on $(s_0,A,n)$ only and tends to 0. No circularity with the $n_0$ list, which uses this bound. |
| statement (l.534–539) | 590–595 | $\Xi_j$, $\Upsilon_n$ (with $e^{j\epsilon_n}$), $q_n$ (with the factor $\frac14e^{2\epsilon_n}$), $K_{s_0,j_1}$, $c_q$, (a), (b): the signed statement, with $e$ for $e^{\rho_n}$ in (a) (covered by $8(M+1)\le N\varphi_0^2$, Lemma C.4(d)). Title "superset sums" as signed. The clause on the two meanings of $q_n$ is a remark on notation only. |
| proof of (a) (l.541–553) | 578–585, 597–598 | The signed proof of Lemma C.5 (determinant, numerator, denominator), ending in its display with $+1$ for $+\rho_n$ (l.550), then the signed truncation: for $\chi^2_J\le\tau_j$, $(\upsilon_n-1)\tau_j/2=j\epsilon_n$, so $e^{\upsilon_n\chi^2_J/2}\le e^{\chi^2_J/2}e^{j\epsilon_n}$; sum over $j_1<\lvert J\rvert\le m^\sharp_n$. Correct. $\frac{\nu n}{(n+1)N(1-\delta_n)}=\frac{\upsilon_n}2$ re-derived. |
| proof of (b) (l.554–557) | 599–602 | $q_n^2=c_q^2r_n^2\cdot\frac n{n+1}\cdot\frac{e^{2\epsilon_n}}4\le c_q^2r_n^2$ once $e^{2\epsilon_n}\le4$. Expectation: each term is at most its weight times $(eC_A\log n)^{j/2}$ (Lemma C.1(b)); by Lemma A.5(c) the terms with $\lvert J\rvert=j$ sum to at most $2(j+1)^{s_0}2^{-j}\big[\frac{(1+1/g_0)e^{2\epsilon_n}eC_A\log n}{n+1}\big]^{j/2}=2(j+1)^{s_0}2^{-j}(4q_n^2)^{j/2}=2(j+1)^{s_0}q_n^j$; then $\sum_{j>j_1}2(j+1)^{s_0}q_n^j\le2K_{s_0,j_1}q_n^{j_1+1}$ as $q_n\le\frac12$. Correct; word for word the signed argument. |

### 7.2 The $n_0$ list (l.589–593 against signed l.650–654)

| v1.1 | signed | relation |
|---|---|---|
| $n\ge16$; $N\ge4\log n$; $3\sqrt{\log n/N}\le1$; $N\varphi_0^2\ge1$; $n\ge c/(c-L_*)$; $n/5\ge(s_0(A+1)+2)\log n$ | the same | identical |
| $\bar\delta_n\le\frac12$ | $3\sqrt{\log n/N}+C_AC_m(\log n)^2/N\le\frac12$ | identical (the expression is named, l.509) |
| $(12b_0+8)(M+1)+3\sqrt{N\log n}\le N$ | $\delta''_n\le1$ | equivalent: the signed inequality times $N$ |
| $8(M+1)\le N\varphi_0^2$ | $\rho_n\le1$ | equivalent: the signed inequality times $N\varphi_0^2$ |
| $e^{2\epsilon_n}\le4$ and $q_n\le\frac12$ (with $\epsilon_n$ replaced by its bound in $(s_0,A)$ and $n$) | the same words | identical |

Every condition is the signed one or exactly equivalent to it; **none is stronger, none is weaker, none is missing.**
So $n_0$, hence $n_{\rm FD}$, $n^\circ$ and $n_E$, are now the signed ones. This supersedes the remark in §4.1 above
that $n_0$ might be larger. $C_{\rm FD}$, $C^\circ$, $C_E$ were already the signed ones.

### 7.3 The other changes in my half

| lines (v1.1) | change | result |
|---|---|---|
| 432, 434, 438–439 | Lemma C.1 for an integer $d$; "with $D=d$" | correct; my m1 is closed |
| 451–452 | density step of C.2 by Lemma A.1 and the gamma integral in the proof of Lemma A.2 | correct; my m2 is closed; (C.2) unchanged |
| 468 | $\theta^{*\top}_{S_0}(G_{S_0}+I)\theta^*_{S_0}$ | correct: it equals $\lVert\mu\rVert^2+\lVert\theta^*\rVert^2$; $\rho$ unchanged |
| 536–537 | clause on $q_n$ | notation only |
| 597, 602–603 | "On $\mathcal G_n$, (C.6) holds; unconditionally, (C.7) holds"; "at most $1+\sum_{j=1}^{m^\sharp_n}\Xi_j\le1+e\,\Upsilon_n$" | correct: (C.7) is an expectation bound and needs only $n\ge n_0$; the "at most" covers a family with no member with $J'=\emptyset$. Displays (C.6), (C.7) unchanged |
| 632–635 | Step 1: the rescaling preserves A1–A6, A7′(a) and the truth of A7′(b) at each index | correct ($b_j$, $S_0$, the law of $x$ and the ratio $\operatorname{Var}(x^\top\beta^*)/\sigma_*^2$ do not change); same content as signed l.697–700 |
| 642 | "(o), (i)–(iv), (vi), (vii)" | correct |
| 679 | "The maximum of an empty family of these $[0,1]$-valued losses is taken to be 0." | a convention for $\max_{j\in J_n}$ when $J_n=\emptyset$; the signed text does not state it. It is consistent with (M): the failure event is then the excluded data sets, inside the failure event of $Z^{(a)}_n$. No objection |
| 714–716, 719–720 | notes 3 and 5: "Under (b), for $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$" | correct: the upper bound of (D.1) for $Z^{(b)}_n$ needs (b) and these indices |
| 728–739 (§5); 8–9, 12–13, 143–147 | one citation declared; chi-square moment generating function removed; numbering note | my R1, m3 are closed |

My m4 no longer applies (the sentence is gone with the $2^j$ form). m5, m6 concern `CORRESPONDENCE.md`, not this file.

### 7.4 No other line changed

`git diff e26669cb 98db3b49 -- Theory_work/Dept/short/t2/THM2_SHORT.md`: inside lines 392–725 of v1.1 the changed
lines are exactly 432, 434, 438–439, 451–452, 468, 530–538, 541–542, 548–556, 591–592, 597, 602–603, 632–635, 642,
679, 714–716, 719–720. Each is in the lead's list. Outside my half: 8–9, 12–13, 15–17, 134, 143–147, 208, 368 and
§5 (728–739); l.208 and l.368 are F4's.

### 7.5 What still differs from the signed proof in my half

Thresholds: nothing. Events and their probabilities: nothing. Constants: nothing. The remaining differences are
those of the HQ-signed plan and none changes a value: Lemma C.2 stated at $m^\sharp_n$ only; Lemma C.4(c) states
$N/2\le E_n\le2N$ and C.4(d) states "$B\ge N/2$ gives $\le8(M+1)/(N\varphi_0^2)\le1$" (the consequences of the same
$n_0$ conditions that the signed proof uses); $e$ and $+1$ stand for $e^{\rho_n}$ and $+\rho_n$; Lemma C.5 is step (a)
of the proof of C.6; C.7(b), C.8 and (C.5) are one lemma at $L=L_*$; Lemma C.9 is the first paragraph of the proof of
Theorem FD; C.1(a) is cited; (M) is written once; one convention sentence at l.679.

Not re-checked: the Laurent–Massart paper itself, Lean, `CORRESPONDENCE.md`, Parts A–B (as in §6).
