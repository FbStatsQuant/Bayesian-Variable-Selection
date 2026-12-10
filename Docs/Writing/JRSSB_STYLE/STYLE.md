# Style sheet for the JRSSB rewrite

Models: Song & Liang (2015, JRSSB) and its supplement; Bedoya & Li (large series priors); Bedoya, Chi & Li
(Bayesian P-MALA). The mathematics, labels and symbols of the frozen original do not change (see BRIEF.md).

## Voice and tense
- First person plural, active voice, present tense: "we propose", "we show", "we establish". Past tense only
  for what a cited paper did or what a simulation returned.
- Plain declarative sentences, one claim each. No rhetorical questions, slogans or italic catch-phrases.
  Italics only for a term at the place where it is defined.
- State what is proved and under which condition. No praise words ("novel", "powerful", "remarkably").
- British spelling. Name the method once ("which we call SMC-BVS"), then use the name.
- Connectives carry the logic: "hence", "so that", "whereas", "moreover", "i.e.", "see for example".

## How a section opens
- Introduction, without subsections: the problem and the model in the first sentence ("Consider ...");
  the literature by theme, each paragraph ending on what is missing; "In this paper, we propose ...";
  the contributions counted ("First, ... Second, ..."); the nearest work compared; a last paragraph
  "The rest of this paper is organised as follows."
- Every other section opens with two to four sentences that say what it does and in which order
  ("Section 2.1 defines ... Section 2.2 states ..."). A subsection opens with the object it defines.
- An appendix opens with a map: what is proved, where, and in which order.

## Results: statement, then discussion
- Before the statement: one or two sentences on what it shows.
- Statement: "Theorem 1 (name). Assume/Suppose ... Then ..." Hypotheses first; conclusions displayed and
  numbered; say what each constant depends on.
- After the statement, in this order: a reading in words ("Theorem 1 makes two assertions. The first ...");
  the role of each condition; the comparison with the literature; where the proof is and its idea in two
  to four sentences ("The proof, in Appendix A, follows ... and rests on ...").
- Each assumption or condition is followed at once by an ordinary paragraph: what it requires, examples
  in which it holds (bounded, Gaussian designs), what fails without it. Remarks have titles
  ("Remark 1 (Scope).").

## Proofs
- Begin with a roadmap: the approach, the ingredients as named lemmas, the order. Keep the original order.
- Use headed steps ("Step 1 (prior mass)." or "Checking condition 3."). The first sentence of a step
  states its claim; the last says what has been shown ("This proves (15).").
- Show the algebra: displayed chains of inequalities, each line justified by a short clause
  ("by the triangle inequality and (6)", "by Markov's inequality"). Number only the displays that are cited.
- Name and track every constant, and say where it is fixed. Write "for all sufficiently large n" and give
  the threshold when the original gives one.
- "By the same arguments as in the proof of Lemma 2" only where the original argues so. Never "it is
  easy to see" for a step that the original proves. Keep every Lean correspondence note.

## Notation habits
- Define each symbol at first use: "Let ... denote ...". Collect conventions in one "Notation" paragraph.
- Same symbols as the original; no renaming. Subscript n only where the original has it.
- Words in running prose ("for all sufficiently large n", "there is a constant c > 0 such that").
- Refer to "Theorem 1", "Section 2.1", "Appendix A", "condition (9)", "expression (7)".
- Spell out an abbreviation once: "highest posterior model (HPM)".

## Avoid
- In-house jargon and registry ids (ticket and wave names, internal theorem codes), status boxes,
  "proved/checked" labels, version notes.
- Process words: gate, freeze, campaign, lead, wave, audit, sign-off, pipeline. Terms that Section 2
  defines as mathematics (frozen calibration, island, start law, scored set) are kept as defined.
- Meta-commentary on the writing, fragments after colons, dash asides, lists of three for rhythm,
  "in words" boxes where an ordinary paragraph does the work.
- New claims, new citations, new numbers; and the loss of any existing one.
