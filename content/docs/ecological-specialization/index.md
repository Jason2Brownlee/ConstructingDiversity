---
title: "3. Ecological Specialization"
weight: 30
---

# 3. Ecological Specialization

Create conditions in which different solutions perform well.

## Biological Background

Different environments can favor different inherited traits. When performance trade-offs and restricted gene flow coincide, ecological differentiation can contribute to speciation.

## Computational Abstraction

Two tasks share a finite population budget. An inherited context preference determines which task an individual attempts. Payoffs reflect a trade-off between task performances, and each task has limited capacity.

Figure 3.1 illustrates the proposed mechanism.

![Conflicting performance curves support alternative specialists when selection operates locally.](fig-03-01.svg)

*Figure 3.1.* Conflicting performance curves support alternative specialists when selection operates locally. Schematic.

## Procedure

1. Define two tasks and quantify the trade-off between them.
2. Evaluate each individual in its chosen context.
3. Select locally in proportion to performance and available capacity.
4. Mutate traits and context preferences; permit occasional switching.

## Research Question

Do specialists replace generalists, and can both specialist types coexist? Compare against a shared aggregate objective and measure performance in both tasks, even for individuals that specialize.

## Further Reading

Starting points for a focused biological literature review (host-associated divergence): Filchak et al. (2000); Feder et al. (1994). See the [bibliography]({{< relref "/docs/bibliography" >}}) for the source list. The computational procedure is a proposed abstraction.

- Nosil, P. (2012). [*Ecological Speciation*](https://doi.org/10.1093/acprof:osobl/9780199587100.001.0001). Oxford University Press.
- Filchak, K. E., Roethele, J. B., and Feder, J. L. (2000). [Natural selection and sympatric divergence in the apple maggot Rhagoletis pomonella](https://doi.org/10.1038/35037578). *Nature*, 407, 739–742.
- Feder, J. L., et al. (1994). [Host fidelity is an effective premating barrier between sympatric races of the apple maggot fly](https://doi.org/10.1073/pnas.91.17.7990). *Proceedings of the National Academy of Sciences*, 91(17), 7990–7994.