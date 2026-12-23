Overall: Both required proof fixes, all ten nitpicks and both readings are resolved, and §§1–3 are byte-identical to round 1.

| Item | Verdict | Reason and location |
|---|---|---|
| J5-1 | FIXED | §4.0, lines 328–351, freezes one island’s stream, extends the identity by truncation and localisation, proves joint measurability on Borel pieces, and derives pooled bounds by summing single-island terms. |
| J5-2 | FIXED | §4.5, (A1) and (C.10), includes $n_\beta$ at the beta-min step and takes $n_C\ge\max\{n_D,n_\beta,2(s+u)\}$. The deterministic tests at lines 703–712 control both residual regimes and preserve $C_{\rm cert}(16)=5\sqrt2$. |
| N5-1 | FIXED | §4.0, lines 340 and 351, makes launch measurable from the data and calibration outcome, and handles inherited scored models by event inclusions. |
| N5-2 | FIXED | §4.0, line 353, and §8 item 15 define the quantities for infeasible targets and bound infeasibility by the posterior failure event. The scored-truth and tested-truth bounds already require feasibility. |
| N5-3 | FIXED | §5, lines 833–836 and 861–865, covers every stipulated class with $s\ge2$ and derives the single-predictor improvement. §9 item 7 retains CF-3 as an open sharpening. The byte comparison includes signed note (i). |
| N5-4 | FIXED | §4.9 gives (E7), §§4.2 and 4.8 use it for capped expectations, (C.6) and (C.7) cite the residual bound, and §5 gives uniform moment and variance control for Proposition X. |
| N5-5 | FIXED | §4.4 step 4 uses a single deterministic $\epsilon_n$ dominating the empirical error bound. §4.5 (C.2) identifies the retained and raw dimensions on the design event. |
| N5-6 | FIXED | §4.2, line 498, includes the Markov factor $1/\varepsilon$. §4.8, lines 788–792, uses equal conditional island marginals and takes $\limsup_n$ before sending $a$ to zero. |
| N5-7 | FIXED | §4.7, lines 765–771, derives retention and eventual feasibility from one-block membership and $n\ge2s$, then applies L-35. It identifies the block-size limit as a shipped-code remark. |
| N5-8 | FIXED | §4.9 (E2) applies the Rayleigh bound to each coefficient vector before minimizing over it. |
| N5-9 | FIXED | §5, lines 857–860, and §8 item 9 retain the strict signed hypothesis and identify the slack available at equality under A3. |
| N5-10 | FIXED | §8 item 6 distinguishes the empty target from the truth hypotheses of C2. Lemma 4.2 and T(3) use $\operatorname{Dirac}(z)$ for the point mass. |
| Borel reading (R-B) | FIXED | §§4.0 and 9 item 1 state the approved measurability reading. Lines 342–344 verify the draw thresholds and induction jointly in the data, grid and single-island stream. |
| Per-island stream reading (R-C) | FIXED | §4.0, lines 326–340, derives independence from the data and calibration outcome for each individual stream. §9 item 1 explicitly leaves the joint coupling free to vary with the data. |
