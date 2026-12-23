# Proof Council CM1-R1 — NEON (Gemini 4 Neon, high)
Commit reviewed: e607d552
SCORE_THM_M:  9.7 / 10   (bar 8.5)
SCORE_COR_M1: 9.6 / 10   (bar 8.5)
DEFINITIVE-ready (Thm M / Cor M1(i) / Cor M1(ii)): yes / yes / yes
BLOCKING findings: 0      Regressions: 0

## Part (A): R1 fixes
| # | R1 item | RESOLVED / PARTIAL / NOT RESOLVED | Evidence (file:line) |
|---|---|---|---|
| A1 | SOL-1 (T-24 route wording; Manager S-4 ruling: "N/A on this route (A-2 not needed)") | RESOLVED | `PROOF.md`:451 (§9 T-24 adopts the exact Manager wording and cites the approved uniform route `L-RAND@1.0 (U)`), `PROOF.md`:478 (§11 item 1 drops the pending-ruling proviso and records Manager approval of `L-RAND(U)`). |
| A2 | SOL-2 = NEON-2 (IG moments are not axiom G1) | RESOLVED | `PROOF.md`:323 (§6 Lean note derives $E[v^r\mid S]=B_n^r\Gamma(\nu-r)/\Gamma(\nu)$ from the IG density, `[P1]` `lem:IGint`, and Gamma recurrence, notes `P4` for real-shape bounds, and limits `G1(c)` to Step 3's Gaussian law), `PROOF.md`:472 (§10 row §6 (i) separates `G1(a)`, `G1(c)`, and IG moments). |
| A3 | SOL-2 = NEON-1 (P6 registered in O-form) | RESOLVED | `PROOF.md`:58 (§0a LIL row notes O-form registration in `LEAN_PLAN` §2), `PROOF.md`:233–237 (§4 Lean note contrasts the classical exact constant with `P6`'s O-form giving pathwise $C(\omega)$ in (4.1), (7.1), and $C_1$ of (7.2), leaving §7 unchanged), `PROOF.md`:470 (§10 row Lemma L). |
| A4 | SOL-3 (registry rows 11 vs 483) | RESOLVED | `PROOF.md`:50 (§0a L-SCORE(1) status cell assigns `PROVED-LOCKED, SAME-FAMILY-ONLY` to `claims.tsv:483` (`SOP:TH09-T01T03`), restricts `claims.tsv:11` (`SOP:TH09`) to `T03♯` only, and cites blind cross-family Sol line check `LC-A VERIFIED` for the consumed P1 steps). |
| A5 | OPUS-1 (L-POST was a draft: SL0 primary, L-POST restatement) | RESOLVED | `PROOF.md`:54 (§0a L-POST row puts checked `C-PACK SL0` (iii)/(iv) primary and `L-POST@1.0` item 2 as restatement), `PROOF.md`:359 (§7 Step 3 cites `SL0` primary, `L-POST@1.0` as restatement), `PROOF.md`:480 (§11 item 3 updated and CLOSED at `6d130fde`). |
| A6 | OPUS-3 ($P^*$ vs the candidate law) | RESOLVED | `PROOF.md`:383–385 (§8.1 Lemma R-M1(d) explicitly states that every posterior quantity in Thm D / Thm S is a function of $D_n^{\mathcal C}$ alone, so each sampling event has the form $\{D_n^{\mathcal C}\in B\}$ and its $P^*$-probability equals its candidate-law probability). |
| A7 | NEON-3 (`lem:spec`(a) missing from the quote) | RESOLVED | `PROOF.md`:50 (§0a L-SCORE(1) exact statement cell adds `(a) Q=Y^\top(I-\mathsf M)Y;` before `(b)`). |
| A8 | R1 housekeeping H1–H3 and status words (T-18) | RESOLVED | H1: `PROOF.md`:415, 420 (§8.3 header and (I-3) onset formula verified verbatim against `9077fbea:wave2/D/PROOF.md:163–165`), `PROOF.md`:478 (§11 item 1). H2: `L-HELL@0.1` added in `5a0890e4` (sha16 `d95b488724553c31` verified at `9077fbea`), then updated to `L-HELL@1.0` at `PROOF.md`:53. H3: `PROOF.md`:259–260 (§5 after (5.2) gives exact exponentiated bound $c_k(n+1)^{k/2}(1+\eta_S/2)^{-n/2}$ with path-dependent onset and no rate claim). T-18: `PROOF.md`:6, 445, 482–483 and `council/RESPONSE_R1.md`:36 addendum. |

## Part (B): verification and findings

- **Pins and LF sha16 hashes (all verified against `origin/dept/theory`):**
  - `Theory_work/Dept/wave2/shared/L-HELL.md` at `94b7ee11` and `origin/dept/theory`: `d37295316eda3ac8` (exact match; only status header/version tag changed since `9077fbea`).
  - `Theory_work/Dept/wave2/shared/L-POST.md` at `6d130fde` and `origin/dept/theory`: `84debdd57b010baa` (exact match; only status header changed since `5da5aea7` / `21ef5022`).
  - `Theory_work/Dept/wave2/shared/L-RAND.md` at `6d130fde` and `origin/dept/theory`: `2fb3d467b737ad84` (exact match; only status header changed since `21ef5022`).
  - `Theory_work/Dept/wave2/D/PROOF.md` at `a5349603` and `origin/dept/theory`: `d69d0076e30fa2c9` (exact match; diff from `94b7ee11` removes one duplicated sentence and adds the D-R2/D-R3 check-record line at l.478).
  - `Theory_work/Dept/wave2/S/PROOF.md` at `6d130fde` and `origin/dept/theory`: `80521319268a46b0` (exact match; final status line at §8 l.277 records `DEFINITIVE`, N7-R2 PASS, Manager approval 2026-11-28).
- **Status words (T-18):** The `PROMISING until … DEFINITIVE thereafter` mechanism (`PROOF.md`:6, 445, 483) is true both before and after a CM1-R1 PASS (requiring only the single-line update in §11 item 5 after approval), and the commit-by-commit check coverage (1)–(4) in the header is accurate (`ed269180`, `2b76d181`, `5a0890e4`, `268c0355`, `a5349603`, `6d130fde` all verified). Both upstream caps (Thm D v1.0 at `a5349603` and Thm S PROOF@0.4 at `6d130fde`) are DEFINITIVE, so Cor M1(i) and Cor M1(ii) are eligible for DEFINITIVE upon CM1-R1 PASS and Manager approval.
- **Interfaces:** Diffing `21ef5022..6d130fde` on `wave2/S/PROOF.md` confirms the locked statement block and Steps 0–5 (which establish Thm S(a), (b) with note (5) thresholds) are unchanged; Step 6 adds only the note (7) expectation form of (b), explicitly excluded in `PROOF.md`:60, 474, 478. Diffing `94b7ee11..a5349603` on `wave2/D/PROOF.md` confirms zero mathematical changes. Interfaces (I-1)–(I-3) of §8.3, §9 T-24 (`L-RAND@1.0 (U)`), and §10 Cor M1 row are exact.
- **No silent proof change:** Full diff `5a0890e4..e607d552` on `Theory_work/Dept/wave2/M/PROOF.md` touches only the header (l.3, 6), §0a consumes table (l.53–54, 59–60), §9 T-18/T-24 (l.445, 451), §10 Cor M1 row (l.474), and §11 items 1, 3–5 (l.478, 480–483). Zero lines changed in §§0–8.

| ID | Severity | Location (file:line or §) | Finding | Exact old → new text |
|---|---|---|---|---|
| — | — | — | None. All R1 fixes are RESOLVED with zero regressions, and all v1.1/v1.2 pins, LF sha16 hashes, T-18 status claims, and interface checks pass. | — |

## What would raise each score to the bar (if below it)
Both `SCORE_THM_M` (9.7 / 10) and `SCORE_COR_M1` (9.6 / 10) exceed the 8.5 bar with zero blocking findings and zero regressions. Thm M, Cor M1(i), and Cor M1(ii) are all DEFINITIVE-ready upon recording the CM1-R1 PASS and Manager approval in the final status line of §11 item 5.
