# W_C2CP — commit 2c′ (zero-Lean follow-up to the r2 bundle)

Writer: F-LEAD (Pod 2 lead theorist). Date: 2026-12-09.
Base: `theory/p1b-thm12-2cprime` @ `88fe6d6b0` (= `theory/p1b-thm12-core-r2`). Lean read at `0452d4495` (read-only).
Source of the items: `LEAN_CORRESPONDENCE_R2.md` rows U4, U9 and §6 P1. T19 and U22 are accepted unchanged.

Files changed: `Manuscript/jrssb_draft/appendix/A1_thm1.tex` (U9, U4), `appendix/A2_thm2.tex` (P1, one clause).
`A0r_frame.tex` is not touched: the P1 parenthetical lives in `A2_thm2.tex` only, and `A0r:comp`(e) keeps its statement
(the rank clause is true; P1 asked for the parenthetical only). Nothing is committed or pushed. No `Lean/` file is touched.

## 1. Gates

| Gate | Result |
|---|---|
| `python lock_check.py 70c94d05` | LOCK CHECK PASS (checks 1, 1b, 2, 2e, 3, 5, 6; notes 2d, 2f as before) |
| `build_check.sh <private outdir>` (working tree) | errors 0, undefined 0, multiply defined 0, bibtex warnings 0; 172 pp |
| Same script on `HEAD` (baseline) | 0 / 0 / 0 / 0; 172 pp |
| Overfull boxes | 2 before, 2 after, the same two (`A4_cor2g_part2.tex`, `A6_thm4.tex`); none in `A1_thm1.tex` or `A2_thm2.tex` |
| Line endings | LF (0 CR) in both files and in this note |

| File | Lines | Bytes |
|---|---|---|
| `A1_thm1.tex` | 416 → 415 | 30,463 → 30,169 (−294) |
| `A2_thm2.tex` | 395 → 395 | 35,694 → 35,709 (+15) |

## 2. U9 — Step 3(c) of the proof of `lem:B-aux-core`, on the Lean route (APPLIED)

The rule was: apply only if the result is no longer than the current Step 3(c).

| Step 3(c) | .tex lines | Characters | Non-space characters |
|---|---|---|---|
| Old (`88fe6d6b0`, `A1_thm1.tex` l.148–161) | 14 | 1,247 | 1,106 |
| New (working tree, l.148–160) | 13 | 1,122 | 1,013 |

The new text is one line and 125 characters shorter, so it is applied. The displayed chain and its constants are
unchanged, except that the indicator is now $\mathbf 1\{v\ge\frac12\}$ (Lean's hypothesis) in place of
$\mathbf 1\{\frac12\le v\le\frac32\}$.

**Old route.** Mix $Q_{S,\theta,v}$ over $\theta\sim\mathcal N(0,nv(G_S+I)^{-1})$ to get
$\mathcal N_N(0,v\{I+nX_{c,S}(G_S+I)^{-1}X_{c,S}^\top\})$; diagonalise on the column space; the density of $P_Sx$ is at
most $(\pi c_Dn)^{-k/2}$; multiply by the volume of the ball of radius $\mathsf R$.

**New route (Lean's).** With $x=X_{c,S}\theta+\sqrt v\,g$ and $v$, $g$ fixed:

1. On $\{x\in\mathcal G\}$, $\|P_S(x-\mu_c)\|^2\le\mathsf R^2:=(3A+5)k\log n+6t\le(3A+6)k\log n$ (unchanged).
2. $P_S(x-\mu_c)=X_{c,S}(\theta-\theta_0)$ with $\theta_0:=G_S^{-1}X_{c,S}^\top(\mu_c-\sqrt v\,g)$, because
   $X_{c,S}\theta_0=P_S(\mu_c-\sqrt v\,g)$ and $P_SX_{c,S}=X_{c,S}$. So the admissible $\theta$ lie in the ellipsoid
   $\{(\theta-\theta_0)^\top G_S(\theta-\theta_0)\le\mathsf R^2\}$, of volume
   $\pi^{k/2}\mathsf R^k/\{\Gamma(\frac k2+1)\sqrt{\det G_S}\}$.
3. The slab density is at most $(2\pi nv)^{-k/2}\sqrt{\det(G_S+I)}$, and
   $\det(G_S+I)/\det G_S=\prod_i(1+1/\lambda_i)\le(1+1/g_0)^k=c_D^{-k}$ by (F; $g_0,q$) ($1\le k\le q$).
4. Integrating over $\theta$ gives at most
   $(2nv)^{-k/2}c_D^{-k/2}\mathsf R^k/\Gamma(\frac k2+1)\le(2v)^{-k/2}\big(2e\mathsf R^2/(kc_Dn)\big)^{k/2}$, using
   $\Gamma(z+1)\ge z^ze^{-z}$ at $z=k/2$; and $(2v)^{-k/2}\le1$ for $v\ge\frac12$. The bound is free of $g$ and $v$, so
   integrating over $g$ and then $v$ (Tonelli; both are probability measures) keeps it.

Hand check of the bound: same value $(2e\mathsf R^2/(kc_Dn))^{k/2}$ as before; the rest of the chain
($\le(C_m\log n/n)^{k/2}\le n^{-k/4}<e^{-8t}$, by `eq:B-aux-nX` and $k\log n>32t$) is verbatim. The cover in Step 3 is
unchanged: after (b) the remaining draws have $\frac12\le v\le\frac32$, and (c) bounds the larger set $v\ge\frac12$.
(d) still needs $v\le\frac32$, so the sentence before (c) is kept.

**Lean references (`0452d4495`).** `Lean/SmcBvs/Dist/Tests/Size.lean`: route described in the header, l.8–25;
`DT.gamma_add_one_ge` l.36; `sz_arith` (private, the final constant) l.74; `size_core` (private; Tonelli, ellipsoid volume,
determinant ratio) l.171; `DT.test_size_ball` l.429 (hypothesis `hv : 1 / 2 ≤ v`). Caller:
`Lean/SmcBvs/Dist/Tests/Main.lean`: `size_power` (private) l.164; `slice_le` l.213, which applies `test_size_ball` at
l.264 with `hvlo`. Row U9 of the correspondence becomes SAME (route and hypothesis on $v$ now agree).

## 3. U4 — `lem:B-aux-core` at one value of $C_X$ (APPLIED)

It drops the monotonicity sentence, so it is applied. The symbol $C_X^\circ$ is retired: the paper's $C_X$ is now the
number that the memos call $C_X^\circ$ and Lean calls `CX0 A`.

| Place (`A1_thm1.tex`, old line) | Old | New |
|---|---|---|
| l.67, `eq:B-aux-CX` | `C_X^\circ:=\big(\sqrt H+\sqrt{32}\big)^2` | `C_X:=\big(\sqrt H+\sqrt{32}\big)^2` |
| l.72 | "and let $C_X$ be any number with $C_X\ge C_X^\circ$; so $C_X\ge50$, because $H\ge286$." | "so $C_X\ge50$, because $H\ge286$." |
| l.80 | "$C_X^\circ$ depends on $A$ only" | "$C_X$ depends on $A$ only" |
| l.96 (proof, first sentence) | "It is enough to take $C_X=C_X^\circ$: the set $\mathcal U_t$ decreases when $C_X$ increases." | deleted |
| l.186 (`A1:sec:const`) | "Let $C_X:=C_X^\circ$ and $M_X$ be the constants of" | "Let $C_X$ and $M_X$ be the constants of" |

What does not change:

- The statement text of `lem:B-aux-core` is byte-identical (it says "Let the constants be as above" and names $C_X$).
  `eq:B-aux-CX` changes by the one symbol; it is cited inside `A1_thm1.tex` only.
- Theorem 1 already used $C_X=C_X^\circ$, so $C_\star=(C_X^2+C_X/2+1)^{1/2}$, $c_H=1/(4C_\star^2)$, $C_1=33/C_\star^2$,
  $M_{0\star}=M_X$, $C_w$ and $n_{0\star}$ have the same values. The boxed display `A1:eq:consts` is verbatim.
- HQ invariants: $C_\star\ge1$ and $M_{0\star}\ge16$ are still stated; $C_X$ is a function of $A$ alone, so $C_1$ is free
  of $L$; no numeric value of $C_\star$, $c_H$, $M_0$, $C_1$ is printed; `B_assumptions.tex` and Lean are untouched
  (lock check 1 and 5 PASS).
- The quantifier order of the lemma ($M_X$ first, then for every $C_w$ an $n_X$) is unchanged.
- The proof uses the value exactly where it did after the reduction: (d) reads
  $\|X_S\theta-\mu\|^2>C_Xt=(\sqrt H+\sqrt{32})^2t$, and the cover uses $C_X\ge50$.

**Lean references (`0452d4495`).** `Lean/SmcBvs/Dist/Tests/Main.lean`: `CX0` l.22
(`(√(35(3A+5)+6) + √32)^2`); the draw set at `CX0 A` l.140–142 and l.157; `lemmaX_tests` l.488, stated with
`badX … (CX0 A) 32 t` (l.501). `badX`: `Lean/SmcBvs/Dist/LemmaX/Defs.lean` l.31. Row U4 of the correspondence becomes
SAME. Row U1 should read "$C_X=(\sqrt H+\sqrt{32})^2$" in place of "$C_X^\circ=\dots$" at its next refresh.

Memos that still write $C_X^\circ$ (`draft/CSTAR.md`, `draft/R1_NOTES.md`, `W_C2B.md`, `HANDOFF.md`,
`LEAN_CORRESPONDENCE_R2.md`) are records of the r2 bundle and are left as they are; read $C_X^\circ$ there as the
paper's $C_X$.

## 4. P1 — wording in the proof of `A2:supersums` (APPLIED)

`A2_thm2.tex` l.186:

- Old: "(this is where the window is needed: beyond it $X_D$ may lose rank)"
- New: "(this is where the window is needed: beyond it the determinant bound~(e) may fail)"

"(e)" is `A0r:comp`(e), cited in the same sentence. Nothing else in the sentence changes: the rank clause of
`A0r:comp`(e) and "$\chi^2_J\sim\chi^2_j$ exactly" stay, as §6 P1 says they may. Lean: `Frame.comp_e`
`Lean/SmcBvs/Frame/Comp.lean` l.315 (the determinant bound, the only use of the window);
`TS.projDiff_trace` `Lean/SmcBvs/ThmS/FD/Chi.lean` l.197 and `TS.chi_trunc` l.74 (rank $\le j$, no floor).

## 5. Lean impact

None. No Lean declaration is added, changed or made stale; the three edits move the paper onto what
`0452d4495` already proves. Statements of Theorems 1 and 2, Corollaries 1 and 2(i), and all printed constants are
unchanged.
