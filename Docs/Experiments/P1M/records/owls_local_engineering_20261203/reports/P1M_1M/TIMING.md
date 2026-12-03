# P1M 1M timing log (UTC; local, not in git). Owner-mandated milestones.
| event | UTC | source |
|---|---|---|
| T_go (owner GO ALL IN, relayed by HQ via manager) | 2026-11-30T21:27:19Z | manager message |
| lead active (received GO) | 2026-11-30T21:27:45Z | Owls date -u |
| proposal v3 ready, sent to manager (adviser 8/10) | 2026-11-30T21:46:45Z | Owls date -u |
| T_approved (HQ approved PROPOSAL v3; relayed by manager) | 2026-11-30T21:47:32Z | manager message |
| ops: NOTS batch p1m_s1 deployed to /scratch/fb31/SMC-BVS/_deploy/p1m_s1 (home untouched; F2 COPYBIN verified) | 2026-11-30T22:11:50Z | deploy.sh |
| R1a: attempt 1 FAILED in 2 s (datagen 3011164; env_r.sh lacked `module use`; fixed; ~0 core-h; same for the 1M datagen 3011236) | 2026-11-30T22:17:22Z | exits.jsonl |
| R1a: first Slurm start (datagen 3011253, partition scavenge) | 2026-11-30T22:20:09Z | sacct Start |
| R1a: queue wait per stage (Start - Eligible), all in scavenge | datagen 35 s, setup 23 s, calibrate 23 s, islands mean 20 s (max 32 s; array held until the T gate 22:24:28Z), merge 14 s, eval 19 s | sacct |
| R1a: data generated (datagen end) | 2026-11-30T22:20:19Z | sacct End; md5 c52f450a... = the S1 record (R 4.5.2) |
| R1a: engine start (setup start) / engine end (merge end) | 2026-11-30T22:20:43Z / 2026-11-30T22:27:05Z | sacct Start / End |
| R1a: selection written (eval.bin.json) | 2026-11-30T22:27:44Z | file mtime |
| R0: engine eval-only vs v3.1.1 v3_score, 8 models: PASS, max abs dF = 0.0 (evalonly 3011397, r0score 3011401 done 22:32:09Z) | 2026-11-30T22:32:09Z | exits.jsonl, rescore/R0/identity.json |
| 1M SNR 3 (cell 901): first Slurm start (datagen 3011278, partition long), queue wait 10 s | 2026-11-30T22:20:07Z | sacct |
| 1M SNR 3 (cell 901): data generated (datagen end; card PASS; R gen 114 s peak 9.7 GB, writer 25 s, card 17 s, diag 29 s) | 2026-11-30T22:23:19Z | sacct End, datagen_peaks.jsonl |
| R1a: first job submitted / (a) literal end-to-end / (b) stated length / (c) running union / waiting (b-c) / island array held (submit -> T-gate release) | 22:19:34Z / 491 s / 497 s / 181 s / 316 s / 283 s | records/p1m_s1/R1a.../collect/timing.json |
| R1b: first job submitted (datagen, partition scavenge) | 2026-11-30T22:35:01Z | submissions.jsonl |
| R1b: first Slurm start 22:35:06Z; queue waits (Start-Eligible, max): datagen 5 s, setup 25 s, calibrate 35 s, islands 71 s, merge 23 s, eval 27 s; all in scavenge | 2026-11-30T22:35:06Z | sacct |
| R1b: data generated (datagen end) / engine start (setup start) / engine end (merge end) | 22:35:45Z / 22:36:13Z / 22:54:19Z | sacct |
| R1b: selection written (eval.bin.json) | 2026-11-30T22:55:18Z | file mtime |
| R1b: (a) literal end-to-end / (b) stated length / (c) running union / waiting (b-c) / island array held (submit 22:35:13Z -> release 22:44:39Z, T 7) / peak concurrent islands | 1217 s / 1250 s / 811 s / 439 s / 566 s / 8 (scavenge) | collect/timing.json |
| R1b: billed 37.3 core-h; islands mean elapsed 118 s, engine 60 s, pre-engine wait mean 58 s (%8) | | collect/cost.json |
| R1c: first job submitted (datagen, scavenge) | 2026-11-30T23:00:06Z | submissions.jsonl |
| R1c: selection written (eval.bin.json) | 2026-11-30T23:20:32Z | file mtime |
| R1c: (a) / (b) / (c) / waiting (b-c) / island array held (T 24) / peak concurrent islands | 1227 s / 1258 s / 835 s / 423 s / 582 s / 8 (scavenge) | collect/timing.json |
| R1c: billed 42.5 core-h; islands mean elapsed ~135 s, engine mean 90 s, pre-engine wait mean 45 s | | collect/cost.json |
| 1M SNR 3 (cell 901): datagen job submitted (sbatch; the FIRST job of this fit; the chained setup..eval are NOT submitted) | 2026-11-30T22:19:57Z | submissions.jsonl |
| 1M SNR 3 index-order (cell 901): chain submitted; FIRST CHAINED JOB (setup) submitted | 2026-11-30T23:30:57Z | submissions.jsonl (datagen was 22:19:57Z, DATA_OK 22:23:19Z) |
| 1M SNR 3 index-order: job ids / partitions: setup 3013856 long, calibrate 3013859 long, islands 3013862 commons (HELD, array 1-16%8), merge 3013865 long, eval 3013874 long | 2026-11-30T23:31:10Z | submit_fit.sh (earliest test-only estimate; islands commons by rule) |
| 1M SNR 3 SHUFFLED (cell 901, perm seed 20261130): datagen 3013877 submitted (long) | 2026-11-30T23:31:22Z | submissions.jsonl |
| 1M SNR 3 SHUFFLED: datagen 3013877 (long) ended; card PASS; data generated | 2026-11-30T23:36:46Z | exits.jsonl (writer 130 s incl. the permuted pass; card 19 s; diag 18 s). X/y orig sha256 = 32cbf119/dfe57fb4; perm seed 20261130; perm.i32 md5 3119381e..., perm_inv.i32 md5 8ccae9db... |
| 1M SNR 3 index-order: T gate (T 12, predicted 207.6 core-h) -> island array 3013862 released; moved commons -> long (test-only 2-h rule) | 2026-12-01T00:37:59Z | watch.log |
| 1M SNR 3 index-order: eval.bin.json written (selection written); fit billed 404.0 core-h | 2026-12-01T02:17:xxZ (file mtime; exact in collect/timing.json) | sacct, watcher DONE alert 02:20:25Z |
| 1M SNR 3 SHUFFLED: chain submitted; FIRST CHAINED JOB (setup 3015173 long) submitted | 2026-12-01T02:21:00Z | submissions.jsonl |
| 1M SNR 3 SHUFFLED: job ids / partitions: setup 3015173 long, calibrate 3015176 long, islands 3015179 commons (HELD, 1-16%8), merge 3015182 long, eval 3015185 long | 2026-12-01T02:21:11Z | submit_fit.sh |
| 1M SNR 3 INDEX-ORDER FIT, collected (records/p1m_s1/L_p1e6_c901_snr3_r01/collect/timing.json): first job submitted (datagen) | 2026-11-30T22:19:57Z | submissions.jsonl |
| index-order: first chained job (setup) submitted / eval.bin.json written | 2026-11-30T23:30:57Z / 2026-12-01T02:17:05Z | submissions.jsonl, file mtime |
| index-order: (a) literal end-to-end | 14228 s (3.95 h) | timing.json |
| index-order: (b) stated length = datagen running 192 s + (first chained submit -> eval.bin.json) 9968 s | 10160 s (2.82 h) | timing.json |
| index-order: (c) running time = union of all job intervals; waiting = (b)-(c) | 10031 s (2.79 h); 129 s | timing.json |
| index-order: queue wait (Start - Eligible) max per stage, all on long: datagen 10 s, setup 9 s, calibrate 165 s, islands max 2690 s / mean 1248 s (4 wide: QOS 384 CPUs), merge 2 s, eval 9 s | | sacct |
| index-order: island array held (submit 23:31:03Z -> T-gate release 00:37:57Z, T 12, moved commons->long by the 2-h rule) | 4014 s held | watcher, timing.json |
| index-order: peak concurrent islands 4 (all long; nodes bb3u13c1, bb4u18c1, bb4u21c1, bb5u26c1); first island start 00:38:06Z, last island end 01:31:54Z | | sacct |
| index-order: stage running (union), CPUs, billed core-h: setup 2972 s 48 CPU 39.63; calibrate 872 s 96 CPU 23.25; islands 3228 s (16 x 96 CPU, 6 nodes) 317.79; merge 2546 s 32 CPU 22.63; eval 221 s 8 CPU 0.49; datagen 192 s 4 CPU 0.21; TOTAL 404.0 | | collect/cost.json |
| index-order: island engine seconds.total min/mean/max 413/497/739; elapsed mean 745 s; pre-engine wait mean 248 s (island 2: 2165 s elapsed, engine 525 s) | | collect/cost.json |
| index-order: peak MaxRSS GB: datagen 11.9, setup 26.1, calibrate 57.3, island 44.1, merge 87.4, eval 9.7 | | sacct MaxRSS |
| 1M SNR 3 SHUFFLED: T gate HOLD (T 34, billed 58.8, predicted 679.4 by the measured model) -> lead RULING (split model) -> island array 3015179 MANUALLY RELEASED (moved commons->long by the 2-h rule) | 2026-12-01T03:32:12Z | watch.log, TGATE_RULING_shuffled_snr3.md |
| 1M SNR 3 SHUFFLED FIT, collected (records/p1m_s1/L_p1e6_c901_snr3_perm_r01/collect/timing.json): first job submitted (datagen 3013877) | 2026-11-30T23:31:22Z | submissions.jsonl |
| shuffled: first chained job (setup 3015173) submitted / eval.bin.json written | 2026-12-01T02:21:00Z / 2026-12-01T05:22:22Z | submissions.jsonl, file mtime |
| shuffled: (a) literal end-to-end (includes waiting for the serial turn behind the index-order fit) | 21061 s (5.85 h) | timing.json |
| shuffled: (b) stated length = datagen running 308 s + (first chained submit -> eval.bin.json) 10883 s | 11191 s (3.11 h) | timing.json |
| shuffled: (c) running time (union of all job intervals); waiting = (b)-(c) | 10585 s (2.94 h); 606 s | timing.json |
| shuffled: queue wait (Start - Eligible) max per stage, all long: datagen 18 s, setup 31 s, calibrate 9 s, islands max 3707 s / mean 1745 s (4 wide), merge 3 s, eval 6 s | | sacct |
| shuffled: island array held (submit 02:21:06Z -> release 03:32:12Z, manual by ruling after the T-gate HOLD at 03:22:37Z; T 34, measured-model prediction 679.4, split-model 501); moved commons->long by the 2-h rule | 4266 s held | watcher, timing.json |
| shuffled: peak concurrent islands 4 (long; bb3u18c1, bb4u15c1, bb4u21c1, bb5u14c1; 7 nodes over the array); first island start 03:32:15Z, last island end 04:48:24Z | | sacct |
| shuffled: running (union) / CPUs / billed core-h: setup 2807 s 48 CPU 37.43; calibrate 790 s 96 CPU 21.07; islands 4569 s (16 x 96) 420.35; merge 1823 s 32 CPU 16.20; eval 288 s 8 CPU 0.64; datagen 308 s 4 CPU 0.34; TOTAL 496.0 | | collect/cost.json |
| shuffled: island engine seconds.total min/mean/max 603/746/893; elapsed mean 985 s, max 1549 s; pre-engine wait mean 240 s; peak MaxRSS GB: datagen 11.9, setup 26.1, calibrate 54.1, island 47.0, merge 87.2, eval 9.8 | | collect/cost.json, sacct |
| PHASE 4 SNR 2 SHUFFLED (cell 902): datagen 3016339 (long) submitted / done (card PASS, R gen 79 s, writer 42 s, card 18 s) | 2026-12-01T05:29:42Z / 2026-12-01T05:32:53Z | submissions.jsonl, DATA_OK |
| SNR 2 SHUFFLED: orig X sha256 7689311b..., y fad85670..., md5 384177e6...; permuted X_sha256 1ead26b1...; perm seed 20261130, perm.i32 md5 3119381e... / perm_inv.i32 md5 8ccae9db... (same as SNR 3); max null abs z 5.254, beta_min ratio 4 | | datareport |
| SNR 2 SHUFFLED: chain submitted; FIRST CHAINED JOB (setup 3016387 long) 05:33:02Z; calibrate 3016390 long, islands 3016393 commons (HELD), merge 3016396 long, eval 3016399 long | 2026-12-01T05:33:02Z | submissions.jsonl |
| PHASE 4 SNR 1.5 SHUFFLED (cell 903): datagen 3016618 (long) done, card PASS; orig X sha256 a8f01337..., md5 0d17b7a3...; permuted X_sha256 d885244e...; perm md5s as SNR 3; max null abs z 5.024; beta_min ratio 3 (run early, chain waits for the SNR 2 gate) | 2026-12-01T05:57:41Z | DATA_OK |
| PHASE 4 SNR 1 SHUFFLED (cell 904): datagen 3016637 (long) done, card PASS; orig X sha256 2a078b4a..., md5 08abf896...; permuted X_sha256 e03211ec...; perm md5s as SNR 3; max null abs z 4.871; beta_min ratio 2 (run early) | 2026-12-01T06:01:00Z | DATA_OK |
| SNR 2 SHUFFLED, collected (records/p1m_s1/L_p1e6_c902_snr2_perm_r01/collect/timing.json): first job submitted (datagen) / first chained (setup) / eval.bin.json | 2026-12-01T05:29:42Z / 05:33:02Z / 07:51:04Z | submissions.jsonl, mtime |
| SNR 2 SHUFFLED: (a) literal / (b) stated (datagen 166 s + 8283 s) / (c) running union / waiting | 8483 s (2.36 h) / 8449 s (2.35 h) / 8427 s / 22 s | timing.json |
| SNR 2 SHUFFLED: island array held (submit 05:33:06Z -> T-gate release 06:19:53Z; T 29, split-model prediction 455.5, moved commons->long by the 2-h rule) | 2807 s held | watcher |
| SNR 2 SHUFFLED: queue wait max (Start-Eligible), all long: datagen 19 s, setup 17 s, calibrate 34 s, islands 2624 s (mean 1212 s; 4 wide), merge 3 s, eval 4 s; peak concurrent islands 4 (bb2u18c1, bb3u15c1, bb3u18c1, bb4u20c1) | | sacct |
| SNR 2 SHUFFLED: billed core-h: datagen 0.18, setup 27.81 (2086 s, 48 CPU), calibrate 17.84 (669 s, 96), islands 321.12 (3417 s union, 16 x 96), merge 16.93 (1905 s, 32), eval 0.41 (184 s, 8); TOTAL 384.3; island engine s min/mean/max 563/625/729; pre-engine wait mean ~?; peak RSS GB: setup 26.2, calibrate 56.3, island 43.3, merge 66.3, eval 9.5 | | collect/cost.json |
| SNR 2 SHUFFLED RESULT: MPM = HPM = S0 (10/10, FP 0), pi-hat 0.3283, F gap 0, T 29, low_ESS TRUE (min ESS/N 0.3105 island 16 stage 6; E1-E3 false) -> checks_passed_final FALSE -> RUNG HOLD (no SNR 1.5 chain until the lead's go) | 2026-12-01T07:56:04Z | watcher RUNG:hold |
| SNR 1.5 SHUFFLED (cell 903): chain submitted after the lead's CLEAN ruling on SNR 2 (override file); datagen 3016618 earlier (05:53:39Z); FIRST CHAINED JOB (setup 3016956 long) | 2026-12-01T07:57:58Z | submissions.jsonl |
| SNR 1.5 SHUFFLED: calibrate 3016959 long, islands 3016962 commons (HELD), merge 3016965 long, eval 3016968 long; budget ~1,368 + 700 <= 3,000 OK | 2026-12-01T07:58:07Z | submit_fit.sh |
| SNR 1.5 SHUFFLED, collected (records/p1m_s1/L_p1e6_c903_snr1p5_perm_r01/collect/timing.json): datagen job submitted (3016618) / first chained job (setup) / eval.bin.json | 2026-12-01T05:53:39Z / 07:57:58Z / 10:37:46Z | submissions.jsonl, mtime |
| SNR 1.5 SHUFFLED: (a) literal (includes the early datagen and the SNR 2 hold) / (b) stated (datagen 158 s + 9589 s) / (c) running union / waiting | 17048 s / 9747 s (2.71 h) / 9614 s / 133 s | timing.json |
| SNR 1.5 SHUFFLED: island array held (submit 07:58:02Z -> T-gate release 08:48:31Z; T 29, split-model prediction 458.5; moved commons->long) | 3029 s held | watcher |
| SNR 1.5 SHUFFLED: queue wait max (Start-Eligible), all long: datagen 26 s, setup 29 s, calibrate 23 s, islands 3475 s (mean 1688 s; 4 wide), merge 81 s, eval 26 s; peak concurrent islands 4 (bb2u18c1, bb3u18c1, bb3u20c1, bb4u19c1) | | sacct |
| SNR 1.5 SHUFFLED: billed core-h: datagen 0.18, setup 29.87 (2240 s), calibrate 18.75 (703 s), islands 364.03 (4344 s union), merge 17.53 (1972 s), eval 0.44 (197 s); TOTAL 430.8; island engine s min/mean/max 574/701/804, max elapsed 1073 s; peak RSS GB: setup 22.4, calibrate 56.1, island 46.1, merge 87.0, eval 9.8 | | collect/cost.json |
| SNR 1.5 SHUFFLED RESULT: MPM = HPM = S0 (10/10, FP 0), pi-hat 0.848, F gap 0, T 29, checks_passed_final TRUE (min ESS/N 0.625 island 1 stage 18; island 16 NOT the lowest), sd island logZ 0.838 | 2026-12-01T10:40:03Z | watcher RUNG:clean, collect |
| SNR 1 SHUFFLED (cell 904): chain submitted; datagen 3016637 earlier (05:57:59Z); FIRST CHAINED JOB (setup 3017384 long) | 2026-12-01T10:40:44Z | submissions.jsonl |
| SNR 1 SHUFFLED: calibrate 3017387 long, islands 3017390 commons (HELD), merge 3017393 long, eval 3017396 long; budget ~1,798 + 700 <= 3,000 OK | 2026-12-01T10:40:52Z | submit_fit.sh |
| SNR 1 SHUFFLED, collected (records/p1m_s1/L_p1e6_c904_snr1_perm_r01/collect/timing.json): datagen submitted (3016637) / first chained job (setup 3017384) / eval.bin.json | 2026-12-01T05:57:59Z / 10:40:44Z / 12:50:14Z | submissions.jsonl, mtime |
| SNR 1 SHUFFLED: (a) literal (includes the early datagen and the SNR 2 / 1.5 turns) / (b) stated (datagen 132 s + 7771 s) / (c) running union / waiting (b)-(c) | 24736 s / 7903 s (2.20 h) / 6668 s / 1235 s (calibrate queue 901 s, merge 330 s) | timing.json |
| SNR 1 SHUFFLED: island array held (submit 10:40:48Z -> T-gate release 11:47:30Z; T 6, split-model prediction 309.9; moved commons->long) | 4002 s held | watcher |
| SNR 1 SHUFFLED: queue wait max (Start-Eligible), all long: datagen 27 s, setup 17 s, calibrate 901 s, islands 1469 s (mean 768 s; 4 wide), merge 330 s, eval 28 s; peak concurrent islands 4 (bb2u16c1, bb2u18c1, bb4u15c1, bb5u24c1) | | sacct |
| SNR 1 SHUFFLED: billed core-h: datagen 0.15, setup 35.0 (2625 s), calibrate 12.27 (460 s), islands 142.96 (1791 s union; engine s min/mean/max 217/241/269), merge 13.72 (1543 s), eval 0.26 (117 s); TOTAL 204.3; peak RSS GB: setup 26.2, calibrate 46.9, island 33.8, merge 54.5, eval 2.3 | | collect/cost.json |
| SNR 1 SHUFFLED RESULT: MPM = HPM = {881293} (1 of the 10 true columns, PIP 0.9999; other true PIPs 1e-7..0.139), FP 0; F(S0) - F(HPM) = F(S0) - F(MPM) = -46.36; failure_type statistical (outcome_class posterior; S0 not in the store); pi-hat 5.1e-21; T 6; checks_passed_final TRUE; billed 204.3 | 2026-12-01T12:53:34Z | collect, result.json |
