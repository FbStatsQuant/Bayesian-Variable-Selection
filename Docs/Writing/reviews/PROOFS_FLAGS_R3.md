# Appendix B (Proofs): flags after integrating the G1–G10 fix package

These flags come from the fix-only review round 3 (see PROOFS_R3.md). Nothing here was fixed in the paper; the mathematics and the definition text stay as Theory delivered them.

- **Numbering.** Labels are given by their numbers in the current build (100 pages; Appendix B is pp. 49–100, and B.8 is pp. 83–100). Source lines refer to the section files at the current state.
- **BLOCKING** marks a flag that blocks journal submission. No flag below blocks.

## H1. The expectation $\E_e$ has no defining sentence at the place Table B3 names. Not blocking (one-clause definition text)

Table B3 (05a_notation.tex l.102) lists "$e$, $\P_e$, $\E_e$ … Sec. B.3", but the fixed-design paragraph of Section B.3 (05c_cited.tex l.21) defines only $e$ and $\P_e$. No running text defines $\E_e$. Its first use is in the proof of Lemma B.40 (05h_cited_proofs.tex l.514). The table's own rule (05a l.6–7) says that each symbol is defined at the place named, at or before its first use. The gap predates the G1–G10 package. G5(p) raised the number of uses from 5 to 13, so it is now more visible. The table row itself already gives the meaning, so a reader is not misled.

Proposed (Section B.3, l.21): "where $e\sim\P_e:=\Normal_n(0,I_n)$ (unit Gaussian noise), with expectation $\E_e$, and …". This is Appendix B definition text, so it is left for Theory. (Fable FR-1. Astra's audit treated the Table B3 row as the definition.)
