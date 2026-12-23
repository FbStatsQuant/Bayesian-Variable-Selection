# Responses to the three reviews of `THM2_SHORT.md` v1 (frozen at e26669cb)

T2 orchestrator, 2026-12-08/09. Reviews: `FABLE_CHECK_AB.md` (F4, independent Fable, §3 + preamble + Parts A–B),
`FABLE_CHECK_CD.md` (F5, independent Fable, Parts C–D + constants trace), `ASTRA_CPB.md` (Astra, whole proof).
Neither Fable wrote any of the text; F5 did not read the other two reports.

## Verdicts
| reviewer | verdict | ERROR | GAP | RULE | other |
|---|---|---|---|---|---|
| F4 (Parts A–B) | PASS WITH FIXES | 0 | 0 | 1 (the correspondence deliverable, not the proof text) | 5 minor |
| F5 (Parts C–D) | PASS WITH FIXES | 0 | 0 | 1 (§5 and the preamble misdescribe how C.1(a) is proved) | 6 minor |
| Astra (whole) | SOUND WITH FIXES | — | — | — | 2 major (both about the adopted citation), 9 minor |

No reviewer found a false or unproved step, a changed constant, a changed event, a changed order of bounds or a new
argument. Astra's seven re-derivations and both Fables' re-derivations of the reworded steps all came back correct,
including the size check in Lemma B.5 that was new arithmetic.

## Findings and dispositions (all accepted; v1.1 of the text carries them)
| id | finding | disposition |
|---|---|---|
| F4 AB-1, F4 AB-6, F5 R1, Astra 2 | The head, the Plan and §5 still said every lemma is proved in the file and called the Laurent–Massart citation optional; since D6 it is the proof of the two tails of C.1(a) | Fixed in the head, the Plan and §5: "one citation, in Lemma C.1(a)". The chi-square moment generating function leaves the list of elementary facts (only the signed proof of C.1(a) used it) |
| Astra 1 | C.1 is stated for $d\ge1$, but the cited bound is for a sum of squared normals: integer $d$. Every use is at an integer rank | Fixed: "an integer $d\ge1$", integers $d\le d'$ |
| F5 m1 | "(4.3), (4.4) … with unit weights": those two inequalities have no weights | Fixed: "with $D=d$" |
| F5 m2 | C.2's density step cited "Lemmas A.1 and A.2 at $a=N$"; what is used is A.1 at $a=N$ and the gamma integral in the proof of A.2 | Fixed with F5's wording (F5 re-derived the normalisation: correct) |
| F4 AB-2, Astra 4 | The sentence folded into A.4 ("(d), (e) apply to $S\subseteq T$") does not literally cover $T=S$ | Fixed: the conclusion is written out, with equality when $T=S$ |
| F4 AB-3 | "Steps 1, 3, 4" in §3 after the merge of Steps 2–3 | Fixed: "Steps 1–4" |
| F5 m3 | The numbering note did not say that C.5, C.8, C.9 no longer exist as lemmas | Fixed in the Plan |
| F5 m4 | The proof of C.6(a) used $\delta_n\le\bar\delta_n$ silently | Fixed: stated |
| Astra 5 | Two inherited products have ambiguous dimensions ($\tilde u^\top\Gamma_T\tilde u$; $\theta^{*\top}(G_{S_0}+I)\theta^*$) | Fixed in the running text; the display (B.1) is left exactly as signed. These two notations differ from the signed text by the subscripts only |
| Astra 6 | $q_n$ is the window in Parts B, D and a series ratio in Part C (also so in the signed text) | One clause added at the definition in C.6. The symbol is not renamed (same proof) |
| Astra 7, F5 (note) | The local name $\upsilon_n$ survives inside the proof of C.6, although CP-A said it would go | Kept for legibility; recorded in the correspondence table. No text change |
| Astra 8 | "On $\mathcal G_n$" seemed to govern both (C.6) and the unconditional expectation (C.7); a family need not contain a member with $J'=\emptyset$ | Fixed: "On $\mathcal G_n$" / "Unconditionally"; "at most $1+\sum_j\Xi_j$" |
| Astra 9 | Step 1 said "A1–A7′ hold", which asserts A7′(b) that part (a) does not assume; "(o)–(vii)" spans the retired (v) | Fixed: "preserves A1–A6, A7′(a), and the truth of A7′(b) at each index"; the items are listed |
| Astra 10 | No convention for the maximum over an empty $J_n$ (already implicit in the signed text) | Fixed: one sentence in Step 5 |
| Astra 11 | Notes 3 and 5 use (D.1), which needs part (b); "With (D.1)" left that implicit | Fixed: "Under (b), for $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$" |
| Astra 3, F4 AB-4, F5 m5 | `CORRESPONDENCE.md` did not exist at the frozen commit; the paths and keys inside the verbatim §§1–2 are relative to the signed file | `CORRESPONDENCE.md` is built by a separate seat with `THM2_SHORT.md` line numbers and the Lean column, then checked; the head now names the signed phase-1 file and the two keys. §§1–2 stay verbatim |
| F4 AB-5, F5 m6 | Rows of the writers' tables (B.4's sum bound; line offsets; three missing threshold rows; one "kept" that is "compressed"; one range) | Corrected in the writers' tables and in `CORRESPONDENCE.md` |

## One change the lead made on the correspondence seat's finding (D1)
The seat that built `CORRESPONDENCE.md` found the only "changed" row of the threshold table: with $2^j$ in place of
$e^{j\epsilon_n}$ in Lemma C.6, the condition "$q_n\le\frac12$" of $n_0$ sat on a larger $q_n$ than the signed one, so
$n_0$ (hence $n_{\rm FD}$, $n^\circ$, $n_E$) could exceed the signed value. F5 and Astra saw the same and judged it
harmless: $n_E$ is an existence constant, and the HQ-signed plan said so in advance. **I reverted it anyway.** HQ has
since ruled "every value kept" and has refused a Lean change because the Lean must match the paper, and Lean's `NCond.q`
(`ThmS/FD/Frame.lean:141`) encodes the signed $q_n$. Lemma C.6 therefore keeps the signed $\Upsilon_n$, $q_n$,
$\epsilon_n$ and the signed $n_0$ conditions; Lemma C.5 stays inlined in its proof. Cost: a few lines. With it, no
threshold, event or constant of the short proof differs from the signed one, and Astra's clarity point about the
distant $\log2$ test and F5's m4 fall away.

## What was not changed, and why
- The double use of the symbol $q_n$ and the local name $\upsilon_n$: inherited from the signed text; a clause is added, nothing renamed.
- Astra's offer to retain the signed moment-generating-function proof of C.1(a) for real degrees of freedom: not taken;
  HQ adopted the citation (D6) and every use is at an integer rank.
- Further shortening: asked whether it sees more clean same-proof savings, Astra finds **about 4–6 source lines**
  (the Plan, the opening of note 3 / Lemma A.7, one sentence on $n_0$), and adds: "I see no basis in these edits for a
  495-line estimate." Not taken tonight: the gain is within the noise of the fixes above, and HQ ruled that the faithful
  text stands. Carried to the owner with the other options.
- Astra's one clarity point (the reason for $\log2$ in the proof of C.6(a) sits far from its $n_0$ test): its proposed
  parenthesis is added.

## Re-check
Each fix is a wording change of at most two lines. After the writers apply them, F4 and F5 re-read the changed lines of
their halves (the diff v1 → v1.1) and confirm or object; their confirmations are appended to their reports.
