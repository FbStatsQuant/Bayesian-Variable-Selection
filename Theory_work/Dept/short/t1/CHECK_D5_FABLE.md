# CHECK_D5_FABLE: gating non-author check of the D5 commit

CT Fable (D5-GATE), 2026-12-09. I wrote none of the text checked here.
Object: `eaed4e1d` (`port/d5-final`), one commit on `7d8444f3`. Read through `git diff 7d8444f3 eaed4e1d` and
`git show <ref>:<path>`; no checkout, no commit. Line numbers are those of `eaed4e1d` unless marked "old".

## Verdict: **PASS WITH FIXES**

- **Mathematics: no finding.** Every added lemma, every crosswalk, the merged design lemma, the three replaced
  proofs, all 17 cuts of `D5_PLAN.md` §2, the three optional cuts and all 24 rewritten citations are exact. No
  event, constant, item letter or union-bound order changed. No `A2:*` text changed.
- **Four required fixes, all textual (§5).** The notation change left two uses of a symbol whose definition D5
  removed, one use of the old letter for the response-scale draw, and one inaccurate clause in the sentence that
  closes the scale seam. None touches a statement or a proof step.

What I did not do: I did not rebuild the PDF (the build numbers are the port report's). I ran a static check of
labels and references on both trees instead (§4). I did not check the Lean correspondence files.

## 1. Shared tools in one copy

### 1.1 Team T2's text is untouched

| Check | Result |
|---|---|
| `A2_thm2.tex` | identical (`git diff --quiet`) |
| `A0t_tools.tex` | `+118 −3`. The 3 removed lines are the header comment line and the two-line opening sentence ("This section is self-contained…"). Everything else is insertion: one block after the proof of `A2:smoother`, one after the proof of `A2:weights` |
| `A2:*` labels | the same 11 in both trees |
| Statements against `THM2.md` | read `A2:smoother` (A.4), `A2:weights` (A.5), `A2:summaries` (A.6), `A2:scalar` (B.1), `A2:sampvar` (B.2), `A2:isometry` (B.3), `A2:chisq` (C.1): same statements, same $c_1=1/576$, $c_2=10^{-5}$; the manuscript's `A2:smoother`(e) carries the extra clause $1\le D'/D$ and `A2:chisq` says "integer $d$", both already in `7d8444f3` |

The new opening sentence says the section uses the notation of `sec:B-notation`. That is true after D5:
`eq:HS`, `eq:score` and the `A0b` table now define $z_S$, $H_S$, $Q_S$, $w$, $\varpi$ as the standing paragraph does.

### 1.2 The five added lemmas (each re-derived)

| Lemma | Result | Notes |
|---|---|---|
| `A0t:condlaw`(a) | exact | The joint density of $(\tilde y,\vartheta_S)$ given $(S,\tau^2)$ is the integrand of `A2:slab` at $a=n$, $\mathsf A=X_S$, $Y=\tilde y$, $v=\tau^2$. Its completed square gives mean $m=nH_S^{-1}z_S$ and precision $H_S/(n\tau^2)$. The integral times the $\mathrm{IG}(a_0,b_0)$ density is $\propto(\tau^2)^{-(a_0+n/2)-1}e^{-(b_0+Q_S/2)/\tau^2}$. The model marginal is `A2:closedform`, whose proof integrates the same working model with the same prior. Same statement as old `lem:B-score`(g) with the letters exchanged |
| `A0t:condlaw`(b) | exact | $X_S^\top Cy^{\rm r}=s_yz_S$; scale map on the normal and the inverse-gamma law. Same as old (h) |
| `A0t:ridgefit` | exact | From `A2:smoother`(a), (b), (c): $1-\frac n{n+1}\big(1-\frac1{(n+1)g}\big)=\frac1{n+1}+\frac n{(n+1)^2g}\le\mathsf r_g$. Same $\mathsf r_g=(1+1/g)/(n+1)$ as old (f). The lower bound also holds for $S=\emptyset$ |
| `A0t:det`(a), (b) | exact | Verbatim old `lem:B-aux-det`(a), (c). I re-multiplied the product in (a): the bracket is $H_S-(G_S+I)-nG_S=0$ |
| `A0t:mix` | exact | Verbatim old `lem:B-aux-mix`. Power of $v$: $-(n-1)/2-a_0-3/2=-\bar a_n-1$; $(c+Q/2)^{-\bar a_n}=2^{\bar a_n}(2c+Q)^{-\bar a_n}$ |
| `A0t:weights`(a), (b) | exact | (a): ratio $p/(2p-1)\le\frac23$ at $k=0$ ($p\ge2$), $\le\frac12$ after; sum $\le\frac23\,2^{-m}$; total $\le\frac12+\frac23$. (b): `A2:weights`(a) at $(0,k)$ and $w(0)=\frac12$. Dropping the former (c) is safe: nothing cites `A0t:weights`(c) or `lem:B-aux-prior`(b) |

Hypotheses and constants that Theorem 1 and the later sections consume are all present (checked at each use, §3.3
and §1.3).

### 1.3 Crosswalk lemmas

Every lettered citation of an old label in the manuscript (all files under `Manuscript/jrssb_draft`):
`lem:B-post` (a), (b), (d); `lem:B-score` (a), (b), (c), (d), (g), (h); `lem:B-aux-det` (b), (c);
`lem:B-aux-chi` (a); `lem:B-aux-prior` (a); `lem:B-aux-tail` (b), (c). Each is delivered:

| Crosswalk | Target | Edge cases |
|---|---|---|
| `lem:B-post` (a), (b), (d) | `A2:summaries` 1, 2, 3 | HPM: item 2 gives the unique maximiser, so every rule for ties returns $S_0$; stated in the crosswalk |
| `lem:B-score` (a) | `A2:closedform` | $\varpi\propto w$ on $\Omega$ (`eq:score`) |
| (b) | `A2:smoother`(e) | $f(\lambda)=n+1-n/(\lambda+1)$: increasing, $f(0)=1$, $\sup f=n+1$. The monotonicity that `A4_cor2g_part2.tex:496` needs is kept |
| (c) | `A2:smoother`(d) | |
| (d) | `A2:smoother`(e), one column | $\lambda>0$: floor $g=\lambda$. $\lambda=0$: the unconditional $1\le D'/D$, and $\upsilon_n(0)=1$. Also right when $S=\emptyset$ ($k=0$) |
| (e) | `A2:invariance` (i), (ii) | |
| (f), (g), (h) | `A0t:ridgefit`, `A0t:condlaw`(a), (b) | same statements |
| `lem:B-aux-det` (a), (c) | `A0t:det`(a), (b) | |
| (b) | `A2:smoother`(e) and its closing item | $S'=S$ is covered ("with equality when $T=S$") |
| `lem:B-aux-chi` (a), (b) | `A2:chisq`(a), (b) | $2d+3x$ form follows from $d+2\sqrt{dx}+2x\le2d+3x$. All uses have integer $d$ |
| `lem:B-aux-prior` (a) | `A2:weights`(a) | $k=k'$: both sides are 1 |
| `lem:B-aux-tail` (a), (b) | `A0t:weights`(a), (b) | |
| (c) | `A2:weights`(c) | $s_0=0$ allowed; $j=0$: left side is $1\le2$ |
| `lem:B-aux-mix` | `A0t:mix` | |
| `lem:B-aux-subg` (i)–(iv) | `A2:scalar` (i)–(iv), $\kappa=\mathsf c$, $Z=Y$, $K=\mathsf c$ | same statement |

`B_assumptions.tex:234` → "proof of Lemma `A0t:weights`": accurate, that proof states the ratio
$w(k+1)/w(k)=(k+1)/(2p-1-k)$ from `eq:score`.

Dropped without a consumer (0 citations anywhere): old `lem:B-post`(c), old `lem:B-aux-prior`(b), and the remark
on the shape $a_0+n/2$ after old `lem:B-score` (Section 2 says the same). The port report names only the second.

## 2. R6: the single design statement (`A0e_design.tex`)

| Condition | Result |
|---|---|
| One lemma, both labels | l.55 `\begin{lemma}[Design events]\label{lem:B-des}\label{prop:B-conc}`; no second statement |
| Item letters | (a)–(g); (P), (P$^+$); (i)–(v); "(also cited as (iv)$'$)"; (DG), (ND), (W) all present. (DG) and (ND) are now named in the text of (v), not as `\item`s. Every external citation resolves: `A1_thm1` (P), (i), (iv), (v)(W); `A5_cor3.tex:521` (P$^+$), (i), (ii), (iv); `A4_cor2g_part1.tex:171, 194` |
| Both Gram-floor values | (e): $c_\psi/4$; (iii): $c_\psi/4\ge g_0$; proof of (iii): $c_\psi/4\ge c_\psi/8=g_0$ |
| Measurability clause | (c), from `A2:isometry` |
| $M=1$ case | closing paragraph: admissibility, $q_n=q_n(1)$, window $c=C_q+1$ through `lem:B-window`(a). Both former remarks are in it |
| Design-only implications free of (P) | (i), (ii): definitions of the events. (iii) = (e): needs A5 at this $n$ and $\mathcal E_{\rm des}(q)$ only. (iv): the "Energy" and "Coefficients" parts of the proof of (b) use A6, $\mathcal E_0$, $\mathcal E_1$ and (e), never A4. (v): (f) and (g) are deterministic given the event. The head sentence states it |
| Order | `lem:B-window` now precedes the lemma, so $q_n(M)$ is defined before (d) uses it |

The three replaced proofs:

| Item | Target | Check |
|---|---|---|
| (a) | `A2:sampvar` | A4 at the $j$-th unit vector is its hypothesis ($\Var\zeta_j=1$); same event $\mathcal E_1$; same bound $4p\,e^{-c_1n/L^4}$, $c_1=1/576$, $n\ge3$ |
| (c) | `A2:isometry` | Its hypothesis is A4 for $u$ with at most $q$ nonzero entries, the same set as "at most $q'$" in $\R^p$. Same event $\mathcal E_2(q)$, same condition $q'\log(ep/q')\le c_2n/L^4$, same bound, $c_2=10^{-5}$, measurability included |
| `lem:B-aux-subg` | `A2:scalar` | same four items |
| (b), upper tail | proof of `A2:sampvar`, with $\xi_i$ | $\E\xi^2=1$, $K=L$, $\lambda=1/(96L^4)\le1/(4L^2)$: $-\lambda n/3+16n\lambda^2L^4=-n/(576L^4)$. The display is kept, so the step stands alone |
| (e), `eq:B-aux-zeta` | now $C\Xr_j=\sd(x_j)C\mathsf Z_j$, $X_j=\{\sd(x_j)/\hat s_j\}C\mathsf Z_j$ | the dropped middle term was used only in the old proof of (a); the label has no other reference |
| (f) | `A2:smoother`(e) | one column adjoined at floor $g_0$: $D_{T_l}/D_{T_{l-1}}\ge f(g_0)\ge c_D(n+1)$ |

(P): $4p\,e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5p\,e^{-c_2n/L^4}$. (P$^+$): $(4p+2)\le5p$ for $p\ge2$. Both unchanged.

## 3. The cuts

### 3.1 `D5_PLAN.md` §2, rows 1–17

| # | Where (new file) | Result |
|---|---|---|
| 1 | `A1_thm1.tex:11–12` | roadmap shortened; writing only |
| 2 | `A1_thm1.tex:541–543, 571, 578` | the three identities are stated once in `A1:eq:arith` (l.510–514, all three verified) and cited in Step 3 and Step 5 |
| 3 | `A1_thm1.tex:593–602` | `T1s:density`: the two clauses in one quantified sentence; same content |
| 4 | `A1_thm1.tex:636–647` | see §3.2 (i) |
| 5 | `A1_thm1.tex:217–224` | re-derived the whole chain of Step 3: $\mathsf x^a/\Gamma(a)\le a\,e^{\mathsf x}$, $a=\bar a_n\le n+1$, $(n+1)^{s_0/2}\mathsf H_t/w(s_0)\le2(n+1)^{-1}e^{-2t}$, $c_\sharp<52$ (value $\approx51.8$), $t\ge5+\bar{\mathsf B}\ge\log52+b_++\bar{\mathsf B}/2$. Same bound |
| 6 | `A1_thm1.tex:235` | the preview is gone; the estimate $\P_e(\mathcal Z_t\cap\mathcal L_2^c)\le C_{X,8}e^{-2t}\le e^{-t}$ is still proved at l.264–269 and used in Step 7 |
| 7 | `A1_thm1.tex:317–324` | $v\le2$ from $\abs{v-1}\le1$; $2\cdot2\cdot71t+4(C_{X,3}+C_{X,5})t\le C_Xt$; failure $3e^{-t}+e^{-t}$. Both conditional tails kept |
| 8 | `A1_thm1.tex:417–418` | "as in the statement"; the statement gives the range and $t\ge16$ (optional remark O3) |
| 9 | `A1_thm1.tex:452–457` | the Hellinger bound appears once; the $\eta_n^2$ calculation is kept. The plan made this row conditional on O1a being withdrawn; it was applied here. It is a same-proof cut and correct |
| 10 | `A1_thm1.tex:471–474` | proof ends after the three costs; every claim of the statement on the four events is proved earlier in the proof |
| 11 | `A0e_design.tex` | §2 |
| 12 | `A0e_design.tex:102–112` | (iii), (iv), (v) point to (e), (b), (f) |
| 13 | `A0e_design.tex:213–215` | one paragraph for $M=1$, both conclusions |
| 14 | `A0e_design.tex:133–138` | §2 |
| 15 | `A0c_tools.tex:74–82` | the two conditional laws are pushforwards under $u\mapsto a_\circ+\sigma_\circ u$; one integration over $\Px$. Uses (b) correctly |
| 16 | `A0c_tools.tex:120–134` | completed square kept; $\bar w^{1/2}(w_1w_2)^{-1/4}=\{2\sqrt{w_1w_2}/(w_1+w_2)\}^{1/2}$ |
| 17 | `A0c_tools.tex:145–154` | centring identity once; orthogonality to $\one$ |

Astra's lines to retain are all there: the conditional nullity (`T1s:null`), the inclusion and the three terms, the
checks ($\alpha$) and ($\beta$), the four classes $\mathcal M_1$–$\mathcal M_4$, the case $m=K$, the fractional-moment
sum, `eq:B-aux-sandwich` and `eq:B-aux-nX`, the $C_{X,5}$ threshold, both conditional tails, Step 7, the kernel step,
the net and the union order (in `A2:isometry`), $c_\psi/4\ge g_0$, (W), (P$^+$), the six items of `lem:B-scale`, the
Borel target and the affinity formula of `lem:B-hell`.

Union bounds, unchanged: core Step 7 ($6e^{-t}\le2e^{-t/2}$); contraction
($\Ps\{(G_t)^c\}+3e^{-t}+2e^{-t/2}$); Theorem 1 Step 5
($\Ps(\mathcal E^{+c})+e^{-t}+2e^{-t}+2e^{-t/2}+0$); (P), (P$^+$).
Constants: the diff touches no definition in `eq:B-aux-CX`, `eq:B-aux-nX`, `A1:eq:consts`; $C_T$, $33$, $c_{\rm ct}=\frac12$ unchanged.

### 3.2 The three optional cuts

1. **Cor 2(i) through `A3:R`(o), (a)–(d)** (`A1_thm1.tex:636–647`). `A3:R` (`A3_thm3.tex:574`) states exactly these
   five facts: (o) uniqueness of the target; (a) A1 for $(x',y)$ under A9$'$; (b) law $f_0$, support $S_0^{\mathcal C}$;
   (c) A10 is A2 with $s=s_{\mathcal C}$ and $2\le p'\le n^A$ is A3; (d) the posterior is that of Section 2 on the
   candidate data. Its proof uses A9$'$ and `A3:M0`(a) only, not Theorem 1 or Corollary 2(i): no circle. The
   outer-probability sentence is kept in full. Matches `THM1.md` C.7 steps 1–4.
2. **Roadmap after `T1s:sec-core`**: removed, heading and label kept.
3. **`A5_cor3.tex:529–530`**: `A3:R`(a) gives A1 for the candidate problem under A9$'$. `T1s:null`
   (`A1_thm1.tex:561–567`) is stated "under A1" and its proof uses A1 alone, with general $\alpha^*$ and $\sigs$
   (Gaussian noise independent of the design, a null line, Fubini). The response of the candidate problem is the
   same $y$. So the citation is legitimate, and the `\todo` is closed.

### 3.3 Direct citations (`d5_cites.py`)

21 old references in `A1_thm1.tex` became 22 (the pair "(e), (h)" splits into `A2:invariance` and
`A0t:condlaw`(b)); 1 in `A0e_design.tex`; 2 in the scale block of `A0c_tools.tex`. I read each at its place of use
and against the map in `D5_CITES.md`. All correct. The ones that needed thought:

- `A1_thm1.tex:232`, `A2:weights`(a) "(trivial if $S=S^+$)": (a) needs $k<k'$; $\abs S=\abs{S^+}$ iff $S=S^+$. The
  companion `A2:smoother`(e) covers $S=S^+$ by its closing item. Right.
- `A1_thm1.tex:168–169` (G2): uses both the $2d+3x$ form and the monotonicity in $d$ ("at most $k$ degrees of
  freedom"). `A2:chisq`(a) has both; the old `lem:B-aux-chi`(a) did not state the second.
- `A1_thm1.tex:252`, `A2:weights`(c): used with $j>j_t\ge1$.
- `A1_thm1.tex:286`: $D_{S_0}\le(n+1)^{s_0}$ and $D_S\ge1$, both in `A2:smoother`(e).
- `A1_thm1.tex:429`: `A2:invariance`(i), (ii) for the model marginal, `A0t:condlaw`(b) for the conditional law.

After the run, `A1_thm1.tex` and `A0e_design.tex` contain no reference to `lem:B-post`, `lem:B-score`,
`lem:B-aux-det/-chi/-prior/-tail/-mix`.

## 4. Seam, anchors, pointers

| Check | Result |
|---|---|
| Bridge paragraph, `T1s:tab-bridge` | gone from `A1_thm1.tex`; the label has 0 references |
| `A0a_setting.tex`, `A0b_notation.tex` | in the working proofs' notation throughout ($\Ps$, $\Es$, $C$, $\hat s_j$, $D_x$, $\tilde y$, $Q_S$, $D_S$, $(\vartheta_S,\tau^2)$, $(\theta_S,v)$, $\theta^*$, $\Pi(\cdot\mid D_n)$). "Defined posterior" agrees with Section 2 and `A1_thm1.tex:17–19` |
| Scale seam, `A0b_notation.tex:136–138` | the statement about Section 2 is right ($(\theta_S,v)$ standardised, $d_j$, $D_X$, $P^\perp_{\one}$, $\mathcal D_n$), and the maps agree ($\beta_j=s_y\theta_j/d_j$ there, $\beta_j=\theta_j/\hat s_j$ here). One clause is inaccurate: fix F3 |
| `def:B-msharp` | 0 hits |
| `eq:B-mnt` | on the $m_n(t)$ display (`A1_thm1.tex:60`); cited once by `\eqref` (`A0b_notation.tex:89`); `T1s:mn` 0 hits |
| `A4_cor2g_part1.tex:18–20` | correct split: the seven lemmas are in `app:prelim`, `lem:B-aux-ridge` is at `A1_thm1.tex:65` (`app:thm1`) |
| `Proposition~\ref{prop:B-conc}` | 0 hits; `prop:B-conc` occurs only as the second label |
| Static label check (both trees) | new tree: 0 duplicate labels; undefined references are only the 14 `A4:s*` keys that a macro defines, the same list as in `7d8444f3`. Labels removed: `T1s:tab-bridge`, `eq:B-aux-E2`, `eq:B-aux-dom`, `eq:B-aux-onedir` (the last three sat in the deleted proof of (c)); none is referenced in the manuscript. Labels added: the five `A0t:*` |

Stale pointers found: F1, F2, F4 below.

## 5. Required fixes (textual; exact replacements)

**F1. `B_assumptions.tex:225`: a note about notation that is no longer true.** The crosswalk `lem:B-score` now
writes $D_S$, $Q_S$; "$\mathsf D_S$" and "$\mathrm{SS}_S$" are defined nowhere after D5.

- now: `determinant factor, $Q_S$ the ridge residual (written $\mathsf D_S$, $\varpi$, $\SSq_S$ there), $\nu=a_0+n/2$. $S_\circ\in\Omega$,`
- replace by: `determinant factor, $Q_S$ the ridge residual, $\nu=a_0+n/2$. $S_\circ\in\Omega$,`

**F2. `A4_cor2g_part1.tex:51`: `\SSq_S` is now an undefined symbol.** D5 removed its row from the `A0b` table and its
use in `lem:B-score`; the main text does not use it. In this section $Q_S$ means the response-scale $Q^c_S$, so
the standardised one needs its own mark.

- now: `$2b+Q_S=s_y^2(2b_0+\SSq_S)$, $G_S$ unchanged;`
- replace by: `$2b+Q_S=s_y^2(2b_0+Q^\circ_S)$ with $Q^\circ_S$ the $Q_S$ of~\eqref{eq:HS}, $G_S$ unchanged;`

(Any free mark will do. After F1 and F2 `\SSq` has no use, and its `\providecommand` at
`A0_preliminaries.tex:23` can go.)

**F3. `A0b_notation.tex:136–138`: "This appendix writes … $D_n$ for the data" is not true of the whole appendix.**
`A3_thm3.tex` (22 uses), `A4_cor2g_part2.tex` (3), `A5_cor3.tex` (73) write `\Dn` $=\mathcal D_n$, and `A7_thm5.tex`,
`B_assumptions.tex` write it through `\Pin`. Also only Section 2 uses $(\theta_S,v)$, $d_j$, $D_X$, $P^\perp_{\one}$;
Section 4 uses $\mathcal D_n$ only.

- replace the three lines by:
  `Section~\ref{sec:model} writes $(\theta_S,v)$ for the standardised working parameters and $d_j$, $D_X$,`
  `$P^\perp_{\one}$ for $\hat s_j$, $D_x$, $C$. This appendix writes $(\vartheta_S,\tau^2)$ for the standardised draw and`
  `$(\theta_S,v)=(s_y\vartheta_S,s_y^2\tau^2)$ for the response scale. The data are $\mathcal D_n$ in the main text; here $D_n$ and $\mathcal D_n$ are the same object.`

**F4. `A4_cor2g_part2.tex:46–47`: the one place that still uses the old letter for the response-scale draw.** It
cites `lem:B-score`(a), (h), whose target `A0t:condlaw`(b) writes $\theta_S$; with F3 the appendix then has one
convention. ($\vartheta$ at l.265 of that file is a model coefficient and stays.)

- l.46: `the response-scale draw $(\vartheta_S,v_{\rm draw})$` → `the response-scale draw $(\theta_S,v_{\rm draw})$`
- l.47: `$b_{{\rm draw},j}:=\vartheta_j/\hat s_j$` → `$b_{{\rm draw},j}:=\theta_j/\hat s_j$`

If Section A.5 must not be edited in this commit, the alternative for F2 and F4 is one sentence after the scale table
of `A0b`: "Section~\ref{app:cor2g} writes $\mathrm{SS}_S$ for the standardised $Q_S$ and, in Part II, $\vartheta_S$ for
the response-scale coefficients." (label of that section to be filled in). The direct edits are cleaner.

None of F1–F4 needs a new check of the mathematics. A rebuild should still show 0/0/0.

## 6. Optional remarks

- **O1.** `lem:B-aux-subg` has no reference anywhere in the manuscript. The crosswalk lemma (`A0e_design.tex:27–31`)
  can be deleted, or kept as an alias.
- **O2.** The ratio $w(k+1)/w(k)$ is the head statement of `A2:weights`, proved there. `B_assumptions.tex:234`
  and the crosswalk `lem:B-aux-prior` point to (the proof of) `A0t:weights`. Accurate, but `Lemma~\ref{A2:weights}`
  is the direct pointer.
- **O3.** `A1_thm1.tex:417–418`: after cut 8 the proof uses $t\ge16$ (l.474) without deriving it; the statement
  asserts it in its last sentence. Add "(so $t\ge M_X\log n\ge16$)" after "as in the statement".
- **O4.** Row 9 was applied although the plan made it conditional. The O1a port must be the version built on
  `eaed4e1d` (STATE says it is).
- **O5.** Record in the port report that old `lem:B-post`(c) was dropped as well (no consumer).
- **O6.** `A3_thm3.tex:663` says of the proof of Corollary 2(i) "its first two steps are the statements (o) and
  (a)–(d)". The proof is now one paragraph that cites them; "it starts from" would fit better.
- **O7.** `A0t_tools.tex:113`, "Setting of the next lemmas": the paragraph also precedes `A2:weights` and
  `A2:summaries`, which do not need it (`A2:summaries` uses the raw $p$). The `A0t:*` lemmas say "in the setting
  above", so there is no error; "Setting of Lemmas `A0t:condlaw`–`A0t:mix`" would remove the doubt.
- **O8.** `eq:B-aux-zeta` and `eq:B-aux-centred` are unreferenced equation labels (harmless).
