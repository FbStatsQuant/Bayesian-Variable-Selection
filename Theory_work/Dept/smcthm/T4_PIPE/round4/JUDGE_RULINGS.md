IMPORTANT: 1  NITPICK: 1

# Theorem 4 pipeline — Judge rulings, round 4 (final)

2026-12-04. Draft: `round4/UNIFIED.md`. Reviews: `REVIEW_CF.md` (2 remarks), `REVIEW_CA.md` (0), `REVIEW_CN.md` (0); 2 remarks in all. J3-1 is resolved and is not carried over.

Method. The draft was compared line by line with `round3/DRAFT_A.md`: two places changed, the header block (round-4 table and unification notes) and check 8. Both remarks were checked against the text. The council's own tags were ignored.

No remark concerns the statement, the conventions, a lemma or a proof step. The one IMPORTANT item is a comment in §3.1 that makes a false claim about other resampling schemes; the fix is one sentence and needs no new argument.

## Round-3 fix

| Fix | Status | What was checked |
|---|---|---|
| J3-1 | resolved | Check 8 has the ruled text: "can add noise", "adds none when $h_j$ is constant; for $p=1$ every recording equals $\mathrm{PIP}_1$", "must not be counted as $4N$ independent observations", "need not be independent". The authorised edit "paths can share ancestors" is correct: with $N=1$ there is one path, and with $N\ge2$ all ancestor indices are distinct with positive probability. Nothing else changed. |

## Rulings

| Remark | Ruling | Reason |
|---|---|---|
| CF4-1 | IMPORTANT (J4-1) | Correct. Line 267 says that with another resampling scheme the $N$ terms of a stage "would not be conditionally independent". Under residual and under stratified resampling the ancestors are conditionally independent; what fails is that they have the common law that makes each term centred. The sentence is a false claim in the proof section and names the wrong property. Same standard as J3-1. |
| CF4-2 | NITPICK | The change log gives the reason for the edit in its own words; the file reference is provenance of an edit, in a header block that is not part of the proof. Unlike J1-9, no mathematical claim rests on the verdict. |

## Required fixes

### J4-1 — §3.1, comment after Lemma 2: the property that other resampling schemes lose (CF4-1)

Fix. Replace the last sentence of the paragraph "(P2) is where two engine properties enter…" by:

"With another resampling scheme the $N$ offspring of a stage need not be conditionally iid with law $\Phi_t$: under residual or stratified resampling they are independent but in general not identically distributed, and under systematic resampling they are in general dependent. Lemma 6(b) would then fail as stated, and §3.4–3.5 would not apply as written."

The first sentence of the paragraph ("multinomial at every stage (iid ancestors)") stays. No statement, lemma or proof step changes: the proof uses, and Lemma 2 (P2) proves, that the offspring are conditionally iid with law $\Phi_t$.
