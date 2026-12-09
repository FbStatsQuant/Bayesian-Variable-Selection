# References that dangle after the T2 cut until Team T1's commit

T2 seat W2-A, 2026-12-08. Patch `selection_cut.patch` (base `pre-cut-t2-selection-branch` = 94290d2c).
Source: the compile log `main_cut.log` (build of the patched tree, see `BUILD_REPORT.md`), cross-checked with a
`\ref`/`\eqref` scan of every `.tex` file. All nine are references to the deleted label `thm:th-select`; there is no
other undefined reference and no undefined citation.

| # | file:line (patched tree) | tag line | PDF page (cut build) | where | text |
|---|---|---|---|---|---|
| 1 | `appendix/A0a_setting.tex:93` | 133 | 48 | inside `rem:th-thresholds` (T1 rewords) | "The statement $\OP(r_n)$ in Proposition~\ref{thm:th-select} means" |
| 2 | `appendix/A0a_setting.tex:171` | 226 | 49 | misspecification branch, `cor:th-many`(ii)(a) | "the conclusion of Proposition~\ref{thm:th-select}(a) holds" |
| 3 | `appendix/A0a_setting.tex:173` | 228 | 49 | misspecification branch, `cor:th-many`(ii)(b) | "conclusion of Proposition~\ref{thm:th-select}(b) holds" |
| 4 | `appendix/A0h_proof_M.tex:17` | 17 | 66 | misspecification branch (file identical to the tag) | "treated in Propositions~\ref{thm:th-dist} and~\ref{thm:th-select}" |
| 5 | `appendix/A0h_proof_M.tex:505` | 505 | 74 | `lem:B-red`(d) | "conclusions of Propositions~\ref{thm:th-dist} and~\ref{thm:th-select}" |
| 6 | `appendix/A0h_proof_M.tex:547` | 547 | 74 | proof of `cor:th-many`(ii) | "Proposition~\ref{thm:th-select} is stated with $\sz$ varying" |
| 7 | `appendix/A0h_proof_M.tex:551` | 551 | 74 | same | "Proposition~\ref{thm:th-select}(a) applied verbatim" |
| 8 | `appendix/A0h_proof_M.tex:556` | 556 | 74 | same | "Proposition~\ref{thm:th-select}(b) gives" |
| 9 | `appendix/A0h_proof_M.tex:582` | 582 | 75 | after `lem:B-aux-below` | "every hypothesis of Proposition~\ref{thm:th-select}(b)" |

Every one lies in `A0h_proof_M.tex`, in `A0a_setting.tex` tag l.161–245, or in `rem:th-thresholds` (tag l.129–145) —
the three places the lead allowed. They vanish when T1 removes the misspecification branch and rewords the remark.
If the branch were kept after all, the replacements are in `../T1_REDIRECTS.md` §3.

Not dangling, kept alive by temporary anchors (the compile resolves them): `def:B-msharp` (for `A1_thm1.tex:306`,
anchor `A0d_cited.tex:43`) and `lem:B-floor` (for `A4_cor2g_part1.tex:726, 760`, anchor `A0e_design.tex:87`).
