---
title: "3. Ecological Specialization"
weight: 30
---

# 3. Ecological Specialization

Reward alternative ways of exploiting resources and limit the reproductive payoff of exploiting the same resource.

## Biological Background

Ecological specialization occurs when individuals become better adapted to particular resources or conditions. Divergent selection favors different inherited traits in different environments. A fitness trade-off occurs when a trait that increases reproductive success in one environment reduces it in another.

Ecological speciation occurs when such selection also causes barriers to gene flow (the exchange of inherited variants between populations). Adaptation can reduce gene flow if individuals mate where they feed or if immigrants and hybrids perform poorly in their new environment. As [Nosil (2012)]({{< relref "/docs/bibliography#nosil-2012" >}}) explains, this process does not require complete geographic separation (pp. 6–9).

An example is the apple maggot fly, *Rhagoletis pomonella*. In North America, a population associated with introduced apples arose from flies using native hawthorn in the mid-1800s. The favored apples ripen earlier than hawthorn fruit, exposing developing flies to different seasonal conditions.

[Feder et al. (1994)]({{< relref "/docs/bibliography#feder-opp-1994" >}}) studied the two host races (populations associated with different host plants) near Grant, Michigan. Because adults mate on or near their host fruit, host choice affects mating opportunities. Three mark-and-recapture experiments supported an estimate of approximately 6% genetic exchange per generation based on interhost movement. Host preference, emergence beneath the host plant, and differences in adult emergence time contributed to this partial barrier (pp. 7990–7994).

[Filchak et al. (2000)]({{< relref "/docs/bibliography#filchak-roethele-feder-2000" >}}) tested how seasonal conditions affect survival during diapause (a period of suspended development). They exposed hawthorn-origin flies to different prewinter temperatures and winter durations. Genetic variants favored under cooler, hawthorn-like conditions could be disadvantaged under warmer, apple-like conditions (pp. 740–741, Figs. 2–3). These trade-offs could help maintain genetic differentiation despite exchange.

The authors did not establish whether the measured genetic markers or linked genes caused the differences. The host races remained partially isolated, and earlier geographic separation may have supplied genetic variation, as discussed by [Nosil (2012)]({{< relref "/docs/bibliography#nosil-2012" >}}) (p. 155). The example supports divergent selection and partial isolation, not completed speciation.

## Computational Abstraction

Unlike [geographic isolation]({{< relref "/docs/geographic-isolation" >}}), this architecture differentiates selection pressures rather than imposing separate parent pools. Individuals choose between two tasks, each supported by a finite resource supply. Better performance generates greater reproductive success, but crowding reduces the resource available per individual.

For a minimal implementation:

- **Representation:** An individual has a real-valued trait `x` in [-1, 1] and an inherited task preference `h` in {A, B}. The trait represents the allocation of effort toward alternative strategies.
- **Environment:** Let `a = (1-x)/2` and `b = (1+x)/2` denote the effort allocated to A and B. Raw task performances are `f_A = 1 - d*b^2` and `f_B = 1 - d*a^2`, where `d` in [0, 1] controls the trade-off. For `d > 0`, A favors `x = -1`, B favors `x = 1`, and their average favors `x = 0`.
- **Resource allocation:** Each task receives `K_A = K_B = N/2` resource units per generation. Individual demand is one unit. If `n_j` individuals attempt task `j`, each receives `r_j = min(1, K_j/n_j)` units; unused resources expire. Empty tasks have no consumers. There are no reserved population slots.
- **Reproduction:** An individual attempts its preferred task with probability `1-e` and the other with probability `e`. Its reproductive weight is `w = r_j * f_j(x)`. Sample `N` parents with replacement from the entire population in proportion to these weights (uniformly if all are zero). Copy each parent's genotype, add zero-mean Gaussian noise to `x` with standard deviation `sigma`, clip to [-1, 1], and flip `h` with probability `mu`.
- **Parameters:** Population size `N` (even), trade-off strength `d`, task-switching probability `e` in [0, 0.5], preference mutation rate `mu`, trait mutation scale `sigma`, and duration `T`.

As one task becomes crowded, its payoff falls relative to the other task, all else being equal. This may allow specialists on the less occupied task to increase. Inherited preference allows traits to adapt to the task they usually encounter; switching weakens that association. The model is asexual, and neither coexistence nor reproductive isolation is guaranteed. The switching probability is not an estimate of biological gene flow.

Figure 3.1 illustrates the opposed performance functions and the reduction in payoff from a crowded task.

![Crossing task performance curves and an example of unequal per-individual resource availability under equal task budgets.](fig-03-01.svg)

*Figure 3.1.* Opposed task performances at `d = 1` and an illustrative allocation of finite resources. Schematic, not measured data.

## Procedure

Initialize one population with traits uniformly distributed in [-0.1, 0.1] and independently sampled, equally probable preferences.

```text
inputs: N, d, e, mu, sigma, T
P = initialize(N)
for t = 0 to T:
    evaluate both task performances for every individual
    assign each individual a task using its preference and e
    count n_A, n_B
    for each individual i in task j:
        w[i] = f_j(x[i]) * min(1, (N/2) / n_j)
    record(t, P, tasks, performances, w)
    if t == T:
        break
    P = sample_mutated_offspring(P, w, N, sigma, mu)
return final population and recorded measurements
```

Replace the entire generation. Evaluate both tasks for measurement, but only the attempted task determines reproductive weight. The budget is `2 * N * (T+1)` task evaluations.

## Research Question

Can opposed selection and resource sharing generate and maintain alternative viable strategies rather than a single prevailing type?

Run 100 seeds per condition, starting with `N = 200`, `T = 1000`, `sigma = 0.05`, `mu = 0.01`, `d` in {0, 0.5, 1}, and `e` in {0, 0.05, 0.2, 0.5}. These are proposed experimental values.

Use matched initial populations and equal evaluation and resource budgets for:

- **Aggregate baseline:** Every individual allocates half a resource unit to each task; reproductive weight is `(f_A + f_B)/2`. Preference has no effect.
- **Random task choice:** Set `e = 0.5` so the task attempted is independent of inherited preference. This retains resource competition but removes context fidelity.

Define an A specialist as `x <= -0.8` and `f_A - f_B >= 0.4`. Define B symmetrically. Classify by performance and trait, irrespective of preference, for fair comparisons across controls. These are functional types, not species or necessarily distinct genealogical lineages.

Measure:

- Trait distributions, specialist frequencies, task occupancy, unused resources, and the fraction of specialists whose preference matches their best task.
- Mean and best raw performance on each task, including evaluations outside the chosen task; mean reproductive weight.
- Fraction of runs maintaining both specialist types at or above 5% of the population throughout the final 100 generations.

Compare trait distributions even at `d = 0`, where there is no performance advantage to specialization. Report uncertainty across seeds. The coexistence hypothesis fails if the architecture does not improve sustained coexistence over the aggregate baseline. A lack of improvement over random task choice would weaken the proposed role of fidelity.

Coexistence over the observation window would demonstrate finite-duration maintenance of functional diversity in predefined opportunities, not indefinite persistence. It would not show that new opportunities, reproductive barriers, or open-ended evolution can emerge.

## Further Reading

- [Nosil (2012)]({{< relref "/docs/bibliography#nosil-2012" >}}) — conceptual framework for divergent selection and speciation.
- [Feder et al. (1994)]({{< relref "/docs/bibliography#feder-opp-1994" >}}) — field evidence of partial isolation via host fidelity.
- [Filchak et al. (2000)]({{< relref "/docs/bibliography#filchak-roethele-feder-2000" >}}) — experimental evidence of host-associated fitness trade-offs.

The proposed resource allocation experiment remains untested. See the [bibliography]({{< relref "/docs/bibliography" >}}) for publication details.
