# Theorem 5: phase 2 report — SAFE STOP, final proof ready for signature

**Final file:** `Theory_work/Dept/t5/THM5.md` (dept/theory-t5). **Rounds used:** 2 of 4.
- **Statement:** as signed in phase 1 minus PathSearch (owner, 2026-12-06): Theorem T (transfer, parts 1–5); Theorem C
  (C1 joint false-pass bounds; C2 (i) containment, (i′) shipped-engine reading, (ii) best-model certificate for the
  augmented method at $C_{\rm cert}(16)=\sqrt{32}+\sqrt2=5\sqrt2$); Corollary G; Corollary S (SP-0); Corollary V
  (conditional visit). §1–§3 byte-identical through both rounds.
- **Proof:** complete; every lemma proved in the file, an input (Theorem 4 final; Theorem 2(b)/Corollary 1 final), or a
  verified citation (Vershynin ×3). Round 1: 2 IMPORTANT (Lemma M conditioning/measurability; Lemma C index $n_C$),
  fixed in round 2; council 3/3 all fixed, 0 remarks; judge round 2: 0 IMPORTANT, 1 nitpick (applied in the final file).
- **Ledger (main 45a9ef37):** no change in phase 2; 26 rows used, all as passed (L-37 as a definition, D-1(a)).
- **Haiku ledger check:** CLEAN with one manager note ("Prop. X" = "Proposition X", an abbreviation in the frozen use map).

**For signature (judge's list, none a decision):**
1. Two readings, not changes: (R-B) partition, graph and calibration are Borel functions of the data; (R-C) each
   island's final stream is iid $U[0,1)$ given the data and the calibration outcome; the joint law of the streams is free.
2. C2(ii) is about the augmented method (check (H) + closure, post-processing); no released engine implements it;
   it certifies no fit until release gate RG-5 passes; RG-5 is not started.
3. Open, not claimed: whether $\sqrt{2u}$ in $C_{\rm cert}$ is needed; at $s=1$ C2(ii) asks more than it needs.
4. Inputs: Theorem 4 and Theorem 2(b) + Corollary 1 in their final files.
At signature: ledger users cells "Theorem 5 (phase 1, proposed)" → "Theorem 5" (bookkeeping, by ruling).
