# Phase 1B Pod Status: Theorem 3 + Corollary 2 (`lean/p1b-thm3-cor2`)

- **Updated:** 2026-12-09 16:48 CT
- **Branch:** `lean/p1b-thm3-cor2`
- **Base commit:** `daa0cf7fb7527a1c95b4cdbdad5af7079e081fd9` (`main`, 18 verified mains)
- **Statement & Header Locks:** Verified byte-identical to `lean-thm3-original` and `lean-cor2-original`; `ThmM/Proof.lean` `thm_mis` header sha256 `f327c3b7948092c49ad7a0592cf7accceb54da6a27c53f871ea1b80cc9b11bca` (26 lines, 1586 bytes).
- **Cross-branch Consumer Scan:** Clean (`origin/main`, `origin/lean/thm4`, `origin/lean/cor3`, `origin/lean/p1b-cor2g`, `origin/lean/p1b-thm12` — only `origin/lean/cor3` imports `Cor2.NonVacuity`, `Cor2.Statement`, `ThmM.Statement`).
- **B1 Verdict:** Conditional GO sent to Manager (`t3_thread_send` delivered; awaiting GO/NO-GO decision and `p1b-thm12` coordination on `Dist/LemmaX/CondLaw.lean`).
- **NOTS queue (`smclean-p1bt3c2-*`):** None submitted yet (lowest-priority pod; idle slots only).

## Wave Tracker
| Wave | Scope | Target File(s) | Owner / Model | Status | Commit / Task |
|---|---|---|---|---|---|
| `W0` | Setup, locks, baseline ledger | `Lean/tasks/P1B_THM3_COR2/*` | Lead | Done | `a9e014e34` |
| `B3` | Cor 2(ii)(b) Markov at 1/2 | `Lean/SmcBvs/Cor2/LemmaR.lean` | Lead | Authored (awaiting NOTS) | `8ae2ade37` |
| `B2` | Thm 3(ii),(iii) log-odds simplification | `Lean/SmcBvs/ThmM/{ScoreF1,PartII,PartIII}.lean` | Astra (`codex`/`gpt-6.2-astra`, high) | Running (`taskId`: `node:delegated-task:command%3Amcp%3A527cc8a7-4352-45c9-af25-7cee922aba8e%3Adelegate-task%3Ap1b-thm3-cor2-b2-v1`) | — |
| `B1` | Thm 3(i) two-tail re-proof | `Lean/SmcBvs/ThmM/{PostP,PartI}.lean` | Held pending Manager GO | Held | — |
| `Gate` | Merge `main` + NOTS `check.sh` FINAL | Full library (18 mains) | Lead | Pending | — |

## Schedule & Reporting
- **Astra expiry:** ~2026-12-10 06:34 CT (mandatory flush 06:10–06:25 CT; zero Codex after).
- **Reporting:** Start note + B1 feasibility verdict after `W0` push; status every ~2 h; final report on `check.sh` FINAL pass; STOP issues immediately.
