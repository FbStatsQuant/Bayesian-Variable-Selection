Overall: The four judge fixes J2-1 to J2-4 are resolved and correct, the new sharpness proof of check 3 holds (I re-derived it and confirmed it by exact enumeration), nothing else in the draft changed since round 2, and I have no important remark and two optional minor ones.

Seat: Council-Fable (CF). Round 3. Draft reviewed: `round3/DRAFT_A.md`. Read besides the brief: `round2/JUDGE_RULINGS.md`; `DRAFT.md` (status table and Remark 5.2). A line comparison with the round-2 draft that I reviewed in full shows exactly eleven changed places: the round-3 table, row C7, (I3), the paragraph "Why the coded island is Definition 1", Remark 4.1(a), (R1), (R2), the last paragraph of Remark 4.2, check 3 and O3. Everything else, including the appendix script, is identical to the text I checked in rounds 1 and 2. No other round-3 file was opened.

## Remarks

**CF3-1 [minor] — (R1), last sentence; check 3. Sharpness is stated for the single-island bound only, and the two pooled bounds are sharp by one line each.**
(R1) gives three bounds: $V$ for one island, $V$ for the pooled estimate under arbitrary dependence, $V/R$ for independent islands. Check 3 shows that the first cannot be improved. The same example settles the other two:
- arbitrary dependence: let all $R$ islands read the same stream; then $\hat Z=\hat Z_r$ and the pooled variance equals the island variance, which approaches $V$;
- independent islands: the pooled variance is exactly $\operatorname{Var}(\hat Z_r/Z)/R$, which approaches $V/R$.

Why it matters: §0 says "(R1) applies to all three cases of part 2"; a reader may ask whether the pooled bound without independence is loose.
Fix: add these two lines to check 3 and write "sharpness of all three bounds" in (R1). Not required for correctness.

**CF3-2 [minor] — Remark 4.2, last paragraph (restored equicorrelated example).**
The paragraph agrees with its source: `DRAFT.md`, Remark 5.2, "Where it fails" ($p=n$, common correlation $\rho\in(0,1)$, one true predictor, every hypothesis of Theorem 2(b), $M_n\ge e^{cn}/\{2(p-1)\}$), and the status table there (row "Remark 5.2, equicorrelated example": new, derived twice, not yet reviewed). The source adds a caveat that the restored paragraph omits: "The example bounds the start mass only. It does not show that the sampler fails there."
Why it matters: without it the paragraph can be read as a statement about the sampler's error, while it is a statement about the size of the bound.
Fix: add one clause, for example "the example bounds $M_n$ only; it does not show that the sampler's error is large there". Optional.

## Status of the judge's round-2 fixes

| Fix | Status | What I checked |
|---|---|---|
| J2-1 | resolved | Check 3, re-derived. The two-point target has $M_n=M$ exactly and $\pi_0(w)=1$. The grid $\xi_t=t\epsilon$ ($t<T$), $\xi_T=1$ is admissible for $0<\epsilon<1/T$. In the limit the first $T-1$ factors are one and the first $T-1$ resamplings are uniform, so $W_0=N^{-1}\sum_iw(X_0^{A(i)})$. Two uniform slots have a common initial slot with probability $1-(1-1/N)\cdot(1-1/N)^{T-1}=1-(1-1/N)^T$; the genealogy is independent of the start draws; hence $\operatorname{Var}(W_0)=\operatorname{Var}_{\pi_0}(w)\{1-(1-1/N)^T\}$ with $\operatorname{Var}_{\pi_0}(w)=(M-1)(1-a)$. The continuity argument (finitely many histories, positive denominators for $a>0$) is valid, and the order of limits ($\epsilon\downarrow0$, then $a\downarrow0$) is stated. The upper bound of §3.4 uses invariance only, so it covers identity moves. The cases $T=1$, $N=1$, $M=1$ are right. O3 now says what is open. No stale "open" sentence remains. |
| J2-2 | resolved | The example is restored at the end of Remark 4.2 with its status, and C7 records it. Content and status match `DRAFT.md` (see CF3-2). |
| J2-3 | resolved | (I3): independence of successive draws is within one island; independence across islands only where stated. §1.6: "given all earlier variates of that island's stream". No proof step depends on more: Lemma 2 is for one island and part 4 uses independent streams only in its second display. |
| J2-4 | resolved | Remark 4.1(a) now has $\lvert\hat Z/Z-1\rvert$, which is what (3.4) bounds. (R2) says "for every $v>0$"; it follows from Lemma 8 with $T$ factors and (3.1). |

## Checks made this round

- **Exact enumeration for check 3.** I computed $\mathbb E\,W_\epsilon$ and $\operatorname{Var}(W_\epsilon)$ exactly, summing over all start states and all ancestor histories, for four small cases. In all of them $\mathbb E\,W_\epsilon=1$, the variance increases to the claimed limit as $\epsilon\downarrow0$, and stays below (R1).

| $N$ | $T$ | $M$ | $a$ | $\operatorname{Var}(W_\epsilon)$ at $\epsilon=0.2,\ 10^{-2},\ 10^{-4}$ | claimed limit | (R1) |
|---|---|---|---|---|---|---|
| 2 | 3 | 5 | 0.2 | 2.0768, 2.7455, 2.7994 | 2.8000 | 3.5000 |
| 3 | 2 | 4 | 0.1 | 1.1711, 1.4772, 1.4998 | 1.5000 | 1.6667 |
| 3 | 3 | 10 | 0.05 | 3.6372, 5.7890, 6.0143 | 6.0167 | 6.3333 |
| 2 | 4 | 3 | 0.5 | 0.6921, 0.9206, 0.9373 | 0.9375 | 1.8750 |

- **Fresh pass.** With dependent island streams allowed (the point of J2-3), I re-read every place where islands are combined: part 1 (linearity), the second display of part 2 (Cauchy–Schwarz), part 3 (union bound), the one-island form of part 4, the pooled $W$ of Remark 4.0, Remark 4.1(a)–(d), the pooled bias of (R3) and the pooled moment forms of §3.8. None uses independence. Independence is used, and stated, in the third display of part 2, the second display of part 4 and the pooled limit of Remark 4.1(e). The statement does not claim $\mathbb E[\hat Z\,\widehat{\mathrm{PIP}}_j]=Z\,\mathrm{PIP}_j$ for the pooled outputs, which would be false in general.
- **Unchanged text.** Lemmas 0–8, the proofs of parts 1–4, §3.7 and §3.8, the code table and the citations are as in round 2, where I found no failing step; the Chopin equations were compared with the reprint then. My round-2 remarks were ruled nitpicks and are not raised again.
