# Theorem 5 (adopted form): phase 1 report — SAFE STOP (under owner decision D-1 (a) or (b)), awaiting the owner

**Final proposal:** `Theory_work/Dept/t5/phase1b/PROPOSAL_FINAL.md` (dept/theory-t5). **Rounds used:** 2 of 5.
- **Statement (adopted form):** Theorem T (transfer, parts 1–5) + Theorem C (C1 joint false-pass bounds; C2 split into
  (i) containment, (i′) shipped-engine reading via L-40, (ii) best-model claim for the augmented method), Corollary G,
  Corollary S (search, labelled), conditional visit corollary (V½)/(V0 as hypotheses). Input: Theorem 2(b)/Cor 1 as
  signed. SMC sampler untouched; Theorem 4 untouched (no REVISIT).
- **Lemma C at line level:** $C_{\rm cert}(u)=\sqrt{2u}+\sqrt2$ (7.07 at $u=16$, with the new elementary Lemma D);
  C2(ii) holds at Theorem 2's own constant iff $\varphi C_{\rm sel}(s,A)\ge C_{\rm cert}(u)$: true for S1 ($\varphi=0.5$) and
  the equicorrelated arm ($\varphi=0.707$), not for every $\varphi$. Whether $\sqrt{2u}$ is needed is open.
- **Ledger (main 514b5cdd):** new L-34…L-42. Passed: L-34 (top store/list outputs), L-35 (block tables scored), L-36
  (occupied models scored), L-39 ($B_n\le16$), L-40 (no-improvement endpoints are add-stationary), L-41 (window floor
  on $\max\{j_0,u\}$), L-42 (A7⁺(a); removed if PathSearch is dropped). **L-37 (check (H) + closure) and L-38
  (PathSearch): passed as DEFINITIONS, conformance "No, not implemented"** — status set by owner decision D-1.
  Uses L-01…L-07, L-11…L-15, L-17, L-22…L-27 unchanged. Literature: 6/6 verified (Zhang–Huang; Yang–Wainwright–Jordan;
  Song–Liang 2023; Vershynin ×3).
- **Safe-stop conditions:** judge round 2: all issues resolved, nothing theorem-breaking ✓; sketch uses every
  assumption ✓; every assumption passed ✓ for 26/28 rows, L-37/L-38 per D-1; Haiku ledger check CLEAN ✓.

**Owner decisions at signature (judge's recommendations):**
1. **D-1:** (a) sign C2(ii) and SP-1 as statements about the augmented method, with the label and release gate RG-5
   [recommended]; (b) sign only the shipped-engine parts (removes L-37, L-38, L-42, C2(ii), SP-1, RG-5); (c) write the
   searches first (phase 1 stays open).
2. **Cap $u$:** 16 [recommended]; one printed number, no row text.
3. **Placement of the searches** (under (a)/(c)): post-processing [recommended]; sampler outputs bit-identical; S1/S2
   need full top stores or replays.
4. **PathSearch at all:** no recommendation; dropping it removes L-38, L-42, SP-1; C2 unaffected.
