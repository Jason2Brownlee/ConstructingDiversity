---
title: "4. Competition-Driven Branching"
weight: 40
---

# 4. Competition-Driven Branching

Make fitness depend on the density of similar strategies so that selection can turn an attractive optimum into a branching point.

## Biological Background

Individuals of the same species often compete more strongly with one another when they use similar resources. For example, birds with similar beak sizes may compete for the same seeds. As a population concentrates around a productive phenotype, individuals with different traits can gain an advantage by exploiting less contested resources. Their reproductive success depends on the composition of the population, not just on their own traits.

Adaptive dynamics studies evolution under this ecological feedback. [Geritz et al. (1998)]({{< relref "/docs/bibliography#geritz-et-al-1998" >}}) distinguish an evolutionary attractor (a trait that nearby populations tend to approach) from a strategy resistant to invasion by nearby mutants. An evolutionary branching point attracts a population with one predominant trait but allows nearby mutants to invade and diverge into coexisting types. Disruptive selection favors alternatives to the intermediate trait rather than reinforcing it.

[Dieckmann and Doebeli (1999)]({{< relref "/docs/bibliography#dieckmann-doebeli-1999" >}}) model this process with a single-peaked carrying capacity and trait-dependent competition. Their asexual model branches when the competition function is narrower than the carrying capacity function. In their sexual model, random mating and recombination continually regenerate intermediate phenotypes, preventing branching; evolving assortative mating (preference for similar mates) can permit reproductive isolation (report, Fig. 1, Fig. 3, and Methods).

An empirical test comes from three-spine sticklebacks (*Gasterosteus aculeatus*) in lakes on Vancouver Island, Canada. Fish with different gill raker lengths tend to exploit different prey. [Bolnick (2004)]({{< relref "/docs/bibliography#bolnick-2004" >}}) found evidence that intermediate gill raker lengths were disadvantaged in one of two surveyed lakes. He then manipulated fish density in paired lake enclosures. Across the four analyzable lake experiments, disruptive selection was stronger in high-density treatments, although individual lake results varied (pp. 613–615, Table 4).

The study used body size and relative gonad mass as indirect measures of fitness. It supports competition as a cause of disruptive selection, not the emergence of separate lineages or species.

## Computational Abstraction

Unlike [ecological specialization]({{< relref "/docs/ecological-specialization" >}}), this architecture defines a continuous resource axis rather than predefined tasks. Start with one clone and allow offspring to discover alternative resource-use strategies.

For a minimal implementation:

- **Representation:** Each individual has one inherited real-valued trait `x` in [-3, 3]. The genotype directly specifies the phenotype, such as the size of the resources it exploits.
- **Environment:** Let `K(x) = exp(-x^2/(2*sigma_K^2))` denote relative resource suitability. It is highest at `x = 0`. The fixed profile is unimodal, with width `sigma_K > 0`.
- **Competition:** Define the kernel `C(x,y) = exp(-(x-y)^2/(2*sigma_C^2))`, where `sigma_C > 0` sets the trait distance over which individuals compete. For each individual, calculate crowding `c[i] = sum_j C(x[i],x[j])/N`, including itself.
- **Reproduction:** Assign reproductive weight `w[i] = K(x[i])/c[i]`. Sample `N` parents with replacement in proportion to weights, copy their traits, add zero-mean Gaussian mutation with standard deviation `sigma > 0`, and clip to [-3, 3].
- **Parameters:** Population size `N`, resource width `sigma_K`, competition width `sigma_C`, mutation scale `sigma`, and duration `T`.

This is a fixed-capacity, asexual adaptation of the ecological model, not a reproduction of its birth-and-death dynamics. Competition is symmetric and all individuals occupy one parent pool. There are no explicit resource stocks, independent niche capacities, or mating barriers. The constant number of population slots is the capacity constraint; `K` represents relative suitability rather than a literal resource budget. Because `N` is fixed, the crowding term varies with trait frequencies, not total population density.

Consider a rare mutant `y` in an otherwise uniform population at `x = 0`. Ignoring the mutant's contribution to crowding, its weight relative to a resident is `K(y)/C(y,0)`. When `sigma_C < sigma_K`, this ratio exceeds one for nearby nonzero traits: reduced competition outweighs reduced resource suitability. When `sigma_C > sigma_K`, mutants are disadvantaged.

Figure 4.1 illustrates this local invasion prediction. It does not guarantee that distinct types will persist in a finite evolving population.

![A single-peaked resource profile and competition kernels of different widths; rare-mutant relative weight increases away from the resident trait only when competition is narrower than the resource profile.](fig-04-01.svg)

*Figure 4.1.* Resource suitability, competition, and predicted rare-mutant advantage near a resident optimum. Curves calculated from the proposed equations, not simulation or empirical data.

## Procedure

Initialize all individuals with the same trait, `x = 0`, to test divergence without initial phenotypic variation.

```text
inputs: N, sigma_K, sigma_C, sigma, T
P = N copies of trait 0
for t = 0 to T:
    for each individual i in P:
        k[i] = K(x[i])
        c[i] = sum(C(x[i], x[j]) for j in P) / N
        w[i] = k[i] / c[i]
    record(t, P, k, c, w)
    if t == T:
        break
    P = sample_mutated_offspring(P, w, N, sigma)
return final population and recorded measurements
```

Replace the entire generation. Compute crowding against the current population, before reproduction. The budget is `N * (T+1)` resource evaluations; direct crowding calculations require quadratic work per generation.

## Research Question

Can local competition generate and maintain distinct resource-use strategies from one ancestor on a unimodal resource profile?

Run 100 seeds per condition, starting with `N = 200`, `T = 1000`, `sigma = 0.05`, `sigma_K = 1`, and `sigma_C/sigma_K` in {0.5, 0.75, 1, 1.25, 2}. These are proposed values.

Use matched initial populations and equal population sizes, resource profiles, mutation scales, and evaluation budgets for:

- **No differential competition baseline:** Set `C(x,y) = 1` for all pairs. Then `w = K(x)`, favoring one optimum.
- **Broad competition control:** Use `sigma_C > sigma_K` to test whether competition alone is sufficient. Include equal widths as the predicted marginal case.

Measure:

- Trait distributions over time, mean resource suitability, and mean crowding.
- Sustained branching: using fixed 0.1-wide trait bins, smooth counts with a three-bin moving average. Require two peaks (bin centers) at least 0.5 apart, an intervening trough below half the smaller peak, and at least 10% of individuals within 0.25 of each peak, throughout the final 100 generations.
- Mutual invasibility: take the two peak traits from a final branched population. With mutation disabled, replace 5% of a uniform population of one trait with the other. Compare their initial reproductive weights, and repeat with roles reversed.

Report the proportions of runs meeting the branching and mutual-invasion criteria, with uncertainty across seeds. Repeat with an off-center founding trait (e.g., `x = -1`) to check convergence before branching. The hypothesis fails if narrow competition does not improve sustained branching over the baseline, or if the resulting types lack a reciprocal advantage when rare. The latter would weaken the maintenance mechanism even if branching is observed. Increased variance alone is insufficient.

A persistent split would demonstrate functional diversity under frequency-dependent reproductive weights in a fixed trait space. It would not establish reproductive isolation, indefinite coexistence, or the creation of new resource opportunities.

## Further Reading

- [Geritz et al. (1998)]({{< relref "/docs/bibliography#geritz-et-al-1998" >}}) — adaptive dynamics and the distinction between convergence stability and resistance to invasion.
- [Dieckmann and Doebeli (1999)]({{< relref "/docs/bibliography#dieckmann-doebeli-1999" >}}) — Gaussian competition and reproductive isolation in evolutionary models.
- [Bolnick (2004)]({{< relref "/docs/bibliography#bolnick-2004" >}}) — field test of competition-induced disruptive selection.

The proposed fixed-population experiment remains untested. See the [bibliography]({{< relref "/docs/bibliography" >}}) for publication details and the versions consulted.
