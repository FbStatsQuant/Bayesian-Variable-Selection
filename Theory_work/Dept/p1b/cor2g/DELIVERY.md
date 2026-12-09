# Pod 1 (Corollary 2G), Phase 1B: delivery (paper side)

Branch `theory/p1b-cor2g` from main `aedc6e2a`. HQ merges. Lean side: the Lean P1B-COR2G pod (`lean/p1b-cor2g`) owns all
`Lean/` changes and the verifier verdict; this pod touched no `Lean/` file.

## 1. Commits (paper)

| | Commit(s) | Content | Lean impact |
|---|---|---|---|
| **1** zero-Lean | `b38933d3` + fix `dec0a492` | P1 consolidated thresholds; P2 shared-tool citations; P3 (FJ) density via Bobkov–Chistyakov (2014) Cor 2; P4 generic constants (FG) Steps 2–5; P5 remark-unit proofs; P6 fixes; `refs.bib` +1 entry | none |
| **2** Part I route | `d4a8c039` | R1 one superset lemma at exact power 1/ϰ, weak floor (`A4:lemSup`); R2 underfitting via the population floor (`A4:lemU`); R3 one full-block score event (P(E_t^c) ≤ 7e^{-t}); n_II 17 → 5 conditions; one common K_ε | Part I rewrite (Lean note v5) |
| **3** tightening | `133f4bb1` + fix `877ee3ee` | review fixes, compression-scout items, merged SC proofs and selection assembly; no statement or labelled display changed | none |

Fallback if commit 1 must land without commit 2: apply `C1_PART1_FIXES.patch` (the 4 non-blocking Part I review fixes,
`git apply --check` clean on `b38933d3`, builds clean). Branch history also contains pod-note commits and two
intermediate commits (`8266157e`, `4af78b45`) where a WIP of `A4_cor2g_part2.tex` was swept in and then backed out
`89c2…`/next commit (net zero at every commit-1/2/3 boundary; history not rewritten because SHAs are cited by the Lean pod).

## 2. Size

| | Base | Commit 1 | Commit 2 | Commit 3 (final) |
|---|---:|---:|---:|---:|
| Paper (pages) | 190 | 189 | 188 | **187** |
| §A.5 (pages) | 22.33 | — | 19.96 | **≈19.1** |
| Proof source lines (part1 + part2) | 811 + 512 = 1,323 | 1,216 | 1,157 | **706 + 427 = 1,133** |

Plan estimate was −4.7 pp (range −3.8 to −5.6); delivered **≈ −3.2 pp**. Shortfall: the superset lemma and Lemma 2.2
grew §2.3–§2.4 (+~50 lines) while §3 fell 266 → ~150; the largest compression-scout cuts (90–129 lines estimated)
would have changed statements that the Lean note (Part I) or the frozen Part II Lean cite, so only 26 lines were taken.
Lean (estimate in the note, not ours to measure): ~1,700–2,400 new + ~1,200–1,600 relocated lines in Part I; Part II 0.

## 3. Invariant checks (final tree `877ee3ee`)
- `lock_check.sh` PASS: nothing outside the two proof files and this folder changed except `refs.bib` (additions only:
  `BobkovChistyakov2014`); printed constants 193.9 / 240 / 4.7×10^3 present; 10 removed internal labels, none referenced.
- `stmt_check.py d4a8c039`: no lemma/proposition statement or labelled display changed by commit 3 except the
  intermediate lines of (A4.1) moved to prose (final bound, label, tag kept).
- Clean build `build_check.sh`: 0 errors, 0 undefined refs/cites, 0 multiply-defined, 0 BibTeX warnings, 187 pp
  (destination warnings equation.A.29/49/53 pre-exist at base).
- **Teschl2014 is now uncited in the paper** (its `.bib` entry is kept; the Writing Dept can prune it).
- Internal constants whose value/derivation changed (statement-free): K_ε (one common witness, no c_w); n_I, n_II and
  internal sequences; C_p^FJ = 4√2 e M_3 in the paper (Lean keeps its own derivation); (FG) generic constants.

## 4. Review record (all non-author; Astra 6.2 high unless noted)

| Object | Review | Verdict |
|---|---|---|
| Route R1–R3 sketch (pre-draft) | `PRECHECK_R1R2R3.md` | R1, R3 sound-with-fixes; R2 sound |
| Bobkov–Chistyakov citation | `CITE_BC2014.md` (verbatim source check) | USABLE |
| Commit 1 Part I | `REVIEW_C1_PART1.md` | PASS-WITH-FIXES (4 non-blocking; folded into commit 2; fallback patch) |
| Commit 1 Part II | `REVIEW_C1_PART2.md` | PASS (3 clarity edits applied, `dec0a492`) |
| R1–R3 draft units | `REVIEW_C2_LINECHECK.md` | PASS-WITH-FIXES (5 non-blocking, applied) |
| Commit 2 integrated | `REVIEW_C2_FINAL.md` | PASS-WITH-FIXES, 0 blocking (applied in commit 3) |
| Commit 3 | `REVIEW_C3.md` | PASS-WITH-FIXES (2 non-blocking, applied `877ee3ee`) |
| Lean note v1 / v3 / v4 | `REVIEW_LEAN_SKETCH{,_V3,_V4}.md` | revise / not ready / not ready |
| Lean note v5 (freeze) | `REVIEW_LEAN_SKETCH_V5.md` | **READY-WITH-NOTES** (sent for relay) |

Authors: lead theorist Fable 5.2 CP (plan, commit 2, Lean note); Astra writers (commit 1); Opus 5.5 CT (commit 3).

## 5. Step map and hand-off
- Old → new map of main steps: `STEP_MAP.md`. Lean-delta and Lean-ready statements: `LEAN_SKETCH_PART1.md` v5
  (`17d0720a`). Hand-off memo: `HANDOFF.md`. Plan: `PLAN.md`. Options declined or deferred: O1, O2 (Phase 2), O3 → Pod 2,
  O4, O5 declined.

## 6. Pending (not this pod's)
Lean re-verification by the Lean P1B-COR2G pod (Track B's first elaboration check of the `RowSetting` encoding is
the first open point). The Lean diff, line count and verifier verdict complete this delivery when they land.
