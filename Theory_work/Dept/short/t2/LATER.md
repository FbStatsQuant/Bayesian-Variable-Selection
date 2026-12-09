# LATER list (Team T2): savings spotted outside our scope

Owner direction via the manager, 2026-12-08: the shortening program will cover every theorem, one at a time; Thms 1 and 2
come first. Team T2's scope is **Thm 2 + Cor 1 only**. Savings spotted in Thm 3, the Corollaries, Thm 4 or Thm 5 (for
example through shared §A.1 tools) are **not acted on**. They are recorded here, with location and estimated saving, and
this list is included in CP-A and CP-B.

Status: every entry is **as reported by the named audit, not verified by the lead**. Savings in tex lines (≈ 61 lines per page).

## L-M. The misspecification branch of §A.1 (assigned to T2 as audit only; nothing edited)

Source: `audit/O5_A1_misspec_branch.md` (item-level audit, citing passages read).

| id | location | verdict | est. saving |
|---|---|---|---|
| L-M1 | §A.1.11, all of `A0h_proof_M.tex` (643 lines, pp 75–85) | OFF-PATH for every result. An older copy of Thm 3 / Cor 2: every lemma has a self-contained copy in §A.4 (`lem:B-pop` = `A3:M0`, `B-F1` = `A3:F1`, `B-F2` = `A3:F2`, `B-lil` = `A3:L`, `B-red` = `A3:R`); the √2 lemma `lem:B-aux-below` is covered by the stronger `A5:SH`. Delete after the redirects below. | ≈ 643 lines (≈ 10.4 pp) |
| L-M2 | §A.1.4, `A0a_setting.tex` l.162–245 (`thm:th-mis`, `cor:th-many`) | `thm:th-mis` has the statement of Thm 3; `cor:th-many` is strictly weaker than Cor 2. Cited by nothing in Section 4, Appendix B or a main-theorem proof. Delete. | ≈ 84 lines (≈ 1.3 pp) |
| L-M3 | roadmap sentences and notation-table rows for the branch (`A0_preliminaries`, `A0b`, `A0c`, `A0d`) | go with L-M1, L-M2 | ≈ 22 lines (≈ 0.4 pp) |
| L-M4 | redirects needed first | `A5_cor3.tex:20–21, 32, 607`: `lem:B-pop` → `A3:M0`, `lem:B-red` → `A3:R`. `A1_thm1.tex:150, 435`: drop the `lem:B-red` pointers (content already written out there; **T1's scope**, `lem:B-red` is T1's). `A0e_design.tex:235`: `lem:B-aux-below` → `prop:B-Cbeta`. Bibliography: `Kolmogorov1933` becomes orphaned. | 0 (enables L-M1–3) |
| L-M5 | signed `THM2.md` note 4 (l.102–103, 810, 877, 912–915) | points to `lem:B-aux-below` as the proof of the √2 remark. If L-M1 is carried out the pointer must move to `A5:SH` / `prop:B-Cbeta` (text of the remark unchanged). **A pointer edit in a signed file: needs HQ/owner sign-off when Cor 3's turn comes.** | 0 |
| L-M6 | loss to record | the polynomial rate of `lem:B-aux-below` ($P^*\{\Pi(S_0\mid D_n)\le n^{-\kappa}\}\to1$) is stated nowhere else; `A5:SH`'s proof implies it but does not state it | — |
| | **branch total** | | **≈ 749 lines (≈ 12.1 pp of §A.1)** |

## L-T. Thm 3 (`A3_thm3.tex`)

| id | location | what | est. saving | source |
|---|---|---|---|---|
| L-T3-1 | l.89–111, (I-1)–(I-4) | restate THM2 A.1, A.2, A.4, A.6 in full (with `\todo import`) → label citations | ≈ 18 | F3 |
| L-T3-2 | `A3:P`, l.125–151 | conditional posterior given $S$ = `lem:B-score`(g),(h) → cite | ≈ 22 | F3 |
| L-T3-3 | l.205–245, `A3:F1`(o) | restates the closed-form posterior | ≈ 5 | O5 |
| L-T3-4 | l.331–353, `A3:H` | re-proves the Gaussian Hellinger bound of `lem:B-hell`(a) (match of statements unverified) | ≈ 20 | O5 |
| L-T3-5 | l.669–686 | restates Thm 2 verbatim → reference to Section 4 | ≈ 18 | O5 |
| L-T3-6 | l.893–901; `B_assumptions.tex:241–255`; `B2_result_remarks.tex:52–54, 224–229` | the √2 example stated three times | ≈ 10 | O5 |
| L-T3-7 | `A3:R`(o), l.574–577, and `A1_thm1.tex:430–434` | uniqueness of $(\alpha_{\mathcal C},\beta^{\mathcal C})$ proved twice | ≈ 5 | O5 |
| L-T3-8 | `THM3.md:358–373` | points at `THM2.md` by line number; the locators break when a short version replaces it (fix at merge) | 0 | O1 |

## L-C. Cor 2G (`A4_cor2g_part1.tex`, `A4_cor2g_part2.tex`) and Cor 3 (`A5_cor3.tex`)

| id | location | what | est. saving | source |
|---|---|---|---|---|
| L-C2G-1 | part 1, l.111–171, (D1)–(D11) | restate the tools, with five `\todo port` → citations of A.4, A.5, A.6 | ≈ 30 | F3 |
| L-C2G-2 | part 1, l.742–765 | (F$_\lambda$) and (S6) written out again = `A2:design`(iii),(vi) → cite | ≈ 15 | F3 |
| L-C2G-3 | part 1, l.177–263, `A4:lemB`, nets, `A4:lemE3` | a third concentration proof; could be the single design lemma of the appendix (a route change: owner option) | ≈ 150 in the shared tools | F3 |
| L-C2G-4 | part 1, l.155–156, 267 | constants of the chi-square, Gamma and floor bounds to reconcile with the shared copies (`\todo`) | ≈ 5 | F3 |
| L-C2G-5 | part 1, l.726, 760 | cite `lem:B-floor`(iii),(vi): redirect to `A2:design`(iii),(vi) when the §A.1 selection branch goes (**needed for T2's own cut; listed, not edited**) | 0 | N1, F3 |
| L-C3-1 | `A5:Q`, l.250–264 | ridge sandwich = A.4(b),(c) → cite; `A5:C` (l.266 ff.) = conditional posterior: check | ≈ 13 | F3 |
| L-C3-2 | l.514–523 | uses `lem:B-des` with $M=1$; whether $\Gamma_T\succ0$ holds there is unchecked (matters only if the shared B.3 drops its degenerate-direction step) | 0 | F3 |

## L-45. Thm 4 (`A6_thm4.tex`) and Thm 5 (`A7_thm5.tex`)

| id | location | what | est. saving | source |
|---|---|---|---|---|
| L-T5-1 | `A7:design`, l.379–437 | a third design lemma, by another method → the shared $\mathcal E_1$/$\mathcal E_2$ lemma (a route change inside Thm 5) | ≈ 40 | F3 |
| L-T5-2 | (E2), l.357–360 | = `lem:B-aux-det`(c) → cite | ≈ 3 | F3 |
| L-T4-1 | `A6:lemHoeff` l.460–469 and `A4:lemHoef` (part 2, l.254–270) | Hoeffding's lemma proved twice → one copy | ≈ 10 | F3 |

## Passed to Team T1 (their scope, not LATER)
- `A1_thm1.tex` l.47–150 restates its inputs (I-1)–(I-7) over ≈ 104 lines, with a `\todo` at l.119–123 (F3).
- `A1_thm1.tex:150, 435`: `lem:B-red` pointers (O5, redirects R1–R2).
- `A1_thm1.tex:306` cites `def:B-msharp` for $m_n(t)$: a wrong pointer (T1 lead already knows).

## For the Writing Dept (not a shortening)
- `A2_thm2.tex:690` and `:699` use Markdown asterisks, which print literally in the PDF (O1).

## Parked by the owner (2026-12-09, via the manager): ST-1, $C_{\rm sel}=2\sqrt{c_0}$ in place of $4\sqrt{c_0}$
**Status: PARKED. No change now. Adopted only if Theorem 2 is reopened for another reason.** It changes the statement (a better constant), so it is not a shortening.

The argument, in one display. On the design event, for a model $S$ with $|S\setminus S_0|\le j_0$ that misses $j\in J_n$, with $S'=S\cup S_0$ and $J=S_0\setminus S$:
$$\Delta_S=\|(I-P_S)\mu\|^2=\min_\gamma\big\|X_{S'}(\theta^*_J,-\gamma)\big\|^2\ \ge\ \frac n2\,\varphi^2\,b_j^2\ \ge\ \frac{C_\beta^2}4\log n .$$
The middle step is the lower isometry of Lemma B.3 applied to the rescaled vector $\tilde u$, whose $j$-th entry is $\theta^*_j\operatorname{sd}(x_j)/\hat s_j=\beta^*_j\operatorname{sd}(x_j)$ exactly, so $|\tilde u_j|=b_j$ and the sample-variance factor cancels. The signed proof loses a factor 4 here: it goes through $\Delta_S\ge N\varphi_0^2\theta^{*2}_j$ with $\varphi_0^2=\varphi^2/4$ and $\theta^{*2}_j\ge b_j^2/2$, which gives $c=C_\beta^2/16$ and hence $C_{\rm sel}=4\sqrt{c_0}$. With the display, $c=C_\beta^2/4$ and $C_{\rm sel}=2\sqrt{c_0}$.

What adopting it would touch (not a change of one numeral):
- the class of the fixed-design proposition, now stated through $J^{\rm samp}(c)$: the threshold on $\theta^*_j$ becomes a hypothesis on the lost signal $\|(I-P_S)\mu\|^2\ge c\log n$; Lemma B.5(vi) and Step 2 change with it;
- the statements: $C_{\rm sel}$ in Theorem 2, Corollary 1's $n^*$, and Cor 2G, which repeats $c=C_\beta^2/16$;
- Lean: `Jsamp`, `BM`, `Ziv` in `ThmS/FD/Defs.lean`, hence `FDConclusion`; `Csel` in `ThmS/Consts.lean`; both signed main statements need a new signature.

Checked: the display (F3, the lead, Astra). Not checked: anything beyond it. Sources: `CP_A.md` §6 row ST-1, `PRIORITY2_DOSSIER.md` §3.

## Status of L-M5 and L-M6 after the removal of the misspecification branch (checked 2026-12-09 at `dept/theory-a1-short` c1ee9f97, for HQ)
- **L-M5: the pointer is now BROKEN as a label; the claim is still proved.** `lem:B-aux-below` was deleted with `A0h_proof_M.tex` (a3d846e9) and exists nowhere in `Manuscript/`. Signed `THM2.md` still names it as the proof of note 4 at l.102–103 (the note), l.810 (§5 row), l.877 (§6.5) and l.912–915 (§7, P2-5); so do the verbatim copies `THM2_SHORT.md` l.102 and `t2/phase1/PROPOSAL_FINAL.md` l.116. Note 4 is a remark outside the theorem and no step of any proof uses it. Its claim (the posterior probability of the true model tends to 0 in probability) is proved in the paper by Proposition `A5:SH` (`A5_cor3.tex` l.717, stated in Appendix B as `prop:B-Cbeta`, `B_assumptions.tex` l.334), which shows the stronger $\Pi(1\in S\mid D_n)\to0$; signed source: `cor3/COR3.md`, Proposition SH. **Proposed fix (an edit of a signed file; HQ or owner):** in the four places of `THM2.md` and in `THM2_SHORT.md` l.102, replace "the paper's Lemma `lem:B-aux-below`" by "the paper's Proposition `A5:SH` (stated as `prop:B-Cbeta`; `COR3.md`, Proposition SH)" and replace the old council record by Cor 3's. The paper's own remark (`B2_result_remarks.tex` l.53–55) names no proof; a pointer to `prop:B-Cbeta` could be added by the Writing Dept.
- **L-M6: NOT a defect. The polynomial rate is used nowhere.** The clause "for every $\kappa<\frac12-C_\beta^2/4$, $P^*\{\Pi(S_0\mid D_n)\le n^{-\kappa}\}\to1$" of the deleted lemma has no user: no occurrence in `Manuscript/` at the tip, none in `Lean/SmcBvs` (the example is not formalised), none in the seven signed proofs (`THM1`–`THM5`, `COR2G`, `COR3`). The only mentions of the lemma in signed proofs are the note-4 pointer above (which cites the limit, not the rate) and a parenthesis in `COR3.md` l.880 saying the lemma is not used. So it is a retired claim, now stated nowhere. It still follows from text that is kept: the proof of `A5:SH` (and `THM2.md` §6.5) shows that the log odds of $\{1\}$ against $\emptyset$, divided by $\log n$, tend to $C_\beta^2/4-\frac12$ in probability. The same holds for the deleted clause $E^*\Pi(S_0\mid D_n)\to0$, which follows from the limit in probability by boundedness and also has no user. If the owner wants the rate kept in the paper, it is one sentence added to `A5:SH` (a change to Cor 3's signed text; not written out or checked here).
