# Council R1 triage — Thm D (Lead-D, 2026-11-28)

The reviews cover PROOF.md v0.2 `63ca702a37856b38` at commit `7bf0a57e`. Reviews: `R1_opus.md`, `R1_sol.md`,
`R1_neon.md`.

| Seat | Correctness | Rigour | Blocking | PROMISING |
|---|---|---|---|---|
| Opus 5.5 (high) | 9.3 | 9.0 | 0 | N/A (complete) |
| Sol 6.2 (high) | 9.5 | 9.2 | 0 | N/A (complete) |
| Neon 4 (high) | 9.3 | 9.2 | 0 | N/A (complete) |

The bar is met: every seat scores at least 8.5, and no blocker is open. No seat found an error or gap in the
mathematics of the proof. There are no regressions (R1). Out-of-scope items: none.

| ID(s) | Finding | Blocking | Tag | Recommendation |
|---|---|---|---|---|
| SOL-4 + OPUS-2 + NEON-1(3) | §1/§8 say the proof uses "DIST-1 (1.1)". Since v0.2 it uses the good-event form of `DIST12.md` §D.4 (Lemma D-3.1(c)). The Lean axiom must be stated in that form, and the §8 D-3.1 row omits (c). | no | SUBSTANTIVE (false statement of a dependency; not a math gap) | **ADOPT**: §1 note, §8 rows |
| SOL-5 + NEON-1(1,2) | The §8 DIST-1 row conflicts with the locked `LEAN_PLAN.md` §2. T is labelled "VC (axiom)", but P5 was removed and Prop. R is derived. The X axioms omit G1(b) and P4. | no | SUBSTANTIVE (wrong axiom list versus the locked plan; annotation only) | **ADOPT** |
| NEON-2 (+ SOL-5 L-DES part) | The `L-DES.md` §6 Lean note says a ¼-net and one-sided Bernstein, "axiom P3". The source uses a 1/10-net and two-sided tails, and P3 is Bernstein only, with the net proved in Lean. | no | SUBSTANTIVE (wrong description of the source; annotation only) | **ADOPT** |
| SOL-3 | The §6.2 remark calls $M\le\sqrt n/\log n$ "DIST-1's range". It is stricter than DIST-1's range: it implies it, and it is also used for the entropy bound and the tail absorption. | no | SUBSTANTIVE (wrong statement in a remark; the proof is unaffected) | **ADOPT** (one sentence) |
| OPUS-1 | Optional leaner route: use the [LS] §0 convention plus the display (1.1) only. The only change is that $n_R$ uses 20 in place of 10. | no | COMPLEXITY (alternative route; v0.2 is correct, and Sol endorses it) | DECLINE. The Lean concern is met by adopting OPUS-2/SOL-4 |
| OPUS-3 | Pin `[DIST]:31,150–152` → `[DIST]:31–32; DIST12.md:51,61` (Step 3) | no | NITPICK (citation) | DECLINE |
| OPUS-4 | The Step 3 convention-read display is unused | no | NITPICK | DECLINE |
| OPUS-5 | $c_\psi$ enters only $n_{0\star}$, so the dependence of $(c_H,M_0)$ could be stated more sharply | no | NITPICK | DECLINE |
| SOL-1 | §4(1): say that $p_{\rm ret}$ is the index of (ND) in DIST | no | NITPICK | DECLINE |
| SOL-2 | §3.3: name $n_T$ inside $n_{0\star}$ | no | NITPICK | DECLINE |
| NEON-3 | Lemma D-3.1: state $n\ge2$, A3, A4 in the lemma (they hold in Thm D.1) | no | NITPICK | DECLINE |
| NEON-4 | Five pin and span edits (`DIST12.md:64`, `ASSEMBLY.md:33–44`, etc.) | no | NITPICK (citation) | DECLINE |

**Lead's recommendation: PASS.** The four ADOPT items are corrections to the Lean annotations and to one remark. Each
is a few lines. They are drafted with Fable and Astra, cross-checked, and folded in before the merge. No further round
is needed.
