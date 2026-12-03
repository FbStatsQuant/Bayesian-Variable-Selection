# Job #4 (owner order via HQ, 2026-11-30): NOTS home, clean as much as possible. Read-only inventory.

Raw outputs: `j4inv.out`, `j4inv2.out` (scripts `j4inv.sh`, `j4inv2.sh`).
- **Node:** loginx3, 22:37Z.
- **Quota:** 8,800M of 10,240M. It was 8,264M at 22:31Z; T3 installed nightlies 5479 (22:36Z) and 5492 (22:29Z) since then.
- **Session stores:** measured only as whole-folder `du -s`, never listed.

## Proposed list (sent to the manager for sign-off)

| # | category | path | MB | why it is not needed to run |
|---|---|---|---|---|
| 1 | T3 runtime | `~/.t3/runtime/versions/0.1.14-nightly.20261128.5413` | 516 | No current launcher names it (0b17ae89 → 5479, d0aed50e → 5492). It is not the live server's version (5209). |
| 2 | T3 runtime | `~/.t3/runtime/versions/0.1.14-nightly.20261130.5465` | 517 | Same reason as #1. |
| 3 | VS Code old build | `~/.vscode-server/cli/servers/Stable-8a14f0cc1b08d531eb83255ea3764ae22aa932b5` | 687 | The current build is 661626d0 (1.148). loginx1 and loginx2 cannot be checked. |
| 4 | VS Code old CLI | `~/.vscode-server/code-8a14f0cc1b08d531eb83255ea3764ae22aa932b5` | 34 | An old version. The same caveat applies, and the agent host on another node might run it. |
| 5 | VS Code extension cache | `~/.vscode-server/data/CachedExtensionVSIXs/*` | 189 | Cached VSIX downloads. The installed extensions stay. |
| 6 | VS Code logs | `~/.vscode-server/data/logs/<9 older dated dirs>` | ≈ 4 | The newest dir is kept. |
| 7 | Codex caches | `~/.codex/plugins/cache`, `~/.codex/cache/codex_apps_*` | 56 + 3 | Not open. The live app-server binary (0.172.0) stays. |
| 8 | Claude old server build | `~/.claude/remote/srv/87375cc7c944eb9d45c8d9267edc70a4b4827961` | 9 | The live server is `srv/e7672c0a…`. |
| 9 | package cache | `~/.cache/lmod` | 8 | A module cache that is rebuilt on use. |

**Total:** about 2,023M, which would leave about 6,780M. Without #3 and #4: 1,302M, leaving about 7,500M.

## KEEP

- **Claude:** `~/.claude/remote/ccd-cli/2.1.330-3cc8a8679c34` (364M). It is the only Claude CLI build, used by the remote server.
- **Out of scope:** `~/.gemini/bin` (269M).
- **Unclear category:** `~/.codex/db-backups` (26M); `~/.t3-recovery` (12M, a diagnostic dump from 10-22).
- **Needed to run:** `~/.local/lib` (72M, pip packages).
- **T3 runtimes:** 5209 (live), 5479 and 5492 (named by the current launchers).
- **Current builds:** VS Code 661626d0 with its extensions; Codex packages 0.172.0.

## Session stores (whole-folder `du -s`, MB)

| store | MB |
|---|---|
| `~/.t3/userdata` | 111 |
| `~/.vscode-server/data/User` | 17 |
| `~/.claude/projects` | 3 |
| `~/.codex/sessions` | 2 |
| `~/.claude/{sessions,session-env,file-history,backups}` | ≤ 1 each |
| `~/.claude/remote/session-folders` | ≤ 1 |
| `~/.codex/archived_sessions` | ≤ 1 |

These stores hold about 135M in total.
