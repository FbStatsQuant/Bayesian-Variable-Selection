# T1_core: D5 cuts (W1, 2026-12-09)

This applies `D5_PLAN.md` §2, rows 5–7 (Astra, `audit/ASTRA_CPB_review.md` §D, core row) to `tex_wp/T1_core.tex`,
edited in place starting from c7688bf3. In total the file goes from **303 to 298 tex lines**.
Build: `tex/measure.py tex_wp/_shim.tex tex_wp/T1_core.tex` gives 5 pp, **0 errors, 0 overfull boxes** (before the cuts:
also 5 pp, 0 errors, 0 overfull). The 19 undefined references point to labels outside the unit, as before.
By pdftotext line count the printed length is unchanged within page-break noise (225 → 226 text lines). The break
restored in Step 5 costs one printed line, and that offsets the gains below.

| # | Cut | Lines before → after (old → new numbers) | What the removed text said | Where that content is now |
|---|---|---|---|---|
| 5 | Step 3, after the Gamma cancellation | 181–190 (10) → 181–188 (8) | It had two displays and two run-on clauses. The first display gave the mass bound and defined $c_\sharp$ (with $<52$, $a_0=b_0=0.01$). The clause "As $\bar a_n\le n+1$" stood alone. A trailing "because $t\ge5+\bar{\mathsf B}\ge\log52+b_++\bar{\mathsf B}/2$" closed the step. | All in 181–188. $\log(\mathsf x/a)\le\mathsf x/a-1$ now comes before its use. $\bar a_n\le n+1$ is attached to $a=\bar a_n$. $c_\sharp$ (same definition, $<52$, same $a_0,b_0$) and the onset $t\ge5+\bar{\mathsf B}\ge\log52+b_++\bar{\mathsf B}/2$ are stated in the sentence before the one display $\Pi(\mathcal M_1)\le c_\sharp e^{b_++\bar{\mathsf B}/2}e^{-2t}\le e^{-t}$ (l.186–188). The chain $\mathsf x^a/\Gamma(a)\le a e^a(\mathsf x/a)^a\le a e^{\mathsf x}$ is unchanged. The case $m=K$ (l.162) is untouched. |
| 6 | Step 4, the preview | 201–203 (3) → 199–200 (2) | "We show that $\P_e(\mathcal Z_t\cap\mathcal L_2^c)\le C_{X,8}e^{-2t}\le e^{-t}$." | The end of Step 4 proves exactly this: the Markov display ending "$=C_{X,8}e^{-2t}$" and "$C_{X,8}e^{-2t}\le e^{-t}$ because $t\ge\log C_{X,8}$" (l.229–233). Step 7 cites it from there. The fractional-moment sum is untouched. |
| 7 | Step 6, variance/fit recap and the conditional conclusion | 282–296 (15) → 279–291 (13) | The variance display ended "$\le1$, and in particular $v\le2$." A separate paragraph began "On the intersection of the last two events, …" and stated $\norm{X_S\theta_S-\mu}^2\le2\cdot2\cdot71t+4(C_{X,3}+C_{X,5})t\le C_Xt$ and $\abs{v-1}\le C_X\sqrt{t/n}$. | The variance display still gives $\abs{v-1}\le C_{X,7}\sqrt{t/n}\le1$. The Coefficients paragraph now continues: "On this event and that of the variance bound, $v\le2$ (as $\abs{v-1}\le1$) and the centre bound give …". The fit bound is the same, and $\abs{v-1}\le C_{X,7}\sqrt{t/n}\le C_X\sqrt{t/n}$ now names the intermediate $C_{X,7}$. The conditional display with $4e^{-t}$ is unchanged. Both conditional tails ($1-3e^{-t}$, $1-e^{-t}$) are unchanged. |
| — | Line break restored (Astra) | Step 5 display, 1 line → `align*` of 2 lines (l.239–243) | This is the long chain $\mathsf Q_S-\mathsf Q_{\Sz}\ge\dots\ge\mathsf d_S\{\dots\}\ge\mathsf d_S/4>C_{X,5}t/4$, which W1 had merged into one source line on 12-08. | The chain is now broken after the first inequality. Its terms and the $C_{X,5}$ threshold are unchanged. |

**Nothing else changed.** The four model classes, the case $m=K$, the fractional-moment sum, the sandwich and onset
tests, the $C_{X,5}$ threshold, both conditional tails, Step 7, every constant and every count are as before. No bound
that a later step uses was dropped.

**Short of the estimate.** Astra estimated 7–12 lines; the cuts give 5. Cut 5 keeps one display, as asked, and cut 6
removes a single sentence.
