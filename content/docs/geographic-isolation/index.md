---
title: "2. Geographic Isolation"
weight: 20
---

# 2. Geographic Isolation

Restrict exchange between groups and let them explore independently. Then remove the barrier and ask whether different viable types persist.

## Biological Background

Allopatric speciation begins when a geographic barrier prevents or nearly prevents gene flow, the movement of inherited variants between populations through migration and reproduction.

Mutation, genetic drift (chance changes in variant frequencies), and selection can alter each population independently, even in similar environments. Different environments can further promote divergence through local adaptation. As [Coyne and Orr (2004)]({{< relref "/docs/bibliography#coyne-orr-2004" >}}) explain, without gene flow, the populations do not continually homogenize each other (pp. 85–87).

Geographic separation is not itself reproductive isolation, a barrier to gene exchange when populations can encounter one another. At secondary contact (when populations meet again), they might merge, coexist, or suffer local extinction. Lasting separation requires some additional mechanism, such as differences in mate recognition or reduced viability of hybrid offspring.

[Grant and Grant (2009)]({{< relref "/docs/bibliography#grant-grant-2009" >}}) observed secondary contact in Darwin's finches on Daphne Major in the Galápagos. In 1981, a large immigrant male with an unusual song arrived. The 2009 report interpreted genetic evidence as indicating mixed ancestry. He bred with a local female of mixed ancestry, and his descendants initially interbred with residents. After a severe drought, the immigrant lineage was reduced to a brother and sister that bred with one another. In subsequent generations, the researchers detected no interbreeding with resident medium ground finches (pp. 20141–20143, Fig. 1).

The authors attributed the emerging mating barrier to a combination of morphological divergence and learned song, with hybridization, chance events, and changes after contact also contributing. The lineage remained reproductively distinct for at least three generations, but its long-term fate was uncertain in the 2009 report (pp. 20144–20146). Its precise source island was also uncertain in the 2009 report; see [hybrid innovation]({{< relref "/docs/hybrid-innovation" >}}) for the later genomic analysis of this lineage. This is evidence of incipient speciation following contact, not evidence that geographic isolation alone was sufficient.

## Computational Abstraction

The computational precedent is the island model. [Whitley et al. (1999)]({{< relref "/docs/bibliography#whitley-rana-heckendorn-1999" >}}) describe independent subpopulations that periodically exchange individuals, allowing them to follow different search trajectories (p. 33). Their optimization results vary with problem and population size (pp. 45–46). Here, the proposed test concerns diversity after the partitions are removed, not optimization performance alone.

Randomly split one population into two groups with identical objectives and operators. Restrict the parent pool, not which solutions each group can discover. This separates demographic isolation from environmental differences. Zero migration approximates geographic isolation; positive migration models incomplete separation.

For a minimal implementation:

- **Representation:** An individual has a real-valued genotype `x` in [-1, 1]. Its phenotype is the allocation of effort between two strategies, A and B, with fractions `(1-x)/2` and `(1+x)/2`.
- **Environment:** Both groups use the same artificial objective, `f(x) = x^2`. It rewards either extreme allocation equally, with a low-fitness intermediate region. Neither group has an assigned optimum.
- **Reproduction:** For each offspring, sample two candidates independently with replacement from its group, copy the genotype of the fitter one (break ties randomly), add zero-mean Gaussian noise with standard deviation `sigma`, and clip to [-1, 1]. Replace the entire parental generation with offspring. There is no crossover or mating preference.
- **Capacity:** A fixed total of `N` individuals (even), initially `n = N/2` per group. Each generation evaluates exactly `N` offspring. Migrants swap locations rather than create additional individuals.
- **Parameters:** Population size `N`, mutation scale `sigma`, migration fraction `m` in [0, 0.5], migration interval `tau` (generations), restricted-exchange duration `T`, and follow-up duration `H`.

A viable A type has `x <= -0.8`, and a viable B type has `x >= 0.8` (both have fitness at least 0.64). These are predefined behavioral alternatives, not new niches or species. The model has no ecological interactions, endogenous barriers, or evolving resource supply.

Figure 2.1 shows how to separate the divergence phase from a subsequent test of persistence.

![One initial population splits into two local parent pools with limited exchange; both pools are then combined for unrestricted reproduction.](fig-02-01.svg)

*Figure 2.1.* Partitioned search followed by a common parent pool. Symbols illustrate possible behavioral differences at contact, not a measured or guaranteed outcome. Schematic.

## Procedure

Initialize `N` genotypes independently and uniformly in [-0.1, 0.1]. Evaluate them once. Randomly assign half to each group.

```text
inputs: N, sigma, m, tau, T, H
P = initialize(N)
evaluate(P)
G1, G2 = random_equal_split(P)

for t = 1 to T:
    G1 = reproduce_and_evaluate(G1, N/2, sigma)
    G2 = reproduce_and_evaluate(G2, N/2, sigma)
    if t mod tau == 0:
        k = floor(m * N/2)
        swap k uniformly sampled individuals from each group
    record(t, G1, G2)

P = concatenate(G1, G2)
for t = T+1 to T+H:
    P = reproduce_and_evaluate(P, N, sigma)
    record(t, P)

return final population and recorded measurements
```

Sample migrants without replacement and swap simultaneously. Pooling removes local reproduction restrictions. The evaluation budget is `N * (1 + T + H)`. No solution archive protects types from loss.

## Research Question

Does restricted exchange produce viable alternative strategies that survive renewed contact, or merely preserve differences while the barrier exists?

Run replicated experiments (e.g., 100 seeds per condition). Start with `N = 200`, `sigma = 0.05`, `tau = 5`, `T` in {50, 200, 500}, `H = 500`, and `m` in {0, 0.01, 0.1, 0.5}. These are proposed starting values, not empirically established rates.

Compare against two controls, using matched initial populations across treatments:

- **Pooled baseline:** One population of size `N` throughout, with the same starting genotypes and evaluation budget for each duration.
- **Continued separation:** Retain both groups and the original migration schedule during follow-up instead of pooling, starting from the same state at contact.

Comparisons across migration rates hold local population size constant; the pooled baseline also changes the size of the parent pool.

Measure:

- Mean and best fitness; absolute difference between group mean genotypes before contact (partitioned runs).
- The proportion of runs with both viable types at contact and at the endpoint, counting a type only when it comprises at least 5% of the total population.
- Consecutive generations with both types after contact (record zero if either is absent at contact; censor at `H` if neither is lost).

Report uncertainty across seeds for the differences in proportions and persistence times. The generation hypothesis fails if isolation produces no greater incidence of both viable types than the pooled baseline at contact. If both types are more common at contact but the advantage disappears during follow-up, it generated transient diversity rather than persistent diversity under renewed contact. Continued separation helps diagnose dependence on the imposed boundary.

Finite coexistence does not demonstrate permanent separation: equally fit types can coexist before stochastic loss, and the two alternatives were built into the objective. This tests diversity maintenance, not open-ended evolution or evolved reproductive isolation.

## Further Reading

- [Coyne and Orr (2004)]({{< relref "/docs/bibliography#coyne-orr-2004" >}}) — *Speciation*, Chapter 3, for allopatric divergence and reproductive isolation.
- [Grant and Grant (2009)]({{< relref "/docs/bibliography#grant-grant-2009" >}}) — longitudinal evidence for an emerging reproductive barrier following contact.
- [Whitley et al. (1999)]({{< relref "/docs/bibliography#whitley-rana-heckendorn-1999" >}}) — island model genetic algorithms, migration, and convergence.

The proposed secondary-contact experiment remains untested. See the [bibliography]({{< relref "/docs/bibliography" >}}) for publication details.
