# p1m_feas_bench — Owls micro-benchmarks for Docs/Experiments/P1M/FEASIBILITY_fable.md (2026-11-15)
- `feas_bench.cpp`  stand-alone benchmark (modes bw / perm / direct / batch; see the header comment).
- `core_copy/`      copy of `Scripts/SMC_BVS/core/cpp/v3_util.h`, `v3_score.h` (reference scorer for the bit checks).
- `run1.sh`, `run1.log`  bandwidth, round order, direct step, batched kernel at p = 1e5 and 1e6.
- `run2.sh`, `run2.log`  sensitivity: diverse supports, k = 5 / 8, tile size.
Build: g++ -O3 -march=native -ffp-contract=off -fno-math-errno -fopenmp -std=c++17 -o feas_bench feas_bench.cpp -lmvec -lm
Conditions: Owls, 2 x Xeon Gold 6148 (Skylake, 2.4 GHz), shared (load average 19-23 during the runs), nice 19, <= 8 threads,
peak RSS about 4 GB, total about 0.16 core-hours. Not engine code; nothing here touches the repo.
