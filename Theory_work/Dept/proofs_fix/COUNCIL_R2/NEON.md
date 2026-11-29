SCORE: 9.6/10

## T1–T9 verdicts

- **T1:** RESOLVED — New `tex/fragments/05b_F1_intro.tex` replaces `05b_tools.tex` l.5–7 with the single sentence `"The results of this section hold for every data set; no probability enters."`; grep over all patched `05*.tex` finds zero occurrences of `"used as stated"`, `"without proof"`, or `"not reproduced"`.
- **T2:** RESOLVED — `tex/fragments/05d_F2_csel_remark.tex` and `PROOFS_FIXES.md` now give exact closed forms and digits ($C_{\rm fd}(5,2)=184+3\log 27=193.887\ldots$, $c_0(5,2)=736+12\log 27\approx 775.55$, $C_{\rm sel}(5,2)=111.394\ldots$ so $C_\beta\ge 111.4$ suffices, and $p=n^2$ cutoff $49.817\ldots\approx 49.8$ so $C_\beta\ge 49.82$ suffices), all verified.
- **T3:** RESOLVED — `lem:B-aux-det`(c) in `tex/05h_cited_proofs.tex` l.53 now requires nonempty $T\subseteq\set p$, ensuring $G_{S\cup T}$ is nonempty; its sole use in `lem:B-aux-fd` Step 5 has $T=\Sz\setminus S\ne\emptyset$.
- **T4:** RESOLVED — `tex/apply_package.py` verifies SHA-256 of every selected target against `c4255bef`, checks `05h_cited_proofs.tex` is absent, and stages all edits in memory before writing; `PROOFS_FIXES.md` now recommends `patch -p1 < paper_core.diff` as the primary route and documents the script's checks.
- **T5:** RESOLVED — `tex/fragments/05d_F10_unif_proof.tex` now proves Lemma B.17 directly in three lines from the class-uniform Proposition B.11 (`prop:B-fd`), eliminating the forward reference from B.4 to B.8 and restoring B.11's role serving Theorem 3.3.
- **T6:** RESOLVED — New `tex/fragments/05f_F10_constants.tex` replaces the stale `"existence constants"` sentence at `05f_proof_S.tex` l.105 with an exact pointer to the Step 3 maxima of Lemma B.17's constants at level $\varepsilon/2$.
- **T7:** RESOLVED — `tex/05h_cited_proofs.tex` l.729–742 gives a clean, fully rigorous joint Borel measurability argument (finite partition over retained-column sets $R$ with $\abs R\ge 2$, continuity of design quantities and $\mathsf M_S^{1/2}$ on each piece, representation of $(X_S\vartheta_S,\sigma^2)$ via $(e',\mathsf G)$, and Tonelli/Fubini) before conditioning on the design.
- **T8:** RESOLVED — `tex/fragments/05g_F3_below_threshold.tex` Step 1 explicitly proves $\hat r^2<1$ a.s. (normal law on $\one^\perp$ of dimension $n-1\ge 3$ gives a line probability zero) and qualifies the ratio inequality by $\hat r^2<1$.
- **T9:** RESOLVED — `PROOFS_FIXES.md` F1 accurately lists every Appendix B statement/definition edit (`eq:B-csel`, Prop. B.11 threshold sentence, $R_m$ lower limit, clause (W), $C_X$ pointer, B.3 heading/intro, and B.2 intro) and clearly distinguishes them from the opt-in Section 3 LOCK proposals F16 and F17.

## Regressions / fatal issues

None.

## Verification checks run

- `python3 tex/apply_package.py ... --with-lock --with-f5` on a fresh copy at `c4255bef`: applied cleanly; second run aborted immediately (`05h_cited_proofs.tex: expected absent at c4255bef`).
- Tamper check (appending `%` to `05b_tools.tex` with `05h` absent): aborted immediately on SHA-256 mismatch with nothing written.
- `patch -p1 < tex/paper_core.diff` on a fresh copy of the writing root: applied cleanly to all 9 files and matched `apply_package.py` (core) byte-for-byte (`diff -ruN` empty).
- Full build (`pdflatex` + `bibtex` + `pdflatex` $\times 3$, `TMPDIR` inside `ROOT/.rc_tmp/council-neon/tmp`) with `--with-lock --with-f5` and `refs_additions.bib` appended: **0 errors, 0 warnings, 0 undefined references/citations, 0 overfull boxes, 99 pages**.
