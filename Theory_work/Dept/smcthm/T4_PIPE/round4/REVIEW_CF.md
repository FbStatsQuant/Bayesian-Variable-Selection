Overall: J3-1 is resolved exactly as ruled, the one unification edit ("paths can share ancestors") is correct, nothing else differs from the round-3 draft that I had checked in full, and a fresh pass for sentences that fail in degenerate cases found no error in the statement or the proofs and two minor wording points.

Seat: Council-Fable (CF). Round 4 (last). Draft reviewed: `round4/UNIFIED.md` (625 lines). Read besides the brief: `round3/JUDGE_RULINGS.md`. A line comparison with `round3/DRAFT_A.md` shows two changed places only: the new header block (round-4 table and unification notes) and check 8. No other round-4 file was opened.

## Remarks

**CF4-1 [minor] — §3.1, the comment after Lemma 2 ("With another resampling scheme the $N$ terms of a stage would not be conditionally independent").**
This is a general sentence of the same kind as the one corrected by J3-1, and it is false as written. With residual resampling (the scheme of Chopin's Theorem 2) the ancestors of the first $\sum_k\lfloor Nw_k\rfloor$ slots are fixed given $\mathcal F_{t-1}$ and the remaining ones are iid, so with separate moves the $N$ offspring are conditionally independent; what fails is that they are identically distributed with law $\Phi_t$, so the terms $H_t(X_t^i)-\Phi_t(H_t)$ are not individually centred. For $N=1$ every scheme coincides with the multinomial one. The conclusion of the sentence ("§3.4–3.5 would not apply as written") is right.
Why it matters: the sentence explains which engine property the proof uses, and names the wrong one; the property used in Lemma 6(b) is "conditionally iid with law $\Phi_t$".
Fix: "With another resampling scheme the $N$ offspring of a stage need not be conditionally iid with law $\Phi_t$ (under residual resampling they are independent but not identically distributed; under systematic resampling they are dependent), and §3.4–3.5 would not apply as written." No statement or proof step changes.

**CF4-2 [minor] — Header block ("Round-4 changes", "Unification notes").**
The change log cites `round4/SOL_VERDICT.md` as the source for the edit "can share ancestors", and `round3/DRAFT_A.md` as the reference text. Round 1 (J1-9) ruled that a pipeline verdict is not a checkable source. Here the justification is complete without it: with $N=1$ there is one path, and with $N\ge2$ the ancestor labels of a stage are all distinct with positive probability, so shared ancestry is possible and not certain.
Why it matters: only for the packaged text; the mathematics does not depend on the citation.
Fix: when the proof is packaged, drop the three change tables and the unification notes, or keep the one-line reason and remove the file reference.

## Status of J3-1 and of the unification edit

| Item | Status | What I checked |
|---|---|---|
| J3-1 | resolved | Check 8 now reads as the judge wrote it. The two new claims are true. (i) If $h_j$ is constant then $U_T(h_j-a)=z_T(\eta_T-\Phi_T)(h_j-a)=0$, so the last generation adds no noise to that coordinate. (ii) For $p=1$: $K=\min(1,\lfloor n/2\rfloor)=1$ since $n\ge3$, $\Omega=\{\emptyset,\{1\}\}$, and from either state $o_1(\cdot,1)=\gamma_1(\{1\})/\{\gamma_1(\{1\})+\gamma_1(\emptyset)\}=\Pi(\{1\}\mid D_n)=\mathrm{PIP}_1$, so every recording equals $\mathrm{PIP}_1$ and $\widehat{\mathrm{PIP}}_{r,1}=\mathrm{PIP}_1$ exactly. The theorem, Lemma 8 and Remark 4.1(e) cover this case ($\Sigma_{11}=0$, "possibly singular"). |
| "can share ancestors" | correct | With $N=1$ there is a single path; with $N\ge2$ the multinomial ancestor indices are all distinct with positive probability because every weight is positive. So "share" is a possibility, as now written. |

## Fresh pass (no remark)

Since the last required fix was a general sentence that failed at $p=1$, I re-read every general sentence of the draft against the degenerate cases inside the theorem ($p=1$; $N=1$; $T=1$; $L=0$; $R=1$; $B=0$ or an empty neighbour graph; $M_n=1$; a model at the size cap; $\mathrm{PIP}_j=1/2$; identical island streams).

- **Statement.** Parts 1–4, Remarks 4.0–4.2 and (R1)–(R3) hold in all of them. Examples: at $M_n=1$ every bound of parts 2–3 with a factor $M_n-1$ is zero and $\hat Z_r=Z$ (check 1), while part 3 still allows $M_n\varepsilon=\varepsilon$ for the inclusion estimates, which is correct because they remain random; at $p=1$ the swaps are the identity and the inclusion estimate is exact; with identical streams the pooled outputs equal the island outputs and only the bounds without $R$ apply, as stated.
- **Proofs.** The case distinctions are complete: the Gibbs step at the cap (Lemmas 3 and 4(b)), the uniform swap at $\lvert S\rvert\in\{0,p\}$, the neighbour swap with no candidate, the empty events $a\ge1$ and $a\le0$ in part 3, $U_T=0$ for constant marks, the $t=T$ term of (3.12) for constant marks, $F_b(s_b)>0$ on reachable sizes in Lemma 0.
- **Hedged sentences.** The comments that could be read as universal are worded as possibilities where they should be: Remark 4.1(d) (the failure at $\mathrm{PIP}_j=1/2$ requires $\Sigma_{jj}>0$), check 4 ("establishes no necessity"), check 5 ("allows bias"), Remark 4.0 ("can approach one"), §3.6 ("conservative for scored"), check 8 after J3-1. The one exception I found is CF4-1.
- **Unchanged text.** The statement, lemmas, proofs, code table, numbers and citations are identical to round 3. My earlier checks stand: every step of parts 1–4 and Remark 4.1 (rounds 1–2), the code match line by line (rounds 1–2), Chopin's Theorem 1 and equations (3)–(6), (9)–(10) against the reprint (round 2), the numbers of Remark 4.2 and check 7 (round 2), the simulation of check 6 re-run (round 1), and the sharpness limit of check 3 by exact enumeration (round 3).
