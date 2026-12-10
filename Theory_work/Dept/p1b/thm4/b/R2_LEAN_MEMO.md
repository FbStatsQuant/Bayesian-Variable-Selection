# R2 Lean memo: one simultaneous event; `A6:e-tail` proved in Part 3

Draft for commit B, held until `lean-thm4-original`. Patch: `b/R2.patch`. Base: A6 at `0710e3b5` (863 lines). Lean read at
`origin/lean/thm4` = `9367a05c`.

**Applying the patch.** The paths are scratch paths (`a/A6_orig.tex`, `b/R2/A6.tex`), so re-target them to
`Manuscript/jrssb_draft/appendix/A6_thm4.tex`. The hunk lines keep CRLF:
- re-target with a binary-safe tool;
- apply with `git -c core.autocrlf=false apply`.

Checked: the patch applies on its own to the `0710e3b5` A6 and reproduces the draft byte for byte. It also stacks with R1.

## 1. What changed in the paper (A6 line numbers at 0710e3b5)

| Line(s) | Old | New |
|---|---|---|
| 578–586, "Proof of Part 3.", 9 lines | case test; "apply Lemma 10 (B)/(H) … each of the four events has probability at most $\beta$"; the count $2+2p$ per island, $2R(p+1)$ in all; union bound; then $\lvert W_r-1\rvert<\varepsilon_\ast$, $\lvert\widehat{\mathrm{PIP}}_{r,j}-\PIP_j\rvert\le\varepsilon_\ast$, "their means over $r$ … bounded by $\varepsilon_\ast$ too"; MPM | 11 lines. **(i)** Define $\mathcal A_N$ (largest island error; the pooled errors, means over $r$, are at most $\mathcal A_N$). **(ii)** "By Lemma 10 and the union bound over its events, $2+2p$ per island and $2R(p+1)$ in all, which needs no independence, for all $s>0$ and $N$," followed by the display **`A6:e-tail`**, moved here with its body and label byte-identical. **(iii)** $\beta$ and the PD-T4-1 case test, kept verbatim, with $N\varepsilon_B^2/(4(T+1)M)=\ell$ and $2N\varepsilon_H^2/(M^2(T+1))=\ell$; "Which case holds …" kept. **(iv)** "In both cases \eqref{A6:e-tail} at $s=\varepsilon_\ast$ gives $\P(\mathcal A_N>\varepsilon_\ast)\le2R(p+1)\beta=\alpha$: with probability at least $1-\alpha$ all the errors are at most $\varepsilon_\ast$." **(v)** The MPM step, now "on this event" |
| 624–629, Part 5 opening, 6 lines | the definition of $\mathcal A_N$, a second union bound, the display `A6:e-tail` | 1 line: "Fix the data, the blocks, the grid, $L$ and $R$. For each $N$, $\mathcal A_N$ and \eqref{A6:e-tail} are those of Part 3." |

**Unchanged:**
- Part 5(a). It is the case $s=x/\sqrt N$ of \eqref{A6:e-tail}, and its Borel–Cantelli argument stays there.
- Part 5(b), (c).
- Random calibration l.783–790. It still cites \eqref{A6:e-tail} "at each fixed calibration" and "the Borel–Cantelli argument of Section~\ref{A6:part5}(a)"; both still resolve.
- Lemma 12's list of measurable quantities ("Sections struct–part5 … $\mathcal A_N$"). It is still in range.

The label `A6:e-tail` moves from l.626 to l.581.

**Checks:**
- 45 labels, all present;
- the env sequence and bodies are unchanged;
- all labelled displays are unchanged, including the `e-tail` body;
- 62/62 lock spans are present, including both `e-tail` lines, $\beta$, $\varepsilon_H$ and $\varepsilon_B$;
- all names in `lean_cited.txt` are present;
- hunks lie only at l.578–586 and l.624–629.

**Statement fidelity.** The statement says that all errors are **at most** $\varepsilon_\ast$, and $\P(\mathcal A_N>\varepsilon_\ast)\le\alpha$ is exactly that. The old text printed a strict $\lvert W_r-1\rvert<\varepsilon_\ast$ that the statement does not need. The Lean `simultaneous_bounds` still gives the strict version; that is harmless.

## 2. TeX lines saved
863 → 860: **−3**, below FABLE's −6..−8. Why:
- the labelled display must move with its 4 source lines;
- the duplicated text was only the Part 5 definition and union-bound sentence (−5);
- Part 3 grows by 2 lines, because it now defines $\mathcal A_N$ and states the bound for every $s$.

The gain is mainly structural: one union bound and one event, used for Parts 3, 5(a) and random calibration.

## 3. Lean impact, by module and declaration (`origin/lean/thm4` 9367a05c)

**Current Lean structure.** It does the union bound twice, as the old paper did:
- `AbstractFeynmanKac.part3`, l.1685: an abstract union bound at the single radius `epsilonStar εH εB`, with the ε-arithmetic.
- `Dynamics.failure`, l.1988: the $R(p+1)\times\{\pm\}$ family of one-sided events, the same events as Lemma 10.
- `Dynamics.simultaneous`, l.1995: `part3` applied to `failure`, using `evidence_H`/`evidence_B`/`lem10`.
- `Dynamics.simultaneous_bounds`, l.2401: the good event gives all errors $\le s$, the pooled ones too. This is "the pooled errors are at most $\mathcal A_N$".
- `Part123Bridge.part3_of_fk_run`, l.415: consumes `simultaneous` and `simultaneous_bounds` (via `good_errors`, l.359).
- `Part123Bridge.part5a_rates_of_fk_run`, l.504: a **second** local `union_bound` over the same `failure` family at $s=x/\sqrt{k+1}$, with the same H/B case blocks as `simultaneous`. At 9367a05c it has no consumer outside its file.
- `RandomCalibCore.ae_tendsto_zero_of_exp_tail`, l.154: the summability step of 5(a). **Unchanged.**

**Option A (0 lines): keep the Lean as is.** The step map stays exact:

| Paper step | Lean |
|---|---|
| \eqref{A6:e-tail} for all $s$ | `part5a_rates_of_fk_run`'s `union_bound` with $s$ free; the per-event bound in `part3`'s `each` |
| Part 3 at $s=\varepsilon_\ast$ | `simultaneous` |
| Part 5(a) at $s=x/\sqrt N$ | `part5a_rates_of_fk_run` |

Nothing becomes wrong or unused. The Lean simply proves the shared display twice.

**Option B (≈ −10..+10 lines net): mirror the paper.** Add one lemma

```
theorem Dynamics.tail (A) (hR) (I : Fin R → Run …) (h) (hh) {s} (hs : 0 < s) :
    P.real (⋃ i, A.failure I h i s) ≤ 2*R*(p+1) * exp (-2*N*s^2/(M^2*(T+1))) ∧
    (s ≤ 1 → P.real (⋃ i, A.failure I h i s) ≤ 2*R*(p+1) * exp (-(N*s^2)/(4*(T+1)*M)))
```
This is the H/B case blocks plus `measureReal_iUnion_fintype_le`, about +25..+35 lines. Then:
- `simultaneous` is `tail` at `epsilonStar` plus the two ε identities now in `part3`, and `part3` shrinks to that arithmetic;
- `part5a_rates_of_fk_run` drops its local `union_bound` and both case blocks (−30..−40), keeping only the `sq`/`eH`/`eB` rewrites.

**Names.** No lock-listed name is removed or renamed in either option: `part3`, `simultaneous`, `simultaneous_bounds`, `failure`, `part5a_rates_of_fk_run` and `ae_tendsto_zero_of_exp_tail` all stay. **No FLAG.**

**Summary:**
- restated: none (A) / `part3` reduced to ε-arithmetic (B);
- merged: the two union bounds into `tail` (B only);
- bypassed but still used: none;
- unused: none.

**Stale pointers:**
- `THEORY_HANDOFF` §1.1 row `A6:e-tail` | A6:683 → now in Part 3;
- the `LEAN_MAP` rows "631–641 `A6:part3`" and "678–693 `A6:part5`, `A6:e-tail`": `e-tail` now belongs to the Part 3 row, and 5(a) cites it.

## 4. Estimated Lean-line delta
**0** with Option A (recommended at the freeze), or **−10..+10** with Option B. FABLE's 0..+25 bracket covers both.

## 5. Lean-proof sketch of the new step (`A6:e-tail`, then its two cases)
```
-- tail: {A_N > s} ⊆ ⋃ i, failure I h i s  (simultaneous_bounds, contrapositive; pooled ≤ max)
-- P(⋃ failure s) ≤ Σ_i P(failure i s) ≤ card * bound           (measureReal_iUnion_fintype_le)
--   i = (r, 0, ±)   : evidence_H / evidence_B (s ≤ 1)            -- Lemma 10, evidence rows
--   i = (r, j+1, ±) : lem10 (min_le_left / min_le_right)          -- Lemma 10, inclusion rows
-- card = 2*R*(p+1)  (Fintype.card_prod, card_bool)
-- Part 3: s := epsilonStar εH εB; exp(-ℓ) = α/card  ⇒  P(A_N > ε*) ≤ α        (part3's `each`, `he`)
-- Part 5(a): s := x/√N; N s² = x²  ⇒ the two printed rates                        (sq, eH, eB)
```

## 6. Risks
- **Low (mathematics).** Same events, same union bound, same constants. $\{\mathcal A_N>s\}\subseteq\bigcup$ of the Lemma 10 events holds because $\lvert W_r-1\rvert>s$ implies $W_r-1\ge s$ or $W_r-1\le-s$. The inclusion events are strict, as in Lemma 10 and as in Lean `failure`, whose evidence events are closed and inclusion events open.
- **Order.** \eqref{A6:e-tail} is now defined in Part 3, before every use (Part 3 MPM, Part 5, random calibration). No forward reference.
- **Readability.** The case test (PD-T4-1) and "Which case holds … not by the run" are verbatim. The two old sentences "apply Lemma 10 (B)/(H) with $s=\dots$" are now one reference to \eqref{A6:e-tail} at $s=\varepsilon_\ast$.
- **Small saving.** −3 lines, not −6..−8. If the manager wants more, the only further cut in range is to drop "which needs no independence" (Z2-type), which gives about −0.5 line. I did not do it.
- **Consumers.** A7 cites neither `A6:e-tail` nor `A6:part3`/`A6:part5` (grep); the A7-locked items are untouched. Lean: only the comment line numbers and the handoff/LEAN_MAP rows above.


**Update (B gate, R_B_FABLE.md):** `part5a_rates_of_fk_run` now has consumers outside its file (`MainFixed.lean` l.145, `MainRandom.lean` l.46, at lean/thm4 d42747274). Neither Lean option above is affected: keep it as the witness, or have it call the merged tail lemma.
