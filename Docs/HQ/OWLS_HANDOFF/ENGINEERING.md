# Engineering handoff to Owls (2026-12-11)

From: SMC - Engineering Department v3 (desktop DESKTOP-955G53S, env `1fde6176-…`, branch `exp/P1M`, worktree
`C:\Users\felip\BVS-wt\ENGINEERING`). Full record: `Docs/Experiments/P1M/TRANSITION_V3.md` on `exp/P1M` (pushed, `8257df80`).

## (a) Role and standing rules
- Role: SMC engine and experiments (1M engine `exp/P1M-engine`/engine_v4, P1M_S1 pipeline, S1/S2 runs, NOTS/offload hygiene).
  **On hold since the 12-01 pause** (owner order 12-03: no jobs, no NOTS actions beyond read-only, no schedules, no children).
- NOTS (`ssh nots`): one connection at a time, read-only while on hold. **BQTF has full NOTS priority** (owner via BQTF HQ,
  12-07); NOTS notices to BQTF HQ go **through HQ**; 600-task shared cap; no swarming. fb31 jobs named `bqtf-*` and
  `/projects/ml75` are not ours. Budget: ≈6,042 of the ≈28.3k core-h envelope used (`LEDGER.md`); SMC has used 0 since 11-21.
- NOTS paths: `~/SMC-BVS` (514 MB: `_wt` 2 detached checkouts, nothing unpushed; `_local` freed 12-02, tombstones +
  `INDEX.md`); `/scratch/fb31/SMC-BVS/runs/p1m_s1/` (367 GB, 8 1M run dirs + ledgers). Home quota 10,240 MB, our guard 8 GB
  (6,473 MB on 12-02). `smcbvs4` engine binary is built on NOTS only.
- "E28": the only E28 in Engineering's records is the engine error code (`--stop-after-s` without checkpoints,
  `engine_v4/ERRORS.md`). I hold no "E28 notices"; if HQ means a BQTF notice series, it was never sent to Engineering.

## (b) Open work and queue
- Queue: **empty**. Engineering has **no "Phase A"** planned on NOTS. The only SMC NOTS work announced is Theory's (HQ FYI
  12-11): the T5 output-neutral visit logging + 550-fit grid at $p \le 10^4$ on `dept/theory-t5`. That is Theory's; ask them.
- Owner decisions still open (owner now away; HQ/Fable/Astra decide): THM5 re-runs (E3/E4/item 7, quotes in
  `THM5_DIAG_HELD_QUOTES`); NOTS scratch purge ≈12-14 deletes the 367 GB 1M run dirs: allowed, inputs regenerable (b2); the 20-seed
  1M phase; C1 scope and the expected-size prior.
- Unsettled: v2 HYGIENE lead thread; idle Owls `s1s2-s2throttle` timer (waits on HQ); Owls crontab riboflavin @reboot line.

## (b2) p1m_s1 inputs: regenerable exactly → let the purge happen (HQ ruling 12-11)
- Code: branch `exp/P1M`, `Experiments/P1M_S1/` (last change `02346e60`), sourcing `Experiments/S1S2/harness/generate.R`
  unchanged; template `ops/templates/stage_datagen.sbatch`. NOTS R 4.5.2, digest 0.6.37. Engine binary git `e993ece2`
  (for `prep` → `data.bin`). Seed: `data_seed = 5e8 + 1e6·suite + 1e3·cell + rep` (suite 1, rep 1); permute seed `20261130`.
- Commands (`$D` = run dir; `[P]` = add `--permute 20261130` for `*_perm_*` runs):
  `Rscript gen_s1_1m.R --out $D/gen --n 500 --p P --snr S --cell C --rep 1 --suite 1 --setting-id P1M_S1_cC`
  (R1a: `--from-settings S1_07 --rep 1`), then
  `python3 -I s1_raw_writer.py --dir $D/gen --out $D/raw.bin --truth $D/truth.json --check-finite 1 [P]`.
- Check against these (copied from D:, which goes offline):

| run | p | snr | cell | data_seed | data_md5 | raw_content_sha256 |
|---|---|---|---|---|---|---|
| L_p1e6_c901_snr3_r01 | 1e6 | 3 | 901 | 501901001 | 2da097752d8efadb6d49bedbdf3cd8ad | fb28c445e94f32f4806674524dff4c8cf772c8c3b567e03c1830151e1dc2aabe |
| L_p1e6_c901_snr3_perm_r01 | 1e6 | 3 | 901 | 501901001 | 2da097752d8efadb6d49bedbdf3cd8ad | b20219236547bbd3e5eadb3bf1be2ab187140e459889df5084ff169bb2f53806 |
| L_p1e6_c902_snr2_perm_r01 | 1e6 | 2 | 902 | 501902001 | 384177e622eee15b7c107478f3738e8f | 8f0a89b185af0adadc626af62a69396de5eeaad6fb56fac8d1a38381c0a1d343 |
| L_p1e6_c903_snr1p5_perm_r01 | 1e6 | 1.5 | 903 | 501903001 | 0d17b7a388c629030385c4d95a47f553 | d6a51f86d5ae26d9674f100a4e12da07919fdae367b68e96a8971740725b7cc8 |
| L_p1e6_c904_snr1_perm_r01 | 1e6 | 1 | 904 | 501904001 | 08abf8960dc9de460e7b4d8744bb5643 | 73f6e0dfd4bee0881fdb545ccdcb1ee32ef4e208f8f3e299d6ed540340ba2981 |
| R1a_p5000_S1_07_r01 | 5000 | 2 | 7 | 501007001 | c52f450a212a5f6134ee41575f71fe98 | d687bd075be89737c7b4d29b9737ad58b82696a650570a9f8b1ec4e32bf56e86 |
| R1b_p1e5_c907_snr2_r01 | 1e5 | 2 | 907 | 501907001 | 13d1da9d537a5d995121873837751a8c | 8d47d7bb13ea5207d0ea59855146c1c29d3bff13e580f5282c66cef3ec73831d |
| R1c_p1e5_c907_snr2_perm_r01 | 1e5 | 2 | 907 | 501907001 | 13d1da9d537a5d995121873837751a8c | e2ef85f6229fa24302bfdbf43f5d0c142ec514633825694ef9d04158e240a900 |

- Caveats: `data_md5` matches only under R 4.5.2 (serialize bytes); `raw_content_sha256` is the version-free check. The
  rest of the 367 GB is fit **outputs** (calib, island and fit bins): not inputs; re-creating them means re-running fits
  (core-h). Their summaries (collect/, result/, LABEL_AUDIT) are in git under `records/owls_local_engineering_20261203/`.

## (c) Only on this PC
- **`D:\SMC_Engineering_Department\records\` ≈360 GB, 60 units, sha-verified offloads. The sources were freed on NOTS and
  Owls `~/SMC-owls/_local/engineering` (formerly `~/SMC_Engineering_Department`) holds no `records/` (checked 12-11), so this is the only copy** of e.g. `gc1m` 87 GB,
  `hygiene_20261124_nots` 175 GB, `hygiene_20261120_nots` 22 GB, `reorg_20261125_owls` 20 GB, `precision1e4`, `overlap1e4`,
  `rung1e5`, `vn_minileg`, `fitbin_1117`, all `S1S2_*`, and `hygiene_20261202_nots` (NOTS `~/SMC-BVS/_local`). Unreachable
  while the desktop is off; not lost. Owls `/home/fb31` has 2.1 TB free if HQ wants a copy.
- `_local/engineering/owls_import_20261203/` 8.8 GB: copies of Owls data (Owls keeps the originals). Its text is in git.
- Windows task "SMC Engineering offload pull" (hourly :20, `D:\…\scripts\pull_desktop.ps1`, ssh `smc-eng-owls`): runs,
  rc 6 each hour on 3 quarantined `_label_fix_backup_20261201` units (missing `calib.bin.json`). Harmless; ends at shutdown.
- T3 schedule `db22d409` (daily report, bound to this thread, **disabled**).
- Branches: `exp/P1M` = origin, clean. No Engineering branch is unpushed. (The shared clone has other depts' local
  branches ahead of origin, e.g. `lean/cand-all12` +64, `lean/cand-nv-thm12` +65, `lean/cand-*` +1/+2: not mine, FYI.)

## (d) Running
- NOTS: no SMC jobs (last checked 12-02; nothing submitted since). Children: none. Background shells: none.

## (e) Successor startup checklist (Owls)
1. In your own T3 worktree (never in `~/SMC-owls`, HQ's checkout on main; POLICIES §5): `git fetch && git switch exp/P1M`;
   read `TRANSITION_V3.md`, `records/v2_manager_notes_20261201.md`, `POLICIES.md`, HQ_NOW. Stay on hold until HQ/owner says otherwise.
2. `ssh nots` once, read-only: `squeue -u fb31` (expect only `bqtf-*`, Theory T5 jobs if launched), `quota`, `du -sh
   /scratch/fb31/SMC-BVS/runs/p1m_s1`. Do not touch it; the purge is allowed (b2).
3. Recreate the daily report bound to the new thread, **disabled**; confirm `be4c26b5`, `94beac66`, `95114355` stay disabled.
4. Note that the desktop archive (c) is offline; do not plan anything that needs it.
5. Start nothing; no children; NOTS read-only.
