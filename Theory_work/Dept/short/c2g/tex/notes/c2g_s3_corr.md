# Unit `c2g_s3` (§3, Part I(ii)): correspondence notes

Writer: W1-C/W2-s3 (Opus 5.5, effort high), 2026-12-08/09. Old text: `A4_cor2g_part1.tex` (P1) lines 633–960.
New: `Theory_work/Dept/short/c2g/tex/c2g_s3.tex` (N). Rules: `W2_RULES.md`; budget from the orchestrator's message
(at most 20,541 characters by `count.py`).

## 5. Size (put first)

| | lines | words | characters (`count.py`) | pages |
|---|---|---|---|---|
| old P1 633–961 | 329 | 2,245 | 26,335 | ≈5.6 (main.pdf pp 158–163) |
| new `c2g_s3.tex` | 268 | 1,597 | **20,537** (ratio 0.78; budget 20,541) | 5 in the unit build (≈4.5 of text: p. 1 carries the build's section heading, p. 5 is half full) |

Build: `tex errors: 0`, no overfull boxes. The only warnings are undefined `A4:` references to the other units and
undefined outside labels (expected in a unit build).

**Build note (for the orchestrator).** On this machine `build.sh` fails with "File `c2g_macros.tex` not found":
`root=$(pwd)` gives an MSYS path (`/c/Users/...`) that the Windows pdflatex cannot read inside `TEXINPUTS`. I did not
touch `build.sh`. I compiled with a scratch copy whose only change is `root=$(pwd -W)`. That copy is at
`C:/Users/felip/AppData/Local/Temp/claude/be2e5925b4620c8e/31c1958e-3b88-4ff5-80bb-e50eec115037/scratchpad/build_w.sh`.

**Source-only compaction (no change to the output).** To reach the budget, every `\lVert X\rVert` became `\norm{X}`
(`macros.tex:30`, `\newcommand{\norm}[1]{\lVert #1\rVert}`, identical typeset output; 43 replacements), and the
leading indentation of item continuation lines was removed. These save about 310 characters and no page space.
Without them the unit would be at about 20,850 characters (ratio 0.79).

## 1. Correspondence table (old ↔ new)

Kinds: T tangent, D duplicate, I inline, B bookkeeping, W writing, C citation, X explicitness fix.

| step | old P1 | new N | kind | what changed |
|---|---|---|---|---|
| heading | 633 | 3 | — | same |
| provenance + `\Aimp` | 635–637 | — | T | cut (CP_A §3); TODO marker closed |
| assumptions | 638–639 | 4–5 | W, T | "size tail not needed" sentence cut (commentary, restates $\Om^w$) |
| §3.1 constants | 641–658 | 7–24 | — | verbatim; "(the constant of the statement)" dropped |
| 193.9 line | — | 25 | X | new: $\varkappa=1$, $s_0=5$, $A=2$: $j_*=26$, $C_*=184+3\log27=193.887$ (rule; charter §2.4) |
| sequences | 659–670 | 27–37 | D, B | $\tilde\delta_n$ DEFINED as $\varepsilon_2$ at $t=\log n$ (same formula, rule 5); rest verbatim; $\Delta^{\rm s}_n,\omega^{\rm s}_n$ kept (rule 5) |
| "Indeed…" orders | 671–673 | 38–39 | W | one sentence |
| power $\lambda_n$, $\mathfrak q_n$ | 675–677 | 41–43 | — | verbatim |
| $n_{\rm II}$ | 679–689 | 45–56 | X, B | each condition carries a tag naming its uses; "$n\ge5$", "$\log n\ge2$" dropped (rule 6; from $n\ge n_{\rm I}\ge e^8$, stated as "$\log n\ge8$"); "$(Aj_*+j_*+2s+2)\log n\le(\log n)^2$" kept and named at its use |
| standing hypothesis | 700, 771, 791, 830 ("for $n\ge\max\{n_{\rm II},n_c\}$", "on $\mathcal G_n$") | 59, 126 | W | stated once ("From here on…", "every bound on BF, $\Xi$, $\ell$ is on $\mathcal G_n$") |
| $\mathcal G_n$, (G4$'$) | 691–697 | 59–64 | — | same |
| Lemma 3.1 statement | 699–714 | 66–83 | D, X | (S1): "(E0) holds" (A-9); (S2): "(E1$'$), (N2$'$) hold at $t=\log n$" + clause 3 + **(3.1) moved here** from (U2) (rule 10, A-12); (S3)–(S6) same |
| probability | 716–721 | 85–90 | X | radius arithmetic of (G4$'$) written: $R_0^2\le48(s_0+x_G)$, $s_0+x_G\le(Aj_*+j_*+2s+1)\log n\le(\log n)^2$ **by $n_{\rm II}$**; Remark SC (1),(2) inlined ($\varkappa<\frac32$; $d+2\sqrt{dx}+2x\le2d+3x$), since `A4:remSC` is removed |
| (S1) proof | 723–724 | 92 | D | cites (E0) |
| (F$_\lambda$) | 725–738 | 93–99 | D, T | the form through $\mathcal E_2(q)$ (old 737–738), written out in full; $\mathcal E_3(q,\log n)\subseteq\mathcal E_2(q)$ by Lemma E3(ii) (rule 9); the computation at 728–736 is dropped; vector $c\to a$ (rule 2); no `lem:B-floor` pointer |
| (S2) proof | 740–742 | 101–103 | D | cites (E1$'$), (N2$'$); the proof of (3.1) ($\nu\le n$, $n^3\le(n+1)^2(n-1)$) is now here |
| (S3) proof | 744–747 | 105–106 | D | first clause = (E3$'$) at $t=\log n$ (rule 5); second clause same argument |
| (S4) proof | 749–752 | 108–112 | W | the last display is replaced by one sentence giving the same bound: $\lVert\mathsf W_J\rVert^2\le2C_Aj\log n$ and $1+5\delta_n\le2$ bound the cross terms by $j\omega^{\rm s}_n$ |
| (S5) proof | 754–758 | 114–116 | W | arithmetic stated, not re-expanded (the formula of $C_*$ is in §3.1) |
| (S6) proof | 760–765 | 118–122 | W | provenance pointer cut; same display |
| Lemma 3.2 | 768–785 | 125–141 | D, W | same; (3.1) is cited back to (S2) (forward reference removed); "$\ge N/2$" made explicit |
| $\Upsilon$ display | 787–788 | 143–145 | — | same |
| Lemma 3.3 | 790–818 | 147–175 | X, W | (a): radius arithmetic written ($j\le\mbar\le q$, $\bar\varkappa_n\tau_j\le2(8+3A)(c_w+s)(\log n)^2\le C_R^2(\log n)^2$; $\lambda_n\le1$ as $\bar\varkappa_n\ge\varkappa\ge1$); (b) same |
| "Where the rate comes from" | 820–822 | — | T | cut |
| Lemma `A4:cor3.4` | 824–827 | — | T | cut (cited by nothing) |
| §3.4 heading | 829–830 | 177–178 | W | standing hypotheses moved to 126 |
| (U1) | 832–833 | 178 | D | cut; (D11) cited (rule 3.1) |
| (U2) | 834–867 | 180–202 | W, D | statement same; proof compressed; (D5) cited as "lower half, pair $S\subseteq S'$, $g=N\varphi_0^2$" (new (D5) form); (3.1) cited for $B=E_n\ge N/2$; `\Aimp` 835 removed |
| (U3) | 868–876 | 203–211 | W | same steps; `\Aimp` 868 removed |
| "where $\Csel$ enters" | 878–880 | — | T | cut (CP_A §3) |
| Variant | 882–892 | — | T | cut (incl. `\Aimp` 890) |
| Lemma 3.5 | 895–917 | 214–234 | W | same; (U1) → (D11); $\kappa_n$ kept general |
| "enlarged floor needed" | 919–922 | — | T | cut |
| §3.5 set-up | 924–929 | 236–243 | W | the event $\mathcal B_\varepsilon$ (old: "the union of $\mathcal G_n^c$ and the two tail events") is named once and used in (a) and (b) |
| (a) | 931–940 | 245–252 | W, X | "and $\rho_n\le1$" made explicit for $e^{\rho_n}\le e$ in $K_\varepsilon$ |
| (b) | 942–949 | 254–259 | W | same |
| PIP, HPM/MPM | 951–957 | 261–266 | W | same |
| final paragraph | 959–960 | 268 | W | one clause |

## 2. Named constants and numeric factors (all identical to the old text)

| item | new N | old P1 |
|---|---|---|
| $\vartheta$, $j_*=\jzk=\lceil(A+\frac12)s_0/\vartheta\rceil+1$ | 9–10 | 643–644 |
| $C_A=8+3A$, $\tau_j=C_Aj\log n$, $C_*=2s_0+3[Aj_*+s_0+\log(j_*+1)+1]$ | 11 | 645 |
| $c_0^\varkappa=\max\{4\varkappa C_*,32[s_0(A+1)+2]\}$, $\Csel=4\{\max c_0^\varkappa\}^{1/2}$, $c=C_\beta^2/16$, $c'$ | 12–15 | 646–649 |
| $\varphi_0=\varphi/2$, $\eta_n=1/((n+1)N\varphi_0^2)$, $\rho_n=8(M_E+1)/(N\varphi_0^2)$ | 16 | 650 |
| $J_n$, $J^{\rm samp}_n$ | 17–18 | 651–652 |
| $K_{s_0,j_1}=\sum_{i\ge0}(j_1+2+i)^{s_0}2^{-i}$ | 23 | 657 |
| $\tilde\delta_n=44K^2\sqrt{\log n/n}+1.5C_N(q+1)\log n/n$ (= $\varepsilon_2$ at $t=\log n$, P1:427) | 29 | 662 |
| $\delta''_n$ with $44$, $12b_0+8$ | 30 | 663 |
| $\upsilon_n$ with $0.02n+1$, $n^2-1$ | 31 | 664 |
| $\Delta^{\rm s}_n$ (factors 3, 3), $\omega^{\rm s}_n$ (2, 2) | 32–33 | 665–666 |
| $\varepsilon'_n$, $\varepsilon^\flat_n$, $\iota_n$ | 34–36 | 667–669 |
| $\lambda_n$, $\mathfrak q_n$ | 42–43 | 676–677 |
| $C_{\mathfrak q}=c_D^{-1/2}e^{4A\varkappa+1}$ | 47 | 687 |
| $n_{\rm II}$ thresholds $\frac12$, $1$, $1$, $1$, $n/5$, $c'/32$, $4\varkappa$, $(1-\frac1n)$, $0.1$, $\frac14$, $2^{1.5s}$ | 48–55 | 682–687 |
| $x_G=j_*\log p+s_0\log2+\log(j_*+1)+\log n$ | 59 | 692 |
| $12/n$, $9/n$, $3/n$, $3e^{-x_G}$, $48$ | 67, 85–90 | 700, 716–721 |
| $\frac n4$, $\frac n2$, $\frac12$ in (F$_\lambda$) | 95–98 | 737–738 |
| $29K^2$, $4n(M_E+1)$, $6b_0(M_E+1)$, $8n^3$, $n^3\le(n+1)^2(n-1)$ | 72–74, 101–103 | 705–706, 741–742, 863 |
| $2j+3x_j=5j+3j\log p+3\log n$, $2C_Aq\log n$, $2\delta_nK\sqrt{2\log n}$ | 108–112 | 749–752 |
| $a_j$, $e^{\rho_n+j\varepsilon^\flat_n}$, $\frac12(1+\frac{0.02n+1}{n^2-1})$ | 131, 137 | 773, 779 |
| $4e$, $\varsigma_n\le4/\log n$, $e^{4A\varkappa}$, $e^{1.2}$, $\frac12e^{1.3}$, $(\frac14)^{1/2}$ | 150–162 | 793–806 |
| $E_n$, $\frac2{n+1}$, $\frac{2n+1}{(n+1)^2}$, $12b_0$, $8(M_E+1)$, $\frac{V_S}8$, $\frac n5$, $\frac{n^2}{8(n^2-1)}$, $\frac{n^2}{4(n+1)}$ | 181–201 | 836–867 |
| $c'\log n/32$, $s_0(A+1)+2$, $e^{\rho_n}n^{-2}$ | 204–211 | 869–876 |
| $2^{s_0}$, $Z_n$, $2^{1.5s_0}$, $\mathsf e(a)$, $\frac\varkappa2(A-a)$ | 217–233 | 898–916 |
| $\Theta_\varepsilon$, $36/\varepsilon$, $\varepsilon/3$, $K_\varepsilon=2^se(1+\Theta_\varepsilon C_{\mathfrak q})+2^s\Theta_\varepsilon$ | 237–251 | 925–939 |

## 3. Removed, merged or inlined

- Lemma `A4:cor3.4` (P1 824–827): removed, cited by nothing.
- (U1) (P1 832–833): removed; its two uses (Lemma 3.5 proof, and the cut "enlarged floor" paragraph) cite (D11).
- Variant (P1 882–892), "Where the rate comes from" (820–822), "where $\Csel$ enters" (878–880), "enlarged floor"
  (919–922), provenance (635–637): cut, per CP_A §3.
- (3.1): moved from inside (U2) into Lemma 3.1 (S2). Used in Lemma 3.2 and (U2)(iii).
- Remark SC (1), (2): inlined in the probability step of Lemma 3.1 (and used in nothing else in §3).
- Kept as before, per the instructions: Lemmas 3.2, 3.5 (with general $\kappa_n$), items (U2), (U3) with labels
  `A4:U2`, `A4:U3`, $\Delta^{\rm s}_n$, $\omega^{\rm s}_n$, $\delta''_n$.

## 4. Points I was unsure about (for the orchestrator)

1. **Cross-unit names assumed:** (D5) with a "lower half" under the floor on the larger set and general $g$; (D10)
   with general $g$ and bound $\frac n{n+1}[\chi^2+\lVert y_c\rVert^2/((n+1)g)]$; (D1) with the lower bound
   $\frac n{n+1}(1-\frac1{(n+1)g})$; Lemma 2.2 listing (E3$'$) first clause for $1\le t\le(\log n)^2$; (E1$'$) in the
   form "$\le29K^2\sqrt{nt}\le N\varepsilon_1$". If `c2g_s0`/`c2g_s2` word them differently, the citations at N 92–106,
   135–136 and 185–195 need a one-word check.
2. **Remark SC removed:** the (G4$'$) step uses "$R_0^2=16\varkappa(2d+x)\le48(d+x)$ for $\varkappa<\frac32$" and
   "$d+2\sqrt{dx}+2x\le2d+3x$" written out. If `c2g_s1` states these inside Lemma SC(b), they could be cited instead
   (no saving to speak of).
3. **(S4) compression:** the old display
   $(1+5\delta_n)(\lVert\mathsf W\rVert+\Delta)^2\le(1+5\delta_n)\lVert\mathsf W\rVert^2+2(2\sqrt{2C_Aj\log n}\Delta+\Delta^2)$ is
   now a sentence. The bound used there, $\lVert\mathsf W_J\rVert^2\le2C_Aj\log n$, follows from (S4)'s first clause and
   $\bar\varkappa_n\le2$, and $2\sqrt{2C_Aj\log n}\le j\cdot2\sqrt{2C_A\log n}$. It is the same bound, written in fewer words.
4. **$\delta_n$ (rule 4)** is used only by name here; the new definition does not change any step of §3.
5. **The Lemma numbers in the $n_{\rm II}$ tags** are printed via `\ref` (e.g. "[\ref{A4:lem3.3}(a)]"), with one
   note "(Bare numbers: lemmas.)". A style choice that saves characters; it can become "Lemma~\ref{…}" if preferred
   (+~60 characters).
6. No mathematical step of the old §3 was found wrong; nothing was stopped under rule 1.

## Addendum by the orchestrator (2026-12-08, 23:55 CST)
Three wording edits were made at commit eab8942d on the third Fable's advice and re-checked by it: "$\chi^2_J$ of
(E5$'$)"; "$C_N$ of §2.1"; the three tags of $n_{\rm II}$ now read "Lemma~\ref{...}" and the note "(Bare numbers:
lemmas.)" is gone (§4 item 5 above describes the earlier form). Final size: 20,564 characters.

## Conservative M1 edit (2026-12-09, unlocked after Cor 2G Lean freeze; PASSED CT Fable gate `CHECK_CT_P2E_M1.md`)
- Proof of Lemma 3.2 (`A4:lem3.2`, lines 134–138): now instantiates the parameterised display `\eqref{A4:eq2.2}` at
  $g=N\varphi_0^2$ (`\Ar{Flam}` at $J=\emptyset$). No sequence, threshold, power ($\lambda_n$), or $\mathfrak q_n$
  changed; Lean untouched (`lean-cor2g-original` frozen).
