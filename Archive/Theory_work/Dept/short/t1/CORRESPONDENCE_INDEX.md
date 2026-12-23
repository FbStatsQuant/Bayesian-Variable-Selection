# CORRESPONDENCE_INDEX: old step -> new place, for the whole proof of Theorem 1

Worker W6, Team T1, 2026-12-09. A flat index of the five notes tables in `tex/` (`T1_core`, `T1_contraction`, `T1_design`, `T1_scale_hell`, `T1_thm1`, each `<unit>.notes.md`, section (a), as updated on 2026-12-09) and of `REMOVED_MERGED.md`; no new judgement. Old line numbers are those of the frozen files at git tag `proof-thm1-original` (`Manuscript/jrssb_draft/appendix/`); new line numbers are those of the units at `298f244f` (core 303, contraction 140, design 330, scale/Hellinger 139, Theorem 1 proof 224 lines). Moved unit: `T1_moved_to_appB.tex`.

Order: block I follows `A1_thm1.tex` from l.1 to its end; block II follows `A0f_proof_D.tex`; block III lists the §A.1 items on Theorem 1's path in the order the proof uses them (scale and Hellinger, window, definitions, design, fixed-design core, contraction). Fates use the vocabulary of `REMOVED_MERGED.md`: kept / kept shortened / merged into ... / inlined into ... / moved / removed as duplicate of ... / removed as tangent. "(part)" marks a row whose item is kept except for the part named.

"Checked by" gives the part of `CHECK_F3.md` that read the old item against its new place: B1 `T1_core`, B2 `T1_thm1` (sources `A1_thm1.tex` l.1-455, `A0f_proof_D.tex`, `A0a_setting.tex` l.75-90), B3 `T1_contraction`, B4 `T1_design`, B5 `T1_scale_hell`.

| # | Old step (file:lines, label) | New place (unit:lines, label) | Fate | Checked by |
|---|---|---|---|---|
| **I** | **`A1_thm1.tex`** | | | |
| 1 | `A1_thm1.tex:7–19` (`app:thm1`): heading, introduction, two `\todo` | `T1_thm1.tex:7–12` (`app:thm1`) | kept shortened | third Fable, CHECK_F3.md Part B2 |
| 2 | `A1_thm1.tex:23–27, 37–44` (`A1:sec:conv`): conventions, defined posterior, failure convention, $B_n$, $\mathfrak F_n$, outer probability | `T1_thm1.tex:17–28` (`A1:sec:conv` l.14) | kept shortened | third Fable, CHECK_F3.md Part B2 |
| 3 | `A1_thm1.tex:28–31`: response-scale coordinates $(S,\theta,v)$ | none | removed as tangent | third Fable, CHECK_F3.md Part B2 |
| 4 | `A1_thm1.tex:32–36, 198–220` (`A1:sec:support`, `A1:lem:support`, `A1:eq:C4`): the two supports, support lemma | `T1_thm1.tex:29–31` (convention) and `103–104` (one sentence in Step 3) | inlined into Step 3 | third Fable, CHECK_F3.md Part B2 |
| 5 | `A1_thm1.tex:47–88`: (I-1) to (I-3), restatements of `lem:B-scale`, `lem:B-window`, `lem:B-des` | `T1_scale_hell.tex:13` (`lem:B-scale`); `T1_design.tex:244` (`lem:B-window`), `272` (`lem:B-des`); applied in `T1_thm1.tex:81–93, 106–116` | removed as duplicate of `lem:B-scale`, `lem:B-window`, `lem:B-des` | third Fable, CHECK_F3.md Part B2 |
| 6 | `A1_thm1.tex:90–143` (`A1:eq:C2`): (I-4), (I-5), restatements of `prop:B-contract`, `lem:B-aux-core`, `lem:B-aux-transfer`, `lem:B-hell`, `lem:B-D-exc`, cross-checks | `T1_contraction.tex:55` (`prop:B-contract`); `T1_core.tex:81` (`lem:B-aux-core`); `T1_contraction.tex:1` (`lem:B-aux-transfer`); `T1_scale_hell.tex:73` (`lem:B-hell`) | removed as duplicate of the four statements it restates | third Fable, CHECK_F3.md Part B2 |
| 7 | `A1_thm1.tex:145–148`: (I-6), the design event on the window | `T1_thm1.tex:106–116` (Step 4) | inlined into Step 4 | third Fable, CHECK_F3.md Part B2 |
| 8 | `A1_thm1.tex:150`: (I-7), the candidate problem | `T1_thm1.tex:199–224` (`A1:sec:cor`) | inlined into the proof of Corollary 2(i) | third Fable, CHECK_F3.md Part B2 |
| 9 | `A1_thm1.tex:152–173` (`A1:sec:const`, `A1:eq:consts`): constants, $c_H$, $M_0$, $C_1$, $n_0^{\rm A}$, $n_0(M)$ | `T1_thm1.tex:37–62` (`A1:sec:const` l.37, `A1:eq:consts` l.51) | kept shortened | third Fable, CHECK_F3.md Part B2 |
| 10 | `A1_thm1.tex:175–188` (`A1:lem:dep`): dependence of the constants | `T1_thm1.tex:64–68` | inlined into `A1:sec:const` | third Fable, CHECK_F3.md Part B2 |
| 11 | `A1_thm1.tex:190–196` (`A1:eq:arith`): arithmetic | `T1_thm1.tex:70–74` (`A1:eq:arith` l.71) | kept | third Fable, CHECK_F3.md Part B2 |
| 12 | `A1_thm1.tex:222–256` (`A1:sec:joint`, `A1:lem:joint`): joint bound on the good event | `T1_thm1.tex:120–121` (cited property of the good event); the clause is `T1_contraction.tex:128–133` | removed as duplicate of the good-event clause of `prop:B-contract` | third Fable, CHECK_F3.md Part B2 |
| 13 | `A1_thm1.tex:258–312` (`A1:sec:proof`): Steps 0 to 4 (scale, level, event, design event), A1 l.264–312 | `T1_thm1.tex:76–116` (Step 0 l.81–83, Step 1 l.85–93, Step 2 l.95–99, Step 3 l.101–104, Step 4 l.106–116) | kept shortened | third Fable, CHECK_F3.md Part B2 |
| 14 | `A1_thm1.tex:314–354` (`A1:eq:C5`): Step 5, collect (with the $F_n^+$ digression, cross-checks and `lem:B-D-exc`(c) at l.324–333) | `T1_thm1.tex:118–150` (Step 5; `T1s:null` l.122) | kept shortened | third Fable, CHECK_F3.md Part B2 |
| 15 | `A1_thm1.tex:356–376`: uniformity remark, where-used table | none | removed as tangent | third Fable, CHECK_F3.md Part B2 |
| 16 | `A1_thm1.tex:378–383` (`A1:sec:compl`): note 3, the two parts separately | `T1_thm1.tex:152–167` (`A1:sec:compl` l.152, `T1s:density` l.154) | kept shortened | third Fable, CHECK_F3.md Part B2 |
| 17 | `A1_thm1.tex:385–410` (`A1:lem:uniq`): note 5, uniqueness of the sparse representation | `T1_thm1.tex:169–189` (`A1:lem:uniq`) | kept shortened | third Fable, CHECK_F3.md Part B2 |
| 18 | `A1_thm1.tex:412–423`: note 8, the almost-sure form | `T1_thm1.tex:191–197` | kept shortened | third Fable, CHECK_F3.md Part B2 |
| 19 | `A1_thm1.tex:425–453` (`A1:sec:cor`): proof of Corollary 2(i) | `T1_thm1.tex:199–224` (`A1:sec:cor`) | kept shortened | third Fable, CHECK_F3.md Part B2 |
| 20 | `A1_thm1.tex:457–467` (`A1:sec:slack`): the values of the constants | `T1_moved_to_appB.tex:5` (`A1:sec:slack`) | moved | not covered: `A1_thm1.tex` l.456–680 is outside CHECK_F3 Part B2, and `T1_moved_to_appB.tex` was not released to the checker (CHECK_F3.md l.618) |
| 21 | `A1_thm1.tex:468–547` (`A1:lem:super`, `A1:prop:S`): mass of the supersets; a slack of order $M$ is necessary | `T1_moved_to_appB.tex:16` (`A1:lem:super`), `44` (`A1:prop:S`) | moved | not covered (as row 20) |
| 22 | `A1_thm1.tex:548–664` (`A1:sec:A5`, `A1:prop:C`): exactly collinear predictors | `prop:B-A5` (`B_assumptions.tex:88`, existing) | removed as duplicate of `prop:B-A5` | not covered (as row 20) |
| 23 | `A1_thm1.tex:665–680`: reading, and what is not claimed | none | removed as tangent | not covered (as row 20) |
| **II** | **`A0f_proof_D.tex`** | | | |
| 24 | `A0f_proof_D.tex:3–9` (`sec:B-proof-D`): heading, opening | `T1_thm1.tex:7–12` (`app:thm1`) | removed as duplicate of the §A.2 introduction | third Fable, CHECK_F3.md Part B2 |
| 25 | `A0f_proof_D.tex:11–26`: reading conventions (R-a) to (R-d) | `T1_thm1.tex:44–51` ((R-b), (R-c)) and Step 1 `85–93` ((R-d)) | merged into `A1:sec:const` and Step 1; (R-a) removed as tangent | third Fable, CHECK_F3.md Part B2 |
| 26 | `A0f_proof_D.tex:28–45` (`eq:B-D-constants`): constants | `T1_thm1.tex:39–62` (`A1:eq:consts` l.51) | removed as duplicate of `A1:sec:const` | third Fable, CHECK_F3.md Part B2 |
| 27 | `A0f_proof_D.tex:47–63`: larger exceptional set, $\mathcal F_n$ | `T1_thm1.tex:130–143` (inclusion and partial retention, Step 5) | removed as duplicate of the Step 5 inclusion | third Fable, CHECK_F3.md Part B2 |
| 28 | `A0f_proof_D.tex:65–79`: setting of the next lemma ($\mathcal E^M_{\rm des}$, $\mathcal E^{\rm if}_t$, $\mathcal E^{\rm good}_t$, ${\rm Bad}_t$) | `T1_thm1.tex:32–34` (names of the events), `106–150` (Steps 4, 5) | merged into Steps 4 and 5 | third Fable, CHECK_F3.md Part B2 |
| 29 | `A0f_proof_D.tex:81–129` (`lem:B-D-exc`)(a): $\{p_{\rm ret}<p\}$, retention | `T1_thm1.tex:113`, `140–143` | inlined into Step 4 and Step 5 (it is `lem:B-des`(i)) | third Fable, CHECK_F3.md Part B2 |
| 30 | `lem:B-D-exc`(b): the constant response is null (A0f:86, 100–103) | `T1_thm1.tex:121–128` (`T1s:null` l.122) | inlined into Step 5 | third Fable, CHECK_F3.md Part B2 |
| 31 | `lem:B-D-exc`(c1)–(c3): inclusion, union bound (A0f:87–95, 104–128) | `T1_thm1.tex:118–121`, `130–143` | inlined into Step 5 | third Fable, CHECK_F3.md Part B2 |
| 32 | `A0f_proof_D.tex:131–207` (`prop:B-D-explicit`): Steps 0 to 5 | `T1_thm1.tex:76–150` (`A1:sec:proof`) | removed as duplicate of `A1:sec:proof` | third Fable, CHECK_F3.md Part B2 |
| 33 | `A0f_proof_D.tex:209–216` (`rem:B-D-as`): almost-sure convergence | `T1_thm1.tex:191–197` | removed as duplicate of the almost-sure form (row 18) | third Fable, CHECK_F3.md Part B2 |
| **III** | **§A.1 items on Theorem 1's path** | | | |
| 34 | `A0a_setting.tex:75–87` (`thm:th-dist`): statement and threshold paragraph | `T1_thm1.tex:154–167` (`T1s:density`) | kept shortened (replaced by the density consequence of note 3) | third Fable, CHECK_F3.md Part B2 |
| 35 | `A0c_tools.tex:128–139`: setting of the scale lemma | `T1_scale_hell.tex:1–11` | kept shortened | third Fable, CHECK_F3.md Part B5 |
| 36 | `A0c_tools.tex:144–162` (`lem:B-scale`): statement (a) to (f), closing sentence | `T1_scale_hell.tex:13–34` (`lem:B-scale`) | kept | third Fable, CHECK_F3.md Part B5 |
| 37 | `A0c_tools.tex:166–176`: proof of (a), (b) | `T1_scale_hell.tex:37–44` | kept shortened | third Fable, CHECK_F3.md Part B5 |
| 38 | `A0c_tools.tex:177–194`: proof of (c) (display `eq:B-hell-affine`) | `T1_scale_hell.tex:45–58` | kept shortened (display inlined, label dropped) | third Fable, CHECK_F3.md Part B5 |
| 39 | `A0c_tools.tex:195–204`: proof of (d), (e), (f) | `T1_scale_hell.tex:59–68` | kept shortened | third Fable, CHECK_F3.md Part B5 |
| 40 | `A0c_tools.tex:207–211`: closing remark of the scale lemma | `T1_scale_hell.tex:70–71` | removed as tangent (part) | third Fable, CHECK_F3.md Part B5 |
| 41 | `A0c_tools.tex:216–230` (`lem:B-hell`): statement (a), (b) | `T1_scale_hell.tex:73–90` (`lem:B-hell`) | kept | third Fable, CHECK_F3.md Part B5 |
| 42 | `A0c_tools.tex:234–268`: proof of (a), measurability, affinity of two normal laws, pointwise bound | `T1_scale_hell.tex:94–124` | kept shortened | third Fable, CHECK_F3.md Part B5 |
| 43 | `A0c_tools.tex:270–286`: proof of (b) | `T1_scale_hell.tex:125–138` | kept shortened | third Fable, CHECK_F3.md Part B5 |
| 44 | `A0c_tools.tex:289–290`: remark after `lem:B-hell` | none | removed as tangent | third Fable, CHECK_F3.md Part B5 |
| 45 | `A0c_tools.tex:292–312` (`lem:B-window`): statement and proof | `T1_design.tex:244–264` (`lem:B-window`) | kept shortened | third Fable, CHECK_F3.md Part B4 |
| 46 | `A0c_tools.tex:314–315`: closing remark ($M=1$) | `T1_design.tex:266–267` | removed as tangent (part: the clause on `thm:th-select`) | third Fable, CHECK_F3.md Part B4 |
| 47 | `A0d_cited.tex:18–25`: fixed designs | `T1_core.tex:3–10` | kept shortened | third Fable, CHECK_F3.md Part B1 |
| 48 | `A0d_cited.tex:48–65` (`def:B-fd`): (E), (C), (ND) | `T1_core.tex:12–27` (`def:B-fd`) | kept shortened (subset: the selection conditions are not taken) | third Fable, CHECK_F3.md Part B1 |
| 49 | `A0d_cited.tex:67–72`: the cutoff $m_n(t)$ | `T1_core.tex:23–26` (`T1s:mn` l.24) | kept | third Fable, CHECK_F3.md Part B1 |
| 50 | `A0d_cited.tex:75–95`: design events, constants $c_1$, $c_2$, $g_0$, $\mathcal E_0$, $\mathcal E^+_{\rm des}(q)$ | `T1_design.tex:3–20` | kept shortened | third Fable, CHECK_F3.md Part B4 |
| 51 | `A0d_cited.tex:97–121` (`prop:B-conc`): statement (a) to (g) | `T1_design.tex:53–77` (`prop:B-conc`) | kept | third Fable, CHECK_F3.md Part B4 |
| 52 | `A0i_cited_proofs.tex:18–47` (`lem:B-aux-subg`) | `T1_design.tex:22–51` (`lem:B-aux-subg`) | kept shortened (statement kept, proof shortened) | third Fable, CHECK_F3.md Part B4 |
| 53 | `A0i_cited_proofs.tex:203–266`: proof of `prop:B-conc`, preamble, (a), (b) | `T1_design.tex:79–125` | kept shortened | third Fable, CHECK_F3.md Part B4 |
| 54 | `A0i_cited_proofs.tex:268–351`: proof of (c), Steps 0 to 4 | `T1_design.tex:127–205` | kept shortened (the kernel step is kept in full) | third Fable, CHECK_F3.md Part B4 |
| 55 | `A0i_cited_proofs.tex:353–399`: proof of (d) to (g) | `T1_design.tex:207–241` | kept shortened | third Fable, CHECK_F3.md Part B4 |
| 56 | `A0e_design.tex:3–16`: section opening, $M_E$, $M_C$, $c_D$, roadmap | `T1_design.tex:269–270` | removed as tangent (part: roadmap and $M^{\rm sel}_E$) | third Fable, CHECK_F3.md Part B4 |
| 57 | `A0e_design.tex:18–31` (`lem:B-des`): hypotheses, (P), (P$^+$) | `T1_design.tex:272–282` (`lem:B-des` l.272) | kept | third Fable, CHECK_F3.md Part B4 |
| 58 | `A0e_design.tex:32–52`: items (i) to (v), (DG), (ND), (W) | `T1_design.tex:286–305` | kept | third Fable, CHECK_F3.md Part B4 |
| 59 | `A0e_design.tex:58–79`: proofs of (P) to (v) | `T1_design.tex:311–326` | kept shortened (proof of (iii) removed as duplicate, pointer in the statement) | third Fable, CHECK_F3.md Part B4 |
| 60 | `A0e_design.tex:82–88`: remarks 1 to 3 | `T1_design.tex:329–330` (remark 3) | removed as tangent (part: remarks 1 and 2); remark 3 kept | third Fable, CHECK_F3.md Part B4 |
| 61 | `A0i_cited_proofs.tex:141–160` (`lem:B-aux-ridge`) | `T1_core.tex:29–49` (`lem:B-aux-ridge`) | moved | third Fable, CHECK_F3.md Part B1 |
| 62 | `A0i_cited_proofs.tex:402–406`: roadmap of the contraction proof | none | removed as tangent | third Fable, CHECK_F3.md Part B1 |
| 63 | `A0i_cited_proofs.tex:408–421` (`eq:B-aux-CX`): constants $C_{X,1}$ to $C_{X,8}$, $C_X$, $M_X$ | `T1_core.tex:51–63` (`eq:B-aux-CX` l.53) | moved | third Fable, CHECK_F3.md Part B1 |
| 64 | `A0i_cited_proofs.tex:409, 432–437, 444`: the exponent $\kappa_0\in(0,1)$ | `T1_core.tex:51, 67–73, 83–84` | removed as tangent ($\kappa_0=\frac12$ only) | third Fable, CHECK_F3.md Part B1 |
| 65 | `A0i_cited_proofs.tex:422–440`: $\eta_1$, $\eta_2$, $\mathsf u_{n,t}$, `eq:B-aux-nX`, `eq:B-aux-sandwich` | `T1_core.tex:64–79` (`eq:B-aux-nX` l.67, `eq:B-aux-sandwich` l.74) | moved | third Fable, CHECK_F3.md Part B1 |
| 66 | `A0i_cited_proofs.tex:442–455` (`lem:B-aux-core`): statement | `T1_core.tex:81–91` (`lem:B-aux-core`) | moved | third Fable, CHECK_F3.md Part B1 |
| 67 | `A0i_cited_proofs.tex:458–490`: notation, Step 1 | `T1_core.tex:94–122` | moved | third Fable, CHECK_F3.md Part B1 |
| 68 | `A0i_cited_proofs.tex:492–530`: Step 2, (G1) to (G3), (2a) to (2c), classes $\mathcal M_1$ to $\mathcal M_4$ | `T1_core.tex:124–160` | moved | third Fable, CHECK_F3.md Part B1 |
| 69 | `A0i_cited_proofs.tex:532–561`: Step 3 ($\mathcal M_1$) | `T1_core.tex:162–190` | moved | third Fable, CHECK_F3.md Part B1 |
| 70 | `A0i_cited_proofs.tex:563–609`: Step 4 ($\mathcal M_2$) | `T1_core.tex:192–236` | moved | third Fable, CHECK_F3.md Part B1 |
| 71 | `A0i_cited_proofs.tex:611–634`: Step 5 ($\mathcal M_3$) | `T1_core.tex:238–258` | moved | third Fable, CHECK_F3.md Part B1 |
| 72 | `A0i_cited_proofs.tex:636–682`: Steps 6, 7 ($\mathcal M_4$, conclusion) | `T1_core.tex:260–303` | moved | third Fable, CHECK_F3.md Part B1 |
| 73 | `A0i_cited_proofs.tex:684–697` (`lem:B-aux-transfer`): statement | `T1_contraction.tex:1–13` (`lem:B-aux-transfer`) | moved | third Fable, CHECK_F3.md Part B3 |
| 74 | `A0i_cited_proofs.tex:699–730`: proof of the transfer lemma | `T1_contraction.tex:16–42` | moved | third Fable, CHECK_F3.md Part B3 |
| 75 | `A0d_cited.tex:123–128`: setting paragraph of the contraction bound | `T1_contraction.tex:44–53` | kept shortened | third Fable, CHECK_F3.md Part B3 |
| 76 | `A0d_cited.tex:130–154` (`prop:B-contract`, `eq:B-contract`): statement, "Moreover", four events | `T1_contraction.tex:55–76` (`prop:B-contract`) | moved (general $\kappa_0$ and $\sigma_*^2$ removed as tangent) | third Fable, CHECK_F3.md Part B3 |
| 77 | `A0d_cited.tex:156–158`: remark on $\mathcal E^{\rm int}_t$ | none | removed as tangent | third Fable, CHECK_F3.md Part B3 |
| 78 | `A0i_cited_proofs.tex:733–771`: constants and events, fixed design given the design, measurability, Fubini | `T1_contraction.tex:80–107` | moved | third Fable, CHECK_F3.md Part B3 |
| 79 | `A0i_cited_proofs.tex:773–803`: pointwise step, final $d_H^2$ bound, probability bound | `T1_contraction.tex:109–139` | moved | third Fable, CHECK_F3.md Part B3 |
| 80 | `A0i_cited_proofs.tex:805–812`: general noise variance | none (Theorem 1, Step 1: `T1_thm1.tex:85–93`) | removed as duplicate of Theorem 1's Step 1 | third Fable, CHECK_F3.md Part B3 |
