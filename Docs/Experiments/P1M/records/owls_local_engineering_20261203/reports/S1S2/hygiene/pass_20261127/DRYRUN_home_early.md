# NOTS home: early read-only dry run (HQ request via the manager, 2026-11-27 ~23:55Z)

**Read-only. Nothing was deleted.** Done by the CAMPAIGN-OPS lead directly (no helper). Brief: `../HYGIENE_BRIEF.md`, "Shared tooling". Login node: `loginx3.nots.rice.edu`. Every command was niced. I tried ssh from loginx3 to the other login nodes and it was refused (host key / publickey), so processes on loginx1/loginx2 are **not visible**. Keep rules a–c are the backstop.

## Quota and where the growth is
- `quota -s`, `nfs1:/export/nots/home`: **9661M / 10240M** (115k files). After pass 1 it was 8620M, so **+1041M**.
- By area:

| Area | Now | After pass 1 | Change |
|---|---|---|---|
| `~/SMC-BVS` | 920M | 915M | +5M |
| `~/.t3` | 3.1G (runtime 3.0G, userdata 111M, ssh-launch 612K, caches 116K) | ≈2.1G | **≈ +1.04G** |
| `~/.vscode-server` | 3.4G | 3.4G | 0 (same builds) |
| `~/.codex` | 693M | ≈690M after 0.167.2 was removed | ≈0 |

- **The two T3 runtimes installed today account for the whole growth:** 0.1.14-…5345 (518M) and 0.1.14-…5359 (519M).
- I did not list paths outside the allowed areas, per the brief. The arithmetic says nothing else grew.

## `~/.t3/runtime/versions/` (each version dir)

| Version | Size | Newest file mtime | Launcher reference (`ssh-launch/*/run-t3.sh`) | Open on loginx3 (`lsof +D`) | Decision under current rules | With the age hold waived |
|---|---|---|---|---|---|---|
| 0.1.12-nightly.20261124.5209 | 494M | 11-24 17:26 | none (it appears only in the old 11-24 server.log stack traces) | 0 | KEEP. Pass 1 saw T3 server PID 1828515 running it on loginx2, which cannot be checked from loginx3. | **KEEP** until someone confirms it isn't running on loginx2. Then it is a candidate. |
| 0.1.13-nightly.20261125.5245 | 495M | 11-25 13:12 | none | 0 | KEEP (rule c, under 7 days) | **DELETE** |
| 0.1.13-nightly.20261125.5258 | 493M | 11-25 18:03 | none | 0 | KEEP (rule c) | **DELETE** |
| 0.1.14-nightly.20261127.5319 | 493M | 11-26 21:59 | none | 0 | KEEP (rule c) | **DELETE** |
| 0.1.14-nightly.20261127.5345 | 518M | 11-27 11:44 | `0b17ae89064cdae0/run-t3.sh` (rewritten 11-27 14:48) | 0 | KEEP (rule a: referenced) | KEEP (referenced; candidate once that launcher moves on) |
| 0.1.14-nightly.20261127.5359 | 519M | 11-27 16:31 | `d0aed50e30bd557a/run-t3.sh` (rewritten 11-27 18:09; its server.log has been "Listening on 127.0.0.1:3773" since 17:27 and is still being written) | 0 | **KEEP: active and newest** | **KEEP** |

- **Never touched:** `userdata/` (sessions, settings, sign-in), `ssh-launch/` (the launchers, ports, pids and logs), `caches/`, `usage-host-id`, `scratch/`, `worktrees/`.
- **atime is not evidence:** every version shows thousands of files accessed since 11-20, which are install-time atimes.

## Other tools (no change since pass 1)
- **VS Code:** `cli/servers/Stable-661626d0…` (694M) and `Stable-8a14f0cc…` (687M) are both KEEP. `lru.json` was rewritten 11-27 13:50 and lists `661626d0` first. `code-8a14f0cc…` (34M) is KEEP.
- **Codex:** `releases/0.172.0` (504M) is KEEP: it is `current` and in use. `cache/` (105M) stays on HOLD: a live app-server, PID 3448037 (`codex … app-server`), runs on loginx3.

## Proposed commands (run ONLY on owner/manager approval of the age-hold waiver)
```
rm -rf -- /home/fb31/.t3/runtime/versions/0.1.13-nightly.20261125.5245
rm -rf -- /home/fb31/.t3/runtime/versions/0.1.13-nightly.20261125.5258
rm -rf -- /home/fb31/.t3/runtime/versions/0.1.14-nightly.20261127.5319
```
- **Expected savings:** ≈1481M by `du`, which would put the quota near 8.2G/10.24G.
- **Caveat:** quota accounting can trail `du`. In pass 1, `du` showed 516M but the quota fell by only 210M.
- **Optional extra, ≈494M:** `0.1.12-nightly.20261124.5209`, only after a check on loginx2 shows that no T3 process runs from it (`pgrep -af .t3/runtime` there).
- **Before running:** re-check `lsof +D` for each dir and re-read the `ssh-launch/*/run-t3.sh` references. If a new version has been installed or a launcher points at one of these three, drop it from the list.
