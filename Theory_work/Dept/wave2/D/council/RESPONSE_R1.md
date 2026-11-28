# RESPONSE R1 — Thm D council round 1 (Lead-D, 2026-11-28)

The round reviewed PROOF.md v0.2 `63ca702a37856b38` at commit `7bf0a57e`.

**Scores.** Opus 9.3/9.0, Sol 9.5/9.2, Neon 9.3/9.2. No finding was blocking. Every seat gave PROMISING N/A, because all
judged the proof complete.

**Ruling (Manager).** PASS, with no R2.
- ADOPT: SOL-4 + OPUS-2 + NEON-1(3); SOL-5 + NEON-1(1,2); NEON-2; SOL-3.
- DECLINE: OPUS-1 (complexity), and the nitpicks OPUS-3/4/5, SOL-1/2, NEON-3/4.

The triage is in `TRIAGE_R1.md`.

**Process.**
- Lead-D drafted F1–F4 in `FIX_R1_lead.md`.
- Astra wrote the final text for F1–F3, its remit, and cross-checked F4 (`XFIX_R1_astra.md`).
- Fable wrote the final text for F4, its remit, and cross-checked F1–F3 (`XFIX_R1_fable.md`).
- It took one exchange and there was no disagreement.

The bound, the constants, the thresholds and every proof step of v0.2 are unchanged.

| Fix | Findings | Change | Written by | Agreed by |
|---|---|---|---|---|
| F1a | SOL-4 | PROOF.md §1 note: Thm D uses display (1.1) and the good event of its proof (`DIST12.md` §D.4) | Lead | Astra, Fable |
| F1b | NEON-1(3) | §8 D-3.1 row adds (c) and its tiers | Lead | Astra, Fable |
| F1c | OPUS-2, SOL-4 | §8 assembly row states the tier-3 DIST-1 good-event lemma: costs $e^{-t}$, $2e^{-t}$, $2e^{-t/2}$ for $\mathcal T_{1,t}^c$, $\mathcal I_t^c$, $G_t\cap\mathcal H_t^c$, and the posterior bound on the intersection | Astra (cost of $G_t\cap\mathcal H_t^c$, not $\mathcal H_t^c$); Fable (the $(n,t)$-range clause) | Fable, Astra, Lead |
| F2 | SOL-5, NEON-1(1,2) | §8 DIST-1 row now matches `LEAN_PLAN.md` §2: H uses G1(a); T derives Prop. R (P5 removed); X uses G1(b), P1, P2, P4 and T01 | Lead | Astra, Fable |
| F3 | NEON-2, SOL-5 (L-DES part) | L-DES §6 Lean note: a 1/10-net with at most $21^{1+q'}$ points, proved in Lean; two-sided Chernoff tails; P3 is Bernstein only. The header tier note is aligned too | Lead | Astra, Fable |
| F4 | SOL-3 | §6.2 states DIST-1's range in $M$, namely $M\le C_\star^2\sqrt n/\log n$. The proof's $M\le\sqrt n/\log n$ is stricter ($C_\star>1$), implies that range, and also feeds L-DES (P) and ($\beta$) | Fable | Astra, Lead |

**Open.** Nothing. PROOF.md and the shared lemmas are now at v1.0.
