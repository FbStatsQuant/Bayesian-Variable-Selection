# U6 notes (base A6 l.459–582 → `tex/U6.tex`)

Lines: **124 → 110 (−14)**: Hoeffding proof −2, Z2 + Z4 −12.

## Changes (base line → change, lines saved)
- l.464–468 (proof of `A6:lemHoeff`) → one-line citation proof: "For $\lambda\ge0$ this is `\citep[eq.~(4.16), p.~22]{Hoeffding1963}`; for $\lambda<0$ apply it to $-Y$, which has values in $[-u,-l]$." The string is used verbatim from `plan/CITE_VERIFY_P1B.md` C2 (item 2), whose verdict is **VERIFIED-WITH-NOTE**, not plain VERIFIED. The note says that Hoeffding's (4.11) is stated for $h>0$. The $-Y$ clause is the verifier's own remedy (point 4), so the citation covers every real $\lambda$ without relying on that reading. If the manager reads "VERIFIED-WITH-NOTE" as not verified, swap in `\citep[\CITEPENDING]{Hoeffding1963}`. −2.
- l.479–488 (proof of `A6:lem8`) → the conditional Hoeffding display is now inline, with the same terms $N\lambda^2z_t^2/(8N^2)$ and $\lambda^2/(8N)$; "the variable", "equal to" and "Since" trimmed. Kept: the tower step $\E e^{\lambda\sum_{r\le t}}\le e^{\lambda^2/(8N)}\E e^{\lambda\sum_{r<t}}$, the induction, "with $T$ factors if $U_T=0$", Lemma 6(a), Markov at $\lambda=4Nv/(T+1)$, and the lower tail with $-\lambda$. −3.
- l.495–501 (pooled first tail) → the product display is now inline. "the $z_T^{(r)}$ are independent, so" now comes directly before the product identity, so the place where pooling uses independence is explicit. Markov at $\pm4RNv/T$ kept. Lock span l.501 kept on one line. −3.
- l.503–522 (`A6:lem9` statement, with `A6:e-ex`, `e-exb`, `e-exc`): byte-identical. 0.
- l.525–539 (proof of (a)) → wording ("The function … so", "The last step uses", "the particles"); "on $\Delta$" moved into the first display; the power-$N$ justification reworded to "where the power keeps the inequality because …". Kept: both convexity steps (triangle and segment), the identity for $N(uA_t-vB_t)$, the positivity of the brace, the $t\ge1$ and $t=0$ cases of `e-tele`/Lemma 5, $\Gamma_T(1-h)=c(1-P)$, and $1+w\le e^w$. −2.
- l.541–555 (proof of (b)) → Lean-cited head "(b) Let $\psi_+(u):=e^u-1$ and $\psi_-(v):=1-e^{-v}$" kept verbatim; `A6:e-psi` byte-identical. **Z2:** removed the audit parenthesis at l.553 ("The argument of each application of $\psi_+$ is below 2; …"); its content, $w<2$, is still stated in the step. Each iterate equality is now chained ($\le w/(1-w/2)=u/(1-(j+1)u/2)$, since $1/\{w/(1-w/2)\}=1/w-1/2=\dots$; likewise for $\psi_-$). Kept: both iterate bounds, $e^u\le(2+u)/(2-u)$ with its derivative, $\psi_+\le2u/(2-u)$, $e^v\ge1+v$, the trivial cases, and $P,1-P\ge0$. −2.
- l.557–561 (proof of (c)) → wording ("Because", "as well", "So $z_T=A_{T-1}$" folded into "also $A_{T-1}=\dots=z_T$", "on its whole range" → "for $0\le u<2/T$"). Kept: the $T$ steps ($t=T-1,\dots,0$), which is where $T$ rather than $T+1$ comes from, and both cases $h\equiv1$, $h\equiv0$. 0 net; line breaks shifted.
- l.569–571 (upper tail) → "with $\sigma:=\dots$" joined to the next sentence. Lock span $\sigma(1+\delta)-\dots=(\beta-1)^2$ kept on one line. −1.
- l.576–578 (pooled second and third tails) → the same text in 2 lines ("$S_z$, $Rc$ in place of $z_T$, $c$"); "By independence" kept. −1.
- l.573–574 (lower tail) and l.580–581 (any-dependence bound): unchanged.

## Self-check
- `\label` count 8 = 8, same labels in the same order; the three lemma environments and `A6:e-psi` are byte-identical (script comparison).
- Lock spans in range: all 5 from `lockspans.txt` (l.493, 501, 570, 574, 581), plus the lean_cited labels and the (b) head, found by `grep -F`.
- LF line ends; the longest line is 170 characters (the base file goes up to 190).
- Not done: no display carrying a label was touched. The two unlabelled inline-able displays (Lemma 8 and the pooled first tail) were moved inline with their content unchanged. If the step checker wants them displayed again, that costs +4 lines.
