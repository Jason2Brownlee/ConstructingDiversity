---
title: "8. Founder Events"
weight: 80
---

# 8. Founder Events

Explore alternative trajectories by establishing small descendant populations.

## Biological Background

A founder event occurs when a small sample establishes a population. Sampling variation and subsequent drift can change its composition. Whether that facilitates speciation requires separate evidence.

## Computational Abstraction

Branch a population by copying a small random sample into a new independently evolving group. Keep the parent group and use a shared total capacity so each new group has a resource cost.

Figure 8.1 illustrates the proposed mechanism.

![A small founder sample seeds an independent search trajectory while the parental lineage continues.](fig-08-01.svg)

*Figure 8.1.* A small founder sample seeds an independent search trajectory while the parental lineage continues. Schematic.

## Procedure

1. Sample a small group from an established population.
2. Allocate capacity to the descendant group.
3. Allow the group to expand through reproduction and mutation.
4. Continue independent evolution under the same objective.
5. Repeat only when capacity permits; record lineage ancestry.

## Research Question

Do bottlenecks improve exploration at equal budgets? Compare with equally sized random restarts and non-bottleneck partitions. Track novelty, convergence, and failed establishments.

## Further Reading

Starting points for a focused biological literature review (founder effects and island colonization): Grant and Grant (2009); seek a dedicated founder-effect review. See the [bibliography]({{< relref "/docs/bibliography" >}}) for the source list. The computational procedure is a proposed abstraction.

- Mayr, E. (1954). [Change of genetic environment and evolution](https://www.blackwellpublishing.com/ridley/classictexts/mayr.asp). In J. Huxley, A. C. Hardy, and E. B. Ford (eds.), *Evolution as a Process*, pp. 157–180. Allen & Unwin.
- Barton, N. H., and Charlesworth, B. (1984). [Genetic revolutions, founder effects, and speciation](https://doi.org/10.1146/annurev.es.15.110184.001025). *Annual Review of Ecology and Systematics*, 15, 133–164.
- Rundle, H. D., Mooers, A. Ø., and Whitlock, M. C. (1998). [Single founder-flush events and the evolution of reproductive isolation](https://doi.org/10.1111/j.1558-5646.1998.tb02263.x). *Evolution*, 52(6), 1850–1855.