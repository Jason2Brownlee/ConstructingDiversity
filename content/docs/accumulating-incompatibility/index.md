---
title: "7. Accumulating Incompatibility"
weight: 70
---

# 7. Accumulating Incompatibility

Let innovations become dependent on their genomic backgrounds.

## Biological Background

Substitutions can be viable in their own genetic backgrounds yet interact adversely when combined in hybrids. This is the logic of Dobzhansky–Muller incompatibilities.

## Computational Abstraction

Represent solutions as interacting components with epistatic fitness effects. Evolve separate groups and periodically cross their genomes. For a minimal two-locus example, ab, Ab, and aB are viable while AB has reduced viability.

Figure 7.1 illustrates the proposed mechanism.

![Two viable substitutions may produce an incompatible combination after recombination.](fig-07-01.svg)

*Figure 7.1.* Two viable substitutions may produce an incompatible combination after recombination. Schematic.

## Procedure

1. Start two populations from the same ancestor ab.
2. Allow mutation and selection in each population.
3. Periodically sample within-group and between-group crosses.
4. Evaluate offspring under the same test conditions.
5. Estimate the change in the between-group compatibility gap.

## Research Question

Can complex solution dependencies create barriers to recombination without assigning species labels? Compare interaction-free and epistatic representations, then test whether post-contact divergence persists.

## Further Reading

Starting points for a focused biological literature review (epistatic reproductive incompatibility): Brideau et al. (2006). See the [bibliography]({{< relref "/docs/bibliography" >}}) for the source list. The computational procedure is a proposed abstraction.
