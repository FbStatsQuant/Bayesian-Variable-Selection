# X2_RULE_v5: lock record (lead, 2026-11-27 23:35Z)

**Locked artifact:** `X2_RULE_v5.md`, sha256 `5234161eb8d82572a9c5b9ec4610c664f673f7f85c05db0c7cbadf53f46eaef1`. Written by A at 12:06 CT (18:06Z), before the board stop.

**Blindness:**
- Neither designer opened any fresh X1 record or scoreboard before this lock.
- B reviewed it blind and reproduced the OC output (`designer_B/X2_v5_REVIEW.md`, OC sha c32106f6…).
- The lead has seen only the X1 a SCOREBOARD line, sent to HQ before the pause. The designers have not.

**Lead interpretations, fixed at lock.** These are clarifications from B's blind review. No gate, threshold or stratum changes.

1. **Empty versus NA `mpm_list`.** An empty `mpm_list` (a valid empty model) is R2 = the empty model. Only NA, the list-flag case, falls back to R0 (§2).
2. **NI upper limit.** When L = n, the NI upper limit is 1. On the complete 240 fits, NI is equivalent to L ≤ 1.
3. **Pooled McNemar (§8).** The size statements are finite simulations. The nominal exact level assumes within-cell sign symmetry, i.e. exchangeability of W and L given discordance, under the null. The stratified z p-value is reported beside it as sensitivity (already in §10).
4. **"No rule gains more than 3" (§4).** This is scoped to the two pilot candidates, R1 and R2.
5. **The OC script.** The S2 side uses pooled Holm only, as in §3. B's rerun with that definition matches the printed output byte for byte.

The sha256 of this lock file is recorded in `perf/LEAD_STATE.md`. The designers may see the scoreboards after this lock.
