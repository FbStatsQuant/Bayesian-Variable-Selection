# Astra review of the shortened proof of Corollary 2G

## Findings available for integration

1. **Distinguish the posterior draw from the fixed reference in Lemma Meas.** At `c2g_p2a.tex:42–44` the mean and variance of the fitted law use the fixed projection parameters `β, σ` defined at line 4. Those parameters describe the reference. P2:68–74 used the draw instead. Write the fitted mean as $\bar y+(x-\bar x)^\top b_{\rm draw}$ and the variance as $v$, with $b_{{\rm draw},j}=\vartheta_j/\hat s_j$ on $S$ and zero elsewhere. The normal affinity, integrated against the fixed design law, is then measurable in the draw and $H_n$ as required. At line 38, the first row gives the means and the remaining blocks give the raw cross-products used for centring.
2. **Identify the density in the heavy-tail example.** At `c2g_rem.tex:109–111` the subject is $U=\mathsf T/\sqrt3$ and “its density” is the density of $\mathsf T$. Restore “The density of $\mathsf T$” from P2:429–431. The tail computation and its constants are correct.

The reference size lemma at `c2g_rem.tex:16–29` checks out against Theorem 1, including its joint event and failure convention. The explicit failure union in transfer (ii), and all four constants in the compressed Step 5, also check out.
