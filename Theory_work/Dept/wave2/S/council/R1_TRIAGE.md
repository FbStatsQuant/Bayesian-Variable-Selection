# Lead-S proof council R1 — triage (commit b1527ade, 2026-11-28)

Seats (spawned by Lead-S, same threads for all rounds): Opus 5.5 high, Sol 6.2 high, Gemini 4 Neon high.

| seat | score | PROMISING | blockers |
|---|---|---|---|
| Opus | 9.0 | yes | 0 |
| Sol | 9.3 | yes | 0 |
| Neon | 9.3 | yes | 0 |

All three seats: Thm S(a), (b) (note (5) form) and Cor S1 established as locked; KEY steps correct; route deviation
(L-RAND(U) + max over s₀) sound and a route change only.

| ID | blocking | tag | finding (short) | Lead-S recommendation |
|---|---|---|---|---|
| SOL-1 | no | SUBSTANTIVE | display the (C10) onset: $n'_\varepsilon$ max includes $\lceil c/(c-c_0(s,A))\rceil$ | ADOPT (one term) |
| SOL-2 | no | SUBSTANTIVE | L-FLOOR (ii) cites B1(c) by statement, but the deterministic interface drops the row-level SG hypothesis; cite B1(c)'s deterministic calculation on $\mathcal E_1$ | ADOPT (interface used by Lead-M) |
| OPUS-1 | no | SUBSTANTIVE (check coverage) | text added after the Sol line check (5da5aea7→b1527ade) not line-checked; Opus re-derived it, correct; Sol delta check before DEFINITIVE | ADOPT: one Sol delta-check worker on the diff, no council round |
| OPUS-2 | no | NITPICK (governance) | L-RAND@1.0 adds (U),(Q) beyond the frozen row; Manager to register so Cor M1 can cite (U) | Manager decision |
| SOL-4 / OPUS-3 | no | NITPICK | T-24 → "N/A on this route" (row scoped to primary S-4) | ADOPT iff Manager accepts the route |
| NEON-4 | no | NITPICK (stale headers) | status lines of L-FLOOR/L-RAND still say "to be line-checked" | ADOPT (housekeeping, T-18 accuracy) |
| NEON-5 | no | NITPICK | Remark 1 failure-event wording (as in Step 4) | ADOPT iff Remark 1 is kept |
| SOL-3 | no | NITPICK | scope pointer in L-T03♯ citation | DECLINE |
| OPUS-4 | no | NITPICK | explicit $N_r(\varepsilon)$ for the HPM/MPM limit | DECLINE |
| OPUS-5 | no | NITPICK | merge duplicated null-event sentence in Step 2 | DECLINE |
| OPUS-6 | no | NITPICK | "off the domain nothing is claimed" sentence | DECLINE |
| NEON-1 | no | NITPICK | write $\mathcal A_n=\{\Xi_n\in B_n\}$ in L-RAND Step 3 | DECLINE |
| NEON-2 | no | NITPICK | $N_\eta\ge3$ in the selection rule | DECLINE |
| NEON-3 | no | NITPICK | remark for $\varepsilon\ge1$ | DECLINE |

Regressions: none. Out of scope: none raised. Also (housekeeping): Lead-D reports a fresh Sol check VERIFIED of [T03R]
E2(ii) (`dept/theory-w2-D`, `Dept/wave2/D/council/LINECHECK_sol.md` §9), which L-FLOOR uses via W3P §0 l.36–39; add the
pointer to L-FLOOR's source table.

Manager decisions requested: (1) route deviation (L-RAND(U) instead of sequence transfer + A-2); (2) Remark 1 (per-$n$
by-product: keep as unclaimed remark / drop); (3) register L-RAND (U),(Q) (OPUS-2); (4) round ruling — Lead-S recommends
PASS (all seats ≥ 9.0, no blocker; adopted fixes are small and checked by one Sol delta worker).
