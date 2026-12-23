# R_A_FABLE: gating review of Pod 4 commit A

Reviewer: Fable 5.2, non-author. Date 2026-12-09.
Commit `c0bbc954` against base `8701b940` (A6 1003 → 927 lines). Line numbers below are those of
`Manuscript/jrssb_draft/appendix/A6_thm4.tex` at `c0bbc954`, read with `git show` (the working tree has later,
uncommitted A6 edits and was not used).

## Verdict: PASS-WITH-FIXES

**BLOCKER 0, FIX 3, NIT 6.**

No proof step is lost, merged or reordered, and no event, constant, exponent or quantifier changed. The three fixes
are in prose the commit added or orphaned: two in the Section 2 pointer paragraph (l.18–23) and one dangling
reference (l.924). Each is a one-line edit, zero-Lean, outside every lock span.

## Fixes (apply before the SHA goes to the Theory manager)

| # | Line | Issue | Exact fix (old → new) |
|---|---|---|---|
| F1 | 22 | **False pointer.** "(the $\xi$ of~\eqref{eq:start})": the display `eq:start` contains no $\xi$. The temperature $\xi$, $\gamma_\xi$ and $q_\xi$ are introduced in the text between `eq:start` and `eq:Mn` (02_model_method.tex l.283–284). | `(the $\xi$ of~\eqref{eq:start})` → `($\xi$ in the text after~\eqref{eq:start})` |
| F2 | 18–19 | **Symbols used but not named.** (a) $\pi$ is missing from the list, although the same paragraph uses it ("$q_1=\pi$") and l.153 uses its definition $\pi=\varpi m/Z$ to derive $Z$ and $M_n$. The base named it ("$\pi$ … as in the statement"). `eq:posterior` defines $\Pi(S\mid D_n)$, not the letter $\pi$; that is in Section 2.5. (b) $X_S$ is used in the proof of Lemma P (l.141, 144) and is no longer introduced: the base had "$G_S=X_S^\top X_S$, $z_S=X_S^\top y$" with the standardisation sentence. | l.18: `$G_S$, $z_S$, $H_S$, $Q_S$ of~\eqref{eq:HS};` → `the standardised design $X$ and its columns $X_S$; $G_S$, $z_S$, $H_S$, $Q_S$ of~\eqref{eq:HS};` <br> l.19: `$Z$, $\PIP_j$ of~\eqref{eq:posterior};` → `$Z$, $\PIP_j$ of~\eqref{eq:posterior}, with $\pi(S)=\varpi(S)m(S)/Z$;` |
| F3 | 924 | **Dangling reference created by the cut.** U11 deleted the opening sentence of the worst-case subsection ("The paragraph on the worst case in the statement makes two claims …"). The closing sentence "The last two sentences of the paragraph are consequences." now has no antecedent. | `The last two sentences of the paragraph are consequences.` → ``The last two sentences of the paragraph ``Worst case'' of the statement are consequences.`` |

F1 and F2 add no new `\ref`; they use only labels the commit already cites.

## Nits (optional)

| # | Line | Issue | Suggested text |
|---|---|---|---|
| N1 | 20 | "$e_b$ … of~\eqref{eq:recursion}" declares two definitions equal that differ out of range: Lemma 0 sets $e_b(j):=0$ for $j>\min(\lvert C_b\rvert,K)$, Section 2 does not cap at $K$. No value with $j>K$ is ever used, so nothing breaks. Also the sampler is described after `eq:recursion`, not in it. | `$e_b$ and the backward sampler of~\eqref{eq:recursion}, where Lemma~\ref{A6:lem0} writes` → `the recursion~\eqref{eq:recursion} and the backward sampler described after it, which Lemma~\ref{A6:lem0} restates with` |
| N2 | 114 | (C3): "built from" → "of" leaves $o_j$ without its continuity reason; the phrase now attaches to the acceptance ratios only. | `$1\wedge(\text{ratio})$ of the positive continuous functions` → `$1\wedge(\text{ratio})$, built from the positive continuous functions` |
| N3 | 149 | "$\Omega\subseteq2^{[p]}$ is finite, so $M_n<\infty$" needs $\pi_0>0$ as well; the base said so. | `is finite, so $M_n<\infty$;` → `is finite and $\pi_0>0$ on it, so $M_n<\infty$;` |
| N4 | 370 | The deleted note "(The symbol $H_S$ of the score is not used again.)" separated $H_S$ (model $S$) from $H_s$ (horizon $s$), which differ only by the case of the index. Worth its half line. | restore the sentence after `written $H_t^g$.` |
| N5 | 433 | Hoeffding's (4.11) takes $h>0$; $\lambda=0$ and $l=u$ are trivial but not literally (4.16) (the derivation divides by $b_i-a_i$). | `For $\lambda\ge0$ this is \citep[…]{Hoeffding1963};` → `For $\lambda>0$ this is \citep[eq.~(4.16), p.~22]{Hoeffding1963} (the cases $\lambda=0$ and $l=u$ are trivial);` |
| N6 | 558 | "it has values in $[0,1]$": "it" reads as the event. | `it has values` → `$1-h_j$ has values` |

## The points the writers flagged

| Point | Result |
|---|---|
| **U1, Section 2 pointer** | Checked symbol by symbol against `02_model_method.tex`. Correct: $H_S$, $Q_S$ (`eq:HS`, with $y=\ty$); $m$, $\varpi$, $w$ (`eq:score`, with $p=\pret$, and $\Gamma(a_0+n/2)$ for the base's $\nu$, which A6 no longer uses); $Z$, $\PIP_j$; HPM, MPM; $r$, $\gamma_0$, $\bar Z_0$, $\pi_0$, $d$ (identical to the base formulas); $M_n$; $K$, $\Omega$ (`eq:space`); $J$; $\gamma_\varphi$, $q_\varphi$. $F_b(k)=\Phi_b(k)$ for $0\le k\le K$, so "$F_b$, $k$, $j$ for $\Phi_b$, $a$, $u$" is right. "$p$ stands for $\pret$" agrees with the convention Section 2.5 itself sets. Wrong or missing: **F1** ($\xi$ locator), **F2** ($\pi$, $X_S$). Loose but harmless: N1; also $G_S$, $z_S$, $a_0$, $b_0$ are defined in the sentence before `eq:HS` and $\succ$ in the sentence after `eq:summaries`. |
| **U1 + U2, $Z$ and $M_n$** | The derivation at l.153–157 is complete and correct: $\gamma_0e^d=\varpi r$; $\varpi m=m(\emptyset)\varpi r$; hence $\pi=m(\emptyset)\gamma_0e^d/Z$ and $q_1=\pi$; $Z=\sum_\Omega\varpi m=m(\emptyset)\bar Z_0\pi_0(e^d)$; dividing by $\pi_0=\gamma_0/\bar Z_0$ gives `A6:e-pos`. It sits in the paragraph after the proof of Lemma P, not inside it. Nothing before l.153 uses the formulas: Lemma P needs only $M_n=\max\pi/\pi_0$. It does rely on $\pi=\varpi m/Z$, which is F2(a). $\mu(g)$ is defined in the Conventions before its first use. |
| **U3, Lemma 1(b)** | Same route as the base, compressed. Thm 1.7.1 (uniqueness of the product measure), boundedness ⇒ integrability, Thm 1.7.2 (measurability of $\bar g$ is part of Fubini; take $C$ the whole space) and the identity with $\mathbf 1_C$ are all kept. Example 4.1.7 is the same conclusion. Passes. |
| **U5, "lies between 0 and $v$"** | Equivalent to the base's two cases, and enough: $0$ and $v$ both lie in $[l,u]$. Passes. |
| **U6, Hoeffding** | (4.16) is $\E e^{h(X_i-\mu_i)}\le e^{h^2(b_i-a_i)^2/8}$ with arbitrary mean: same centring and constant as the lemma. The $-Y$ clause is correct ($-Y\in[-u,-l]$, same length, $\E e^{\lambda(Y-\E Y)}=\E e^{\lvert\lambda\rvert((-Y)-\E(-Y))}$), so all real $\lambda$ are covered without reading (4.16) beyond $h>0$. Lemma 8 applies it with a multiplier of either sign, which the statement allows. Only N5. The three inlined displays (Lemma 8, pooled first tail, Lemma 9(a) "on $\Delta$") carry the same terms. |
| **U7, PD-T4-1** | Agrees with the statement (04 l.472–473) in all three cases: $\varepsilon_B\le1$ and $\varepsilon_B\le\varepsilon_H$ give $\min=\varepsilon_B$; $\varepsilon_B\le1$ and $\varepsilon_B>\varepsilon_H$ give $\min=\varepsilon_H$; $\varepsilon_B>1$ gives $\varepsilon_H$. Both equations for $\ell$ are right, and (B) is applied only with $s\le1$. Matches the handoff §5.2 wording. |
| **U7, (H) lower by $1-h_j$** | Valid. $\eta_T(1-h_j)=1-\eta_T(h_j)$ gives the event identity; Lemma 5 holds for every $g$ on $E_T$, so $\Gamma_T(1-h_j)=c(1-\PIP_j)$; $1-h_j\in[0,1]$ gives the empty case. With $f'=(1-h_j)-(1-\PIP_j+s)=-f$ the bounding event is the same set as the base's lower-tail event, so event and constant are unchanged. |
| **U10, Borel–Cantelli pointers** | Both hold. Part 5(a) (l.631–634) contains $\P(\bigcap_n\bigcup_{N\ge n}F_N)\le\sum_{N\ge n}\P(F_N)\to0$ for a summable family, and the $s=1/i$ countable intersection. Applied to $F_N\cap\{T(\mathcal G)=\tau\}$ it gives the stated null set because $\bigcap_n\bigcup_{N\ge n}(F_N\cap\{T=\tau\})=\{T=\tau\}\cap\bigcap_n\bigcup_{N\ge n}F_N$. In (b) "by the same argument" is more explicit than the base, which gave no reason there. The slice display and the sum over $\tau$ are byte-identical. |

## Pass 1 by unit

| Unit | Steps kept | New sentences true | Constants, events, quantifiers |
|---|---|---|---|
| U1 (l.1–132) | yes | no: F1; incomplete: F2 | unchanged. PD-T4-2 (l.122) matches the handoff and the paragraph "The event of Part 4". (M1)–(M3), Lemma 0, Definition island byte-identical. |
| U2 (l.133–177) | yes | yes | unchanged; $D_0$ display inlined with the same formula |
| U3 (l.178–271) | yes: $\tau_i$ induction, grouping, (P2) $t=T$ regrouping by slot, "interleaving" sentence | yes; "As for $t<T$" points to the product of kernels at l.251–257 | unchanged |
| U4 (l.272–326) | yes: both symmetry directions, capped Gibbs case, all four ratios | yes | unchanged; "every round and every label" (Lemma 4(a)) intact |
| U5 (l.327–426) | yes | yes | unchanged; "every horizon $s$ and $g$" intact in Lemmas 5, 6 and the backward functions |
| U6 (l.427–536) | yes: both convexity steps, positivity of the brace, both iterate inductions with $w<2$, the $T$ steps of (c) | yes | all exponents unchanged ($T$ vs $T+1$, $4Nv/(T+1)$, $\pm4RNv/T$, $2/k$, $2/T$) |
| U7 (l.537–620) | yes | yes | unchanged; Part 4 now states the one-island bound of the theorem explicitly (true, by the inclusion and (P3)) |
| U8 (l.621–700) | yes: Steps 1–5 complete; second-moment sentence kept for R4 | yes | unchanged; "For every horizon $s\le T$ and $g$" intact |
| U10 (l.799–868) | yes: measurability induction, $B_S^r$, slice by $\tau$, $Q_N^g$ | yes | unchanged; "For each $g$ in the range", "every fixed $g$" intact |
| U11 (l.869–927) | yes | yes, but F3 | unchanged |

Deleted audit sentences (no step content): "No rate of mixing is used …", "These expectations are over the complete
run … (I5)", "No division by the random $z_T$ occurs", the $\psi_+$ parenthesis (its fact $w<2$ stays in the step),
"The equalities used are those of the uninterrupted run … Nothing here conditions on $C$", and the `\todo`.

## Mechanical checks (run on the committed blob, independently of `lockcheck.sh`)

- Labels 45 = 45, same order. 16 theorem-like environments, bodies identical after whitespace normalisation.
  13 labelled displays identical. 62/62 lock spans and every `lean_cited.txt` name present.
- Unlabelled displays 47 → 38: the nine removed are the $m(S)$ display (now `eq:score`) and eight inlined ones, each
  compared term by term.
- Commit touches only A6 outside the pod folder. `$`, brace, `\[ \]` and `\begin/\end` counts balance.
- New `\ref`s all resolve to existing labels in `02_model_method.tex`; `\pret`, `\ty` are defined in `main.tex`.
- A7 consumers: `A6:def-island`, `lem1`(b),(c), `lem2`(P2), `lem3`, `lem4`(a), `lem5`, `lem6`(a),(c), `lem12`, the
  paragraph head "The event of Part 4", the measurability induction and the setting notation are all intact.

## Limits of this review

- No LaTeX build was run by me.
- Hoeffding 1963 and Durrett 2019 were not re-read; theorem, example and page numbers rest on
  `plan/CITE_VERIFY_P1B.md` and the earlier verifications. I checked only that the cited statements, as quoted there
  and as I know them, match the use.
- Pre-existing and out of scope: A6 writes $L$ for $\Lbi$; $o_j$, $W$, $\hat Z$, $\widehat{\mathrm{PIP}}_j$,
  $\widehat{\mathrm{MPM}}$, $\widehat{\mathrm{HPM}}$ are taken from Section 2 and the statement without a pointer; the
  opening says "from Durrett only" three items while Lemma 1(b) also points to Example 4.1.7.
