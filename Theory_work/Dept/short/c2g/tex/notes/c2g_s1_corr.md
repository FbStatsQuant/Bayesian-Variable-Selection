# Unit `c2g_s1` (§1, the four tools): correspondence notes

Writer: W1-B Opus 5.5 (CT), wave 2, 2026-12-08/09. Old text: P1 = `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex`
lines 173–390 (218 lines). New: `tex/c2g_s1.tex` (198 lines). Rules: `W2_RULES.md` (Lemma B keeps its in-house proof;
Lemma SC keeps (a),(b),(c); no `A2:` citations; no category-(II) citations).

Kinds: T tangent, D duplicate, I inline, B bookkeeping, W writing, C citation, X explicitness fix.

## 1. Correspondence table

| Old P1 | New | Kind | What changed |
|---|---|---|---|
| 173 `\AfourPart{1}` | 2 | – | same |
| 175 §1.1 heading | 4 | – | same |
| 177–186 Lemma B statement | 6–15 | – | verbatim (a),(b),(c), all constants |
| 187–200 proof of Lemma B | 16–26 | W | same steps and numbers; paragraph breaks removed; (b) now ends with the explicit $e^{-n\tau^2/(640c^4)}$ |
| 202–208 Nets | 28–34 | W | same three facts, same nets ($\frac14$, $\frac12$), tighter wording |
| 210 §1.2 heading | 36 | – | same |
| 212–222 Whitened blocks | 38–46 | W | same definitions of $u_{\mathsf D}$, $u_{\mathsf D\mid\mathsf A}$, stacked block |
| 224–240 Lemma E3 statement | 48–64 | W, X | verbatim, incl. $\delta_n(q,t)=51L^2\sqrt{\{q\log(9p)+t+3\}/n}$; the parenthetical pointer at 238 ("definitions … in Lemma B-des") is dropped (it pointed to the wrong place: the events are defined in `A0d:75–96`; the item still says "the events … of Lemma B-des", which is right after T1's planned merge of `prop:B-conc` into `lem:B-des`) |
| 241–251 E3, probability | 66–74 | W | same computation, same constants ($51^2/2560\ge1$, $9^{q'}$, $5^{q'}$, $3e^{-3}$) |
| 253–255 E3 (i) | 76–78 | W | same |
| 257–262 E3 (ii) | 80–86 | W | same three derivations |
| 265–275 "What the design event gives" | 89–101 | W, X | same four items with labels WF, DG, EC, E, C and constants $g_0=c_\psi/8$, $c_D=g_0/(1+g_0)$, $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$, $B=M_E+M_C$; `\todo` "reconcile" removed and replaced by "(iii) (which gives $\lambda_{\min}(G_T)\ge c_\psi/4\ge g_0$)"; "(iv)$'$" → "(iv)" (erratum G8) |
| 276–279 hypotheses of `lem:B-des` | 90–92 | W | same content (design only; $\beta^*:=\beta$, unit residual variance; A5 for (iii),(v),(C); A6 for (E)), moved before the list |
| 281 §1.3 heading | 103 | – | same |
| 283–300 Lemma SC statement | 105–120 | W | verbatim (a),(b),(c) with $\mathsf b=4LK$, $\varkappa(R_0)=\varkappa+24\mathsf b^3R_0/\sqrt n$, $R_0^2=16\varkappa(2d+x)$, $\sqrt n/(6\mathsf b^3)$, $\sqrt n/(16\mathsf b)$, $3e^{-x}$, $e^{-2R_0^2}$; the displays of (a) and (c) set inline |
| 353–354 Remark SC (1), (2) | 121–122 | I | inside the lemma as two facts: $d+2\sqrt{dx}+2x\le2d+3x$ (so the $2d+3x$ tail), and $R_0^2\le48(d+x)$ from $\varkappa<1+1/(2A)\le\frac32$ (the reason for $\varkappa<\frac32$ is now said: (R2) and $A\ge1$). Later units cite these as "Lemma SC" |
| 354–360 Remark SC (3), (4), (5) | – | T | cut (motivation, provenance, alternative form); label `A4:remSC` removed (rule 3.1) |
| 301 "(Part (c) is proved before (b) …)" | 124 | W | "The proofs run in the order (a), (c), (b)." |
| 303–316 proof of (a) | 126–137 | W | same steps, same constants ($\frac K{2L}$, $\frac L{2K}$, $\sqrt2$, $2k!\mathsf b^k$, $3\mathsf b^3$) |
| 318–330 proof of (c) | 139–150 | W | same ($R_1=4R_0$, $\lambda^{3/2}\le\lambda$, $6\mathsf b^3$, $2^{d/2}2^de^{-3R_0^2}\le e^{-2R_0^2}$, $\frac32d\log2\le R_0^2$) |
| 332–337 proof of (b), truncation | 152–157 | X | same; $\varkappa\ge1$ now named at its two uses, and "$\tau\le\sqrt n/(12\mathsf b^3)\le\sqrt n/(4\mathsf b)$" written (gap G6) |
| 339–350 proof of (b), main step | 159–171 | X, W | same; $\lambda=2\lambda_{\rm LM}/\varkappa(R_0)\in(0,1)$ "because $\varkappa(R_0)\ge\varkappa\ge1$" (G6). The Chernoff inequality at $\lambda_{\rm LM}$ is now a labelled display **(LM)**, `\label{A4:eqLM}`, stated for all real $d>0$, $x>0$ (the arithmetic never used integrality). Rule 3.7 has §2.6 prove the upper Gamma tail "by the Chernoff arithmetic of the proof of Lemma SC(b) at $d=2\nu$": unit `c2g_s2` can cite `\eqref{A4:eqLM}`. The pointer to `lem:B-aux-chi`(a) in the old text is dropped (provenance) |
| 362 §1.4 heading | 173 | – | same |
| 364–371 Lemma PR statement | 175–182 | – | verbatim |
| 372–389 proof of PR | 183–198 | W | same steps and constants ($2\delta$, $\frac{2\delta}{1-2\delta}$, $3\delta$, $(1+3\delta)\delta$, $1+5\delta$) |
| 390 comment after PR | – | T | cut (rule) |

## 2. Named constants and numeric factors (all identical to the old text)

| Item | New line | Old line |
|---|---|---|
| Lemma B: $(1-2\lambda c^2)^{-1/2}$, $1/(2c^2)$, $\sqrt2$, $1/(4c^2)$ | 9–10 | 180–181 |
| Lemma B(b): $\tau\le1$, $2\exp\{-n\tau^2/(640c^4)\}$ | 11–12 | 182–183 |
| Lemma B(c): $2\exp\{-n\tau^2/(2c^2)\}$ | 13 | 184 |
| proof: $\sqrt2\,k!(4c^2)^k$, $(\sqrt2+1)$, $1.21$, $8c^2$, $v=160c^4$, $\mathsf c=8c^2$, $1.21\cdot64\le80$, $\lambda=\tau/(2v)$ | 19–24 | 191–196 |
| Nets: $(1+2/\rho)^d$, $\frac14$-net with factor 2, $\frac12$-net with factor 2 | 29–34 | 203–208 |
| $\delta_n(q,t)=51L^2\sqrt{\{q\log(9p)+t+3\}/n}$, $\delta\le\frac18$ | 51–52 | 227–228 |
| E3 proof: $\tau=\delta/2$, $2560L^4$, $51^2/2560\ge1$, $8L^2$, $9^{q'}$, $5^{q'}$, $p^{q'}$, $3e^{-3}$ | 69–74 | 246–251 |
| E3(i): $2\delta$ | 60, 78 | 236, 255 |
| E3(ii): $[1-\delta-\delta^2,\frac32(1+\delta)]\subseteq[\frac12,2]$; $(1-2\delta)$, $\frac12$; $n(1+\delta)\le2(n-1)$, $n\ge3$ | 80–86 | 258–262 |
| $g_0=c_\psi/8$, $c_D=g_0/(1+g_0)$, $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$, $B=M_E+M_C$; $c_\psi/4$ | 93–100 | 267–274 |
| $\mathsf b=4LK$, $\sqrt n/(4\mathsf b)$, $3\mathsf b^3$, $\varkappa(R_0)=\varkappa+24\mathsf b^3R_0/\sqrt n$ | 110–114 | 286–291 |
| SC(b): $R_0^2=16\varkappa(2d+x)$, $\sqrt n/(6\mathsf b^3)$, $3e^{-x}$ | 116–117 | 293–295 |
| SC(c): $R_0^2\ge4d$, $\sqrt n/(16\mathsf b)$, $e^{-2R_0^2}$ | 118–119 | 296–298 |
| $2d+3x$, $\frac32$, $48(d+x)$ | 121–122 | 354 (Remark (1),(2)) |
| SC(a) proof: $\frac K{2L},\frac L{2K}$, $8L^2$, $8K^2$, $4L^2$, $4K^2$, $\sqrt2$, $2k!\mathsf b^k$, $1/(4\mathsf b)$, $3\mathsf b^3$ | 128–136 | 304–315 |
| SC(c) proof: $R_1=4R_0$, $6\mathsf b^3$, $2^{d/2}$, $2^d$, $e^{-3R_0^2}$, $3/8$, $8R_0^2$, $\frac32d\log2$ | 140–149 | 319–329 |
| SC(b) proof: $5^d$, $\tau=R_0/2$, $\frac14$, $12\mathsf b^3$, $16\varkappa$, $e^{-2d-x}$, $\lambda_{\rm LM}$, $(0,\frac12)$, $6\mathsf b^3\ge16\mathsf b$ | 153–170 | 333–350 |
| PR: $\delta\le\frac18$, $1+5\delta$, $3\delta$, $2\delta$, $(1+3\delta)\delta$, $(1-2\delta)^{-1}\le1+5\delta$ | 175–197 | 365–388 |

No constant was changed, added or removed.

## 3. Lemmas removed, merged, inlined

- Remark `A4:remSC`: removed. Items (1),(2) inlined into Lemma SC (closing paragraph, lines 121–122); consumers:
  Lemma 2.1 proof (old P1:474–475, (S)) and Lemma 3.1 proof (old P1:718–719, (G4$'$)) — they should now cite
  "Lemma~\ref{A4:lemSC}" for both facts. Items (3)–(5) cut.
- Labels kept: `A4:s1`, `A4:s1.1`–`A4:s1.4`, `A4:lemB`, `A4:lemE3`, `A4:lemSC`, `A4:lemPR`, `A4:WF`, `A4:DG`, `A4:EC`,
  `A4:E`, `A4:C`. **New label:** `A4:eqLM` (tag (LM)), for the Gamma upper tail in §2.6 (unit `c2g_s2`).
- Nothing else removed. Lemma B(a),(b),(c) all kept (B(a) used in SC(a); B(b) in E3, (N1$'$), Part II `P2:299`;
  B(c) in E3, (N1$'$)).

## 4. Points I was unsure about / open

1. **Build script on this Windows host.** `bash tex/build.sh unit c2g_s1` fails here with "File `c2g_macros.tex' not
   found": `TEXINPUTS` gets the MSYS path `/c/Users/...` from `pwd`, which MiKTeX does not read. I did not edit
   `build.sh` (not my file). I ran the same steps by hand with Windows paths (`pwd -W`), two pdflatex passes:
   **tex errors 0, no overfull boxes, 4 pages** (page 4 holds 14 text lines, so ≈3.3 pp of content; old §1 ≈3.6 pp).
   Fix for the orchestrator: in `build.sh` use `root=$(pwd -W 2>/dev/null || pwd)`. The old/new full builds only
   worked so far because they cd into `jr` and need no `TEXINPUTS` entry for `tex/`.
2. Undefined references in the unit build (expected, defined in other units/files): `A4:D4`, `A4:eqP0`, `lem:B-des`.
3. Long source lines: 31 lines exceed 130 characters (all long formulas in the old macro style; the old block had 24).
   Wrapping them all would raise the line count by ≈20 without changing pages; left as is.
4. Line count is above the CP-A target (≈170) because the rules keep Lemma B's in-house proof, all of SC's three
   proofs, and add (LM) as a display for §2.6. Pages: ≈3.3 vs 3.6.
5. The phrase "the events $\mathcal E_1$, $\mathcal E_2(q)$ of Lemma~\ref{lem:B-des}" (E3(ii)) relies on T1's planned
   merge of `prop:B-conc` into `lem:B-des` (definitions then inside it); today they sit in the paragraph "Design
   events" before `prop:B-conc` (`A0d:75–96`). If T1 does not merge, write "of Section~\ref{sec:B-cited}".

## 5. Line counts

Old P1:173–390 = **218** lines (≈3.6 pp). New `c2g_s1.tex` = **198** lines (≈3.3 pp; 4 pages in the unit build,
the last one quarter full). Characters: 17,746 → ≈16,700.
