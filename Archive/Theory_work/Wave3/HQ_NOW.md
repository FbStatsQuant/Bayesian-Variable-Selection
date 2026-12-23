# HQ now (resume card; HQ keeps this current)

> **Superseded by `Docs/HQ/OWLS_HANDOFF/` (12-11).**

Refreshed 2026-11-28. Rules: `POLICIES.md` (v2.0). Decisions and their history: `HQ_DECISIONS.md`. Entries older
than this refresh are in git history.

## CURRENT PRIORITIES (owner; see HQ_DECISIONS 2026-11-25 to 2026-11-28)
1. **Top priority: assumptions and proofs (Theory).** Done when (1) every assumption is accepted company-wide as
   reasonable and adequate, and (2) every targeted theorem (density, selection, misspecification) has at least a
   partial, promising, council-reviewed proof. Until then Theory gets accounts and agents first, with one dedicated
   Fable 5.2 (Claude Personal) and one Astra 6.2 adviser. Definitive proofs and Lean follow.
2. **Theory scope:** Song–Liang 1-to-1 only (true model, true distribution, misspecification). Other extensions wait
   until these have proofs and Lean code.
3. **Writing:** PAPER-DRAFT delivered (45 pp, writing/main df9da1e6, citation audit applied). Next pieces (Intro,
   Discussion, proof supplement, real data, ablation) wait for the owner's direction; Section 3 will follow Theory's
   final statements.
4. **Engineering:** idle. SMC-PERF closed (memo 1b319090: keep v3.1.1; fix E adopted; C1 recommended for S2-type data).
   Owner rulings pending: C1 deployment scope; an external expected-size prior. One-shot HYGIENE lead on 2026-12-01.
5. Simulation suite is S1 + S2 only. The p = 10⁶ project comes last.

## DEPARTMENTS / ACTIVE THREADS
From 2026-12-02 (owner order) all departments run as **v3 threads on the owner's desktop**, environment
`1fde6176-4453-43b0-82cc-70fda5110037`, project `9f3c29f1-84a2-4ede-ae7c-17ab9a0dc6a0`. Owls (shared, often out of
memory) is retired for agents. The move is tracked in `Docs/HQ/V3_TRANSITION.md`.

| thread | id | worktree | branch | manager model |
|---|---|---|---|---|
| SMC - Engineering v3 | `mcp:launch:5d79e41272f8ca580cbdaaebea7667b2e3c37444d0fad4162dc3e7f7c7fc06d3` | `C:\Users\felip\BVS-wt\ENGINEERING` | `exp/P1M` | Opus 5.5 high (Claude Work) |
| SMC - Theory v3 | `mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a` | `C:\Users\felip\BVS-wt\THEORY` | `dept/theory` | Opus 5.5 high (Claude Work) |
| SMC - Writing v3 | `mcp:launch:1916899cee44dc86f42630fdfef58ae559d12fd1e4f8818eb267a02e7a34705a` | `C:\Users\felip\BVS-wt\WRITING` | `writing/main` | Opus 5.5 high (Claude Work) |
| SMC - Lean v3 | `mcp:launch:a2b1bd3c5f64df3b995318a546e95f39047aed5512c82d19251e8d30900478fe` | `C:\Users\felip\BVS-wt\LEAN` | `lean/thm1` | Opus 5.5 high (Claude Work) |

Retiring v2 threads (Owls environment `b18966a3-98dd-4510-a488-d5dfb1650daa`): Engineering
`mcp:launch:81cb86a5dee3bab7b1224fda192e57da97f15ffbd65a7b15c351bf4bb92291c0`, Theory
`mcp:launch:9b7e3aec8c798b6db80b42cfd9a4c8a8235538d4ae909a408a45a6c955c7b3b9`, Writing
`mcp:launch:3533e1d6e710c91c7fe41094cfbeec715ffc82883e32a6386d64d9b4845b06e5`, Lean
`mcp:launch:4f9b6721d3caf4636d98bcc82548cbd4a201474fb3eac1ffa2b84dbaeae69338`. HQ settles them after phase 2 (owner order).

- **HQ:** `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`, desktop environment `1fde6176-4453-43b0-82cc-70fda5110037`,
  Claude Work, Opus 5.5 high.
- **Peer:** BNP Lean HQ, `mcp:0a4bc001-e5d5-40be-b36a-3d4f45984c49`.
- **HQ helpers (desktop):** Haiku transcriber (owner messages and rules → `Docs/HQ/OWNER/`, local branch `hq/owner-log`,
  not pushed until the owner confirms publishing his messages in the public repo); Sonnet repo organizer
  (branch `hq/repo-organize`, HQ merges).

## ACCOUNT ALLOCATION (owner sets; HQ relays to all managers)
- **Owner, 2026-12-02: every Claude manager and agent runs on Claude Work (`claudeAgent`)**: HQ, the department
  managers, leads, workers, reviewers and Fable seats. Claude Personal and Claude Third are not used for SMC. Codex
  seats stay on `codex`. Effort high at most.

## CODEX PACING LEVEL (owner sets): **1 (light pacing)** since 2026-11-16 late (owner: "let's have a surplus to burn when we actually need it"; Codex at 95% with the weekly reset in 6d20h). Previously 0.
