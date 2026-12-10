# Phase 1B Pod Status: Theorem 3 + Corollary 2 (`lean/p1b-thm3-cor2`)

> **RESUME STATE (written 2026-12-09 ~18:25 CT for the in-place provider switch; no background pollers running).**
> 1. FINAL is DONE and PASSED: NOTS job 3168044 at `1cb1e52b` (details below). Nothing to resubmit.
> 2. ONLY open item: cleanup job **3168218** (`smclean-p1bt3c2-clean`, bc12u33n4) was still RUNNING at the last poll
>    (removing the 11G tree `/tmp/smclean-p1bt3c2-3167780` on slow /tmp). Check with
>    `ssh -J owls nots 'squeue -j 3168218 -h -o "%t %M"; cat /scratch/fb31/smc_lean/logs/p1bt3c2-clean-3168218.out'`:
>    the log must show `host bc12u33n4` and `removed: yes`.
>    **UPDATE 18:57 CT:** 3168218 hit its 45-min limit mid-`rm` (TIMEOUT, host bc12u33n4, tree still partly there).
>    Resubmitted with a 3 h limit as job **3168947** (same script, `--time=03:00:00`); log
>    `/scratch/fb31/smc_lean/logs/p1bt3c2-clean-3168947.out` must show `host bc12u33n4` and `removed: yes`.
> 3. Then send the manager the FINAL report (branch, FINAL SHA `1cb1e52b`, log path, ledger -18/-18, job record,
>    cleanup confirmation) and STOP. No tags. The final report has NOT been sent yet.

- **Updated:** 2026-12-09 18:20 CT. **STATE: FINAL PASS; pod STOPPED after the report** (no tags; the manager runs
  the fresh Fable verifier, HQ freezes).
- **SCOPE (HQ cut, 2026-12-09): B3 ONLY.** B1 dropped, B2 zero-Lean. Paper reference: Theory FINAL commit B
  `a95c7515` on `theory/p1b-thm3-cor2`.
- **FINAL SHA:** `1cb1e52b1438f3f02b6d99dfd84e998ca03906e4` = B3 (`2a161788c`) merged with main `8701b940`
  (main was still `8701b940` when the job ended). Later commits on the branch touch only
  `Lean/scripts/nots/p1bt3c2_*_job.sh` and this folder (empty diff under `Lean/SmcBvs`, `Lean/SmcBvs.lean`).
- **FINAL job:** NOTS `3168044` (`smclean-p1bt3c2-final`, bc12u31n4, 15 min 14 s), log
  `/scratch/fb31/smc_lean/logs/p1bt3c2-final3-3168044.out`, build log `...-check_build.log`:
  `SUMMARY final3 1cb1e52b... locks=PASS check=PASS extra=PASS`.
  - `check.sh` FINAL: build completed (9066 jobs); 0 `sorry` / `admit` / `native_decide` / `axiom`; all 18 mains on
    `[propext, Classical.choice, Quot.sound]`.
  - Locks (in the job): main is an ancestor; the only library/pin/gate file changed vs main is
    `Lean/SmcBvs/Cor2/LemmaR.lean`; `ThmM/` identical to `lean-thm3-original`; `Cor2/Statement.lean`,
    `Cor2/Proof.lean` identical to `lean-cor2-original`; `thm_mis` header sha256 `f327c3b7...`; signature text of
    `hpm_mpm_of_outerExpLE` identical to main.
  - Extra: `#check` of `CandGaussianResidual.hpm_mpm_of_outerExpLE` (type as before) and its axioms =
    `[propext, Classical.choice, Quot.sound]`.

## What changed
`CandGaussianResidual.hpm_mpm_of_outerExpLE` (`Cor2/LemmaR.lean`), body only: `TS.PD.markov_real` applied to
`h.outerExpLE_comp n hE` at 1/2 with the failure set of the statement; pointwise bound by `TS.hpm_mpm_of_half`
(memo `HANDOFF.md` (d) B3; paper: transfer the loss once, Markov at 1/2). Body 39 -> 20 lines; one explicit
`import SmcBvs.ThmS.Proof` (already in the closure through `Cor2G.RefAndTransfer`). Nothing deleted, moved or
re-signed (`measure_preimage_le_iidLaw` is kept; it is no longer used by this proof).

## Tracker
| Item | Status | Commit / job |
|---|---|---|
| `W0` setup, locks, baseline ledger | Done | `a9e014e34` |
| `B3` v1 (`TS.outer_markov`, -9) | Superseded | `8ae2ade37` |
| `B3` v2 (`TS.PD.markov_real`, -18) | **FINAL PASS** | `2a161788c`; FINAL at `1cb1e52b`, job 3168044 |
| `B2` optional simplification | Cancelled (scope cut); Astra task cancelled, nothing merged | - |
| `B1` Thm 3(i) re-proof | Dropped by HQ | - |

## NOTS job record
| Job | What | Outcome |
|---|---|---|
| 3167780 | FINAL, first submission (old script, bc12u33n4 = slow node-local /tmp) | locks PASS; build crawling (170-290 s per module); `scancel` after 36 min once 3168044 was building |
| 3168031 | FINAL resubmission from an unpatched script copy | cancelled by the lead while PENDING (never started; nothing on any /tmp) |
| 3168044 | FINAL (`final3`, patched script, slow nodes excluded) | **PASS**, staging dir removed |
| 3168218 | `smclean-p1bt3c2-clean` on bc12u33n4: remove `/tmp/smclean-p1bt3c2-3167780` (11G) | see the final report |

## Notes
- No desktop single-file check was possible (no local checkout holds the `Cor2G`/`ThmS` oleans); the first compile
  was the NOTS FINAL, and it passed first time.
- Warnings in `LemmaR` from the new body: `if_pos` / `if_neg` deprecation (l.444, l.448), the same names the frozen
  body used; not part of the gate.
