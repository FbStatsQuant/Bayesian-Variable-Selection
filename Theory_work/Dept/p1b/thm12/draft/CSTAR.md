# $C_\star$ under R1: what it is now, what R1 needs, and whether the old value absorbs it

Lead theorist (Fable 5.2), 2026-12-09. Base text: `A1_thm1.tex` at f84be884 (unchanged in these passages at 7c63018d, one line earlier). Draft: `R1_core.tex`.
**Answer in one line: yes, absorbable.** R1 works with the present $C_X$, $C_\star$, $c_H$, $C_1$ and the present $M_X$,
$M_0$ unchanged; only the internal onset $n_X$ (hence $n_{0\star}$, $n_0^{\rm A}$) may need to grow. HQ has also approved the
clean new value, and the draft uses it; both choices satisfy invariants (a)–(d).

## 1. Now (f84be884)

`A1:sec:const`, l.332–341: $c_\star=\frac12$, $C'_\star=33$, $M_{0\star}=M_X$, $n_{0\star}=n_X$ and
$$C_\star=\big(C_X^2+C_X/2+1+C_T\big)^{1/2},\qquad C_T=4[34(A+7)+8]\ \text{(slack: the proof uses only }C_\star^2\ge C_X^2+C_X/2+1).$$
$C_X=\max\{4(71+C_{X,3}+C_{X,5}),\,C_{X,7}\}$ from `eq:B-aux-CX` (l.83–93) at $\bar s=s$,
$(\mathsf B,\mathsf B')=(2\bar\kappa,16\bar\kappa/c_\psi)$, with $C_{X,3}=34(3A+5)+3$, $C_{X,4}=34(A+1)+2$,
$C_{X,5}=\max\{32C_{X,4},8C_{X,3},8\bar{\mathsf B},48/\log2\}$, $C_{X,7}=2(2b_++C_{X,6}+11)$. It depends on
$(A,c_\psi,\bar\kappa)$, not on $s$ and not on $L$. In every case
$$C_X\ \ge\ 4(71+C_{X,3}+32\,C_{X,4})=4760A+5584 .$$
At $A=1$ and $\bar\kappa=c_\psi=1$: $C_X=10{,}344$, $C_\star^2\approx1.07\times10^8$, $c_H\approx2.3\times10^{-9}$,
$C_1\approx3.1\times10^{-7}$. (Lean's own witness is $12{,}672$; `LEAN_MAP.md`.)

## 2. What R1 needs

Lemma `lem:B-aux-core` in `R1_core.tex` holds for **every** $C_X\ge C_X^\circ$, where
$$C_X^\circ:=\big(\sqrt H+\sqrt{32}\big)^2,\qquad H:=35(3A+5)+6=105A+181 ,$$
a function of $A$ alone ($\approx509$ at $A=1$). $C_X$ enters the proof in two places only: test (d) needs
$\sqrt{C_X}\ge\sqrt H+\sqrt{32}$, and the cover needs $C_X\ge50$ (test (b) has threshold $50u$). Enlarging $C_X$ shrinks
$\mathcal U_t$, so the conclusion can only become weaker. The theorem then needs $C_\star^2\ge C_X^2+C_X/2+1$ (Step 4 of
the proof, unchanged) and $C_\star^2\ge33$ (new Support paragraph; implied).

## 3. Absorption

**$C_X$.** $(\sqrt a+\sqrt b)^2\le2a+2b$ gives $C_X^\circ\le2H+64=210A+426\le4760A+5584\le C_X^{\rm old}$ for every $A\ge1$.
So the old $C_X$ is admissible in the R1 lemma, the old $C_\star$ (with its $C_T$) satisfies
$C_\star^2\ge C_X^2+C_X/2+1$, and $c_H=1/(4C_\star^2)$, $C_1=33/C_\star^2$ keep their present values.

**$M_X$.** R1 needs $M_X\ge M_X^\circ:=\max\{16,(A+1)\bar s,\tfrac12\log C_{X,8}^{\rm new}\}$ with
$C_{X,8}^{\rm new}=2\cdot4^{\bar s}\kappa^2/c_{\rm den}$ (it gives $\mathsf D_n\le e^{4t}$, $(2\bar s+1)\log n\le3t$ and
$t\ge16$). With $a_0=b_0=0.01$, $b_+/b_-=6(\mathsf B+1)$, $h_0=0.51$:
$$\log\frac{\kappa^2}{c_{\rm den}}=\log\!\big(6^{1.02}\,0.03^{-0.51}\,\Gamma(0.51)\,e^{1/2}\big)+0.51\log(\mathsf B+1)+0.03(\mathsf B+1)+\frac{\bar\rho}2
\le4.70+0.54\,\mathsf B+\frac{\bar\rho}2 ,$$
and in the theorem $\bar\rho=\mathsf B(1+1/g_0)=M_E+M_C=\bar{\mathsf B}$. So
$\tfrac12\log C_{X,8}^{\rm new}\le2.70+0.70\,\bar s+0.52\,\bar{\mathsf B}$. The old
$M_X=\max\{16,(A+1)\bar s,\log C_{X,8}^{\rm old},5+\bar{\mathsf B}\}$ has
$\log C_{X,8}^{\rm old}=(\bar s+1)\log4+\tfrac{\bar s}2\log(8A+4)+\tfrac32\bar{\mathsf B}\ge1.38+2.62\,\bar s+1.5\,\bar{\mathsf B}$.
If $0.70\bar s+0.52\bar{\mathsf B}\le13.3$ the new requirement is $\le16$; otherwise it is below $\log C_{X,8}^{\rm old}$
(difference $\ge-1.32+1.92\bar s+0.98\bar{\mathsf B}>0$). (Reviewer's direct check: $M_X^{\rm old}\ge\tfrac12(16+\log C_{X,8}^{\rm old})\ge8.69+1.31\bar s+0.75\bar{\mathsf B}$.)
Hence $M_X^{\rm old}\ge M_X^\circ$: the old $M_X$, hence
$M_{0\star}$ and $M_0=\max\{1,C_\star^2M_{0\star}\}$, can be kept.

**A sufficient onset for R1.** R1's conditions (`eq:B-aux-nX` of the draft) involve the window
constant $C_w=C_qC_\star^2+1$ (so that $d_T\ge n/2$ and $\lvert W_T/d_T-1\rvert\le10\sqrt{t/n}$ for all $t\le\sqrt n$) and
$C_m=2e(3A+6)/c_D$; the old conditions do not imply them. Take $n_X:=\max\{n_X^{\rm old},n_X^{\rm R1}\}$ if the old
constants are kept, or $n_X^{\rm R1}$ alone with the new ones. $n_X$ is in the constants only and free of $t$ and $M$
(frozen remark 2 on Theorem 1); it depends on $(s,A,c_\psi,\bar\kappa)$, not on $L$. $n_0(M)$ keeps its printed
dependence.

## 4. The two admissible choices

| | (I) keep the old constants as slack | (II) clean (the draft) |
|---|---|---|
| $C_X$ | `eq:B-aux-CX` as printed now (seven auxiliary constants that the proof no longer uses) | $C_X:=C_X^\circ(A)$ |
| $C_\star$ | unchanged, with $C_T$ | $(C_X^2+C_X/2+1)^{1/2}$ |
| $c_H$, $C_1$, $M_0$ | unchanged values | new values; $c_H$, $C_1$ now functions of $A$ alone |
| $n_{0\star}$ | $\max\{$old, R1$\}$ | R1 |
| paper | 8 more lines, constants without a role | shorter; each constant has one use |
| Lean | `Par.C`, `Par.M0` can stay; only `n0` and the proof change | new witnesses, same existential statements |

**Ruling (Theory manager): (II) in the paper.** The Lean pod is told that (I) is available to them: the statements
`lemmaX`-type `∃ C M0 n0` and the locked `thm_th_dist*` headers are existential, so Lean may keep its present `C` and
`M0` and change only `n0` and the proof.

## 5. HQ invariants

(a) $C_\star\ge1$ ($C_X\ge50$) and $M_{0\star}=M_X\ge16$ in both choices; the boxed display `A1:eq:consts` is untouched,
so $c_H=1/(4C_\star^2)$, $C_1=33/C_\star^2$, $C_1/c_H=132$, $C_1\le33$, $C_1M\ge C_1M_0\ge33\cdot16$, $c_HM\ge4$:
`B_assumptions.tex` 209–213 stays true with zero edits. (b) $C_X$, $C_\star$ do not involve $L$: in (II) they are
functions of $A$; $C_1$ depends on a subset of $(s,A,c_\psi,\bar\kappa)$. $L$ enters only $n_B$ and $n_R$, as now.
(c) No numerical value of $C_\star$, $c_H$, $M_0$, $C_1$ is printed in any statement or remark (the numbers above are in
this note only). (d) No Lean statement changes.

## 6. What would move if absorption were refused

Nothing has to. If neither the old nor the new $C_X$ were acceptable, the only place where $C_X$ could not be lowered
is test (d) ($\sqrt{C_X}\ge\sqrt H+\sqrt{32}$, where $H$ comes from the projection bound at $\lvert T\rvert\log n\le35t$ and
32 from the level $e^{-8t}$ at $v\le\frac32$); $j_t$, 33 and $e^{-t/2}$ are fixed by `B_assumptions.tex`.
