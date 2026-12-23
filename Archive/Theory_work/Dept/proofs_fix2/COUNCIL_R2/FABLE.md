SCORE: 9.6/10

# Council R2 (fix-only), seat FABLE: Appendix B round-2 fix package (G1–G10)

Reviewed package head 15d103bb against `COUNCIL_R2/R2_DIFF.diff` (426727e3..15d103bb), TRIAGE_R1.md and RESPONSE_R1.md.
All six fixes are RESOLVED. No regression and no fatal issue.

## Resolution table

| Fix | Findings | Status | Reason |
|---|---|---|---|
| T1 | R1-FABLE-1 | RESOLVED | `05d_design.tex` l.257 and l.266 now end "… $(\eta,\sz,A,\mathbf c)$ and on the fixed prior constants $a_0,b_0$", the same clause as the statement of B.11. The G4 write-up says why the 05f lists stay (01_model l.114 fixes $a_0=b_0=0.01$; checked). |
| T2 | R1-NEON-1 | RESOLVED | `05h` l.1049 reads "Neither $C_{\rm E}$ nor $n_{\rm fd}$ depends on the sequence:". The antecedent is explicit and the claim is unchanged. |
| T3 | R1-ASTRA-1, R1-NEON-3 | RESOLVED | The G4 text now writes $b'_+=8b_0(\mathsf B+1)$ and notes the G5(j) rename; it matches patched 05h l.899. |
| T4 | R1-FABLE-2(e), R1-ASTRA-2, R1-NEON-2 | RESOLVED | Row e records $x_k$, $x_{\abs S}$, $x_j$ as an exception to test (2), on the grounds I checked in R1 (fixed-design lemmas, threshold defined at its use, no row $x$). The test paragraph says why row d is not excepted. Declining the 3-token rewrite is acceptable; I offered it as optional. |
| T5 | R1-FABLE-2(o), R1-ASTRA-3 | RESOLVED | The false reason is gone. Row o now says that "$\mathsf e$ throughout" is also correct and that the ruling rests on cost. |
| T6 | R1-FABLE-2(b) | RESOLVED | Row b now says $\theta$ is the Section 1 / Table B1 letter and that B.32 never uses $\theta_S$ (true: `\theta` occurs in 05g l.555–631 only as the scalar, at l.604–630). |

Counts: RESOLVED 6, PARTIAL 0, NOT RESOLVED 0.

## Regressions or fatal issues

None. Against my R1 patched copy, the paper text differs in exactly three lines: `05d` l.257, l.266 and `05h` l.1049.
`03_theory.tex` (LOCK) is byte-identical to the R1 package output. The two new `apply_package.py` edits pass its
own uniqueness and SHA-256 checks.

## Compile result

Fresh copy under `.rc_tmp/fable_seat/r2/`, `apply_package.py --with-lock`, then pdflatex, bibtex, pdflatex ×3:
0 errors, 0 undefined references or citations, 0 overfull boxes, 0 rerun warnings, 100 pages. The patch route
(`paper_core.diff`, then `lock_03.diff`) applies with no fuzz or offset and gives byte-identical sections. All label
numbers equal the 05290403 base build; only the page of (B.19) moves (87 → 86), as in R1.
