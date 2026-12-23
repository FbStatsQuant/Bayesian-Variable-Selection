# Response to council R1 (A6 bounded SNR, LOCK v1.1) — Lead-K, 2026-12-01

R1 scores: Opus 5.5 high **8.6**, Sol high **8.4**, Neon high **8.3** (bar 8.5 at every seat): not a pass.
Manager ruling: triage approved, fix everything; hand-off option (a) (one G-a fragment at `03_theory.tex` l.518, a
by-line list of the G-b sites, G-b prose stays with Writing); R2 fix-only on the same seat threads.

Fixes are in the diff `e3a3ad85..HEAD`. "Drafted by" says who wrote the text that was applied. Astra's drafts are in
`FIX_DRAFTS_ASTRA.md`; the Lead checked each one before applying it, and Astra checked the Lead's drafts (its part F).

| Finding | Level | Fix | Where | Drafted by |
|---|---|---|---|---|
| SOL-1 | BLOCKING | The sufficiency sentence now has the rank condition: "Under A1, if $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, A9′ holds whenever the left-out signal is affine in the candidates plus a centred normal term independent of them, possibly identically zero; no other condition on the law of the candidates is needed." The opening is now "The Gaussian part of A9′ restricts only what the candidates leave unexplained." The failure example now says where the mixture lives (a set of candidate values of positive probability; different means). | lock, A9′ "What it does and does not require" | Astra (sufficiency sentence, opening); Lead and Astra (failure example: Astra's precise condition, shortened by the Lead) |
| SOL-1, hand-off part; OPUS-1; NEON-2 | MAJOR | New fragment `LOCK_03_Ga_remark.tex` (l.518, LOCK CHANGE; 8th LOCK entry of `apply_package.py`; `lock_03.diff` regenerated). `CHANGES.md` §4 now lists every G-b site of the paper by line, with the governing lock v1.1 text and what Writing does (9 rows, all in Section 3), and the sites checked and not affected. | `tex/`, `CHANGES.md` §4 | Astra (fragment body, site table, sweep); Lead (integration, shortening of the table) |
| NEON-1 | MAJOR | `05f_proof_S.tex` l.24–25 (Step 0 of the Thm S proof): "…the same standardised effects $b_j$ and the same ratio $\operatorname{Var}(x^\top\beta^*)/\sigma_*^2$; the assumptions are statements about $x$, the $b_j$, this ratio, $S_0$ and the noise law". New fragment `A6_05f_step0_scale.tex`. | `tex/` | Lead; checked by Astra (F1: OK) |
| (sweep ordered by the Manager) | — | One more wording site: Lemma B-floor Step 2 credited A6 alone for the bound on every effect; it now reads "Assumptions A6 and A7′(a) together bound every standardised effect". No further old-A6 wording in `05*.tex` or elsewhere in the paper (two independent sweeps). | `A6_05d_floor_step2.tex` | Astra |
| SOL-2 | MINOR | G-a: "The coefficient vector $(\alpha_{\mathcal C},\beta^{\mathcal C})$ is not unique, so specifying the support $S_0^{\mathcal C}$ requires a convention." (the intercept alone can be unique). Same wording in the fragment. | lock, remark after A9′; `LOCK_03_Ga_remark.tex` | Astra |
| SOL-3, OPUS-2 | MINOR | "diverges, and no others" → "is unbounded, and no others". For the same reason: paper "but $R^2$ may not tend to one" → "but $R^2$ stays uniformly below one"; lock "rules out $R^2\to1$" → "keeps $R^2$ uniformly below one". | `LOCK_03_A6_fair.tex`, `LOCK_03_A6_words.tex`; lock A6 | Lead ("is unbounded"; checked by Astra, F3: OK); Astra (the $R^2$ clause, F5) |
| SOL-4 | MINOR | "above $1/(1+\bar\kappa)$" → "at or above"; "which is the prior variance of the slab" → "which is the order of the prior variance of the slab in a direction of near-collinearity (about $nv$)". | `LOCK_03_A6_use.tex` | Lead, after Astra's check (F4). Astra proposed a longer three-sentence version with $nv/(1+\lambda)$; the Lead kept one clause, in the words of the paper's Section 1 ("in a direction of near-collinearity it sets the prior variance to about $nv$") |
| SOL-5 | MINOR | "best spurious superset" → "one-null additions $S_0\cup\{j\}$" (verdict, simulation definition, simulation reading); the RSS-gain quotient is read as zero when $Mx_j=0$. | `gauss/COUNTEREXAMPLE_CHECK.md` | Astra |
| OPUS-3 | MINOR | $5p\,e^{-cn/L^4}$ → $5p\,e^{-c_2n/L^4}$ in the v1.1 note. | `wave2/shared/L-DES.md` | Lead |
| NEON-3 | MINOR | Prop. B-conc(b) now states both inequalities: $\|D_X\beta^*\|^2\le\|P^\perp_{\mathbf 1}X^{\rm r}\beta^*\|^2/g_0\le2\bar\kappa\sigma_*^2(n-1)/g_0$. | `A6_05c_conc_b.tex` | Lead; checked by Astra (F2: OK) |
| NEON-4 | MINOR | Header of `D/PROOF.md`: edited sections listed correctly (Step 5 added, "§8 (L-DES row)" removed). | `wave2/D/PROOF.md` | Lead |

**Also changed, as a consequence.** The lock change history says "may differ from the true conditional law" instead of
"not the true density" (Astra: the approximation can coincide with the true law). Lock line references in `D/PROOF.md`
and `S/PROOF.md` refreshed (the lock grew by two lines). `CHANGES.md` updated (counts, quotes, council record).

**Declined (one of Astra's proposals, not a council finding).** Astra proposed to qualify the lock sentence "it is exactly
A1 for the candidate data" (A9′, "Why this form") by nonsingularity. That sentence is v1.0 text, outside this revision,
and its next sentences already say what full rank is for. Not changed.

**Rebuild.** `apply_package.py --with-lock` on a fresh copy at `0fd2cb7c`: 45 appendix edits, 8 LOCK edits, 19
fragments; both diffs reproduce the applied package; without `--with-lock`, `03_theory.tex` is untouched. `latexmk -pdf`:
0 errors, 0 undefined references or citations, 0 multiply defined labels, 0 overfull boxes, 0 underfull boxes; 102 pages.
