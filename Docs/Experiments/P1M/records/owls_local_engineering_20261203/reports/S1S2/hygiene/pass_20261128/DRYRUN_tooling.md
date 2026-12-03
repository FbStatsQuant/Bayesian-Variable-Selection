# NOTS shared tooling — Stage 1 dry run (2026-11-28)

**Dry run only. Nothing was deleted, and no file under `~/.t3`, `~/.codex` or `~/.vscode-server` was changed.**
Brief: `HYGIENE_BRIEF.md`, section "Shared tooling". Allowed paths: `~/.vscode-server`, `~/.t3`, `~/.codex`, nothing else outside the SMC areas.
Companion: `DRYRUN.md` in this folder (SMC scratch and home, Stage 1).

Login node: **loginx3.nots.rice.edu**. All `ps`, `/proc` and `lsof` checks ran here. Processes on other login nodes are **not visible** from this node. Pass 1 saw T3 PID 1828515, VS Code agent host PID 933793 and codex PID 4058944 on loginx2. I could not re-check them, so keep rules (a) to (c) are the backstop. Every NOTS command ran through the nice/ionice shim described in `DRYRUN.md` §Method, one ssh at a time.

## 1. Quota before

`quota -s`, `nfs1:/export/nots/home`: **8187M used of 10240M** (103k files), at 10:48Z. Pass 1 ended at 8181M. The 6M change since is from the SMC work.

## 2. Live processes on this node (`ps -u fb31`, `readlink /proc/<pid>/exe`, `lsof +D <dir>`)

| PID | Started | Binary / role | Holds open | Note |
|---|---|---|---|---|
| 3448037 | Mon Nov 23 12:36 (elapsed 4-16:20, parent 1) | `codex -c features.code_mode_host=true app-server --listen unix://`; `/proc/<pid>/exe` = `~/.codex/packages/standalone/releases/0.167.2-x86_64-unknown-linux-musl/bin/codex` | 4 mappings of that binary, `queue_1.sqlite-shm`, 8 open fds under `~/.codex` | **live**. Its binary's directory is no longer on disk (§3, codex) |

No T3 process and no VS Code process is visible on this node. A VS Code agent host is probably alive on another login node: `~/.vscode-server/cli/agent-host-stable.log` was written today (2026-11-28), but no VS Code process is visible here.

Level-1 sizes (`du -h --max-depth=1`): `~/.t3` 1.7G (runtime 1.5G, userdata 115M, caches 116K, ssh-launch 644K); `~/.codex` 693M (packages 504M, cache 105M, plugins 56M, db-backups 7.4M, sessions 1.7M, tmp 1.4M, skills 500K, .tmp 312K, repair-20261016 96K, archived_sessions 56K); `~/.vscode-server` 3.4G (cli 1.4G, data 215M, extensions 1.8G).

## 3. Per-tool tables

Ages: `mtime` = newest file mtime in the directory (full depth). `<7d` = count of files with mtime (or atime) newer than 7 days ago.

### T3 (`~/.t3/runtime/versions`, 3 entries left)

| Version dir | Size | Files | Newest mtime | Files mtime <7d / atime <7d | Referenced by | Running / open here | Decision |
|---|---|---|---|---|---|---|---|
| `0.1.12-nightly.20261124.5209` | 494M | 3,735 | 2026-11-24 17:26 | 3,735 / 3,735 | nothing literal (see below) | none on loginx3; pass 1 saw PID 1828515 on loginx2 (**unverified now**) | **KEEP** (rule c; possibly running on loginx2) |
| `0.1.14-nightly.20261127.5345` | 518M | 4,332 | 2026-11-27 11:44 | 4,332 / 4,332 | nothing literal | none | **KEEP** (rule c; not newest) |
| `0.1.14-nightly.20261127.5359` | 519M | 4,332 | 2026-11-27 16:31 | 4,332 / 4,332 | nothing literal | none | **KEEP** (rule b: newest; rule c) |

Confirmed absent today: `0.1.13-nightly.20261125.5245`, `0.1.13-nightly.20261125.5258`, `0.1.14-nightly.20261127.5319` (deleted 2026-11-28 00:24Z under the owner waiver, OPEN_ITEMS (e)).

References. The `ssh-launch/*/run-t3.sh` files (8 dirs) point at `versions/$T3_ARCHIVE_VERSION`, a variable, not a literal version. `~/.t3` has no symlinks, and no top-level `*.json`, `*.toml`, `*.env` or `*.conf` names a runtime version. So no config pins a version, and rule (a) is not triggered. The live-process check is the only protection for 5209, which is why it stays until the process check on loginx2 is possible.

### VS Code (`~/.vscode-server/cli/servers`, `extensions`)

| Dir | Size | Newest mtime | Files mtime <7d | Referenced by | Running / open here | Decision |
|---|---|---|---|---|---|---|
| `cli/servers/Stable-661626d0e72f97806550790a98fb87116c9db825` | 694M | 2026-11-25 07:35 | 1,677 | `lru.json` #1 | no open files | **KEEP** (rule a; rule c). Candidate 2026-12-02 (§4b). |
| `cli/servers/Stable-8a14f0cc1b08d531eb83255ea3764ae22aa932b5` | 687M | 2026-11-27 08:59 | 727 | `lru.json` #2 | no open files | **KEEP** (newest build, rule b; rule c) |
| `cli/code-8a14f0cc…` (CLI binary, top level) | 35M | 2026-11-17 | — | current CLI | — | **KEEP** (matches newest build) |
| `Stable-69047191…`, `Stable-dcd3ad6e…`, `Stable-c4453f8e…` | not on disk | — | — | `lru.json` #3, #4, #5 (stale entries) | — | nothing to delete; `lru.json` not edited (VS Code owns it) |
| `extensions/github.vscode-pull-request-github-0.180.0` | 9.6M | 2026-11-22 (dir mtime) | not measured today | `extensions.json` (path ref) | not checked | **KEEP** (referenced; older of two PR versions). Candidate 2026-11-29 (§4b), once its files' mtime and atime are checked. |
| `extensions/github.vscode-pull-request-github-0.182.0` | 9.7M | 2026-11-25 (dir mtime) | not measured today | `extensions.json` (path ref) | — | **KEEP** (newest of its name, referenced) |
| other 14 extension dirs (one version each: anthropic.claude-code 2.1.332, vscode-github-actions 0.32.3, google-antigravity 1.13.0, debugpy 2026.6.0, python 2026.10.0, pylance 2026.4.1, vscode-python-envs 1.44.0, jupyter 2025.9.1, jupyter-keymap, jupyter-renderers, cell-tags, slideshow, openai.chatgpt 26.51120.41243, openai.codex-audio 26.1120.50957) | 1.8G total with the PR dirs | 2026-11-02 to 2026-11-24 | — | `extensions.json` | — | **KEEP** (no older version on disk) |
| `extensions/.obsolete` | — | 2026-11-26 | — | lists `openai.codex-audio-26.1120.41243` | — | that version is **not on disk** (nothing to delete) |

`data/` (215M), `cli/agent-host-stable.log` and `cli/agent-host-token`, the `.cli.*.log` files and `cli/servers/.locks/` are KEEP (not in the brief's delete list; a live agent host writes the log).

**VS Code proposed deletions today: none.** The brief expected older `cli/` builds to go. Under the keep rules the only older build (`Stable-661626d0`) is in `lru.json` and was modified within 7 days.

### Codex (`~/.codex/packages/standalone`, `cache`)

| Item | Size | Newest mtime | Files mtime <7d / atime <7d | Referenced by | Running / open here | Decision |
|---|---|---|---|---|---|---|
| `releases/0.172.0-x86_64-unknown-linux-musl` | 504M | 2026-11-24 17:06 | 54 / 54 | `current` → this; `auto-update-version` = 0.172.0 | not visible on this node (pass 1 saw PID 4058944 on loginx2, **unverified now**) | **KEEP** (current, newest, rules a, b, c) |
| `releases/0.167.2-x86_64-unknown-linux-musl` | **absent** | — (dir was 516M, mtime 2026-11-12, in the Nov 27 dry run) | — | `selection-history` lists it as a past selection, not a pointer | **live app-server PID 3448037** still maps this binary (`/proc/3448037/exe` points at the missing path) | **nothing to delete.** The Nov 27 proposal (`rm -rf -- …0.167.2…`) is void. The `releases/` mtime is 2026-11-27, so the dir was removed between the Nov 27 dry run and now. The cause was not established: this pass removed nothing, and no pass-1 command touched `~/.codex`. |
| `cache/` (4 subdirs, 105M) | 105M | see below | see below | none | **live app-server 3448037** on this node; `lsof +D` 0 lines (the cache is not held open) | **HOLD** (brief item (b)). Subdirs: `codex_app_directory` 7.5M (newest atime 2026-11-22 15:10); `codex_apps_server_info` 8K and `codex_apps_tools` 2.9M (both written 2026-11-27 09:56 CST, under 24 h ago); `remote_plugin_catalog` 94M (newest atime 2026-11-23 12:37, under 7 days). |

Other `~/.codex` content, all KEEP: `packages/standalone/{current, auto-update-version, selection-history, install.lock}`, `auth.json`, `config.toml`, `logs_2.sqlite`, `state_5.sqlite`, `thread_history_1.sqlite`, `goals_1.sqlite`, `memories_1.sqlite`, `queue_1.sqlite*`, `models_cache.json`, `sessions/`, `archived_sessions/`, `plugins/` (56M), `db-backups/` (7.4M), `repair-20261016/` (96K, not in the brief; unknown purpose), `tmp/`, `.tmp/`, `skills/`, `shell_snapshots/`, `app-server-control/`, `ipc/`, `thread-writer-locks/`, `rollout-migrations/`.

**Codex proposed deletions today: none.**

## 4. Proposed commands

### 4a. Today

None. Nothing in the tooling trees meets all keep rules for deletion on 2026-11-28.

### 4b. Dated candidates (not proposed today; reconsider on the date shown)

| Candidate | Size | Earliest date | Condition that must hold then |
|---|---|---|---|
| `~/.t3/runtime/versions/0.1.12-nightly.20261124.5209` | 494M | 2026-12-01 (last write 2026-11-24 17:26 + 7 d) | no T3 process holds it on **any** login node (check on loginx2, where pass 1 saw PID 1828515; this node cannot see it); not the newest |
| `~/.t3/runtime/versions/0.1.14-nightly.20261127.5345` | 518M | 2026-12-04 (last write 2026-11-27 11:44 + 7 d) | not the newest (0.1.14-5359 is newer); no process holds it |
| `~/.vscode-server/cli/servers/Stable-661626d0e72f97806550790a98fb87116c9db825` | 694M | 2026-12-02 (last write 2026-11-25 07:35 + 7 d) | `lru.json` no longer lists it (VS Code rewrites that file, not us); no VS Code process on any login node uses it |
| `~/.vscode-server/extensions/github.vscode-pull-request-github-0.180.0` | 9.6M | 2026-11-29 (last write 2026-11-22 + 7 d; check its atimes too) | `extensions.json` no longer references it (VS Code rewrites that file) |
| `~/.codex/cache` | 105M | the first day after codex app-server PID 3448037 has exited **and** 24 h without a write (the write rule already clears from 2026-11-28 15:56Z) | no codex app-server running on any login node |

Expected later savings if all of §4b is met: 494 + 518 + 694 + 9.6 + 105 = **≈ 1.82 G**. Home quota would fall from 8187M to about 6366M of 10240M.

Commands for those, to run only on the date and under the condition shown in the table (exact `rm -rf --` paths, no parent directories):

```
rm -rf -- /home/fb31/.t3/runtime/versions/0.1.12-nightly.20261124.5209
rm -rf -- /home/fb31/.t3/runtime/versions/0.1.14-nightly.20261127.5345
rm -rf -- /home/fb31/.vscode-server/cli/servers/Stable-661626d0e72f97806550790a98fb87116c9db825
rm -rf -- /home/fb31/.vscode-server/extensions/github.vscode-pull-request-github-0.180.0
rm -rf -- /home/fb31/.codex/cache
```

## 5. Doubts and open questions for the manager

1. **Process visibility.** Only loginx3 is visible from here. Pass 1's T3 PID 1828515, VS Code agent host PID 933793 and codex PID 4058944 were on loginx2 and are unverified today. Rule (c), mtime within 7 days, is the only thing protecting the T3 0.1.12 directory and the VS Code `Stable-661626d0` directory right now.
2. **0.167.2 vanished.** The codex 0.167.2 release directory is gone, and the live app-server PID 3448037 still maps its binary. That process has not been touched. Its binary's blocks may stay allocated until it exits. Do not kill or restart it for hygiene.
3. **`cache/` is held by a live app-server** (PID 3448037 here). The brief's rule (no app-server running) keeps it on hold. The `remote_plugin_catalog` and `codex_app_directory` partials pass their atime tests only on Nov 29 and Nov 30, and they are blocked by the live process either way.
4. **T3 5359 is new.** OPEN_ITEMS (e) lists 0.1.12-5209 and 0.1.14-5345 as the remaining candidates. It does not mention 0.1.14-5359 (519M, newest). 5359 must stay, and 5345 becomes the older one.
5. **atime is weak evidence.** Files installed in the last 7 days carry install-time atimes. The decisions above rest on mtime, process checks and the `lru.json`/`extensions.json`/`current` references.
6. **`repair-20261016` (96K) and `plugins/` (56M)** under `~/.codex` are not in the brief. Both are kept.

## 6. KEEP list (tooling)

- **`~/.vscode-server`:** `cli/servers/Stable-8a14f0cc…` (newest), `cli/servers/Stable-661626d0…` (rule a/c; candidate §4b), `cli/code-8a14f0cc…`, `cli/servers/lru.json`, `cli/agent-host-stable.log`, `cli/agent-host-token`, `cli/servers/.locks/`, `.cli.*.log`, `extensions/` (all 16 dirs, `extensions.json`, `.obsolete`), `data/`.
- **`~/.t3`:** `runtime/versions/0.1.12-…5209` (rule c; possibly running on loginx2), `runtime/versions/0.1.14-…5345` (rule c), `runtime/versions/0.1.14-…5359` (newest), `userdata/` (115M), `ssh-launch/`, `caches/`, `scratch/`, `worktrees/`, `usage-host-id`.
- **`~/.codex`:** `packages/standalone/current` and its target `releases/0.172.0…` (newest, current), `auto-update-version`, `selection-history`, `install.lock`, the 0.167.2 release (absent, nothing to keep or delete), `cache/` (HOLD, §3), and all the top-level config, auth, session, log, sqlite, plugin and skill entries listed in §3.
