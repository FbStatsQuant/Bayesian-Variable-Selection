# CHECK_F3_part1: independent check of the shortened Cor 2G, Part I (units s0, s1, s2, s3)

Checker: third Fable (wrote none of the text). Frozen reference: `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex`
(P1:line). New text: `Theory_work/Dept/short/c2g/tex/c2g_s{0,1,2,3}.tex`. Rules: `W2_RULES.md`.

**State of this file: v0, 22:58 CST. NOT a verdict yet.** The four units were still being edited when this was
written (only `c2g_s1` has a notes file, and its tex changed after the notes). What is below is a full line check of
the drafts as they stood at 22:44–22:56 (every display recomputed), kept current by diffing each later version
against the version checked. The signed verdict comes when all four notes files exist and the tex is stable.

## Status

| Unit | Finished (notes file)? | A math | B same proof | C constants, statements | D cross-unit | E complete | F clarity |
|---|---|---|---|---|---|---|---|
| `c2g_s0` | no (tex moving) | draft: OK | draft: yes | draft: one unlisted change, (D6) | pending | pending | pending |
| `c2g_s1` | notes 22:52, tex changed after | draft: OK, one tex error | draft: yes | draft: identical | pending | n/a | one symbol clash |
| `c2g_s2` | no | draft: OK | draft: yes | draft: identical, permitted changes exact | pending | pending | pending |
| `c2g_s3` | no | draft: OK | draft: yes | draft: identical, permitted changes exact | pending | pending | pending |

## Blocking for CP-B (errors, same-proof violations)

None so far (drafts).

## Should fix (drafts; to be confirmed on the final text)

1. `c2g_s1.tex:62`: `$\suppw\subseteq T$` is an undefined control sequence (`\supp w`). The unit cannot end with
   "tex errors: 0" as it stands.
2. `c2g_s1.tex`, proof of Lemma E3 (probability): the new shorthand $x_q:=q\log(9p)+t+3$ collides with
   $x_d:=d(\log p+1)+t$ of §2.3 (`c2g_s2`), where $x_q$ would mean $q(\log p+1)+t$. Minimal fix: another letter
   (e.g. $\mathsf y:=q\log(9p)+t+3$), or write the exponent out as in P1:247–251.
3. `c2g_s0`, (D6): stated with a general floor $g$ (old P1:131–133: the floor $N\varphi_0^2$). Same proof and
   harmless, and it removes a forward reference to $\varphi_0$; but it is a change of a named item that
   `W2_RULES.md` §3 does not list. Either record it in the notes as a deliberate change (my recommendation: keep it,
   it matches the new (D5)), or restore the old wording. Its only use, (U3) in `c2g_s3`, takes $g=N\varphi_0^2$ and
   is valid.

## Minor (drafts)

- `c2g_s1_corr.md`: line numbers and the count "198 lines" describe a version that no longer exists (the tex is
  now about 175 lines).
- `c2g_s2` §2.6, upper Gamma tail: cites "the arithmetic in the proof of Lemma SC(b)"; `c2g_s1` now labels that
  display (LM), `\label{A4:eqLM}`, for exactly this use. Cite `\eqref{A4:eqLM}`.
- `c2g_s3` (S1) now reads "(E0) holds", so it also contains (C), which the old (S1) (P1:702) did not list. Unused
  and true; no action needed beyond the notes.

(Per-unit detail, the same-proof table, the constants comparison and the signed verdict follow in the next versions.)
