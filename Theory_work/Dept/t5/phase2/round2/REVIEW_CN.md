Overall: Both required fixes (J5-1, J5-2), all ten nitpicks (N5-1 to N5-10), and the readings (R-B) and (R-C) are fixed cleanly, §§1–3 are byte-identical to round 1, and no statement- or step-breaking issue remains.

## Fix-check table

| Item | Status | One-line reason (location) |
|---|---|---|
| J5-1 | FIXED | Readings (R-B), (R-C) and one-island Lemma M with (a), (b), one-island independence proof, nonnegative/data-bounded extensions, $J_n$ measurability, Borel-piece joint measurability, and full use audit all in place; vector-of-streams form not used (§4.0 L326–352, §4.2 L489, §4.8 L794, §9 item 1 L983–988). |
| J5-2 | FIXED | $n_C\ge\max\{n_D,n_\beta,2(s+u)\}$ with explicit verified deterministic tests for (C.4)–(C.9), deterministic remainders $d_n^*,q_n^*$ via (f) and (g), $n\ge n_\beta$ noted in (A1), probability bound "for $n\ge n_C$" in statement, nonzero-residual guard in (C.4)(d), $(n-1)\lambda_n\ge1$ in (C.5), $\ell_n\ge1$ in (C.8), and three onsets in §9 item 6 (§4.5 L574–576, L629–635, L642–646, L656, L674, L683, L701–712; §9 item 6 L997–999). |
| N5-1 | FIXED | Last bullet of "Where Lemma M is used" records inherited models in $\mathcal S$ and that T(4)–(5), C1, C2, V's scoring implication, Corollary S, and Corollary G use event inclusions as in `THM4.md` §3.12 (§4.0 L351). |
| N5-2 | FIXED | Target outside $\Omega$ convention and triviality of capped bounds / emptiness of parts 4–5 / vanishing probability of $\{z_n\notin\Omega\}$ added (§4.0 L353; §8 item 15 L976–979). |
| N5-3 | FIXED | Proposition X stated for every $s\ge2,A\ge1,C_\beta>C_{\rm sel}(s,A)$; $s=1$ open sharpening recorded with signed note (i) verbatim unchanged (§2.2 L203–210; §5 L833–842, L861–865; §9 item 7 L1000–1001). |
| N5-4 | FIXED | (E7) added and cited for capped expectations (§4.9 L820–821; §4.2 L489, L498; §4.8 L794); (E2), (E1) cited in (C.6)–(C.7) (§4.5 L660, L670); uniformity-in-$n$ line added in Proposition X (§5 L848–850). |
| N5-5 | FIXED | Lemma D avoids reassigning $\epsilon_n$ and states (i)–(iii) hold with the larger $\epsilon_n$ (§4.4 L562–563); (C.2) notes retained $p$ equals A7′(b)'s $p$ on $\mathcal E_n$ (§4.5 L609–610). |
| N5-6 | FIXED | Reading of T(2) includes $1/\varepsilon$ inside $\min$ (§4.2 L498); §4.8 states equal island conditional marginals ($\mathbb E_0b_n=\mathbb E_0b_r$) and writes out $E^*[\mathbf 1_{J_n}b_n]\le P^*(W_1<a)+a^{-1}E^*[\mathbf 1_{J_n}\delta_{z_n}]$, $\limsup_n$, $a\downarrow0$, Markov (§4.8 L788–794). |
| N5-7 | FIXED | SP-0 starts from $S_0\subseteq C_b\subseteq[p]$ and A2 ($n\ge2s\implies S_0\in\Omega$); 16-predictor cap marked as a shipped-code remark (`cpp/v3_core.cpp:145–148`), no row added (§4.7 L765–768). |
| N5-8 | FIXED | (E2) reworded with "for every $v$, …; minimise over $v$" (§4.9 L802–806). |
| N5-9 | FIXED | Boundary wording at equality updated as ruled (§5 L858–860; §8 item 9 L960–962). |
| N5-10 | FIXED | Empty-truth scope wording updated (§8 item 6 L950–952); $\operatorname{Dirac}(z)$ replaces $\delta_z$ for the point mass (§4.0 L355, Lemma 4.2 L396–397, T(3) L454). |
| Readings (R-B), (R-C) | FIXED | Both stated as readings of the signed text in §4.0 (L326) and §9 item 1 (L983–988); the stronger vector-of-streams form is explicitly declined and nowhere used. |

## Frozen text (§1–§3)

**CONFIRMED BYTE-IDENTICAL.** Direct UTF-8 byte comparison of `## 1. Setting, inputs, notation` through the end of `## 3. Assumptions` between `phase2/round1/MERGED.md` and `phase2/round2/MERGED.md` returned exact equality (zero diff).

## Remarks

None. (0 `[important]`, 0 `[minor]`.)
