# Infinitely many odd terms in Gutkovskiy's sequence

Gutkovskiy's greedy sequence has infinitely many odd terms. Equivalently it visits infinitely many even prime-power partial sums, so infinitely many distinct powers of two occur as partial sums. This result concerns the actual frozen recurrence. Whether every positive even number occurs remains open. [Fixed OEIS A287662, revision 4](https://raw.githubusercontent.com/oeis/oeisdata/539e9c691cf8155b3c1aee211f57bd15f6acab75/seq/A287/A287662.seq) · [Earlier parity bound and finite replay](https://github.com/lean4human/L4H-20261227-050659-0ECD-GutkovskiyPrimePowerPartialSumEvens/issues/2)

Write $S_n$ for the sum through term $n$. The seed is $S_1=1$. Every later step exists: a prime greater than twice $S_n$ has positive difference from $S_n$ exceeding all terms used so far. Thus all positive terms after the seed are fresh, $S_n$ strictly increases to infinity, and it is a prime power for each $n\ge2$.

Suppose the set $D$ of odd terms were finite, and take a stage after all its members were used. Parity then stays constant. If it stays even, every later sum is a positive power of two. At any even sum $P$, the increment $P$ is unused because there are at least two strictly positive terms in the prefix whose sum is $P$. Thus the next sum, if even, is exactly $2P$. In an even tail all sufficiently large powers of two must therefore be visited.

To rule this out, fix one sufficiently large exponent $r_0$. For each $d∈D$, choose an odd prime divisor $p_d$ of $2^{r_0}+d$ with exact exponent $e_d$. Let $L$ be a common multiple of the multiplicative orders of $2$ modulo the numbers $p_d^{e_d+1}$. At $r=r_0+mL$ and sufficiently large $m$, none of $2^r+d$ for $d∈D$ is a prime power. Its exact $p_d$-valuation is unchanged and the number is larger than $p_d^{e_d}$. Bertrand's postulate supplies a prime strictly between $2^r$ and $2^{r+1}$, since the upper endpoint is composite. Its odd difference from $2^r$ is outside $D$, contradicting the claimed doubling step.

Thus the permanent parity would have to be odd. For a sufficiently large power $T=2^k$, let $S_i<T<S_{i+1}$ be the unique crossing. The increment $T-S_i$ is a positive odd integer and is smaller than the chosen term. As $T$ itself is a prime power, this smaller increment must already be used, so $T-S_i$ belongs to $D$. Hence for every sufficiently large $k$ there is some $d\in D$ for which $2^k-d$ is an odd prime power.

Fix an exponent $k_0$ sufficiently large that $2^{k_0}-d>1$ for every $d\in D$. For each $d$, choose an odd prime $p_d$ dividing $2^{k_0}-d$, and let $e_d>0$ be its exact valuation. Let $L$ be a common multiple of the multiplicative orders of $2$ modulo $p_d^{e_d+1}$. For $k=k_0+mL$, each number $2^k-d$ has exact valuation $e_d$ at $p_d$. For positive, sufficiently large $m$ it exceeds $p_d^{e_d}$. It has the prime divisor $p_d$ and cannot be a power of $p_d$, so it is no prime power. This contradicts the crossing requirement and proves infinitude of odd terms. Each odd term after the seed changes the parity of the sum, so there are infinitely many entrances into even sums.

In fact, at sufficiently large visited even sums $S=2^r$, the next sum is odd. If the next sum were even it would be at least $2S$. The number of odd terms already used is at most $1+2r$, since each even sum comes from a visited power of two and accounts for at most one entrance and one exit. The prime number theorem gives more than $1+2r$ primes strictly between $S$ and $2S$ for large $r$. Thus an unused odd difference yields an earlier eligible next sum. Consequently all sufficiently late visits to powers of two are surrounded by two consecutive odd terms, one entering and one exiting.

The accompanying Lean module checks exact valuation under the required modular congruence and the resulting obstruction to being a prime power. The greedy crossing, Bertrand argument and prime number theorem deduction above are written. [Frozen Lean target](https://github.com/lean4human/L4H-20261227-050659-0ECD-GutkovskiyPrimePowerPartialSumEvens/blob/5782ccf20486a0df5bcd79fabb060923016d5c45/lean/targets/proposition/Target.lean)

Recheck the Lean module with Lean 4.35.0 and the topic's Mathlib dependencies on LEAN_PATH.

~~~sh
export LEAN_PATH=".:${LEAN_PATH:-}"
lean --trust=0 -DwarningAsError=true -o ExactValuation.olean ExactValuation.lean
leanchecker ExactValuation
~~~

Ilya Gutkovskiy proposed the original even-coverage question. The earlier issue established the logarithmic upper bound for odd terms and later extended exact even coverage through 40,000. The new proof and the Lean module were developed and independently checked with Codex (GPT-6). Original contributions in this directory are available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). [Earlier finite extension](https://github.com/lean4human/L4H-20261227-050659-0ECD-GutkovskiyPrimePowerPartialSumEvens/issues/2#issuecomment-8129946540)

The accompanying detailed [stage analysis](stages.md) sharpens the eventual pair statement to every visit to an even partial sum. It also gives an explicit bound for the next such visit from any odd partial sum. Its [replay script](check.py) independently checks the first 76 terms and all five finite prime-count cases in the proof. Run it with the public OEIS term table saved as `b287662.txt` alongside the script.
