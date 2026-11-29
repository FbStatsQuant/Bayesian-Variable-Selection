SCORE: 9.2/10

Council R1, seat FABLE (Claude Fable 5.2, fresh). Package: `dept/theory-proofsfix` @ 94068ff0,
`Theory_work/Dept/proofs_fix/` (05h_cited_proofs.tex, fragments, apply_package.py, paper_core.diff,
refs_additions.bib, PROOFS_FIXES.md). Reviewed on a scratch copy of the paper under
`.rc_tmp/council-fable/paper/`, patched with `apply_package.py --with-lock --with-f5`.

Verdict: PASS. No BLOCKING and no MAJOR finding. Every proof was checked line by line and proves its
statement as stated in Appendix B after the flagged edits. Two MINOR findings, both local.

## Findings

R1-FABLE-1 [MINOR] `05b_tools.tex` l.5–7 (patched file; not touched by any fragment) — the opening
sentence of Section B.2 still says "Items marked ``used as stated'' are standard facts whose proofs are not
reproduced; Section B.3 lists them with the other results that the proofs use without proof." After the
package this is false: no item is marked "used as stated" any more (B.2(c), (d), (f), B.3(a), B.4 are
proved in place), Section B.3 is retitled "Results used by the assemblies", and its new intro says the
results are proved in Section B.8. It contradicts F1 = PROVED and is the only stale sentence left
(grep over the patched `sections/*.tex` for "used as stated", "without proof", "not reproduced").
— Fix: replace l.5–7 by "The results of this section hold for every data set; no probability enters."
(delete the second sentence), and add this edit to `apply_package.py` and `paper_core.diff`.

R1-FABLE-2 [MINOR] `tex/apply_package.py` l.8 (docstring) and l.76–87 — the docstring says each edit
"checks that the old text is found exactly once", but only the edits that carry an `old` substring are
asserted (`assert block.count(old) == 1`); the others replace or insert by line number with no check
(for example `05c_cited.tex` 168–169, `05g_proof_M.tex` after 547). On the stated base c4255bef the
result is correct (checked: applying `paper_core.diff` with `patch` gives files identical to the script
output on the 8 core files; the only differences are `01_model.tex` and `03_theory.tex`, which carry the
opt-in F5 and LOCK edits and are not in the core diff). If the Writing team's files have moved, the script would silently replace the wrong
lines. — Fix: either reword the docstring ("line-range edits assume base c4255bef; substring edits are
checked") or add an anchor substring to each line-range edit. The Writing team can also apply
`paper_core.diff` with `patch`, which does check context.

No other finding. The points below were examined as possible issues and are not findings:
- `lem:B-aux-core`, constant c_♯: the proof needs 2Γ(0.51)·0.005^{−0.51} < 52; the value is 51.845, so
  the margin is small but the inequality holds.
- Lemma B.17 (05d l.260–268) is now proved from `lem:B-aux-fd` and Markov, a forward reference to B.8.
  B.8 uses no label of 05d–05g, so there is no circularity.
- F4 has no fragment (recommendation plus an optional retitle of 05f l.147). That is consistent with
  PROOFS_FIXES.md.

## Verdict per flag

- F1 — OK. All results of B.3 and the five in-place items are now proved (see R1-FABLE-1 for one stale sentence).
- F2 — OK. Remark `rem:B-csel` is correct; numbers recomputed: C_fd(5,2)=193.8875, 4C_fd=775.550>544, C_sel(5,2)=111.39, variant 49.82, c_0(1,1)=128>99.31; factor 16=2·4·2; monotonicity of c_0 in k holds.
- F3 — OK. `lem:B-aux-below` (Steps 1–3) proves the Section-3 sentence for |C|=2, C_β<√2, as stated.
- F4 — OK. Keep appendix-only; Prop B.12 is proved and is what 05f uses.
- F5 — OK. x_j→X_j in Section 1 (two places); the Section-3 `sd(x_j)` is the predictor, correctly left.
- F6 — OK (confirmed, no change).
- F7 — OK (retain).
- F8 — OK (retain).
- F9 — OK (confirmed).
- F10 — OK. The class-uniform sentence of Prop B.11 is proved directly (K_η=C_E/η, N_η=n_fd, Markov); the diagonal argument is gone and Lemma B.17 is shorter and correct.
- F11 — OK. Remark after B.3 is correct.
- F12 — OK. Lower limit max{0,m+1} in R_m; consistent with every use.
- F13 — OK. (W) narrowed to 0≤t≤M log n, M≥1; the only use (05e l.172) is inside that range.
- F14 — OK. (R-a) reworded; σ* varying with n is routed through (R-d).
- F15 — OK. Lemma B.14(ii): centering a=−wᵀζ̄ gives the second inequality.
- F16 — OK. LOCK CHANGE (min ∅ := +∞) is marked, minimal, and consistent with the proofs.
- F17 — OK. LOCK CHANGE (cap sentence) is marked and correct.
- F18 — OK (retain).

## What I checked in detail

Compile (scratch copy only): package applies cleanly to all 9 files; pdflatex+bibtex, 0 errors, 99 pages,
no undefined reference or citation, no multiply-defined label, no overfull box. The four new bib entries
resolve. `paper_core.diff` applies cleanly with `patch` and matches the script output on the 8 core files.

Proofs verified step by step, with every constant recomputed by hand (numbers also by a short script):
- B.10 (contraction): sandwich display; `lem:B-aux-core` Steps 1–7 (events G1–G3, bounds (2a)–(2c),
  the four terms M_1–M_4, the exponent A(1−c_A)−c_A/2=−1/4, C_{X,5}, 7e^{−t}≤e^{−t/2}, c_♯<52);
  `lem:B-aux-transfer` (trace count p^d(N+1)^{2(d+1)}, relative-deviation bound 4S(2n)e^{−nε²/4},
  rational subclass and Fatou, integration over ρ); unit-noise assembly (C_T, C_ct, c_ct=1/2, C'_ct=33);
  general σ* through Lemma B.3. The statement proved is the one in 05c, with C_X now pointed to
  `lem:B-aux-core` at s̄=s_0.
- B.11 (fixed-design selection): `lem:B-aux-fd` Steps 1–6 (event probability 5/n, C_fd from (G4), the
  inverse-gamma step, the sum over models with bound 2^{s_0}e^{ρ̄}n^{−2}, where both terms of c_0 are
  used, d_S≥(1−1/n)c_bm log n≥c_0 log n at the stated onset, C_E); Markov step; class-uniform sentence.
- B.9 (design concentration) (a)–(g), including the net argument of (c) (Steps 0–4) and the constants
  c_1=1/576, c_2=10^{−5}, g_0=c_ψ/8.
- B.13 (rate lower bound), B.7 (cutoff), B.12 (expectation form, n_E=n_fd).
- Auxiliary lemmas `lem:B-aux-{subg,det,chi,prior,tail,ridge,mix}`.
- In-place proofs: Lemma B.2(c) (variational form), (d) (interlacing), (f) (SVD, bound (1+1/g)/(n+1));
  B.3(a); B.4 (affinity formula, a_σ^4=4q/(1+q)^2, part (b)).
- F2 remark and numbers; F3 lemma; all statement edits listed in PROOFS_FIXES.md against the patched
  05a, 05c, 05d, 05e, 05f, 05g and the two LOCK edits in 03_theory.tex.
- Integration: labels and macros consistent; 05h depends only on 05a–05c; 05d–05g cite 05h forward.

Scope: nothing beyond F1–F18 is requested.
