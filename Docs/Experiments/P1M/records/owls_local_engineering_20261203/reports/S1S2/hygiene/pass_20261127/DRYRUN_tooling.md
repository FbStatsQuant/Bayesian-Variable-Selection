# NOTS shared tooling — Stage 1 dry run (2026-11-27)

**Dry run only. Nothing was deleted in this section.** Brief: `HYGIENE_BRIEF.md`, section "Shared tooling". Allowed paths: `~/.vscode-server`, `~/.t3`, `~/.codex`, nothing else outside the SMC areas.

Login node: `loginx2.nots.rice.edu` (all `ps`/`lsof` checks ran here; processes on other login nodes are not visible from this node, so the keep rules a–c are applied as the backstop). Every NOTS command ran through `nice -n 19 ionice -c3`, one ssh at a time.

## 1. Quota before

`quota -s`, `nfs1:/export/nots/home`: **8830M used of 10240M** (106k files). This is the same reading taken at the end of Part A.

## 2. Live processes (`ps -u fb31 -o pid,lstart,args`, `readlink /proc/<pid>/exe`, `lsof +D <dir>`)

| PID | Started | Binary (`/proc/<pid>/exe`) | Holds open |
|---|---|---|---|
| 933793 | Nov 24 07:35 | `~/.vscode-server/code-69047191fc…` (agent host) | this binary path is **not on disk** (only `.cli.69047191….log` remains); no open files in `cli/servers/` |
| 1828515 (+612, 830) | Nov 24 17:27 | `~/.t3/runtime/versions/0.1.12-nightly.20261124.5209/t3` | that version's `t3`, `node-pty`, `ffi-rs`, `t3-resource-monitor` (6 open files) |
| 4058944 (+4059132) | Nov 25 20:44 | `~/.codex/packages/standalone/releases/0.172.0-x86_64-unknown-linux-musl/bin/codex` | 0.172.0 binary (3 open files) |

## 3. Per-tool table

Sizes from `du -sh` one level at a time. mtime is the newest file mtime. atime is "files with atime after 2026-11-20", from `find -newerat`. Note on atime: files extracted within the last 7 days carry install-time atimes, so for recent installs that count is not evidence of use. The mtime, running-process and reference checks carry more weight here.

### VS Code server (`~/.vscode-server`, approx. 3.3 G of the 3.4 G in the brief; `data/` not touched)

| Version dir | Size | Newest mtime | atime <7d | Referenced by | Running / open | Decision |
|---|---|---|---|---|---|---|
| `cli/servers/Stable-8a14f0cc1b08…` | 687M | Nov 27 08:59 (`log.txt`) | yes | `lru.json` (#2); `pid.txt` updated 07:38 today; top-level `code-8a14f0cc…` binary | no open files | **KEEP**: newest build (rule b), referenced (a), touched (c) |
| `cli/servers/Stable-661626d0e72f…` | 694M | Nov 25 07:35 | yes (dir in window) | `lru.json` (#1) | no open files | **KEEP**: referenced (a) and touched in last 7 days (c). Candidate later, see §4 |
| `cli/servers/Stable-69047191fc42…` | (absent on disk) | — | — | `lru.json` (#3); the running agent-host process points at its path | the agent-host process (PID 933793) | nothing on disk to delete; KEEP in the sense of "do not touch" |
| `cli/servers/Stable-dcd3ad6e…`, `Stable-c4453f8e…` | (absent on disk) | — | — | `lru.json` (#4, #5) — stale entries | — | nothing on disk; `lru.json` is a config file and is not edited here |
| top-level `code-8a14f0cc…` (CLI binary) | 35M | Nov 17 | — | current CLI build | — | **KEEP** (newest) |
| `extensions/github.vscode-pull-request-github-0.180.0` | 9.6M | Nov 22 | yes (56 of 56 files) | `extensions.json` (2 refs) | no open files | **KEEP**: registry reference (a) and touched in window (c). The older of two PR-extension versions. Candidate later, see §4 |
| `extensions/github.vscode-pull-request-github-0.182.0` | 9.7M | Nov 25 | yes | `extensions.json` (4 refs) | — | **KEEP** (newest of its name) |
| other extensions (16 dirs, one version each: python 2026.10.0, debugpy 2026.6.0, pylance, jupyter ×4, anthropic.claude-code 2.1.332, openai.chatgpt, openai.codex-audio, google-antigravity, etc.) | ~1.9G total | Nov 2 – Nov 25 | — | `extensions.json` | — | **KEEP**: no older version present |

VS Code `.obsolete` lists `openai.codex-audio-26.1120.41243`. That version is **not on disk**; the installed one is `…50957`. Nothing to delete.

**VS Code proposed deletions today: none.** The brief expected older `cli/` builds to go; under the keep rules the only older build (`Stable-661626d0`) is referenced by `lru.json` and touched inside the window.

### T3 (`~/.t3`, runtime ≈ 2.0 G; `userdata/` 110M not touched)

| Version dir | Size | Newest mtime | atime <7d | Referenced by | Running / open | Decision |
|---|---|---|---|---|---|---|
| `runtime/versions/0.1.12-nightly.20261124.5209` | 494M | Nov 24 17:26 | yes | — | **running** (PID 1828515, 1828612, 1828830; 6 open files) | **KEEP**: in use (rule a/open) |
| `runtime/versions/0.1.13-nightly.20261125.5245` | 495M | Nov 25 13:12 | yes | — | not running, not open | **KEEP**: touched within 7 days (c). Candidate later, see §4 |
| `runtime/versions/0.1.13-nightly.20261125.5258` | 493M | Nov 25 18:03 | yes | — | not running, not open | **KEEP**: touched within 7 days (c). Candidate later |
| `runtime/versions/0.1.14-nightly.20261127.5319` | 493M | Nov 26 21:59 | yes | — | not running | **KEEP**: newest (b) |

No symlink, `lru.json`, `product.json` or config under `~/.t3` (outside `userdata/`) names a runtime version path.

**T3 proposed deletions today: none.** Note that the running T3 server is the oldest version (0.1.12), although 0.1.14 is installed. It stays until the server restarts.

### Codex (`~/.codex`, packages ≈ 1.0 G; `cache/` 105M)

| Item | Size | Newest mtime | atime <7d | Referenced by | Running / open | Decision |
|---|---|---|---|---|---|---|
| `packages/standalone/releases/0.172.0-x86_64-unknown-linux-musl` | 504M | Nov 23 17:05 | yes (44) | `packages/standalone/current` → this; `auto-update-version` = 0.172.0 | **running** (PID 4058944, 4059132) | **KEEP**: current, newest, running |
| `packages/standalone/releases/0.167.2-x86_64-unknown-linux-musl` | 516M | **Nov 12 05:36** | **0** | not `current`; not `auto-update-version`; `selection-history` lists it as a past selection (history, not a pointer; see doubts) | not running; `lsof +D` = 0 lines | **DELETE** (older package version, outside the 7-day window, not referenced by a pointer, not open) |
| `cache/` (all four subdirs) | 105M | Nov 27 (`codex_apps_tools`, `codex_apps_server_info`); Nov 23 (`remote_plugin_catalog`, 98M); Nov 22 (`codex_app_directory`, 7.8M) | yes | none | `lsof +D` = 0 lines; live app-server **wrote two subdirs today** | **DELETE per brief, with doubt**: the brief names `cache/` for deletion. Hold until the live app-server session ends (see doubts) |
| `plugins/`, `db-backups/`, `logs_2.sqlite`, `sessions/`, `state_5.sqlite`, `thread_history_1.sqlite`, `auth.json`, `config.toml`, `tmp/`, `.tmp/`, `skills/` | — | — | — | — | — | **KEEP**: not in the brief's delete list (auth, config, sessions, logs, sqlite state are NEVER) |

## 4. Proposed commands

### 4a. Proposed for deletion (run only on manager approval)

```
# Codex: older package version (exact version dir only; never the parent releases/ or standalone/)
rm -rf -- /home/fb31/.codex/packages/standalone/releases/0.167.2-x86_64-unknown-linux-musl

# Codex: cache/ (named in the brief; doubt noted in §5, recommend running after the live app-server exits)
rm -rf -- /home/fb31/.codex/cache
```

Expected savings from 4a: **516M** (0.167.2) + **105M** (cache) = **≈ 621M** on the home quota. After both: about 8830M − 621M ≈ **8210M of 10240M**.

### 4b. Later candidates (NOT proposed today; reconsider after the dates shown)

| Candidate | Size | Earliest date | Condition that must hold then |
|---|---|---|---|
| `~/.t3/runtime/versions/0.1.13-nightly.20261125.5245` | 495M | 2026-12-02 (7 days after last write) | not running, no `lru.json`/config reference, not the newest |
| `~/.t3/runtime/versions/0.1.13-nightly.20261125.5258` | 493M | 2026-12-02 | same |
| `~/.t3/runtime/versions/0.1.12-nightly.20261124.5209` | 494M | after the running T3 server (PID 1828515) restarts onto 0.1.14 | no process holding it open |
| `~/.vscode-server/cli/servers/Stable-661626d0e72f97806550790a98fb87116c9db825` | 694M | 2026-12-02 | `lru.json` no longer lists it (VS Code rewrites this, not us) |
| `~/.vscode-server/extensions/github.vscode-pull-request-github-0.180.0` | 9.6M | 2026-12-02 | `extensions.json` no longer references it |

Expected later savings if all of 4b are met: about **2.1 G** (≈ 2186M).

## 5. Doubts and open questions for the manager

1. **Codex `cache/` is a live writer.** `codex_apps_tools/…` and `codex_apps_server_info/…` were both written today (Nov 27), and PID 4058944 is running. Deleting the cache during a live session can cause a re-fetch or an error in that session. It is the brief's named item, so it is proposed, but I recommend running 4a's second command only after that app-server exits.
2. **Codex `selection-history`** lists 0.167.2 as a past selection. It is not a pointer (`current` and `auto-update-version` both name 0.172.0). If codex uses that file to offer a rollback, deleting 0.167.2 removes the rollback target. The manager should decide whether a rollback target is wanted.
3. **atime is weak evidence here.** Install-time atimes put many files inside the 7-day window, so the rule (c) signal is positive for every recent install. I did not rely on it alone. The decisions above rest on mtime, the running-process check and the registry/`lru.json` references.
4. **VS Code agent host PID 933793** runs a binary path that is not on disk (only its `.cli.*.log` remains). I found no file to delete for it, but I could not confirm how that build was removed.
5. **VS Code `lru.json`** lists two server builds (`Stable-dcd3ad6e…`, `Stable-c4453f8e…`) that are absent on disk. It is stale. I did not edit it.
6. **Other login nodes.** `ps` and `lsof` here cannot see processes on other NOTS login nodes. The codex 0.167.2 check is still sound because atime is shared over NFS: zero files of that release were accessed in the last 7 days, from any node.
7. **Brief vs. rules.** The brief expects older builds under `cli/` and older runtimes to go. The keep rules protect all of them today. This is a result, not an error: those candidates are in §4b with dates.

## 6. Keep list (tooling)

KEEP: `~/.vscode-server` — `cli/servers/Stable-8a14f0cc…`, `cli/servers/Stable-661626d0…`, `code-8a14f0cc…`, `cli/lru.json`, `cli/agent-host-*`, `extensions/` (all 17 entries incl. both PR versions and `extensions.json`, `.obsolete`), `data/`.
KEEP: `~/.t3` — `runtime/versions/0.1.12…` (running), `0.1.13-…5245`, `0.1.13-…5258`, `0.1.14…` (newest), `userdata/`, `ssh-launch/`, `caches/`, `usage-host-id`, `worktrees/`, `scratch/`.
KEEP: `~/.codex` — `packages/standalone/current`, `…/releases/0.172.0…` (running, current), `auth.json`, `config.toml`, `logs_2.sqlite`, `sessions/`, `archived_sessions/`, `state_5.sqlite`, `thread_history_1.sqlite`, `goals_1.sqlite`, `memories_1.sqlite`, `queue_1.sqlite*`, `models_cache.json`, `plugins/`, `skills/`, `db-backups/`, `tmp/`, `.tmp/`, `shell_snapshots/`, `app-server-control/`, `ipc/`.
