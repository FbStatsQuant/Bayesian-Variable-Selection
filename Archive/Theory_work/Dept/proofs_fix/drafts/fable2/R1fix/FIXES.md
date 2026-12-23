# Fable-2 — R1 fixes T2, T3, T8 (for the Lead to integrate)

Line numbers refer to the integrated package `Theory_work/Dept/proofs_fix/tex/` as reviewed in R1.
Each OLD block occurs exactly once in its target file (checked by script). Nothing in `tex/` or `PROOFS_FIXES.md`
was edited.

Check of the whole set: the four TeX replacements below were applied to a scratch copy of the package, the package was
applied to a scratch copy of the paper, and pdfLaTeX (draft mode, no PDF written) + BibTeX ran with 0 errors, 0 undefined
or multiply defined labels and 0 overfull boxes. Scripts: `ROOT/.rc_tmp/fable2/r1fix/patch_and_build.py` (apply + build)
and `ROOT/.rc_tmp/fable2/r1fix/digits.py` (numbers).

---

## T2 — rem:B-csel: exact values and strict cutoffs (R1-ASTRA-1, R1-NEON-5(a))

**Numbers, recomputed with 40-digit decimals** (`digits.py`):

| Quantity | Closed form | Value |
|---|---|---|
| $j_0(5)$ at $A=2$ | $\lceil5\cdot5\rceil+1$ | 26 |
| $C_{\rm fd}(5,2)$ | $184+3\log27$ | 193.88751059801… |
| $4C_{\rm fd}(5,2)=c_0(5,2)$ | $736+12\log27$ | 775.55004239205… (second term of the max: 544) |
| $C_{\rm sel}(5,2)$ | $4\sqrt{c_0(5,2)}$ | 111.39479645958… |
| cutoff at $p=n^2$ | $C_{\rm sel}(5,2)/\sqrt5=\sqrt{8c_0(5,2)/2.5}$ | 49.81726744467… |
| $4C_{\rm fd}(1,1)$ | $80+12\log5$ | 99.31325494920… ($c_0(1,1)=128$) |

So $111.4>C_{\rm sel}(5,2)$ and $49.82>$ cutoff, while $49.8$ and $49.81$ are below the cutoff (Astra's example is right).
With the rounded input 775.55 the two cutoffs agree with the exact ones to five decimals, so no printed digit changes.

### T2.1 — `tex/fragments/05d_F2_csel_remark.tex` l.22–24 ("Values" paragraph)

OLD
~~~tex
$C_{\rm fd}(5,2)=10+3\,(52+5+\log27+1)=193.887\ldots$, so $4C_{\rm fd}(5,2)=775.55$ (to two decimals), which exceeds
$32\,(5\cdot3+2)=544$. Hence $c_0(5,2)=775.55$ and $C_{\rm sel}(5,2)=4\sqrt{775.55}\approx111.4$. The second term of the
maximum is the larger one for small $k$ and $A$: $c_0(1,1)=128>4C_{\rm fd}(1,1)\approx99.3$.
~~~

NEW
~~~tex
$C_{\rm fd}(5,2)=10+3\,(52+5+\log27+1)=184+3\log27=193.887\ldots$, so $4C_{\rm fd}(5,2)=736+12\log27=775.5500\ldots$,
which exceeds $32\,(5\cdot3+2)=544$. Hence $c_0(5,2)=736+12\log27\approx775.55$ and
$C_{\rm sel}(5,2)=4\sqrt{c_0(5,2)}=111.394\ldots$. Theorem~\ref{thm:th-select} assumes the strict inequality
$C_\beta>C_{\rm sel}(5,2)$, so $C_\beta\ge111.4$ suffices. The second term of the maximum is the larger one for small
$k$ and $A$: $c_0(1,1)=128>4C_{\rm fd}(1,1)=80+12\log5\approx99.3$.
~~~

### T2.2 — `tex/fragments/05d_F2_csel_remark.tex` l.34–37 (end of the "$p$ a power of $n$" paragraph)

OLD
~~~tex
For $p=n^2$ (so $a=A=2$) and $s=5$ this is $C_\beta>\sqrt{8\cdot775.55/2.5}\approx49.8$. Both numbers are in the units
of Assumption~\ref{a:th-id}(b), as multipliers of $\sqrt{\log(p\sqrt n)/n}$ in a lower bound on $\varphi\,\bbmin$, and
both come from the same conservative argument: $111.4$ is sufficient for every $2\le p\le n^2$, and $49.8$ only when
$p=n^2$. Theorem~\ref{thm:th-select} is stated and proved with $C_{\rm sel}(s,A)$; the smaller value is not used.
~~~

NEW
~~~tex
For $p=n^2$ (so $a=A=2$) and $s=5$ this is $C_\beta>C_{\rm sel}(5,2)/\sqrt5=\sqrt{8\,c_0(5,2)/2.5}=49.817\ldots$; the
inequality is strict, so $C_\beta\ge49.82$ suffices (the cutoff is approximately $49.8$). Both cutoffs are in the units
of Assumption~\ref{a:th-id}(b), as multipliers of $\sqrt{\log(p\sqrt n)/n}$ in a lower bound on $\varphi\,\bbmin$, and
both come from the same conservative argument: $C_\beta\ge111.4$ is sufficient for every $2\le p\le n^2$, and
$C_\beta\ge49.82$ is shown to be sufficient only when $p=n^2$. Theorem~\ref{thm:th-select} is stated and proved with
$C_{\rm sel}(s,A)$; the smaller value is not used.
~~~

Notes.
- Every number is now either exact with an ellipsis (truncated digits: 193.887…, 775.5500…, 111.394…, 49.817…) or
  marked as approximate (≈ 775.55, ≈ 99.3, "approximately 49.8"). The closed forms $736+12\log27$ and $80+12\log5$ make
  the irrationality visible.
- Both LOCK values still appear (111.4 and 49.8), so LOCK note (1) and item 3 (LOCKED_STATEMENTS.md l.219–223,
  362–363) are honoured. The LOCK text itself writes "$c_0=775.55$" and "≈ 49.8"; it is not touched here.
- Lines 7–20 and 26–33 of the remark contain no rounded number and are unchanged.

### T2.3 — other fragments checked

- `tex/fragments/05c_F2_csel_eq.tex`: formulas only, no numerical value. No change.
- `tex/fragments/05a_F2_notation_row.tex`: formulas only, no numerical value. No change.
- `grep` for 775, 111., 49.8, 99.3, 193.8 over `tex/`: the only other hits are `tex/paper_core.diff` l.283–285 and
  l.295–297, which copy the two OLD blocks above. **The Lead must regenerate `paper_core.diff`** after integrating.
- `drafts/fable2/F2_csel_remark.tex` and `drafts/fable2/NOTES.md` are the superseded drafts; they keep the old wording.

### T2.4 — replacement text for `PROOFS_FIXES.md`

(a) Outcome table, l.48.

OLD
~~~
| F2 | PROVED (C_fd explicit; 775.55, 111.4, 49.8 derived) | 05c eq:B-csel; new Remark rem:B-csel in 05d; 05a row |
~~~

NEW
~~~
| F2 | PROVED (C_fd explicit; c₀(5,2) ≈ 775.55; cutoffs 111.394… and, at p = n², 49.817… derived) | 05c eq:B-csel; new Remark rem:B-csel in 05d; 05a row |
~~~

(b) Section F2, l.133–137.

OLD
~~~
  - **The values.** At s = 5, A = 2: j₀ = 26, C_fd = 193.887…, c₀ = 4C_fd = 775.55 > 544, and C_sel = 111.4.
  - **The p ≥ n^a variant.** C_β > C_sel/√(2a+1), which gives 49.8 at p = n².

  The remark states that 111.4 is sufficient uniformly in 2 ≤ p ≤ n² and 49.8 only at p = n². Theorem 3.3 uses
  C_sel only.
~~~

NEW
~~~
  - **The values.** At s = 5, A = 2: j₀ = 26, C_fd = 184 + 3 log 27 = 193.887…, c₀ = 4C_fd = 736 + 12 log 27 ≈ 775.55
    (> 544), and C_sel = 4√c₀ = 111.394…. The hypothesis C_β > C_sel is strict, so C_β ≥ 111.4 suffices.
  - **The p ≥ n^a variant.** C_β > C_sel/√(2a+1). At p = n² the cutoff is C_sel/√5 = √(8c₀/2.5) = 49.817…
    (approximately 49.8), so C_β ≥ 49.82 suffices. C_β = 49.8 is below the cutoff.

  The remark states that C_β ≥ 111.4 is sufficient uniformly in 2 ≤ p ≤ n² and that C_β ≥ 49.82 is shown sufficient
  only at p = n². Theorem 3.3 uses C_sel only.
~~~

(c) Section F2, l.138–144 ("Lead check").

OLD
~~~
- **Lead check.** The Lead recomputed every number:
  - 10 + 3(58 + log 27) = 193.887;
  - 4√775.55 = 111.39;
  - √(8·775.55/2.5) = 49.82;
  - c₀(1,1) = 128 > 99.3.

  Nothing is dropped, and LOCK note (1) is honoured as written.
~~~

NEW
~~~
- **Lead check.** Every number was recomputed with 40-digit decimals:
  - C_fd(5,2) = 10 + 3(58 + log 27) = 184 + 3 log 27 = 193.88751…;
  - c₀(5,2) = 4C_fd(5,2) = 736 + 12 log 27 = 775.55004… (irrational; the second term of the maximum is 544);
  - C_sel(5,2) = 4√c₀(5,2) = 111.39479… < 111.4;
  - cutoff at p = n²: √(8c₀(5,2)/2.5) = 49.81726… < 49.82 (and > 49.81);
  - c₀(1,1) = 128 > 4C_fd(1,1) = 80 + 12 log 5 = 99.313….

  Nothing is dropped, and LOCK note (1) is honoured as written: 111.4 and 49.8 both appear, 49.8 as the rounded cutoff.
~~~

**Verified:** all digits by `digits.py`; $111.4>111.3947…$ and $49.82>49.8172…$; the three inequalities of the
$p\ge n^a$ argument ($c=(2a+1)C_\beta^2/16>c_0$ iff $C_\beta>C_{\rm sel}/\sqrt{2a+1}$) rechecked by hand; compile clean.

---

## T3 — lem:B-aux-det(c): require $T\ne\emptyset$ (R1-ASTRA-2)

Target: `tex/05h_cited_proofs.tex` l.53 (statement of Lemma `lem:B-aux-det`, item (c); l.54 is unchanged).

OLD
~~~tex
  \item For $T\subseteq\set p$ disjoint from $S$ and $u\in\R^{\abs T}$:
~~~

NEW
~~~tex
  \item For nonempty $T\subseteq\set p$ disjoint from $S$ and $u\in\R^{\abs T}$:
~~~

The proof of (c) (l.80–81) needs no change: with $T\ne\emptyset$ the matrix $G_{S\cup T}$ has at least one row, and for
$S=\emptyset$ the projection is zero and the minimum over $v$ is over the empty vector.

**Uses of `lem:B-aux-det`** (grep over `tex/05h_cited_proofs.tex` and `tex/fragments/`; no fragment cites the lemma):

| Line (05h) | Where | Item used | $T$ |
|---|---|---|---|
| 175 | proof of `lem:B-aux-mix` | (a) | — |
| 375 | opening of the proof of Prop. B.10 | lemma named in a list | — |
| 538 | proof of `lem:B-aux-core` (B.10) | (b) | — |
| 791 | "Notation of the proof" for B.11 | lemma named as valid for every subset | — |
| 949 | `lem:B-aux-fd`, Step 5 | (b) | — |
| **981** | `lem:B-aux-fd`, Step 5, lost signal | **(c)** | $T=\Sz\setminus S$, $u=\vartheta^*_{\Sz\setminus S}$, $S\cup T=S^+$ |
| 1055 | proof of Prop. B.13 | (b) | — |

So (c) is used once, at l.981. There $S$ is underfitted and $d=\abs{\Sz\setminus S}\in[1,\sz]$ (l.948–949); also
$S\not\supseteq J^{\rm samp}_n(c_{\rm bm})\subseteq\Sz$ in that sentence. Hence $T\ne\emptyset$. No other place uses the
inequality of (c) without citing it (grep for `\lmin(G_` and `(I-P_`: l.346 and l.967 use (F$_\lambda$) only).

**Verified:** the single use takes $T$ nonempty; l.791 stays true (the lemma holds for every $S\subseteq\set p$).

---

## T8 — lem:B-aux-below, Step 1: $\hat r^2<1$ almost surely (R1-NEON-4)

Target: `tex/fragments/05g_F3_below_threshold.tex` l.45 (Step 1 of the proof).

OLD
~~~tex
$\Xr_1$ and $\yr$. For $c\ge0$ and $a\ge a'>0$, $(c+a)/(c+a')\le a/a'$. So Lemma~\ref{lem:B-score}(a) gives
~~~

NEW
~~~tex
$\Xr_1$ and $\yr$. Almost surely $\hat r^2<1$: equality holds only if $P^\perp_{\one}\yr$ is a multiple of $X_1$, and,
given the design, $P^\perp_{\one}\yr$ has a normal law on $\one^\perp$ with covariance $P^\perp_{\one}$, where
$\dim\one^\perp=n-1\ge3$. For $c\ge0$ and $a\ge a'>0$, $(c+a)/(c+a')\le a/a'$. So, when $\hat r^2<1$,
Lemma~\ref{lem:B-score}(a) gives
~~~

Why it is right. $\norm{X_1}^2=\norm y^2=n-1$, so $\hat r^2=1$ is the case of equality in the Cauchy–Schwarz
inequality, that is, $y$ (equivalently $P^\perp_{\one}\yr=s_yy$) is a multiple of $X_1$. Given the design,
$P^\perp_{\one}\yr=\beta_nd_1X_1+P^\perp_{\one}\varepsilon\sim\Normal(\beta_nd_1X_1,P^\perp_{\one})$, which has a density on
the $(n-1)$-dimensional space $\one^\perp$; a line has probability zero because $n-1\ge3$. The ratio inequality is then
applied with $a'=(n-1)(1-\hat r^2)>0$. Step 3 is unchanged: on $\mathcal A_n$, $\hat r^2\le\eta/(1+\eta)<1$.

**Verified:** the statement of the lemma has $n\ge4$ and $\varepsilon$ independent of $x$, which is all the new
sentence uses; the macro `P^\perp_{\one}` is the one already used in Step 2; compile clean, no overfull box.

---

## For the Lead

1. Regenerate `tex/paper_core.diff` after integrating T2 and T8 (it embeds the old text of both fragments).
2. T2 keeps "approximately 49.8" for the rounded cutoff, as the LOCK note has it. If the Manager prefers that the
   remark never show 49.8 next to "suffices", the parenthesis "(the cutoff is approximately $49.8$)" can be cut without
   any other change; then say so in the F2 entry of `PROOFS_FIXES.md`.
3. The Section 3 / LOCK wording ("$c_0=775.55$", "≈ 49.8", LOCKED_STATEMENTS.md l.219–223) is outside this fix and was
   not touched. It is consistent with the new remark when 775.55 and 49.8 are read as rounded values.
