# T-gate ruling, shuffled 1M SNR 3 (lead, 2026-12-01; local, not in git)
Hold: ops predicted 679.4 (606 without the island-2 stall) > 600 for T = 34, by scaling the WHOLE index-order island cost
by (T+13)/25. Source: records/p1m_s1/L_p1e6_c901_snr3_r01/{collect/cost.json, island_*.bin.json}.
Index-order islands (T 12, 25 sweeps), per island means: sampling (`seconds.island`) ≈ 375 s; engine load ≈ 87 s; other
engine ≈ 35 s; pre-engine wait 247.5 s incl. island 2's 1,640-s stall, ≈ 155 s without it. Only sampling scales with T+13.
Model at T 34 (47 sweeps): 375 × 47/25 ≈ 705 + 87 + 35 + 155 ≈ 982 s elapsed × 96 CPUs ≈ 26.2 core-h/island → 16 × 26.2 ≈ 419.
Fit total ≈ 58.8 (so far) + 419 + 23.1 (merge+eval measured) ≈ 501; with one island-2-type stall (+44) ≈ 545. < 600.
Check against p 1e5: R1b→R1c T 7→24 ((T+13) ×1.85) raised island engine time only ×1.5 (60 → 90 s): fixed costs dilute.
RULING: release the held array 3015179 (2-h partition rule applies). Kill lines unchanged: K3 cancel at 700 (HQ), K2 engine
time, running island > 45 min alert. Residual risk: an island near the 0:45 limit if a 27-min load stall recurs
(~827 s engine + 1,640 s ≈ 2,467 s < 2,700 s); a TIMEOUT would be reported as a STOP. Gate formula for later rungs:
use this split model (fixed + sampling × (T+13)/25 + measured pre-engine wait), not whole-island scaling.
