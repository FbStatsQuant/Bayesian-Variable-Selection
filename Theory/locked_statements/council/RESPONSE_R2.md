# Response to Plan Council R2 (Lead-A), 2026-11-28 — v0.5

Item: `Theory_work/Dept/wave1_plan/` v0.4 (7f816186) → v0.5 (R3 commit). Manager R2 rulings (binding): ADOPT SOL-3,
SOL-4, SOL-5, SOL-8 and all NB items (`R2_TRIAGE.md`). Owner directives: (1) the advisers who authored the proposal own
the fixes; (2) the HQ packet authors' text is PRIMARY (HQ Fable leads SOL-3/4, HQ Astra leads SOL-5/8, each
cross-checking the other); department advisers' input is secondary; (3) Lead-A integrates, and conflicts are settled with
the authors in one exchange. No theorem, assumption or proof route changed.

## Authors
- **HQ Fable** (claude-fable-5-2): [HQ advisor — Fable (CT)](t3-thread://v2/1fde6176-4453-43b0-82cc-70fda5110037/thread:delegated-task:command%3Amcp%3A2e3d8853-407a-49fb-bc5d-8252075bb486%3Adelegate-task%3A7eb7f224-7ea5-4efb-abc5-5ff0949bbc3a)
- **HQ Astra** (gpt-6.2-astra): [HQ advisor — Astra](t3-thread://v2/1fde6176-4453-43b0-82cc-70fda5110037/thread:delegated-task:command%3Amcp%3A2e3d8853-407a-49fb-bc5d-8252075bb486%3Adelegate-task%3Acd3fdde0-4fa1-40a2-9e6d-b2a07813bda8)
- **Dept Fable 5.2**: [Theory Dept Adviser — Fable 5.2](t3-thread://v2/b18966a3-98dd-4510-a488-d5dfb1650daa/thread:delegated-task:command%3Amcp%3Ab9b1a5bd-7bed-446f-89f7-f551783cfc1f%3Adelegate-task%3A5fabb16e-b610-48e8-b1f2-3500048feafd) — `.rc_tmp/leadA/ADV_R2_FABLE.md`
- **Dept Astra 6.2**: [Theory Dept Adviser — Astra 6.2](t3-thread://v2/b18966a3-98dd-4510-a488-d5dfb1650daa/thread:delegated-task:command%3Amcp%3Ab9b1a5bd-7bed-446f-89f7-f551783cfc1f%3Adelegate-task%3Af0d32240-9a97-44dc-beea-2e3556803a08) — `.rc_tmp/leadA/ADV_R2_ASTRA.md`
- Lead-A's own draft (`.rc_tmp/leadA/v05_draft.diff`) was given to the advisers as input only. Where the final text is
  Lead-A's, it is marked so.

## Point-by-point
| ID | Sol R2 gap | Fix (where) | Authored by | Agreed |
|---|---|---|---|---|
| **SOL-3** | Cor M1 plain English claims stand-in/cancellation without the selection hypotheses | LS Cor M1 plain English rewritten: (i) is about the fitted law only; (ii)(a) inclusion under candidate A7′(a), "nothing claimed about excluding"; (ii)(b) exact target support; stand-in and cancellation are properties of the target $S_0^{\mathcal C}$ via $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$. Companions: MPP M-5 prose rule; CHK **T-34** (new) | HQ Fable (lead); last sentence amended by HQ Astra ("we make no claim that the posterior recovers these features of the target support") | HQ Fable AGREE; HQ Astra AGREE (with that amendment); Lead-A |
| **SOL-4** | Thm S note 5 omits the A7′(b) index | LS note 5: $n_\beta$ defined (least index from which A7′(b) holds); explicit $n^{(a)}_\varepsilon=\max\{n_{C_q+1},n'_\varepsilon\}$ and $n^{(b)}_\varepsilon=\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$; HPM=MPM limit along $n\ge n_\beta$. Companions: §0 convention names $n_\beta$ and its scope; Cor S1 fixes $C_\beta:=C_{\rm sel}+1$ and bounds $n_\beta$; Cor M1(ii) thresholds sentence; MPP S-1 adds $n_\beta$ for (b); CHK T-26 rewritten | HQ Fable (note 5, §0, Cor S1, Cor M1); HQ Astra (S-1, T-26 cell; scope widened per HQ Fable) | HQ Fable AGREE; HQ Astra AGREE |
| **SOL-5** | L-DES promises $p_{\rm ret}\ge2$ without $p\ge2$; (E)/(C) not tied to A2/A6 | MPP L-DES cell replaced: A3 common; A4 on sets $\le q'$ common; A5 for (iii)/(v); A2+A6 for (iv), which gives (E), (C) with $M_E=2s^2\bar b^2$, $M_C=2s\bar b^2$; (i) gives $p_{\rm ret}=p\ge2$; $n_B$ range stated | HQ Astra (lead); $n_B$ range: HQ Fable cross-check; (E)/(C) constants: Dept Astra | HQ Astra AGREE; HQ Fable AGREE |
| **SOL-8** | L-SIZE-S omits its setting; 1a′ uses $s_0$ instead of $|T|$ | MPP L-SIZE-1a/1a′ and L-SIZE-S cells replaced: fixed centred normalised design, $p\ge2$, G / G′, $\|\mu\|^2\le nM$, $\mu=(I-\mathbf 1\mathbf 1^\top/n)f$; reference size $h=|T|$ in $R^T_m$, $m^T_n$, normalisation; $C'_\Lambda$; $B_T(\vartheta)$; $c_B$, $C_S$ dependence; simultaneous-in-$m$ event; source `S.md:16–44` | HQ Astra (lead); explicit $C'_\Lambda$, $L>c_\sharp^2$, coded posterior at $b_0s_y^2$: Dept Astra; source range l.16–44: Dept Fable | HQ Astra AGREE; HQ Fable AGREE |
| SOL-9 / OPUS R-1 (NB) | A8 rationale "coded posterior undefined" | LS A8: "$|\mathcal C|=1$ is outside the proof domain of §0 (the engine runs with a single retained column, but the proofs assume at least two)". Also: the triangular-array example now says "no rule that consistently excludes $x_1$ under the null can consistently include it" (an always-include rule does include it) | HQ Fable; testing correction: Dept Astra | HQ Fable AGREE |
| OPUS R-2 / Sol / NEON note 1 (NB) | Cor S1 supplement remark imprecise | LS Cor S1 supplement remark rewritten: design windows only; actual window $\min\{p,\lceil C_q\log n\rceil\}$; sufficient condition $C_q+1/\log n\le5(A+1)(s_0+1)$; checked instances $s=s_0\ge2$ (all $A\ge1$, $n\ge3$) and $s=s_0=1$ ($A\ge1.1$, $n\ge8$; at $A=1.03$ only $\log n\ge64$; fails at every $n$ for $A\le1.027$); no effect-condition claim | HQ Fable; numeric instance corrected by Dept Fable (HQ text's "$A\ge1.03$ and $n$ large" holds only for $n\ge4.5\times10^{27}$; Lead-A re-checked: slack $0.0157$ at $A=1.03$, $0.514$ at $A=1.1$) | HQ Fable AGREE (merge); correction: Dept Fable + Lead-A |
| Sol note 1 (NB) | minimax bound quantifier | LS A7′: "uniformly over the unknown support locations" | HQ Fable | AGREE |
| Sol note 2 (NB) | A-2 local sparsity | MPP S-4: A-2 on each S-0 subsequence with its actual $s_0$; completed pair (deterministic admissible design, truth with exactly $s_0$ nonzeros, feasible as $s_0\le p$, $s_0\le\lfloor n/2\rfloor$); L-RAND on the completed pair's interface event; transfer cost $\le P(\mathcal A_n^c)$ | Dept Astra (Lead-A kept the existing A-2 text and appended Astra's specification) | Dept Fable checked the A-2 reading against `B3.md` |
| NEON note 2 (NB) | P2(b) derivation | LEAN P2(b): "by integrating the $\chi^2_d$ density for $d>0$, then applying the Gamma lower bound to obtain the inequality" | Dept Astra | Dept Fable checked vs [P3] `PROOF_v2.tex:158,165–166` |
| OPUS note / NEON note 3 (NB) | T-14 lists $a_0,b_0$ | CHK T-14: "with the coded hyperparameters fixed at $a_0=b_0=0.01$, $c_H,M_0$ depend only on $(s,A,L,c_\psi,\bar b)$" | Dept Astra | Dept Fable AGREE |

Also: version headers bumped to v0.5 (Lead-A); README checklist range T-1 … T-34.

## Conflicts and how they were settled
1. SOL-3, HQ Astra short text vs HQ Fable full text: HQ Fable leads, so its text was taken. HQ Astra accepted it and amended
   its last sentence; HQ Fable accepted the amendment. Lead-A's wording suggestions on Astra's short text became moot.
2. SOL-5, the $n_B$ range: HQ Fable's cross-check ($n_B$ of B2(e) is defined for $q=q_n(M)$, $1\le M\le\sqrt n/\log n$)
   was added to HQ Astra's cell. Both agreed.
3. Cor S1 numeric instance: Dept Fable showed the HQ wording true only for astronomically large $n$. The checked instance
   $A\ge1.1$, $n\ge8$ replaces it (math correctness first; Lead-A verified the arithmetic). The HQ Fable thread was
   already settled, so it was not contacted again.
4. Dept Astra's S-4 rewrite would have replaced accepted text ("Keep the replacement-design device … verbatim"). Lead-A
   kept the accepted text and added Astra's specification sentences; no content dropped.
