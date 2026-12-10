# Corollary 3 (`cor:coef`) Lean Project — Status

Branch: `lean/cor3`. Lead: Fable 5.2 on Claude Third (switched from Claude Personal at ~18:25 CST 12-09).
Updated: 2026-12-09 19:45 CST. **RESUME POINT is the last section of this file.**

## State in one paragraph

All six mains are PROVED, 0 `sorry`. Code tip that the gate checks: `41ab0e02f` = `lean/cor3` merged with main
`8701b9401` (main has no `Lean/` change since our base `1e29223c`; protected diff zero). Commits after `41ab0e02f`
touch documentation only (`Lean/CP1_cor3.md`, `Lean/tasks/COR3/*`). Warm-job evidence: request r15, `check.sh` FINAL
mode PASS, all six `cor_coef_*` on [propext, Classical.choice, Quot.sound]. **Gate evidence: cold FINAL-mode job 3168256 at
`41ab0e02f` PASSED (18:31 CST)**: 0 sorry/admit/native_decide/axiom, all 24 mains and the six witnesses on the 3
standard axioms. Record: `Lean/CP1_cor3.md` §5.1.

## Milestones

| Phase | Item | Status | Notes |
|---|---|---|---|
| CP1 | 5 mains + witnesses + `CP1_cor3.md` | **SIGNED WITH CONDITIONS (HQ, 12-09)** | Signed at `070efaa8b` (`Statement.lean` blob `c79db2bf`). Conditions 1–4 recorded in `CP1_cor3.md`. |
| CP1 delta | 6th main `cor_coef_IIa_transfer` | **FROZEN by HQ (12-09, at `0e292af7a`)** | Comment-only fix applied. |
| Helpers | `Norms`, `Hellinger`, `PostCond` | **DONE** | 0 `sorry`; one fix round each. |
| Parts | `PartIa`, `PartIb`, `PartIIa`, `PartIIb` | **DONE** | 0 `sorry`. Two one-line compile fixes by the lead (`PartIIa` l.276, `PartIIb` `iib_pr_le`). |
| Assembly | `Proof.lean`, six mains, CP1 headers byte for byte (script-checked) | **DONE** | `Statement.lean` keeps the definitions. |
| Witness | `cor3_transfer_witness` in `NonVacuity.lean` | **DONE** | Compiles (warm r09); its `#print axioms` is in the stage job. |
| Route deviations | D-W3-1, D-Ib1/2/3, D-PC1/2/3 | **ACCEPTED by HQ (12-09)** | `CP1_cor3.md` §6. Paper is aligned to Lean for D-W3-1 by Theory Pod 5 (commit B at the freeze). Verifier must check D-W3-1 explicitly. |
| Memo | `Lean/tasks/COR3/MEMO_IIb_STEP2.md` | **SENT (18:28 CST)** | Sent to the Theory manager (thread `mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a`). Tell them when the Lean is frozen (Pod 5 commit B waits for it). |
| Theory locks | `Lean/tasks/COR3/THEORY_LOCKS.md` | **DONE, sent** | Pod 5 edit F1 (A5 l.437, l.448 wording) declared safe; mark U3 closed when Pod 5 sends the commit A SHA. |
| FINAL gate | cold `check.sh` FINAL on the merged tree | **PASS: job 3168256** | Final report filed to the manager; lead STOPPED. Manager runs the combined check + fresh Fable verifier; HQ freezes and merges. |

## NOTS (reach it as `ssh -J owls nots`; from Git Bash for anything piped)

| Job | SHA | What | State at 18:25 CST |
|---|---|---|---|
| 3165929 | `070efaa8b` | cold CP1 | PASS (checkpoint mode) |
| 3167986 | `e4097ebaa` | cold cp2, `--allow-sorry` | PASS; five CP1 witnesses on the 3 standard axioms. Log `/scratch/fb31/smc_lean/logs/cor3-cp2-3167986.out` |
| **3168256** | `41ab0e02f` | **cold FINAL mode (gate evidence)** | **PASS**, 18:12–18:31 CST on `bc12u29n4`, staging dir removed. Log `/scratch/fb31/smc_lean/logs/cor3-final-3168256.out` (+ `-check_build.log`) |
| 3167567 | overlays | warm iteration job `smclean-cor3-iter` | STOPPED by the lead through its STOP file at 18:34; COMPLETED 18:35 (1 h 17 min). Requests r01–r15 served; r15 = `CHECK` FINAL PASS |
| 3167987 | n/a | 1-core cleanup of `/tmp/smclean-cor3-3166383` on `bc12u33n3` (45 min limit) | TIMEOUT at 18:38, still inside `rm` (as job 3167786 before it, 10 min). Tree NOT confirmed gone |
| **3168685** | n/a | same cleanup, third attempt: `/scratch/fb31/smc_lean/cor3_clean2_job.sh` (3 h limit, no `du`, a `df` progress line every 5 min) | **COMPLETED 19:34 CST, `rm exit 0`, `removed: yes`** (55 min; about 7 GB freed in this run). Log `/scratch/fb31/smc_lean/logs/cor3-clean-3168685.out`. No COR3 tree is left on `bc12u33n3` |

Compile helper (lead only): `bash Lean/scripts/nots/cor3_iter_req.sh <name> Lean <outfile> [targets | CHECK [--allow-sorry]]`.
If the warm job has exited, resubmit: check out the commit in `/scratch/fb31/smc_lean/cor3`, then
`nots_submit.sh /scratch/fb31/smc_lean/cor3_iter_job.sh cor3 <sha> 2400` (one at a time; must end before 07:45 CST).

## Staffing rules in force (manager, 12-09 evening)

Astra/Codex OUT until 12-16. Fable on Claude Personal OUT until 12-10 14:00 CT. New Fable seats: `claudeAgent_claude_third`
/ `claude-fable-5-2`, effort high; if that fails, Opus 5.5 on `claude-personal`. Former Astra roles: Opus 5.5 on
`claude-personal`. Opus/Sonnet workers on Claude Third are unaffected. Effort never above high.

## RESUME POINT (what the lead does next, in order)

1. Poll job 3168256 once (`ssh -J owls nots 'grep -n "SUMMARY\|CHECK \|depends on axioms" /scratch/fb31/smc_lean/logs/cor3-final-3168256.out'`).
   - PASS (`SUMMARY final 41ab0e02… base=PASS check=PASS extra=PASS`, `CHECK PASSED (final mode)`, six `cor_coef_*` and
     six witnesses on the 3 standard axioms): fill `CP1_cor3.md` §5, set `SORRY_LIST.md` to final, commit, push.
   - FAIL: read `cor3-final-3168256-check_build.log`; the warm job passed the same tree, so suspect the environment
     (slow `/tmp` on the `bc12u33` nodes) before the code; resubmit the same SHA.
2. Cleanup confirmed (job 3168685, `removed: yes`). ALL steps 1–6 are done; no COR3 job is in the queue. The lead is STOPPED pending the manager's combined check and verifier.
3. Send `Lean/tasks/COR3/MEMO_IIb_STEP2.md` (path + SHA) to the Theory manager, cc the Lean manager (HQ condition 3).
4. Report the FINAL job result to HQ (it asked), cc the manager.
5. FINAL REPORT to the manager: branch + SHA (code tip `41ab0e02f`, docs tip after it), `check.sh` log path, axioms of all
   mains, SORRY_LIST = 0, the accepted deviations (D-W3-1, D-Ib1/2/3, D-PC1/2/3) with HQ's ruling and its condition for
   the verifier, the two lead one-line fixes. Then tell the Theory manager "Cor 3 Lean frozen" when the manager/HQ
   freeze it. Do NOT tag or archive. Then STOP.
6. Stop the warm job when it is no longer needed (`touch`-free: `echo stop > /scratch/fb31/smc_lean/cor3_iter/STOP`).
