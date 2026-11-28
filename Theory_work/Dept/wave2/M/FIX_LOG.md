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
