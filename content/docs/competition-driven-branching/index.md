---
title: "4. Competition-Driven Branching"
weight: 40
---

# 4. Competition-Driven Branching

Make fitness depend on the density of similar strategies.

## Biological Background

Competition for overlapping resources can favor divergent traits as a population becomes concentrated. Under appropriate conditions, a continuously varying population can undergo evolutionary branching.

## Computational Abstraction

Use a one-dimensional resource trait x, a broad resource profile K(x), and a competition kernel that decreases with trait distance. Individuals with high local crowding have lower reproductive success.

Figure 4.1 illustrates the proposed mechanism.

![An initially concentrated population may split into distinct phenotypic clusters under local resource competition.](fig-04-01.svg)

*Figure 4.1.* An initially concentrated population may split into distinct phenotypic clusters under local resource competition. Schematic.

## Procedure

1. Seed a narrow population near the resource optimum.
2. Compute crowding from pairwise trait distances.
3. Calculate reproductive weights from resource availability and crowding.
4. Sample parents, mutate offspring, and repeat.
5. Track trait distributions and cluster persistence over time.

## Research Question

Can branching arise from one ancestor on a unimodal resource profile? Sweep the ratio of competition width to resource width. Use a no-competition control and equal evaluation budgets.

## Further Reading

Starting points for a focused biological literature review (disruptive selection and adaptive dynamics): Bolnick (2004); Dieckmann and Doebeli (1999); Doebeli and Dieckmann (2005). See the [bibliography]({{< relref "/docs/bibliography" >}}) for the source list. The computational procedure is a proposed abstraction.
