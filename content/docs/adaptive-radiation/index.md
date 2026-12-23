---
title: "11. Adaptive Radiation"
weight: 110
---

# 11. Adaptive Radiation

Combine mechanisms so established lineages can diversify again.

## Biological Background

Adaptive radiation is the diversification of related species into different ecological roles during a period of rapid speciation. [Wellborn and Langerhans (2015)]({{< relref "/docs/bibliography#wellborn-langerhans-2015" >}}) distinguish two components of ecological opportunity: niche availability (the possibility of a new phenotype persisting) and niche discordance (conditions favoring divergent adaptation). Colonization, changes in competitors, and evolutionary innovations can expose populations to opportunities. Speciation can then permit further independent adaptation, and the resulting species may themselves change the opportunities available to others (pp. 184–185).

The review describes repeated differentiation in European whitefish (*Coregonus lavaretus*) across northern European lakes. Bottom-feeding and open-water-feeding forms occupy different niches, and genetic evidence suggests that pairs evolved independently in multiple lakes (p. 185). This supports repeated ecological diversification under similar conditions, not necessarily recursive construction of new niches.

Diversification can slow as opportunities are exhausted, but a slowdown is not evidence of niche saturation by itself. [Moen and Morlon (2014)]({{< relref "/docs/bibliography#moen-morlon-2014" >}}) discuss alternative explanations, including geographic constraints and environmental change. Whether accumulating biological diversity eventually increases rather than reduces opportunity remains an empirical question.

## Computational Abstraction

Combine [ecological specialization]({{< relref "/docs/ecological-specialization" >}}), competition for shared resources, and endogenous opportunities akin to [niche construction]({{< relref "/docs/niche-construction" >}}). Here an evolved consumer also becomes potential food for another consumer.

[Loeuille and Loreau (2005)]({{< relref "/docs/bibliography#loeuille-loreau-2005" >}}) provide a computational precedent. Starting with one nutrient-consuming species, their model evolves size-structured food webs through mutation, predation, competition, and extinction. Web structure depends on feeding niche width and interference competition; diversification initially increases before stabilizing (Figs. 2–3). The discrete model below is a proposed simplification, not a reproduction of their equations or results.

- **Representation:** The inherited trait is integer size `i` from 1 to `K`. Aggregate asexual individuals of identical size as biomass `B[i]`. A computational lineage is an uninterrupted period of nonzero biomass at one size. Record founding mutation sources; independently arriving mutants of identical size merge, so this is not a species phylogeny.
- **Environment:** Each generation supplies `R` units of nonliving resource of size 0. A fraction `q` (between 0 and 1) of living biomass at smaller sizes is additional edible stock (a refuge limits predation per generation). There is no stock carryover except living biomass.
- **Feeding:** Individuals of size `i` prefer prey of size `i-1`. Available feeding weights `w[i,j]` for `0 <= j < i` are proportional to `exp(-((i-j-1)^2)/(2*sigma^2))`, normalized across all smaller size labels, including absent prey. Demand is `D[i,j] = a*B[i]*w[i,j]*A[j]/(H+A[j])`, where `A[j]` is edible stock and `H > 0` controls saturation. If total demand exceeds a stock, divide it proportionally among consumers. This generates competition for overlapping diets, rather than the explicit competition kernel of [competition-driven branching]({{< relref "/docs/competition-driven-branching" >}}).
- **Reproduction and death:** Remove consumed living biomass from prey. Lose fraction `m` of surviving biomass each generation. Convert fraction `e` of consumed stock into new biomass at the consumer's size; discard the remainder. Transfer fraction `mu` of each size's new biomass to one randomly chosen adjacent valid size (mutation). Discard populations below threshold `eps` as extinct.
- **Parameters:** Trait bound `K`, inflow `R`, uptake rate `a`, half-saturation stock `H`, accessible fraction `q`, niche width `sigma`, conversion efficiency `e`, mortality `m`, mutation fraction `mu`, extinction threshold `eps`, and duration `T`.

Use synchronous feeding on starting stocks: new biomass is available only next generation. With `0 < e <= 1-m < 1`, total biomass after a step is at most `(1-m)*sum(B) + e*R`; mutation cannot increase mass. Capacity is thus bounded by energy supply and losses rather than fixed population size. Trait space and potential feeding relationships are predefined; realized roles depend on the evolving community. Larger size does not itself receive a reward.

Figure 11.1 illustrates how an established feeding role can enable another.

![Successive size classes consume external resources and then living biomass of smaller size classes, offering new trophic opportunities.](fig-11-01.svg)

*Figure 11.1.* The arrows show possible transfers of biomass, not ancestry. Size mutants arise by the same rule throughout; a feeding role can disappear if its biomass falls below the extinction threshold. Schematic.

## Procedure

Initialize `B[1] = R` and all other biomass to zero. Feed and update all size classes simultaneously.

```text
inputs: K >= 2, R, a, H, q, sigma, e, m, mu, eps, T, live_prey, feed
B = zeros(1..K); B[1] = R
w = normalized_feeding_weights(K, sigma)
for t = 1 to T:
    A = feed(R)                         # external stock at sizes 0..K-1
    if live_prey: A[1..K-1] += q * B[1..K-1]
    D[i,j] = a * B[i] * w[i,j] * A[j]/(H+A[j])  # j < i
    F[i,j] = D[i,j] * min(1, A[j]/sum_i(D[i,j]))
    # zero flux for invalid pairs or zero total demand
    loss[i] = sum_k(F[k,i]) if live_prey else 0
    gain[i] = e * sum_j(F[i,j])
    newborn = transfer_mutant_fraction(gain, mu)  # choose neighbor uniformly
    next = (1-m) * (B-loss) + newborn
    next[next < eps] = 0
    record(B, F, gain, loss, mutation_fluxes, next)
    B = next
    if sum(B) == 0: return extinction, measurements
return B, biomass and interaction histories
```

Never mix external and living stock of the same size in these treatments. Record every appearance, extinction, mutation into occupied classes (merger), and realized feeding flux. Evaluate all `K*(K+1)/2` potential feeding pairs per step, including empty classes, to match work across treatments.

## Research Question

Can diversification produce further viable feeding roles after the first radiation, or does the system simply fill a limited set of roles?

Run 100 paired seeds with `K = 12`, `R = 100`, `a = 0.8`, `H = 10`, `q = 0.25`, `sigma = 0.6`, `e = 0.5`, `m = 0.1`, `mu = 0.02`, `eps = 0.000001`, and `T = 2000`:

- **Radiation:** Supply size 0 only; allow predation on living biomass.
- **Baseline:** Disable predation; supply size 0 only.
- **Fixed opportunities:** Disable predation; divide the same inflow equally among nonliving resource sizes 0 through `K-1`.

Match all remaining parameters and computational budgets; count extinction as zero subsequent diversity and report unused evaluations. The last control supplies diverse but static opportunities, not equivalent resource distributions.

Define an established role as a size class maintaining at least one biomass unit for 50 consecutive generations, with cumulative gain at least as large as biomass lost to predation and mortality over that window, before accounting for mutation. This conservative criterion excludes classes maintained only by incoming mutants. Measure simultaneous established roles, extinction rates, and first establishments of previously unestablished sizes per 100 generations, especially after generation 1000. Also record feeding profiles to distinguish distinct resource use from closely related size variants.

For recursive opportunities, require a persistent chain from external resource through at least three established size classes: each consumes predominantly the preceding link (over 50% of its uptake during the same 50-generation window). Require the links to have established successively. At generation 1500, fork each radiation run into two continuations, disabling live predation in one, to test downstream persistence under identical external inflow. Count previously established downstream classes that never disappear and meet the establishment criterion in the final 50 generations.

Compare paired late first-establishment rates and retained downstream roles using 95% bootstrap confidence intervals. Require a persistent recursive chain in over half the radiation runs and a positive lower confidence bound for the persistence difference to support recursive opportunity creation. To additionally support sustained diversification, require positive lower bounds for late novelty differences against both controls. Otherwise the respective hypothesis is unsupported at these settings. Mere turnover or a stationary food web is not enough. Repeat with larger `K`, wider feeding niches, and different `q` to check sensitivity. Even sustained diversification here would be bounded by the representation, not evidence of open-ended evolution.

## Further Reading

- [Wellborn and Langerhans (2015)]({{< relref "/docs/bibliography#wellborn-langerhans-2015" >}}) — ecological opportunity and repeated diversification.
- [Moen and Morlon (2014)]({{< relref "/docs/bibliography#moen-morlon-2014" >}}) — competing explanations for diversification slowdowns.
- [Loeuille and Loreau (2005)]({{< relref "/docs/bibliography#loeuille-loreau-2005" >}}) — evolutionary assembly of size-structured food webs.

See the [bibliography]({{< relref "/docs/bibliography" >}}) for publication details. The primary studies of repeated whitefish differentiation were not inspected.
