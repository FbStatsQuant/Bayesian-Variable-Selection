# THM5 SORRY_LIST

State 2026-12-09 19:52 CT, `lean/thm5 @ a62adb884` (CP1 frozen at `4eb51d473`): **0**. All 17 mains proved; NOTS `check.sh` FINAL mode PASS in the warm job (44 MAINS, all `[propext, Classical.choice, Quot.sound]`).
Helper modules merged so far are sorry-free: `SelectionInput`, `ScoreInsert`, `AbstractTransfer`, `Design`, `Noise`,
`Measurable`, `MeasurableRun`, `Round`, `Scoring`, `FirstVisit`, `CertS0`, `NonVacuity` (witness truth; HQ requirement for FINAL), `ImproveBounds`, `CertC2`, `TransferT`, `OneIsland`, `LargeSample`, `Improve`.

| # | declaration (`Thm5/Proof.lean`) | proved by (module, owner) | state |
|---|---|---|---|
| 1 | `thm_bridge_T1` | `TransferT` (t2) + `AbstractTransfer` + `FirstVisit` + Thm 4 `Structure` | **DONE** |
| 2 | `thm_bridge_T2` | `TransferT` (t2) + `AbstractTransfer` + `FirstVisit` + Thm 4 `Structure` | **DONE** |
| 3 | `thm_bridge_T3` | `TransferT` (t2) + `AbstractTransfer` + `FirstVisit` + Thm 4 `Structure` | **DONE** |
| 4 | `thm_bridge_T4` | `Scoring` (a1) | **DONE** |
| 5 | `thm_bridge_T5` | `Scoring` (a1) | **DONE** |
| 6 | `thm_bridge_T_large` | `LargeSample` (z1) + `OneIsland` (c2) + `TransferT` | **DONE** |
| 7 | `thm_bridge_S0` | `CertS0` (z2a) | **DONE** |
| 8 | `thm_bridge_C1a` | `Scoring` (a1) | **DONE** |
| 9 | `thm_bridge_C2i` | `Improve` (d5: `T5.c2i_display`) + `CertC2.c2i_lists` | **DONE** |
| 10 | `thm_bridge_C2i_search` | `CertC2` (z2b) | **DONE** (body uses `(thm_bridge_C2i …).1`) |
| 11 | `thm_bridge_C2ii` | `CertC2` (z2b) | **DONE** (body uses `(thm_bridge_C2i …).1`) |
| 12 | `thm_bridge_guarded` | `CertS0` (z2a) | **DONE** |
| 13 | `cor_visit` | `LargeSample` (z1) + `OneIsland` (c2) | **DONE** |
| 14 | `rem_search` | `CertS0` (z2a) | **DONE** |
| 15 | `rem_search_P2` | `Scoring` (a1) | **DONE** |
| 16 | `thm_bridge_retained` | `Design` (`T5.const_column_prob`, d1) | **DONE** (`exact T5.const_column_prob …`) |
| 17 | `rem_search_SP` | `CertS0` (z2a) | **DONE** |

Inherited: none (Thm 4 is fully proved on this branch since the merge of `origin/lean/thm4 @ d42747274`).
