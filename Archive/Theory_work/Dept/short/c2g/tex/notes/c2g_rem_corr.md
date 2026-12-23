# c2g_rem — correspondence notes (W2-rem writer, Opus 5.5, effort high, 2026-12-08)

Unit: `Theory_work/Dept/short/c2g/tex/c2g_rem.tex` = proofs of the claims of the paper's remarks on Corollary 2G and of
Proposition `prop:B-R2`(b),(c). Old text: `Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex` (P2) lines 429–731.
Steps K33–K35 of `CP_A.md` §4. Binding inputs applied: `W2_RULES.md`; the lead's brief; HQ constraints on `A4:lemSZ`
(keep $C_{\rm sz}$; proof from Thm 1's size clause for $G_n$ only; `lemSZK` unchanged, first claim only); the length
budget (≤ 14,500 characters); the notation $C_1^{\rm ref}$.

## 5. Line and size counts (first, for the orchestrator)

| | lines | words | characters (`count.py`) |
|---|---|---|---|
| old P2 429–731 | 303 | 3119 | 26,434 |
| new `c2g_rem.tex` | 185 | 1592 | 14,644 (ratio 0.55; ceiling 14,900 granted by the lead for the review fixes) |

Unit build: 4 pages (3 before the review fixes; the last lines spill over), `tex errors: 0` (see §4.6 on the build
script). New line numbers below refer to the version before the review fixes (shifts of at most 3 lines).

## 1. Correspondence table (old P2 lines ↔ new lines)

Kinds: T tangent cut, D duplicate cut, I inline, B bookkeeping, W writing, C citation, X explicitness fix.

| Old P2 | New | Kind | What changed |
|---|---|---|---|
| 1–3 (file header) | 1 | W | one comment line |
| 481 heading `A4:rems` | 2–4 | W | title "Proofs of the remarks on Corollary 2G"; first sentence says what the unit is; label kept |
| 483 (Rem 1: A9′ ⇒ (K)) | 91–92 | W | moved under paper remark 4 "Extensions", one line; $C_K=\gamma=1$ → $C_K=\chi=1$ (rule 3.2) |
| 485–487 (Rem 2(a) full cap) | 7–8 | W | one sentence, same argument |
| 487–489 (example $p=\bar m_n=2$ with (L1)) | — | T | cut (no claim; brief) |
| 491–495 (bridge (A4.4)) | 9–11 | W | same display, label `A4:bridge`, tag A4.4 kept; "Nothing in the preceding parts…" cut |
| 497–498 (definition (SZ; $C$)) | 12–14 | W | same definition; "failure convention of the setting" spelled out as "data sets without a defined posterior count as failures" (02_model_method:157) |
| 500–503 (`A4:lemSZ` statement) | 16–19 | — | identical statement, $C_{\rm sz}:=\{s(A+2)+9\}/\log2+1$ kept (HQ constraint 1) |
| 505–536 (proof of `lemSZ`: unit-noise reduction, design event via `lem:B-des` at $q_n(1)$, fixed-design size tail L-SIZE-S with (S-hyp), arithmetic for $m$, Fubini) | 20–29 | D, C | replaced by Theorem `thm:dist` (size clause) applied to $G_n$ through `A4:lemRef`, at level $M:=\max\{M_0^{\rm ref},M'/c_H^{\rm ref}\}$; $n_{\rm sz}(M')\ge n_0^{\rm ref}(M)$ with $s_{\Cc}+C_1^{\rm ref}M\le C_{\rm sz}M'\log n$; failure convention matched (both events include data sets without a defined posterior, as in `A1_thm1.tex:37-43`). Decision 12 / T-SZ, HQ constraint 2. Only $n_{\rm sz}(M')$ changes (it grows). |
| 538–540 ("registered form" note) | — | T | cut (OFF) |
| 542–550 ("second derivation, a cross-check") | — | T | cut (OFF; "not relied on") |
| 552–556 (`A4:lemSZK` statement) | 31–34 | W | first claim only; $\eta<\gamma$ → $\chi'\in(0,\chi)$ (rule 3.2); second claim (in probability under Rem 5(b)) cut (claimed nowhere; T-SZK) |
| 558–565 (proof of `lemSZK`) | 35–41 | W | same argument, compressed; second-claim sentence cut |
| 567–575 (`A4:propBridge` statement) | 43–48 | W | same statement; enumerate → run-in (i), (ii); "(ii) With $M'=1$" written as "If $\mbar\ge C\log n$" (the cap condition of the old statement at $M'=1$) |
| 577–585 (proof of `propBridge`) | 49–57 | W | same argument; uses $5n^{-4c_HM}$ and failure probability $10n^{-4c_HM}$ of the proof of Part I(i), cited as §`A4:s2.8`; strict $M'>c_HM$ used as before |
| 587–589 ("In probability" + "$M'=\max\{1,c_HM\}$ would not suffice") | — | T | cut (brief) |
| 591–594 ("(c) What is known") | — | T | cut (restates B2:134–138) |
| 596–597 (Rem 3 + import marker) | — | T | cut (pointer; the claim is proved in Part I) |
| 599 (Rem 4 = `propTransfer`(ii)) | 106–107 | W | under paper remark 5, one line; adds "with the constants of Proposition `A4:propFamily`" (remark 5 says "constants that depend also on the family") |
| 442–444 (intro to the limits, `A4:limits`) | 59–60 | W | label kept; "(K) holds for FG-0, FG-H, FJ by Proposition `A4:propFamily`" (half line, covers B2:158); "failures of the transfer device…" cut (restates B2:160–161) |
| 446–450 (L1) | 62–66 | W | same argument; bold title shortened |
| 452–453 (L2) setup | 67–68 | W | same hypotheses ($\E U=0$, $\E U^2=1$ are those of the standardised residual $U$ of Part II) |
| 455–456 (L2) item 1 | 69–70 | W | one sentence with the same justification |
| 457–459 (L2) item 2, Odlyzko | 71–73 | W | same, `\citep{Odlyzko1988}` kept |
| 460–463 (L2) item 3 | 74–77 | W | same count, compressed |
| 464–467 (L2) item 4 | 78–81 | W | same |
| 468–473 (L2) item 5 | 82–86 | W | same construction, compressed |
| 474–477 (L2) item 6 | 87–89 | W | same |
| 601–606 (Rem 5(a) local departure) | 92–96 | W, D | hypothesis not restated (it is the density of B2 remark 4, lines 169–171); computation identical; (K) with $\chi=\frac12$, $C_K=e^{1/8}$ |
| 616 (Rem 5(c) wider (FG)) | 96–97 | W | one line; says that remark 4's $(\omega,v)$ are (FG)'s $(W,V)$ |
| 608–614 (Rem 5(b) fourth-moment variant) | 97–104 | W | same argument and bounds; "It does not give the polynomial bound" cut (restates B2:182) |
| 429–439 ($t_3$) | 109–119 | W | same computation; the conclusion written as "(K) would give $cn^{-1/2}\le C_Ke^{-\chi n/8}+C_Ke^{-c_Kn}$"; "In the proof above it is Step 4 that fails. Bounded support is used in…" cut (commentary) |
| 619 heading `A4:counter` | 122–123 | D, X | heading "Proof of Proposition `prop:B-R2`(b),(c): …"; labels `A4:counter` and `A4:propCounter` both on it (`B_assumptions.tex:508` cites `A4:propCounter`) |
| 621 ("The family below contains the example…") | — | T | cut |
| 623–627 (Law) | — | D | cut; first sentence points to `prop:B-R2` |
| 629–644 (`A4:lemHyp` + proof) | — | D | cut (it is `prop:B-R2`(a) and its proof); label removed (rule 3.1) |
| 646–660 (`A4:propCounter` statement) | — | D | cut (it is `prop:B-R2`(b),(c) and `B_assumptions.tex:511–513`); label moved to the heading |
| 663–666 (notation preamble) | 124–131 | W | same notation; adds the three facts the proof takes from the law: $u$ independent of $x_1$, $u^2\le v$ (as $h(0)^2<1<v$), $\E[Bu^2]/q=v$ (all read off the law in `prop:B-R2`; the first two were implicit in old (2)) |
| 668–671 step (1), (A4.5) | 132–137 | — | identical; label `A4:score`, tag A4.5 |
| 673–678 step (2) | 138–143 | W | same; "(every variable below has a finite variance; $u^2\le v$)" moved to the preamble |
| 680–691 step (3) | 144–156 | W | same bounds, display kept, $1-6/n$ kept |
| 693–703 step (4), (A4.6) | 157–167 | W | same; label `A4:chimaxj`, tag A4.6 |
| 705–715 step (5) | 168–178 | C, W | markers closed: `\todo` (708) → `lem:B-score`(d),(b) at the floor $N/2$, $\upsilon_n(N/2)\ge(n+1)(1+2/N)^{-1}$; (D2) → `\Ar{D2}`; (D5) → `\Ar{D5}` at $g=N/2$ ($\eta(N/2)=2/((n+1)N)$; upper half with the floor on $S_0$, $\lmin(G_{S_0})=N$; lower half with the floor on $S_j$, $\lmin(G_{S_j})\ge N/2$); (D1), (D4) → `\Ar{D1}`, `\Ar{D4}`; itemize → run-in |
| 716–720 (end of (5)) | 175–178 | W | display made inline |
| 722–725 step (6) | 179–182 | W, X | same; adds "this is (b), and the exponent $\frac32$ at $A=1$, $v=3$" (the claim of `prop:B-R2`(c), second sentence) |
| 727–731 ("Reading" + import marker G-c) | — | D | cut (copy of `B_assumptions.tex:464–470`, `511–514`) |

## 2. Named constants and numeric factors (all identical to the old text)

| Item | New line | Old line |
|---|---|---|
| $C_{\rm sz}:=\{s(A+2)+9\}/\log2+1$ | 18 | 502 |
| $C_{\rm sz}/\chi'$ (old $C_{\rm sz}/\eta$) | 32, 40 | 553 |
| $M'':=M'/\chi'$ (old $M'/\eta$) | 37 | 560 |
| $5n^{-4c_HM}$, $10n^{-4c_HM}$, $M'>c_HM$ | 44, 51–54 | 571, 579–581 |
| $n^{-1}\le\rnk$, probability $1-n^{-1}$ | 56 | 583 |
| tag A4.4 | 10 | 493 |
| (L2): $p\ge2n$; $n\le p-10p/\log p$; $4\binom n3(3/4)^p+O((7/10)^p)$; $2^j$, $2^{j-p}$, $2^{n-p}$; $\frac12\abs{\E U^4-3}$, $\mathsf T>4$, $\E[U^4\wedge c]>4$, limit 3 | 67–89 | 452–477 |
| (K) under A9′: $C_K=\chi=1$ (old $\gamma$) | 91 | 483 |
| local departure: $\abs h\le\frac12$ (in B2:170), $(1+\frac1{4n})^n\le e^{1/4}$, $e^{1/8}$, $\chi=\frac12$ | 94–96 | 602–606 |
| fourth moment: $C_4$, $\frac2{c_0R^2}$, $\frac{2(1+C_0^2)}{c_0R^2}$, $\frac34R\sqrt n$, $16C_4/(9R^2)$, $e^{5R^2}$, $1\le R\le\sqrt n/8$, $\varepsilon/3$ | 97–104 | 608–614 |
| $t_3$: $\frac2{\pi\sqrt3}$, $\frac9{2\pi\sqrt3}$, $\mathsf t^2\ge3$, $\frac{\sqrt3}\pi$, $x^{-3/2}/(3\pi)$, $2n$, $\frac12$, $c:=1/(6\pi2^{3/2})$, $x=n/8$, $n+2n/\sqrt8+n/4\le2n$, $e^{-n/8}$ | 109–119 | 429–438 |
| counterexample: $\mathsf L_n:=(A+1)\log n$, $1/(p-1)$, tag A4.5, $2$ (mean), $1-6/n$, $2\sqrt{N_B\mathsf L_n}+2\mathsf L_n$, $2\mathsf L_n/q$, $\sqrt{2\mathsf L_n/q}$, $N/2$, $2+\delta$, $2-\delta$, $2p\cdot p^{-1-\delta/2}$, $\phi(x)x/(1+x^2)$, $-2\phi(x)/(1+x^2)^2$, tag A4.6, $2vA$, $(n+1)(1+2/N)^{-1}$, $2/((n+1)N)$, $\nu=n/2+0.01$, $vA$, $A(v-1)-\frac12$, $\frac32$ | 124–182 | 666–725 |

Notation changes only as in rule 3.2: $\gamma\to\chi$, $\eta\to\chi'$; Theorem 1's constants written $M_0^{\rm ref}$,
$c_H^{\rm ref}$, $C_1^{\rm ref}$, $n_0^{\rm ref}(\cdot)$ (symbols only; no numeric value; $C_1$ alone is $\max\{1,C_0\}$ in
`A4:lemTail`). (D5)'s $\eta_n$ is written $\eta(N/2)$ to match the new (D5) with a general floor $g$.

## 3. Lemmas removed, merged or inlined

| Item | Fate | Where used |
|---|---|---|
| `A4:lemHyp` | removed (duplicate of `prop:B-R2`(a) and its proof) | nowhere referenced |
| statement of `A4:propCounter` | removed (duplicate of `prop:B-R2`(b),(c)); label kept on the proof heading | `B_assumptions.tex:508` |
| (S-hyp), label `A4:Shyp` | removed with the old proof of `lemSZ` | only inside the old proof |
| fixed-design size tail "L-SIZE-S" (old 515) | no longer used | — |
| use of `lem:B-des` at $q_n(1)$, (P$^+$), (i), (iv)′ (old 510–514) | disappears with the new proof of `A4:lemSZ` | — |
| uses of `lem:B-scale`(a),(e), `lem:B-aux-prior`, `lem:B-aux-tail`, `lem:B-aux-det`(b) in the old proof of `lemSZ` | disappear with it | — |
| second claim of `A4:lemSZK` (in probability under Rem 5(b)) | removed (claimed nowhere in the paper) | — |
| Rem 3, the full-cap example, "registered form", the cross-check, "In probability", "What is known", "Reading" | cut (tangents/restatements) | — |

Labels kept: `A4:rems`, `A4:bridge`, `A4:lemSZ`, `A4:lemSZK`, `A4:propBridge`, `A4:limits`, `A4:counter`,
`A4:propCounter`, `A4:score`, `A4:chimaxj`. Labels from other units cited: `A4:lemRef`, `A4:lemMeas`, `A4:propTransfer`,
`A4:propFamily`, `A4:lemTail`, `A4:s0.2`, `A4:s2.8`, `A4:eq0.1`, `A4:D1`, `A4:D2`, `A4:D4`, `A4:D5`; "Steps 1–3" and (FG),
(K) by name. (`A4:lemB` and `A4:lemHoef` are no longer cited by this unit.)

## 4. Points I was unsure about / for the orchestrator

1. **HQ-requested records.** `b1/COR2G.md` names $C_{\rm sz}$ and (SZ-P); the paper (`B2_result_remarks.tex`) names
   neither. The old proof of `A4:lemSZ` rested on a fixed-design size-tail lemma ("L-SIZE-S", old line 515) that was
   never ported to the appendix. The use of `lem:B-des` at $q_n(1)$ (old lines 510–514) disappears with the new proof.
2. **`lemSZ` via Theorem 1.** The size clause of `thm:dist` is $\abs S>s_0+C_1^{\rm ref}M$ at error level
   $n^{-c_H^{\rm ref}M}$. With $M=\max\{M_0^{\rm ref},M'/c_H^{\rm ref}\}$ the inclusion of events needs only
   $s_{\Cc}+C_1^{\rm ref}M\le C_{\rm sz}M'\log n$ (true for large $n$); the proof in fact works for every fixed $C>0$, but the
   statement keeps $C_{\rm sz}$ (HQ constraint 1). $s_0\le s_{\Cc}$ is A1 for $G_n$ (Lemma `A4:lemRef`).
3. **`B_assumptions.tex:508`** reads "see Proposition~\ref{A4:propCounter}". The label now sits on a subsubsection, so it
   prints "Proposition A.4.x". Suggest (outside my unit) changing B:508 to "see Section~\ref{A4:counter}" or
   "Appendix~\ref{A4:counter}".
4. **Remark 4, first Extensions bullet** says that under A9′ Part II "gives Corollary `cor:many`(i) without its size
   clause". Through (K) with $\chi=1$, Proposition `A4:propTransfer` gives (i) with $c_H=\chi'c_H^{\rm ref}$, $\chi'<1$, a
   slightly smaller constant than Cor many(i) itself (which holds directly under A9′). Not a gap in the proof; a wording
   point for the paper's owner if exact constants are meant.
5. **`propBridge` depends on Part I's internal bound** $5n^{-4c_HM}$ and the failure probability $10n^{-4c_HM}$ in the proof
   of Part I(i) (§`A4:s2.8`, P1:628–629). Rule 13 keeps them; the `c2g_s2` writer must keep both numbers there.
6. **Build script on this machine (Windows, Git Bash + MiKTeX).** `bash Theory_work/Dept/short/c2g/tex/build.sh unit
   c2g_rem` fails with "File `c2g_macros.tex' not found": `root=$(pwd)` gives an MSYS path (`/c/Users/...`), and the
   `TEXINPUTS=".;$jr;$here;"` list is passed to MiKTeX unconverted. I did not edit `build.sh`; I ran a scratch copy that
   differs only in `root=$(pwd -W)` (Windows-style path), which ends with "(3 pages …) tex errors: 0". The same fix in
   `build.sh` would help every writer on this machine.
7. The "Proposition `A4:propFamily`" sentence at the head of the limits (new 60) is a half-line pointer for B2:158 ("The
   comparison holds for FG-0, FG-H and FJ"); it adds no argument.

## 6. Claim in the paper → where this unit proves it

| Claim (file:line, quote) | Proved at |
|---|---|
| `B2_result_remarks.tex:129-131`: "If $\mbar\ge\min\{\abs{\Cc},\lfloor n/2\rfloor\}$, then $\Piw=\Pi$ … only when $\abs{\Cc}\le c_w\log n$." | new 7–8 |
| B2:131-132: "for every event $B$, $\Pi(B\mid\DnC)\le\Piw(B\mid\DnC)+\Pi(\abs S>\mbar\mid\DnC)$" (also `B_assumptions.tex:530-531`) | (A4.4), new 9–11 |
| B2:132-134: "Part I reaches $\Pi$ only with a bound on the last term that matches the error level required (a bound on the model size at a multiple of $\log n$ that grows with that level, and a cap $\mbar$ chosen at least as large)" | (SZ; $C$) new 12–14 and Proposition `A4:propBridge` new 43–57 |
| B2:134: "Such a bound is known under A9$'$" (also `B_assumptions.tex:532`) | Lemma `A4:lemSZ`, new 16–29 |
| B2:134-135: "and for the laws to which the comparison behind Part II applies" (also `B_assumptions.tex:532-533`) | Lemma `A4:lemSZK`, new 31–41 |
| B2:135-137: "There it returns nothing new: under A9$'$, the density contraction, the inclusion and the exact selection in probability of Corollary many, and in the other cases conclusions that Part II already gives." | Proposition `A4:propBridge`(i),(ii) with Lemmas `A4:lemSZ`, `A4:lemSZK` |
| `B_assumptions.tex:533-535`: "Part I is a statement about the method's posterior itself when the cap is full, $\mbar\ge\min\{p,\lfloor n/2\rfloor\}$, which needs $p\le c_w\log n$." | new 7–8 |
| B2:158: "The comparison holds for FG-0, FG-H and FJ." | pointer at new 60 to Proposition `A4:propFamily` (proved in `c2g_p2a`/`c2g_p2b`) |
| B2:158-159: "It fails for jointly Gaussian candidates with a fixed independent residual on a lattice" (also `B_assumptions.tex:555-557`) | (L1), new 62–66 |
| B2:159-160: "and for independent sign-valued candidates, at least twice as many as observations, with a fixed independent residual whose fourth moment differs from the normal value $E\tres^{\,4}=3$" (also `B_assumptions.tex:557-559`) | (L2), new 67–89 |
| B2:167-168: "Under A9$'$ it holds trivially, and Part II then gives Corollary many(i) without its size clause, and Corollary many(ii) without …" | new 91–92 (with `A4:propTransfer`; see §4.4) |
| B2:169-172: "if the density of $\tres$ given $x_{\Cc}$ is $\phi(z;0,1)\{1+n^{-1/2}h(x_{\Cc},z)\}$ … the conclusions of Part II hold on any admissible design." (also `B_assumptions.tex:559-560`) | local departure, new 92–96 (with `A4:propTransfer`) |
| B2:173-180: "For a wider family that contains FG-0 and FG-H … The conclusions of Part II hold." | new 96–97 (Propositions `A4:propFamily`(a), `A4:propTransfer`) |
| B2:180-182: "If the bound $\abs v\le C_0$ is replaced by $\sup_nE\tres^{\,4}<\infty$, only a weaker comparison holds: it gives part (ii), and part (i) in probability, without the polynomial bound." | fourth-moment variant, new 97–104 |
| B2:184-186: "The thresholds are those of the Gaussian reference together with the index from which the comparison holds, and $\OP$ is read as in Theorem select, with constants that depend also on the family." | new 106–107 (Proposition `A4:propTransfer`(ii), constants of `A4:propFamily`) |
| `sections/03_assumptions.tex:285-286`: "A bounded density without bounded support is not enough: a standardised $t_3$ residual is not covered." (also `B_assumptions.tex:553`) | $t_3$ paragraph, new 109–119 ((K) fails) |
| `B_assumptions.tex:489-490` (`prop:B-R2`(b)): "$\max_{2\le j\le p}\log\{\ell(\{1,j\})/\ell(\{1\})\}=\{A(v-1)-\tfrac12+o_P(1)\}\log n$" | steps (1)–(6), new 122–182; display at new 179–180 |
| `B_assumptions.tex:491-494` (`prop:B-R2`(c)): "If $A(v-1)>\tfrac12$, then $\Pin{\SzC}\to0$ in probability, and the same holds for … $\Piw$ for every cap $\mbar\ge2$ … At $A=1$, $q=\tfrac14$, $v=3$ the largest odds … are $n^{3/2+o_P(1)}$." | step (6), new 179–182 |
| `B_assumptions.tex:508`: "The proof is given in Appendix A; see Proposition~\ref{A4:propCounter}." | heading, new 122–123 (label target) |
| `B2_result_remarks.tex`:159 and `B_assumptions.tex`:557 say "independent sign-valued candidates" | the proof ((L2)) covers uniform signs; wording correction for the Writing Dept: "independent uniform signs" |
| `sections/03_assumptions.tex:230-232`: "it cannot simply be dropped, since for $A(\vk-1)>\tfrac12$ there are laws that satisfy every other hypothesis … for which exact selection fails"; B2:141-142 | `prop:B-R2`(a) (in Appendix B) with steps (1)–(6) here |

## 7. Review fixes (Astra `REVIEW_ASTRA.md` findings 4, 5; Fable `CHECK_F2_part2.md` S4 and minor items)

1. $t_3$ paragraph: "Its density" (read as the density of $U$) replaced by "$U$ has a bounded density. The density of
   $\mathsf T$ is …", as in P2:429-431.
2. (L2): the design is stated as "i.i.d. uniform signs" (as P2:453), and the reason for the $2^j$ count is restored:
   "(some $j$ coordinates determine a point of the subspace)" (P2:460).
3. Step (5): the value $\frac{(n+1)N/2+1}{N/2+1}$ is written instead of $\upsilon_n(N/2)$ (the symbol $\upsilon_n$ also
   names a sequence of Part I §3.1).
4. Lemma `A4:lemSZK`: the loss is read as $1$ on the failure set $\mathsf F$ (as in Lemma `A4:lemMeas`), so the event $B$
   contains $\mathsf F$ and no union is needed.
5. Same-proof record (Astra): the old second claim of Lemma `A4:lemSZK` (the in-probability version under the
   fourth-moment variant, P2:554-555, 564) and the "In probability" paragraph after the bridge (P2:587-589) were cut as
   claimed nowhere in the paper, although `b1/COR2G.md` registers (SZ-P). The paper's fourth-moment conclusions
   (B2:180-182) keep their direct proof in this unit (fourth-moment variant, under remark 4).
6. $C_1^{\rm ref}$ (not $C_1$) for Theorem 1's constant in `A4:lemSZ` (lead's notation order).

## 8. Addendum (2026-12-09): Odlyzko (1988) verified in author's copy
- Line 72–75, (L2) step (2): `\citep{Odlyzko1988}` updated to `\citep[main theorem, (1.1)--(1.3)]{Odlyzko1988}`, and
  "uniformly in $n$" added to reflect the uniformity clause (1.3) in Odlyzko's unnumbered Theorem (`CITATIONS_P2E.md`
  Part B). No mathematical change; constants and proof unchanged.
