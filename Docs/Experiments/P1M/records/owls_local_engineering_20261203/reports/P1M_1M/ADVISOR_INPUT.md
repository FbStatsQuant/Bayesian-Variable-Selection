# Fable advisor input (HQ, 2026-11-30; recommendations, not approved)
Relayed by the Eng v2 manager; copied verbatim; local, not in git. Linked from LEAD_READY.md.

---
(1) Data: a file in raw.bin + truth.json form from an outside generator. Use the AR recursion x_j = 0.6 x_{j−1} + 0.8 ε_j, which gives "S1's law", not S1's exact numbers. Cross-check one p = 5000 S1 dataset: v3.1.1 and the engine must give equal model scores.
(2) Rehearsal: run the engine on S1 files at p = 5000 and p = 1e5 first. The engine has never seen 10 adjacent truths with mixed signs. Then the 1M ladder at SNR 3, 2, 1.5, 1; add 1.25 and 0.5 if budget remains.
(3) Particles: keep N = 2,500 for the ladder. Before the 20-seed study, compare N = 2,500 with N = 1e4 at p = 1e5 on a boundary-SNR dataset.
(4) Budget: ladder cap 3,000 core-h. Stop any fit at about 700 billed core-h, and re-quote after SNR 3.
(5) Input wait: fix it first, using node-local staging with one hash per node; the %8 throttle is the fallback. Test it in the rehearsal.
Also:
- Index-order check: fit a column-permuted copy at p = 1e5.
- Each fit: always score S0 with the engine and report the log-posterior gap to the HPM. On one hard rung, repeat with a second sampler seed.
- Record the S1 diagnostics set, plus the max null z-score and the β_min ratio.
- 2 × 20 study: SNR 2 and the boundary rung, pre-registered. It needs about 18k core-h, which only fits if the I/O fix works.
- NOTS: keep data regenerable for the 14-day purge, with hashes on Owls; generate inside a Slurm job; size the n = 500 setup wall limit; one fit at a time under the 1,536 cap.
---
