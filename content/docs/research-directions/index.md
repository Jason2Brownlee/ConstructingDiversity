---
title: "12. Research Directions"
weight: 120
---

# 12. Research Directions

The architectures in this catalog can form a sequence of increasingly ambitious experiments. I would start with a simple evolutionary system and add mechanisms only when the preceding experiment has established a useful baseline.

## A Sequence of Experiments

1. **Spontaneous branching.** Start with [competition-driven branching]({{< relref "/docs/competition-driven-branching" >}}). Use a single resource trait with a unimodal resource profile. Test whether distinct, persistent clusters emerge without predefined niches.
2. **Coexistence.** Compare [rare-type advantage]({{< relref "/docs/rare-type-advantage" >}}) and local competition. Establish when coexistence survives finite population size, mutation, and resource constraints.
3. **Endogenous opportunity.** Introduce [niche construction]({{< relref "/docs/niche-construction" >}}). Ask whether a viable type makes previously unviable descendants or partner types possible.
4. **Recursive diversification.** Combine the mechanisms in [adaptive radiation]({{< relref "/docs/adaptive-radiation" >}}). Allow lineages to generate opportunities, compete, branch, merge, and disappear.

## What to Measure

Use multiple independent runs and equal computational budgets. A useful initial set of measurements is:

- Simultaneously viable functional types, with sensitivity to the clustering definition.
- Persistence and turnover of types.
- New functions relative to an archive of previously observed behaviors.
- Newly accessible resource dependencies and the persistence of those dependencies.
- Changes in diversification rate as a function of time and existing diversity.

For construction experiments, remove individual resource-producing activities while keeping the evaluation budget comparable. Test whether the affected opportunity or dependent lineage disappears. Compare against externally generated resources and fixed opportunity baselines.

## Limits

An evolutionary system can produce variation without sustaining distinct roles. It can also sustain diversity in a fixed set of niches without creating novel opportunities. Even recursive branching may saturate when resource or representation limits are reached.

My goal is to discover the conditions under which further viable possibilities arise because of what has already evolved. Finite experiments can support or undermine this hypothesis; they cannot demonstrate literally unbounded evolution.
