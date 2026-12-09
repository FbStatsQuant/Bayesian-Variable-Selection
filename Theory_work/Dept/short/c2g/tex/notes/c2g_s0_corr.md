# c2g_s0: correspondence notes (opening of the proof and §0)

Writer: W2-s0 (Opus, effort high). Unit: `Theory_work/Dept/short/c2g/tex/c2g_s0.tex`.
Old text: `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex` (P1) lines 11–171, without (D8), (D9) (P1 137–156,
moved to unit `c2g_s2` by rule §3.8). Build: `bash Theory_work/Dept/short/c2g/tex/build.sh unit c2g_s0`: 2 pages,
"tex errors: 0", no overfull boxes. Every undefined reference in the unit build is to another unit or outside the
proof (`A4:lemB`, `A4:lemE3`, `A4:lemSC`, `A4:lemPR`, `A4:s2.2`, `lem:B-*`, `app:prelim`, `cor:manyG`,
`sec:set-post`), as expected.

## (1) Correspondence table

Kinds: T tangent, D duplicate, I inline, B bookkeeping, W writing, C citation, X explicitness fix.

| Old (P1) | New (c2g_s0) | Kind | What changed |
|---|---|---|---|
| 1–10 (local macros) | — (in `c2g_macros.tex`) | B | not repeated; `\Aimp` not used |
| 11 | 2 | — | `\subsection`, `\label{app:cor2g}` unchanged |
| 13–19 roadmap | 3–5 | W | 3 lines; list of assumptions kept verbatim; the four tools named by their lemma refs |
| 21–25 "Where the two assumptions on the residual enter" | — | T | cut (CP_A §3, tangent list P1 21–25) |
| 27 `\AfourPart{0}` | 6 | W | shorter title; label `A4:s0` unchanged |
| 29–36 "Results used as inputs" | 7–10 | W | same list of `lem:B-*` items and same restriction (deterministic, or conditional law of a draw; data-law steps proved here); "each use named at the point of use" and the sentence on the Gaussian theorems in Part II dropped (Part II declares its own inputs) |
| 38–48 "Symbols" | 11–14 | W, X | same symbols $K$, $K_{\rm cap}$, $b$, $\mathsf b$, $L$, $\mathsf L_S$, $\mathsf W$, $N$, $s$, $s_0$; **X (G6):** "$K\ge1$ (R1), $\varkappa\ge1$ (R2)" stated once; the five-letter clash paragraph replaced by "Part II declares its own $v,t,q,e,U$"; $\Theta$ and $(\mathsf A,\mathsf D)$ dropped from Symbols (each is defined where it is introduced: Lemma 3.3(c), Lemma PR) |
| 50–68 §0.1 | 15–30 | W | same content: Lemma B-scale (a)–(d),(f) with the deterministic pair; image of the posterior; marginal unchanged; $d_H$ preserved with $\tilde f_0$; also for $\Piw$; (e) replaced by (P0) with the same display and label; unchanged supports/effects/A6 ratio; reduced (R1), (R2); "from here on" with $S_0:=\SzC$ |
| 70–79 §0.2 definitions | 31–42 | W, C, X | every definition kept ($C,U,X,y_c,X_c,G_S,H_S,D_S,M_S,P_S,t_S,Q_S,b,\nu,w,\ell,\pi$, laws of $(v,\theta_S)$); **C/X (G7):** `lem:B-score`(a),(b),(**h**) instead of (g); one sentence on the passage $\R^n\to$ contrast coordinates ($M_S=U^\top\mathsf M_SU$, $P_S=U^\top P_{X_S}U$, $2b+Q_S=s_y^2(2b_0+\SSq_S)$, $G_S$ unchanged, Loewner order preserved) |
| 81–91 (0.1) and its derivation | 41–48 | W | display and label unchanged; derivation in 2 lines (same four facts) |
| 93–103 size-capped posterior, (0.2) | 49–57 | W | same content and display; "(the setting has $s\le\mbar$)" absorbed into the definition of $\mbar$ |
| 105–109 §0.3 window | 58–61 | W | same; "$n_{\rm I}$ of §2.2" is said in the size-cap paragraph |
| 111–112 | 62–63 | W | "$M_\emptyset=P_\emptyset=0$" stated once for (D1), (D5) |
| 114–117 (D1) + marker | 65–70 | X | marker closed: proof ported (see §6) |
| 118–119 (D2) | 71–72 | — | unchanged |
| 120–124 (D3) + marker | 73–77 | X | marker closed: $\sum_Sw(\lvert S\rvert)=1$ by the integral form (one line, ported) |
| 125–127 (D4) | 78–80 | C | the pointer to `lem:B-score`(f) dropped (not needed: $Q_S=y_c^\top(I-M_S)y_c$ by definition; A_linecheck §1.1) |
| 128–130 (D5) + marker | 81–86 | X, D | one item, two halves under separate hypotheses, general floor $g$, $\eta(g)=1/\{(n+1)g\}$, two-line proof (ported) |
| 131–133 (D6) | 87–90 | W | general floor $g$ (brief's choice): $\lmin(G_{S\cup S_0})\ge g\Rightarrow\Delta_S\ge g\lVert\theta^*_{J(S)}\rVert^2$; the one step $(I-P_S)\mu_c=(I-P_S)X_{c,J(S)}\theta^*_{J(S)}$ written; $\Delta_S$ still defined here. Old form = case $g=N\varphi_0^2$ |
| 134–136 (D7) | 91–93 | T | third claim ($1-\PIP_j\le\pi(S\not\supseteq J)$, never used) cut; `lem:B-post`(d) dropped with it; the PIP bound written as a formula (it is the "first item" cited in §3.5) |
| 137–156 (D8), (D9) | — | — | moved to unit `c2g_s2` (§2.8, §2.6) by rule §3.8 |
| 157–163 (D10) | 94–97 | D | kept under its name and label, stated as the consequence of (D5)(upper); 2-line proof |
| 164–170 (D11) | 98–101 | W | statement unchanged; proof in 3 lines (same three factors, same citations (D3), (D2), (D1)) |

## (2) Named constants and numeric factors in this unit

| Item | New line | Identical to old line |
|---|---|---|
| $\nu=0.01+n/2$ | 36 | 77 |
| $w(k)=\frac12/\binom{2p-1}k$ | 36 | 77 |
| $\mathsf b:=4LK$ | 12 | 40 |
| $K_{\rm cap}=\min\{p,\lfloor n/2\rfloor\}$ | 12 | 39 |
| $b=b_0s_y^2$, $\lVert y_c\rVert^2=Ns_y^2$ | 12, 36 | 40, 76 |
| $N=n-1$ | 13 | 42 |
| $q=\lfloor(c_w+s)\log n\rfloor$; $n\ge3$; window $c=c_w+s$ | 59–60 | 106–107 |
| $n\ge2s$ in (0.2) | 53 | 99 |
| $\frac n{n+1}$, $1-\frac1{(n+1)g}$ in (D1) | 65–66 | 114–115 |
| $(n+1)^{\lvert S\rvert}$, $(n+1)^{\lvert T\rvert-\lvert S\rvert}$ (D2) | 71 | 118 |
| $(2p)^{k'-k}$, $2(j+1)^{s_0}2^{-j}$, $2(2p)^{s_0}$, $\sum w=1$ (D3) | 73–75 | 120–122 |
| $\rho'=(\lVert\mu\rVert^2+\lVert\theta^*\rVert^2)/n$ (D4) | 80 | 126 |
| $\eta(g)=1/\{(n+1)g\}$ (D5) | 81 | 128 ($\eta_n$ = $\eta(N\varphi_0^2)$) |
| $\frac{\lVert y_c\rVert^2}{(n+1)g}$ in (D10) | 95 | 159 |
| $(2p)^{\lvert J(S)\rvert}(n+1)^{\lvert J(S)\rvert/2}\le(2p)^{s_0}(n+1)^{s_0/2}$ (D11) | 99 | 165 |

No other named constant of rule §3.3 occurs in this unit.

## (3) Items removed, merged or inlined

- **Removed:** the paragraph "Where the two assumptions on the residual enter" (tangent); the third claim of (D7)
  (never used); the letter-clash paragraph (replaced by one sentence; Part II declares its own letters).
- **Merged:** (D5) and (D10): (D5) is one item with (upper)/(lower) halves under separate floors; (D10) keeps its
  name and label as the stated consequence of (D5)(upper). Uses: (D5)(lower) at P1 856 (U2(iii), with
  $g=N\varphi_0^2$, $\eta(g)=\eta_n$) and P2 710 ($g=N/2$); (D10) at P1 529 ($g=g_0$) and P1 777 ($g=N\varphi_0^2$).
  The old (D5) is the case $g=N\varphi_0^2$ with the floor on $T$ (it implies the floor on $S\subseteq T$, a principal
  submatrix).
- **Moved out:** (D8) → §2.8, (D9) → §2.6 (unit `c2g_s2`), labels unchanged.
- **Generalised in form only:** (D6) with a general floor $g$; its single use (U3, P1 871) takes $g=N\varphi_0^2$
  from (F$_\lambda$), giving exactly the old inequality.

## (4) Points I was unsure about (for the orchestrator)

1. **Line count vs target.** The brief's target was about 85 lines; the binding budget (later message) is in
   characters: 8,738 c against 8,757 (ratio 0.75), 102 tex lines (≤ about 120 chars each; one line at 123). The
   added closures cost about 1,100 c (proof of (D1), $\sum w=1$, the two halves of (D5), the $\R^n$ sentence, the PIP
   formula in (D7)).
2. **Notation for callers.** (D5) now writes $\eta(g)$; §3 and Part II must read $\eta_n=\eta(N\varphi_0^2)$ and
   $\eta(N/2)=2/((n+1)N)$. (D6) is stated with a general $g$: U3 must cite it "with $g=N\varphi_0^2$ (F$_\lambda$)".
   (D10) no longer has the italic "(A consequence of (D1), proved here)"; callers cite it as before.
3. **(D1) monotonicity** is still cited from `lem:B-aux-ridge`(b) (as in the old text) rather than ported from
   `A2:smoother`(d); the lower bound and the factor $\frac n{n+1}$ are written in place. If the orchestrator prefers
   all of (D1) in-house, add one clause: "$h(B)=\frac n{n+1}\{I-((n+1)B+I)^{-1}\}$ is Loewner-monotone in $B\succeq0$"
   (+90 c).
4. **"Inputs" list** is the old list verbatim; it does not name `lem:B-des` or `lem:B-aux-chi`, which §1 cites (as
   in the old text). Not changed (same proof); flag only.
5. **Build script on this machine.** `build.sh` passes `TEXINPUTS` with the MSYS path `/c/Users/...`, which MiKTeX
   does not read, so `c2g_macros.tex` is not found ("File `c2g_macros.tex' not found"). I ran it unchanged with
   `pwd` overridden to the Windows path (`W=$(pwd -W); pwd(){ echo "$W"; }; export -f pwd`). I did not edit the
   script (not my file); other writers on Windows will hit the same.
6. Section titles of $\S0$, §0.1, §0.2, §0.4 were shortened (titles only; labels unchanged).

## (5) Line counts

Old (P1 11–136 and 157–171, as `count.py` measures): 141 lines, 11,676 characters.
New: 102 lines, 8,738 characters (ratio 0.75). Unit build: 2 pages (the old §0 filled pages 1–3 of the old build,
§1 starting at the top of page 4).

## (6) Sources of the closures (ported, not re-invented)

| Closure | Ported from |
|---|---|
| (D1): $M_S=h(X_{c,S}X_{c,S}^\top)$, $0\preceq M_S\preceq\frac n{n+1}P_S$, lower bound under $\lmin(G_S)\ge g$ | `Manuscript/jrssb_draft/appendix/A2_thm2.tex`:101–113 (Lemma `A2:smoother`(a)–(c), statement) and :117–122 (proof of (a)–(c)); same computation as `w1/A_linecheck_part1.md` §1.3(a). The label `A2:smoother` is not cited |
| (D1) monotonicity | `lem:B-aux-ridge`(b) (`appendix/A0i_cited_proofs.tex`:141–152), as in P1 116 |
| $\sum_{S}w(\lvert S\rvert)=1$ | integral form of $w$: `sections/02_model_method.tex`:131; the Beta integral at `appendix/A2_thm2.tex`:84–85; `w1/A_linecheck_part1.md` §1.3(b) |
| (D5) upper and lower halves | `appendix/A2_thm2.tex`:575–576 (upper: smoother (b) for $S$, (c) for $S_0$) and :619–621 (lower: smoother (c) for $S'$, (b) for $S$), the inline form of [P3] `cor:diff`; general floor and the two hypotheses as in `w1/A_linecheck_part1.md` §1.3(c) |
| (D10) from (D5) | P1 160–163 (old proof, now through (D5)(upper)); `w1/A_linecheck_part1.md` §1.3(c) "Consequence" |
| $\R^n\to$ contrast coordinates sentence | `w1/A_linecheck_part1.md` §1.1, remark 1 (G7); `lem:B-score`(h) at `appendix/A0c_tools.tex`:67 |

## Addendum by the orchestrator (2026-12-08, 23:55 CST)
After the writer's notes were written, two clauses were added at commit eab8942d on the third Fable's advice and
re-checked by it: (D1) "under the floor they are $\ge g$, and $h(g)\ge\frac n{n+1}(1-\frac1{(n+1)g})$"; size cap
"$s_0\le\min(\bar m_n,K_{\rm cap})$ (as $s_0\le s\le\bar m_n$, $s_0\le p$, $s\le n/2$)". The final file has 103
lines and 8,909 characters, so the new-line numbers of this file from (D1) on are one too small: (D1) 65-71,
(D2) 72-73, (D3) 74-78, (D4) 79-81, (D5) 82-87, (D6) 88-91, (D7) 92-94, (D10) 95-98, (D11) 99-102.
