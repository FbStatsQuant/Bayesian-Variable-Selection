# Theorem 4 (protocol run), phase 1, round 1: brief to both provers (Prover-F4, Prover-A4)

You are one of two independent provers. You must not see the other prover's draft, and they must not see yours.
The same two provers serve the whole Theorem 4 cycle under the protocol.

**Binding protocol:** `Docs/HQ/THEORY_PROTOCOL.md` (main). Read it first: credibility rule, phase 1, ledger.

## Scope
Theorem 4 (Monte Carlo error of the SMC-BVS sampler, consistency of the SMC estimates as $N$ grows) is FINAL:
`Theory_work/Dept/smcthm/THM4.md` on `origin/dept/theory-smcthm` at 7eda85a2 (`git show 7eda85a2:Theory_work/Dept/smcthm/THM4.md`).
The full pipeline record is under `Theory_work/Dept/smcthm/T4_PIPE/` on that branch (read only if useful).
**Phase 1 is the main work:** the provisional statement (the final one, or an improved one, with reasons), every
assumption, and a proof sketch showing where each is used, with each assumption's credibility routed under the
protocol's three tests (Literature, Fundamental, Empirical).

**The assumptions are the ideal-algorithm setting:** exact arithmetic; ideal random numbers; an uninterrupted run; a
calibration frozen before the final run; multinomial resampling at every step; independent moves per particle; moves
that leave each tempered law invariant; a finite model space; independent islands (where used). Add any other
assumption the proof needs; drop any it does not. **Each assumption also needs an engine-conformance check:** does the
v3 engine (`Scripts/SMC_BVS/core`, tag `method-v3.1.1-listpip`) conform, with file and line references? Where a claim
is made for the 1M engine, check it too; otherwise say plainly that the 1M engine is not covered.

## Ledger
`Theory_work/LEDGER.md` on main. L-11…L-16 = THM4 §1.5 idealisations (I1)–(I6); L-17…L-21 = THM4 §2 conventions.
L-01…L-10 = A1…A10 (Theorems 1–3; Theorem 4 should not need them). The Theorem 4 team owns rows L-11 onward. Tag
each assumption `uses L-xx`, `NEW`, or `CHANGES L-xx` (say exactly what changes). Rows that are scope statements rather
than assumptions may be proposed for removal, with reasons.

## Deliverable
1. **Statement** (final or improved), readable on its own; any change from THM4.md listed with its reason.
2. **Assumptions:** tag; credibility route (Literature: exact reference with theorem number, a separate Sonnet verifier
   will read it, do not mark it verified; Fundamental: why; Empirical: the property and a pass threshold, but note that
   no experiment runs unless HQ approves one); engine conformance (v3, and 1M if claimed).
3. **Proof sketch** showing where each assumption is used (every assumption used).
4. **Open points; unreachable sources** (full reference + DOI).

## Rules
- Write ONLY your output file (named in your task). Do not read the other prover's file or anything else in
  `Theory_work/Dept/t4/phase1/` except this brief. Do not commit or push.
- Markdown with LaTeX math; lean wording. Repo is public: no PDFs, nothing from `Papers/Own_work`, no secrets.
- No NOTS use; no compute beyond small local checks (minutes).
- Reply with the path and a 5-line summary (statement change if any, assumptions by tag, credibility routes, conformance gaps).
