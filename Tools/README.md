# Tools

Run from the repository root.

| Script | What |
|---|---|
| `where.py <old path>` | the new path of a file or folder moved in December 2026; `--verify` checks that no file was lost |
| `inventory.py --write` / `--check` | refresh the folder tables in `INVENTORY.md` / find files nobody described |
| `check_links.py` | links in the index documents |
| `check_frozen.sh` | checksums of the October campaign and of METHODOLOGY_v3 |
| `prepush_scan.sh` | scan for secrets, private data and PDFs before a push; reads the two allow-lists beside it |
| `check_continuity.py` | HQ handoff preflight (Python 3.9+). Use `--ci` for public checks without the private roster. |

GitHub runs the first four on `main` and on pull requests (`.github/workflows/repo-check.yml`).
