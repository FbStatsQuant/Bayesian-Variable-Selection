# Step 3 of the core (models larger than m): Lean vs paper. Verifier-visible note; option (ii) APPROVED by HQ 2026-12-08

**Same step, same role.** Lean (`Dist/LemmaX/SizeTail.lean`: `F1ev`, `F1_prob`, `sizeTail_det`) proves the paper's
Step 3 (A0i `A0i_cited_proofs.tex` l.532–563) with:
- the same event H_1 (`F1ev`);
- the same Markov bound on the mixture sum (`lemNum`, `F1_prob`);
- the same envelope Π(M_1) ≤ Σ q(S)/q(S_0) (`thmTa`);
- the same conclusion.

**The one difference: the true-model denominator.** The paper bounds it with x^a/Γ(a) ≤ a e^x
(Γ(a+1) ≥ (a/e)^a). Lean uses the [P1] `lem:den` window integral (`LX.lemDenRho`, `DenAux.den_analytic`,
`DenAux.window_ineq`, constant `cIG`), following the working proof X.md §4 l.138–152. Both bounds cancel
e^{‖e‖²/2}, and both fill the same slot. No event, class, union bound or signed statement differs.

**Saving if aligned: ≈ 50–90 Lean lines net.** About 240 lines would be deleted and 150–200 added (a Γ lower bound
and a new denominator lemma).
- The earlier ≈350 estimate assumed that `thmTa`, the [P1] wrappers and `lintegral_ig_gauss` go. They cannot:
  Theorem 2 uses them (ThmS/FD/SizeTail, Frame, SizeScale, SizeDen), and so does the paper's own Step 3.
- The rewrite would start at `LemmaX/Constants` (the onset clause (g)), so the whole downstream tree rebuilds.
- Option: swap `lemDenRho` after the final check.

`Moment.lean` (`mid_prob`, `mid_det`, `layer_sum`, `tau_sum`, `BF_pointwise`) is X.md §3 = the paper's **Step 4**
(fractional moment). It is done the same way in both, so this note does not concern it.

**For the Fable verifier (HQ instruction, 2026-12-08).** This documented sub-lemma difference complies with
"follows the shortest proof". To accept it, confirm that the event, the bounds and the role match as described
above; nothing else may differ. Aligning to the Γ inequality (option (i)) goes on the owner's list as an optional
follow-up after the PASS.
