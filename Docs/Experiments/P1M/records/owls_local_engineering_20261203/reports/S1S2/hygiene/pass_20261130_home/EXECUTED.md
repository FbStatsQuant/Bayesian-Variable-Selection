# NOTS home quota, Stage 2: executed (2026-11-30)

HYGIENE lead. These are the manager's rulings on `INVENTORY.md` (Job #1).
- **Approved:** Tier A (T3 5345, 5359, 5385 and 5399) and C2 (two Codex cache dirs).
- **Declined:** T6 (T3 5413).
- **Conditional:** V2 (VS Code `Stable-8a14f0cc`), to be deleted only if a probe of loginx1 and loginx2 verifies it is
  unused.

## V2 probe (from Owls, one sequential read-only call per node)

The command was `ssh -o ControlPath=none -o BatchMode=yes -o StrictHostKeyChecking=yes -o UpdateHostKeys=no
-o ConnectTimeout=15 -i ~/.ssh/id_ed25519_nots fb31@loginx{1,2}.nots.rice.edu 'hostname; ps -u fb31 …'`.

Both calls failed with "Could not resolve hostname" (rc=255). The loginx names are internal to NOTS
(192.168.151.20x) and do not resolve from Owls. Neither node could be verified, so **V2 is KEPT** under the ruling.
The Owls `~/.ssh/known_hosts` sha256 was the same before and after (`0444d0cec3d72969…`). Nothing was written under
`~/.ssh` on Owls or on NOTS. The probe output is in `V2_probe_20261130.txt`.

## Deletions

The script is `exec1.sh` and its log is `exec1.out`. It ran on loginx3 from 22:29:13Z to 22:29:17Z. Right before each
`rm -rf -- <exact path>`, it re-checked:
- every fb31 process's `exe`, `cwd`, maps, fds and cmdline, and found no hit;
- for T3 versions, that no `ssh-launch/*/run-t3.sh` names the version literally and that it is not the newest.

All six checks passed, and each path was confirmed gone after its `rm`.

| item | MB | result |
|---|---|---|
| `~/.t3/runtime/versions/0.1.14-nightly.20261127.5345` | 518 | deleted 22:29:14Z |
| `~/.t3/runtime/versions/0.1.14-nightly.20261127.5359` | 519 | deleted 22:29:15Z |
| `~/.t3/runtime/versions/0.1.14-nightly.20261128.5385` | 516 | deleted 22:29:15Z |
| `~/.t3/runtime/versions/0.1.14-nightly.20261128.5399` | 516 | deleted 22:29:16Z |
| `~/.codex/cache/remote_plugin_catalog` | 94 | deleted 22:29:16Z |
| `~/.codex/cache/codex_app_directory` | 8 | deleted 22:29:17Z |
| **total** | **2,171** | |

## Quota

- **Before:** 9,936M / 10,240M (119k files) at 22:12Z.
- **After:** **8,264M / 10,240M** (103k files) at about 22:31Z. That is still **1,096M above the 7,168M target**.
- **Why less was freed than deleted:** T3 installed a new nightly by itself at **22:29:32Z**,
  `0.1.14-nightly.20261130.5492` (about 517M), seconds after the deletions. Launcher `d0aed50e` now names 5492.
  Measured afterwards: `~/.t3` 2,147M (runtime 2,044M, userdata 111M), `~/.codex` 601M, `~/.vscode-server` 3,474M.
- **What this changes:**
  - T3 5465 is no longer the newest, and no launcher names it any more.
  - It was not on the approved list and was not touched.
  - It becomes a candidate for a later pass, after the process test.

## Kept

- **T3 0.1.12-5209:** the 11-24 server that owns `~/.t3/userdata` probably runs from it, on a node I cannot see.
- **T3 5413:** declined; launcher `0b17ae89` names it.
- **T3 5465:** it was the newest at the time of the check.
- **T3 5492:** new, and the active launcher names it.
- **VS Code:** `Stable-661626d0` (active, 1.148), `Stable-8a14f0cc` (V2, not verifiable), the `code-*` CLIs, and
  all extensions.
- **Codex:** release 0.172.0 (current, live app-server), `cache/codex_apps_*`, and `plugins/`.
- **Session stores:** untouched and unlisted.
- **NOTS `~/.ssh/known_hosts`:** left exactly as it was after the 2-line incident (manager ruling; reported to HQ).
