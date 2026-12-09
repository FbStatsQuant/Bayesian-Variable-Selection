# U11 notes (base A6 l.941-1003 -> tex/U11.tex)

Lines: base 63 -> new 59 (-4). Below the -6..-10 target: the range is near minimal after Z2, and every further cut would touch a step or a lock span.

- l.943-945 (guard intro): "uses the same inputs and the same streams" -> "has the same inputs and streams"; "status." line joined. -1 line. [Z4]
- l.954 (guard, error events): dropped "$\P(C\cap E^{\rm g})\le\P(E)$," (restated by the next clause "every bound on $\P(E)$ bounds the joint probability of $C$ and the error"). Reflow. -0 lines (absorbed in the reflow). [Z4]
- l.960-961: removed "The equalities used are those of the uninterrupted run, before restriction to $C$. Nothing here conditions on $C$." Moment display and "with $V/R$ ... (Parts 1 and 2)" and \qed kept. -1 line. [Z2]
- l.966: removed the introductory sentence "The paragraph on the worst case in the statement makes two claims ..." and its blank line. -2 lines. [Z2]
- l.981, l.986: colon -> ", so" and removed a comma. Wording only. 0 lines. [Z4]

Kept verbatim: both \label (A6:guard, A6:worst); heads "The class.", Claim 1, Claim 2; the three L3 spans (moment display, lim display, "probability $q^N\ge1-N(1-q)=1-N(1-a)/(M-a)$"); the "$M_n$ can be very large ..." sentence; l.1000-1003 consequences ($N\le(M-a)/\{2(1-a)\}$, $N\ge4(T+1)M\ell/s^2$). Order of the class, witness, continuity, genealogy, limit, Claim 2 unchanged. No step dropped.

Self-check: `\label` count 2 = 2; diff against base shows only the changes above.
