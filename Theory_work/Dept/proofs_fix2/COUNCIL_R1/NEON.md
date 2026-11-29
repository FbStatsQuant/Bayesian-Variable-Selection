SCORE: 9.5/10

## Findings

1. `R1-NEON-1 [MINOR] 05h_cited_proofs.tex:1048-1049 (G4_05h_B11_proof.tex)` — Splitting the original single sentence into two puts a single-subject sentence ("By~(B.26), $n_{\rm fd}\ge\dots$.") between the sentence naming $(C_{\rm E}, n_{\rm fd})$ and "Neither depends on the sequence:", slightly separating "Neither" from its antecedent pair. — Change "Neither depends on the sequence:" to "Neither $C_{\rm E}$ nor $n_{\rm fd}$ depends on the sequence:".
2. `R1-NEON-2 [MINOR] 05h_cited_proofs.tex:867-869 (G5 row e)` — Under the package's own Table-glyph rule (Rule 2 in `PROOFS_FIXES_R2.md`), `$x_j:=j\log(2p)+\log n$` at l.867 declares with `:=` the exact Table B1 glyph `$x_j$` ("coordinate $j$ of the row"). In a fixed-design lemma where no row $x$ appears this causes no mathematical ambiguity, so keeping it is harmless, but it is a slight exception to Rule 2. — Optional: either note the exception under G5(e)/G9 (as a Lemma B.35(a) tail argument) or drop the subscript via Fable-2's zero-new-symbol rewrite (`Take $x:=j\log(2p)+\log n$`, `$n^{-1}\sum_{j\ge1}p^j(2p)^{-j}\le1/n$`, `$2j+3x\le\dots$`).
3. `R1-NEON-3 [MINOR] PROOFS_FIXES_R2.md:100 (G4 summary)` — The G4 prose refers to `$b_+=8b_0(\mathsf B+1)$ in $c_{\rm IG}$`, which is the pre-patch symbol name before G5(j) renames it to `$b'_+$` in Lemma B.42 Step 3. — Optional: add `(renamed $b'_+$ in G5(j))` at l.100 of `PROOFS_FIXES_R2.md` so the Writing team's G4 audit aligns directly with the patched `05h_cited_proofs.tex`.

## Verdict per flag (G1–G10)

- **G1:** OK — Both LOCK cap sentences (`03_theory.tex` l.249, l.453–454) are mathematically exact, match F17's phrasing without importing appendix-only `$p_{\rm ret}$` into Section 3, and the added a.s. retention sentence is proved by Lemma B.25(a).
- **G2:** OK — The LOCK wording (`03_theory.tex` l.568–570) removes the overclaim on `$C_{\rm sel}$`, specifies the design and mode of convergence, cites `Lemma~\ref{lem:B-aux-below}` (B.32), and matches Remark B.17 and `05g` l.550–551.
- **G3:** OK — The closing sentence (`G3_05h_B11_close.tex`, after `05h` l.1050) accurately identifies `$K_\eta=C_{\rm E}/\eta$` and `$N_\eta=n_{\rm fd}$`, keeping the uniform onset `$N_\eta$` distinct from the sequence threshold `$\max\{n_{\rm s},N_\eta\}$` as required by Proposition B.11, Lemma B.18, and Theorem 3.3 Step 3.
- **G4:** OK (minor polish in `R1-NEON-1`, `R1-NEON-3`) — Traced every term of `$C_{\rm E}$` and every condition of `$n_{\rm fd}$` (B.26): `$C_{\rm E}$` depends only on `$(\sz,A,\mathsf B,g_0,a_0,b_0)$` (independent of `$\varphi_0$` and `$c_{\rm bm}$`), and `$n_{\rm fd}$` depends only on `$(\sz,A,\mathsf B,\varphi_0,g_0,c_{\rm bm},a_0,b_0)$`; all five edited sites (`05c` l.177, l.183; `05h` l.833, l.837, l.1048–1049) are accurate.
- **G5:** OK (minor note in `R1-NEON-2`) — All 19 rulings (4 approved: c, d, n, p; 5 amended: a, e, i, j, o; 10 rejected: b, f, g, h, k, l, m, q, r, s) are principled, avoid Section 1/3/LOCK clashes and unnecessary churn, and all 42 token/prose edits are complete and clash-free.
- **G6:** OK — Keeping Lemmas B.36 and B.37 separate avoids renumbering B.37–B.42 and updating citations; the added phrase at `05h` l.136 accurately states that Lemma B.36(b) yields the sharper bound without the factor `$2$`.
- **G7:** OK — Acyclicity of Step 2 of Lemma B.42 verified (`(2a)` and display in `(2b)` use only `(G1)–(G3)` and Prop. B.8; `(2c)` uses `(2a)` and the `$J=\emptyset$` case of the `(2b)` display; `(2b)` upper bound uses `(2c)`); the reading aid at `05h` l.892 is exact and concise.
- **G8:** OK — Redundancy of `$\lceil c_\beta/\{c_\beta-c_0(s,A)\}\rceil$` in `05f` l.99 confirmed via Proposition B.11 and Lemma B.18; the existing text remains valid and KEEP matches "no edit asked".
- **G9:** OK — Retention of F4, F7, F8, F18 acknowledged; G5(s) and rejected local symbols (b, f, k, m, q, r) are recorded for the F18 list.
- **G10:** OK — Verified `\label{eq:B-fd-split}` resolves to `(B.27)` in `main.aux`, and verified that under `(BM; c_{\rm bm})` the partition of `$S\in\Om\setminus\{\Sz\}$` gives `$1-\Pi(\Sz)\le\text{RHS of (B.27)}+\mathbf 1_{\mathcal G}\mathsf L_0$` with `$\E_e[\mathbf 1_{\mathcal G}\mathsf L_0]\le e^{\bar\rho}\mathsf k_0 C_t r_n$` matching the final term of `$C_{\rm E}$`.

## Detailed checks & compile result

- **Mathematical checks:**
  - Verified G1(a)/(b) against `01_model.tex` l.38, l.67, `03_theory.tex` l.40–43, l.430, and Lemma B.25(a) (`05g_proof_M.tex` l.178–215).
  - Verified G2 against Lemma B.32 (`05g_proof_M.tex` l.550–631) and Remark B.17 (`05d_design.tex` l.203–239).
  - Verified G3/G4/G10 line-by-line against Proposition B.11 (`05c_cited.tex` l.167–179), Proposition B.12 (`05c_cited.tex` l.181–189), Lemma B.18 (`05d_design.tex` l.256–269), Theorem 3.3 Steps 3–4 (`05f_proof_S.tex` l.75–106), and Lemma B.42 (`05h_cited_proofs.tex` l.812–1057).
  - Verified every row a–s of G5: grepped all `sections/*.tex`, `macros.tex`, and `preamble.tex` to confirm 0 prior hits for `\mathcal W`, `d_{\rm tr}`, `b'_+`, `T_0`/`T_l`, and verified completeness of every replacement in `05h` (`\mathcal C`/`\mathcal C_0`: 9/9; `d_1`: 9/9; `b_+` in Lemma B.42: 7/7; bare noise `\E` in Lemma B.42: 8/8; `x:=X_j` in Lemma B.34(b): 3/3; inner-product invariance for `$u\in\one^\perp$` in Lemma B.40 covering every `$e$`/`$\mathsf e$` form). Also verified rejected proposals in rows b (`\mathsf p`, `\mathsf g_n`) and f (`\mathsf h`) indeed clash with existing symbols.
  - Verified G6 (`05h` l.103–139) and G7 (`05h` l.874–892) proofs and dependency order.
- **Integration checks:**
  - Applied `tex/apply_package.py` (both core-only and `--with-lock`) and `patch -p1 < tex/paper_core.diff` (then `lock_03.diff`) to fresh copies of `paper_smcbvs` under `ROOT/.rc_tmp/neon_seat/`. Both routes succeeded with exit 0 and produced byte-identical section files (`diff -ru` empty).
  - Verified all 16 fragment bodies in `tex/fragments/*.tex` appear verbatim in the patched section files.
  - Confirmed LOCK edits are cleanly isolated in `tex/lock_03.diff`, `LOCK_03_*.tex`, and the `--with-lock` flag.
- **Compile result (under `ROOT/.rc_tmp/neon_seat/`, `TMPDIR` inside `.rc_tmp/neon_seat/tmp`):**
  - Full build (with LOCK): `pdflatex`, `bibtex`, `pdflatex` ×3 → **exit 0, 100 pages** (`main.pdf`, 1,224,085 bytes), **0 errors, 0 warnings, 0 undefined references/citations, 0 overfull/underfull boxes**.
  - Core-only build (without LOCK): `pdflatex`, `bibtex`, `pdflatex` ×3 → **exit 0, 100 pages** (`main.pdf`, 1,223,822 bytes), **0 errors, 0 warnings, 0 overfull/underfull boxes**.
  - Confirmed via `main.aux` that all lemma, proposition, remark, and equation numbers (including B.11, B.12, B.17, B.18, B.25, B.32, B.36, B.37, B.40, B.41, B.42, (B.25)–(B.27)) are unchanged, and inspected the rendered text of every edited site via `pdftotext`.
