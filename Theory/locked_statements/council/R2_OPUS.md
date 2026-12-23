# Plan Council R2 — OPUS (Claude Opus 5.5, high)
Commit reviewed: d9db9d92
SCORE_STATEMENTS: 8.7 / 10   (bar 8.5)
SCORE_PLAN:       8.6 / 10   (bar 8.0)
OPEN BLOCKING: 0

Scope: this round checks only my R1 findings OPUS-1 … OPUS-19 against `RESPONSE_R1.md` and
`git diff e75f67c5 d9db9d92 -- Theory_work/Dept/wave1_plan/`, and whether those fixes broke anything. Line numbers
refer to the files at d9db9d92.

## Fix verification
| R1 ID | Verdict | Evidence (file:line) | Remaining gap (if any) |
|---|---|---|---|
| OPUS-1 (BLOCKING) | FIXED | LOCKED_STATEMENTS.md:39–42 adds a threshold convention: thresholds may depend on n_c and on the n from which A7′(b) holds, never on the constants alone. :225–230 (Thm S note 5): K_ε depends on (ε, s, A, L, c_ψ, b̄, φ, C_β), and n_ε = max{n_{C_q+1}, n′_ε}; "T03♯ gives this per n" is deleted, and a per-n remark is allowed only if S-4alt is proved. :194–195 gives the n₀(M) dependence for Thm D. The same convention is in MASTER_PROOF_PLAN.md:76–77 (S-1 threshold) and TRANSCRIPTION_CHECKLIST T-26. | — |
| OPUS-2 (BLOCKING) | FIXED | MASTER_PROOF_PLAN.md:56. L-RAND is now verbatim from [W3P] item 6: ε ⫫ (X, θ*) with its conditional law, \|supp θ*\| = s₀ on 𝒜_n, regime R1 along the sequence, a common c > c₀, and O_P "by the diagonal tightness transfer" in place of "uniform". S-4 (:92–94) restates both hypotheses. | — |
| OPUS-3 | FIXED | LOCKED_STATEMENTS.md:97–100: "a **sufficient** threshold for this posterior, not a limit for all methods". The √(log p/n) part is minimax for polynomial p, the ½log n is the price of g = n, and the fixed-p caveat is added. | — |
| OPUS-4 | FIXED | LOCKED_STATEMENTS.md:243–250. The note now gives the true reason (A4–A5 on every fixed c, while the old floor covers c ≤ 5(A+1)(s₀+1)), corrects the window comparison (69.2 against 90), and adds the supplement remark. | See regression R-2: the remark copies an imprecision from my own R1 suggestion. |
| OPUS-5 | FIXED | LOCKED_STATEMENTS.md:92–93 (C_sel(s, A), "depends only on (s, A)"); :217 ("At s = 5, A = 2", no φ); TRANSCRIPTION_CHECKLIST T-14 ("C_sel only on (s, A)"). | — |
| OPUS-6 | FIXED | MASTER_PROOF_PLAN.md:92–99. S-4 is the primary L-RAND route for both (a) and (b), and the A-2 sentence now reads "keep … verbatim", with Π_repl spelled out. :100–106: S-4alt is optional. For (a) it states that there is no checked per-n source and requires a new KEY step S-4a with its own cross-family check. This matches the Manager's partial decline of NEON-11(1). | — |
| OPUS-7 | FIXED | MASTER_PROOF_PLAN.md:52: L-HELL cites `H.md` @ 1ca0d39c24eebd49, claims.tsv:491 PROVED-CHECKED, flags the stale [DIST] note, and drops the re-check. LOCKED_STATEMENTS.md:231–232: Prop LB is cited by claims.tsv:346. | — |
| OPUS-8 | FIXED | LOCKED_STATEMENTS.md:230–233: "when 1 ≤ s₀ < p and s₀ + 1 ≤ K", proof domain, and the s₀ = p / s₀ = K exclusion explained; T-27. | — |
| OPUS-9 | FIXED | LOCKED_STATEMENTS.md:140–141: A9′ now says only "fixed before the data are seen". :150–152 moves the data-split case to a remark with uniform constants (n_c included). Cor M1 :279 matches. | — |
| OPUS-10 | FIXED | LOCKED_STATEMENTS.md:65–68 (A4: ∃L ∀c ∃n_c ∀n ≥ n_c ∀t, w), :73–75 (A5: ∃c_ψ ∀c ∃n_c, nonempty T), :81 (A6: "There is a fixed b̄"). | — |
| OPUS-11 | FIXED | TRANSCRIPTION_CHECKLIST T-23: c = C_qM + 1 (Thm D) and C_q + 1 (Thm S), with the ceiling inequality. | — |
| OPUS-12 | FIXED | LOCKED_STATEMENTS.md:285–291: Cor M1(ii) is split into (a), under candidate A7′(a), and (b), adding candidate A7′(b), with C_β > C_sel(s_𝒞, A) and units of σ_𝒞. MASTER_PROOF_PLAN M-5 (:166–169) matches. | — |
| OPUS-13 | FIXED | (i) LOCKED_STATEMENTS.md:3 bar 8.5; (ii) :1 v0.4; (iii) :262 φ(y; ·, σ²); (iv) T-21 reworded; (v) :9 and :184 fix a₀ = b₀ = 0.01. | — |
| OPUS-14 | FIXED | MASTER_PROOF_PLAN.md:53: L-DES has n ≥ max{3, n_B(s, A, L)}, q′ = min(q, p) with the proviso, everything on one event, and q = q_n(M) for D, q_n(1) for S. | — |
| OPUS-15 | FIXED | LEAN_PLAN.md:55–59: P5 is removed. T.md Prop R is derived (Cantelli, Hoeffding, Sauer–Shelah), and the fallback axiom is exactly the T.md inequality, subject to council review. | — |
| OPUS-16 | FIXED | LEAN_PLAN.md:48 (G1(b) = (F4), the Gaussian quadratic-form MGF, consumers Lemma X / V(b)); :52 (P4 for real shape, consumers L-T03♯ and Thm M); :53 (P6 one-sided); :33 and MASTER_PROOF_PLAN.md:56 (L-RAND tier 2 in both). | — |
| OPUS-17 | FIXED | LEAN_PLAN.md:71–73 (acceptance item 5: axiom ↔ citation fidelity review, initial list included, plus a non-vacuity smoke test); :74–77 (item 6, top-level discharge) goes further than asked. | — |
| OPUS-18 | FIXED | MASTER_PROOF_PLAN.md:29 (Lead-M: 3–4 days, risk low–medium, 4–7 person-days) and :171–172 (the risks name the four care points). | — |
| OPUS-19 | FIXED | TRANSCRIPTION_CHECKLIST T-25 (label crosswalk), T-26 (n_c), T-27 (Prop LB), T-28 (one null set), T-29 (Cor M1 units), T-31 (data-free b). (a)–(f) are all covered, plus T-30, T-32, T-33. | — |

## Regressions introduced by the fixes (if any)
Neither item is blocking, and neither changes a theorem statement.
- **R-2 (minor; it follows my own R1 wording).** LOCKED_STATEMENTS.md:248–250, the Cor S1 supplement remark, says
  "for every (s₀, A) except s₀ = A = 1". A is real (A ≥ 1), and C_q is computed with s, not s₀. With s = s₀ = 1, the
  condition ⌈C_q log n⌉ ≤ 10(A+1)log n reduces to 2(A+6)/log 2 ≤ 10(A+1), i.e. A ≥ 1.028. So it also fails for
  1 < A < 1.028, and it can fail whenever s > s₀. Suggested wording: "whenever C_q + 1/log n ≤ 5(A+1)(s₀+1) (with C_q
  computed at s); for example, for all s = s₀ ≥ 2, and for s = s₀ = 1 when A ≥ 1.03". This sits in a supplement remark
  that the theorem does not use.
- **R-1 (minor wording conflict).** The SOL-9 fix at LOCKED_STATEMENTS.md:36–37 says "The engine does run with a single
  retained column; that case is outside the proof domain". The unchanged A8 rationale at :136 still says "With
  \|𝒞\| = 1 the coded posterior is undefined". Make :136 read "With \|𝒞\| = 1 the data set is outside the proof domain
  (§0)".

## NON-BLOCKING NOTES (new points; outside the verdict)
- None that affect the verdict. One observation: T-14 still lists a₀, b₀ among the dependencies of c_H and M₀. That is
  harmless now that they are fixed at 0.01 (LOCKED_STATEMENTS.md:9), but T-14 could say "(a₀ = b₀ = 0.01 fixed)" to
  match Thm D at :184.
