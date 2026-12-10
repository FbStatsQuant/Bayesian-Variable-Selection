# Commit B, revision r2: the Lean verifier's notes (a), (b), (c)

**Branch:** `theory/p1b-cor3-B-r2` (commit B f1cfb0bfd rebased on main). **Lean read:** `origin/lean/cor3` f67c9f81b
(`Cor3/PartIIb.lean`, `ThmS/Design.lean`, `Design/BR.lean`, `ThmS/Statement.lean`, `ThmD/Numeric.lean`,
`tasks/COR3/MEMO_IIb_STEP2.md`). No commit, no push, nothing in `Lean/` touched.

**Files changed.** `Manuscript/jrssb_draft/appendix/A5_cor3.tex` (one sentence); in `commitB/`: `A5_B.tex` (copy of
A5), `B_PATCH.diff` (regenerated), `IIb_STEP2_NOTES.md`, `LEAN_MEMO.md`, `B_NOTES.md`, and this file. All are LF
(0 CR bytes, checked).

## (a) A5 is used by (II-b) Step 2

**What Lean does.** `RnCoef_isBigO_one` (PartIIb :1026) → `iib_Rn_tail` → `iib_red_bound` :882 calls
`TS.PD.design_step` (`ThmS/Design.lean`:97). That lemma takes `hnW : nWindow … ≤ n`, gets the window forms of A4 and A5
from it (`window_of_le`), and passes A5 to `ldes_window` (`Design/BR.lean`:407) as hypothesis `h2`.

**What the paper does.** Step 2 needs $n\ge n_{C_q+1}$, which the signed text (`04_main_results.tex` l.56) defines as
the onset of A4 and A5 at the window. That is where A5 enters. The cited parts of Lemma `lem:B-des` ((P), (P$^+$), (i),
the energy half of (iv)) and Lemma `lem:B-gram` do not list A5 among their own hypotheses; B-des(iii) and (v) do, and
Step 2 does not cite them. So no cited lemma needs an "A5" tag. A5 is named once, where it enters.

**Changes.**
| location | before | after |
|---|---|---|
| `A5_cor3.tex` l.510–512 (end of (II-b) Step 2 (d)) | "… on. A7$'$(b) is not used; A9$'$ enters through the normality of the residual given the design." | "… on. \textbf{A5} enters through $n_{C_q+1}$, the onset of the candidate A4 and A5 at the window $c=C_q+1$ (Lemma~\ref{lem:B-window}(a)); A7$'$(b) is not used; A9$'$ enters through the normality of the residual given the design." (+1 source line) |
| `IIb_STEP2_NOTES.md` §5 l.115–119 | "The new text uses:" list without A5 | "(all standing hypotheses of (II-b))"; new bullet **A5 (window)** through $n_{C_q+1}$ |
| `IIb_STEP2_NOTES.md` §5 l.126–134 | "This is the same list as I23 …"; paragraph "**A5 is not used in the paper's Step 2** … Lean simply carries one binder more than this step needs." | "This is the list of I23 and the HQ ruling, plus A5."; paragraph "**A5 is used.**" with the Lean route (`design_step` → `window_of_le` → `ldes_window` `h2`) and the paper route ($n_{C_q+1}$) |
| `IIb_STEP2_NOTES.md` §7 l.170–172 (I23) | "The hypothesis list is unchanged, and A7′(b) is still unused" | the lock's list is not exhaustive; A5 also enters ($n_{C_q+1}$ / `design_step`/`ldes_window`); A7′(b) still unused |
| `IIb_STEP2_NOTES.md` §8 l.202–204 | "Citing it would add A5 to Step 2's hypothesis list, against I23." | A2:design not cited because B-des/B-gram state the facts used; "A5 is used either way …, so this choice does not remove A5 from Step 2." |
| `B_NOTES.md` l.112 (I23 row) | "hypothesis list unchanged; A7′(b) unused (now stated)" | "the lock's hypothesis list is kept, but it is not exhaustive: A5 enters through $n_{C_q+1}$ (Lean: `design_step`/`ldes_window`), and the r2 text says so; A7′(b) unused (now stated)" |
| `B_NOTES.md` l.57 (splice check) | "uses (P1), C(i), …" | "cites (P1), C(i), …, B-window (r2: where A5 enters), …" (cite list, not a hypothesis list) |
| `LEAN_MEMO.md` l.64–66 (§3, new bullet) | — | "(II-b) Step 2 uses **A5**." Lean route and paper route; "A7′(b) is not used (both)." |
| `LEAN_MEMO.md` l.110–112 (§4, new bullet) | — | Lean-side docs that omit A5: `PartIIb.lean:51` hypothesis list and lock rows I23, K19; suggest "the window A4 and A5" |

**A7′(b)** is still stated as unused: `A5_cor3.tex` l.511, `IIb_STEP2_NOTES.md` l.126, l.172, `LEAN_MEMO.md` l.66,
`B_NOTES.md` l.112 (D-W3-1 met).

**Grep of A5, l.425–560** (`grep -n -i -E "unused|not used|does not use|only|equal|Lean"`, filtered to those lines):
- l.449 "Markov's inequality": not about hypotheses.
- l.462 "candidate design only": not about hypotheses.
- l.472 "inequalities": not about hypotheses.
- l.505 "$K_R$ and $n_R$ depend only on $(s_{\Cc},A,L,\bar\kappa,\varphi)$ and $\varepsilon$": about constants, and true.
- l.511 "A7$'$(b) is not used": correct and kept. It now follows the A5 sentence.
- l.535 "Part~I assumes A8 only": about Part I, not (II-b).
- l.538 "this is not used in the proof": about misspecification, not (II-b).

No hit of "unused" or "does not use" in (II-b). "equal" has no hit in l.425–560. "Lean" has 0 hits in the whole file.

**Memo grep** (`A5 is not used|not use.*A5|A5.*not used|A5.*unused|one binder more`): no remaining claim that A5 is
unused. The only hits are the corrected sentences above.

## (b) $K_R$, $n_R$: constant table

**Table:** `LEAN_MEMO.md` l.68–85, section "Constant correspondence ($K_R$, $n_R$)". It covers $t_\varepsilon$, $K(t)$,
$K_R$, the floor, $n_\varepsilon$, $n_R$ and the starting index.

**Result of the check.**
- Equal as expressions: $t_\varepsilon$ (`iib_exists_t` :984), $K(t)$ (`Kdet` :200, at $M=2\bar\kappa$,
  $\varphi_0=\varphi/2$), $K_R=K(t_\varepsilon)$ (:1042) and the floor $(n-1)\varphi^2/4$ (:911).
- Different, both law-free: $n_\varepsilon$ vs `ND` (paper ≤ Lean), $n_R$ (paper ≤ max{4, Lean}), and so the
  starting index (through $n_R$ only; `nWindow` = $n_{C_q+1}$).
- Even where the expressions are equal, they bound different objects: the paper's $K_R$ bounds the paper's $R_n$, and
  Lean's bounds `RnCoef`, which is at least $R_n$.
- The paper is unchanged on this point: the signed claim is existential.

**Memo statements fixed.**
| location | before | after |
|---|---|---|
| `IIb_STEP2_NOTES.md` §4 l.96 ($K(t)$) | "**yes, identical**" | "equal as an expression …; the paper's $K(t)$ bounds the paper's $R_n$; Lean's bounds `RnCoef` ≥ $R_n$" |
| l.97 ($t_\varepsilon$) | "yes" | "equal" |
| l.98 ($K_R$) | "yes" | "equal as an expression (same caveat)" |
| l.99 ($n_\varepsilon$) | "same role; the paper's index is the least one" | "differ; both law-free. Paper ≤ Lean …" |
| l.100 ($n_R$) | "the paper adds 4 (§6); both are law-free" | "differ; both law-free. Paper ≤ max{4, Lean} …" |
| l.101 (starting index) | "**yes**" (this was wrong) | "differ through $n_R$ only ($n_{C_q+1}$ = `nWindow`)" |
| l.103 | — | pointer to the `LEAN_MEMO.md` table |
| l.109 | "keep the constants identical to the Lean" | "keep $K(t)$, $t_\varepsilon$ and $K_R$ identical to Lean's expressions ($n_R$ still differs …)" |
| `LEAN_MEMO.md` l.23 (§1 map) | "$K_R=K(t_\varepsilon)=$ `Kdet`" | "$K_R=K(t_\varepsilon)$, the same expression as Lean's `Kdet` at $t_\varepsilon$ ($n_R$ differs …)" |
| `LEAN_MEMO.md` l.61–63 (§3) | "$K(t)$ = `Kdet` exactly." | same expression, but $n_\varepsilon$, $n_R$ and the starting index differ; the paper bounds its $R_n$, Lean bounds `RnCoef` |
| `B_NOTES.md` l.113 (K19) | "paper $n_R=\max\{4,2s,n_B,n_\varepsilon\}$ now explicit" | adds "It differs from Lean's `nR` (both law-free; …)" |

`B_NOTES.md` l.114 (K22, "$K_R=K(t_\varepsilon)$ (= `Kdet`)") is left as is: the expressions are equal.

## (c) Lean's R is an upper bound of the paper's $R_n$

**A5:** "Lean" has no occurrence (`grep -c -i lean` = 0). Every $R_n$ in A5 is the paper's own (`A5:tv`). No change.

**Memos.**
| location | before | after |
|---|---|---|
| `IIb_STEP2_NOTES.md` §6.1 l.140–143 | "Lean's `RnCoef` is the D-PC1/D-PC2 upper bound. … Lean's $R_n$ is never introduced" | "The paper's $R_n$ is at most Lean's `RnCoef` (… upper bound of it by construction). … `RnCoef` is never introduced in the paper" |
| `IIb_STEP2_NOTES.md` l.96, l.98 | (equality wording) | "Lean's bounds `RnCoef`, which is ≥ the paper's $R_n$" |
| `LEAN_MEMO.md` l.62–63, l.78 | — | "the paper's $R_n$ is at most `RnCoef`"; "Lean's bounds `RnCoef` ≥ $R_n$" |

Grep of the memos for `Lean's \$R_n|Lean's R_n`: no remaining hit. The rows of `IIb_STEP2_NOTES.md` §3 that name
`RnCoef_*` declarations only name them; they claim no relation.

## Checks

- **Lockcheck:** `STEPSTABLE=0 bash Theory_work/Dept/p1b/cor3/tools/lockcheck.sh` →
  `LOCKCHECK PASS (base 70c94d056d3f2b52c86280582a0e7368e4bb999d)`.
- **Patch:** `B_PATCH.diff` = `git diff origin/main -- …/A5_cor3.tex` (270 lines, 6 hunks). `A5_B.tex` = A5 (752 lines).
- **Splice-build** (scratch copy, latexmk): exit 0, 0 errors, 0 undefined references, and 3 overfull boxes, the same
  ones the gate lists, none in A5. `lem:B-window` resolves. 175 pp at the current main.
- No "it can be shown" or "clearly" was added. No lemma statement changed.

## Open issues

1. **The verifier said $K_R$ differs numerically. I find it equal as an expression.** `Kdet sC (2κ̄) (φ/2) t` at
   $t=\max\{1,\log(4(s+1)/\varepsilon)\}$ expands to the paper's $K(t_\varepsilon)$. The objects that differ are
   $n_\varepsilon$, $n_R$ and the starting index. If the verifier meant another $K_R$ (for example the call at
   `ε/2` in `coef_IIb_rates` :1195, which belongs to Step 3), the table should name it.
2. **Out of my edit scope, so not fixed:** `review/GATE_B.md` §2 (l.159–162) says "**A5 is not used**". The gate record
   now contradicts (a). The manager should annotate it.
3. **Stale source:** `commitB/IIb_STEP2.tex` is the old splice source. It lacks the r2 sentence. `A5_B.tex` is
   authoritative.
4. **Lean docs:** `PartIIb.lean:51` and lock rows I23 and K19 omit A5 from their hypothesis lists. This is in
   `LEAN_MEMO.md` §4 for the Lean Dept, and is docs only.
