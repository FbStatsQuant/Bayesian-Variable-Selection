# THM5 SORRY_LIST

State 2026-12-09 19:35 CT, `lean/thm5` (CP1 frozen at `4eb51d473`): **3** (`thm_bridge_T_large`, `thm_bridge_C2i`, `cor_visit`) (all in `Thm5/Proof.lean`, one per main).
Helper modules merged so far are sorry-free: `SelectionInput`, `ScoreInsert`, `AbstractTransfer`, `Design`, `Noise`,
`Measurable`, `MeasurableRun`, `Round`, `Scoring`, `FirstVisit`, `CertS0`, `NonVacuity` (witness truth; HQ requirement for FINAL), `ImproveBounds`, `CertC2`, `TransferT`.

| # | declaration (`Thm5/Proof.lean`) | proved by (module, owner) | state |
|---|---|---|---|
| 1 | `thm_bridge_T1` | `TransferT` (t2) + `AbstractTransfer` + `FirstVisit` + Thm 4 `Structure` | **DONE** |
| 2 | `thm_bridge_T2` | `TransferT` (t2) + `AbstractTransfer` + `FirstVisit` + Thm 4 `Structure` | **DONE** |
| 3 | `thm_bridge_T3` | `TransferT` (t2) + `AbstractTransfer` + `FirstVisit` + Thm 4 `Structure` | **DONE** |
| 4 | `thm_bridge_T4` | `Scoring` (a1) | **DONE** |
| 5 | `thm_bridge_T5` | `Scoring` (a1) | **DONE** |
| 6 | `thm_bridge_T_large` | `LargeSample` (z1, running) + `OneIsland` (c2, running) | open |
| 7 | `thm_bridge_S0` | `CertS0` (z2a) | **DONE** |
| 8 | `thm_bridge_C1a` | `Scoring` (a1) | **DONE** |
| 9 | `thm_bridge_C2i` | `Improve` (d5, running: `T5.c2i_display`) + `CertC2.c2i_lists` (done) | open |
| 10 | `thm_bridge_C2i_search` | `CertC2` (z2b) | **DONE modulo #9** (body uses `(thm_bridge_C2i …).1`) |
| 11 | `thm_bridge_C2ii` | `CertC2` (z2b) | **DONE modulo #9** (body uses `(thm_bridge_C2i …).1`) |
| 12 | `thm_bridge_guarded` | `CertS0` (z2a) | **DONE** |
| 13 | `cor_visit` | `LargeSample` (z1, running) + `OneIsland` (c2, running) | open |
| 14 | `rem_search` | `CertS0` (z2a) | **DONE** |
| 15 | `rem_search_P2` | `Scoring` (a1) | **DONE** |
| 16 | `thm_bridge_retained` | `Design` (`T5.const_column_prob`, d1) | **DONE** (`exact T5.const_column_prob …`) |
| 17 | `rem_search_SP` | `CertS0` (z2a) | **DONE** |

Inherited (not THM5's): 9 `sorry` in `Thm4/Proof.lean` (`lean/thm4 @ 8e1d9766e`); they leave this branch when Thm 4
merges to main and the manager orders the merge of `origin/main`.
