# THM5 SORRY_LIST

State 2026-12-09 18:46 CT, `lean/thm5` (CP1 frozen at `4eb51d473`): **12** (all in `Thm5/Proof.lean`, one per main).
Helper modules merged so far are sorry-free: `SelectionInput`, `ScoreInsert`, `AbstractTransfer`, `Design`, `Noise`,
`Measurable`, `MeasurableRun`, `Round`, `Scoring`, `FirstVisit`.

| # | declaration (`Thm5/Proof.lean`) | proved by (module, owner) | state |
|---|---|---|---|
| 1 | `thm_bridge_T1` | `TransferT` (T2; needs Thm 4 `Structure`) + `AbstractTransfer` (done) + `FirstVisit` | open |
| 2 | `thm_bridge_T2` | `TransferT` + `AbstractTransfer` (done) | open |
| 3 | `thm_bridge_T3` | `TransferT` + `AbstractTransfer` (done) + `FirstVisit` | open |
| 4 | `thm_bridge_T4` | `Scoring` (a1) | **DONE** |
| 5 | `thm_bridge_T5` | `Scoring` (a1) | **DONE** |
| 6 | `thm_bridge_T_large` | `LargeSample` (needs `OneIsland`, `Measurable`, `TransferT`) | open |
| 7 | `thm_bridge_S0` | `Certificate` (needs `Scoring`, `SelectionInput` (done)) | open |
| 8 | `thm_bridge_C1a` | `Scoring` (a1) | **DONE** |
| 9 | `thm_bridge_C2i` | `Improve` (needs `ImproveBounds` (d4, running), `Noise` (d3, running), `Design` (done), `ScoreInsert` (done)) | open |
| 10 | `thm_bridge_C2i_search` | `Certificate` (from 9) | open |
| 11 | `thm_bridge_C2ii` | `Certificate` (from 9, `Scoring`, `SelectionInput`) | open |
| 12 | `thm_bridge_guarded` | `Certificate` | open |
| 13 | `cor_visit` | `Visit` (needs `LargeSample`, `Scoring`) | open |
| 14 | `rem_search` | `Visit` (needs `Scoring`, `SelectionInput`) | open |
| 15 | `rem_search_P2` | `Scoring` (a1) | **DONE** |
| 16 | `thm_bridge_retained` | `Design` (`T5.const_column_prob`, d1) | **DONE** (`exact T5.const_column_prob …`) |
| 17 | `rem_search_SP` | `Visit`/`Scoring` (from 15) | open |

Inherited (not THM5's): 9 `sorry` in `Thm4/Proof.lean` (`lean/thm4 @ 8e1d9766e`); they leave this branch when Thm 4
merges to main and the manager orders the merge of `origin/main`.
