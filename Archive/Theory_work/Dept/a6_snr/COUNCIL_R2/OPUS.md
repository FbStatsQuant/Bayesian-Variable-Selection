SCORE: 9.1/10

# Council R2 (fix-only) — OPUS seat (Opus 5.5): A6 bounded SNR, LOCK v1.1

Reviewed: `git diff e3a3ad85 92890878 -- Theory_work/Dept`, `COUNCIL_R1/RESPONSE_R1.md`, and the branch head `bd0f4855`.
Since `92890878` the head has changed only by adding the R2 brief. The Manager's ruling on the G-a/G-b hand-off is
binding, and I review against it: one G-a fragment at `03_theory.tex` l.518; every G-b site listed by line in
`CHANGES.md` §4 with its governing lock v1.1 text; the G-b prose stays with Writing.

## Status of my R1 findings

- **R1-OPUS-1 [MAJOR] — RESOLVED.**
  - New fragment: `tex/fragments/LOCK_03_Ga_remark.tex` replaces the l.518 sentence. It is the 8th LOCK entry of
    `apply_package.py` (l.94) and is included in the regenerated `lock_03.diff`.
  - In the rebuilt paper, `03_theory.tex` l.522–524 now reads: the best linear predictor and its residual are unique,
    $(\alpha_{\mathcal C},\beta^{\mathcal C})$ is not, and the support needs a convention. This is word for word the
    lock v1.1 remark after A9′.
  - `CHANGES.md` §4, "Hand-off to the paper", lists nine G-b sites by line at `0fd2cb7c`, each with its governing lock
    text and Writing's action. It covers every site I flagged: l.10–13, l.471–474, l.486–490, l.501–502 and l.574.
    It adds l.504–505 and l.516–518, and it records the lines that were checked and found unaffected.
- **R1-OPUS-2 [MINOR] — RESOLVED.** `LOCK_03_A6_fair.tex` l.9 now reads "…is unbounded, and no others". The same
  correction was carried to `LOCK_03_A6_words.tex` ("$R^2$ stays uniformly below one") and to lock A6, plain English
  ("keeps $R^2$ uniformly below one"). Both are correct: A6 holds exactly when $R^2\le\bar\kappa/(1+\bar\kappa)$
  uniformly in $n$.
- **R1-OPUS-3 [MINOR] — RESOLVED.** The v1.1 note in `wave2/shared/L-DES.md` (l.26) now reads
  $5p\,e^{-c_2n/L^4}$.

## Fixes for the other seats (spot-checked; no regression)

- **SOL-1 (lock A9′, "What it does and does not require").** The sufficiency clause now carries nonsingularity and
  allows an affine left-out signal plus a centred normal term independent of the candidates (possibly zero). The failure
  example now has a set of positive probability where both binary values have positive conditional probability, giving
  a mixture with different means. Both sentences are correct.
- **SOL-2 (G-a).** The new wording, "the coefficient vector is not unique", is correct: without nonsingularity the
  intercept can still be unique, but the pair is not.
- **SOL-4 (`LOCK_03_A6_use.tex`).** "At or above $1/(1+\bar\kappa)$" is correct ($\sigma_*^2/(V+\sigma_*^2)$ with
  $V\le\bar\kappa\sigma_*^2$). So is "the order of the prior variance of the slab … (about $nv$)", since it is
  $nv/(1+\lambda)$ with $\lambda=O(1)$ in a direction of near-collinearity.
- **NEON-1 (`A6_05f_step0_scale.tex`).** The fragment adds the ratio to the scale-invariant quantities. It is correct and
  consistent with L-SCALE item 5 and the S proof, Step 0.
- **NEON-3 (`A6_05c_conc_b.tex`).** Both inequalities are now stated. They match the proof in `05h` and BRIDGE (C).
- **Sweep fix (`A6_05d_floor_step2.tex`).** The text now credits A6 and A7′(a) together, which is correct (Lemma BS).
- **NEON-4, line references in D/S, lock change history.** Correct.
- **SOL-5 (G-c note).** The changes are wording only, plus the $Mx_j=0$ convention, which is harmless. The note is still
  correct.

## New issues

None. I found no regression and no fatal error.

## Rebuild

- **Setup.** Fresh copy of `paper_smcbvs` at `0fd2cb7c` in `.rc_tmp/opus/paper2`, then
  `apply_package.py … --with-lock`. All targets applied and the SHA checks passed.
- **Diffs.** The applied tree equals `paper_core.diff` plus `lock_03.diff` (line-set comparison).
- **Build.** `latexmk -pdf` with TMPDIR in `.rc_tmp/opus/tmp`.
- **Result: 0 errors, 0 undefined references or citations, 0 multiply defined labels, 0 overfull and 0 underfull
  boxes; 102 pages.**
- **Leftover $\bar b$.** It appears only in the comparison remark (`03_theory` l.217–218) and in `05d` l.150–153, where it
  is defined as $\sqrt{\bar\kappa}/\varphi$.
