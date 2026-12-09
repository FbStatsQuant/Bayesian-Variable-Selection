# T1_core: notes (writer W1, Team T1, 2026-12-08)

Unit: fixed designs, conditions (E), (C), (ND), $m_n(t)$; Lemma `lem:B-aux-ridge`; constants; Lemma `lem:B-aux-core`
and its proof. File: `T1_core.tex` (301 lines). Compiles with the paper preamble: **0 errors**; the 19 undefined
references are all to labels outside the unit (`lem:B-score`, `-det`, `-chi`, `-prior`, `-tail`, `-mix`,
`sec:model`). Measured with `measure.py` plus a 11-line shim (A0_preliminaries l.7–17: the guarded `definition`
environment and `\providecommand`s, which the paper loads before A0d and `measure.py` does not):

| | tex lines | pages (`measure.py`) | printed, by the last page's fill (pdftotext) |
|---|---|---|---|
| Source (A0d 18–25, 48–73; A0i 141–160, 402–683; assembled in scratch) | 339 (≈ 329 in scope: the A0d block also holds (F$_\lambda$), (F$_w$), (BM), $J^{\rm samp}_n$) | 6 | ≈ 5.5 pp (≈ 5.3 pp in scope) |
| New `T1_core.tex` | 301 | 5 | ≈ 4.6 pp |

**Target not reached.** The brief's target was 265–280 lines; I stop at 301 (−28 in scope, ≈ −9%; ≈ −0.7 pp).
The audits' larger savings came from moves that the rulings reject or that lie outside this unit: K2/B2(b) (fewer
constants), B5 ($\mathsf W_J$), N1 (notation shared with Lemma B-aux-fd), D1 (superset device moved to the prior
lemma), C1 (Gamma tail by citation). What remains is prose; every further cut I looked at would either drop a
justification of an inequality or turn a display that carries a bound into run-on text. No mathematics was touched to
get here.

## (a) Old ↔ new correspondence

Old line numbers are those of the files as they stand now (ZB_core.md's A0i numbers are 4–6 lines off after later
edits).

| Item | Old (file:lines) | New (T1_core.tex:lines) | Kind | Why the mathematics is unchanged |
|---|---|---|---|---|
| Fixed designs | A0d:18–25 | 3–9 | WRITING | Same definition, data model, null-event convention, invariance in $\alpha^*$. $K:=\min(p,\lfloor n/2\rfloor)$ moved here from Def. B-fd's preamble (same value) |
| Conditions (E), (C), (ND) | A0d:48–56 (+ 57–64 not taken) | 11–26 | UNCHANGED (subset) | Same three conditions, same constants, same display. (F$_\lambda$), (F$_w$), (BM) and $j_0$ are Theorem 2's and stay in `def:B-fd` |
| $m_n(t)$ | A0d:67–72 | 21–25 (`T1s:mn`) | UNCHANGED | Same formula; $J^{\rm samp}_n$ (Theorem 2) not taken |
| Ridge lemma, statement | A0i:141–152 | 28–39 | UNCHANGED | Verbatim, general $c$, items (a), (b) with their letters |
| Ridge lemma, proof | A0i:154–160 | 41–48 | WRITING | Same completing-the-square and same three monotonicity facts; "the range claim is clear" replaced by its one-line reason (columns centred) |
| Roadmap | A0i:402–406 | — | TANGENT | Navigation only |
| Constants, `eq:B-aux-CX` | A0i:408–426 | 50–63 | UNCHANGED (layout) | All values $C_{X,1}$–$C_{X,8}$, $C_X$, $M_X$, $b_\pm$, $\mathsf c_A$ verbatim; two rows of the `gathered` joined |
| $\kappa_0$ | A0i:409, 432–437, 444 | 50, 66–72, 82 | TANGENT (lead's order: R3 hold lifted) | Theorem 1 uses $\kappa_0=\frac12$ only. $n^{\kappa_0}\ge C_{X,7}^2\to\sqrt n\ge C_{X,7}^2$; "at $t=n^{1-\kappa_0}$" → "at $t=\sqrt n$"; range $t\le\sqrt n$; $t/n\le n^{-1/2}$. $C_X$, $M_X$ never involved $\kappa_0$; $n_X$ is the present $n_X$ at $\kappa_0=\frac12$. Every constant keeps its value |
| $\eta_1,\eta_2,\mathsf u_{n,t}$ | A0i:427–431 (display) | 64–65 (inline) | WRITING | Same definitions |
| `eq:B-aux-nX`, finiteness, dependence sets | A0i:432–437 | 66–71 | UNCHANGED (+ $\kappa_0$) | Same three conditions and same floor $\max\{e^8,2\bar s,4(\bar{\mathsf B}+1)\}$; $n_X$ now depends on $(\bar s,A,\mathsf B,\mathsf B',c_D)$ |
| `eq:B-aux-sandwich` and its check | A0i:437–440 | 71–78 | UNCHANGED | Same four inequalities; same five-item justification ("Indeed" folded into "because") |
| Lemma statement | A0i:442–455 | 80–90 | WRITING (+ $\kappa_0$) | Same hypotheses, same three clauses of $\mathcal U_t$ (display → one sentence), same conclusion $\P_e[\Pi(\mathcal U_t)>e^{-t/2}]\le2e^{-t/2}$ |
| Notation | A0i:458–470 | 93–104 | WRITING, DUPLICATE | Same objects $\mathsf e,\mathsf y,\hat b,\mathsf Q_S,\mathsf d_S,\mathsf q(S)$, $\Sz\in\Om$, $\Pi(S)\le\mathsf q(S)/\mathsf q(\Sz)$, null event, measurability, $t\ge\max\{16,\log n\}$, $\log n\ge8$. The four sentences on $e$ vs $\mathsf e$ → one (reason: column spaces and $\mu$ in $\one^\perp$; same three invariant quantities listed) |
| Step 1 | A0i:472–490 | 106–120 | WRITING | Same substitution $\phi=\vartheta^*_S+\phi'$, same two-sided bound with $\mathsf M^{(1/2)}$, $\mathsf M^{(2)}$, same $\mathsf Q_{\Sz}\le\norm{\mathsf e}^2+\bar{\mathsf B}$, same $\mathsf W_J$ and $0\le\mathsf Q_{\Sz}-\mathsf Q_{\Sz\cup J}\le e^\top\mathsf W_Je+3\bar{\mathsf B}$ (last display inlined) |
| Step 2: (G1)–(G3), $\P_e(\mathcal G_t^c)\le4e^{-t}$ | A0i:492–507 | 122–137 | WRITING, BOOKKEEPING | Same three events and levels; same per-event bounds $2e^{-t}$, $0.59e^{-t}$, $1.17e^{-t}$ kept as inequalities; same union bounds (over the $\le p^k$ sets of each size) |
| (2a)–(2c) | A0i:508–527 | 138–155 | UNCHANGED (one display inlined in (2b)) | Same statements, same justifications |
| Classes $\mathcal M_1$–$\mathcal M_4$ | A0i:528–530 | 156–158 | UNCHANGED | Same four classes, same cover by (2c) |
| Step 3 ($\mathcal M_1$) | A0i:532–561 | 160–188 | WRITING | Same $\mathsf f$, $\mathsf H_t$, $\mathcal H_1$, Markov, same lower bound on $\mathsf q(\Sz)$, same $\Gamma$ inequality, same $c_\sharp<52$ and $t\ge5+\bar{\mathsf B}\ge\log52+b_++\bar{\mathsf B}/2$ |
| Step 4 ($\mathcal M_2$) | A0i:563–609 | 190–234 | WRITING | Same $\mathsf Y_t$, $\mathsf A_n$, $\mathcal H_2$; same superset device (prior(a), det(b), ridge(b)) with the $2^{\sz}$ multiplicity; same fractional moment at $\mathsf c_A$, Gaussian MGF, (ND) + Jensen, tail(c), exponent $-\frac14$, $\mathsf v_n$, geometric sum, subadditivity, Markov, $C_{X,8}e^{-2t}\le e^{-t}$. The displayed claim $\P_e(\mathcal G_t\cap\mathcal H_2^c)\le C_{X,8}e^{-2t}\le e^{-t}$ inlined |
| Step 5 ($\mathcal M_3$) | A0i:611–634 | 236–256 | WRITING | The expansion of $\mathsf Q_S$ and the two lower bounds merged into one chain with the same terms; same bracket $\ge\frac14$, same $2\hat b+\mathsf Q_{\Sz}\le2n$, $\log(1+x)\ge x\log2$, $e^{-3t}$, same final sum $4\cdot2^{\bar s}e^{-2t}\le e^{-t}$. Added (made explicit): $\mathsf d_S>C_{X,5}t\ge C_{X,5}$, which is what bounds $\bar{\mathsf B}$ by $\mathsf d_S\bar{\mathsf B}/C_{X,5}$ |
| Step 6 ($\mathcal M_4$) | A0i:636–675 | 258–294 | WRITING | Same conditional laws (B-score(h)); Centre $2(C_{X,3}+C_{X,5})t$; Scale $C_{X,6}t$ and $(2b_++C_{X,6}+5)\sqrt{nt}$ (display inlined); Variance: same $\mathsf G_1+\mathsf G_2$ split, $1-3e^{-t}$, $6\sqrt{t/n}\le\frac12$, $C_{X,7}\sqrt{t/n}\le1$; Coefficients $2\abs S+3t\le71t$; same $4e^{-t}$ |
| Step 7 | A0i:677–682 | 296–301 | UNCHANGED | $7e^{-t}\le e^{-t/2}$ ($t\ge16$); $6e^{-t}\le2e^{-t/2}$ |

## (b) Lines before → after, per item

| Item | Before | After |
|---|---|---|
| Fixed designs paragraph | 8 | 7 |
| Conditions + $m_n(t)$ (in scope) | ≈ 19 (A0d 48–56, 67–72, + definition frame) | 16 |
| Ridge lemma + proof | 20 | 21 (one line longer: the range claim now has its reason) |
| Roadmap | 5 | 0 |
| Constants block (CX, $\eta$, nX, sandwich) | 33 | 29 |
| Lemma statement | 14 | 11 |
| Notation | 13 | 12 |
| Step 1 | 19 | 15 |
| Step 2 (events, (2a)–(2c), classes) | 39 | 37 |
| Step 3 | 30 | 29 |
| Step 4 | 47 | 45 |
| Step 5 | 24 | 21 |
| Step 6 | 40 | 37 |
| Step 7 | 6 | 6 |
| Blank lines, header comment | — | rest |
| **Total in scope** | **≈ 329** | **301** |

## (c) Removed, with the reason
- The roadmap paragraph "Proposition B-contract: a fixed-design bound and a transfer inequality" (A0i 402–406):
  TANGENT (navigation; the placement of the lemmas will be set by the assembly writer).
- $\kappa_0\in(0,1)$: TANGENT, on the lead's order (R3 hold lifted). Only $\kappa_0=\frac12$ is consumed.
- Three of the four sentences on $e$ versus $\mathsf e$ (A0i 468–470): DUPLICATE; one sentence gives the reason
  and the same list of invariant quantities.
- Displays turned into inline text (no content lost): $\eta$'s, $\mathcal U_t$, the $\mathsf W_J$ bound, the (2b)
  chain, the $\mathcal H_2$ claim, the first Step 5 display (merged), the Scale bound.
- Not taken from A0d (Theorem 2's, not this unit's): (F$_\lambda$; $\varphi_0$), (F$_w$; $g_0$), (BM; $c_{\rm bm}$),
  $j_0$, $J^{\rm samp}_n$, and the sentence "Two further objects …".

## (d) Labels
- Kept: `lem:B-aux-ridge`, `eq:B-aux-CX`, `eq:B-aux-nX`, `eq:B-aux-sandwich`, `lem:B-aux-core`.
- Created: `T1s:mn` (display of $m_n(t)$, as ordered); `T1s:def-fd` (the definition with (E), (C), (ND) only).
- Not carried: `def:B-fd` (it stays with Theorem 2's full definition in A0d). **Redirect needed**: A1_thm1 l.84–85, 92,
  A0b l.98, 120, A0e l.6 cite `def:B-fd` for (E), (C), (ND); they should cite `T1s:def-fd` (or the joint cell decides
  to keep one definition with the T1 items first under `def:B-fd`).
- Cited, not defined here (expected undefined in the unit build): `lem:B-score` (a), (b), (e), (f), (h);
  `lem:B-aux-det`(b); `lem:B-aux-chi`(a); `lem:B-aux-prior`(a); `lem:B-aux-tail`(a), (b), (c); `lem:B-aux-mix`;
  `sec:model`.

## (e) Doubts and findings
1. **Definition label** (see (d)): splitting `def:B-fd` needs a decision by the joint cell; I did not reuse the old
   label to avoid a duplicate label when both units are compiled.
2. **Step 5, implicit step in the source.** The bracket $\{\dots-\bar{\mathsf B}/C_{X,5}\}$ needs
   $\bar{\mathsf B}\le\bar{\mathsf B}\,\mathsf d_S/C_{X,5}$, i.e. $\mathsf d_S\ge C_{X,5}$, which follows from
   $\mathsf d_S>C_{X,5}t$ and $t\ge1$. The source left this implicit; I wrote "$\mathsf d_S>C_{X,5}t\ge C_{X,5}$". Not
   an error; no constant moves.
3. **(G3) union bound.** The source's "$2e^{-t-1}\sum_{k\ge0}e^{-k}$" silently counts at most $p^k$ sets of size $k$
   ($e^{-x_k}p^k=e^{-t-1-k}$); I named the union over sizes. Same bound.
4. **$C_T$.** The brief mentions $C_T$ with the constants block; $C_T$ is not in A0i's block. It is defined in A0d
   l.141 (`prop:B-contract`) and listed in A0b l.132; not in this unit.
5. **Line target.** See the top: 301, not 265–280, without touching the mathematics.
