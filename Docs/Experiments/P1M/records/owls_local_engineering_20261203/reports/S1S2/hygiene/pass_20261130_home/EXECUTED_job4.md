# Job #4: executed (2026-11-30, loginx3, 22:39:47Z to 22:39:54Z)

This pass carried out items 1–9 of `INVENTORY_job4.md`, all signed off by the manager. The script is `j4exec.sh` and
its log is `j4exec.out`.

## Checks before each rm

- **Every item:** no fb31 process on loginx3 referenced the path through its exe, cwd, maps, fds or cmdline.
- **T3 items:** no `ssh-launch/*/run-t3.sh` named the version. The live server had not restarted: its `server.log`
  still had exactly one "Listening" line (the 11-24 server, running 5209). After the deletions the launchers name
  5479 and 5492.
- **VS Code items 3–4:** no loginx3 process referenced `8a14f0cc`.
- **Result:** nothing was skipped. Every path was confirmed gone after its `rm`.
- **Noise in the log:** the `/proc/<pid>/cmdline: No such file` lines come from short-lived helper processes of the
  check itself. They are harmless.

## Quota

**8,800M → 6,781M** of 10,240M.

## Removed, by category (MB)

| category | items | MB |
|---|---|---|
| T3 runtimes | 0.1.14-…5413 (516), 0.1.14-…5465 (517) | 1,033 |
| VS Code old build | `cli/servers/Stable-8a14f0cc` (687), `code-8a14f0cc` CLI (34) | 721 |
| VS Code extension cache | `data/CachedExtensionVSIXs/*` (4 VSIX) | 190 |
| VS Code logs | `data/logs`: 9 older dated dirs (kept 20261128T103054) | 11 |
| Codex caches | `plugins/cache` (56), `cache/codex_apps_*` (4) | 60 |
| Claude old server build | `remote/srv/87375cc7…` | 9 |
| package cache | `~/.cache/lmod` | 8 |
| **total** | | **2,032** |

## Biggest remaining (MB)

| item | MB |
|---|---|
| VS Code extension `openai.chatgpt-26.51120.41243` | 1,061 |
| `~/SMC-BVS` (project, off limits) | 921 |
| VS Code current server `Stable-661626d0` | 694 |
| T3 5492 | 517 |
| T3 5479 | 517 |
| Codex packages 0.172.0 | 504 |
| T3 5209 (live) | 494 |
| VS Code extension `anthropic.claude-code-2.1.332` | 396 |

## Kept (agreed with the manager)

| item | MB | reason |
|---|---|---|
| `~/.claude/remote/ccd-cli` 2.1.330 | 364 | the only CLI build |
| `~/.gemini` (bin) | 269 | out of scope |
| `~/.codex/db-backups` | 26 | unclear category |
| `~/.t3-recovery` | 12 | diagnostic dump; unclear category |
| `~/.local/lib` | 72 | pip packages |
| T3 5209 | — | live |
| T3 5479, 5492 | — | named by the current launchers |
| VS Code 661626d0 and its extensions; Codex 0.172.0 | — | current builds |

## Session stores (whole-folder `du -s`, MB; never listed)

| store | MB |
|---|---|
| `~/.t3/userdata` | 111 |
| `~/.vscode-server/data/User` | 17 |
| `~/.claude/projects` | 3 |
| `~/.codex/sessions` | 2 |
| `~/.claude/{sessions,session-env,file-history,backups}` | ≤ 1 each |
| `~/.claude/remote/session-folders` | ≤ 1 |
| `~/.codex/archived_sessions` | ≤ 1 |

Together they would free about 135M at most.
