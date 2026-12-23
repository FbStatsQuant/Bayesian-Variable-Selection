# U7 notes (base A6 l.583–676 → `tex/U7.tex`)

Lines: **94 → 84 (−10)**.

## Changes (base line → change, lines saved)
- l.583–597 (Part 3 head, `A6:lem10` environment, `\begin{proof}`): byte-identical. 0.
- l.598 ((H), evidence): unchanged. 0.
- l.602–604 ((H) upper display) → inline, same chain $\{\widehat{\mathrm{PIP}}>a\}=\{\eta_T(f)>0\}=\{z_T\eta_T(f)>0\}\subseteq\{\dots\ge cs\}$; "Since $z_T>0$" kept. −2.
- l.605 **Z2:** "No division by the random $z_T$ occurs." deleted. 0 net (line reflow).
- l.605–606 **Z3:** the (H) lower computation (new $a$, emptiness, $f$, $\Gamma_T(f)=cs$, inclusion) → pointer by $h\mapsto1-h$: $\{\widehat{\mathrm{PIP}}_{r,j}<\PIP_j-s\}=\{\eta_T(1-h_j)>(1-\PIP_j)+s\}$ is the upper event for $1-h_j$ (values in $[0,1]$, $\bar\pi(1-h_j)=1-\PIP_j$), as (B) already did. 0 net (the pointer states the event identity and why the upper case applies).
- l.610–612 ((B) upper event display) → inline, content unchanged. −2.
- l.618–622 (bracket display + $\kappa$ + choice of $\lambda$) → bracket chain inline, same terms; "with $\kappa:=\dots\le1$" joined. −2.
- l.622–623 ((B) lower) → "as in (H), apply this to $h=1-h_j$, for which $P=1-\PIP_j$". 0.
- l.625–628 ((B) evidence, $s\le1$): unchanged. 0.
- l.632–635 **Z5 / PD-T4-1:** the case test now reads as Lean `epsilonStar`: "If $\varepsilon_B\le1$ and $\varepsilon_B\le\varepsilon_H$, then $\varepsilon_\ast=\varepsilon_B$; apply (B) with $s=\varepsilon_B\le1$ … Otherwise $\varepsilon_\ast=\varepsilon_H$; apply (H) …". The (B) branch is now first because the Lean test is on (B). Checked against the statement (04_main_results l.468–472: $\varepsilon_\ast=\min\{\varepsilon_H,\varepsilon_B\}$ if $\varepsilon_B\le1$, $\varepsilon_H$ otherwise): if $\varepsilon_B\le1$ and $\varepsilon_B\le\varepsilon_H$ the min is $\varepsilon_B$; if $\varepsilon_B>1$, or $\varepsilon_B\le1$ with $\varepsilon_B>\varepsilon_H$, the value is $\varepsilon_H$. Same function; statement untouched. The false sentence "then $\varepsilon_B\le1$ by the definition" (fails at $\varepsilon_H=\varepsilon_B>1$) is gone. "Which case holds … not by the run." (l.635) kept. 0.
- l.635–640 **Z4:** count "$2+2p$ events per island, $2R(p+1)$ in all"; union bound "which needs no independence" kept; strict/non-strict bounds kept; means over $r$ folded into one clause; MPM sentence kept. −1.
- l.642–645 (mean square) **Z4:** wording; the layer-cake identity, "finite sum", both Lemma 10 tails for every $s>0$ and $\int_0^\infty4se^{-s^2/\theta}ds=2\theta$ kept. Added the two $\theta$ values ($M^2(T+1)/(2N)$, $4(T+1)M/N$) in the same line, for checkability. 0.
- l.649–652 (bias): wording ("Finally" dropped, "because" → "as"); all three steps and both locked spans kept. −1.
- l.654–657 (bias chain display, pooled): unchanged. 0.
- l.662–669 (Part 4): the single-island bound is now said explicitly ("one island, with no independence, thus gives $\P(S\notin\Sc)\le\{1-\pi_0(S)\}^D$"), "exactly" before the probability dropped; independence via (M3) only for the product. Locked product display kept with its trailing comma and the "using … definition of $M$" line. −1 net after reflow (+1 for the explicit sentence).
- l.671–675 (Best model): unchanged except reflow. 0 (−1 from reflow counted above).

## Self-check
- `\label` count 3 = 3 (`A6:part3`, `A6:lem10`, `A6:part4`), same order; lines 1–14 (heads + `A6:lem10` env) byte-identical to base.
- All 15 `lockspans.txt` spans and 2 `lean_cited.txt` names that occur in the base range are present verbatim (`grep -F`).
- No labelled display in range. LF line ends, no CR; longest line ≤ 175 chars.
- Not dropped: every step listed in the unit task (H)/(B) items, β, ε_H and ε_B equations, E_2, bias chain to $3(T+1)M/N$, Part 4 product bound, count $2R(p+1)$, union bound, the $2\theta$ integral, one island / no independence in Part 4.
- Unsure: none of substance. The (H)-lower pointer relies on Lemma 5 for $1-h_j$ ($\Gamma_T(1-h_j)=c(1-\PIP_j)$), which Lemma 9(a)'s proof already uses in the same form.
