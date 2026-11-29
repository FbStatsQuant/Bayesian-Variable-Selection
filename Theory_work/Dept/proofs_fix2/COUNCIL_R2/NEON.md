SCORE: 9.8/10

## Resolution table (T1–T6)

| Fix | Findings | Status | Reason |
|---|---|---|---|
| T1 | R1-FABLE-1 | **RESOLVED** | `05d_design.tex` l.257 and l.266 (`G4_05d_B18_statement.tex`, `G4_05d_B18_proof.tex`) now append "and on the fixed prior constants $a_0,b_0$" matching Proposition B.11 verbatim; `PROOFS_FIXES_R2.md` updates the file/outcome/G4 tables and clearly explains why the `05f` lists stay unchanged under `01_model` l.114. |
| T2 | R1-NEON-1 | **RESOLVED** | `G4_05h_B11_proof.tex` (`05h_cited_proofs.tex` l.1048–1049) now reads "Neither $C_{\rm E}$ nor $n_{\rm fd}$ depends on the sequence:", eliminating the separated pronoun antecedent cleanly. |
| T3 | R1-ASTRA-1, R1-NEON-3 | **RESOLVED** | `PROOFS_FIXES_R2.md` l.100 now writes `$b'_+=8b_0(\mathsf B+1)$ in $c_{\rm IG}$ (written $b_+$ at 05290403; renamed $b'_+$ by G5(j))`, aligning the G4 explanation with the patched `05h_cited_proofs.tex`. |
| T4 | R1-ASTRA-2, R1-FABLE-2(e), R1-NEON-2 | **RESOLVED** | `PROOFS_FIXES_R2.md` explicitly records the kept fixed-design union-bound thresholds `$x_k, x_{\abs S}, x_j$` as the one stated exception to Test (2) and states why row d is not excepted (random-design proof, `$d_1$` used with its Table B1 meaning in B.32, free `$d_{\rm tr}$`), reconciling the rule with the ruling without TeX churn. |
| T5 | R1-ASTRA-3, R1-FABLE-2(o) | **RESOLVED** | `PROOFS_FIXES_R2.md` removes the false claim that "$\mathsf e$ throughout" would be wrong, notes that `$P_T\mathsf e=P_Te$` pathwise makes both spellings valid, and rests the ruling cleanly on edit cost (1 sentence vs. 13 lines). |
| T6 | R1-FABLE-2(b) | **RESOLVED** | `PROOFS_FIXES_R2.md` removes the false "none is a table glyph" claim and accurately states that `$\theta$` is the Section 1 / Table B1 letter while B.32 never uses `$\theta_S$`, so scalar `$\theta$` has a single meaning in that proof. |

Summary: **6 RESOLVED / 0 PARTIAL / 0 NOT RESOLVED** across T1–T6 (covering all 3 `R1-NEON-*` findings: **3 RESOLVED / 0 PARTIAL / 0 NOT RESOLVED**).

## Regressions or fatal issues

None.

## Compile result

- Applied `tex/apply_package.py --with-lock` to a fresh copy of `paper_smcbvs` at 05290403 under `ROOT/.rc_tmp/neon_seat/paper_r2_script/`, and applied `patch -p1 < tex/paper_core.diff` followed by `patch -p1 < tex/lock_03.diff` to a second fresh copy under `ROOT/.rc_tmp/neon_seat/paper_r2_patch/`. Both routes succeeded with exit 0 and produced byte-identical section files (`diff -ru` empty).
- Verified all 18 fragment bodies in `tex/fragments/*.tex` appear verbatim in the patched section files, and confirmed no LOCK changes from R1.
- Full build (`pdflatex`, `bibtex`, `pdflatex` ×3, `TMPDIR` inside `ROOT/.rc_tmp/neon_seat/tmp`): **exit 0, 100 pages** (`main.pdf`, 1,224,203 bytes), **0 errors, 0 warnings, 0 undefined references/citations, 0 overfull/underfull boxes**.
- Confirmed via `main.aux` that all label numbers are identical to the R1/base build, and verified the rendered text of T1 (`05d` Lemma B.18 statement and proof) and T2 (`05h` proof of Proposition B.11) via `pdftotext`.
