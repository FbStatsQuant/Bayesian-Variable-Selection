# Appendix B drafts at writing/main 05290403

## G3 — CONFIRMED

05c lines 149 and 168–176 index the sequence from `n_{\rm s}`, but require a common tail bound for “each fixed design satisfying the respective hypotheses at that $n$.”
05h lines 1042–1050 apply Markov to both losses with the same multiplier, and line 826 explicitly requires `n\ge c_{\rm bm}/(c_{\rm bm}-c_0)`. Taking the common onset equal to the least qualifying integer `n_{\rm fd}` therefore meets the ratio requirement already stated at line 1049.
Only a bound along the given sequence needs the maximum with its first index. This preserves the classwise quantifier used in 05d lines 256–268 and 05f lines 75–90.
Fragment: `G3_05h_B11_close.tex`, inserted after the at-each-design conclusion. G4 retains the ratio immediately above it.

## G4 — CORRECTED

In 05h lines 1030–1031, the ingredients besides support size are `C_1`, `\bar\rho`, `\mathsf k_0`, `\mathsf k_{j_0}`, `j_0` and `C_t`. Lines 814–819 trace these to support size, A, the energy bound and the weight floor. Lines 897–899 add both prior parameters via the exponent `a_0+1/2` and the density minimum evaluated at `b_+:=8b_0(\mathsf B+1)`. Neither the eigenvalue floor nor the beta-min constant enters this multiplier.
The onset uses all six multiplier inputs plus the eigenvalue floor and beta-min constant. Lines 820–829 use `2a_0+n` in the sixth condition, `16b_0(\mathsf B+1)` in the last, and both the eigenvalue and beta-min conditions in line 826.
Fragments: `G4_05h_nfd.tex` (833), `G4_05h_B42_multiplier.tex` (837), `G4_05h_B11_proof.tex` (1048–1049), and `G4_05c_B11_constants.tex` (177). **B.11's statement changes in Appendix B.** Its joint list includes the two prior constants, with eta needed only by the multiplier.
The adjacent B.12 statement repeats the joint dependence explicitly (05c lines 182–183), and its proof sets `n_{\rm E}:=n_{\rm fd}` (05h lines 1054–1056). Include `G4_05c_B12_constants.tex` for this occurrence. The tuples at 05h lines 1041 and 1055 specify the design inputs to B.42, with the prior already fixed at line 812.
Downstream B.18 (05d lines 257, 267) and 05f (lines 78–79, 100–104, 153–154, 173–174) retain the standing fixed-prior convention. No LOCK edit is needed.

## G6 — KEEP

Keep both labels and the existing title “Sums and tails of the prior weights.” The proof already identifies (b) as “Lemma~\ref{lem:B-aux-prior}(a) with $k=0$” (05h lines 133–136, using the half weight at zero).
For positive support size B.36(b) actually proves the bound *without* B.37(c)'s factor of two (lines 107 and 128). For zero support size lines 137–138 derive the bound from B.37(a).
Fragment: `G6_05h_B37_overlap.tex` qualifies the existing cross-reference at lines 136–137. The lemma numbers and all citations are preserved.

## G7 — AMENDED

05h lines 883–887 use the cutoff and (G1)–(G3) to lower-bound the residual via the orthogonal projection identity. The displayed calculation has no scale term.
At lines 890–892 the upper bound in (2c) comes from (2a), while its lower bound uses only this residual estimate at empty J and the threshold on the relative error. The upper bound on the denominator in (2b) can then invoke (2c) at line 889.
Fragment: `G7_05h_B42_lower.tex` identifies the precise estimate and its inputs where (2c) cites it.

## Integration with G5

G7 uses the current (2b) and (G1)–(G3) tags. If G5(k) renames either, update the G7 body together with the surrounding Step 2 proof. G5(h) may change the notation on the same source line (892), outside the OLD substring. G5(j) changes the name of the scale endpoint used as G4 evidence, outside G4's fragment targets. G5(i) changes the projected distance later in the proof and does not touch these edits. All fragment targets refer to the original source lines.
