# R1 gating review

**PASS-WITH-FIXES.** The fixed-design lemma and its application in Theorem 1 pass the mathematical review. The old paper witnesses also suffice. Correct the splice instructions and preserve the definitions used by the surviving design lemma before integrating the draft. The remaining findings concern the handoff and exposition.

Independent non-author review of the four blocks against manuscript commit `f84be884` and the 78-line R0 frame. I checked the composite proof in memory and compared the frozen manuscript files and Lean tree with the base. Lean re-verification is pending.

## Pass 1 — correctness

| Draft lines | Check |
|---|---|
| R1_core.tex:36–73 | The three strict clauses defining $\mathcal U_t$, the ceiling in $j_t$, the range $M_X\log n\le t\le\sqrt n$, and the exceptional probability agree with the base lemma at lines 111–120. Increasing $C_X$ shrinks the bad set. $A\ge1$ gives $M_X\ge2\bar s$, and $n\ge10^8$ gives $u=\sqrt{t/n}\le1/100$. All four onset conditions hold eventually. Their left-to-right ratios tend to zero and each condition becomes at least as restrictive as $\bar s$ increases. |
| R1_core.tex:75–91 | $\mathcal G$ is a closed set of contrast responses. At level $2t$, (N1) costs $2e^{-2t}$ and the union in (N2) costs at most $e^{-2t}\sum_{k\ge1}e^{-k}$. The scale condition is largest at the allowed endpoint $2\sqrt n$ and the largest true size $\bar s$. Subtracting the projected energy leaves $d_T=N-\mathrm{rank}(P_T)\ge n/2$. The relative residual error is bounded by $u(4\sqrt2+2C'_wn^{-1/4}\log n)<10u$. Only the rank upper bound is used on $S\cup S_0$, whose size may exceed $q$. |
| R0_frame_tight.tex:12–23, 31–40, 55–77 and R1_core.tex:93–103 | Evaluating the slab minimum at the true coefficient bounds $Q^c_{S_0}(x)$ by $\lVert x-\mu_c\rVert^2+\rho$ at every $x$, including zero. In the evidence ratio, $N/2+h_0=\nu$ and the Gamma lower bound leaves $\nu^{-1/2}$. On $\mathcal G$ the inverse-gamma comparisons give one $\kappa$ in the numerator and one in the reciprocal denominator. $S_0\in\Omega$ by hypothesis. The draw indicator is Borel and independent of $x$ at fixed design. The dominating kernel $K_{b_-,S}$ is fixed, so Tonelli integrates the likelihood over $\mathcal G$ to $Q_{S,\theta,v}(\mathcal G)$. The posterior is used only at nonzero responses there. |
| R1_core.tex:99–119, 136–144 | First remove $k>q$, at cost at most $2^{-q}$ if $q<p$ and zero if $q\ge p$. At fixed remaining $S$, remove $\lvert v-1\rvert>50u$. Its complement lies in $[1/2,3/2]$, and $C_X\ge50$ rules out the variance clause there. The alternatives $k>s_0+j_t$ and $k\le s_0+j_t$ exhaust the remaining draws. Only the latter requires a large mean error. Each fixed $S$ pays for at most two integrals. |
| R1_core.tex:109–116 | Under each alternative, the squared residual divided by $v$ has law $\chi^2_d$, $d=d_T$. For $v>1+50u$, $(1+10u)/(1+50u)\le1-20u$ and $2\sqrt{8td}\le20ud$ since $d\ge n/2$. For $v<1-50u$, $(1-10u)/(1-50u)\ge1+40u$ with positive denominator, and $2\sqrt{8td}+16t\le(8u+32u^2)d\le40ud$. Each one-sided tail costs $e^{-8t}$ at every fixed $\theta,v$ in its domain. |
| R1_core.tex:121–134 | Here $0<k\le q$. At fixed $v$ the mixture over all $\theta$ is valid because size alone includes these draws. The Gram floor gives rank $k$. The projected covariance eigenvalues are $v(1+n\lambda_i/(1+\lambda_i))\ge c_Dn/2$ on the column space. The density bound times the volume of the ball centred at $P_S\mu_c$ gives $(R^2/(c_Dn))^{k/2}/\Gamma(k/2+1)$. Now $k\log n>32t$ implies $R^2\le(3A+6)k\log n$. The Gamma inequality in the proof of A2:chisq(b) and $C_m\log n\le\sqrt n$ give $n^{-k/4}<e^{-8t}$ uniformly in $v\in[1/2,3/2]$. Integrating the restricted inverse-gamma probability preserves the bound. |
| R1_core.tex:136–154 | $\lvert T\rvert\log n\le(2\bar s+1)\log n+32t\le35t$, so (N2) gives projected noise energy at most $Ht$. The mean-error direction exists by the strict mean clause. Its scalar Gaussian law has mean exceeding $(\sqrt H+\sqrt{32})\sqrt t$ and variance $v\le3/2$. The lower tail costs at most $e^{-32t/(2v)}\le e^{-8t}$. The prior weights sum to at most two, giving $5e^{-8t}$ before the evidence factor. The draft allows $\mathsf D_n\le e^{4t}$, sufficient for Markov because $3e^{-2t}+5e^{-7t/2}\le2e^{-t/2}$ for $t\ge16$. |

**Boundary cases.** At $s_0=0$, the empty model supplies the evidence, $\mu=\theta^*=0$, and its determinant is one. If $S=T=\emptyset$, the variance test has $d=N$ and the strict mean alternative is empty. For $q=p$ the large-model contribution vanishes. When $K$ binds, all posterior sums are over $\Omega$ and extending a weight sum to all $k\le p$ only increases it. The projection onto $S\cup S_0$ is defined even if this union is outside $\Omega$.

**Theorem 1 and Corollary 2(i), R1_core.tex:159–197.** Step 0 gives $M_X\log n\le t=M\log n/C_\star^2\le\sqrt n$. One may choose $C_w=C_qC_\star^2+1$ before fixing $n_X$. Then $q_n(M)\le C_wt$ and, when $q_n(M)<p$, $q_n(M)\log2\ge C_q(\log2)t\ge8t$. Step 1 preserves the failure convention and truth support. Step 2 gives retention, (E), (F), $s_0\le\min(q_n(M),K)$, and the design isometry. Step 3 therefore integrates the fixed-design conclusion over the same measurable design event.

In Step 4 the precise bound is $|\mathrm{supp}\,u|\le\min(p,2s+j_t)\le q_n(M)$. On the uncapped branch $2s+33t/\log n\le(2s+1)M\le C_qM\le q_n(M)$. On the capped branch the support bound follows from $p$ directly. For instance at $p=2$ the uncapped expression can exceed $p$. The isometry thus applies in either case. The Hellinger bound costs $(C_X^2+1+C_X/2)t/n=\epsilon_n^2$ with the clean witness, and $j_t\le33t/\log n=C_1M$. Step 5 spends $3n^{-2c_HM}$ on noise and $5n^Ae^{-c_2n/L^4}$ on design failure, each at most $\tfrac12n^{-c_HM}$ by the retained onset. Corollary 2(i) applies the same theorem to the candidate law.

**Frozen constants and onsets.** The box and its labels survive. $C_\star\ge1$, $M_{0\star}\ge16$, $c_H=1/(4C_\star^2)$ and $C_1=33/C_\star^2$ give $C_1/c_H=132$, $C_1\le33$, $C_1M\ge528$ and $c_HM\ge4$. The clean $C_X,C_\star,C_1$ depend only on $A$. No new condition on $n_X$ depends on $t$ or $M$. The only level-specific inputs to $n_0(M)$ are $n_{C_qM+1}$ and the onset for $M\log n\le\sqrt n$, as required by frozen remark 2. The draft assigns no numerical witness in a frozen statement or remark. The frozen files and Lean statements agree with the base.

**Absorption, CSTAR.md:12–46.** Expansion gives $4(71+C_{X,3}+32C_{X,4})=4760A+5584$. Since $H=105A+181$, the requirement is $C_X^\circ\le2H+64=210A+426\le4760A+5584\le C_X^{\rm old}$. The old $C_\star^2$ has the additional positive $C_T$. For the level witness, the constant log term in line 38 is $4.668913\ldots$ before adding $0.03$. Using $\log(1+\mathsf B)\le\mathsf B\le\bar{\mathsf B}$ and $\bar\rho=\bar{\mathsf B}$ at the theorem parameters gives $\tfrac12\log C_{X,8}^{\rm new}\le2.70+0.70\bar s+0.52\bar{\mathsf B}$. A direct check is

$$
M_X^{\rm old}\ \ge\ \tfrac12(16+\log C_{X,8}^{\rm old})
\ \ge\ 8.69+1.31\bar s+0.75\bar{\mathsf B}
\ >\ 2.70+0.70\bar s+0.52\bar{\mathsf B}.
$$

The other two terms in the new maximum already occur in the old one. This proves absorption of the old paper $M_X$ and, with the old $C_\star$, of $M_0$.

## Pass 2 — findings and exact replacements

1. **Required for integration — R1_core.tex:13–24.** Several inclusive ranges would cut through retained text, including the last line defining $n_R$ and the first line of the Hellinger distance paragraph. The fallback itself declares a different base. Replace lines 13–24 with

   ~~~tex
   % Choose either the R1 blocks below or the fallback. The fallback ranges are against a504edfa;
   % rebase them by content before applying that draft to f84be884 or a later manuscript.
   % The following inclusive ranges are against f84be884:A1_thm1.tex.
   % A: replace 31-328.
   % B: replace 332-341 and 355-360. Keep the entire box and threshold, lines 342-353.
   % C: on line 378 keep the opening through "$n\ge n_0^{\rm A}\ge n_{0\star}$." Replace
   %    the remainder of 378 and all of 379 with the new Step 0 text. Replace 408-410 (D2-D3)
   %    and 414-415 (after the list). Keep 411-413 (D4 and the end of the list).
   % D: replace 468-473, the Support paragraph, ending before Distance.
   % A reuses eq:B-aux-CX and eq:B-aux-nX for the new constants and onset. It removes the old
   % sandwich, C_{X,1} through C_{X,7}, the old events and model classes from this subsection.
   ~~~

2. **Required if R1 lands before R3 — R1_core.tex:25–28 and R1_NOTES.md:54–57.** Keeping only the cutoff display would remove the explicit definition of (ND) while `lem:B-des`(v) still asserts it. Its (iv) also names (C). Commit 1b moved the old estimate (g) into the proof and subsequent cutoff paragraph. Replace the landing instruction after the ridge-citation condition in both places with the following text (prefix the TeX header lines with `%`).

   > While the design lemma retains (iv)'s (C) and (v)'s (ND), preserve their definitions and notation-table target. For a staged landing, move the complete definition `def:B-fd` (base A1 lines 42–57, including `eq:B-mnt`) to the fixed-design or design setting, retaining each label once. Keep the cutoff while the design proof or the opening of A.3 cites it. When R3 removes the remaining uses, remove the obsolete clauses and update the affected table rows in the same change. Keep the separate Pod 1 redirects for `lem:B-aux-ridge`.

3. **Handoff clarification — R1_NOTES.md:101–108.** The current Lean interfaces return existential constants. Placing $C_w$ before an opaque existential $C_\star$ would conceal the independence used to choose $C_w=C_qC_\star^2+1$. Append the following to item 10.

   > In the new interface choose the explicit $C_X$ (respectively $C_\star$) and $M_X$ before quantifying over $C_w\ge1$, then choose $n_X(C_w)$. Quantify $q$ with the design and level, and include or derive $s_0\le\min(q,K)$. This order permits the theorem to instantiate $C_w=C_qC_\star^2+1$.

4. **Minor — CSTAR.md:5, 17, 48.** A strictly larger onset is unnecessary whenever the old onset already covers the new conditions. The illustrative old $C_X$ also depends on $c_\psi$ through $\bar{\mathsf B}$, even with bounded $\bar\kappa$. At line 5 replace “must grow” with “may need to grow”. At line 48 replace the bold lead with “**A sufficient onset for R1.**” At line 17 replace “At $A=1$ and moderate $\bar\kappa$” with “At $A=1$ and $\bar\kappa=c_\psi=1$”.

5. **Minor — R1_core.tex:99–105.** The printed proof starts numbering at (b). Give the prior-tail case its referenced label. Replace “With Lemma~\ref{A0t:weights}(a) this gives” with “For (a), the models with $\abs S>q$, use $\mathsf I_S\le1$. Lemma~\ref{A0t:weights}(a) then gives”.

## Applied (lead theorist, 2026-12-09)

All five findings are applied in `draft/R1_core.tex`, `draft/R1_NOTES.md`, `draft/CSTAR.md`; nothing in `Manuscript/`
or `Lean/` was edited. The blocks were re-anchored on the current HEAD (commit 1b, 7c63018d), where every number in
`A1_thm1.tex` is one lower than at f84be884.

| # | Finding | What was done |
|---|---|---|
| 1 | Splice ranges cut through retained text; fallback has another base | Header of `R1_core.tex` rewritten with the reviewer's text, renumbered for 7c63018d: A 30–327; B 331–340 and 354–359 (box and threshold 341–352 kept); C remainder of 377 and all of 378, then 407–409 and 413–414 (410–412 kept); D 467–472. Each boundary was checked against the blob. The fallback note says its ranges are against a504edfa |
| 2 | (C), (ND), $m_n(t)$ must stay defined while `lem:B-des` names them | Checked at 7c63018d: `lem:B-des`(iv) names (C; $M_C$), (v) names (ND; $c_D,m$), (W) names $m_n(t)$; `A0e` 162, 167 and `A0b` 87, 89, 107 cite `eq:B-mnt`, `def:B-fd`. BLOCK A now **keeps Definition `def:B-fd` complete and verbatim, with `eq:B-mnt`**, each label once, preceded by one sentence saying that the lemma of the section does not use (C), (ND), $m_n(t)$. Header and `R1_NOTES.md` §4 carry the reviewer's landing instruction (remove with R3, table rows in the same change; Pod 1 redirect for `lem:B-aux-ridge` kept separate; `A2`'s cite goes with R2). `lem:B-aux-ridge` is left out of BLOCK A with the instruction to keep 58–78 if Pod 1 is not merged |
| 3 | Order of quantifiers in the Lean interface | Appended verbatim to item 10 of `R1_NOTES.md` §5 |
| 4 | `CSTAR.md` wording | "may need to grow"; "**A sufficient onset for R1.**"; "At $A=1$ and $\bar\kappa=c_\psi=1$"; the reviewer's direct check of $M_X^{\rm old}\ge M_X^\circ$ added |
| 5 | Label for case (a) | Sentence replaced as proposed |

Rulings recorded with the fixes: the paper takes the clean $C_X=C_X^\circ(A)$ (`CSTAR.md` §4, choice (II));
`R1_NOTES.md` §5 states that the Lean pod may keep its old witnesses `C`, `M0` (any $C_X\ge C_X^\circ$ works) and must
re-derive `n0` with the four conditions at its own $C_w$; `A2:weights`(d) and `A2`'s display (C.0) go with R2
(commit 2a), before R1 (commit 2b).

Check after the fixes: private build of 7c63018d + `R0_frame_tight.tex` + the four blocks: 0 errors; the only
undefined reference is `lem:B-aux-ridge` from `A4_cor2g_part1.tex` (Pod 1 condition); `def:B-fd` and `eq:B-mnt`
resolve. `A1_thm1.tex` 560 → 408 lines.
