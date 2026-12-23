# Fable-1 — NOTES (flag F1, first half: Lemma B.4, Proposition B.9, Proposition B.10)

Paper lines refer to writing/main c4255bef. All three proofs are complete. A compile check passed (see the end).

## Files

| File | Target | Action |
|---|---|---|
| `F1_lemB4_hell.tex` | `05b_tools.tex` l.213–227 (proof of Lemma B.4) | replace |
| `F1_propB9_conc.tex` | new `05h_cited_proofs.tex`, item B.9 | new file |
| `F1_propB10_contract.tex` | new `05h_cited_proofs.tex`, item B.10 | new file |

## Outcomes

### Lemma B.4 `lem:B-hell` — PROVED (statement unchanged)
- (a) The affinity of two normal laws is computed by completing the square. The pointwise bound uses
  `1 - a_s a_m <= (1 - a_s) + (1 - a_m)`, then `a_s >= a_s^4 = 4q/(1+q)^2` with `q = sigma^2/sigma_dagger^2`, and
  `1 - e^{-u} <= min(1,u)`. No linearity of the target mean is used.
- (b) Direct computation: `P_1^perp X^r beta(theta) = X_S theta`, the model equation for the sample mean, Pythagoras.
  It holds with removed columns, as the statement says.
- Source map: `W3-DIST/work/B_transfer/H.md` H.4(a)–(c) → (a); H.6 → (b); `Dept/wave2/shared/L-HELL.md` (statement).
- Follow-up edit: in `05c_cited.tex` l.8–9 delete "the pointwise bound in the proof of Lemma B.4(a), and Lemma B.4(b)".

### Proposition B.9 `prop:B-conc` (a)–(g) — PROVED (statement unchanged)
- New auxiliary lemma `lem:B-aux-subg` (scalar sub-Gaussian facts: tail, even moments, variance, two bounds on the
  moment generating function of `Y^2 - 1`). It is proved in full; no citation is needed.
- (a) three Chernoff bounds (exponents 1/512, 1/576, 1/8) give `c_1 = 1/576`. (b) triangle inequality. (c) a 1/10-net
  on each `(1+q')`-dimensional space, one-direction tails, union bound; measurability is shown. (d) arithmetic.
  (e) proves `G_T = n Theta_T Sigma-hat^zeta_T Theta_T` and uses `a = -w' zeta-bar`. (f) iterates Lemma B.2(d).
  (g) monotonicity and the bound on `m_n(M log n) + s`.
- Source map: `W3-DIST/work/E_bridges/B1.md` l.28–70 → (a),(b); `B2core.md` l.29–89 → (c),(d);
  `B2.md` l.45–92 → (e),(f),(g).
- Change from the source: in (c) the source works with a Moore–Penrose inverse; the fragment uses the two seminorms
  `||.||_R` and `||.||_R-hat` on `R^{1+q'}`. This is shorter and covers singular correlation matrices in the same way.
  The constants `c_1`, `c_2` of the statement are unchanged.
- Hypotheses actually used: (a) needs `n >= 3` (it is in the setting); (c) uses `L >= 1`.
- No new bibliography.

### Proposition B.10 `prop:B-contract`, with the "Moreover" part — PROVED (statement unchanged; one optional edit)
Structure: Lemma `lem:B-aux-core` (fixed design, unit noise) + Lemma `lem:B-aux-transfer` (sample to population) +
assembly at unit noise + reduction of a general noise variance by Lemma B.3.
- Core lemma: noise event (three chi-square/normal bounds), then four classes of models: larger than `m_n(t)`
  (density argument on the hyperplane), between `s_0 + j_t` and `m_n(t)` (a fractional moment of the superset ratios
  and (ND)), small models that lose signal, and the rest (conditional laws of Lemma B.2(h)).
- The proof gives `c_ct = 1/2`, `C'_ct = 33`, `C_ct = (C_X^2 + C_X/2 + 1 + C_T)^{1/2}` with `C_T = 4[34(A+7)+8]`,
  exactly as stated, and the four events with the stated probabilities. It gives them for every `kappa_0` in (0,1),
  not only `kappa_0 = 1/2`.
- `C_X` is now explicit (display `eq:B-aux-CX`); `M_ct = M_X`, `n_ct = n_X` (display `eq:B-aux-nX`).
- Source map: `W3-DIST/lemmas/X.md` §0–§7 → Lemma `lem:B-aux-core`; `W3-DIST/lemmas/DIST12.md` D.1–D.5 → the two
  assembly paragraphs; `W3-DIST/work/B_transfer/T.md` → Lemma `lem:B-aux-transfer` (see the first decision below);
  `H.md` → use of Lemma B.4.

Changes from the source (all make the proof shorter; none changes the statement):
1. **Transfer step.** The source proves its own symmetrisation result (Prop. R of `T.md`, about one page). The fragment
   instead cites the Vapnik–Chervonenkis relative deviation inequality (Anthony & Shawe-Taylor 1993; Boucheron,
   Bousquet & Lugosi 2005, Theorem 5.1) and Sauer's lemma. I read Theorem 5.1 in a public copy of the survey; I did
   not open the 1993 paper. The fragment handles measurability itself (countable class, then all real parameters).
   The radius `eta_n^2(d,delta)` differs from the source's, but the bound `eta^2 <= C_T t/n` with the stated `C_T`
   still holds.
2. **Models larger than the cutoff.** The source bounds the denominator with a local argument around `v = 1`
   (constant `c_IG`). The fragment uses `Gamma(a+1) >= (a/e)^a`, proved in one line. No Stirling citation is needed.
3. **Variance step.** The inverse-gamma shape `a_0 + n/2` is not a half-integer. The fragment splits the gamma variable
   into a `chi^2_n/2` part and a `Gamma(a_0,1)` part, so only Laurent–Massart is needed.
4. **Signal/noise split.** The inequalities of Step 1 come from the variational form of the ridge quadratic form
   (Lemma `lem:B-aux-ridge`), with penalties `c = 1/2` and `c = 2`. No contrast matrix is used.
5. Constants are re-derived, so the numerical value of `C_X` differs from the source's. The statement only calls it
   "a constant of the proof".

Gaps found in the paper or source:
- The true model of the fixed design can be empty (if `s_0 = 0`, or if all true columns are removed). Fable-2's
  Lemma `lem:B-aux-prior`(b) assumes `s_0 >= 1`. My Lemma `lem:B-aux-tail`(c) covers `s_0 = 0` (extra factor 2).
- `c_D > 1` is allowed by the statement. The proof replaces `c_D` by `min(c_D, 1)`, which weakens (ND).
- No error was found in the statements of B.4, B.9 or B.10.

## Labels introduced

- Lemmas: `lem:B-aux-subg` (B.9 file); `lem:B-aux-tail`, `lem:B-aux-ridge`, `lem:B-aux-core`, `lem:B-aux-transfer`
  (B.10 file).
- Equations: `eq:B-aux-zeta`, `eq:B-aux-E2`, `eq:B-aux-dom`, `eq:B-aux-onedir`, `eq:B-aux-centred` (B.9 file);
  `eq:B-aux-CX`, `eq:B-aux-nX`, `eq:B-aux-sandwich` (B.10 file).

## New bibliography (BibTeX blocks are in the header of `F1_propB10_contract.tex`)

- `BoucheronBousquetLugosi2005` (ESAIM: PS 9, 323–375), `AnthonyShaweTaylor1993` (Discrete Appl. Math. 47, 207–217),
  `Sauer1972` (J. Combin. Theory A 13, 145–147).
- `LaurentMassart2000` is used through Fable-2's `lem:B-aux-chi`; the entry is in Fable-2's B.11 header.
- The DOIs of the first two entries are from memory and should be checked before the entries go into `refs.bib`.

## Decisions for the Lead

1. **Transfer step: citation or full proof.** The fragment cites a published inequality. If the council wants the
   appendix to prove it, the fallback is to reproduce Prop. R of `T.md` (about one page, ghost sample and swaps). I
   recommend the citation: it is a standard published result and the brief allows it.
2. **Order inside `05h`.** The B.10 proof uses Fable-2's `lem:B-aux-det`, `lem:B-aux-chi`, `lem:B-aux-prior`,
   `lem:B-aux-mix`, which now sit inside the B.11 proof, after B.10. I recommend one paragraph "Auxiliary lemmas" at
   the start of `05h` with `lem:B-aux-subg`, the four lemmas of Fable-2, `lem:B-aux-tail` and `lem:B-aux-ridge`.
   `lem:B-aux-tail` can be merged into `lem:B-aux-prior` as items (c)–(e).
3. **Optional statement edit** (`05c_cited.tex` l.131, not a LOCK change): replace "`$C_X$` is a constant of the proof"
   by "`$C_X$` is the constant of Lemma `lem:B-aux-core` at `\bar s = s_0`". Old and new text are in the fragment header.
4. **Text around the proofs.** The intro of `05c` ("Results used without proof") must be reworded once the proofs
   exist; `05_proofs.tex` needs the line `\IfFileExists{sections/05h_cited_proofs.tex}{\input{sections/05h_cited_proofs}}{}`;
   the subsection header of `05h` is not in my fragments.
5. **Shared notation.** My B.10 proof and Fable-2's B.11 proof both define `\bar a_n`, `\mathsf e`, `\mathsf y`,
   `\hat b`, `\mathsf Q_S`, `\mathsf q(S)` with the same meaning. They could be defined once. Other local letters
   (`\mathsf d_S`, `\mathcal G`) have close but not identical meanings in the two proofs; each proof defines its own.

## Cross-flag notes

- **F14 (uniformity in B.10).** The thresholds `M_ct`, `n_ct` and the constants depend on the law only through
  `(s_0, A, B/sigma*^2, B'/sigma*^2, kappa_0, c_D)`. The design law `P_x` and `(alpha*, beta*)` are arbitrary. So the
  bound is uniform over all laws at a fixed tuple, and it stays uniform when `sigma*` varies with `n` as long as the
  two ratios stay fixed. This agrees with Astra's `F14_uniformity.tex`.
- **F15 (centred covariance in Lemma B.14(ii)).** The step is display `eq:B-aux-centred` in my proof of B.9(e):
  apply `E_2(q)` with `a = -w' zeta-bar` and drop the term `(w' zeta-bar)^2 >= 0`. This agrees with Astra's
  `F15_centering.tex`; Lemma B.14(ii) can cite B.9(e).
- **F6 (divisor of `Sigma-hat^zeta`).** CONFIRMED: divisor `n`, centred at `zeta-bar`, as in the source (`B2.md`
  l.45–48, `B2core.md` l.16). The identity `G_T = n Theta_T Sigma-hat^zeta_T Theta_T` is now proved in B.9(e).
- **F13 (window (W), negative `t`).** B.9(g) holds for every real `t` and needs no constraint. For very negative `t`,
  `m_n(t)` can be negative, while Definition B.6 asks for an integer `m >= 0` in (ND). Narrowing (W) to
  `0 <= t <= M log n` (Astra's `F13_window.tex`) removes the issue. B.10 only uses `t >= 16`.

## Interactions with other drafters

- Astra: I use Lemma B.2(b),(c),(d),(f),(h) and Lemma B.3 as proved in Astra's fragments. No overlap in labels.
- Fable-2: I use four of Fable-2's auxiliary lemmas (decision 2). `lem:B-aux-subg`, `lem:B-aux-tail` and
  `lem:B-aux-ridge` are available to Fable-2 if useful. No duplicate labels.

## Checks done

- Compile check in `ROOT/.rc_tmp/fable1/build/` (copy of the paper, my three fragments inserted, Fable-2's B.11
  fragment added for its labels, new bib entries added): `pdflatex`, `bibtex`, `pdflatex` twice. No errors, no
  undefined references or citations, no overfull lines.
- Numerical check of Lemma `lem:B-aux-tail` for `2 <= p <= 40` and of two constants (`c_sharp < 52`; the exponent
  `-1/4` in Step 4): `ROOT/.rc_tmp/fable1/checks/prior_check.py`, no violation.
- Not done: no simulation of the contraction bound itself, and no independent review of the three proofs yet.
