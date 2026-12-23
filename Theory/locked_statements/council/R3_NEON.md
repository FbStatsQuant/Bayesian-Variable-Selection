# Plan Council R3 — NEON
Commit reviewed: 0696fb7a8767e4650342df9ed98849421833d1c9
SCORE_STATEMENTS: 9.4 / 10   (bar 8.5)
SCORE_PLAN:       9.2 / 10   (bar 8.0)
OPEN BLOCKING: 0

## Fix verification (R2 notes)
| ID | Verdict | Evidence (file:line) | Remaining gap (if any) |
|---|---|---|---|
| NEON R2 note 1 | FIXED | `LOCKED_STATEMENTS.md:258-264` (Cor S1 supplement remark now restricts the implication to design-window conditions, states the exact condition $\min\{p,\lceil C_q\log n\rceil\}\le 5(A+1)(s_0+1)\log n$ with $C_q$ computed at $s$ and sufficient condition $C_q+1/\log n\le 5(A+1)(s_0+1)$, and gives verified instances: $s=s_0\ge 2$ for all $A\ge 1, n\ge 3$; $s=s_0=1$ for $A\ge 1.1, n\ge 8$; fails for $A\le 1.027$) | None |
| NEON R2 note 2 | FIXED | `LEAN_PLAN.md:50` (P2(b) now reads "derived in Lean by integrating the $\chi^2_d$ density for $d>0$, then applying the Gamma lower bound to obtain the inequality", matching `[P3] PROOF_v2.tex:158, 165-166`) | None |
| NEON R2 note 3 | FIXED | `TRANSCRIPTION_CHECKLIST.md:21` (T-14 now reads "with the coded hyperparameters fixed at $a_0=b_0=0.01$, $c_H, M_0$ depend only on $(s,A,L,c_\psi,\bar b)$", matching `[LS]:184` and T-30) | None |

## Regressions introduced by v0.5 (if any)
None. The entire v0.4 → v0.5 diff (`7f816186..0696fb7a`) across `LOCKED_STATEMENTS.md`, `MASTER_PROOF_PLAN.md`, `LEAN_PLAN.md`, and `TRANSCRIPTION_CHECKLIST.md` was checked line by line:
- The rewritten Cor M1 plain English (`LOCKED_STATEMENTS.md:308-324`), M-5 prose rule (`MASTER_PROOF_PLAN.md:174-176`), and T-34 (`TRANSCRIPTION_CHECKLIST.md:41`) cleanly separate density, inclusion, exact selection, and target-support properties with no overclaim.
- The $n_\beta$ onset bookkeeping (`LOCKED_STATEMENTS.md:39-42, 225-238, 249-251, 306`, `MASTER_PROOF_PLAN.md:77-78`, `TRANSCRIPTION_CHECKLIST.md:33`) is mathematically consistent across Thm S(a)/(b), Cor S1, and Cor M1(ii).
- The updated `L-DES` and `L-SIZE` cells (`MASTER_PROOF_PLAN.md:53, 57`) and A-2 local-$s_0$ clarification (`MASTER_PROOF_PLAN.md:99-103`) are complete and consistent with `[DIST]` B1/B2/S.md and `[W3P]` Lemma 1a/1a′.
- The Cor S1 numeric bounds in `LOCKED_STATEMENTS.md:261-264` were independently recomputed and verify ($s=s_0=2, A=1$: slack $1.146 > 1/\log 3 \approx 0.910$; $s=s_0=1$: threshold $A_* \approx 1.0278$, slack $0.514 > 1/\log 8 \approx 0.481$ at $A=1.1$, $n=8$).
- The A8 testing rationale and proof-domain wording (`LOCKED_STATEMENTS.md:135-136`) and A7′ minimax quantifier (`LOCKED_STATEMENTS.md:98-99`) are accurate and consistent with §0.

## NON-BLOCKING NOTES (new points; outside the verdict)
1. `LOCKED_STATEMENTS.md:263`: in the Cor S1 supplement remark, "and when $s > s_0$" is slightly stronger than needed — the inequality *can* fail when $s > s_0$ (e.g., $s=5, s_0=1, A=1$), though it can still hold for large $A$ (e.g., $s=2, s_0=1, A=10$). Trivial wording polish ("and may fail when $s > s_0$") for the supplement transcription.
