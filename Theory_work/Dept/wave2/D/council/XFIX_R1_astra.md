# Thm D — R1 fix cross-check

All six OLD strings in FIX_R1_lead.md occur once in their v0.2 targets.

**F1 — AMEND the assembly row.** AGREE on the sentence at PROOF.md:106 and the D-3.1 row at :415. In the assembly row, identify the event that costs $2e^{-t/2}$. This bound holds for $G_t\cap\mathcal H_t^c$. The design failure $G_t^c$ has a separate budget. DIST12.md:28–29,40,51–55,60–64 gives the three costs and the pointwise posterior bound. PROOF.md:266–283 uses them in precisely this form.

PROOF.md:416 OLD

~~~
| §6 Steps 1–5 | assembly | 1 | given L-SCALE (tier 1), L-DES (tier 3, axiom P3) and DIST-1 |
~~~

NEW

~~~
| §6 Steps 1–5 | assembly | 1 | Given L-SCALE (tier 1), L-DES (tier 3, P3) and the tier-3 DIST-1 good-event lemma (DIST12.md §D.4, Lemma D-3.1(c)). The failure probabilities for $\mathcal T_{1,t}^c$, $\mathcal I_t^c$ and $G_t\cap\mathcal H_t^c$ are at most $e^{-t}$, $2e^{-t}$ and $2e^{-t/2}$, respectively. On $G_t\cap\mathcal T_{1,t}\cap\mathcal I_t\cap\mathcal H_t$, the ordinary posterior gives $\mathrm{Bad}_t$ mass at most $e^{-t/2}$. |
~~~

**F2 — AGREE.** LEAN_PLAN.md:31,35 places H in Hellinger and the X and T arguments in Density. Lines 48–52 give G1(a) for H and G1(b), P1, P2 and P4 for X. P4 covers real shape. Lines 55–59 specify the derivation of Prop. R and the council condition on a fallback. Use Lead-D’s row at PROOF.md:417.

**F3 — AGREE.** B2core.md:36–37 defines $R$ as the range of the population second-moment matrix. Lines 55–66 bound both tails in each fixed direction. Lines 67–70 give the $1/10$-net with at most $21^{1+q'}$ points. Lines 71–76 use its upper bound to control the operator norm before extending the lower bound to the sphere. LEAN_PLAN.md:32,51 assigns Bernstein to P3 and the net proof to Lean. Use Lead-D’s L-DES replacement.

**F4 — AGREE.** Under the substitution, DIST-1's upper bound is $M\log n\le C_\star^2\sqrt n$. The proof imposes $M\log n\le\sqrt n$. Here $C_\star>1$ follows from the displayed $C_T$ in PROOF.md:62–63 and the master choice. Steps 2, 4 and 5 use the restriction for the stated purposes (PROOF.md:311–313,323–326,353–354).
