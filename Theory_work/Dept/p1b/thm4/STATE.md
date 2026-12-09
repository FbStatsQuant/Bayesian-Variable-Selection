# Pod 4 (Thm 4 `thm:smc`) · STATE

Branch `theory/p1b-thm4` from main 757c3eab. Charter: `Theory_work/Dept/p1b/BRIEF.md`.
- Manager: Opus 5.5 (CP, high).
- Edits only `Manuscript/jrssb_draft/appendix/A6_thm4.tex` and this folder. Never `Lean/`.

Inputs:
- signed `Theory_work/Dept/t4/THM4.md`;
- Lean statement frozen at 8b11d70b (CP1); the proof is still being formalised on origin/lean/thm4 (8e1d9766, 12 modules integrated, wave 3 running);
- the usage map says A6 uses no §A.1 item.

Consumers: A7_thm5.tex cites `app:thm4`, `A6:def-island`, `A6:lem1`(b,c), `lem2`(P2), `lem3`, `lem4`(a), `lem5`, `lem6`(a,c) and `lem12`, plus the paragraphs "The event of part 4", the measurability induction and the setting notation.

Commit rule: zero-Lean changes land after the manager's OK. Lean-impacting changes are PREPARED and held until `lean-thm4-original` is frozen and they have been checked against it.

## Staff
| seat | provider / model | task id |
|---|---|---|
| Lead (Fable) | claude-personal claude-fable-5-2 high | node:delegated-task:command%3Amcp%3A6947f409-4810-4e56-9bc3-51889cbf8903%3Adelegate-task%3A024961e7-50fb-4f49-9a4c-e43d15dc5738 |
| Astra A (scout) | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3A6947f409-4810-4e56-9bc3-51889cbf8903%3Adelegate-task%3A5019111d-2d05-48e9-b056-12e5bb2d7f9c |
| Astra B (Lean map) | codex gpt-6.2-astra high | node:delegated-task:command%3Amcp%3A6947f409-4810-4e56-9bc3-51889cbf8903%3Adelegate-task%3A14af23c8-7d0a-45c8-91fb-37ef87a673e9 |

## Log
- 2026-12-09 17:06 CT: branch created and pushed. Tools `tools/build.sh` and `tools/lockcheck.sh` (base = merge-base with origin/main).
- 17:1x: wave 1 (planning) launched: Fable lead (`plan/FABLE_THM4.md`), Astra A independent scout (`plan/ASTRA_THM4_SCOUT.md`), Astra B Lean↔paper map (`plan/LEAN_MAP.md`).

## Step status
1. PLAN: in progress
2. Write: —
3. Non-author review: —
4. Hand-off memo: —
5. Delivery: —

## Hard clocks
- Astra stops about 06:34 CT 2026-12-10. Commit and push ALL Astra work in 06:10–06:25 CT.
- After that, gating reviews go to a non-author Fable CP.
