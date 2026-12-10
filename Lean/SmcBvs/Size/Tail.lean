/-!
# Size tail of the capped BB(1,p) prior (the instance inside Lemma X, X4(a); L-SIZE companion)

Planned: `R_m ≤ 2 (2p)^{s₀} 2^{-m}`, `w(k+1)/w(k) = (k+1)/(2p-1-k)`, the cutoff `m_n(t)` and
`m_n(M log n) + s ≤ ⌈C_q M log n⌉` (B2(d)), numerator in expectation / denominator on the noise event.

Status: no declarations (CP1 placeholder). The size tail is proved elsewhere: `lem_prior_c_tail` (`Prior/Lemmas.lean`, used in `Frame/Test.lean`)
and the size event `|S| > s₀ + 33t/log n` of `dist1_good_tests` (`Dist/Dist1Tests.lean`); `mcut`, `window_arith` (B2(d)) are in `Design/B2.lean`.
-/
