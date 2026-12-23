\item \emph{What the supplement's constructions show} (Propositions O1--O3; every construction satisfies A1--A7$'$). They
      prove \emph{non-implication} from A1--A7$'$, not that no posterior condition can replace the run condition:
      (O1) independent Gaussian columns with $p=n^\alpha$, $\alpha>1$: with probability tending to one there is a set of order
      $n/\log n$ nulls around which local moves, with a point-mass independence proposal, miss $z$ from some endpoint for
      any subexponential number of rounds; so A1--A7$'$ do not imply a guarantee uniform over endpoints and proposals.
      (O2) two correlated nulls fitting opposite noise extremes hold a particle at $z\cup\{j,k\}$ for $T_n\le C_0\log n$ rounds,
      for every proposal fixed before the data (the supremum over such proposals is taken outside the data probability; the
      claim fails for $q=\pi$); in O2 the marks of $j$ at $z$ and at $z\cup\{k\}$ tend to $0$ and $1$, so the band
      condition fails for every $W\supseteq G_1$ (it holds for $W=\{z\}$).
      (O3) the condition ``every mark points the right way at every model'' (the band condition with $W=\Omega$) is not
      implied: at a superset of size $n^{2/3}$ some null's mark tends to one.
      \emph{Open:} whether A1--A7$'$ imply (H-visit) for the method as shipped, with its data-fitted block start law, grid and
      budgets. Neither O1 nor O2 bounds the shipped bridge's occupancy.
\item The band route of (a)--(b) does not need $\pi(z)$ near one; the asymptotic bound in (c) does, and is meant only
      for the limit. At our sample sizes $\pi(z)\approx0.06$--$0.6$, so only (a)--(b) can certify a stored run.
\item Evidence estimation plays no role (Theorem~4 treats it).
\end{enumerate}
