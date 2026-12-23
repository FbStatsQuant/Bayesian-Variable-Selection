# Response to council R1: fixes T1–T9

Manager ruling: FIX T1–T9, then a fix-only R2 with the same seats. The advisers drafted each fix. The Lead integrated
and cross-checked them.

The adviser drafts, with exact OLD/NEW text and their own checks, are in `drafts/{fable1,fable2,astra}/R1fix/`.

| # | R1 finding(s) | Drafted by | Lead integration / cross-check | Where now |
|---|---|---|---|---|
| T1 | FABLE-1, NEON-1 | Astra | As drafted. A grep of the patched sections finds no "used as stated", "without proof" or "not reproduced". | new `fragments/05b_F1_intro.tex` (05b l.5–7) |
| T2 | ASTRA-1, NEON-5(a) | Fable-2 | As drafted. The Lead recomputed the cutoffs: C_sel(5,2) = 111.39479…, the p = n² cutoff is 49.81726…, and c₀(5,2) = 736 + 12 log 27 = 775.55004…. The digits are now consistent in rem:B-csel and in PROOFS_FIXES (outcome table, F2 values, Lead check). The 05c and 05a fragments carry no numbers. | `fragments/05d_F2_csel_remark.tex`; `PROOFS_FIXES.md` F2 |
| T3 | ASTRA-2 | Fable-2 | As drafted ("For nonempty T"). The only use of (c), in lem:B-aux-fd Step 5, has T = S₀∖S with T nonempty. | `05h_cited_proofs.tex` lem:B-aux-det(c) |
| T4 | ASTRA-3, FABLE-2 | Astra | As drafted. The script refuses to run (1) if a target's SHA-256 differs from c4255bef or (2) if 05h already exists; it writes nothing until every edit is prepared. The Lead confirmed that a second run aborts, and that `patch -p1 < paper_core.diff` gives files identical to the script's output. The "How to use" text was replaced. | `tex/apply_package.py`; `PROOFS_FIXES.md` "How to use" |
| T5 | NEON-2(a) | Astra | As drafted. Lemma B.17 now follows from the class-uniform Proposition B.11 (05c, F10 threshold sentence), so B.11 serves Theorem 3.3 again and B.4 cites nothing in B.8. | `fragments/05d_F10_unif_proof.tex`; `PROOFS_FIXES.md` F10 |
| T6 | NEON-2(b) | Astra | Lead reworded the draft: K_ε is defined in Step 4, from K° of Step 3, so the new sentence reads "As defined in Step 3, K°_{ε/2} = K_ε and N°_{ε/2} are the maxima … of Lemma B.17 at level ε/2". | new `fragments/05f_F10_constants.tex` (05f l.105) |
| T7 | NEON-3 | Fable-1 | As drafted. The draft departs from the reviewer's sketch: the posterior mass is shown to be Borel via a representation and Tonelli, not by continuity, because the rank of M_S can drop. The Lead agrees. | `05h_cited_proofs.tex`, B.10 assembly, "The posterior event" |
| T8 | NEON-4 | Fable-2 | As drafted. r̂² < 1 almost surely (a line in an (n−1)-dimensional space has probability zero under a normal law with a density), and Step 1 is stated on {r̂² < 1}. | `fragments/05g_F3_below_threshold.tex` Step 1 |
| T9 | NEON-5(b) | Astra (text), with one sentence added by the Lead for T1 | Every Appendix-B statement or definition edit is listed (F2, F10, F12, F13, the C_X pointer, the B.3 heading and intro, and the B.2 intro). None is in Section 3. | `PROOFS_FIXES.md` F1 |

Other updates:
- `tex/paper_core.diff` was regenerated after the fixes. It covers 9 files, including the new 05f edit and 05h.
- Compile check after integration, with `--with-lock --with-f5` and the bib additions: 0 errors, 0 undefined
  references or citations, 0 overfull boxes, 99 pages. No PDF is committed.
- LOCK CHANGE items are unchanged: F16 and F17 only.
