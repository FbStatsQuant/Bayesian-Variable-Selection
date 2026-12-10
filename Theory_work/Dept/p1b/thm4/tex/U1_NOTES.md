# U1 notes (base A6 l.1-146 -> tex/U1.tex)

Line count: **146 -> 132 (-14)**. Target was -17..-20; the rest could not be reached without touching locked text
(l.13-17 are left to the citation unit, l.40-83 and l.91-118 are locked) or without dropping content.

| Base line | Change | Saved |
|---|---|---|
| 2-3 | two comment lines merged into one (dropped "Sections 1.3 and 2.2 of the source" and "Self-contained: no other checked file is cited", which is no longer true after the Section 2 pointer) | 1 |
| 9-12 | resolved `\todo` and its blank line removed (Z1) | 4 |
| 22-36 | recalled objects, score display, prior and start law replaced by one pointer paragraph to `eq:HS`, `eq:score`, `eq:posterior`, `eq:summaries`, `eq:start`, `eq:Mn`, `eq:recursion` (Z1). It names $G_S,z_S,H_S,Q_S,a_0,b_0,m,\varpi,w,Z,\PIP_j$, HPM, MPM, $\succ$, $r,\gamma_0,\bar Z_0,\pi_0,d,M_n,e_b$, backward sampler. It keeps what differs from Section 2: $p=\pret$, $y=\ty$, $F_b,k,j$ in Lemma 0 = $\Phi_b,a,u$, $K$, $\Omega$, $J$, and the temperature $\varphi$ (Section 2: $\xi$) with $\gamma_\varphi$, $q_\varphi$, $q_0=\pi_0$, $q_1=\pi$. Dropped: the $m(S)$ display, standardisation divisor, $\nu$, "$\pi=3.14$", $Z=m(\emptyset)\bar Z_0\pi_0(e^d)$ and the $M_n$ formula (both are re-derived at l.167-171, `A6:e-pos`), and the first copy of $\mu(f)$ | 7 |
| 36 (tail)-38 | "The blocks partition ..." kept word for word; rejoined the short line l.36 with l.37 | 1 |
| 85-89 | unchanged | 0 |
| 125-130 (C3) | wording tightened ("Indeed" -> colon; the three probability families and the Borel conclusion unchanged); content, head and Borel claim fixed | 0 |
| 122-134 (C1)-(C2), (C4) | heads and content unchanged; (C4) $\bar\kappa(T,N,L)$ bound verbatim | 0 |
| 135-136 | Z5 / PD-T4-2: "The compulsory scoring of the start draws and the independence proposals (S5) is a deterministic function of the results, and so is the recording (S4)." The S6 sentence is unchanged | 0 |
| 138-144 | conventions: one copy of $\mu(g)$; $\mu P$, $Pg$, $\lVert g\rVert_\infty$ on one line; the list of elementary inequalities shortened to a clause | 2 |

Checks run (base = `git show 757c3eab:...A6_thm4.tex | sed -n 1,146p`):
- l.40-83 and l.91-118 appear byte-identical in U1.tex.
- the `\label` list is identical in the same order (`app:thm4`, `A6:setting`, `A6:lem0`, `A6:def-island`).
- no string of `tools/lean_cited.txt` or `tools/lockspans.txt` that occurs in l.1-146 is lost.
- LF line ends; no `\todo` left.

Unsure / for the manager:
- Section label used for the pointer is `sec:model` (Section 2 title label). `\pret` and `\ty` are defined in `main.tex`.
- The statement-side wording "(S5) ... deterministic" is rewritten as PD-T4-2 asked, and I did not add a pointer to l.904-909.
- The self-containment paragraph (l.13-17) is untouched. After the citation unit changes it, the sentence "from Durrett only ..." and the comment "no other checked file is cited" (now only in my merged comment line, dropped) are the manager's call.
- `\todo` removal also removes the only mention of "Section 3" linking of (D),(I1)-(I5),(S1)-(S6); those labels are still cited as plain text.
