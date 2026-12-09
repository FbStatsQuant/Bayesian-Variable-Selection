# Unit `c2g_s1` (§1, the four tools): correspondence notes

Writer: W1-B Opus 5.5 (CT), wave 2, 2026-12-08/09. Old text: P1 = `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex`
lines 173–390. New: `tex/c2g_s1.tex`. Rules: `W2_RULES.md` (Lemma B keeps its in-house proof; Lemma SC keeps
(a),(b),(c); no `A2:` citations; no category-(II) citations) and the orchestrator's length budget (≤ 14,371 characters
by `tex/count.py`, ratio 0.80).

Kinds: T tangent, D duplicate, I inline, B bookkeeping, W writing, C citation, X explicitness fix.

**Source markup.** I used the paper's own macros `\norm`, `\Var`, `\Corr`, `\sd`, `\supp` (`macros.tex` 30–39) in
place of `\lVert..\rVert`, `\operatorname{Var}` etc. The printed text is the same; part of the character saving
(≈ 900 of 3,600) comes from this, the rest from prose.

## 1. Correspondence table

| Old P1 | New | Kind | What changed |
|---|---|---|---|
| 173 `\AfourPart{1}` | 2 | – | same |
| 175 §1.1 heading | 4 | – | same |
| 177–186 Lemma B statement | 6–15 | – | verbatim (a),(b),(c), every constant |
| 187–200 proof of Lemma B | 16–25 | W | same computation and numbers: (a) Gaussian trick; (b) moments via (a), $2^{k-1}(\sqrt2+1)k!(4c^2)^k\le1.21k!(8c^2)^k\le\frac{k!}2v\mathsf c^{k-2}$, mgf, Chernoff at $\lambda=\tau/(2v)$, now ending with the explicit $=e^{-n\tau^2/(640c^4)}$; (c) Chernoff at $t=\pm\tau/c^2$ |
| 202–208 Nets | 27–31 | W | same three facts and justifications, tighter |
| 210 §1.2 heading | 33 | – | same |
| 212–222 Whitened blocks | 35–41 | W | same definitions ($u_{\mathsf D}$, $u_{\mathsf D\mid\mathsf A}$, stacked block of dimension $\abs{\mathsf D}$) |
| 224–240 Lemma E3 statement | 43–59 | W, X | (ii) now ends "…$\subseteq\mathcal E^+_{\rm des}(q)$ when $s_0\le q$" (Astra; the old P1:237–238 attached "if $s_0\le q$" to $\mathcal E_0$ only); otherwise verbatim, incl. $\delta_n(q,t)=51L^2\sqrt{\{q\log(9p)+t+3\}/n}$, $\delta\le\frac18$; the parenthetical pointer at 238 is dropped (it pointed to the wrong place: the events are defined at `A0d:75–96`; "the events … of Lemma B-des" is right after T1's planned merge of `prop:B-conc` into `lem:B-des`) |
| 241–251 E3, probability | 60–67 | W | same computation; the exponent $q\log(9p)+t+3$ is named $\mathsf y$ (local; not $x_q$, which would collide with $x_d$ of §2.3) |
| 253–255 E3 (i) | 68–69 | W | same |
| 257–262 E3 (ii) | 70–75 | W | same three derivations ($\operatorname{sd}=\sqrt V$ written) |
| 265–279 "What the design event gives" | 78–89 | W, X | same four items, labels WF, DG, EC, E, C, constants $g_0=c_\psi/8$, $c_D=g_0/(1+g_0)$, $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$, $B=M_E+M_C$; the hypotheses of `lem:B-des` (old 276–279) kept in one sentence; marker "reconcile" removed and replaced by "(iii) ($\lambda_{\min}(G_T)\ge c_\psi/4\ge g_0$)"; "(iv)$'$" → "(iv)" (G8) |
| 281 §1.3 heading | 91 | – | same |
| 283–300 Lemma SC statement | 93–108 | W | verbatim (a),(b),(c), all constants; displays of (a),(c) set inline |
| 353–354 Remark SC (1), (2) | 109–110 | I | inside the lemma: $d+2\sqrt{dx}+2x\le2d+3x$ (so the $2d+3x$ tail), and $R_0^2\le48(d+x)$ because $\varkappa<1+1/(2A)\le\frac32$. Later units cite both as "Lemma~\ref{A4:lemSC}" |
| 354–360 Remark SC (3)–(5) | – | T | cut; label `A4:remSC` removed (rule 3.1) |
| 301 ordering note | – | T | cut: the proofs are headed "Proof of (a)", "(c)", "(b)" in that order, and (b) cites (c) |
| 303–316 proof of (a) | 113–122 | W | same steps and constants |
| 318–330 proof of (c) | 124–132 | W | same ($R_1=4R_0$, $\lambda^{3/2}\le\lambda$, $6\mathsf b^3$, $2^{d/2}2^de^{-3R_0^2}\le e^{-2R_0^2}$, $\frac32d\log2\le R_0^2$) |
| 332–337 proof of (b), truncation | 135–138 | X, W | same; "$\varkappa\ge1$ and $\tau\le\sqrt n/(12\mathsf b^3)\le\sqrt n/(4\mathsf b)$" written (G6) |
| 339–350 proof of (b), main step | 139–148 | X, W | same; "$\lambda\in(0,1)$ as $\varkappa(R_0)\ge\varkappa\ge1$" (G6). The Chernoff inequality at $\lambda_{\rm LM}$ is a labelled display **(LM)**, `\label{A4:eqLM}`, carrying the clause "(valid for every real $d,x>0$)" (the arithmetic never used integrality), proved in 2 lines. Rule 3.7: unit `c2g_s2` proves the Gamma upper tail "by the Chernoff arithmetic of the proof of Lemma SC(b) at $d=2\nu$" and can cite `\eqref{A4:eqLM}`. The provenance pointer to `lem:B-aux-chi`(a) is dropped |
| 362 §1.4 heading | 151 | – | same |
| 364–371 Lemma PR statement | 153–160 | – | verbatim |
| 372–389 proof of PR | 161–175 | W, X | same steps and constants; last clause (Astra): at $\mathsf A=\emptyset$, $\rho=\mathsf s=\mathsf W_{\mathsf D}-\sqrt n\,\bar u_{\mathsf D}\bar\varepsilon$ and $\norm{\bar u_{\mathsf D}}\le\delta$ give the coefficient $\delta$ of the second display (old P1:379, 384, 388: same facts, left implicit) |
| 390 comment after PR | – | T | cut (rule) |

## 2. Named constants and numeric factors (all identical to the old text)

| Item | New line | Old line |
|---|---|---|
| Lemma B: $(1-2\lambda c^2)^{-1/2}$, $1/(2c^2)$, $\sqrt2$, $1/(4c^2)$; (b) $\tau\le1$, $640c^4$; (c) $2c^2$ | 9–13 | 180–184 |
| proof: $160c^4$, $8c^2$, $(\sqrt2+1)$, $4c^2$, $1.21$, $1.21\cdot64\le80$, $\tau/(2v)$, $1/(2\mathsf c)$ | 19–23 | 191–197 |
| Nets: $(1+2/\rho)^d$, $\frac14$-net factor 2, $\frac12$-net factor 2 | 28–31 | 203–208 |
| $\delta_n(q,t)=51L^2\sqrt{\{q\log(9p)+t+3\}/n}$, $\frac18$ | 46–47 | 227–228 |
| E3: $\delta/2$, $2560L^4$, $8L^2$, $51^2/2560\ge1$, $9^{q'}$, $5^{q'}$, $p^{q'}$, $3e^{-3}$; (i) $2\delta$; (ii) $[1-\delta-\delta^2,\frac32(1+\delta)]\subseteq[\frac12,2]$, $1-2\delta$, $\frac12$, $2(n-1)$, $n\ge3$ | 55, 64–75 | 236, 246–262 |
| $g_0=c_\psi/8$, $c_\psi/4$, $c_D=g_0/(1+g_0)$, $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$, $B=M_E+M_C$ | 81–88 | 267–274 |
| $\mathsf b=4LK$, $\sqrt n/(4\mathsf b)$, $3\mathsf b^3$, $\varkappa(R_0)=\varkappa+24\mathsf b^3R_0/\sqrt n$; (b) $16\varkappa(2d+x)$, $\sqrt n/(6\mathsf b^3)$, $3e^{-x}$; (c) $4d$, $\sqrt n/(16\mathsf b)$, $e^{-2R_0^2}$ | 96–107 | 286–298 |
| $2d+3x$, $\frac32$, $48(d+x)$ | 109–110 | 354 |
| SC(a): $\frac K{2L}$, $\frac L{2K}$, $8L^2$, $8K^2$, $4L^2$, $4K^2$, $\sqrt2$, $2k!\mathsf b^k$, $1/(4\mathsf b)$, $3\mathsf b^3$ | 114–121 | 304–315 |
| SC(c): $4R_0$, $6\mathsf b^3$, $2^{d/2}$, $2^d$, $3R_0^2$, $3/8$, $8R_0^2$, $\frac32d\log2$ | 125–131 | 319–329 |
| SC(b): $5^d$, $R_0/2$, $12\mathsf b^3$, $\frac14$, $16\varkappa$, $e^{-2d-x}$, $16\mathsf b$, $6\mathsf b^3\ge16\mathsf b$, $\lambda_{\rm LM}$, $(0,\frac12)$, $3e^{-x}$ | 135–148 | 333–350 |
| PR: $\frac18$, $1+5\delta$, $3\delta$, $2\delta$, $\frac{2\delta}{1-2\delta}$, $(1+3\delta)\delta$, $1-2\delta$ | 154–173 | 365–388 |

No constant changed, added or removed.

## 3. Lemmas removed, merged, inlined

- Remark `A4:remSC` removed: (1),(2) inside Lemma SC (lines 109–110); consumers: Lemma 2.1 proof (old P1:474–475,
  (S)) and Lemma 3.1 proof (old P1:718–719, (G4$'$)), which should cite "Lemma~\ref{A4:lemSC}". (3)–(5) cut.
- Labels kept: `A4:s1`, `A4:s1.1`–`A4:s1.4`, `A4:lemB`, `A4:lemE3`, `A4:lemSC`, `A4:lemPR`, `A4:WF`, `A4:DG`,
  `A4:EC`, `A4:E`, `A4:C`. **New label:** `A4:eqLM` (tag (LM)) for §2.6.
- Lemma B (a),(b),(c) all kept: (a) used in SC(a); (b) in E3, (N1$'$), Part II (`P2:299`); (c) in E3, (N1$'$).

## 4. Points I was unsure about / open

0. **Fixes after the Fable check (`CHECK_F3_part1.md`):** (1) line 62 reads `$\supp w\subseteq T$` (the paper's
   `\DeclareMathOperator{\supp}`, `macros.tex` 39); 0 "Undefined control sequence" in the log. (2) $x_q$ → $\mathsf y$
   (lines 65, 67). (3) (LM), line 144: "(valid for every real $d,x>0$)". To stay in budget: "independent of
   $\mathsf x$" → "independent" (line 17), "whitened population residual" → "population residual" (line 39; the
   formula shows the whitening $\Sigma_{J\cdot\mathsf A}^{-1/2}$), "for nonempty sets of at most $q$" → "on sets of $1$
   to $q$" (line 79).
0b. **Astra fixes (`REVIEW_ASTRA.md`, "would improve" 1):** E3(ii) line 57, "when $s_0\le q$" on the inclusion;
   PR proof lines 173–174, why the second display has $\delta$. The orchestrator's clause at line 36 ("nonsingular
   for every $\mathsf D\subseteq\Cc$", 23:18) is kept.
1. **`build.sh unit` still fails on this Windows host** (re-run after the Astra fixes too, exit 1): "File `c2g_macros.tex' not
   found". `TEXINPUTS` receives the MSYS path `/c/Users/...` from `pwd`, which MiKTeX cannot read. I did not edit
   `build.sh`. I ran the same steps by hand with Windows paths (`pwd -W`), two pdflatex passes: **tex errors 0, 0
   undefined control sequences, no overfull boxes, 3 pages** (page 3 holds 37 of ≈58 text lines, so ≈2.6 pp of
   content; old §1 ≈3.6 pp). One-line fix for the orchestrator: `root=$(pwd -W 2>/dev/null || pwd)`.
2. Undefined references in the unit build (defined elsewhere): `A4:D4`, `A4:eqP0`, `lem:B-des`.
3. E3(ii) says "the events $\mathcal E_1$, $\mathcal E_2(q)$ of Lemma~\ref{lem:B-des}"; correct after T1's merge of
   `prop:B-conc` into `lem:B-des`. If T1 does not merge, write "of Section~\ref{sec:B-cited}".
4. Long source lines (formulas in the old macro style) remain above 120 characters in places; wrapping them changes
   nothing printed.
5. No step was found wrong; nothing was kept "as old" for that reason.

## 5. Line and size counts (`tex/count.py`)

Old P1:173–390: 218 lines, 1,680 words, 17,964 characters (≈3.6 pp).
New `c2g_s1.tex` (final, after the Fable-check and Astra fixes): 175 lines, 1,299 words, **14,578 characters (ratio
0.81; raised cap 14,600)**, ≈2.6 pp (3 pages in the unit build; tex errors 0, 0 undefined control sequences, 0
overfull). Line numbers in §1–§2 above are final; only the PR proof gained a line (161–175).
