# Deviations from the frozen protocol

`PROTOCOL.md` is not edited after its first commit. Every later change is listed here, with the date, the reason and whether results had been seen.

| No. | Date | Change | Reason | Results seen before? |
|---|---|---|---|---|
| 1 | 2026-12-23 | Added to 3.4: if the R process of a fit crashes (segmentation fault, abort, arithmetic or illegal-instruction signal) after the sampler has started, this is an **outcome**: not delivered, no rerun. A crash before the sampler starts stays technical. | The protocol did not name this case. Counting a crash of the sampler as a technical failure would hide a fault of the sampler. The rule can only count against it. | No. No job had run |
| 2 | 2026-12-23 | Added to 3.5: a D3 cell with fewer than 10 data sets cannot support the verdict "supportive". The verdict is then at best "mixed", and the cell is named. The adverse rules do not change. | The protocol lets at most one data set of a short D3 cell fall short. With 0 or 1 data sets this holds automatically, so an empty cell would have counted as good. The rule can only count against the sampler. | No. The gate had run, but only its technical checks, cost and time had been looked at. In the gate both D3 searches succeeded on the first data set |

## Notes that change no rule

**Gate fits and the later version of the scripts.** The gate ran with the scripts of commit `46b4d5cd3`. Deviation 2 changed the scripts after it, so the main waves run with a later version. Every job still checks every file of its own version by hash, and the manifest of every version (one hash per file) is kept with the results. Data sets, exact answers and finished fits hold the hash of the version they were made with; score files, D3 search files and the notes on killed or crashed fits do not. So `summarise.R` compares all manifests, not only those named in a record. It gives no verdict if the sampler, an exact program, or a script that makes data, exact answers, fits or scores (`JOB_FILES` in `analysis.R`) is not identical in all of them, byte for byte, or if a record names a version without a manifest.
