# Is island 16 systematically flagged? (lead, 2026-12-01; files only; no new fit)
Records: `…/records/p1m_s1/<run>/` (`…` = /home/fb31/Bayesian-Variable-Selection/_local/engineering): island_*.bin.json
(`r`, `seed`, `logZ`), result/result.json (`ess.per_island` min ESS/N), collect/timing.json (`islands.per_island` node,
start, elapsed), eval.bin.json (`pip.island_spread`). Engine addressing: INTERFACES.md §RNG at p1m-freeze-F2.

| fit (all R′ 16) | lowest min-ESS islands | island 16: ESS rank / log Z rank (z vs other 15) | island 16 node, elapsed |
|---|---|---|---|
| 1M SNR 3 shuffled | **16 (0.241)**, 1 (0.794), 9 (0.802) | 1 / 2 (+1.48) | bb3u25c1, 864 s (island 1: 902 s) |
| 1M SNR 2 shuffled | **16 (0.311)**, 11 (0.569), 5 (0.571) | 1 / 1 (+5.35) | bb3u18c1, 815 s (island 1: 818 s) |
| 1M SNR 3 index order | 15 (0.821), 8, 11 | 7 / 4 (+0.63) | bb4u20c1, 545 s |
| R1a p 5,000 | 6 (0.819), 8, 1 | 4 / 3 (+1.18) | bb3u13c1, 36 s |
| R1b p 10⁵ | 2 (0.836), 15, 3 | 9 / 4 (+0.64) | bb3u13c1, 75 s |
| R1c p 10⁵ shuffled | 3 (0.743), 7, 6 | 11 / 3 (+1.08) | bb6u11g1, 109 s |

Candidate causes, checked:
- **Seed derivation:** all islands of a fit share the fit seed (e.g. 501901001, 501902001: different per rung); island r enters
  the Philox key as `key[1] bits 0–19 = r` (< 2²⁰; final islands 1…R′, pilot 0, diagnostic islands use another iter/role),
  a bijection, so island 16 has its own stream with no overflow or collision (INTERFACES.md address table; test
  `i5_multi_rebuild_calibration_and_final` covers 16 final islands). The two flagged fits have different seeds, so their
  island-16 streams share nothing but the value r = 16 in the key. No mechanism.
- **Node:** island 16 ran on three different nodes in the three 1M fits (above); flagged on two, not on the third. No.
- **Input-load stall:** none on island 16 in either flagged fit (elapsed 864 / 815 s, same as island 1); the only stall was
  index-order island 2. No.
- **Group assignment:** islands do not have groups; all 16 read the same setup.bin, calib.bin and grid. N/A.
- **Array %8 / start order:** island 16 starts last in every fit (it does in all 6), but is flagged in only 2. Start order
  cannot change an island's numbers (an island is a deterministic function of data, setup, grid, N, L, Hm, seed, r). No.
- **Frequency:** island 16 is the lowest in 2 of 6 fits (both shuffled 1M fits), mid-pack in the other 4. That the same island
  is lowest in two given fits has chance 1/16 ≈ 6 % (post hoc), so this is weak evidence.

**Verdict: chance; no systematic cause found.** Even if it were systematic, the PIPs/selection are protected by the measured
island agreement (max PIP range across islands 0.0073 SNR 3 shuffled, 0.0010 SNR 2 shuffled; eval.bin.json
`pip.island_spread`) and π̂ is only affected through log Ẑ (SNR 2: 0.328 vs 0.350 without island 16; LOWESS_CHECK_snr2).
**Tripwire:** if island 16 is again the lowest-ESS island at SNR 1.5 (chance 1/16 again; 3 in a row ≈ 0.4 %), treat it
as systematic and propose a hold before SNR 1 (an equal-seed rerun of one island is the test; needs a go).
