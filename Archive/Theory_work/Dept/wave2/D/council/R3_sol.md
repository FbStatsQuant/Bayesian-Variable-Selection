# Thm D proof council, round D-R3 — Sol

Seat model: GPT-6.2 Sol (high). Date: 2026-11-28. Reviewed diff: `b956761d` → `d641e265`.

| File at `d641e265` | LF-normalised SHA-256 prefix |
|---|---|
| `Theory_work/Dept/wave2/D/PROOF.md` | `5226163ff8c0322d` |
| `Theory_work/Dept/wave2/D/STATUS.md` | `22b552730bc37657` |
| `Theory_work/Dept/wave2/shared/L-SIZE.md` | `49e03df1c9c9d42e` |

## Adopted fixes

1. **SOL-R2-1 — RESOLVED.** `D/STATUS.md:59–61` and `shared/L-SIZE.md:112` consistently record O-E2 as closed. The original LC-A excluded E2(ii) and E1(c), as stated in `W3-T03ACC/reviews/LC_A_line_check_sol.md:22,108`. The later review verified E2(ii) at source prefix `1497376391655759` (`D/council/LINECHECK_sol.md:12,76–78`). I recomputed the same prefix from `W3-T03ACC/sources/W1-T03R/PROOF.md`. E1(c) remains unchecked and outside the L-SIZE-E interface (`shared/L-SIZE.md:24,86–87`). The closure removes the earlier instruction requiring another E2(ii) check before citation.
2. **Duplicate sentence — RESOLVED.** `D/PROOF.md:475–476` contains exactly one copy of “Every step is written here or cited at a checked sha.”

## Regression check

The five replaced lines update the check record and remove the duplicate sentence. The L-SIZE worker's derivation is preserved verbatim. The diff preserves theorem and lemma statements, bounds, constants, checked source hashes, interface rows and proof steps. I found no regression or fatal error. The R2 proof scores carry forward because the fixes concern the check record and prose.

SCORES: correctness 9.7, rigour 9.5; blocking: 0; items: R/R
