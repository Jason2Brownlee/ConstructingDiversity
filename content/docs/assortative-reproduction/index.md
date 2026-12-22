---
title: "6. Assortative Reproduction"
weight: 60
---

# 6. Assortative Reproduction

Let inherited mating preferences regulate exchange between different ways of functioning.

## Biological Background

Assortative mating occurs when similar individuals mate more often than expected under random mating. When offspring of unlike parents perform poorly, preferences for similar partners may reduce the production of poorly adapted offspring. This can restrict gene flow (the transfer of genetic material between groups) even when individuals can encounter one another. However, uncommon types may struggle to find acceptable partners.

[Boughman (2001)]({{< relref "/docs/bibliography#boughman-2001" >}}) studied six populations of threespine sticklebacks across four lakes in British Columbia. Ambient light differed between nesting habitats. In habitats with light shifted further toward red wavelengths, males displayed less red coloration and females were less sensitive to red light. Female sensitivity also covaried with preference for red males. In no-choice mating trials, population pairs with greater differences in male coloration or female preference had lower spawning probabilities (Figs. 1–4).

The results support sensory drive: differences in local conditions can favor different signals and preferences, contributing to reproductive isolation. They do not establish that preferences evolved from random mating in one population, or that similarity alone determines mating.

Two theoretical results motivate the architecture:

- [Otto et al. (2008)]({{< relref "/docs/bibliography#otto-servedio-nuismer-2008" >}}) show in a diploid, two-locus model that stronger assortment can be favored when homozygotes (two identical alleles at the selected locus) are fitter on average than heterozygotes (two different alleles). Mate-search costs oppose this advantage, and preference-based mating can favor common types enough to eliminate a polymorphism.
- [Schneider and Bürger (2006)]({{< relref "/docs/bibliography#schneider-burger-2006" >}}) model competition and phenotype-dependent mate choice with limited encounters. Strong divergence is possible with appropriate competition, strong assortment, and sufficiently low costs, but is not guaranteed. Assortment strength is an external parameter in their model, not an evolved trait.

## Computational Abstraction

Use one well-mixed population with competing functional alternatives, as motivated by [rare-type advantage]({{< relref "/docs/rare-type-advantage" >}}). Encode preference strength separately from the selected trait.

For a minimal implementation:

- **Representation:** Each individual has two trait alleles (A or B), giving phenotypes AA (`x = -1`), AB (`x = 0`), and BB (`x = 1`), and a real-valued inherited preference strength `a` in [0, 4]. AB includes BA. A and B represent specialization on different resources.
- **Environment:** Calculate the A allele frequency `p` among adults. Resource payoffs are `rA = 1/(1+c*p)` and `rB = 1/(1+c*(1-p))`, representing declining returns with resource demand.
- **Selection:** Use reproductive sampling weights `wAA = rA`, `wBB = rB`, and `wAB = (1-d)*(rA+rB)/2`, with `c >= 0` and `0 <= d < 1`. The penalty `d` models the cost of generalism in AB individuals. Frequency-dependent payoffs can counteract the disadvantage of rarity in mating.
- **Reproduction:** Draw a focal parent proportional to weight and up to `K` candidate mates, with replacement, proportional to their weights excluding the focal parent. Accept each pair with probability `exp(-(a_i+a_j)*(x_i-x_j)^2/2)`. On acceptance, transmit one randomly sampled trait allele from each parent and independently copy the preference from either parent with equal probability. Mutate preference with probability `mu_a` by adding zero-mean Gaussian noise with standard deviation `sigma_a`, clipping to [0, 4].
- **Parameters:** Population capacity `N`, resource competition `c`, performance penalty `d`, encounter limit `K`, preference mutation parameters, initial allele frequency, and generation limit `T`.

At `a = 0` in both parents, all encounters succeed. The same trait controls resource use and mate similarity, an intentionally favorable assumption. Preference is self-referencing rather than a separate preferred target, and acceptance is mutual. No niche quotas are imposed. The stickleback study does not calibrate the inheritance rule or search costs; these are model assumptions.

Figure 6.1 contrasts two encounters at the same preference strength, including the cost of rejection.

![At preference strength one, AA with AA is always accepted; AA with BB is accepted with probability exp(-4). Rejection consumes an encounter and can leave an offspring slot empty.](fig-06-01.svg)

*Figure 6.1.* Similarity-dependent acceptance and finite mate search. Illustrative probabilities under the proposed rule, not measured data.

## Procedure

Allow `N` reproduction opportunities per generation; each produces at most one offspring. Do not refill failed opportunities. All weights are calculated from the current adults before reproduction; unused encounters cannot be transferred between opportunities.

```text
inputs: N, c, d, K, mu_a, sigma_a, T, initial_p
P = initialize(N, initial_p, a=0)
for t = 0 to T:
    record_population(t, P)
    if t == T or size(P) < 2:
        break
    w = resource_weights(P, c, d)
    Q = []
    repeat N times:
        i = weighted_sample(P, w)
        repeat K times:
            j = weighted_sample(P excluding i, w)
            accepted = draw_uniform() < compatibility(i, j)
            record_encounter(i, j, accepted)
            if accepted:
                child = inherit_and_mutate(i, j, mu_a, sigma_a)
                append(Q, child)
                break
    P = Q
return P and recorded measurements
```

Initialize trait alleles independently with A probability `initial_p`. Disable trait mutation to distinguish persistence from reintroduction. Generations do not overlap. The fixed opportunity count permits recovery from population decline but cannot rescue a population with fewer than two individuals.

## Research Question

Can costly, heritable mating preferences reduce genetic exchange while maintaining both functional alternatives?

Run 100 seeds per condition with `N = 500`, `T = 1000`, `c = 4`, `d = 0.4`, `mu_a = 0.1`, `sigma_a = 0.15`, initial A frequency of 0.5 or 0.2, and `K` in {1, 5, 20}.

- **Baseline:** Fix `a = 0` (random mating), keeping selection and the opportunity and encounter ceilings unchanged.
- **Controls:** Fix `a = 1` without preference mutation to test an imposed barrier. Repeat evolving preference conditions with `d = 0` to test the role of the performance penalty.

Measure:

- Preference strength, AA/AB/BB frequencies, population size, and the fraction of failed reproduction opportunities.
- Realized AA–BB pairings among accepted pairs relative to the expected fraction under weighted random mating (including self-exclusion) in the same adult pool. Calculate this ratio per generation only when both types are present and at least one pair reproduces. Record AB offspring frequency as well, since exchange can occur through intermediates.
- Neutral exchange: at generation `T-200`, initialize an unlinked, diploid neutral marker to match each adult’s trait genotype. Thereafter transmit one marker allele independently from each parent, without marker mutation or selection. Track the absolute difference in marker A frequency between AA and BB adults (undefined if either is absent) to detect mixing beyond direct crosses.

Define persistence as both homozygotes exceeding 10% of adults and at least `N/2` adults throughout the final 200 generations. Compare persistence across conditions. Report gene exchange, preference strength, and population losses across seeds, including uncertainty; extinction counts as failure.

Define success as persistence with a mean realized-to-random AA–BB pairing ratio below 0.5 over the final 200 generations. The hypothesis fails if reduced exchange occurs only through loss or collapse, or if evolving preferences do not increase success relative to random mating. Marker mixing despite few direct crosses would indicate incomplete isolation. The thresholds and parameters are illustrative; the experiments have not been run. The model imposes two functional alternatives and cannot demonstrate the creation of new ones or biological speciation.

## Further Reading

- [Boughman (2001)]({{< relref "/docs/bibliography#boughman-2001" >}}) — divergence of signals, perception, and mating preferences in sticklebacks.
- [Otto et al. (2008)]({{< relref "/docs/bibliography#otto-servedio-nuismer-2008" >}}) — conditions for the evolution of assortative mating.
- [Schneider and Bürger (2006)]({{< relref "/docs/bibliography#schneider-burger-2006" >}}) — the costs of choosiness and competition-driven divergence.

See the [bibliography]({{< relref "/docs/bibliography" >}}) for publication details. Butlin and Smadja (2018) remains an unreviewed reading lead.
