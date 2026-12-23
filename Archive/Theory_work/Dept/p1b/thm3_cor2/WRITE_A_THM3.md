# Commit A, Theorem 3 part: write record (lead theorist, Fable 5.2)

2026-12-09. File edited: `Manuscript/jrssb_draft/appendix/A3_thm3.tex` only, in old l.1–568 and old l.776–904.
Old l.569–775 (Lemma R to the end of the Cor 2 notes) is **byte-identical** (checked by script; now l.454–660).
Not committed. No statement or assumption is printed in A3; `sections/`, §A.1, Appendix B, A1, A5 and `Lean/` are
untouched.

## Result

| | Before | After | Change |
|---|---|---|---|
| A3 source lines | 904 | 671 | −233 |
| Theorem 3 part (up to Lemma R) | 568 | 453 | **−115** |
| Complements (old l.776–904) | 129 | 11 | **−118** |
| Paper pages (full build) | 188 (rebased HEAD) | 183 | −5 |
| §A.4 (heading positions, `pdftotext`) | p.81.65–98.00 = 16.35 pp | p.81.61–93.40 = 11.79 pp | **−4.56 pp** |
| Theorem 3 part | 10.04 pp | 7.82 pp | −2.22 pp |
| Complements | 2.60 pp | 0.21 pp | −2.39 pp |

Build (`tools/build.sh`): 183 pages, **0 errors, 0 undefined references, 0 undefined citations, 0 multiply-defined**.
Overfull boxes in A3: 0 (the baseline had one, 19 pt). `tools/lockcheck.sh 611a1545`: **PASS**. No `\todo` is left in
A3 (the five old ones are gone). No "it can be shown".

**The Theorem 3 part saved 115 lines, not the planned 180–226.** The plan's figures were my estimates from reading;
Astra C had already said the upper ends were not backed by identified lines. The gap is in three places: the
conventions (planned −16 to −22, done −5), the inputs (planned −25 to −28, done −8) and the setting section (planned
−29 to −37, done −17). In each, the Astra C fixes required text I had counted as removable: the response-scale
dictionary and the covariance identities; (I-4) in full for Cor 2 and the longer (I-6); the domination clause, the
null-target clause and the three proofs of the remarks. The complements came out as planned.

By block (source lines, old → new): organisation 15 → 14; conventions 66 → 61; inputs 41 → 33; Lemma P 30 → 17;
M0 50 → 46; F1 43 → 33; F2 51 → 45; (ii) 32 → 25; (i) 104 → 65; (iii) 81 → 76; setting 55 → 38.

## What was done, per item

- **Z1 (complements).** §"Three complements" is replaced by one closing paragraph, "Complements to the two results"
  (11 lines, no label). It points to `prop:B-A8b` (with its proof), to the paragraph on A9$'$ of `app:B-mis`, and to
  `prop:B-Cbeta`, and keeps the related-work sentence. Placement: at the end of the file, not at the end of
  §`A3:sec-setting` as FABLE_THM3 said, because two of the four pointers belong to Cor 2. The organisation paragraph
  refers to it.
- **Z2 ((i), posterior-mean route only).** Lemma `A3:H` and its proof are gone; Step 1 cites `lem:B-hell`(a) with
  $(p,P_x,\mu^\dagger,\sigma_\dagger^2)=(k,P_{x_\Cc},\alpha_\Cc+x^\top\bC,\sigC^2)$ and $\min\{1,z\}\le z$, giving the
  new display `A3:draw`. The event split `A3:hellred`, $K_\Sigma$, $N'(\omega,\epsilon)$, the Chebyshev display, the
  Markov sentence of Step 3 and the closing remark are gone. Steps 2–4 are the mean route: $\E[(v-\sigC^2)^2\mid S]\to0$,
  the trace identity `A3:cond` with the mean and spread limits, then `A3:hellmean` and Markov. $e_n$, $\kappa_n$ and
  all constants are unchanged. The tail route is not in this commit.
- **Z3 (setting and remarks).** One paragraph says where each assertion of the setting is proved, then three items
  keep the proofs of remarks 3, 4 and 6 (when A8(b) holds; $f_0$ and the Kullback–Leibler projection; collinear
  candidates).
- **Z4 (inputs, Lemma P).** (I-1)–(I-4) cite `A0t:condlaw`, `A2:closedform`, `A2:smoother`(e) with `A0t:ridgefit`,
  and `A2:summaries` items 1–2. Lemma P now states the response-scale law and the two moments, with proof by
  `A0t:condlaw`(b).
- **Z5 (F1).** Statement verbatim. Proof by (I-2), interlacing, `A2:smoother`(e) and `A0t:ridgefit` at $g=1$. The
  cross-check remark is deleted.
- **Z6 (conventions, repeated prose).** Sample objects cite the standing notation of `sec:B-posttools`. The "where
  A8 is used" paragraphs after M0 and F2 and the repeated "one null set" sentences are deleted; one Measurability
  paragraph and one clause at the end of (iii) remain. M0 and F2 keep statement and proof verbatim.
- **Z7 ((ii), (iii)).** Both remarks deleted. (iii) Step 1 uses $\mathrm{RSS}_T\le\norm{\mathsf u}^2$ and
  $\mathrm{RSS}_S=\norm{\mathsf u}^2-\norm{P_{\mathbb Z_S}\mathsf u}^2$. Step 2's sentence on the sign of $Q_T-Q_S$ is
  the clause "since $g_n>0$", with the intermediate bound $\nu g_n/(2b_0+Q_S)$ shown. (ii) proof is verbatim.
- **Z8 (N3).** (I-6) is the upper bound, in the "for every $\delta>0$, almost surely, for all $n\ge N$" form. The
  proof of `A3:L` uses $\delta_j=(\E W_{1j}^2+\frac1{k+1})^{1/2}-(\E W_{1j}^2)^{1/2}$. Lemma `A3:L` and `A3:lil` are
  verbatim ($2(V+1)$, $N_1\ge16$). Matching phrases changed in the organisation paragraph and after the lemma; the
  third (in the Measurability paragraph) no longer exists.

## Astra C "required fixes", one by one

1. **Note 9, cardinality, proof chain.** The closing paragraph keeps "related work on misspecified linear models, an
   analogy only; no step above uses it" (signed note 9). The A9$'$ redirect states "a fixed law and a fixed candidate
   set, $2\le\abs{\Cc}<\infty$, observed along one i.i.d. sequence" and gives the two-line reason. The chain is
   written out: "`prop:B-Cbeta`, whose proof is that of `A5:SH`".
2. **(i).** Explicit empty-model case at the start of Step 3 and again in Step 4; Step 2 says the inverse-gamma law
   holds for the empty model; mean and spread calculations are kept in full; the conclusion is stated "for every
   $\omega\in\Omega_0$ and every $\epsilon>0$". For the hand-off: Lean bounds the **joint** slice
   $\Pi(S,d_H>\epsilon\mid\Dn)$ by a posterior-moment bound (`postProb_slice_hellinger_le`), the paper the conditional
   probability; same route, same limits.
3. **KL direction, collinearity, numbering.** The KL item says "the Kullback–Leibler divergence of the truth from
   each of them is $+\infty$" after "the truth is not absolutely continuous with respect to any Gaussian working law".
   The collinearity item gives the intercept adjustment $(a-t\,\E c^\top x,\ b+tc)$ and the duplicated-column
   example. The pointer says "remarks 3, 4 and 6" of `app:rem-thm3` (the printed list has six items).
4. **Letters, IG convention, (I-4), guards, (I-1)/(I-3).** Lemma P cites "`A0t:condlaw`(b), the response-scale form
   of its item (a)"; only the response-scale clause survives, so (b) is the exact citation. The lemma states the
   density convention $v^{-a-1}e^{-B/v}$ "as in Section 2"; the word "rate" is gone. (I-4) keeps its number and items
   1, 2 in full. F1(ii) and (iii) treat $S=\emptyset$ separately ($D_\emptyset=1$; $Q_\emptyset=n-1=\mathrm{RSS}^{\rm std}_\emptyset$);
   (I-3) is stated for a nonempty model. (I-1) is kept as a number and now names `A0t:condlaw` (the completed
   square is inside its proof); `A2:slab` is cited once, for $Q_S\ge0$. (I-3) names `A2:smoother`(e) only, plus
   `A0t:ridgefit`.
5. **Dictionary, identities, A8(b) scope.** The "Draws" paragraph keeps $(\vartheta_S,\tau^2)$, $\theta=s_y\vartheta$,
   $v=s_y^2\tau^2$, $b_S=\hat D_S^{-1}\theta_S$, and notes that Section 2 writes $(\theta_S,v)$ for the standardised
   pair. The two identities are the new display `A3:std`. The sentence after Lemma L reads "In the proof of
   Theorem 3, A8(b) is used here and nowhere else". "Regular index" is verbatim.
6. **Line estimates.** Replaced by the measured figures above.

## Labels

- **Removed:** `A3:H`, `A3:hellred`, `A3:N`, `A3:sec-N`, `A3:sec-comm` (no consumer outside A3; none left inside).
- **Added (internal):** `A3:std` (standardisation identities), `A3:draw` (bound for one draw).
- **Kept:** every other A3 label, including `A3:P`, `A3:sec-P`, `A3:M0` (a)–(e) with its proof for general $S$,
  `A3:F1`, `A3:F2`, `A3:L`, `A3:cond`, `A3:hellmean`, `A3:ex`, `A3:odds`, `A3:gain`, `A3:lil`, `A3:sec-setting`, and
  (I-4), (I-7), (I-8); the conventions paragraph for Cor 2 and the first sentence on measurability are verbatim.
- **New read-only citations of §A.1:** `sec:B-posttools`, `A0t:condlaw`, `A2:slab`, `A2:closedform`,
  `A2:smoother`(e), `A0t:ridgefit`, `A2:summaries` (with `lem:B-post`), `lem:B-hell`(a). Appendix B and A5:
  `app:assumptions`, `app:rem-thm3`, `prop:B-A8b`, `app:B-mis`, `prop:B-Cbeta`, `A5:SH`.

## For the splice and the review

- The Cor 2 block cites, from my part, only (I-4) items 1 and 2 and `A3:M0`(a); both are intact.
- If the Cor 2 replacement removes `A3:sec-R`, `A3:sec-cor2i` or `A3:sec-cor2ii`, the organisation paragraph
  (l.10–12) must be adjusted; it cites the three.
- Lean correspondence is unchanged module by module. Two constants in the paper now coincide with Lean where they
  did not before: F1(iii) goes through the ridge-fit bound with $(1+1/g)/(n+1)$ at $g=1$, and `A3:L` uses Lean's
  $\delta_j$. Lean docstrings quote old A3 line numbers; that is a comment refresh for the Lean pod.
- Commit B1 will replace Steps 2–4 of (i) and Lemma P's moment clause; B2 will replace the displays of (ii) and of
  (iii) Step 2. Nothing else in this commit depends on them.
