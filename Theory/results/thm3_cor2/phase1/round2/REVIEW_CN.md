Overall: All 19 approved round-1 items (J1-1, J1-2, flags J-1–J-3, and N-1–N-14) are FIXED verbatim in `round2/MERGED.md`, all 13 statement-side hunks match their rulings with Theorem 3 unchanged and Corollary 2(i) word for word from signed `THM1.md`, no fix broke anything, and I raise no new remarks.

## Fix-check table

| Issue | Status | Location in `round2/MERGED.md` | Verification note |
|---|---|---|---|
| **J1-1** (IMPORTANT) | **FIXED** | §1.5 note 3 (l.356); §1.5 "*What the signature covers*" (l.344); §3.2 (l.600); note 10 (l.391–394) | Ruled wording applied verbatim; no signed sentence relies on commentary; note 10 keeps its claim and heading (reworded per N-8). |
| **J1-2** (IMPORTANT) | **FIXED** | §5 O-9 (l.784); new §7 (l.850–875) | Exact ruled Lean delta (`L3-Δ0`–`L3-Δ6`) plus both provers' confirmation of `L3-Δ0` at `lean/thm1` `721cbf6f` (independently confirmed: `lean/thm1` head is `721cbf6f`). |
| **J-1** (flag) | **FIXED** | §1.3(ii)(b) (l.294–301); §0 (l.177–178); §1.6 (l.418); §4 (l.738); §5 O-2 (l.770) | Retains all conclusions of signed Theorem 2(b); O-2 alternative removed. |
| **J-2** (flag) | **FIXED** | §1.2 title (l.242); §5 O-3 (l.771) | Proposed title kept; O-3 closed. |
| **J-3** (flag) | **FIXED** | Header (l.18–20); §3.3 (l.623–624, 632); §3.4 (l.673); §4 (l.742); §5 O-1 (l.769) | Corollary 2(i) cites `[T1F]` (`Dept/t1/THM1.md`) only and never cites `[C3]` as an input. |
| **N-1** | **FIXED** | §2.4 S-2 (l.543–545) | Both replacements verbatim ($s_{\mathcal C}=2s$, $|\mathcal C|\ge2$, nonempty projected support with $\rho=0$ and cancellation example, Note 2 scope, equicorrelation sentence). |
| **N-2** | **FIXED** | §2.4 S-1 (l.536) | Closing sentences verbatim (parts (i)–(ii) under second moments; (iii) needs A8(b); bounded left-out predictor does not give A8(b) by itself). |
| **N-3** (statement side) | **FIXED** | §1.5 note 1 (l.347); §5 O-7 (l.782); §6 V-1 (l.841) | Ruled note 1 text, closed O-7, and V-1 status + remark for Writing applied verbatim. |
| **N-4** (statement side) | **FIXED** | §1.1 "Other data sets" (l.230) | Display (2) and Corollary 2(ii) failure conventions stated verbatim. |
| **N-5** (statement side) | **FIXED** | §1.1 "Constants of Theorem 2" (l.233–235), new "Thresholds" (l.236), "Candidate form" (l.240) | All three sub-edits applied verbatim; §1.3 untouched by N-5. |
| **N-6** (statement side) | **FIXED** | §1.4 Theorem 3 (l.312–313), Corollary 2(i) (l.323); §1.6 row C2-8 (l.423) | Both plain-English edits and row C2-8 applied verbatim. |
| **N-7** | **FIXED** | §2.3 rows L-07(a), L-07(b) (l.513–514); §2.1 row A7′(b) (l.464); §3.3 table last row (l.665) | Rossell (2022) (9) leg restored; Narisetty & He (2014) scope stated; (ii)(a) non-assumption of A7′(b) applied verbatim. |
| **N-8** (commentary) | **FIXED** | §0 (l.186–188); §1.5 note 10 (l.392); §3.5 (l.679–682, 692–693, 701, 704–705, 716) | All six sub-edits applied verbatim ($t_\gamma$ fixed, $x_2$ finite score variance, Feller loci, $n\ge3$, Reading first sentence, script closing sentence). |
| **N-9** | **FIXED** | §3.1 step 6 (l.578–579) | Coordinate-wise i.i.d. wording and intersection $\Omega_1$ applied verbatim. |
| **N-10** | **FIXED** | §5 O-5 (l.778) | $\emptyset\ne S_0^{\mathcal C}\ne\mathcal C$ qualification and CA note applied verbatim. |
| **N-11** (commentary) | **FIXED** | §1.5 note 12 (l.403); §5 O-4 (l.772–775); §6 V-5 (l.845) | Proposition SH (`[C3]` C.9) citation applied verbatim in all three places. |
| **N-12** | **FIXED** | Header (l.18–20); §3.3 (l.623–624, 632); §3.4 (l.673–674); §4 (l.729, 732, 742); §5 O-1 (l.769) | All six sub-edits for signed `[T1F]` (`330e884d`) applied verbatim. |
| **N-13** | **FIXED** | §5 unreachable sources (l.804–807); §6 header and Part B V-2–V-4 (l.812–813, 842–844) | `CITE_VERIFY.md` (`419c0b56`) verification recorded; "from memory" and "origin not stated" removed from §6; de Acosta (1983) and Hartman–Wintner (1941) updated. |
| **N-14** (1 statement side) | **FIXED** | §1.3 (flag paragraph deleted); §0 (l.178); §1.6 Why 4 (l.442); §5 O-2, O-3 (l.770–771); §4 (l.738); §M2 (l.28–164); §2.1 A8(b) (l.454); §2.2–§2.3 (l.477, 519–527) | All six sub-edits applied; L-01…L-10 row texts and 3-part L-08 Test match `LEDGER.md` on main `bf5f9795` character for character (script-checked). |

**Totals:** 19 FIXED, 0 NOT FIXED (2/2 important, 3/3 flags, 14/14 nitpicks).

## Statement-side diff, flags F-1 / F-2, and regression check

- **Statement-side diff (§M2.3):** An independent unit-by-unit script diff of §1.1–§1.5 against `round1/MERGED.md` confirms the exact 13 hunks reported in §M2.3 and no unlogged edits. Section §1.2 has zero hunks: Theorem 3 (i)–(iii) and the $f_0$ paragraph match `[LS]` v1.2 (and v1.1) character for character. Corollary 2(i) (from "Then" to "only the constants.") matches signed `Dept/t1/THM1.md` (`330e884d`, Part A §1.3) word for word. No hunk alters any mathematics or assumption.
- **Flags F-1 and F-2:** Nothing is wrong with either flag. F-1 affects only the source parenthesis outside the words of Corollary 2(i), and F-2 (`Theorem 1 holds for the candidate problem:` vs `[LS]` v1.2's lead) is purely a final-signature alignment choice with identical mathematical content and identical text after the colon.
- **Regressions / new issues:** None. No fix broke any claim, assumption, cross-reference, or proof dependency.

## Remarks

None.
