---
title: "2. Geographic Isolation"
weight: 20
---

# 2. Geographic Isolation

Restrict exchange between groups and let them explore independently.

## Biological Background

Geographic separation can reduce gene flow, allowing populations to diverge through selection and drift. Contact may later resume, so separation alone does not establish lasting reproductive isolation.

## Computational Abstraction

Population partitions share a genotype representation and evolutionary operators. Each has its own parent pool, with migration controlled by a parameter. Begin with identical objectives to isolate the effect of separate search histories.

Figure 2.1 illustrates the proposed mechanism.

![Independent trajectories under restricted exchange. Renewed contact tests whether the divergence persists.](fig-02-01.svg)

*Figure 2.1.* Independent trajectories under restricted exchange. Renewed contact tests whether the divergence persists. Schematic.

## Procedure

1. Initialize one population and randomly assign individuals to two groups.
2. Apply selection and mutation within each group.
3. Exchange a fraction of individuals at specified intervals.
4. Restore unrestricted exchange and track the persistence of differences.

## Research Question

How much divergence survives renewed contact? Compare isolated groups with a single population at equal evaluation budgets. Vary migration rate and isolation duration.

## Further Reading

Starting points for a focused biological literature review (separation and secondary contact): Grant and Grant (2009). See the [bibliography]({{< relref "/docs/bibliography" >}}) for the source list. The computational procedure is a proposed abstraction.

- Coyne, J. A., and Orr, H. A. (2004). *Speciation*. Sinauer Associates. [ISBN: 9780878930890](https://books.google.com/books/about/Speciation.html?id=q4Z9QgAACAAJ).
- Grant, P. R., and Grant, B. R. (2009). [The secondary contact phase of allopatric speciation in Darwin's finches](https://doi.org/10.1073/pnas.0911761106). *Proceedings of the National Academy of Sciences*, 106(48), 20141–20148.
- Whitley, D., Rana, S., and Heckendorn, R. B. (1999). [The island model genetic algorithm: On separability, population size and convergence](https://hrcak.srce.hr/150198). *Journal of Computing and Information Technology*, 7(1), 33–47.
