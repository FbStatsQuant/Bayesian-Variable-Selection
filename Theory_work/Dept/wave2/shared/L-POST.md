# L-POST@1.0 — posterior summaries (owner: Lead-S)

**Status, as consumed by Thm S: PROMISING until the council N7-R2 PASS and the Manager's approval are recorded in the final status line of `Dept/wave2/S/PROOF.md` §8, DEFINITIVE thereafter.** Check record: Sol line check at `5da5aea7` VERIFIED (`Dept/wave2/S/LINECHECK_SOL.md`); selection proof council R1 PASS on `b1527ade`; statement and proof unchanged since `5da5aea7`. (Deterministic; written in full here; restates the checked SL0, `Wave1C/C-PACK/lemmas/I4_SL_corollaries.md`
@ 8c7f8dadd2025258, `INFRA/registry/claims.tsv:71` C-PACK:SL0 PROVED-CHECKED). Base: LOCK v1.0.1 (f47c99eb).
Interface: `Theory_work/Dept/wave1_plan/MASTER_PROOF_PLAN.md` §1 row L-POST (frozen). Consumers: Thm S, Thm M, Cor M1.
Lean tier 1 (full proof; L-LEAN `T21HPM.lean` covers the HPM part).

## Statement
Let $p\ge1$, let $\pi$ be any probability on $2^{[p]}$ (in particular on $\Omega\subseteq2^{[p]}$, extended by $0$), and let
$S_0\subseteq[p]$. Put $\delta:=1-\pi(S_0)$, $\mathrm{PIP}_j:=\pi(\{S:j\in S\})$, $\mathrm{MPM}:=\{j:\mathrm{PIP}_j>\tfrac12\}$,
and let HPM be any maximiser of $\pi$ (any tie rule). Then:
1. $\max_{1\le j\le p}|\mathrm{PIP}_j-\mathbf 1\{j\in S_0\}|\le\delta$; more generally $|\pi(B)-\mathbf 1_B(S_0)|\le\delta$ for every
   $B\subseteq2^{[p]}$.
2. If $\pi(S_0)>\tfrac12$, then $S_0$ is the unique maximiser of $\pi$ (so $\mathrm{HPM}=S_0$ for every tie rule) and
   $\mathrm{MPM}=S_0$.
3. $\sup_{h:2^{[p]}\to[0,1]}\big|\sum_S\pi(S)h(S)-h(S_0)\big|=\delta$.
4. For $J\subseteq S_0$ and $j\in J$: $1-\mathrm{PIP}_j\le\pi(\{S:S\not\supseteq J\})$.

## Proof
1. $\pi(B)-\mathbf 1_B(S_0)=\sum_{S\ne S_0}\pi(S)(\mathbf 1_B(S)-\mathbf 1_B(S_0))$, and each bracket lies in $[-1,1]$, so
   $|\pi(B)-\mathbf 1_B(S_0)|\le\sum_{S\ne S_0}\pi(S)=\delta$. Take $B=\{S:j\in S\}$.
2. For $S\ne S_0$: $\pi(S)\le\delta=1-\pi(S_0)<\tfrac12<\pi(S_0)$. By 1, $j\in S_0\Rightarrow\mathrm{PIP}_j\ge1-\delta>\tfrac12$
   and $j\notin S_0\Rightarrow\mathrm{PIP}_j\le\delta<\tfrac12$; so $\mathrm{MPM}=S_0$.
3. "$\le$": as in 1 with $h(S)-h(S_0)\in[-1,1]$. "$\ge$": $h=\mathbf 1\{S\ne S_0\}$ gives $\sum_S\pi(S)h(S)-h(S_0)=\delta$.
4. $\{S:j\notin S\}\subseteq\{S:S\not\supseteq J\}$ since $j\in J$; so $1-\mathrm{PIP}_j=\pi(j\notin S)\le\pi(S\not\supseteq J)$. ∎

*Remark (zero extension).* If $S_0\notin\Omega$ (e.g. $s_0>K$), $\pi(S_0)=0$, $\delta=1$, and 1, 3 are trivial; 2 is vacuous.
