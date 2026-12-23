# Theorem 1 + Corollary 2(i): phase 2 report — SAFE STOP, final proof ready for sign-off (HQ + two advisers)

**Final file:** `Theory_work/Dept/t1/THM1.md` (dept/theory-t1). **Rounds used:** 1 of 4. Phase 1 signed by HQ under
owner delegation 2026-12-06 (advisers Fable AGREE / Astra AGREE).
- **Statement:** as signed in phase 1 (Part A verbatim): Theorem 1 with the size clause $|S|>s_0+C_1M$, and
  Corollary 2(i). Ledger rows L-01…L-06, L-09, L-10 verbatim (Part B).
- **Proof:** complete, in its own file; the pinned proof files (`wave2/D/PROOF.md`, `wave2/M/PROOF.md`,
  `W3-DIST/lemmas/DIST12.md`) are cited at their pins and not edited (all ten hashes checked). Both provers' drafts
  agreed with no mathematical disagreement. Council round 1: CF 0/6, CA 1/3, CN 0/1 (important/minor). Judge round 1:
  0 IMPORTANT / 10 NITPICK, all applied in the final file (E0, N1–N10); safe stop, no round 2.
- **Ledger (main 50f6f42c):** no change. Haiku ledger check CLEAN after the judge's ruling (one FLAG: two status and
  provenance phrases in the header, accepted).

**For signature (judge's list):**
1. The statement is the signed one, unchanged; the proof is the pinned one with the size clause kept through the one
   step that dropped it. $C_1=33/C_\star^2=132\,c_H$, free of $L$.
2. **Measurability (CA-1, marked important by Astra, ruled NITPICK).** The proof bounds an outer probability, as the
   pinned proof, the Lean statement, the signed Theorem 2 and the signed Corollary 3 do; this is the signed display
   whenever it is defined. The event is in fact Borel (remark in G-6, not used). Proving measurability in the text is
   a choice for all five theorems, for HQ; it is not owed here.
3. Part D is proved and not signed: Proposition S ($C_1\ge2c_H$ for constants valid on the whole class; uses the
   signed Corollary 1 of Theorem 2) and Proposition C (the defence of A5).
4. Sharpness is open: $C_1/c_H$ lies between 2 and 132.
5. After the signature: [LS] and the paper file are edited; Corollary 3 goes REVISIT (citation and pins only); the
   Lean delta (Part I, L-Δ1…L-Δ10) goes to the Lean Department.
6. Still unread: the $p=10^6$ design specification (G-7), for the paper's sentence on the designs.

**Paper (carry-forward, judge's exact sentence for Writing):** "A5 cannot be dropped from Theorem 1 (only the size clause is shown to fail). If all $p=n$ predictors are
copies of one standard normal variable and there is no signal, A1–A4 and A6 hold, yet every fixed model size $k\ge1$
keeps posterior probability of exact order $n^{-1/2}$, so the size bound fails at every level with $c_HM>\tfrac12$. In
that example the posterior still puts mass $1-O_P(n^{-1/2})$ on the true, empty model." Not to be written: that a
duplicated pair breaks the bound; that A5 is needed in its exact form; anything about the density clause or nearly
collinear designs. The engine's handling of duplicated columns (reported, not removed) goes to Writing only after a
code check. From phase 1: $C_1M\ge528$ is a proof artefact (not sharp); A5's known limits (duplicated columns, full
dummy sets, compositional parts) belong in the paper.

At signature: status → SIGNED; merge to main as for Theorem 2, Corollary 3 and Corollary 2G.

**Signed 2026-12-06** by HQ under owner delegation (advisers Fable AGREE / Astra AGREE); merged to main `330e884d`.
HQ at signature: (i) measurability, for all five theorems: the paper states the outer-probability convention once, in the
setting, with one supplement remark that the events are Borel; no per-theorem proofs; Theorem 5 keeps its reading (R-B).
(ii) Writing sentence begins "A5 cannot be dropped from Theorem 1" (corrected above). (iii) D.3(iv) gets one sentence on
non-unique representations without A5 (post-signature text fix). (iv) Lean delta L-Δ1…L-Δ10 held until the owner reopens Lean.
