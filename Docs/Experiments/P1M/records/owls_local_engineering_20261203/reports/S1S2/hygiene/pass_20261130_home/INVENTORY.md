# NOTS home quota: tooling inventory (read-only), 2026-11-30

HYGIENE lead (Job #1, HQ ruling 2026-11-30). **Read-only. Nothing was deleted.** The inventory scripts are in this
folder (`inv1.sh` … `inv4.sh`). Each ran over the single `ssh nots` ControlMaster stream, one at a time, with
`nice -n 19 ionice -c3` on the heavier commands.

Target: home ≤ 7,168M. Quota at 22:12Z: **9,936M / 10,240M** (119k files). Removing at least **2,768M** is needed.

## 0. Method and limits

- **Landing node:** loginx3.nots.rice.edu. The checks there were `ps -u fb31`, `/proc/<pid>/{exe,cwd,maps,fd}` for
  every fb31 process, launcher and symlink references, and newest mtimes.
- **Other login nodes: not reachable.** `ssh loginx1/loginx2/loginx3` from inside NOTS gets "Permission denied
  (publickey,gssapi…)", because NOTS has no key for NOTS-to-NOTS hops. So no process on loginx1 or loginx2 could be
  seen directly. The evidence used for them instead is in §2 (T3 single-server ownership, server logs, VS Code agent-host
  log).
- **Side effect to report:** the probe used `StrictHostKeyChecking=accept-new`, so NOTS `~/.ssh/known_hosts` got 2 new
  host-key lines (loginx1, loginx3). Nothing else in `~/.ssh` was touched. I did not revert it, so I would not touch
  `~/.ssh` a second time. The manager decides.
- **Session stores:** none was opened, listed or searched. `~/.t3/userdata` and `~/.vscode-server/data` were measured
  only as whole-folder totals. I did not touch `~/.claude*` at all, not even to measure it.

## 1. Sizes (MB, `du -sm`)

| tree | MB | parts |
|---|---|---|
| `~/.t3` | 3,706 | runtime 3,595 (7 versions + 41 empty `.staging-*` dirs); userdata 111 (session store, whole-folder total only); caches, scratch, ssh-launch and worktrees ≤ 1 each |
| `~/.vscode-server` | 3,474 | cli 1,381 (2 server builds); extensions 1,829; data 215 (userdata, whole-folder total only); CLI binaries `code-661626d0` 17 and `code-8a14f0cc` 34 |
| `~/.codex` | 702 | packages 504 (1 release); cache 105; plugins 60 (1 version per plugin); db-backups 26; .tmp 5; tmp 2 |
| `~/SMC-BVS` | 921 | out of scope |
| rest of home | ≈ 1,133 | outside my allowed paths; not measured |

## 2. Live processes and who owns what

**loginx3, fb31 processes.**
- codex app-server PID 3174042 and its proxy 3174290, both started today at 15:22 CST. Their
  `exe` is `~/.codex/packages/standalone/releases/0.172.0…/bin/codex`, and they map `queue_1.sqlite-shm`.
- No fb31 process has an open fd into `~/.t3`, `~/.vscode-server` or `~/.codex/{cache,plugins}`.
- Other processes: a Claude remote server (`~/.claude/remote/srv/…`, out of scope), plus systemd, dbus and
  pipewire.
- **No T3 process and no VS Code process runs on loginx3.**

**T3: one live server, on another node, almost certainly running 0.1.12-5209.**
- T3 allows only one server per `~/.t3/userdata`. The 11-24 log of launcher `0b17ae89` shows this:
  `ServerAlreadyRunningError: A T3 Code server already owns /home/fb31/.t3/userdata`, with a stack inside
  `versions/0.1.12-nightly.20261124.5209`.
- At the same second (17:27:12), launcher `d0aed50e`'s server started: its `server.log` has "Listening on
  127.0.0.1:3773". In 5,617 log lines that is its only start, and the log is still being written (last write today
  16:11 CST). When it started it removed runtime 5204.
- 5209 was installed at 17:26 on 11-24, so the live server is that 11-24 process, running 5209. Pass 1 saw T3 PID
  1828515 on loginx2, which fits.
- So **5209 is IN USE**. Because only one server can own the userdata, versions 5345, 5359, 5385, 5399 and 5413
  run no server.

**VS Code.**
- The agent-host supervisor runs on some node: its log `cli/agent-host-stable.log` gets a check every 6 h, the last
  at 07:50 today.
- It updated the server to 1.148.0 (commit 661626d0) on 11-25 13:35, and has resolved Stable to 661626d0 at every
  check since.
- `lru.json` #1 is 661626d0. Its `.cli` launch log was last written 11-28 22:40.
- The older 1.147.0 build (8a14f0cc) is lru #2. Its `.cli` launch log was last written **11-27 14:49**, which means a
  1.147 client launched it 3 days ago. That client's server may still be alive on loginx1 or loginx2, and that cannot
  be checked.

**Codex.**
- `current` → 0.172.0, the only release on disk, used by the live app-server.
- In `cache/`: `remote_plugin_catalog` (94M) was last written and read 11-23 12:37, and `codex_app_directory`
  (8M) 11-22 15:10. Neither is open. App-servers have restarted since then, as recently as today, without
  touching them. `codex_apps_*` (3M) was written 11-27.

## 3. Candidates

| # | item | MB | newest? | launcher or symlink ref | process (loginx3 / other nodes) | verdict |
|---|---|---|---|---|---|---|
| T1 | `~/.t3/runtime/versions/0.1.12-nightly.20261124.5209` | 494 | no | none literal | none / **live T3 server, see §2** | **KEEP (in use)** |
| T2 | `…/versions/0.1.14-nightly.20261127.5345` | 518 | no | none | none / no server possible (single owner = 5209) | **DELETE (Tier A)** |
| T3 | `…/versions/0.1.14-nightly.20261127.5359` | 519 | no | none | same | **DELETE (Tier A)** |
| T4 | `…/versions/0.1.14-nightly.20261128.5385` | 516 | no | none | same | **DELETE (Tier A)** |
| T5 | `…/versions/0.1.14-nightly.20261128.5399` | 516 | no | none | same | **DELETE (Tier A)** |
| T6 | `…/versions/0.1.14-nightly.20261128.5413` | 516 | no | `ssh-launch/0b17ae89/run-t3.sh` (rewritten 11-29 19:57) | same | Tier B: KEEP under the rule (launcher ref). The launcher reinstalls it on its next run |
| T7 | `…/versions/0.1.14-nightly.20261130.5465` | 517 | **yes** | `ssh-launch/d0aed50e/run-t3.sh` | — | **KEEP (newest)** |
| T8 | `…/versions/.staging-*` (41 empty dirs) | ≈ 0 | — | install temp dirs | — | KEEP (no gain) |
| V1 | `~/.vscode-server/cli/servers/Stable-661626d0…` + `code-661626d0…` | 694 + 17 | **yes** (1.148.0) | lru #1; agent host resolves to it | — | **KEEP (active)** |
| V2 | `~/.vscode-server/cli/servers/Stable-8a14f0cc…` | 687 | no (1.147.0) | lru #2 | none / **unknown**; last launched 11-27 14:49 | Tier B: KEEP unless the manager accepts the risk, or loginx1/2 can be checked |
| V3 | `~/.vscode-server/code-8a14f0cc…` (CLI binary) | 34 | no | — | unknown; the agent-host binary on the other node is unknown | KEEP (doubt) |
| V4 | `extensions/github.vscode-pull-request-github-0.180.0` | 10 | no (0.182.0 newer) | `extensions.json` (2 refs) | — | KEEP (referenced) |
| V5 | 15 other extension dirs | 1,819 | one version each | `extensions.json` | — | KEEP (nothing superseded) |
| C1 | `~/.codex/packages/standalone/releases/0.172.0…` | 504 | yes / current | `current` symlink | live app-server 3174042 | **KEEP (active)** |
| C2 | `~/.codex/cache/remote_plugin_catalog` + `codex_app_directory` | 102 | cache | none | not open; unread since 11-22/23 | Tier B: optional. A live app-server may still read it on demand |
| C3 | `~/.codex/cache/codex_apps_*` | 3 | cache | — | written 11-27 | KEEP |
| C4 | `~/.codex/plugins/cache/*` | 60 | one version per plugin | — | — | KEEP (nothing superseded) |

## 4. Arithmetic

| set | MB freed | home after |
|---|---|---|
| Tier A (T2–T5) | 2,069 | ≈ 7,867M (**misses** 7,168 by ≈ 700) |
| + T6 (5413) | 2,585 | ≈ 7,351M (misses by ≈ 183) |
| + T6 + C2 | 2,687 | ≈ 7,249M (misses by ≈ 81) |
| + T6 + V2 | 3,272 | ≈ 6,664M (meets the target) |
| Tier A + V2 (without T6) | 2,756 | ≈ 7,180M (misses by ≈ 12) |

So the target cannot be met with Tier A alone. Every route to 7,168M goes through V2, the old VS Code build. It has
been superseded since 11-25, but a 1.147 client launched it on 11-27, and loginx1 and loginx2 cannot be checked from
my stream. No session store is involved in any of these options. The session-store totals are `~/.t3/userdata`
111M and `~/.vscode-server/data` 215M. `~/.codex` sessions and DBs were not measured: they are small, and I did not
list inside them.

**Ways to close the gap (manager or HQ ruling):**
- (i) Allow one short, sequential, read-only `ssh -o ControlPath=none -o BatchMode=yes loginx{1,2}.nots.rice.edu
  'ps -u fb31 -o pid,args'` from Owls (Owls has `id_ed25519_nots`). That would prove or disprove V2 and confirm T1.
- (ii) Have the owner close any VS Code 1.147 window on NOTS.
- (iii) Accept V2 on the present evidence.
