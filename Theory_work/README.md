# Theory_work: the theory program

Owner: Theory department (HQ for the HQ files marked below). Rules: [`../POLICIES.md`](../POLICIES.md). Pipeline:
`Wave3/PROTOCOL_v4.md`; goals and readability: `Wave3/PROGRAM.md`; claim registry and its tools:
[`INFRA/README.md`](INFRA/README.md), `INFRA/LIFECYCLE.md`.

| Path | What | State |
|---|---|---|
| [`INFRA/`](INFRA/README.md) | claim registry, lifecycle, CI (`ci/run_ci.py`), tools, issues, paper assembler | live |
| `Wave3/` | adopted program: `PROGRAM`, `PROTOCOL_v4`, tickets `W3-*`, `API_AUDIT/`, `ACCEPTANCE/`, `PRE_LEAN_PASS/`. **HQ files:** `HQ_NOW.md`, `HQ_DECISIONS.md`, `HQ_HANDOFF_V2.md`, `HQ_ADVISORS_2026-11-28/`, `HOLDS.md`, `WATCHDOG.md` | live |
| `Dept/` | Theory department working area: `BRIEF`, `QUEUE`, `LOG`, `DECISIONS`, `proofs_fix*`, `research/`, `song_assumptions/`, `wave2/` | live (branch `dept/theory*`) |
| [`State_of_Project/`](State_of_Project/README.md) | State of the Project v1.0/v1.1 and the machine-readable registry seed | reference |
| `Wave1/` | Wave 1 workers W1-GEN, W1-N1, W1-N3, W1-PXN | closed |
| `Wave1C/` | closure wave: `FINAL/` chapter, C-GROW, C-MIS, C-PACK, C-DLV, C-ENG (evidence) | closed |
| `Wave2/` | factor designs (W2-FAC-*), applicability map W2-APP, simulations W2-SIM, strategy review `SR/` | closed |
| `Pause_2026-11/` | notes from the 2026-11 pause: rerun spec, resume plan, scaling design v0 | reference |
| [`Old_Projects/`](Old_Projects/README.md) | archive of the old "New BVS Headquarters" thread | archive |
| `FOLLOW_UPS.md`, `PAPER_ARGUMENTS.md` | open follow-ups; arguments for paper claims | live |

Each `W<n>-<TICKET>/` folder is one ticket: `BRIEF`, `STATEMENT`, `lemmas/`, `numerics/`, `reviews/`, `LOG`.
Frozen evidence (`Wave1C/C-ENG/numerics/existing_suite/`, `core_copy/` folders) holds byte-for-byte copies of what ran:
do not edit or deduplicate it.
