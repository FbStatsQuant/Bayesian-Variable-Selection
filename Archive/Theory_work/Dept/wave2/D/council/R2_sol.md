# Thm D proof council, round D-R2 — Sol

Seat model: GPT-6.2 Sol (high). Date: 2026-11-28. Reviewed diff: `7bf0a57e` → `386c1992`.

| File at `386c1992` | LF-normalised SHA-256 prefix |
|---|---|
| `Theory_work/Dept/wave2/D/PROOF.md` | `7d38229a78c76178` |
| `Theory_work/Dept/wave2/shared/L-SCALE.md` | `93dd8db9a5de10de` |
| `Theory_work/Dept/wave2/shared/L-HELL.md` | `d37295316eda3ac8` |
| `Theory_work/Dept/wave2/shared/L-DES.md` | `30c2ababb7e4b1a6` |
| `Theory_work/Dept/wave2/shared/L-SIZE.md` | `9a8d0fca8444e6b2` |

## Adopted fixes

1. **SOL-4 + OPUS-2 + NEON-1(3) — RESOLVED.** The consumes row and §2.4 identify DIST-1's pointwise good-event conclusion alongside (1.1). The §8 rows identify D-3.1(c)'s event algebra and the master input to assembly (`D/PROOF.md:41,106–107,418–419`). The costs $e^{-t}$, $2e^{-t}$ and $2e^{-t/2}$ are attached respectively to $\mathcal T_{1,t}^c$, $\mathcal I_t^c$ and $G_t\cap\mathcal H_t^c$ (`D/PROOF.md:267–287`; `W3-DIST/lemmas/DIST12.md:28–30,39–41,51–64`). The same intersection yields the ordinary posterior bound. The condition on $G_t$ is essential for the Lemma X cost and is present.
2. **SOL-5 + NEON-1(1,2) — RESOLVED.** The DIST-1 row assigns G1(a) to H, derives the class count and Proposition R for T, records P5's removal and the requirement for separate review of any fallback axiom, and assigns G1(b), P1, P2, P4 and the locked T01 identities to X. This matches `D/PROOF.md:420` and `wave1_plan/LEAN_PLAN.md:41–59`.
3. **NEON-2 — RESOLVED.** The L-DES note gives a $1/10$-net on the unit sphere of $R$, with cardinality at most $21^{1+q'}$, and identifies both Chernoff tails, including the use of the upper tail in the norm estimate. It assigns the net argument to a Lean proof and P3 to Bernstein, in agreement with the header, `shared/L-DES.md:4–5,127–132`, `W3-DIST/work/E_bridges/B2core.md:55–76` and `wave1_plan/LEAN_PLAN.md:51`.
4. **SOL-3 — RESOLVED.** At $t=M\log n/C_\star^2$ and $\kappa_0=1/2$, the master upper bound is equivalent to $M\le C_\star^2\sqrt n/\log n$. The remark distinguishes the stricter range used for the design entropy and the final tail estimate. The strict comparison uses $C_\star>1$, which follows from the cited $C_T>1$. See `D/PROOF.md:63–65,311–314,324–327,353–355,368–374`.

## Regression check

The version bumps, citation IDs, T-18 and §12 preserve the theorem statement, constants, thresholds and proof steps. L-SCALE and L-HELL only change their headers. L-DES changes the header and Lean note. The L-SIZE changes leave all mathematical interfaces intact and keep L-SIZE-S as a companion citation. I found no fatal error in the proof. One status regression needs correction in the authoritative L-SIZE record.

**SOL-R2-1 — BLOCKING (check-status regression).** The O-E2 closure creates contradictory directions for consumers. `shared/L-SIZE.md:112` says E2(ii) is VERIFIED and then says it has no cross-family line check and requires one before Thm S can cite it. `D/STATUS.md:54,59–61` similarly pairs the new closure with the old pending wording. `D/council/LINECHECK_sol.md:76–78` verifies E2(ii) at the pinned source, as correctly recorded in `shared/L-SIZE.md:87,327`. This is a release-record blocker. Thm D's proof does not consume E2(ii).

- `shared/L-SIZE.md:112`, old → new. “E2(ii), the upper bound the interface states, has no cross-family line check, and neither has E1(c). Both are still labelled "PROVED" only by the author.” → “The original LC-A did not check E2(ii) or E1(c). The later Lead-D Sol line check verified E2(ii). E1(c) remains unchecked and is outside the interface.” In the same paragraph, “Needed before Thm S cites E2(ii): one line-check of `PROOF.md:54,60` by a cross-family seat (Sol or Astra), or Thm S cites only E2(i) ($m^\sharp_n\le m_n(\omega)$, VERIFIED).” → “The later check of `PROOF.md:54,60` closes the gap for Thm S to cite E2(ii).”
- `D/STATUS.md:59–61`, old → new. “**O-E2 (check gap).** L-SIZE-E's upper bound E2(ii) (and E1(c)) has no cross-family line check (`W3-T03ACC/reviews/LC_A_line_check_sol.md:22,108`). The plan row calls the source "checked". Consumer: Thm S (Lead-S), not Thm D. Lead-D adds E2(ii) to the Sol line-check scope (`L-SIZE.md` O-E2).” → “**O-E2 (closed).** The original LC-A excluded E2(ii) and E1(c) (`W3-T03ACC/reviews/LC_A_line_check_sol.md:22,108`). The later Lead-D Sol line check verified E2(ii) for Thm S (`council/LINECHECK_sol.md` §9). E1(c) remains outside the L-SIZE-E interface.”

**Non-blocking note.** `D/PROOF.md:475–476` repeats “Every step is written here or cited at a checked sha.” Keep one copy. The header's “no R2” records the original Manager ruling. It could say “originally with no R2” now that the owner requested this re-score. Neither wording affects the scores.

SCORES: correctness 9.7, rigour 9.5; blocking: 1; items: R/R/R/R
