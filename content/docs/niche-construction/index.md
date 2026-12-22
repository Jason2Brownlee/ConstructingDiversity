---
title: "10. Niche Construction"
weight: 100
---

# 10. Niche Construction

Allow evolved behaviors to change the opportunities available to future individuals.

## Biological Background

Organisms can modify their surroundings and affect the selection pressures experienced by other organisms. Some modifications create exploitable resources, while others destroy opportunities.

## Computational Abstraction

Represent resources as a dynamic inventory and individuals as transformation rules. An individual consumes available inputs and may produce outputs usable by other individuals. Resources have production costs, finite lifetimes, and limited capacity.

Figure 10.1 illustrates the proposed mechanism.

![Transformations can create a chain of new resource dependencies, with each arrow contingent on viable production and consumption.](fig-10-01.svg)

*Figure 10.1.* Transformations can create a chain of new resource dependencies, with each arrow contingent on viable production and consumption. Schematic.

## Procedure

1. Supply a small inventory of initial resources.
2. Let individuals compete for inputs and execute transformations.
3. Return eligible byproducts to the resource inventory.
4. Allocate reproduction according to realized resource use.
5. Mutate transformations and remove expired resources and lineages.

## Research Question

Does activity increase the number of independently usable opportunities? Compare with byproducts discarded and with externally supplied resources. Measure viable dependent lineages and resource persistence rather than just resource identifiers.

## Further Reading

Starting points for a focused biological literature review (ecological opportunity and environmental modification): Wellborn and Langerhans (2015); seek a dedicated niche-construction review. See the [bibliography]({{< relref "/docs/bibliography" >}}) for the source list. The computational procedure is a proposed abstraction.

- Odling-Smee, F. J., Laland, K. N., and Feldman, M. W. (2003). [*Niche Construction: The Neglected Process in Evolution*](https://press.princeton.edu/books/paperback/9780691044378/niche-construction). Princeton University Press.
- Rosenzweig, R. F., Sharp, R. R., Treves, D. S., and Adams, J. (1994). [Microbial evolution in a simple unstructured environment: Genetic differentiation in Escherichia coli](https://doi.org/10.1093/genetics/137.4.903). *Genetics*, 137(4), 903–917.
- San Roman, M., and Wagner, A. (2018). [An enormous potential for niche construction through bacterial cross-feeding in a homogeneous environment](https://doi.org/10.1371/journal.pcbi.1006340). *PLoS Computational Biology*, 14(7), e1006340.