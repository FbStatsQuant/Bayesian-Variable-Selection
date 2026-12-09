# Phase 1B Pod Status: Theorem 3 + Corollary 2 (`lean/p1b-thm3-cor2`)

- **Updated:** 2026-12-09 evening CT (lead thread continued on Claude after the first lead hit its quota)
- **Branch:** `lean/p1b-thm3-cor2`; base `daa0cf7fb7527a1c95b4cdbdad5af7079e081fd9` (`main`, 18 verified mains).
- **SCOPE (HQ cut, 2026-12-09): B3 ONLY.** B1 dropped (no `ThmM/PartI`, `PostP` work, no verdict). B2 zero-Lean
  (no optional simplification). Paper reference: Theory FINAL commit B `a95c7515` on `theory/p1b-thm3-cor2`.
- **Locks:** `ThmM/*` untouched; `Cor2/Statement.lean`, `Cor2/Proof.lean` untouched (empty diff vs
  `lean-thm3-original` / `lean-cor2-original`). Only file changed: `Lean/SmcBvs/Cor2/LemmaR.lean`.
- **Nothing deleted, moved or re-signed.** `hpm_mpm_of_outerExpLE` keeps its type (header l.427-435 unchanged).

## Tracker
| Item | Scope | Status | Commit / Task |
|---|---|---|---|
| `W0` | Setup, locks, baseline ledger | Done | `a9e014e34` |
| `B3` v1 | body via `TS.outer_markov` (-9 lines) | Superseded by v2 | `8ae2ade37` |
| `B3` v2 | body via `TS.PD.markov_real` on `h.outerExpLE_comp n hE` (memo route; 39 -> 20 body lines, +1 explicit import already in the closure) | Authored; awaiting NOTS FINAL | this commit |
| `B2` | optional simplification | CANCELLED (scope cut); Astra task cancelled, nothing merged | - |
| `B1` | Thm 3(i) re-proof | DROPPED by HQ | - |
| `Gate` | NOTS `check.sh` FINAL on branch (= branch merged with main while main is `daa0cf7f`) | Pending | - |

## Notes
- No desktop single-file check: no local checkout holds the `Cor2G`/`ThmS` oleans that `LemmaR.lean` imports, so
  the compile check is the NOTS FINAL itself.
- `SmcBvs.ThmS.Proof` was already in `LemmaR`'s import closure (through `Cor2G.RefAndTransfer`); the explicit
  import only records the use of `TS.PD.markov_real`.
