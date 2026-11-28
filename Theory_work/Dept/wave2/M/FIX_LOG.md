# Lead-M fix log (who wrote each fix, who agreed)

Team: Lead-M (Opus 5.5) + dedicated Fable 5.2 (math/statement wording) + dedicated Astra 6.2 (interfaces/checks).
Rule: Fable/Astra own fix text; each of the three cross-checks the other two; Fable/Astra text wins over Lead-M's.

| Round | Finding | Fix (location) | Drafted by | Cross-checked / agreed by | Commit |
|---|---|---|---|---|---|
| R0 (pre-council) | ASTRA-P0 MAJOR / Sol LC §6 Step 3: empty model $S=T=\emptyset$ not covered by the eigenvalue/trace bound | §6 Step 3 opening sentence (empty-model branch); T-4 row | Astra (text); Sol LC same finding | Lead-M; Sol LC (independent, same fix) | v0.2 |
| R0 | ASTRA-P0 MINOR F2(c) quantifier ("fixed sequence" → same path, conformable) | §3.2 F2(c) | Astra | Lead-M; Sol LC F2(c) VERIFIED with the same reading | v0.2 |
| R0 | ASTRA-P0 MINOR F2 note (3) outputs implicit ($G_S/n\to R_S$, F1 bounds, plug-in intercept) | §3.2 note (3) | Astra | Lead-M; Sol LC F2(b) states the same consequences | v0.2 |
| R0 | ASTRA-P0 / Sol LC: "sample" vs "population" correlation in F2(a) proof | §3.2 proof of (a) | Sol LC wording (Astra same point) | Lead-M | v0.2 |
| R0 | ASTRA-P0 / Sol LC: §0a citation line spans and whole-file hashes (L-SCORE(1),(2), prior, L-HELL, L-POST incl. registry-SHA vs file-hash distinction) | §0a table | Astra (spans, hashes); Sol LC (l.173–179, l.178, l.181 coordinates) — merged | Lead-M checked against P1 l.40–52, l.170–183 and H.md l.30–40 | v0.2 |
| R0 | ASTRA-P0 MINOR (I-3) constants vs onsets; $M$-dependence of $n_0(M)$, $n\ge3$, $\sqrt n/\log n\ge M$ | §8.3 (I-3); §8.2(i); T-26 | Astra | Lead-M | v0.2 |
| R0 | ASTRA-P0 MINOR $\varphi^2$ is the candidate A7′(a) floor; PIP consequence | §8.2(ii)(a) | Astra | Lead-M | v0.2 |
| R0 | ASTRA-P0 MINOR all-retained event vs [LS] §0 proof domain; I-2 "raw number of columns" | §1; §8.3 (I-2) | Astra | Lead-M | v0.2 |
| R0 | ASTRA-P0 MINOR T-2, T-15 evidence wording | §9 | Astra | Lead-M | v0.2 |
| R0 | ASTRA-P0 MINOR §0 missing verbatim Cor M1 parenthetical (SOL-3) | §0 | Astra (LOCK wording) | Lead-M checked against [LS] Cor M1 | v0.2 |
| R0 | ASTRA-P0 NIT T-31, T-33 evidence cells | §9 | Astra | Lead-M | v0.2 |
| R0 | Sol LC §4: zero-variance coordinate of $W$ | §4 proof of Lemma L | Sol LC | Lead-M; Astra P0 (same remark, "coverage" para) | v0.2 |
| R0 | Sol LC §5: "would reverse the inequality" wording imprecise | §5 parenthetical | Sol LC | Lead-M | v0.2 |
| R0 | Sol LC §6 Step 4: indices, not only $N'$, may depend on $\epsilon$ | §6 Step 4 | Sol LC | Lead-M | v0.2 |
| R0 | Lead-S interface reply: (I-1)–(I-3) confirmed; L-POST@1.0 published | §0a L-POST row, §7 Step 3 cite, §8.3 header, §11 items 1, 3 | Lead-M (citation update only) | Lead-S (source of the confirmation, `5da5aea7`) | v0.2 |
| R0 | FABLE-P0 FB-1 MINOR: L-HELL registered for $f^*$; instance $f_0$ only asserted in §0a | §6 Step 1: four-line derivation of the $f_0$ bound (H.2–H.4) | Fable | Lead-M (re-derived affinity $A$, $1-A\le(v/\sigma^2-1)^2$, $1-B\le\Delta^2/(4\sigma^2)$) | v0.3 |
| R0 | FABLE-P0 FB-2 MINOR: (7.2) starting index $N''_S(\omega)$ | §7 Step 2 (two edits) | Fable | Lead-M; consistent with Sol LC §7 Step 2 ("replace by its nonnegative upper bound and then use the floor") | v0.3 |
| R0 | FABLE-P0 FB-3 MINOR: "exponential decay" read as a rate | §5 last sentence (pathwise, no rate) | Fable | Lead-M | v0.3 |
| R0 | FABLE-P0 FB-4 MINOR: version line vs log | header → v0.3; Fable rows added here | Fable | Lead-M | v0.3 |
| R0 | FABLE-P0 FB-5 NIT: in-domain data sets with $p_{\rm ret}<k$ or $n<2k$ | §1 last paragraph | Fable | Lead-M; Astra P0 all-retained fix (consistent) | v0.3 |
| R0 | FABLE-P0 FB-6 NIT: one-sided LIL axiom; $N_1\ge3$ | §0a LIL row; §4 statement and proof | Fable | Lead-M; Sol LC §4 (consistent) | v0.3 |
| R0 | FABLE-P0 FB-7 NIT: invertibility remark attached to explicit projector | §7 Step 1 | Fable | Lead-M | v0.3 |
| R0 | FABLE-P0 FB-8 NIT: uniqueness of the law $f_0$ (not only the parameter) | Lemma M0(e) | Fable | Lead-M | v0.3 |
| R0 | FABLE-P0 FB-9 NIT: attributions ($\Pi(\cdot\mid D_n^{\mathcal C})$ defined in Thm M; $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$ needs A1) | §8.1 proof (d), (e) | Fable | Lead-M checked [LS] Thm M closing paragraph and A9′ remark | v0.3 |
| R0 | FABLE-P0 FB-10 NIT: quantifier of candidate A7′(a) | §8.2(ii)(a) | Fable | Lead-M | v0.3 |
| R0 | FABLE-P0 FB-11 NIT: aliases [P1], [W3P]; $P=P^*$ | header aliases line; §1 | Fable (Lead-M added the [MPP] pin identity: LF sha16 equal) | Lead-M | v0.3 |
| R0 | FABLE-P0 FB-12 NIT: letter $k$ in L-SCORE(1) row | §0a | Fable | Lead-M | v0.3 |
| R0 | FABLE-P0 note: "No other result is used" — list elementary facts | §0a closing paragraph | Fable (list) | Lead-M | v0.3 |
| R0 | Cross-check of Astra + Sol R0 fixes | all v0.2 rows above | — | Fable: agrees with every v0.2 fix (ADV_FABLE_P0 §0a) | v0.3 |
| R1 | SOL-1 (T-24; S-4 ruling) | §9 T-24 "N/A on this route (A-2 not needed)"; §11 item 1 proviso dropped | Manager wording; Lead-M (D1, D8b) | Astra, Fable AGREE | v1.0 |
| R1 | SOL-2 = NEON-2 (IG moments vs G1) | §6 Lean note; §10 §6 row | Astra | Fable AGREE; Lead-M | v1.0 |
| R1 | SOL-2 = NEON-1 (P6 O-form) | §4 Lean note; §10 Lemma L row; §0a LIL cell | Fable (owner) | Astra AGREE (settle); Lead-M | v1.0 |
| R1 | SOL-3 (registry rows 11/483) | §0a L-SCORE(1) status cell | Lead-M | Astra, Fable AGREE | v1.0 |
| R1 | OPUS-1 (L-POST draft dependency) | §0a L-POST row; §7 Step 3; §11 item 3 | Lead-M | Astra, Fable AGREE | v1.0 |
| R1 | OPUS-3 (P* vs candidate law) | §8.1 R-M1(d) | Fable (owner); Astra "sampling event" | Astra (settle), Lead-M | v1.0 |
| R1 | NEON-3 (`lem:spec`(a)) | §0a L-SCORE(1) row | Lead-M | Astra, Fable AGREE | v1.0 |
| R1 | OPUS-2 | DECLINED (Manager) | — | — | — |
| R1 housekeeping | Lead-D (I-1)–(I-3) confirmation | §8.3, (I-3) onset, §11 item 1, §0a Thm D/S cells | Lead-M; edits 2–3 Fable; Lead-S cell Astra | Astra (owner, settle); Fable | v1.0 |
| R1 housekeeping | L-HELL@0.1 citation | §0a L-HELL row | Lead-M | Astra (re-hashed), Fable AGREE | v1.0 |
| R1 housekeeping | FB-3 wording (Astra objection) | §5 after (5.2) | Fable (owner; Astra first sentence) | Astra AGREE (settle); Lead-M | v1.0 |
| R1 housekeeping | T-18 status words; §11 item 4 | header; §9 T-18; §11 | Lead-M | per Manager ruling | v1.0 |
| Pin update | Lead-S and Lead-D delivered (Manager R1 ruling: one pin commit) | header (v1.1, status split Cor M1(i) DEFINITIVE / (ii) PROMISING); §0a Thm D, Thm S, L-HELL@1.0, L-POST rows; §9 T-18; §11 items 1, 3, 4 | Lead-M (pins and hashes re-computed from `dept/theory` 94b7ee11) | Lead-S, Lead-D (final interface messages); no proof text changed | v1.1 |
| CM1 (v1.2) | Thm S DEFINITIVE at `6d130fde` (Lead-S); Thm D D-R3 PASS at `a5349603` (Lead-D); owner's rule: status per final status line | header (v1.2; status + check coverage by commit, E1–E2); §0a L-POST, Thm S and Thm D rows (E3, E4, E4b); §9 T-18, T-24 (E5, E6); §10 Cor M1 row (N1); §11 items 1, 3, 4, 5 (E7–E10); `council/RESPONSE_R1.md` addendum (E12) | Lead-M (E1, E3, E5, E6, E8, E10 bullets); Fable (E2, E4, E7, E9, E10 first paragraph, N1); Astra (E4b; council phrases in E2/E4; the L-RAND clause of E4 (settle); Thm D sentence in E9; E12 second sentence) | Astra and Fable, each on the other's and on Lead-M's text (`.rc_tmp/leadM/CM1_XCHK_*.md`, settle `CM1_SETTLE_ASTRA.md`); all hashes re-computed by all three | v1.2 |
| CM1-R1 | Council result: PASS (Manager ruling 2026-11-28); OPUS-CM1-1 DECLINED (Manager; nitpick in an unchanged cell) | §11 item 5 final status line only (PENDING → DEFINITIVE) | Lead-M (form agreed with Fable and Astra in E10) | per Manager ruling | v1.2 |
