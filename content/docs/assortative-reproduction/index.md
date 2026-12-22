---
title: "6. Assortative Reproduction"
weight: 60
---

# 6. Assortative Reproduction

Let compatibility influence who exchanges genetic material.

## Biological Background

Mate choice can restrict gene flow between otherwise overlapping groups. Preferences may evolve alongside the traits used to choose partners.

## Computational Abstraction

Use genomes with performance traits and heritable mate preference parameters. Potential parents encounter one another from the entire population. Compatibility controls the probability of mating; pairs may fail to reproduce.

Figure 6.1 illustrates the proposed mechanism.

![Preference-dependent mating can reduce exchange between phenotypic groups.](fig-06-01.svg)

*Figure 6.1.* Preference-dependent mating can reduce exchange between phenotypic groups. Schematic.

## Procedure

1. Initialize trait and preference variation.
2. Sample candidate mates within a finite encounter budget.
3. Accept or reject pairs according to mutual compatibility.
4. Recombine accepted genomes and mutate traits and preferences.
5. Measure parent pairing patterns and offspring outcomes.

## Research Question

Can mating structure evolve from initially unrestricted exchange under disruptive selection? Compare fixed random mating and fixed preference controls. Track the cost of failed encounters as well as diversity.

## Further Reading

Starting points for a focused biological literature review (mate preferences and ecological divergence): Boughman (2001); Butlin and Smadja (2018). See the [bibliography]({{< relref "/docs/bibliography" >}}) for the source list. The computational procedure is a proposed abstraction.

- Otto, S. P., Servedio, M. R., and Nuismer, S. L. (2008). [Frequency-dependent selection and the evolution of assortative mating](https://doi.org/10.1534/genetics.107.084418). *Genetics*, 179(4), 2091–2112.
- Schneider, K. A., and Bürger, R. (2006). [Does competitive divergence occur if assortative mating is costly?](https://doi.org/10.1111/j.1420-9101.2005.01001.x). *Journal of Evolutionary Biology*, 19(2), 570–588.
- Boughman, J. W. (2001). [Divergent sexual selection enhances reproductive isolation in sticklebacks](https://doi.org/10.1038/35082064). *Nature*, 411, 944–948.