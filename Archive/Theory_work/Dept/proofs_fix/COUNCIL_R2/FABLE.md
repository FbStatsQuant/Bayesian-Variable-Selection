SCORE: 9.5/10

Council R2 (fix-only), seat FABLE (Claude Fable 5.2). Package at 7a652fbd, checked against
`COUNCIL_R2/R2_DIFF.diff`, `TRIAGE_R1.md` and `RESPONSE_R1.md`. Verdict: PASS. T1–T9: 9 RESOLVED, 0 PARTIAL,
0 NOT RESOLVED. No regression and no fatal item.

## T1–T9

- T1 — RESOLVED. `05b_tools.tex` l.5 now reads only "The results of this section hold for every data set; no
  probability enters." A grep of the patched sections finds no "used as stated", "without proof", "not
  reproduced" or "existence constant". The edit is in `apply_package.py` and in `paper_core.diff`.
- T2 — RESOLVED. `rem:B-csel` now gives c_0(5,2) = 736 + 12 log 27 ≈ 775.55, C_sel(5,2) = 111.394…, and the
  p = n² cutoff 49.817…, with "C_β ≥ 111.4 suffices" and "C_β ≥ 49.82 suffices". Recomputed: 775.55004,
  111.39480, 49.81727, and 4C_fd(1,1) = 80 + 12 log 5 = 99.313 < 128. Both rounded values of LOCK note (1)
  still appear. PROOFS_FIXES F2 carries the same digits. No such number appears in Section 3.
- T3 — RESOLVED. `lem:B-aux-det`(c) is stated for nonempty T. Its only use (proof of `lem:B-aux-fd`, Step 5)
  has T = S_0∖S with d = |S_0∖S| ≥ 1.
- T4 — RESOLVED. The script checks the SHA-256 of every target and requires 05h to be absent before it writes
  anything. Tested on scratch copies: a clean copy is patched; a second run aborts; a copy with one changed
  file aborts and leaves every file untouched. The docstring and "How to use" now describe this, and `patch`
  with `paper_core.diff` is the primary route.
- T5 — RESOLVED. The proof of Lemma B.17 now applies the class-uniform sentence of Proposition B.11 and takes
  a supremum. That sentence is proved in B.8 (K_η = C_E/η, N_η = n_fd, valid for every fixed design at each
  n ≥ n_fd), and B.8 does not cite Lemma B.17, so there is no circularity. B.4 no longer cites an auxiliary
  lemma of B.8.
- T6 — RESOLVED. 05f l.105–106 now says that K°_{ε/2} = K_ε and N°_{ε/2} are the maxima over 1 ≤ s'_0 ≤ s of
  the multipliers and onsets of Lemma B.17 at level ε/2. This agrees with the definitions in Steps 3 and 4.
- T7 — RESOLVED. The measurability paragraph in the B.10 assembly is correct. The finite partition by the set R
  of non-constant columns is Borel; on each piece X, ϑ* and μ are continuous in the raw design, and the support
  of ϑ* and m_n(t) are constant, so E^if_t is Borel. The representation of a draw is right:
  M_S = nX_S H_S^{-1}X_S^T, so by Lemma B.2(h) X_Sϑ_S has mean M_S P^⊥ y^r and covariance σ²M_S, and σ² is the
  stated scale divided by a gamma variable. The set U_t depends on a draw only through (S, X_Sϑ_S, σ²), so
  Tonelli gives that Π(U_t | D_n) is Borel in (X^r, ε). Using the representation instead of continuity of the
  kernel is the right choice.
- T8 — RESOLVED. Step 1 of `lem:B-aux-below` now states that r̂² < 1 almost surely and applies the odds bound
  on that event. The argument is correct: given the design, P^⊥ y^r is normal on 1^⊥ with covariance P^⊥
  (σ* = 1), and a line has probability zero there since n − 1 ≥ 3.
- T9 — RESOLVED. PROOFS_FIXES F1 lists every Appendix-B statement or definition edit (eq:B-csel, the
  Proposition B.11 sentence, the R_m limit, clause (W), the C_X pointer, the B.3 heading and intro, the B.2
  intro) and says that none is in Section 3. The old sentence "No statement of Appendix B changes" is gone.

## Regression / fatal items

None.

## Checks run (scratch only, under `.rc_tmp/council-fable/r2/`)

- `apply_package.py --with-lock --with-f5` on a fresh copy: all 10 targets and 05h applied.
- `patch -p1 < tex/paper_core.diff` from a copy of the writing root: applies cleanly, and the result is
  identical to the script output without the optional flags.
- Compile (pdflatex, bibtex, pdflatex ×3, with the bib additions): 0 errors, 0 undefined references or
  citations, 0 multiply-defined labels, 0 overfull boxes, 99 pages.
- Package files are unchanged between 7a652fbd and the current HEAD (7419d7a4 adds only the R2 brief and diff).
