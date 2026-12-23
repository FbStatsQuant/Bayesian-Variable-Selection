Overall: J1-1, the ten nitpicks and the ledger copies are all fixed as ruled, the signed text differs from round 1 only by the ruled edits, and nothing statement-breaking was found (12 FIXED, 0 NOT FIXED).

# Theorem 1 and Corollary 2(i), phase 1, round 2: fix-check, seat CF

Council-Fable, 2026-12-06. Proposal read: `round2/MERGED.md` at `dept/theory-t1` `f170d00b`. Also read:
`round1/JUDGE_RULINGS.md`, `round1/MERGED.md`, my round-1 review, `round2/PACKAGE.md`, the ledger on main `fb594821`.
Not read: the round-2 drafts, other reviews.

How it was checked. (1) §1.1–§1.5 of round 2 were diffed against round 1: the only differences are the two J1-1
sentences, the A5 clause in §1.4, the freeze paragraph, and notes 4, 5, 6. (2) Each ruled text was compared with the
proposal at the place the ruling names. (3) The quoted ledger cells were compared with `LEDGER.md` at `fb594821` by
script. `LEDGER.md` on current main equals `fb594821`.

| Item | Result | Reason (location) |
|---|---|---|
| J1-1 | FIXED | The judge's sentence stands directly after display (1) (§1.2) and, with $s_{\mathcal C}$, after display (2) (§1.3); the existential clause keeps its one list. The seven follow-on texts are in place and match the ruling: §0 first bullet; §1.6, both rows and "Why" item 1; §3.4 last sentences; L-Δ1, L-Δ2 "Witnesses", L-Δ5; O-4. The sentence is true: $C_1=C'_\star/C_\star^2$ with $C'_\star=33$ and $C_\star$ a function of $(s,A,\bar\kappa,c_\psi)$ ([PD] §3.3). |
| N-1 | FIXED | §2.3 row L-05 has the ruled wording; V-1 is written as a result, states no necessity and does not use NEC; §1.4 has the A5 clause; O-6 reports the ledger rulings; O-7 has the added sentence; §6 items 1 and 15 updated. |
| N-2 | FIXED | Where-used line for nonsingular $\operatorname{Var}(x_{\mathcal C})$ in §2.1 (row A9′) and §3.4; uniqueness sentence in note 5, as ruled. I rechecked it: two vectors with at most $s$ nonzero entries differ on at most $2s<C_q\le C_qM\log n$ predictors, where A5 gives a positive smallest eigenvalue. |
| N-3 | FIXED | §3.2: "an identity of events on $\mathcal E^+_{\rm des}$" (fourth bullet); the inclusion for the retained and population $s_0$ with equality by Lemma D-3.1(a) (fifth bullet); carried into O-8. |
| N-4 | FIXED | V-2 has the ruled text. I recomputed the numbers from `Experiments/S1S2/specs/settings.tsv` at `d97eecba`: 136 rows (16 and 120); largest `nu_pop` 3.93845 (S1) and 6 (S2); $s_0\in\{5,10\}$; $\rho=0.6$ in S1 and $\{0,0.35,0.7\}$ in S2; largest $\log p/\log n=1.7658$ ($n=50$, $p=1000$); $(1-0.7)/(1+0.7)=3/17$. The $p=10^6$ gap is stated (V-2, O-11). |
| N-5 | FIXED | L-Δ3 leaves the names to the Lean Department and gives a kept density-only form its own name; L-Δ4 places the new witness (`∃ C1 : ℝ, 0 < C1 ∧ …`, before `∃ N`) and lists `Pointwise.lean`, the `supSize` bridge, `postProb_dH_affine`, the three docstrings, `DECISIONS.md` L-9 and `check.sh`; O-8 names the paper file. |
| N-6 | FIXED | §1.5 opens with the freeze ruling (signed: §1.1–§1.4 and notes 1, 2, 3, 5, 7, 8). Note 4 is headed as commentary and has the Corollary 2(i) addition; note 6 is the judge's text; §3.5 is headed as commentary and its claim is in the "there is a law sequence" form. |
| N-7 | FIXED | §3.1 step 4: $d_1=\min\{p,\,2\lvert\operatorname{supp}\beta^*\rvert+\lceil32t/\log n\rceil\}$, with both references. |
| N-8 | FIXED | §3.1 step 1 has the ruled sentence (intersection, then complement); L-Δ4 repeats it for the Lean scale step. |
| N-9 | FIXED | §6 header says all DOIs are confirmed; item 4 has no third-party note; item 15 is "answered; record item 15"; item 16 has the ruled locator and scope. |
| N-10 | FIXED | O-8: phase 2 does not edit [PD], [PM] or [D12] in place; the final proof goes in its own file and cites the pins; [LS] is edited by the manager at the final signature; the re-pin alternative is stated. |
| Ledger copies | FIXED | Script against main `fb594821`: the "Exact statement" cells of L-01 … L-06 and L-09 are character-identical to §2.2; L-10 is identical once the table escape `\|` is read as `|`; the L-05 Test, the L-05 Evidence and the L-02 Evidence at the end of §5 are character-identical to the ledger cells. All eight rows have status "passed". The commits named in the Evidence cells exist (`f269b637`, `74cfa620`). |

**§3.6.** It is correctly marked as commentary: its heading says "not part of the signed statement; for phase 2"; its
first paragraph says it is not a gate and not a statement that A5 is necessary; the freeze paragraph of §1.5, the last
bullet of §0, O-3 and §7 say the same. It is consistent with V-1, which claims no necessity.

No remark. No new issue that breaks a statement.
