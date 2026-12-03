# Proofs-appendix fix package (flags F1–F18)

Lead-P, Theory Dept. Branch `dept/theory-proofsfix`. The inputs are read-only: writing/main @ **c4255bef**
(`Docs/Writing/reviews/PROOFS_FLAGS.md`, `PROOFS_R1.md`, `paper_smcbvs/sections/`) and LOCK v1.0.1 = f47c99eb.
Drafters (all at high effort): Fable-1 (Fable 5.2), Fable-2 (Fable 5.2) and Astra (Astra 6.2). The Lead integrated
and cross-checked every proof.

**Status:** DEFINITIVE — council PASS: R1 Fable 9.2 / Astra 9.0 / Neon 8.8 (fixes T1–T9, RESPONSE_R1.md); R2 (fix-only) Fable 9.5 / Astra 9.8 / Neon 9.6, T1–T9 9/9 RESOLVED, 0 regressions (supersedes the check record below).

## How to use this package

- **Primary route for the core edits.** From the root of a fresh Writing checkout at c4255bef (the directory containing `Docs/`), run `patch -p1 < paper_core.diff`, using the path to the supplied `tex/paper_core.diff` for the redirection. The patch applies the core section edits and creates `sections/05h_cited_proofs.tex` under `Docs/Writing/paper_smcbvs/`.
- **Checked alternative, including optional edits.** On a fresh copy of the base sections run `python3 tex/apply_package.py SECTIONS_COPY [--with-lock] [--with-f5]` from the package directory. Choose `--with-lock` for approved Section 3 changes F16 and F17 and `--with-f5` for the Section 1 column rename. The script checks the SHA-256 of every selected existing target against c4255bef and requires 05h to be absent before writing. Substring edits additionally check for a single occurrence in their target line range. Choose one application route per copy.
- **Bibliography for either route.** Append the four entries in `tex/refs_additions.bib` to the paper’s `refs.bib` once, then rebuild the bibliography and paper.
- **Reading individual edits.** Headers in `tex/fragments/` identify the target, base lines, source and any new bibliography entries. The new B.8 follows 05g and contains the auxiliary lemmas and the proofs of Propositions B.7, B.9, B.10, B.11, B.12 and B.13, in that order.
- **Compile check.** The Lead built the paper in `.rc_tmp/lead/build/` with all edits, including LOCK and F5, and the
  bib additions. The build ran pdflatex, bibtex and pdflatex ×3. Results:
  - 0 errors, 0 undefined references or citations, 0 overfull boxes;
  - 99 pages in all; B.8 runs from p.82 to the end.
  - No PDF is committed.
- **Section order after the edit:**
  - B.1 notation;
  - B.2 tools;
  - B.3 results used by the assemblies (the label `sec:B-cited` is kept);
  - B.4 design;
  - B.5 Theorem 3.1;
  - B.6 Theorem 3.3;
  - B.7 Theorem 3.6;
  - **B.8 proofs of B.3**.
- **No circularity.** B.8 uses only B.1–B.3 and its own auxiliary lemmas, with no label from 05d–05g; the Lead
  checked this by grep.

## Outcome table

| Flag | Outcome | Where |
|---|---|---|
| F1 | PROVED (all cited items) | 05h (new); 05b (B.2(c)(d)(f), B.3(a), B.4); 05c intro; 05_proofs |
| F2 | PROVED (C_fd explicit; c₀(5,2) ≈ 775.55; cutoffs 111.394… and, at p = n², 49.817… derived) | 05c eq:B-csel; new Remark rem:B-csel in 05d; 05a row |
| F3 | PROVED (as stated; Section 3 unchanged) | new Lemma lem:B-aux-below at the end of 05g |
| F4 | RECOMMEND: keep appendix-only; retitle the paragraph | 05f l.147 (optional) |
| F5 | RECOMMEND: x_j → X_j in Section 1 (not LOCK) | 01_model l.53, l.141 |
| F6 | CONFIRMED (divisor n, centred at ζ̄) | none |
| F7 | RECOMMEND: retain | none |
| F8 | RECOMMEND: retain | none |
| F9 | CONFIRMED / recorded | none |
| F10 | CORRECTED (class-uniform reading; diagonal argument removed) | 05c l.168–169; 05d proof of lem:B-unif |
| F11 | CORRECTED (remark reworded) | 05b l.189–190 |
| F12 | CORRECTED (lower limit max{0,m+1}) | 05c l.30 |
| F13 | CORRECTED ((W) narrowed to 0 ≤ t ≤ M log n, M ≥ 1) | 05d l.42 |
| F14 | CORRECTED ((R-a) at fixed parameter values; varying σ* via (R-d)) | 05e l.13–15 |
| F15 | CORRECTED (choice a = −wᵀζ̄ written out) | 05d l.55–56 |
| F16 | **LOCK CHANGE** (min ∅ := +∞) | 03_theory l.54 |
| F17 | **LOCK CHANGE** (K = abs(C) when all candidate columns are retained) | 03_theory l.429 |
| F18 | RECOMMEND: retain; no LOCK edit | none |

---

## F1. Appendix B is not self-contained: PROVED

Appendix B now supplies proofs for the items flagged in F1. The B.3 heading and introduction describe the results used by the assemblies and point to their proofs in B.8. In the existing statements and definitions, `eq:B-csel` gives the explicit $C_{\rm fd}(k,A)$ used in $c_0(k,A)$ (F2), Proposition B.11 specifies common tail multipliers and onsets for each tolerance (F10), the sum defining $R_m$ starts at $\max\{0,m+1\}$ (F12), and clause (W) requires $M\ge1$ and $0\le t\le M\log n$ (F13). Proposition B.10 identifies $C_X$ with the constant of `lem:B-aux-core` at $\bar s=\sz$. All these edits are in Appendix B. The Section 3 proposals F16 and F17 are separate opt-in changes. The B.2 introduction no longer mentions items "used as stated" (R1 fix T1).

| Item | Outcome | Fragment / location | Drafter | Internal source |
|---|---|---|---|---|
| Lemma B.2(c), monotone SSq | PROVED (variational form) | `05b_B2c_score.tex`, replaces 05b l.97–98 | Astra | P1/PROOF_v3:90–113; P3/PROOF_v2:94–110 |
| Lemma B.2(d), interlacing | PROVED (direct half-interlacing λ_i ≤ λ′_{i+1}) | `05b_B2d_score.tex`, replaces l.99 | Astra | P3/PROOF_v2:122–130 |
| Lemma B.2(f), sandwich | PROVED (SVD) | `05b_B2f_score.tex`, replaces l.105 | Astra (Lead added the step (λ+1)/((n+1)λ+1) ≤ (1+1/λ)/(n+1)) | P1/PROOF_v3:90–108 |
| Lemma B.3(a), R′(a′) | PROVED (common standardised draw; B.2(a),(g),(h)) | `05b_B3a_scale.tex`, replaces l.146–152 | Astra | L-SCALE:28; R_reduction:29–37 |
| Lemma B.4 (H.4 and H.6) | PROVED (normal affinity; a_σ ≥ a_σ⁴ = 4q/(1+q)²; Pythagoras) | `05b_B4_hell_proof.tex`, replaces l.212–227 | Fable-1 | B_transfer/H.md H.4, H.6 |
| Prop. B.7 (cutoff) | PROVED (ratio ≤ ½, geometric tail) | 05h, "Proof of Proposition B.7" | Astra (Lead renamed q_k → 𝗁_k, since q is the window) | L-SIZE:37–78 |
| Prop. B.9 (a)–(g) | PROVED; c₁ = 1/576, with c₂ as stated | 05h, with lem:B-aux-subg | Fable-1 | B1.md:28–70; B2core.md:29–89; B2.md:45–92 |
| Prop. B.10 and "Moreover" | PROVED with c_ct = ½, C′_ct = 33, C_ct as stated, C_X explicit (eq:B-aux-CX), for every κ₀ ∈ (0,1) | 05h, with lem:B-aux-tail, -ridge, -core, -transfer | Fable-1 | W3-DIST X.md §0–7; DIST12 D.1–D.5; T.md; H.md |
| Prop. B.11 | PROVED via the per-n bound lem:B-aux-fd (E ≤ C_E r_n for n ≥ n_fd) and Markov | 05h, with lem:B-aux-det, -chi, -prior, -mix, -fd | Fable-2 | W1-T03R PROOF:74–99,160–205; P3/PROOF_v2:122–381; P1/PROOF_v3 |
| Prop. B.12 | PROVED (n_E = n_fd; lem:B-aux-fd(ii)) | 05h | Fable-2 | C_expectation.md:20–55 |
| Prop. B.13 | PROVED (one-step supersets; identity (s₀+1)(p−s₀)−(2p−1−s₀) = (s₀−1)(p−s₀−1)) | 05h | Fable-2 | LB_rate_lower_bound.md |

Integration decisions made by the Lead:

1. **Layout of 05h.** All auxiliary lemmas come first, in this order: subg, det, chi, prior, tail, ridge, mix.
   - B.10 uses lemmas that Fable-2 wrote for B.11, so they must precede it.
   - lem:B-aux-mix now defines ā_n itself, so it no longer depends on the notation paragraph of B.11.
   - The proofs then follow in the numbering order B.7, B.9, B.10, B.11, B.12, B.13.
2. **Transfer step in B.10: cite, do not reprove.** Lemma lem:B-aux-transfer cites:
   - the Vapnik–Chervonenkis relative-deviation inequality, in the form of Anthony & Shawe-Taylor (1993), via
     Boucheron, Bousquet & Lugosi (2005, Thm 5.1);
   - Sauer's lemma (1972).

   The fragment handles measurability itself (countable rational subclass, then a Fatou limit). The Lead checked that
   the radius η_n² = (4/n){d log p + 2(d+1) log(2n+1) + log(4/δ)} is that inequality solved for δ, with trace count
   p^d (2n+1)^{2(d+1)}.
3. **Wording of 05c.** The heading "Results used without proof" becomes "Results used by the assemblies". The label
   `sec:B-cited` is kept, and the first paragraph points to Section B.8. The list of "used as stated" items in l.5–9 is
   deleted, since all of them are now proved in place. The sentence on Section B.3 in 05_proofs.tex changes to match,
   and the 05h input line is added.
4. **Optional statement edit (not LOCK)** at 05c l.131: "C_X is a constant of the proof" becomes "C_X is the constant
   of Lemma lem:B-aux-core at s̄ = s₀" (`05c_CX_pointer.tex`). It is included because it makes the "Moreover" part
   checkable.

Gaps that the drafting found and closed (none changes a statement):

- **Empty true model.** The true model of the fixed design can be empty (s₀ = 0, or all true columns removed).
  lem:B-aux-tail(c) covers s₀ = 0.
- **c_D > 1.** This is allowed in B.10; the proof uses min{c_D, 1}, which only weakens (ND).
- **Gamma shape in the variance step.** The inverse-gamma shape a₀ + n/2 is not a half-integer. The variance step
  splits the gamma variable into χ²_n/2 and Gamma(a₀, 1) parts, so only Laurent–Massart is needed.

New bibliography entries: `LaurentMassart2000`, `BoucheronBousquetLugosi2005`, `AnthonyShaweTaylor1993`, `Sauer1972`
(`tex/refs_additions.bib`). All four are published, and each DOI was resolved at doi.org.

## F2. C_sel and the values 111.4 and 49.8: PROVED

**Drafter:** Fable-2. **Source:** P3/STATEMENT.md:21 and P3/PROOF_v2.tex:194 (the noise constant C_*);
LOCKED_STATEMENTS.md:215–225, 355–365.

- **The constant.** The source's C_* is explicit:

  C_fd(k,A) = 2k + 3[A j₀(k) + k + log(j₀(k)+1) + 1], with j₀(k) = ⌈(2A+1)k⌉ + 1.

  It is now defined in eq:B-csel (`05c_F2_csel_eq.tex`, replacing 05c l.151–159). The text also notes that c₀(k,A)
  is nondecreasing in k. The notation-table row is updated (`05a_F2_notation_row.tex`).
- **The new Remark rem:B-csel** (`05d_F2_csel_remark.tex`, inserted after the proof of Lemma B.15, 05d l.191) gives:
  - **How C_sel enters.** c_β = C_β²/16, where 16 = 2·4·2 (ϑ² ≥ b²/2 on E₁; φ₀ = φ/2; log(p√n) ≥ ½ log n).
  - **The values.** At s = 5, A = 2: j₀ = 26, C_fd = 184 + 3 log 27 = 193.887…, c₀ = 4C_fd = 736 + 12 log 27 ≈ 775.55
    (> 544), and C_sel = 4√c₀ = 111.394…. The hypothesis C_β > C_sel is strict, so C_β ≥ 111.4 suffices.
  - **The p ≥ n^a variant.** C_β > C_sel/√(2a+1). At p = n² the cutoff is C_sel/√5 = √(8c₀/2.5) = 49.817…
    (approximately 49.8), so C_β ≥ 49.82 suffices. C_β = 49.8 is below the cutoff.

  The remark states that C_β ≥ 111.4 is sufficient uniformly in 2 ≤ p ≤ n² and that C_β ≥ 49.82 is shown sufficient
  only at p = n². Theorem 3.3 uses C_sel only.
- **Lead check.** Every number was recomputed with 40-digit decimals:
  - C_fd(5,2) = 10 + 3(58 + log 27) = 184 + 3 log 27 = 193.88751…;
  - c₀(5,2) = 4C_fd(5,2) = 736 + 12 log 27 = 775.55004… (irrational; the second term of the maximum is 544);
  - C_sel(5,2) = 4√c₀(5,2) = 111.39479… < 111.4;
  - cutoff at p = n²: √(8c₀(5,2)/2.5) = 49.81726… < 49.82 (and > 49.81);
  - c₀(1,1) = 128 > 4C_fd(1,1) = 80 + 12 log 5 = 99.313….

  Nothing is dropped, and LOCK note (1) is honoured as written: 111.4 and 49.8 both appear, 49.8 as the rounded cutoff.

## F3. The abs(C) = 2 counterexample: PROVED

**Drafter:** Fable-2. **Source:** no internal proof existed; this is a new short proof from Lemma B.2(a),(b),(f) and
ChenChen2008, which is already in refs.bib.

- **Placement.** New Lemma lem:B-aux-below (`05g_F3_below_threshold.tex`) is appended to 05g, after the proof of
  Corollary 3.7.
- **Setting.** p = 2, x ~ N₂(0, I), yr = β_n x₁ + ε, β_n = C_β √(log(2√n)/n), with C_β < √2.
- **Result.**
  - Π(S₀ | D_n) → 0 in probability and in expectation.
  - P{Π ≤ n^{−κ}} → 1 for every κ < ½ − C_β²/4.
- The example meets every hypothesis of Theorem 3.3(b) and Corollary 3.7(ii)(b) except C_β > C_sel. The sentence at
  03_theory l.567–569 is therefore proved as it stands, and Section 3 is not changed.
- The optional cross-reference in Section 3 was not taken, because it would be a LOCK edit.

## F4. Expectation form of Theorem 3.3(b): RECOMMEND (keep appendix-only)

**Drafter:** Astra.

- Keep Proposition B.21 in the appendix only; a LOCK change is not worth it.
- Optional retitle at 05f l.147: `\paragraph{Expected posterior loss under Theorem~\ref{thm:th-select}(b).}`
  (no fragment).

## F5. x_j in Section 1: RECOMMEND (not a LOCK change)

**Drafter:** Astra. Replace x_j by X_j at 01_model.tex l.53 (two occurrences, including the norm) and l.141 (one
occurrence); see `01_F5_columns.tex`, or apply it with `--with-f5`. Section 1 is not LOCK text. This matches Appendix B
and Table B.1.

## F6. Definition of Σ̂^ζ: CONFIRMED

**Drafters:** Astra and Fable-1 agree. The divisor is n and the matrix is centred at ζ̄, as in B2.md:45–50 and
B2core.md:16. The identity G_T = n Θ_T Σ̂^ζ_T Θ_T is now proved in B.9(e). No change.

## F7. ε and K with two meanings: RECOMMEND (retain)

**Drafter:** Astra. Each use follows its Section 3 statement and is scoped. Making them one letter would need a LOCK
edit, which this item does not justify. No change.

## F8. Two scopes of the posterior symbol in B.7: RECOMMEND (retain)

**Drafter:** Astra. Both scopes are declared (05g l.77 and the notation table). No change.

## F9. Sampler symbols avoided in Appendix B: CONFIRMED (recorded)

No action. The new 05h keeps the rule: it introduces no ω, ξ, Ξ, ψ or ℓ as a proof object (ψ appears only in
the existing constant c_ψ of Section 3 and B.3). The Lead checked this by grep.

## F10. Threshold sentence of B.11 vs the argument of Lemma B.17: CORRECTED

**Drafters:** Astra and Fable-2; the Lead chose between their versions.

- **Which reading the proof supports.** The proof supports the **class-uniform** reading. lem:B-aux-fd bounds the
  expectation at each n ≥ n_fd for every fixed design that meets the hypotheses at that n. Both C_E and n_fd depend
  only on (s₀, A, B, φ₀, g₀, c_bm).
- **The threshold sentence** (`05c_F10_fd_thresholds.tex`, replacing 05c l.168–169) now says that K_η and N_η are
  common to the class, with N_η ≥ c_bm/(c_bm − c₀).
- **The proof of Lemma B.17** (`05d_F10_unif_proof.tex`, replacing 05d l.225–255) is now direct: it applies the
  class-uniform Proposition B.11 at level η and takes a supremum over each class (R1 fix T5, so B.11 still serves
  Theorem 3.3). The subsequence argument, and the auxiliary n_w and χ°_n used only inside it, are removed.
- 05f l.105 ("existence constants") now names the constants as the maxima of those of Lemma B.17 (R1 fix T6,
  `05f_F10_constants.tex`).
- The statement of Lemma B.17 is unchanged.

## F11. Coded truth under the scale reduction: CORRECTED

**Drafter:** Astra. `05b_F11_scale_remark.tex` replaces the last sentence of 05b l.189–190 with: "The design Xr, its
standardisation X and the column scales d_j are unchanged. The transformed coefficients are β*/σ∘, so the coded truth
and centred signal become ϑ*/σ∘ and μ/σ∘, respectively." This agrees with the opening reduction in 05f.

## F12. R_m for negative m: CORRECTED

**Drafter:** Astra. The lower limit of the sum becomes max{0, m+1} (`05c_F12_tail.tex`, 05c l.30). No proof changes.

## F13. Clause (W) for negative t: CORRECTED

**Drafter:** Astra; Fable-1's note agrees.

- (W) now reads "if q = q_n(M) with M ≥ 1, Assumption `a:th-sparse` holds and 0 ≤ t ≤ M log n"
  (`05d_F13_window.tex`, 05d l.42).
- Theorem 3.1 and B.10 use only t ≥ 16 > 0, so no use is lost.

## F14. (R-a) with σ* varying in n: CORRECTED

**Drafter:** Astra; the Lead added the "may change with n" clause and the (R-d) routing, and Fable-1's F14 note
agrees.

- (R-a) is now "Uniformity at fixed parameter values" (`05e_F14_uniformity.tex`, 05e l.13–15).
  - At a fixed tuple (s₀, A, σ*², B, B′, κ₀, c_D), the constants and the threshold are common to every law at each n.
  - P_x, p, α* and β* may change with n.
  - A σ* that changes with n is handled by (R-d), at σ*² = 1.
- B.10's proof shows that the constants depend on σ*² only through B/σ*² and B′/σ*².

## F15. Centred covariance in Lemma B.14(ii): CORRECTED

**Drafter:** Astra; the Lead kept the q/q′ sentence, and the step is the same as eq:B-aux-centred in Fable-1's B.9(e).
`05d_F15_centering.tex` replaces 05d l.55–56. The first inequality is the definition of the event. For the second,
take a = −wᵀζ̄; the left side is then wᵀΣ̂^ζ w, and the right side is ≥ ½ Var(wᵀζ).

## F16. bbmin when S₀ = ∅: LOCK CHANGE

**Drafter:** Astra.

- Target: 03_theory.tex l.54 (`LOCK_03_F16_empty_truth.tex`).
- **Old:** `b_j:=\frac{\abs{\beta^*_j}\,\sd(x_j)}{\sigs},\qquad \bbmin:=\min_{j\in\Sz}b_j .`
- **New:** `b_j:=\frac{\abs{\beta^*_j}\,\sd(x_j)}{\sigs},\qquad \bbmin:=\min_{j\in\Sz}b_j` followed by the line
  `\quad(\min\emptyset:=+\infty).`
- **Why.** Theorem 3.1 allows s₀ = 0. With this convention every lower bound on bbmin holds vacuously, and no proof
  changes. The appendix uses bbmin only with s₀ ≥ 1.

## F17. Cap equals abs(C): LOCK CHANGE

**Drafter:** Astra.

- Target: 03_theory.tex l.429 (`LOCK_03_F17_cap.tex`).
- **Old:** `The results concern $n\ge2\abs{\mathcal C}$, where the cap is $K=\abs{\mathcal C}$.`
- **New:** `The results concern $n\ge2\abs{\mathcal C}$. In this range $K=\abs{\mathcal C}$ whenever all candidate
  columns are retained.`
- **Why.** In a finite sample a candidate column can be constant, for example with binary predictors. Lemma B.24(a)
  gives retention for all large n almost surely, and that is the only form the proof of Theorem 3.6 uses.

## F18. Section 3 notation: RECOMMEND (retain; no LOCK edit)

**Drafter:** Astra. No marked item changes a displayed assertion, and each is scoped where it is used. A LOCK edit for
notation alone is not recommended. Appendix B keeps its own side of each clash; the new 05h was checked for this.

---

## LOCK CHANGE items (for separate approval)

1. **F16:** 03_theory.tex l.54, add `(\min\emptyset:=+\infty)` (text above).
2. **F17:** 03_theory.tex l.429, qualify the cap sentence (text above).

No other Section-3 statement or assumption changes. The LOCK file was not edited.

## Check record

- Lead review of every fragment: done (see `drafts/*/NOTES.md` for the drafters' own checks).
- Compile check: clean (see above).
- Council R1: Fable 9.2, Astra 9.0, Neon 8.8 (0 BLOCKING); fixes T1–T9 integrated.
- Council R2: pending.
