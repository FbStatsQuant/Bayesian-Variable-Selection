# Deviations from the frozen protocol

`PROTOCOL.md` is not edited after its first commit. Every later change is listed here, with the date, the reason and whether results had been seen.

| No. | Date | Change | Reason | Results seen before? |
|---|---|---|---|---|
| 1 | 2026-12-23 | Added to 3.4: if the R process of a fit crashes (segmentation fault, abort, arithmetic or illegal-instruction signal) after the sampler has started, this is an **outcome**: not delivered, no rerun. A crash before the sampler starts stays technical. | The protocol did not name this case. Counting a crash of the sampler as a technical failure would hide a fault of the sampler. The rule can only count against it. | No. No job had run |
