# §A.1 selection-branch cut: the edit list, as carried out (record)

T2 seat W2-A, 2026-12-08. HQ signed the deletion (GO); the owner's later change (relayed by the lead) made the cut a
**pure deletion with no stub**, left the misspecification branch and `rem:th-thresholds` byte-identical (Team T1 removes
or rewords them tonight in its own commit), and asked for the result as a patch.

- **Base:** tag `pre-cut-t2-selection-branch` (94290d2c). All "tag" line numbers below refer to it.
- **Patch:** `a1cut/selection_cut.patch` = `git diff --no-color pre-cut-t2-selection-branch -- Manuscript/jrssb_draft Lean`.
  It contains the deletion of `appendix/A0g_proof_S.tex`. No git state was changed; the lead commits.
- **Companion files:** `C2G_REDIRECTS.md`, `T1_REDIRECTS.md`, `RETIRED_CLAIMS.md`, `REMOVED_MERGED.md`,
  `a1cut/DANGLING_UNTIL_T1.md`, `a1cut/BUILD_REPORT.md`.
- **Not edited (as ordered):** `sections/*.tex`, `A1_thm1.tex`, `A4_cor2g_part*.tex`, `A0h_proof_M.tex`
  (identical to the tag), `A0a_setting.tex` tag l.161–245 and l.129–145 (`rem:th-thresholds`; both found verbatim in
  the new file at l.106–190 and l.89–105), `A2_thm2.tex`, Appendix B.

## 1. Deletion table (whole blocks, file order)

All files in `Manuscript/jrssb_draft/appendix/`. "n" = tex lines in the block, blank lines included.

| # | file | tag lines | n | first words … last words | items (label, PDF no. pre-cut) | reason (duplicate of / tangent) |
|---|---|---|---|---|---|---|
| D1 | `A0_preliminaries.tex` | 43 | 1 | `\input{appendix/A0g_proof_S}` | input of §A.1.10 | the file goes (D9) |
| D2 | `A0a_setting.tex` | 89–128 | 40 | `\subsubsection{Selection of the true model: auxiliary propositions}\label{sec:theory-selection}` … `\end{proposition}` (+1 blank) | §A.1.3 heading `sec:theory-selection`; $j_0$ and recap of A7′(a), (b), $n_\beta$; `rem:th-floor` (Rem. 2); `thm:th-select` (Prop. A.2) | Thm 2 (`thm:select`) ⊇ Prop. A.2 (same hypotheses, $J_n$, thresholds; stronger (b)); A7′ and $j_0$ are defined in Section `sec:asm`; `rem:th-floor` = `B_assumptions.tex` 220–222 |
| D3 | `A0a_setting.tex` | 146–160 | 15 | (blank) `The rate in~(b) is close to the best` … `only on $(\underline b,\varphi,A,s)$.` | rate sentence (quotes `prop:B-lb`); `cor:th-fixed` (Prop. A.3) and its sketch | rate: `B2_result_remarks.tex` 48–51 and Lemma A.7; Cor 1 (`cor:fixed`) ⊇ Prop. A.3 |
| D4 | `A0d_cited.tex` | 26–47 | 22 | `\begin{definition}[Data-free size cutoff]\label{def:B-msharp}` … `\end{proposition}` (+1 blank) | `def:B-msharp` (Def. A.11) + remark; `prop:B-cutoff` (Prop. A.12) | Lemma A.5(d) (`A2:weights`(d)) at the only level used; general $\varrho$ is a tangent (`RETIRED_CLAIMS` R4) |
| D5 | `A0d_cited.tex` | 59–63 | 5 | `\item[(F$_\lambda$; $\varphi_0$)] \emph{floor on the window}:` … `\item[(BM; $c_{\rm bm}$)] \emph{beta-min}: … .` | clauses (F$_\lambda$), (F$_w$), (BM) of `def:B-fd` | only the selection branch used them; §A.3 Part C has its own class (`A2:FD`) |
| D6 | `A0d_cited.tex` | 159–209 | 51 | (blank) `\paragraph{Fixed-design selection.} Consider a sequence of fixed designs` … `Remark~\ref{rem:th-thresholds}; it is not used in the proofs.` | "Fixed-design selection" + `eq:B-csel`; `prop:B-fd` (A.16); `prop:B-fd-exp` (A.17); (F$_\lambda$) sentence; `prop:B-lb` (A.18) | `eq:csel` (same constants); `A2:FD` (+ Markov); Lemma A.7 |
| D7 | `A0e_design.tex` | 89–288 | 200 | (blank) `\paragraph{Setting of the next lemma.} Work in the` … `\end{proof}` (end of file) | setting; `lem:B-floor` (A.20) + proof; `rem:B-floor-scope` (A.21); `rem:B-csel` (A.22); "Classes of fixed designs"; `lem:B-unif` (A.23) + proof | Lemma B.5 (`A2:design`) with B.4; `A2_thm2.tex` 386–387; main l.57 and B.5(vi); `A2:FD` + Markov. **Replaced by a 4-line anchor** (§2, A-1) |
| D8 | `A0i_cited_proofs.tex` | 189–201 | 13 | (blank) `\begin{proof}[Proof of Proposition~\ref{prop:B-cutoff}]` … `\end{proof}` | proof of `prop:B-cutoff` | with D4 |
| D9 | `A0g_proof_S.tex` | 1–191 | 191 | `% sections/05f_proof_S.tex -- Appendix B.6: proof of Theorem` … `\end{proof}` | **whole file deleted**: §A.1.10 `sec:B-proof-S`; proofs of `thm:th-select`, `cor:th-fixed`; `prop:B-S-exp` (A.27) + proof | §A.3 Part D Steps 1–7; Thm 2(b) expectation bound |
| D10 | `A0i_cited_proofs.tex` | 814–1109 | 296 | (blank) `\paragraph{Propositions~\ref{prop:B-fd} and~\ref{prop:B-fd-exp}: the bound at each $n$.}` … `\end{proof}` (end of file) | "the bound at each $n$", "Notation of the proof" (`eq:B-fd-ratio`), "Constants" (`eq:B-fd-nfd`); `lem:B-aux-fd` (A.47) + proof (`eq:B-fd-split`); proofs of `prop:B-fd`, `prop:B-fd-exp`, `prop:B-lb` | `A2:FD` with Lemmas C.1–C.9; Lemma A.7. Sharper $C_{\rm E}$ dependence retired (`RETIRED_CLAIMS` R2, R3) |

Whole blocks: 834 tex lines.

## 2. Trims and rewrites inside surviving text (in file order)

| # | file | tag line(s) → new | change |
|---|---|---|---|
| T1 | `A0_preliminaries.tex` | 22–33 | roadmap: "on density consistency and on misspecification"; Section `sec:B-cited` serves "the proof of Proposition `thm:th-dist`"; "Sections `sec:B-proof-D` and `sec:B-proof-M` prove Proposition `thm:th-dist`, and Propositions `thm:th-mis` and `cor:th-many`"; "`cor:th-many` also uses Proposition `thm:th-dist` and Theorem `thm:select`" |
| T2 | `A0a_setting.tex` | 9–10 | "five auxiliary results … the selection of the true model and its corollary for fixed effects" → "three auxiliary results … the consistency of the fitted density and two results under misspecification" (Astra finding 4) |
| T3 | `A0a_setting.tex` | 73 | heading "Density consistency and selection: auxiliary propositions" → "Density consistency: auxiliary proposition" (label `sec:theory-density` kept; Astra finding 4) |
| T4 | `A0b_notation.tex` | 67 | row $\varphi,C_\beta,n_\beta,j_0$: "Defined in" `sec:theory-selection` → "Assumption A7′; Remark `rem:th-thresholds`" |
| T5 | `A0b_notation.tex` | 69 | row $q_n$: "used in Sections `sec:B-design` and `sec:B-proof-S`" → "used in Section `sec:B-design`" |
| T6 | `A0b_notation.tex` | 71 | row $C_{\rm fd},c_0,C_{\rm sel}$ → "$C_{\rm sel}(s,A)$ & selection constant $4\sqrt{c_0(s,A)}$ & `\eqref{eq:csel}`" ($C_{\rm sel}$ still occurs in `rem:th-thresholds` and the misspecification branch) |
| T7 | `A0b_notation.tex` | 72 | row $J_n$: `Proposition~\ref{thm:th-select}(a)` → `Theorem~\ref{thm:select}(a)` |
| T8 | `A0b_notation.tex` | 74, 100, 121, 125, 126, 129, 130, 131 | rows deleted: $\underline b$; $\varphi_0,c_\beta$; $R_m,m^\sharp_n$; $\mathcal X_n,\mathcal X^{\rm BM}_n,\mathbf c$; $\delta^{\rm inc},\delta^{\rm ex},K_\eta,N_\eta$; $\delta^{(a)}_n,\delta^{(b)}_n$; $n_{\rm E},C_{\rm E}$; $n_{\rm s},n_{\rm fd}$ (no occurrence left in §A.1: grep) |
| T9 | `A0b_notation.tex` | 95, 99, 101, 120, 124 | rows trimmed to surviving symbols: $\mathcal E^M_{\rm des}$ only; $M_E,M_C$ only; $m_n(t)$ only (now `\eqref{eq:B-mnt}`); (E), (C), (ND) only; (P), (DG), (W) only |
| T10 | `A0b_notation.tex` | 177 | "$c=C_q+1$ for Proposition `thm:th-select`" → "for Theorem `thm:select`" |
| T11 | `A0c_tools.tex` | 314 | "the window $q_n:=q_n(1)$ used in the proof of Proposition `thm:th-select`:" → "the window $q_n:=q_n(1)$:" (sentence kept: $q_n(1)$ is used by `lem:B-des`, A4 part 2 l.510, A5 l.517) |
| T12 | `A0d_cited.tex` | 3–16 | heading "Results used in the proof of Proposition `thm:th-dist`"; "The proof of Proposition `thm:th-dist` combines …"; range `sec:B-design`–`sec:B-proof-D`; uses paragraph reduced to `prop:B-conc` and `prop:B-contract` |
| T13 | `A0d_cited.tex` | 49–50 | `def:B-fd`: drop "let $j_0=\dots$" and the constants $\varphi_0,g_0,c_{\rm bm}$ ($g_0$ stays defined at A0d l.87) |
| T14 | `A0d_cited.tex` | 67–73 | "Two further objects … $J^{\rm samp}_n$ … $m_n(t)$ (gather*)" → "A further object …: the size cutoff of the contraction bound" as a numbered equation **`eq:B-mnt`**, followed by the anchor A-2 |
| T15 | `A0e_design.tex` | 10–16 | $M^{\rm sel}_E$ dropped from the display; sentence on $M^{\rm sel}_E$/`lem:B-floor` dropped |
| T16 | `A0i_cited_proofs.tex` | 5–6, 14–16 | "This section proves Propositions `prop:B-conc` and `prop:B-contract`, in this order."; "Two further lemmas … `lem:B-aux-core` and `lem:B-aux-transfer`, in that of Proposition `prop:B-contract`." |
| T17 | Lean | `SmcBvs/ThmS/Proof.lean` 50, `SmcBvs/ThmS/Statement.lean` 6, `scripts/check.sh` 21 | doc-comments name Theorem 2 by the deleted label: `` `thm:th-select` `` → `` `thm:select` `` (comments only; the Lean identifier `thm_th_select` is untouched) |

**Kept on purpose (deviations from O4's rows):** S2 (A0a 63–65, the $n_\beta$ clause pointing to the kept remark);
S20 (A0e 86–88, "$M=1$ is always admissible": HQ, users A4 part 2 l.510, A5 l.517–518); S6 `rem:th-thresholds`
(T1); the misspecification branch (T1).

**Anchors left (temporary):**
- **A-1** `A0e_design.tex`, end of file (new l.87–89): `\begin{remarkA}\label{lem:B-floor} The floors formerly stated
  here are Lemma~\ref{A2:design}, items (iii), (iv) and~(vi). \end{remarkA}`. For `A4_cor2g_part1.tex` 726, 760.
  Remove once C2G applies `C2G_REDIRECTS.md`.
- **A-2** `A0d_cited.tex` new l.42–43: comment + `\label{def:B-msharp}%` after `eq:B-mnt`. For `A1_thm1.tex` 306.
  Remove once T1 applies `T1_REDIRECTS.md` §1.

## 3. Order of application (as done)

1. Whole blocks bottom-up per file (D10, D8 in A0i; D7 in A0e; D6, D5, D4 in A0d; D3, D2 in A0a; D1), each guarded by an
   assertion on the first and last line of the block (script; it refused to run on any mismatch). Then `rm A0g_proof_S.tex` (D9).
2. Content-matched rewrites T1–T16 (each asserted to match exactly once), anchors A-1, A-2.
3. Lean comment renames T17.
4. Checks of §5, then the compile (`a1cut/BUILD_REPORT.md`), then the patch.

## 4. Totals (measured: `git diff --numstat pre-cut-t2-selection-branch`)

| file | lines removed | lines added | net |
|---|---|---|---|
| `A0_preliminaries.tex` | 8 | 7 | −1 |
| `A0a_setting.tex` | 58 | 3 | −55 |
| `A0b_notation.tex` | 18 | 10 | −8 |
| `A0c_tools.tex` | 1 | 1 | 0 |
| `A0d_cited.tex` | 94 | 13 | −81 |
| `A0e_design.tex` | 203 | 4 | −199 |
| `A0g_proof_S.tex` | 191 | 0 | −191 (file deleted) |
| `A0i_cited_proofs.tex` | 314 | 3 | −311 |
| **§A.1 total** | **887** | **41** | **−846 tex lines ≈ 13.9 pp at 61 lines/page** |
| Lean (3 comment lines) | 3 | 3 | 0 |

**Against the expected ≈ 868 lines (≈ 14.5 pp, with `rem:th-thresholds` kept): −846, i.e. 22 lines fewer.** Where the
difference comes from: O4's figures were estimates ("≈"), and this edit (a) keeps S2 (≈2) and S20 (≈3, HQ's ruling);
(b) keeps or redirects ten notation rows that O4 counted as cut, because their symbols still occur in surviving text
(net ≈ 7 lines O4 counted); (c) rewrites the roadmap and section-head sentences (S1, S11, S28) instead of deleting
them (≈ 6 lines kept); (d) adds the two anchors and the numbered $m_n(t)$ equation (+5). **Measured (compiled):** 243 → 229 pages (−14); §A.1 56 → 42 pp (pp 47–88);
§A.3 now pp 101–116; 0 errors, 0 multiply defined, 9 undefined references, all inside T1's text
(`a1cut/BUILD_REPORT.md`, `a1cut/DANGLING_UNTIL_T1.md`).

## 5. Self-check (run on the patched tree; all pass)

Removed labels (20). Each of these must have **no `\label`** in `Manuscript/jrssb_draft` and no `\ref`/`\eqref` outside
the places that dangle until T1's commit (`a1cut/DANGLING_UNTIL_T1.md`):

```sh
cd Manuscript/jrssb_draft
for L in sec:theory-selection rem:th-floor thm:th-select cor:th-fixed prop:B-cutoff eq:B-csel prop:B-fd \
         prop:B-fd-exp prop:B-lb rem:B-floor-scope rem:B-csel lem:B-unif sec:B-proof-S prop:B-S-exp \
         eq:B-fd-ratio eq:B-fd-nfd lem:B-aux-fd eq:B-fd-split; do
  git grep -n -F "{$L}" -- . ; done
# expected output: only thm:th-select at appendix/A0a_setting.tex:93 (inside rem:th-thresholds), :171, :173
# (cor:th-many) and appendix/A0h_proof_M.tex:17,505,547,551,556,582 -- all T1's, gone with T1's commit.
git grep -n -F "{def:B-msharp}" -- .   # anchor A-2 + A1_thm1.tex:306 until T1's fix; then nothing
git grep -n -F "{lem:B-floor}"  -- .   # anchor A-1 + A4_cor2g_part1.tex:726,760 until C2G's fix; then nothing
test ! -e appendix/A0g_proof_S.tex && ! git grep -q "A0g_proof_S" -- . && echo "A0g gone"
```

Labels that **must still exist** (one `\label` each): `rem:th-thresholds`, `def:B-fd`, `eq:B-mnt` (new),
`prop:B-conc`, `prop:B-contract`, `eq:B-contract`, `lem:B-des`, `lem:B-window`, `sec:theory-setting`,
`sec:theory-density`, `thm:th-dist`, `sec:theory-mis`, `thm:th-mis`, `cor:th-many`, `sec:B-cited`, `sec:B-design`,
`sec:B-proof-D`, `sec:B-proof-M`, `sec:B-cited-proofs`, all `lem:B-aux-*` (subg, det, chi, prior, tail, ridge, mix,
core, transfer, below), `lem:B-red`, and in the main text `thm:select`, `cor:fixed`, `eq:csel`, `app:thm2`, `A2:design`.
Compile check: zero "multiply defined"; undefined references only those of `a1cut/DANGLING_UNTIL_T1.md`.

Redirect table (every reference to a removed label, outside the deleted blocks): `REMOVED_MERGED.md` part I. Compared
with O4 §2/§4 and Astra: every outside reference found by my scan was in one of their lists or inside a deleted block,
**except one**: `A0a_setting.tex` 133 (tag), the pointer to `thm:th-select` inside the kept `rem:th-thresholds`
("The statement $\OP(r_n)$ in Proposition~\ref{thm:th-select} means"). Neither audit lists it as a reference; only
`JOINT_COSIGN.md` condition 3 notes that the remark "speaks of `thm:th-select`". It dangles until T1 rewords the remark.
Also not in O4's redirect list, though inside its trim rows: `A0b` 67 cites `sec:theory-selection` (a deleted section
label, not only a symbol row) — redirected (T4).

## 6. "If HQ does not allow edits inside the misspecification branch" (superseded)

Superseded by the owner's ruling (T1 removes the branch). For the record: the minimal survivor would have been a stub of
`thm:th-select` (statement only, A0a 108–127) with `\eqref{eq:B-csel}` replaced by `\eqref{eq:csel}` (a literal copy
cites the deleted `eq:B-csel`, Astra), plus the kept `rem:th-thresholds`; no other label is cited from that branch.
