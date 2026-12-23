---
title: "8. Founder Events"
weight: 80
---

# 8. Founder Events

Explore alternative trajectories by establishing small descendant populations.

## Biological Background

A founder event occurs when a small sample of individuals establishes a new population. Its allele frequencies can differ from those of the source population simply because of sampling. This founder effect may eliminate rare alleles. Genetic drift (random changes in allele frequencies) can further alter the population while it remains small.

[Mayr (1954)]({{< relref "/docs/bibliography#mayr-1954" >}}) proposed that a small, isolated population could undergo a genetic revolution: changes in the frequencies of interacting alleles alter the genetic backgrounds against which selection acts (pp. 178–179). The related founder-flush hypothesis proposes that rapid population expansion under relaxed selection allows new combinations to arise, after which selection may favor a different combination. Neither mechanism guarantees reproductive isolation.

[Barton and Charlesworth (1984)]({{< relref "/docs/bibliography#barton-charlesworth-1984" >}}) reviewed theoretical and empirical evidence. They argued that a single stochastic shift to a substantially different adaptive equilibrium is often unlikely. For example, island colonization and diversification in Hawaiian fruit flies are associated, but isolation, environmental differences, and drift after colonization complicate causal interpretation (pp. 155–158).

[Rundle et al. (1998)]({{< relref "/docs/bibliography#rundle-et-al-1998" >}}) tested a single founder-flush event in laboratory-adapted *Drosophila melanogaster*. Each founder line began with one breeding pair, then expanded. Of 100 established lines, 80 survived to testing and 50 were randomly chosen for mating trials against an outbred control. After 12–14 generations, none showed reproducible positive assortative mating (preferential mating within its own line); retests of the three most promising lines were negative (Fig. 1 and Table 2). This negative result challenges the generality of founder-flush speciation but does not exclude longer-term or context-dependent effects. The experiment tested premating isolation, not all forms of isolation.

## Computational Abstraction

Extend [geographic isolation]({{< relref "/docs/geographic-isolation" >}}) by creating a search group from a narrow sample of an existing population instead of initializing independent populations at the outset. The hypothesis is that sampling a small subset may redirect search toward a different local optimum while inheriting useful adaptations. It may instead discard useful variation and accelerate convergence.

For a minimal implementation:

- **Representation:** Each individual has a binary genotype of length `L = m*b`, divided into `m` blocks of `b` bits. A lineage is a group of descendants of specified founding individuals, identified by a group ID and parent group ID. A group is not necessarily a distinct functional type.
- **Environment:** Maximize the same fixed score in every group. For a block containing `u` ones, let `f(u) = 1` if `u = b`, and `f(u) = 0.8*(b-1-u)/(b-1)` otherwise. The individual's score `F(x)` is the mean of its block scores. Every combination of all-zero and all-one blocks is a local optimum under single-bit mutation.
- **Reproduction:** Select an adult by a tournament of three individuals sampled uniformly with replacement (ties random). Clone it and independently flip each bit with probability `mu`. Replace each group with its offspring; no migration or crossover.
- **Allocation:** Start with capacity `N`. At founding, retain `N-C` randomly sampled adults in the parent, copy `k` individuals sampled without replacement from the remaining `C` donor individuals, and expand those copies to capacity `C`. Use balanced replication without mutation during this initial expansion: each founder gets either floor or ceiling of `C/k` copies, with remaining slots assigned randomly without replacement. Thereafter both groups evolve independently. Require `1 <= k <= C < N`.
- **Parameters:** Total capacity `N`, descendant capacity `C`, founder count `k`, block count `m`, block size `b >= 2`, mutation probability `mu`, founding generation `T`, and subsequent duration `H`.

This asexual model isolates the effect of a sampling bottleneck. It does not model diploidy, relaxed selection, changing environments, or the evolution of mating barriers. A fixed capacity reserves resources for a group, even if its search is unproductive.

Figure 8.1 shows a founding event with `N = 8`, `C = 4`, and `k = 2`.

![Eight donor individuals yield four retained parent individuals and two copied founders that expand into four descendant individuals.](fig-08-01.svg)

*Figure 8.1.* Sampling and expansion at a fixed total capacity. Symbols distinguish example genotypes, not species. Schematic.

## Procedure

Initialize each bit independently with equal probability of zero or one. Use evaluated scores for selection and evaluate each new offspring once. At founding, evaluate all `C` descendant slots, even duplicate genotypes, in every condition; retain cached parent scores. Disable evaluation caching for new individuals to make the evaluation budget explicit.

```text
inputs: N, C, k, m, b, mu, T, H, mode
D = initialize_and_evaluate(N, m*b)
record(D)
for t = 1 to T:
    D = reproduce(D, N, mu)
    record(D)
P = sample_without_replacement(D, N-C)
R = remaining_individuals(D, P)
S = choose_seeds(R, k, C, mode)
Q = evaluate(balanced_copies(S, C))
record_founding(P, Q, S, mode)
for t = 1 to H:
    P = reproduce(P, N-C, mu)
    Q = reproduce(Q, C, mu)
    record(P, Q)
return P, Q, ancestry and measurements
```

In founder mode, choose `k` individuals from R. For a first test, create only one descendant group. Each condition uses `N*(1+T+H)+C` evaluations and at most `N` active population slots (excluding temporary generation buffers).

## Research Question

Does a narrow inherited sample improve discovery and persistence of distinct high-scoring solutions compared with partitioning or restarting search at equal cost?

Run 100 paired seeds with `N = 200`, `C = 50`, `m = 8`, `b = 4`, `mu = 1/32`, `T = 50`, and `H = 500`. Use the same donor population and retained parent sample across conditions. Test `k = 4` primarily; vary it to 1 and 16 to assess bottleneck severity.

- **Baseline:** Independently generate `k` uniformly random genotypes, then expand them to `C` slots using the same replication rule. Also test a conventional random restart with `C` independently generated genotypes.
- **Control:** Copy all `C` remaining donor individuals once (no severe bottleneck). All conditions use identical subsequent selection, mutation, capacities, and evaluation budgets.

Measure:

- Immediate loss of variation (mean within-group Hamming distance) and subsequent within- and between-group distances.
- The number of distinct local optima encountered, including those not observed before founding. Identify an optimum exactly by its genotype with every block uniform.
- The number of distinct established optima across both groups: an optimum must occupy at least 10% of one group's slots throughout the final 20 generations. Count each genotype only once across groups. Report failed establishments (no established optimum in the descendant group) and whether distinct parent and descendant optima were already present before founding.
- Best and mean scores in each group and across the system. Use the system-wide final best score for the quality comparison.

Use paired 95% bootstrap confidence intervals across seeds for differences in established-optimum counts. For the claimed advantage at `k = 4`, require a positive lower bound against both restart baselines and the broad-sample control, without sacrificing final best score (lower bound on its difference at least -0.02). Failure to outperform these controls would not support the hypothesis. Establishment of preexisting optima indicates preservation rather than new discovery. Reserved group capacity alone is not evidence of persistence without isolation. This benchmark tests search diversity, not functional innovation or open-ended evolution; these are proposed conditions, not results.

## Further Reading

- [Mayr (1954)]({{< relref "/docs/bibliography#mayr-1954" >}}) — original genetic environment hypothesis.
- [Barton and Charlesworth (1984)]({{< relref "/docs/bibliography#barton-charlesworth-1984" >}}) — critical review of founder-effect speciation.
- [Rundle et al. (1998)]({{< relref "/docs/bibliography#rundle-et-al-1998" >}}) — replicated negative test of single founder-flush events.

See the [bibliography]({{< relref "/docs/bibliography" >}}) for publication details.
