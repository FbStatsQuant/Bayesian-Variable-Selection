# Blinded review of X2 decision rule

Reviewed the version with SHA-256 5234161eb8d82572a9c5b9ec4610c664f673f7f85c05db0c7cbadf53f46eaef1. Inputs were the text, the archive-only OC script and its output. No X1 record or fresh outcome was opened.

**Agree on the substantive gates.** Requiring all four strata prevents a recommendation without the ν = 3.52 guard or the fresh S1 slice. At n = 240, at most one strong-S1 loss clears the strict 2% upper-limit check. Wins must also cover losses. The two Hamming checks on S1 and the two on S2 guard different risks. The specified denominators and both-suite tie-break are reproducible. At n = 80, even zero losses cannot establish the chosen non-inferiority margin. The claim applies to the sampled cells.

**Resolve before the lead locks the artifact.**

1. Equal sizes justify the pooled point estimate. Under heterogeneous cells, the variance inequality in §8 alone does not establish that the conditional sign distribution given W+L is binomial or that its tail is conservative for every weak null. Retaining pooled McNemar as a pilot decision statistic is defensible if §8 describes finite simulations as such and qualifies the exact/nominal familywise interpretation. State the stronger exchangeability or within-cell sign symmetry assumption needed for the conventional exact test. Report the stratified sensitivity as specified.
2. The OC script builds the draft-5 gates with both pm and pz and §3 requires only pm. Align the script with §3 and verify the rounded probabilities. This is a reproducibility issue even when the printed numbers agree.
3. Freeze the entire rule including §9's tie, bootstrap and completeness conventions. Distinguish a valid empty R2 support from an NA list flag. R2's fallback ties R0 and can still differ from R1. For L=n define the upper confidence limit as one explicitly. For the ordinary pass/fail regime the NI check can equivalently use L≤1 on the complete 240. Scope “no rule gains more than 3” to the two pilot candidates.

**OC replication.** I reran the archived 20,000-draw simulation with S2side defined using pooled Holm alone. The entire printed output matches the original SHA-256 c32106f64bb26972d8060fc9e7ae5f7a15c7bf66b5f25453e98c5414ea6a166a. No probability table needs a numerical change. [Output](x2_v5_oc_pooled.txt)
