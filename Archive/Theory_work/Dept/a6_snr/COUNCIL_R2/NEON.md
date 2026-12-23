SCORE: 9.4/10

## R1 Findings Status

1. **R1-NEON-1 [MAJOR] — RESOLVED.** `Theory_work/Dept/a6_snr/tex/fragments/A6_05f_step0_scale.tex` (wired in `apply_package.py:70` and `paper_core.diff`) updates `05f_proof_S.tex:24-26` (Step 0 of Theorem~\ref{thm:th-select}) to state that the rescaled problem has the same ratio $\Var(x^\top\bstar)/\sigs^2$ and that the assumptions are statements about $x$, the $b_j$, this ratio, $\Sz$, and the noise law.
2. **R1-NEON-2 [MAJOR] — RESOLVED** (under the Manager's binding ruling on the G-a/G-b hand-off). `Theory_work/Dept/a6_snr/tex/fragments/LOCK_03_Ga_remark.tex` (8th `LOCK` entry in `apply_package.py:94`, reflected in `lock_03.diff`) fixes the G-a sentence at `03_theory.tex:518` (`l.523-525` post-patch). `Theory_work/Dept/a6_snr/CHANGES.md` §4 (`l.96-115`) now lists all 9 G-b sites in `03_theory.tex` at `0fd2cb7c` by exact line range (`10–13`, `471–474`, `486–488`, `488–490`, `501–502`, `504–505`, `515–516`, `516–518`, `574–576`) together with the governing `LOCKED_STATEMENTS.md` v1.1 text, Writing action, and unaffected-site sweep; every line range was verified against baseline `03_theory.tex`.
3. **R1-NEON-3 [MINOR] — RESOLVED.** `Theory_work/Dept/a6_snr/tex/fragments/A6_05c_conc_b.tex:9` (patched `05c_cited.tex:106`) now states both inequalities $\norm{\DX\bstar}^2\le\norm{P^\perp_{\one}\Xr\bstar}^2/g_0\le2\bar\kappa\,\sigs^2(n-1)/g_0$, matching Lemma~\ref{lem:B-des}(iv) (`05d_design.tex:43`) and its proof (`05h_cited_proofs.tex:262-266`).
4. **R1-NEON-4 [MINOR] — RESOLVED.** `Theory_work/Dept/wave2/D/PROOF.md:6-7` now lists `§5 (the design event $\mathcal E^+_{\rm des}$), §6 (Theorem D.1, Steps 0, 1, 4, 5), §6.3 (4), §6.4 and §10 (T-14, T-25)`, adding Step 5 and removing the nonexistent `§8 (L-DES row)`.

## Cross-check of other R1 fixes

Checked all remaining hunks in `git diff e3a3ad85 92890878 -- Theory_work/Dept` (SOL-1..SOL-5, OPUS-1..OPUS-3, the Manager sweep in `A6_05d_floor_step2.tex`, and the refreshed lock line references `LOCKED_STATEMENTS.md` `l.241–254`, `283–296`, `299–301` in `D/PROOF.md:16` and `S/PROOF.md:32, 47`). Every edit is mathematically accurate and introduces no regression.

## New R2 issues

None (0 BLOCKING, 0 MAJOR, 0 MINOR).

## Rebuild and compile verification

- Applied `Theory_work/Dept/a6_snr/tex/apply_package.py` to fresh copies of `0fd2cb7c` under `ROOT/.rc_tmp/neon/` both with `--with-lock` (9 files patched) and without `--with-lock` (8 appendix files patched; `03_theory.tex` byte-identical to baseline).
- Verified the generated diffs match `Theory_work/Dept/a6_snr/tex/lock_03.diff` and `Theory_work/Dept/a6_snr/tex/paper_core.diff` identically.
- Compiled the `--with-lock` copy in `ROOT/.rc_tmp/neon/paper_r2` via `latexmk -pdf` (`TMPDIR` in `ROOT/.rc_tmp/neon/tmp`): exit code 0; **102 pages** (`1,238,121` bytes); **0 errors, 0 undefined references or citations, 0 multiply defined labels, 0 overfull boxes, 0 underfull boxes**.
