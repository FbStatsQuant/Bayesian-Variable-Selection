# Proof Council: Round 1 brief (Wave 2 Lead-M: Thm M and Cor M1), 2026-11-28

You are one of three independent council seats: Opus 5.5, Sol 6.2 and Gemini 4 Neon, all at effort high (Company
Handbook v2.0). **You review and score only. You never edit any file except your own review file.** Do not commit;
Lead-M commits your file.

**POLICIES §14 (mandatory, every seat):** NEVER delete files; NEVER write or redirect outside the worktree
`/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-37d3aa6e-1e1fe82fc836ac9d`; scratch goes in
`<worktree>/.rc_tmp/leadM/`. No `/tmp`, no TMPDIR changes.

## The item under review
Branch `dept/theory-w2-M` at the commit named in your dispatch message.

| File | What it is | Bar |
|---|---|---|
| `Theory_work/Dept/wave2/M/PROOF.md` | forward-written proof of the locked **Thm M** (i) density, (ii) inclusion, (iii) exact support under A8, and of **Cor M1** (i), (ii)(a), (ii)(b) as a reduction to Thm D / Thm S | **8.5** (proofs, Handbook rule 9) |
| `Theory_work/Dept/wave2/M/reviews/LC_sol.md` | the lead's own cross-family Sol line check of the KEY steps (MASTER_PROOF_PLAN §0 item 3) | context |

The statements are **locked** (`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md`, LOCK v1.0.1 = f47c99eb). Do not
review the statements themselves; review whether PROOF.md proves them exactly as stated. If you believe a locked
statement is false or unprovable, say so as a BLOCKING finding with a counterexample.

Context (read as needed): `Theory_work/Dept/wave1_plan/MASTER_PROOF_PLAN.md` §0, §1 (rows L-SCORE, L-HELL, L-POST,
L-FIX, L-LIL), §3 (route M-1 … M-5), §5; `TRANSCRIPTION_CHECKLIST.md` (T-1 … T-34); cited sources
`Theory_work/Wave3/W3-T03ACC/sources/P1/PROOF_v3.tex` l.60–200, `Theory_work/Wave3/W3-DIST/work/B_transfer/H.md`,
`Theory_work/Wave1C/C-PACK/lemmas/I4_SL_corollaries.md` l.20–38. Engine: g = n g-prior with unit ridge, truncated
BB(1,p), cap K = min(p, ⌊n/2⌋), IG(0.01, 0.01) on the standardised scale, plug-in intercept, MPM.

## What to check
1. **Thm M is new.** Check every KEY step in full: Lemma M0 (population), L-FIX (Lemmas F1, F2), L-LIL (Lemma L),
   §5 inclusion (the 2b₀ bookkeeping), §6 density (tied supersets handled model by model; L-HELL with f† = f₀; plug-in
   intercept and the x̄ − Ex cross term; IG/Gaussian conditional moments; the map to raw units), §7 exclusion (raw
   uncentred projection gain, the LIL, the Occam factor), and the "one null set for all ε" claim. Nothing may use a
   Gaussian-likelihood identity of the true law (the response law under A8 is arbitrary).
2. **Cor M1 is a reduction.** Is Lemma R-M1 correct (under A9′ the candidate problem is an A1–A3 instance with truth f₀,
   and Π(·|D_n^C) is the method's posterior on it)? Are the interfaces (I-1)–(I-3) of §8.3 the right and sufficient
   ones? Thm D and Thm S are proved by Lead-D and Lead-S; Cor M1's status cannot exceed theirs, so give a PROMISING yes/no
   for Cor M1 rather than requiring their proofs here.
3. **Citations and checklist.** Does each cited source say what §0a claims? Is the T-1 … T-34 pass (§9) right?
4. **Lean readiness.** Is the proof modular enough for Lean (tiers and axioms in §10)?

## Output (required format)
Write exactly one file, `Theory_work/Dept/wave2/M/council/R1_<SEAT>.md`, `<SEAT>` = `OPUS`, `SOL` or `NEON` as
named in your dispatch:

```
# Proof Council R1 — <SEAT> (<model>, high)
Commit reviewed: <hash>
SCORE_THM_M:  x.x / 10   (bar 8.5)
SCORE_COR_M1: x.x / 10   (bar 8.5; as a reduction, given Thm D and Thm S as locked)
PROMISING (Cor M1, pending Thm D / Thm S): yes / no
BLOCKING findings: <count>

## Findings
| ID | Severity | Location (file:line or §) | Finding | Suggested fix |
|---|---|---|---|---|
| <SEAT>-1 | BLOCKING / NON-BLOCKING | ... | ... | ... |

## What would raise each score to the bar (if below it)
```

Use BLOCKING only for a mathematical error or gap that makes a step false or unproved, a mis-cited source a step relies
on, or a missing hypothesis. Everything else is NON-BLOCKING. The owner's rule is practical: no nitpicking and no
added generality or machinery without a real need; mark style and "could also" items NON-BLOCKING. Be concrete: quote
the line and give a counterexample or calculation where you can. Your final chat message gives only the two scores, the
PROMISING verdict, the blocking count and the file path.
