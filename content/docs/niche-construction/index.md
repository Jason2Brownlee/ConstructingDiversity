---
title: "10. Niche Construction"
weight: 100
---

# 10. Niche Construction

Allow evolved behaviors to change the opportunities available to future individuals.

## Biological Background

Niche construction occurs when organisms change the conditions that influence their own or other organisms' survival and reproduction. [Odling-Smee et al. (2003)]({{< relref "/docs/bibliography#odling-smee-et-al-2003" >}}) describe how these changes can persist across generations as ecological inheritance (pp. 13–15, 41–43). Not every environmental modification creates opportunities; some remove them.

Microbial cross-feeding provides an example: a microorganism consumes one resource and releases metabolites (products of metabolism) that other microorganisms can use as resources. Production need not benefit consumers intentionally. Differences in resource uptake and processing can favor distinct types even in a well-mixed environment.

[Rosenzweig et al. (1994)]({{< relref "/docs/bibliography#rosenzweig-et-al-1994" >}}) investigated an initially clonal *Escherichia coli* population evolved in glucose-limited continuous culture. Three differentiated clones isolated after approximately 773 generations coexisted in reconstruction experiments. One had improved glucose uptake and excreted acetate; other clones differed in their ability to exploit acetate and glycerol. Adding acetate shifted the equilibrium frequency of an acetate-consuming clone from about 20% to over 80% in a two-clone experiment (Fig. 4a). The results support resource partitioning through cross-feeding, not the formation of reproductively isolated species.

[San Roman and Wagner (2018)]({{< relref "/docs/bibliography#san-roman-wagner-2018" >}}) used metabolic models to identify nearly 10,000 primary–secondary carbon source pairs predicted to permit producer–consumer coexistence in *E. coli* (Table 1). These are potential interactions under specified model conditions, not experimentally demonstrated communities or evidence of indefinitely expanding chains.

## Computational Abstraction

Unlike [ecological specialization]({{< relref "/docs/ecological-specialization" >}}), where resources are externally supplied, here individuals make otherwise unavailable inputs accessible to others through their own activity.

For a minimal implementation:

- **Representation:** Each asexual genotype is a transformation rule `(i, j, m)`: input resource `i`, output resource `j`, and processing mode `m`. Resource labels range from 0 to `K`, with `0 <= i < j <= K+1`. Output `K+1` denotes discarded waste, not a usable resource. The ordering prevents recycling loops while permitting chains and alternative outputs.
- **Environment:** Maintain nonnegative quantities `S[0..K]` in a shared inventory, initially empty. Supply `R` units of resource 0 each generation. Limit each stock to capacity `C`; discard overflow. Unconsumed stocks lose a fraction `d` each generation.
- **Resource use:** Visit adults in uniformly randomized order, once each. The efficient mode consumes up to one unit and retains it all as reproductive gain. The fast mode consumes up to `v` units, retains fraction `e`, and releases the remainder as byproduct `j`. Withdraw only available stock. Require `0 < e < 1` and `v*e > 1`: faster uptake pays when inputs are abundant, but wastes more per unit consumed. Return byproducts after all adults have acted, for use in the next generation.
- **Reproduction:** Sample exactly `N` parents with replacement in proportion to realized retained gain. Clone each parent; with probability `mu`, choose one genotype field uniformly and resample it uniformly from its valid values given the other fields. Replace all adults with offspring. No gain means no reproductive chance; if total gain is zero, the population becomes extinct.
- **Parameters:** Population capacity `N`, resource count `K+1`, external supply `R`, stock cap `C`, decay `d`, fast uptake limit `v`, fast retention `e`, mutation probability `mu`, and duration `T`.

Resource units and processing modes are artificial. Consumed units become retained gain or byproducts, never both; retained gain is removed from the inventory. Reproduction uses relative gains at fixed capacity, not a biomass model. Transformations and possible resource identities are predefined; the evolving population determines which resources become available. There is no reward for creating a niche.

Figure 10.1 illustrates one possible chain of resource use.

![Two fast-processing types release byproducts into successive resource stocks, enabling another type to consume the final stock.](fig-10-01.svg)

*Figure 10.1.* In this example, full fast uptake of three units yields 1.5 units of retained gain and 1.5 units of byproduct. Each release becomes available in the next generation; supplies can decay or fail to sustain downstream lineages. Schematic.

## Procedure

Initialize `N` identical efficient individuals consuming resource 0 (output label 1), sharing one lineage ID. Assign a new ID when mutation changes an individual's input; descendants retain that ID until they change input again. For measurement only, tag stock quantities by the input label from which they were produced (or as external supply). Remove tags proportionally during consumption, decay, and overflow.

```text
inputs: N, K, R, C, d, v, e, mu, T, feed, recycle
P = initialize_clones(N, (0, 1, efficient))
S = zeros(K+1)
for t = 1 to T:
    S = min(C, S + feed(R))  # elementwise cap
    B = zeros(K+1)
    for a in shuffled(P):
        i, j, m = genotype(a)
        limit, retention = (1, 1) if efficient(m) else (v, e)
        u = min(limit, S[i])
        withdraw_and_record_source_shares(S, i, u, a)
        gain[a] = retention * u
        if recycle and j <= K:
            add_tagged(B, j, u - gain[a], source=i)
    record(P, gain, consumption, B, S)
    S = min(C, (1-d)*S + B)
    if sum(gain) == 0:
        return extinction, S, measurements
    P = mutate(weighted_clones(P, gain, N), mu)
return P, S, lineage and resource histories
```

Each completed generation evaluates `N` adults. Return stocks, production and consumption fluxes (amounts per generation), and lineage abundances, not just discovered transformation rules.

## Research Question

Can evolved transformations sustain additional resource-dependent lineages and create opportunities for further diversification?

Run 100 paired seeds with `N = 200`, `K = 4`, `R = C = 400`, `d = 0.25`, `v = 3`, `e = 0.5`, `mu = 0.05`, and `T = 400`. Compare:

- **Construction:** Feed resource 0 only; return usable byproducts.
- **Baseline:** Feed resource 0 only; discard all byproducts, retaining the same uptake and gain rules.
- **External opportunities:** Discard byproducts and divide the same total inflow equally among resources 0 through `K`. This compares constructed with fixed opportunities, not identical resource distributions.

Match capacity, stock caps, decay, mutation, and evaluation budgets. Count extinction as zero established opportunities and report unused evaluations. Measure:

- Established secondary opportunities: distinct nonzero input labels with at least one lineage occupying 5% or more of adults and obtaining positive gain in every one of the final 50 generations.
- Realized producer–consumer edges `i -> j`: positive byproduct release from input `i` to `j` and consumption of stock so tagged. Measure the longest chain whose edges recur every generation and whose downstream inputs are established opportunities. Keep stocks and lineage lifetimes to distinguish persistence from turnover.
- Causal dependence: branch each construction run at termination into two 50-generation continuations, with recycling retained or disabled. Keep all other rules and initial stocks identical. Measure how many previously established secondary lineages still satisfy the establishment criterion throughout the continuation.

Compare paired differences in established opportunities (first experiment) and retained lineages (continuations) using 95% bootstrap confidence intervals. Require a positive lower bound for construction versus discard and continued recycling versus its removal (zero retained in both if already extinct). The discard baseline checks that secondary niches require a supply; the external control indicates how endogenous opportunities compare with fixed ones. If only transient resources appear, no established secondary lineages result, or cutting production does not reduce their persistence, the construction hypothesis is unsupported at these settings. Chains of depth two or more would suggest recursive opportunity creation within the predefined resource vocabulary. Even that would not demonstrate open-ended evolution.

## Further Reading

- [Odling-Smee et al. (2003)]({{< relref "/docs/bibliography#odling-smee-et-al-2003" >}}) — niche construction and ecological inheritance.
- [Rosenzweig et al. (1994)]({{< relref "/docs/bibliography#rosenzweig-et-al-1994" >}}) — experimental evidence of microbial differentiation and cross-feeding.
- [San Roman and Wagner (2018)]({{< relref "/docs/bibliography#san-roman-wagner-2018" >}}) — modeled potential for constructing metabolic niches.

See the [bibliography]({{< relref "/docs/bibliography" >}}) for publication details.
