Overall: All five required round-1 fixes (J1-1–J1-5) are fixed in `round2/MERGED.md`, §2.2 matches ledger rows L-01–L-07 on `main` (`91f0a385`) character for character, and no new theorem-breaking issue was introduced.

## Fix-check table

| J1 item | Status | One-line reason (location) |
|---|---|---|
| J1-1 | FIXED | L-07(b) is stated in the two regimes ($p\ge n^a$ and slower than every power of $n$), Narisetty–He Remark 5 is removed everywhere, Rossell's (9) is core and printed with $\gg$, Wainwright's four necessity qualifiers are stated, Fletcher–Rangan–Goyal leaves §4.2 and is corrected in §6, Meinshausen–Yu cites §2.2.3 with Corollary 2 separated, Shin et al. gives *Statistica Sinica*, Song–Liang Cond. 1 says "same type, not nested", and header/§6 record all 18 items VERIFIED with versions read (header l. 12; §2.3 l. 238–239, 253, 293–312; §4.2 l. 393–418; §6 l. 574–608). |
| J1-2 | FIXED | Corollary 1's hypothesis is routed Literature with core item 15(b) (Fan–Lv Cond. 3 at $\kappa=0$) and supporting item 2 (Song–Liang proofs, with both precisions on silent statements and raw coefficients/fixed $\sigma^*$), "Fundamental (it defines the corollary)" is deleted, and the tag cites ledger Note 1 on L-07 (§2.1 l. 192; §2.3 l. 314–323; §6 l. 583, 596, 602). |
| J1-3 | FIXED | §3.1 limits A7′(b)'s signal bound to rivals of size $\le m^\sharp_n$ with $\le j_0$ nulls and names the bounds for $>j_0$ nulls and $>m^\sharp_n$, restricts A7′(a)'s core uses to $\le j_0$ nulls while adding its $J=\emptyset$ size-tail use (`[T03R]` l. 76–97), splits A4 into two rows by clause, and adds `[PF]` Step 6 / `[ER]` pointers on every assumption row (§3 l. 339–340; §3.1 l. 348–361). |
| J1-4 | FIXED | "Has a defined posterior" is defined in §1.1, §1.2(a)–(b) match the judge's exact text with $\Delta 2$ inlined, the Markov bound moves to §1.4 note 7 with onset $C_E r_n<\varepsilon$, note 3 restricts the Prop. LB lower bound to rows with $s_0<p$ and $s_0+1\le\min(p,\lfloor n/2\rfloor)$, note 5 carries the domain phrase, Corollary 1 stays as printed with note 8 naming the $\Delta 2$ conclusions, and §1.5 lists all four proposals $\Delta 0$–$\Delta 3$ (§0 l. 56–60; §1.1 l. 80, 87, 94–96; §1.2 l. 109–117; §1.3; §1.4 notes 3, 5, 7, 8; §1.5 l. 169–174). |
| J1-5 | FIXED | "Just above the necessary side $\sqrt2$" is removed and replaced by the judge's reading sentence, S2 reports the real pairings $(50,5)$ and $(100,10)$ ($C_{\rm sel}t_{n,p}=43.2, 38.3$; shortfalls $\ge 39, 49$ before $\varphi$; $c_{\max}\le 2.61, 2.56$), empty $J_n$ is shown across S1 ($c_{\max}\le 7.71$), S2, and every $p\ge 10^4$ plan cell ($c_{\max}\le 7.99$, unit variances confirmed from `EXPERIMENT_PLAN.md` §2.1–2.2), and §0 names S2 (§0 l. 65–69; §4.5 l. 489–520). |

## Ledger text confirmation

Confirmed by exact string comparison against `91f0a385:Theory_work/LEDGER.md`: all seven rows in `round2/MERGED.md` §2.2 (L-01 through L-07, l. 202–208) match the ledger's **Exact statement** column character for character.

## Remarks

None (0 `NOT FIXED` items; 0 new theorem-breaking issues).
