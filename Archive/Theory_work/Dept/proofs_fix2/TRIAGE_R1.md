# Council R1 triage (Lead-Q)

Package b16b3686. Scores: **Fable 9.3, Astra 9.4, Neon 9.5**, all ≥ 8.5. There are 0 BLOCKING and 0 MAJOR findings; there are 8 MINOR findings, which overlap into 6 items.

| # | Finding(s) | Where | Issue | Triage | Reason |
|---|---|---|---|---|---|
| T1 | R1-FABLE-1 | 05d l.257, l.266 (Lemma B.18 and its proof) | B.18 quotes B.11's dependence list, "(η,s₀,A,**c**)", without a₀,b₀ after G4 | **FIX** (2 substring edits: append "and on the fixed prior constants $a_0,b_0$") | Without it, G4 leaves B.18 out of step with B.11 one lemma downstream. The cost is two phrases. The 05f lists (l.78–79, 103, 173–174) stay as they are; one line in G4 says why (model constants under the standing fixed prior). |
| T2 | R1-NEON-1 | 05h l.1049 (fragment G4_05h_B11_proof) | After the split into two sentences, "Neither" is far from its antecedent | **FIX** ("Neither $C_{\rm E}$ nor $n_{\rm fd}$ depends on the sequence:") | One phrase, inside a fragment we already edit. |
| T3 | R1-ASTRA-1, R1-NEON-3 | PROOFS_FIXES_R2.md, G4 text | The G4 explanation writes $b_+$; after G5(j) the name is $b'_+$ | **FIX** (doc only) | Keeps the explanation in line with the patched text. |
| T4 | R1-ASTRA-2, R1-FABLE-2(e), R1-NEON-2 | PROOFS_FIXES_R2.md, G5(e) | Kept $x_j:=j\log(2p)+\log n$ (05h l.867) is an exact Table B1 glyph, so test (2) catches it | **FIX** (doc only: record it as a stated exception). Decline the optional tex rewrite. | It is a fixed-design union bound. The threshold is defined at its use, and no random row appears. A rewrite would be churn without a real clash, and all three seats call keeping it defensible. |
| T5 | R1-ASTRA-3, R1-FABLE-2(o) | PROOFS_FIXES_R2.md, G5(o) | "$\mathsf e$ throughout would be wrong" is false ($P_T\mathsf e=P_Te$ pathwise) | **FIX** (doc only: the reason is cost) | The stated reason is wrong; the ruling stands. |
| T6 | R1-FABLE-2(b) | PROOFS_FIXES_R2.md, G5(b) | θ is the Section 1 / Table B1 letter, so "none is a table glyph" is wrong | **FIX** (doc only: the proof of B.32 never uses $\theta_S$, so the scalar θ has one meaning there) | The stated reason is wrong; the ruling stands. |

Paper-text changes from R1 are T1 (05d) and T2 (05h); neither touches LOCK. T3–T6 change only PROOFS_FIXES_R2.md.
Proposed drafters: Astra drafts T1 and T2, since G4 is its item. Fable-2 drafts T4–T6, since G5 is its item. Lead-Q drafts T3, integrates everything and rebuilds.
