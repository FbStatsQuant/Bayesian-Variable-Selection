# Unit `c2g_s2` (§2, Part I(i)): correspondence notes

Writer: second Fable, 2026-12-08/09. Old text: `A4_cor2g_part1.tex` (P1) lines 392–631, plus (D8) P1 137–146 and
(D9) P1 147–156. New text: `tex/c2g_s2.tex` (N), 250 lines. Kinds: T tangent, D duplicate, I inline, B bookkeeping,
W writing, C citation, X explicitness fix.

Build: `bash Theory_work/Dept/short/c2g/tex/build.sh unit c2g_s2` ends with "(5 pages) tex errors: 0"; no overfull
box. See §4 item 1 for a problem with `build.sh unit` under Git Bash.

## 1. Correspondence table

| Step | Old (P1) | New (N) | Kind | What changed |
|---|---|---|---|---|
| §2 heading, assumptions | 392–397 | 2–5 | T, D | Provenance sentence with its marker (394–396) cut. One standing line "$n\ge\max\{n_{\rm I},n_c\}$ throughout (§0.3)" replaces the hypothesis repeated at 466, 481, 599 |
| §2.1 constants | 399–410 | 7–18 | W | Every formula verbatim (§2 below). "All constants depend only on …" (400) is said once, in the proof of Part I(i) (N 247–249). "Theorem constants" joins the previous bullet |
| Two identities for $\lambda$ | 411–415 | 19–21 | T, W | Same two identities, each with one intermediate expression fewer; "$2A+1-2A\varkappa=2\vartheta$" is the step used. Cut: "nonempty exactly when" and the $\varkappa=1$ values (CP-A §3). Added: "$\lambda\le\lambda\varkappa<1$, as $\varkappa\ge1$" (it was at P1 451) |
| Level (2.1), consequences | 417–422 | 23–28 | — | verbatim |
| Sequences | 423–431 | 29–38 | X | Verbatim except $\delta_n$: $\log(9n^A)$ in place of $\log(9p)$ (rule 4), with the consequence $\delta_n(q,t)\le\delta_n$ for all $2\le p\le n^A$, $1\le t\le(\log n)^2$ |
| $n_{\rm I}$, conditions (a)–(f) | 432–447 | 39–52 | B, X | Conditions verbatim. Each sub-condition carries a bracket "[where used]" (source: `w1/A_linecheck_part1.md` §2.2) |
| Comments on (a)–(f) | 448–453 | 53–55 | D, B | Kept: $n_{\rm I}$ is finite (the sequences tend to $0$; $\lambda\le\lambda\varkappa<1$), what it depends on, $n_{\rm I}\ge e^{s/c_w}$. Cut as restatements: "(a)–(c) are used at every $n$ and every $1\le t\le(\log n)^2$" (now the bracket tags and the statement of Lemma 2.1), "(d)–(f) impose nothing when (2.1) is empty", "$n\ge n_c$ is required" (§0.3) |
| Event $\mathcal E_t$: (D), (N1$'$), (S) | 455–463 | 57–66 | — | verbatim |
| Lemma `A4:lem2.1` | 465–469 | 68–70 | D | Statement: "For $1\le t\le(\log n)^2$: $\P(\mathcal E_t^c)\le9e^{-t}$" (the $n$-range is the standing line; the parenthetical 466–468 is cut) |
| Proof of Lemma 2.1 | 470–478 | 71–81 | X, I | Same three parts and the same count $1+4+\frac6{e-1}$. Remark SC (1), (2) are inline ("$\varkappa<\frac32$", "$d+2\sqrt{dx}+2x\le2d+3x$"). Shown at the point of use: the hypothesis of E3 is (b); $c=K$ by (P0), (R1); $\tau\le1$ by (b); both families lie in sets of at most $q$ candidates; the radius display; its hypothesis is (c) |
| Lemma `A4:lem2.2`, statement | 480–497 | 83–103 | X | Items verbatim, except (E3$'$): the first clause $Q_S\ge N(1-\varepsilon_2)$ is listed among the items valid for $1\le t\le(\log n)^2$; positivity and $\nu/Q_S\le(1+\varepsilon_3)/2$ are for $t$ in (2.1) (rule 5) |
| Proof of Lemma 2.2 | 498–519 | 104–125 | W, X | Same derivation item by item. Added: Lemma PR is used with $\delta=\delta_n\le\frac18$; (a) named in (E0); "$1\le1.7K^2\sqrt{nt}$" and "$29n\le44N$" in (E1$'$); "$1+5\delta_n\le1.7$" in (N2$'$); "$n\le1.5N$" in (E3$'$). In (E2$'$) the quantity $2\lVert\mu\rVert\sqrt{2C_Nt}$ is named $\mathsf m$ (local letter, three uses) |
| §2.4 opening | 521–523 | 127–129 | W | "$J$ as in (S)"; "$\lvert S_J\rvert\le q$" added |
| Step 1 | 525–532 | 131–137 | W, T | First display (528) is inline; the final display is verbatim. "(The weak floor …)" (532) cut. "(WF)" named as the hypothesis of (D10) |
| Step 2 | 534–541 | 139–145 | T | Verbatim hypotheses of SC(c) and the display; the two closing sentences (540–541) cut (CP-A §3) |
| Step 3 | 543–552 | 146–155 | — | verbatim |
| Step 4 | 554–560 | 157–162 | W | Verbatim display ($A_n$, $V$). Cut: "for every data set in the domain", "(If $d_t\ge\bar m_n$ the left side is $0$.)" |
| Step 5 | 562–564 | 164–167 | X | Verbatim display; "$t\ge\log C_5$" named for the last inequality |
| §2.5 far models | 566–575 | 169–176 | X | Verbatim chain and display. The two claims of (D3) that are used are named ($1/w(s_0)\le2(2p)^{s_0}$, $\sum_Sw(\lvert S\rvert)=1$) |
| (D9) laws | 147–153 | 179–184 | I, X | Moved from §0.4 to its single use (rule 8), same name and label. Cites `lem:B-score`(h) (not (g)). "These are laws under the posterior, not under the data" cut |
| (D9) tail bounds | 153–156 | 184–191 | C, X | Statements verbatim. Closures ported from the working sources (§3 below); both markers closed |
| §2.6 good models | 577–591 | 193–206 | W | Bullets verbatim |
| §2.6 assembly | 592–594 | 207–210 | X | The missing line for $C_X$ is written: $\lVert\hat\mu-\mu\rVert^2\le2\lVert X_{c,S}(\theta-\hat\theta_S)\rVert^2+2\lVert M_Sy_c-\mu_c\rVert^2\le4(2C_d+4)t+4(C_P+\Lambda)t\le C_Xt$, with $v\le2$, and $C_v\le C_X$. The displayed supremum is now the sentence "$\Pi^w(\mathrm{Bad}_X\mid S,y)\le3e^{-t}$ for every good $S$" |
| Proposition `A4:propXw` | 596–605 | 212–220 | D | Statement verbatim except the $n$-range (standing line). Proof: one clause added (the posterior is defined by (E0), (E2$'$)) |
| "No model above $\bar m_n$ …" | 606 | — | T | cut (CP-A §3) |
| (D8) | 137–146 | 223–230 | I | Moved to §2.8 (rule 8), same name and label. The bound, $\Delta$, and the in-sample identity verbatim; the sentence on where `lem:B-hell`(b) is stated is cut (provenance) |
| Window inequality | 608–617 | 232–238 | D | The definition of $\Delta$ is no longer repeated (it is in (D8)). First display inline; the $d_H$ display verbatim |
| "(For the uncapped posterior …)" | 619–620 | — | T | cut (CP-A §3) |
| Proof of Part I(i) | 622–631 | 240–250 | W, X | $n_0(M)$ and the display $5e^{-t}=5n^{-4c_HM}\le n^{-c_HM}$ verbatim. Why (2.1) holds is now stated ($M\ge C_\star^2M_{0\star}$; $\log n\ge M/C_\star^2$). The dependence sentence is kept; "$n_0(M)\ge e^{s/c_w}$" is cut here (it is in §2.2 for $n_{\rm I}$) |

## 2. Named constants and numeric factors (all identical to the old text)

| Constant or factor | New line | Identical to P1 line |
|---|---|---|
| $M_E$, $M_C$, $B$, $g_0$, $c_D$, $\rho_w$ | 9–10 | 402 |
| $\vartheta$, $\lambda$, $\Gamma$, $C_j$ | 11–12 | 403–404 |
| $C_N=34+21A$, $C_d$, $C_P$, $C_x$, $\Lambda$, $C_Q$, $\bar b=0.04(M_E+1)$, $C_\beta'$ (with $29K^2$), $C_v$, $C_X$ | 13–15 | 405–407 |
| $C_\star$, $C_5=16\cdot4^se^{\rho_w}$, $M_{0\star}=\max\{16,(A+1)s,\log C_5\}$ | 16 | 408 |
| $c_H=1/(4C_\star^2)$, $M_0=\max\{1,C_\star^2M_{0\star}\}$ | 17 | 409 |
| (2.1) | 26 | 420 |
| $j_1$, $d_t$ | 30 | 424 |
| $\delta_n$: factor $51L^2$, "+3" | 31 | 425, **except** $\log(9n^A)$ for $\log(9p)$ (rule 4) |
| $C_R=\{48[(c_w+s)(A+2)+1]\}^{1/2}$, $\bar\varkappa_n$ (factor $24\mathsf b^3$) | 33 | 426 |
| $\varepsilon_1$ (44), $\varepsilon_2$ (1.5), $\varepsilon_3$ (0.02) | 34–35 | 427–428 |
| $\Delta_n$, $\omega_n$, $\lambda_2$ | 36–37 | 429–430 |
| (a)–(f): $e^8$, $2s$, $\frac18$, $640K^4$, $6\mathsf b^3$, $2$, $6C_N$, $\frac12$, $2N$, $8n/\Lambda$, $1-\vartheta/(4A+2)$, $2\rho_w$, $n^{\vartheta/(4\varkappa)}$, $2$ | 42–51 | 438–446 |
| $x_d$; (N1$'$): $\sqrt{640K^4nt}$, $2K^2t$; (S): $2d+3x_d$ | 58–65 | 456–462 |
| Lemma 2.1: $9e^{-t}$; $48$; $3e^{-x_d}$; $\frac6{e-1}$; $4e^{-t}$ | 69–80 | 466–477 |
| (E1$'$): $29K^2$; (E2$'$): $\frac12$, $2(M_E+1)$; (E5$'$): $1+5\delta_n$ | 88–102 | 485–495 |
| Proofs: $25.3$, $1.7\cdot2$, $3.4\{10d+6Ad\log n+8t\}$, $1.5M_E$, $2(2q+3q(A\log n+1)+3(\log n)^2)$, $3\delta_nK\log n$ | 106–124 | 500–518 |
| Step 2: $e^{\rho_w}(\Gamma^{j/2}+1)$, factor 2; Step 3: $4e^{\rho_w}$, $\tilde q$, $2e^{-4t}$; Step 4: $A_n\le2\cdot4^{s_0}e^t$; Step 5: $e^t\cdot2\cdot4^{s_0}e^t\cdot4e^{\rho_w}\cdot2e^{-4t}\le C_5e^{-2t}$ | 139–167 | 534–564 |
| §2.5: $\Lambda t/4$, $2N$, $(\log2)\Lambda t/16$, $3t$, $2(2p)^{s_0}(n+1)^{s_0/2}e^{-3t}$, $2^{s_0+1}e^{-2t}$ | 170–176 | 567–575 |
| (D9): the three tail bounds | 185–186 | 154–156 |
| §2.6: $2(C_P+\Lambda)t$, $C_Qt$, $6\sqrt{nt}$, $1-2e^{-t}$, $(2C_d+4)t$, $3e^{-t}$ | 195–210 | 580–594 |
| Proposition: $5e^{-t}$, $10e^{-t}$ | 214–215 | 600 |
| $C_\star^2t/n$ display; $n_0(M)$; $5n^{-4c_HM}$, $10n^{-4c_HM}$, $n^{3c_HM}\ge10$ | 237–247 | 616–629 |

No named constant, displayed factor, threshold condition or intermediate sequence differs from the old text, except
the one symbol in $\delta_n$.

## 3. Lemmas and items removed, merged, inlined or moved

| Item | Fate | Used at |
|---|---|---|
| (D8) | moved from §0.4 into §2.8, same label `A4:D8` | N 236 (window inequality) |
| (D9) | moved from §0.4 into §2.6, same label `A4:D9` | N 199, 205 |
| Remark `A4:remSC` (1), (2) | inline in the proof of Lemma 2.1 (N 75–78) | — |
| Closure of (D9)(iii), chi-square bound | **ported** from `Theory_work/Wave3/W3-T03ACC/sources/P1/PROOF_v3.tex`:148 (`lem:chi`(a)): $\E e^{\chi^2_r/4}=2^{r/2}\le2^{d/2}$ and Markov. Same words | N 190–191 |
| Closure of (D9)(i), (ii), Gamma tails | **ported** from `Theory_work/Wave3/W3-DIST/lemmas/X.md`:27 ((F1)): the cumulant $\log\E e^{u(\mathsf G-\nu)}=-\nu\log(1-u)-\nu u$, bounded by $\nu u^2/2$ for $u<0$ (lower tail, Chernoff at $\lambda=\sqrt{2x/\nu}$) and used at $u=2\lambda_{\rm LM}$ for the upper tail. The source finishes the upper tail by citing Boucheron–Lugosi–Massart §2.4; here the last step is display `A4:eqLM` of unit `c2g_s1` at $d=2\nu$ (the same Chernoff arithmetic, in-house), as rule 7 prescribes. This is the same computation as `w1/A_linecheck_part1.md` §1.3(d) | N 187–190 |
| Nothing else is removed or merged in this unit | | |

Labels defined in this unit: `A4:s2`, `A4:s2.1`–`A4:s2.8`, `A4:eq2.1`, `A4:lem2.1`, `A4:lem2.2`, `A4:propXw`, and the
items Dev, N1p, S, E0, E1p, N2p, N3p, E2p, E3p, E4p, E5p, D8, D9. Labels of other units that this unit cites (22):
`A4:lemB`, `A4:lemE3`, `A4:lemSC`, `A4:lemPR`, `A4:eqLM`, `A4:eqP0`, `A4:eq0.1`, `A4:eq0.2`, `A4:s0.1`, `A4:s0.2`,
`A4:s0.3`, `A4:s1.2`, D1, D2, D3, D4, D10, D11, WF, DG, E, C. Outside labels: `lem:B-score`, `lem:B-hell`.

## 4. Points I was unsure about, and things the orchestrator should know

1. **`build.sh unit` fails under Git Bash on this machine as it stands**: `TEXINPUTS=".;$jr;$here;"` is built from
   `$(pwd)`, which is a POSIX path (`/c/Users/...`); MiKTeX does not read it, and `c2g_macros.tex` is not found. It
   works unchanged when `pwd` returns a Windows path:
   `pwd() { builtin pwd -W; }; export -f pwd; bash Theory_work/Dept/short/c2g/tex/build.sh unit c2g_s2`.
   I did not edit `build.sh`.
2. **Length budget not met.** `count.py`: old 21,904 characters, new 19,923, ratio 0.91; budget 0.88 = 19,275.
   Printed length (one pdflatex pass, same preamble, measured by `\pagetotal`): old §2 with (D8), (D9) = 5.02 pages,
   new = 4.41 pages, ratio 0.88. The unit carries text that the old one did not have: the bracket tags (about 330
   characters), the closures of (D9) (about 420), the line for $C_X$ and the other explicitness fixes (about 450).
   What would have to go to reach 19,275 characters, in my order of preference:
   (i) the in-sample identity of (D8) (about 330 characters), if T1 states `lem:B-hell`(b) for an arbitrary residual
   vector (CP-A §8, request 1), so that it can be cited;
   (ii) the bracket tags of (a)–(f) (about 330), which exist in full in `w1/A_linecheck_part1.md` §2.2;
   (iii) markup only: literal section numbers (`\S2.4`) for `$\S\ref{A4:s2.4}$` (about 230; loses hyperlinks).
   I did not cut any justification to get closer.
3. **`\norm`.** I use the paper's macro `\norm{·}` (`macros.tex`:30, $=\lVert\cdot\rVert$) as unit `c2g_s1` does; the
   old file writes `\lVert·\rVert`. The printed output is identical. Units `c2g_s0`, `c2g_s3` still write `\lVert`.
4. **Bracket tags use plain names** "E3", "SC", "PR" for the lemmas of §1 and "\S2.5" for sections (as in the
   orchestrator's example), not `\ref`. One clause says so (N 40).
5. **Hypotheses in lemma statements.** Lemmas 2.1, 2.2 and the Proposition no longer repeat
   "$n\ge\max\{n_{\rm I},n_c\}$"; it is the standing line N 4–5 and the last sentence of §0.3 in `c2g_s0`. Unit
   `c2g_s3` cites Lemma 2.1 "at $t=\log n$", which reads correctly with the new statement.
6. **(E3$'$).** Its first clause is valid for $1\le t\le(\log n)^2$ with no new condition: its proof uses (D1), (0.1),
   (E1$'$), (N2$'$) and $n\le1.5N$ only. Positivity uses (d) ($\varepsilon_2\le\frac12$), so it stays under (2.1); §3
   gets positivity from its own condition $\tilde\delta_n\le\frac12$.
7. **Dependence of `A4:eqLM`.** (D9)(i) cites display `A4:eqLM` of `c2g_s1`, which is stated there "for all real
   $d,x>0$" (checked in `c2g_s1.tex`:143–147). If that wording changes, (D9)(i) must be revisited.
8. **Proof reading of the final file.** After the last edits I re-read the whole unit once against P1 and against my
   line check. Three justifications that I had dropped in the compression were put back ("$1+5\delta_n\le1.7$",
   "$s_0\log n\le t$", "$n\le1.5N$") and one that the old text left implicit was added ("$t\ge\log C_5$"). Steps left
   exactly as implicit as in the old text: $A_n\le2\cdot4^{s_0}e^t$ (from $n^{(A+1)s_0}\le e^t$ of N 28), the last two
   inequalities of the §2.5 display, and $t\lambda_S/4$ from the four entries of $\Lambda$; their suppliers are rows
   11–13 of `w1/A_linecheck_part1.md` §2.4.

## 5. Line counts

| | Lines | Words | Characters (`count.py`) | Pages |
|---|---|---|---|---|
| Old: P1 392–631 + 137–156 | 260 | 1,929 | 21,904 | 5.02 |
| New: `c2g_s2.tex` | 250 | 1,636 | 19,923 | 4.41 |
| Ratio | 0.96 | 0.85 | 0.91 | 0.88 |

Target of the brief: about 215 lines; budget of the orchestrator: 19,275 characters. Neither is met; see §4 item 2.

## Addendum by the orchestrator (2026-12-08, 23:55 CST)
One clause was added at commit eab8942d on the third Fable's advice and re-checked by it: in (D9)(ii),
"($\log(1+\lambda)\ge\lambda-\lambda^2/2$)". Final size: 19,965 characters.

## Conservative M1 edit (2026-12-09, unlocked after Cor 2G Lean freeze; PASSED CT Fable gate `CHECK_CT_P2E_M1.md`, R4 applied)
- §2.4 intro + Step 1 (lines 128–141): extracted the parameterised superset-BF bound `\eqref{A4:eq2.2}` (tag `(2.2)`,
  floor $g$ as parameter) and deduced Step 1 from it at $g=g_0$. No sequence, threshold, power ($\lambda$), or
  $\lambda_2$ changed; Lean untouched (`lean-cor2g-original` frozen).
