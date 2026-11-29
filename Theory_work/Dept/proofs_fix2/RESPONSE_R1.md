# Response to council R1 (Lead-Q)

R1 scores were Fable 9.3, Astra 9.4 and Neon 9.5, with 0 BLOCKING and 0 MAJOR findings. The Manager approved the triage (TRIAGE_R1.md) as proposed, including the decline of the optional tex rewrite under T4, and ordered a short fix-only R2.

| Fix | Findings | What changed | Drafted by | Integrated / checked |
|---|---|---|---|---|
| T1 | R1-FABLE-1 | 05d l.257 and l.266, Lemma B.18 and its proof: "… $(\eta,\sz,A,\mathbf c)$ and on the fixed prior constants $a_0,b_0$". New fragments `G4_05d_B18_statement.tex` and `G4_05d_B18_proof.tex`, plus two new edits in `apply_package.py`. G4 write-up: one line on why the 05f lists need no edit (01_model l.114 fixes $a_0=b_0=0.01$). | Astra | Lead-Q |
| T2 | R1-NEON-1 | `G4_05h_B11_proof.tex` now reads "Neither $C_{\rm E}$ nor $n_{\rm fd}$ depends on the sequence:". | Astra | Lead-Q |
| T3 | R1-ASTRA-1, R1-NEON-3 | PROOFS_FIXES_R2.md, G4: $b'_+=8b_0(\mathsf B+1)$, with a note on the G5(j) rename. | Lead-Q | Lead-Q |
| T4 | R1-ASTRA-2, R1-FABLE-2(e), R1-NEON-2 | PROOFS_FIXES_R2.md, G5 row e: the kept $x_k,x_{\abs S},x_j$ are recorded as an explicit exception to test (2). The grounds are that each is a fixed-design union-bound threshold, defined at its use, with no row $x$. One sentence in the test paragraph says why row d is not an exception. No tex change; the optional rewrite is declined. | Fable-2 (test sentence shortened by Lead-Q) | Lead-Q |
| T5 | R1-ASTRA-3, R1-FABLE-2(o) | PROOFS_FIXES_R2.md, G5 row o: the false reason is removed. "$\mathsf e$ throughout" is also correct ($P_T\mathsf e=P_Te$); the ruling rests on cost. | Fable-2 | Lead-Q |
| T6 | R1-FABLE-2(b) | PROOFS_FIXES_R2.md, G5 row b: θ is the Section 1 / Table B1 letter, but B.32 never uses $\theta_S$, so the scalar θ has one meaning there. | Fable-2 | Lead-Q |

Re-check after the fixes:
- Both routes give byte-identical sections: `patch -p1` with paper_core.diff and lock_03.diff, and `apply_package.py --with-lock`.
- Build: pdflatex, bibtex, pdflatex ×3. Result: 0 errors, 0 undefined references, 0 overfull boxes, 0 rerun warnings, 100 pp.
- Every label number is unchanged against the 05290403 base build. Only the page of (B.19) moves, from 87 to 86.
- No LOCK change from R1.
