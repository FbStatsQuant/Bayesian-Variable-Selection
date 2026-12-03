# Proof Council CM1-R1 — OPUS (Opus 5.5, high)
Commit reviewed: e607d552
SCORE_THM_M:  9.3 / 10   (bar 8.5)
SCORE_COR_M1: 9.2 / 10   (bar 8.5)
DEFINITIVE-ready (Thm M / Cor M1(i) / Cor M1(ii)): yes / yes / yes
BLOCKING findings: 0      Regressions: 0

Scope read: `git diff 2b76d181 e607d552 -- Theory_work/Dept/wave2/M/` (PROOF.md, FIX_LOG.md, council/RESPONSE_R1.md), split into
`2b76d181→5a0890e4` (A), `5a0890e4→268c0355` and `268c0355→e607d552` (B); R1 findings and triage (`council/R1_*.md`,
`R1_TRIAGE.md`, `RESPONSE_R1.md`); upstream at `origin/dept/theory` (fetched; head `51b62e6d`, which contains `6d130fde`,
`a5349603` and `94b7ee11` as ancestors).

## Part (A): R1 fixes
| # | R1 item | RESOLVED / PARTIAL / NOT RESOLVED | Evidence (file:line) |
|---|---|---|---|
| A1 | SOL-1 (T-24 route) | RESOLVED | PROOF.md@e607d552 §9 T-24 row: "N/A on this route (A-2 not needed): Thm S is proved via the uniform route L-RAND@1.0 (U) … approved by the Manager"; §11 item 1 no longer carries the "awaits a Manager ruling" proviso (it now says "approved by the Manager"). This matches the Manager's S-4 wording, and Lead-S's own row (`wave2/S/PROOF.md`@6d130fde: "T-24 is N/A on this route"). |
| A2 | SOL-2 = NEON-2 (IG moments not G1) | RESOLVED | §6 Lean note (after Step 4): $E[v^r\mid S]=B_n^r\Gamma(\nu-r)/\Gamma(\nu)$ from the IG density and [P1] `lem:IGint`, with the mean and variance from the Gamma recurrence. I re-derived it: $\operatorname{Var}=B^2[(\nu-1)-(\nu-2)]/((\nu-1)^2(\nu-2))$, as displayed. Valid for $\nu>2$. §10 row §6 separates G1(a), G1(c), `lem:IGint` and P4. (See OPUS-CM1-1 for a leftover in a third place, which is not a fix location.) |
| A3 | SOL-2 = NEON-1 (P6 in O-form) | RESOLVED | §4 Lean note after "Why raw uncentred $Z$": the O-form applied to $\pm W_j$ gives (4.1) with a pathwise $C(\omega)$. Then the constant of (7.1) and $C_1$ of (7.2) become pathwise and $C_2$ is unchanged, which is correct ($C_2=8/(1-\rho^2_{\mathcal C})$ does not involve $V$). The note says §7 needs only $O(\log\log n)$ against $\tfrac d2\log(n+1)$, which is correct. §10 Lemma L row and §0a LIL cell agree. |
| A4 | SOL-3 (registry rows 11 vs 483) | RESOLVED | §0a L-SCORE(1) status cell: row 483 is the package (PROVED-LOCKED, SAME-FAMILY-ONLY); row 11 is PROVED-CHECKED for T03♯ only; the consumed P1 steps are attributed to LC-A VERIFIED. |
| A5 | OPUS-1 (L-POST draft) | RESOLVED | §0a L-POST row: "C-PACK SL0 (iii) at $q=\tfrac12$ and (iv) … primary, checked), restated as L-POST@1.0 item 2"; §7 Step 3: "SL0 (iii) at $q=\tfrac12$ and (iv) (restated as L-POST@1.0 item 2)"; §11 item 3 CLOSED with the pin `6d130fde` / `84debdd57b010baa`, which I verified (see B1). |
| A6 | OPUS-3 ($P^*$ vs candidate law) | RESOLVED | §8.1 R-M1(d): "each sampling event in those conclusions has the form $\{D_n^{\mathcal C}\in B\}$, and its $P^*$-probability is its probability under the law of the candidate data". Astra's "sampling event" wording is right: the inner event $d_H>\epsilon$ is a posterior event, and the $P^*$-event is about the posterior functional. |
| A7 | NEON-3 (`lem:spec`(a)) | RESOLVED | §0a L-SCORE(1) row now quotes "(a) $Q=Y^\top(I-\mathsf M)Y$", which matches [P1] l.93. |
| A8 | Housekeeping H1–H3, status words | RESOLVED | H1: the §8.3 header records both confirmations (Lead-S `5da5aea7`, Lead-D `9077fbea`). The (I-3) onset $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$ matches `wave2/D/PROOF.md`@9077fbea l.163–165 (verified by `git show`). H2: L-HELL@0.1 sha16 `d95b488724553c31` at `9077fbea` verified, and since superseded by the @1.0 pin (B1). H3: §5 after (5.2), "$\pi(S)\le c_k(n+1)^{k/2}(1+\eta_S/2)^{-n/2}$ for $n\ge N_S(\omega)$" is exactly (5.2) exponentiated, with no rate claimed. Status words: v1.0's "Thm M DEFINITIVE" is replaced in v1.2 by the owner-rule form (B2). The T-18 row is consistent with the header. |

No regression from the R1 fixes. I re-read every touched proof sentence (§4 note, §5 sentence, §6 note, R-M1(d), (I-3)). None changes a mathematical step, a constant used in the proof, or a hypothesis.

## Part (B): findings
**B1 Pins (all verified, LF sha16 via the brief's command).**

| Cited | Rev | Claimed | Computed |
|---|---|---|---|
| `shared/L-HELL.md` | `94b7ee11` (also `6d130fde`, `a5349603`, origin head) | `d37295316eda3ac8` | `d37295316eda3ac8` ✓ |
| `shared/L-HELL.md` | `9077fbea` | `d95b488724553c31` | ✓. The diff to `94b7ee11` touches only header lines 3 and 5 (status, "Cite as @1.0"); §3–§4 unchanged ✓ |
| `shared/L-POST.md` | `6d130fde` (= origin head) | `84debdd57b010baa` | ✓. The diff from `5da5aea7` touches only the status line; statement and proof are unchanged ✓. At `21ef5022` the sha is `ae4e89f0b5377bb3` (the v1.1 pin) ✓ |
| `shared/L-RAND.md` | `6d130fde` (= origin head) | `2fb3d467b737ad84` | ✓. The diff from `21ef5022` touches only the status line ✓ |
| `S/PROOF.md` | `6d130fde` (= origin head) | `80521319268a46b0` | ✓. v1.1 pin `794252a1bc40557d` at `21ef5022` ✓. The diff `21ef5022→6d130fde` changes the header, the consumes table, one sentence before Consumes, Step 6 (inserted after old l.170), and §6–§8. The locked statement block and Steps 0–5 are unchanged ✓ |
| `D/PROOF.md` | `a5349603` (= origin head) | `d69d0076e30fa2c9` | ✓. The diff from `94b7ee11` (`7d38229a78c76178`, v1.1 pin ✓) is the removed duplicate sentence plus the check-record line at l.478 ✓ |
| T-24, §11 items 1, 3, 4 | — | same pins | consistent with the rows above ✓ |

**B2 Status words (T-18).** Thm S is DEFINITIVE: `S/PROOF.md`@6d130fde l.277, "Final status line (result of N7-R2): DEFINITIVE … Manager's approval: PASS". Thm D is DEFINITIVE: the header "DEFINITIVE v1.0" plus the check-record line l.478 (D-R2 with one blocker fixed, D-R3 with 0 blocking, Manager PASS). The PROOF.md §0a Thm D cell summarises this accurately. The form "PROMISING until … the final status line of §11 (item 5), DEFINITIVE thereafter" matches Lead-S's accepted form. I checked every status sentence for truth both before and after a PASS: the header items (1)–(4), §0a rows, T-18, and §11 items 1, 3, 4. All are true in both states. The only state-dependent sentence is the final status line (l.483), as required. The check coverage by commit is accurate: LC_sol was on v0.1 `ed269180` (LC_sol.md l.1); R1 was on `2b76d181`; (A) is `2b76d181→5a0890e4`; (B) is `5a0890e4→268c0355→e607d552`, with no proof step changed. The cap is right: Cor M1(i) rests only on Thm D, and Cor M1(ii) only on Thm S, so both become DEFINITIVE with them once CM1-R1 passes.

**B3 Interfaces.** Cor M1(ii) still consumes the [LS] (math) conclusions of Thm S(a), (b) with note-5 thresholds. Thm S's statement block and Steps 0–5 are byte-identical to the confirmed `21ef5022` text, and Step 6 (note (7)) is explicitly not consumed (§0a Thm S row, §10 Cor M1 row). (I-1)–(I-3) are therefore unchanged. Cor M1 does not use [LS] Cor M1 note (2), and the file says so correctly. T-24 "N/A on this route; route = L-RAND(U)" is right. The §10 Cor M1 row is right.

**B4 No silent proof change.** `git diff 5a0890e4 e607d552` touches only the header, the §0a rows (L-HELL, L-POST, Thm D, Thm S), §9 T-18 and T-24, the §10 Cor M1 row, and §11 items 1, 3, 4, 5. §§1–8 are untouched. Confirmed.

| ID | Severity | Location (file:line or §) | Finding | Exact old → new text |
|---|---|---|---|---|
| OPUS-CM1-1 | NON-BLOCKING (optional, Lean annotation only) | PROOF.md §0a, L-SCORE(2) row, last cell | After the SOL-2 = NEON-2 fix, §6 and §10 attribute the IG conditional moments to `lem:IGint` and the Gamma recurrence, not G1. The L-SCORE(2) row still reads "(Lean tier 2, axiom G1)". That is correct for the Gaussian slab, but it also lists the IG conditional. The three places do not contradict each other on the mathematics; this is a pointer only. | old: `as above (Lean tier 2, axiom G1)` → new: `as above (Lean tier 2: the Gaussian conditional via axiom G1(c); the IG conditional via [P1] \`lem:IGint\`)`. Leave as is if the Manager prefers no further text edits. |

## What would raise each score to the bar (if below it)
Both scores are above the bar. Nothing is required. After the CM1-R1 PASS and the Manager's approval, the only edit is the final status
line of §11 item 5 (PENDING → DEFINITIVE with the reviewed head, scores and ruling). Thm M, Cor M1(i) and Cor M1(ii) are then
DEFINITIVE.
