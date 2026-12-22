---
title: "5. Rare-Type Advantage"
weight: 50
---

# 5. Rare-Type Advantage

Allow strategies to gain an advantage as they become uncommon.

## Biological Background

With negative frequency-dependent selection, the relative success of a type can decrease as its frequency rises. This can contribute to coexistence or changing frequencies.

## Computational Abstraction

Give each discrete strategy a baseline performance and a frequency-dependent payoff. A simple candidate is baseline minus strength times current frequency. Mutations can switch strategy.

Figure 5.1 illustrates the proposed mechanism.

![An illustrative rare-type advantage: payoff decreases with the frequency of the strategy.](fig-05-01.svg)

*Figure 5.1.* An illustrative rare-type advantage: payoff decreases with the frequency of the strategy. Schematic.

## Procedure

1. Count strategy frequencies in the current population.
2. Compute each strategy's payoff using its current abundance.
3. Convert payoffs to positive reproductive weights.
4. Sample offspring and apply strategy mutation.
5. Update counts and evaluate persistence.

## Research Question

Which parameter regimes produce coexistence, extinction, or cycling? Compare with constant payoffs. Keep a fixed strategy universe initially so maintenance can be distinguished from the generation of new strategies.

## Further Reading

Starting points for a focused biological literature review (frequency-dependent selection): Doebeli and Dieckmann (2005); seek a dedicated empirical frequency-dependence paper. See the [bibliography]({{< relref "/docs/bibliography" >}}) for the source list. The computational procedure is a proposed abstraction.

- Ayala, F. J., and Campbell, C. A. (1974). [Frequency-dependent selection](https://doi.org/10.1146/annurev.es.05.110174.000555). *Annual Review of Ecology and Systematics*, 5, 115–138.
- Fitzpatrick, M. J., Feder, E., Rowe, L., and Sokolowski, M. B. (2007). [Maintaining a behaviour polymorphism by frequency-dependent selection on a single gene](https://doi.org/10.1038/nature05764). *Nature*, 447, 210–212.
- Sinervo, B., and Lively, C. M. (1996). [The rock–paper–scissors game and the evolution of alternative male strategies](https://doi.org/10.1038/380240a0). *Nature*, 380, 240–243.