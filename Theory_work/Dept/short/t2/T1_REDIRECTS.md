# Redirects for Team T1 after the T2 selection-branch cut

T2 seat W2-A, 2026-12-08. Patch: `a1cut/selection_cut.patch` (base tag `pre-cut-t2-selection-branch` = 94290d2c).
T2 did not edit `A1_thm1.tex`, `rem:th-thresholds`, `A0h_proof_M.tex` or `A0a_setting.tex` l.161–245 (tag numbering).

## 1. `A1_thm1.tex` l.306 (pre-existing mis-reference; temporary anchor left)

Current text: `\item for the cutoff $m_n(t)$ of Definition~\ref{def:B-msharp}, $\min\{p,s_0+m_n(t)\}\le q_n$ because $t\le M\log n$`

`def:B-msharp` (data-free cutoff $m^\sharp_n$) is deleted; it never defined $m_n(t)$. The $m_n(t)$ display after
`def:B-fd` is now a numbered equation with label **`eq:B-mnt`** (`A0d_cited.tex`). To keep the old pointer resolving,
the line after that equation carries a temporary `\label{def:B-msharp}` (so the old `\ref` prints the equation number):

```tex
\begin{equation}\label{eq:B-mnt}
  m_n(t):=...
\end{equation}
% Temporary anchor (T2 cut 2026-12-08): A1_thm1.tex cites def:B-msharp for m_n(t); remove once T1 points it to eq:B-mnt.
\label{def:B-msharp}%
```

**Fix (T1):** replace `the cutoff $m_n(t)$ of Definition~\ref{def:B-msharp}` by `the cutoff $m_n(t)$ of~\eqref{eq:B-mnt}`;
then delete the comment line and `\label{def:B-msharp}%` in `A0d_cited.tex`. Check: `git grep -n "def:B-msharp" -- Manuscript` returns nothing.

## 2. The three $C_q$ pointers: no change needed

`rem:th-thresholds` stays (T1's), so these stay live as written:
- `A0a_setting.tex` l.85–86 (after `thm:th-dist`): "with $C_q$ as in Remark~\ref{rem:th-thresholds}";
- `A0b_notation.tex` l.68 (row $C_q$, "Defined in: Remark~\ref{rem:th-thresholds}");
- `A0c_tools.tex` l.295–296 (`lem:B-window`(a)).
If T1's rewording of the remark removes the definition of $C_q$ from it, point all three to `\eqref{eq:csel}` (main text,
same formula $C_q=2\{s(A+2)+4\}/\log2$).

## 3. Pointers that dangle until T1's commit (allowed by the lead)

The cut deletes `thm:th-select`. Its remaining `\ref`s are all inside text T1 owns or removes tonight
(`a1cut/DANGLING_UNTIL_T1.md` lists them with the compile log):
- inside `rem:th-thresholds` (now `A0a_setting.tex` l.93): "The statement $\OP(r_n)$ in Proposition~\ref{thm:th-select} means";
- misspecification statements, `A0a_setting.tex` l.171, 173 (`cor:th-many`(ii)(a), (b)) — tag l.226, 228;
- `A0h_proof_M.tex` l.17, 505, 547, 551, 556, 582.
If the misspecification branch is NOT removed after all, the replacement for each is `thm:select` (Theorem 2: same
hypotheses incl. $s_0$ varying in $\{1,\dots,s\}$, same $J_n$, same thresholds, stronger (b)), with "Proposition" →
"Theorem" in front, and at tag l.228 the clauses named explicitly ("the conclusions $1-\Pin{\Sz}=\OP(r_n)$, the PIP
bound and $\P^*(\HPM=\MPM=\Sz)\to1$ of Theorem~\ref{thm:select}(b)") so that `cor:th-many` is not silently strengthened
(Astra, finding 3). `rem:th-thresholds` at tag l.231 and `A0h` l.558 → "the paragraph `Meaning of $\OP$' of
Theorem~\ref{thm:select}".

## 4. Notation rows that name `rem:th-thresholds` (T2 left them as they are)

`A0b_notation.tex` l.67 ($\varphi$, $C_\beta$, $n_\beta$, $j_0$: "Defined in Assumption~A7$'$; Remark~\ref{rem:th-thresholds}"),
l.68 ($C_q$), l.73 ($K_\varepsilon$, $n'_\varepsilon$). If T1's rewording removes $K_\varepsilon$, $n'_\varepsilon$ from
the remark, row 73 should point to Theorem~\ref{thm:select} ("Meaning of $\OP$") or be dropped. Row 72 ($J_n$) now
points to `Theorem~\ref{thm:select}(a)`.

## 5. Lean

`Lean/SmcBvs/ThmD/Companion.lean` l.11 names Remark `rem:th-thresholds`: the label survives, nothing to do.
