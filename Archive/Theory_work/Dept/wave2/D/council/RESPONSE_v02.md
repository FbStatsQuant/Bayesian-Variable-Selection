# RESPONSE v0.2: pre-council fix pass (Sol line check + Fable note) — Lead-D, 2026-11-28

Input:
- `LINECHECK_sol.md` (gpt-6.2-sol high): VERIFIED-WITH-AMENDMENTS, 12 MINOR findings.
- Fable's pre-council note (exceptional-set accounting).

Drafts: `FIX_v02_fable.md` (R1–R5), `FIX_v02_lead.md` (E1–E12) and `FIX_v02_astra.md` (cross-check of R1–R5 plus two
interface rows). Cross-checks: `XCHECK_v02_fable.md` and `XCHECK_v02_astra.md`.

Each of the three cross-checked the other two in one exchange. There was no disagreement to settle. Where both advisers
amended the same item, the amendments were compatible: Lead-D took the text of the adviser whose remit the item falls in
(Fable for math and wording, Astra for citations and interfaces) and combined the two only where noted.

The bound, the constants and the thresholds of Thm D are unchanged.

| Finding | Tag | Fix in v0.2 | Written by | Agreed by |
|---|---|---|---|---|
| Fable note: $\{2\le p_{\rm ret}<p\}$ not paid by the statement of (1.1) | SUBSTANTIVE (accounting gap; bound unchanged) | §5 exceptional set $\{p_{\rm ret}<p\}\cup\mathcal N$ (R1); Lemma D-3.1(c1)–(c3) with proof from `DIST12.md:50–63` (R2, R3); Step 5 as one joint union bound $\mathfrak E_n\subseteq\mathcal G^c\cup\mathcal E_{\rm des}^c\cup\mathcal N$ (R4); Step 3 convention wording (R5) | Fable; R3's $\mathcal H_t$ sentence and R5's last sentence by Astra | Astra (R1, R2, R4 AGREE; R3, R5 AMEND, adopted); Fable (AGREE to Astra's amendments); Lead |
| (interface) DIST-1 row now cites the good event of the proof; T-10 row | follows from R1–R4 | §1 consumes row, §10 T-10 row | Astra | Fable, Lead |
| LC-1 carrier pins | NITPICK (citation) | §3.1 header l.173–180 / 136–138; [DIST]:69–70 | Lead (E1) | Astra, Fable |
| LC-2 (ND) pin | NITPICK (citation) | [DIST]:60–61 | Lead (E2) | Astra, Fable |
| LC-3 standardised $Q$ in the score | NITPICK (notation) | $2b+Q^c_{S'}$, $b=b_0s_y^2$ | Lead (E3; Fable's single-pin cosmetic) | Astra, Fable |
| LC-4 $d_1$ uses the actual raw sparsity | SUBSTANTIVE-minor (wrong index; no effect on the bound) | $d_1=\min\{p_{\rm raw},2s_0^{\rm r}+\lceil32t/\log n\rceil\}$; §3.1 symbol note re-pinned | Fable (E4 $d_1$); Astra (§3.1 l.117 note) | both, Lead |
| LC-5 which data trigger the convention | SUBSTANTIVE (same as Fable note) | first replacement adopted (E5); second replacement taken in the stronger form R1, whose event contains Sol's | Lead (E5), Fable (R1) | Astra, Fable |
| LC-6 (R-c) direction for interface constants | SUBSTANTIVE-minor (false clause, not used) | clause deleted; the interface constants are fixed at §3.3 values | Fable (E6) | Astra, Lead |
| LC-7 $\kappa_0$ direction | NITPICK (remark) | "A smaller $\kappa_0$ would widen …" | Lead (E7) | Astra, Fable |
| LC-8 Thm A(i) reader constants | SUBSTANTIVE-minor (overclaim in a cross-check remark) | §6.3 (4) and §6.4: final exponent $\le c_H$, final $M_0\ge$ ours, final $n_0$ not compared | Fable (E8 a–c), closing sentence merged with Astra's | Astra, Lead |
| LC-9 L-SCALE pins | NITPICK (citation) | domain l.19–24 with its quantifier; map l.75–77 | Astra (E9) | Fable (no objection), Lead |
| LC-10 L-DES pins | NITPICK (citation) | [DIST]:67–68, 60–61 | Lead (E10) | Astra, Fable |
| LC-11 T-31 row | NITPICK (wording) | sandwich for the numerator comparison; other uses of $b$ listed; `lem:num` never at $b$ | Fable (E11), status word merged with Astra | Astra, Lead |
| LC-12 carrier diff | closes PROOF.md §2.3 open item | §2.3 rewritten from Sol §8; carrier row; STATUS §3 | Lead (E12), Astra (T5 line assignments), Fable (last sentence) | all three |
| (extra) stale pins PROOF.md:68, :117 | NITPICK (citation) | [DIST]:24–26; `X.md:35,94` / `DIST12.md:13` | flagged by Fable; text by Astra (l.117) and Lead (l.68) | Lead |

Open after v0.2: none, other than council R1. Sol item 9 (L-SIZE-E E2(ii), consumer Thm S) is VERIFIED and was sent to
Lead-S, with the Manager copied.
