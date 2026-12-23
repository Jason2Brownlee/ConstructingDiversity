---
title: "12. Research Directions"
weight: 120
---

# 12. Research Directions

I want to establish how functional types arise and persist, then test whether their activities change what can subsequently survive. These experiments are proposals, not results.

There are important computational precedents. Island models partition search and regulate migration ([Whitley et al. (1999)]({{< relref "/docs/bibliography#whitley-rana-heckendorn-1999" >}})). Fitness sharing reduces reproductive success according to the density of similar solutions ([Goldberg and Richardson (1987)]({{< relref "/docs/bibliography#goldberg-richardson-1987" >}})); the crowding rule in Chapter 4 is an instance of this approach. Quality diversity methods such as MAP-Elites retain high-performing solutions across specified behavioral dimensions ([Mouret and Clune (2015)]({{< relref "/docs/bibliography#mouret-clune-2015" >}})).

Preserving solutions in an archive differs from maintaining interacting populations. Endogenous opportunity creation also has precedents: [Dolson and Ofria (2021)]({{< relref "/docs/bibliography#dolson-ofria-2021" >}}) review digital ecosystems with competition, cross-feeding, and predation. The evolutionary food-web model of [Loeuille and Loreau (2005)]({{< relref "/docs/bibliography#loeuille-loreau-2005" >}}) is a direct precedent for Chapter 11. My question is which minimal mechanisms suffice for successive diversification, and where diversification stops, not whether these algorithms are novel.

## A sequence of experiments

Establish reference behaviors before adding complexity. The stages use different representations, not one continuous population.

### 1. Generate diversity through competition

Implement [competition-driven branching]({{< relref "/docs/competition-driven-branching" >}}). Begin with 200 identical individuals at the center of a unimodal resource profile and evolve for 1,000 generations, varying the ratio of competition width to resource width from 0.5 to 2.

- **Baseline:** Select for resource suitability alone. Also compare conventional triangular fitness sharing, replacing the Gaussian kernel with `max(0, 1 - distance/radius)`, at matched half-maximum widths. Both divide suitability by local crowding.
- **Ablation:** Broaden the Gaussian kernel beyond the resource width, making competition less specific.
- **Outcome:** Measure sustained branching using Chapter 4's peak and abundance criteria. Test whether each peak type increases in expected frequency when introduced at 5% into a population of the other.
- **Failure:** No improvement in branching over suitability-only selection, or no reciprocal invasion advantage. If sharing also works, branching is not evidence of a distinct mechanism.

Repeat from an off-center trait to test sensitivity to initialization.

### 2. Maintain diversity without replenishment

Implement [rare-type advantage]({{< relref "/docs/rare-type-advantage" >}}) with two fixed strategies, baseline performances 1.2 and 1.0, and 500 individuals. Start at frequencies 0.05, 0.5, and 0.95 for the first strategy.

- **Baseline:** Constant reproductive weights (frequency penalty zero).
- **Ablation:** Sweep the frequency penalty through 0.1, 0.2, 0.4, and 0.8 (an interior equilibrium requires a penalty above 0.2). Disable mutation initially; then restore it at probability 0.005.
- **Outcome:** Measure time to first loss, reciprocal invasion, and the fraction of runs retaining both types above 5% throughout the final 200 of 1,000 generations. Compare observed frequencies with the deterministic prediction.
- **Failure:** Above-threshold feedback does not improve mutation-free persistence, or coexistence depends on mutation restoring lost types.

Repeat in [ecological specialization]({{< relref "/docs/ecological-specialization" >}}), comparing inherited resource preference with aggregate performance selection and random resource choice. This tests maintenance through explicit resource allocation.

### 3. Test the value of exchanging capabilities

Optionally implement [hybrid innovation]({{< relref "/docs/hybrid-innovation" >}}). Evolve two groups of 100 individuals on opposed tasks for 100 generations, pool them at contact, and observe the next 200 generations.

- **Baselines:** Within-group module crossover and mutation alone, using identical source populations.
- **Ablations:** Replace whole-module crossover with bitwise crossover; remove the compound-task reward.
- **Outcome:** Measure discovery time and establishment of a compound capability absent before contact, requiring at least 10% abundance throughout the final 20 generations. Trace directly assembled capabilities to descendants.
- **Failure:** Cross-group crossover does not increase establishment over both baselines, or the apparent innovation was already present before contact.

This tests assembly of predefined capabilities, not the creation of new niches. [Geographic isolation]({{< relref "/docs/geographic-isolation" >}}) and [founder events]({{< relref "/docs/founder-events" >}}) offer alternative ways to prepare divergent groups. [Assortative reproduction]({{< relref "/docs/assortative-reproduction" >}}) and [accumulating incompatibility]({{< relref "/docs/accumulating-incompatibility" >}}) are complementary tests of when exchange undermines divergence.

### 4. Construct opportunities through byproducts

Implement [niche construction]({{< relref "/docs/niche-construction" >}}) using 200 individuals, five resource labels, and 400 units of external input per generation. Supply resource 0 only and permit evolved transformations to release byproducts.

- **Baselines:** Discard all byproducts, or discard them and distribute the same external input across all five resources.
- **Ablation:** After 400 generations, fork each construction run into two 50-generation continuations with and without recycling.
- **Outcome:** Count established secondary resources supporting a lineage with at least 5% abundance and positive gain throughout the final 50 generations. Record producer–consumer fluxes, retention of existing dependent lineages after intervention, and chain depth.
- **Failure:** No increase in established secondary opportunities over discard, or no reduction in dependent lineage persistence when recycling stops.

To isolate dependence on a particular producer, intercept one established producer–consumer transfer without changing uptake or producer gains. Compare downstream persistence with unmodified continuations.

### 5. Test for recursive diversification

Implement [adaptive radiation]({{< relref "/docs/adaptive-radiation" >}}), which uses live biomass as edible stock. Start with only the basal consumer, 12 possible size classes, an external inflow of 100 units, and 2,000 generations.

- **Baselines:** Disable predation; compare basal-only supply with uniform external supply across resource labels, using the same total inflow.
- **Ablation:** Disable live predation in a paired continuation from generation 1,500. Repeat with larger trait bounds and varying feeding widths and prey accessibility.
- **Outcome:** Count established roles using Chapter 11's 50-generation biomass and gain criteria. Measure first establishments per 100 generations after generation 1,000. Require sequential establishment of at least three size classes in a persistent feeding chain, each obtaining more than half its uptake from the preceding link. Measure downstream role loss after intervention.
- **Failure:** Recursive construction is unsupported if chains occur in at most half of runs or downstream persistence does not decline after predation removal. Sustained diversification is unsupported if late first-establishment rates do not exceed both baselines.

A stationary food web is not continuing diversification.

## What to measure

Start with the parameter grids in the respective chapters and 100 paired seeds per condition. Match evaluation budgets, population capacities where applicable, resource inflows, and diagnostic costs; report interaction work separately. Set primary contrasts and thresholds before the runs. Count extinction as failure, not missing data. Report paired bootstrap 95% confidence intervals on differences, requiring a positive lower bound for predicted improvements.

Distinguish first establishment from reappearance and simultaneous viable functions from archived discoveries. Record dependency persistence. Check sensitivity to abundance thresholds and observation windows. Retain seeds and event histories so that failures can be investigated.

## Limits

These models impose finite trait spaces, resource vocabularies, and possible interactions. Even if diversification continues throughout a run, that does not demonstrate open-ended evolution. A useful result identifies when evolved functions enable further viable functions, and what eventually prevents further diversification.
