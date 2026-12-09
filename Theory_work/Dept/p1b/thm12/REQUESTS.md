# Requests for edits in files owned by other writers (Pod 2)

## From the lead theorist, commit 1

**R-L1. `A0b_notation.tex`, table 2, row of $q_n(M)$, $q_n$** (the paragraph "The level $M=1$" of `A0e` is gone;
$q_n$ is now defined in `A2:design`). Old:
```
$q_n(M)$, $q_n$ & window $\min\{p,\lceil C_qM\log n\rceil\}$; $q_n=q_n(1)$, used in Section~\ref{sec:B-design} & Lemma~\ref{lem:B-window} \\
```
New:
```
$q_n(M)$, $q_n$ & window $\min\{p,\lceil C_qM\log n\rceil\}$; $q_n=q_n(1)$, the window of Theorem~\ref{thm:select} & Lemmas~\ref{lem:B-window}, \ref{A2:design} \\
```

No other request: `lem:B-des` keeps every lettered item, so `A0b`'s cite of (f) and `A1`'s cite of (g) stay valid;
`A2:sampvar` is cited as it stands (no sentence needs to be added to `A0t`).
- R-L1 applied by the manager (14:40 CT).
