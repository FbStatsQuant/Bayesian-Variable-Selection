# Deviations from the frozen protocol

`PROTOCOL.md` is not edited after its first commit. Every later change is listed here, with the date, the reason and whether results had been seen.

| No. | Date | Change | Reason | Results seen before? |
|---|---|---|---|---|
| 1 | 2026-12-23 | Added to 3.4: if the R process of a fit crashes (segmentation fault, abort, arithmetic or illegal-instruction signal) after the sampler has started, this is an **outcome**: not delivered, no rerun. A crash before the sampler starts stays technical. | The protocol did not name this case. Counting a crash of the sampler as a technical failure would hide a fault of the sampler. The rule can only count against it. | No. No job had run |
| 2 | 2026-12-23 | Added to 3.5: a D3 cell with fewer than 10 data sets cannot support the verdict "supportive". The verdict is then at best "mixed", and the cell is named. The adverse rules do not change. | The protocol lets at most one data set of a short D3 cell fall short. With 0 or 1 data sets this holds automatically, so an empty cell would have counted as good. The rule can only count against the sampler. | No. The gate had run, but only its technical checks, cost and time had been looked at. In the gate both D3 searches succeeded on the first data set |

## Notes that change no rule

**Gate fits and the later version of the scripts.** The gate ran with the scripts of commit `46b4d5cd3`. Deviation 2 changed the scripts after it, so the main waves run with a later version. Every job still checks every file of its own version by hash, and every record holds the hashes of the sampler, of both exact programs and of the scripts it was made with. The sampler and the exact programs must be the same in all records. The scripts may differ only in files that make no data, exact answer, fit or score: `summarise.R` compares the manifests of the versions and gives no verdict if one of the job scripts (`JOB_FILES` in `analysis.R`) is not identical, byte for byte.
