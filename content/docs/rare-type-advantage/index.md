---
title: "5. Rare-Type Advantage"
weight: 50
---

# 5. Rare-Type Advantage

Make the reproductive advantage of a strategy decline as it becomes common.

## Biological Background

In frequency-dependent selection, the reproductive success of a type relative to alternatives depends on its frequency. Negative frequency dependence can arise when individuals of the same type compete disproportionately for limited resources. Rare types experience less competition from their own kind, but this advantage diminishes as they become common.

This feedback can maintain a polymorphism (the coexistence of distinct inherited forms within a population). [Ayala and Campbell (1974)]({{< relref "/docs/bibliography#ayala-campbell-1974" >}}) distinguish frequency-dependent fitness from changes in frequency alone (pp. 116–117). A stable balance requires a restoring advantage for types that fall below their equilibrium frequencies. Rarity alone does not guarantee that an otherwise disadvantaged type can invade.

[Fitzpatrick et al. (2007)]({{< relref "/docs/bibliography#fitzpatrick-et-al-2007" >}}) studied two naturally occurring variants of the foraging gene in fruit flies (*Drosophila melanogaster*). Rover larvae travel farther while foraging than sitter larvae. The researchers reared 32 larvae per vial at rover-to-sitter ratios of 3:1, 1:1, and 1:3. Under the lower of two nutrient levels, each type achieved its highest measured survival when it was the minority. At the higher nutrient level, the frequency effect was not significant (Fig. 1). A sitter-like mutation introduced on the rover genetic background produced a similar frequency-dependent response (Fig. 2), supporting the role of the foraging gene.

The authors propose stronger competition within than between types. Survival to pupation (or adulthood in a separate experiment) served as a fitness measure. These results do not establish long-term coexistence in nature or speciation.

Frequency dependence can also generate oscillations rather than convergence. [Sinervo and Lively (1996)]({{< relref "/docs/bibliography#sinervo-lively-1996" >}}) observed changing frequencies of three male mating strategies in side-blotched lizards (*Uta stansburiana*) over six years. Aggressive orange males outperform blue males, yellow males exploit orange males' territories, and blue males guard mates against yellow males. Their model based on field estimates produced oscillations (Fig. 4). This is a nontransitive interaction: each strategy can defeat one alternative but loses to another.

## Computational Abstraction

Unlike [competition-driven branching]({{< relref "/docs/competition-driven-branching" >}}), use predefined strategies to isolate maintenance from discovery in a continuous trait space.

For a minimal implementation:

- **Representation:** Each individual has an inherited label `i` from `k >= 2` predefined strategies. The label specifies both genotype and phenotype. Initially use A and B.
- **Environment:** Assign each strategy a fixed baseline performance `b[i] > 0`. Count individuals of each type, `n[i]`, and calculate frequencies `f[i] = n[i]/N`.
- **Payoff:** Assign per-individual reproductive weight `w[i] = b[i] - alpha*f[i]`, where `0 <= alpha < min(b)` keeps all weights positive. The frequency penalty represents competition among individuals of the same type.
- **Reproduction:** Sample `N` offspring strategies independently with probabilities proportional to `f[i]*w[i]`. Copy the sampled label, then with probability `mu` switch it to a uniformly selected different label.
- **Parameters:** Population size `N`, strategy count `k`, baseline performances `b`, penalty strength `alpha`, mutation probability `mu`, initial frequencies, and duration `T`.

This asexual model assumes a fixed number of shared population slots and globally observed frequencies. There are no niche quotas or explicit resources. Functional differences and the penalty are imposed, not evolved. Strategy labels do not track genealogies or represent species.

For two types, let `p = f[A]`, so `f[B] = 1-p`. With `alpha > 0`, the equal-weight frequency is `p* = (b[A]-b[B]+alpha)/(2*alpha)`. Both types can increase when sufficiently rare if `abs(b[A]-b[B]) < alpha`. With no mutation or sampling noise, the expected frequency moves toward this interior equilibrium. Otherwise the type with higher baseline performance can exclude the other. Finite populations may still lose types through random sampling.

To test a different feedback, use three strategies with equal baselines of 1 and replace the penalty with cyclic payoffs:

```text
w[A] = 1 + beta*(f[B] - f[C])
w[B] = 1 + beta*(f[C] - f[A])
w[C] = 1 + beta*(f[A] - f[B])
```

Here `0 <= beta < 1`. For positive `beta`, A beats B, B beats C, and C beats A. A rare strategy's advantage depends on which opponent is common. This is an illustrative game, not the fitted lizard payoff matrix.

Figure 5.1 contrasts the restoring feedback of the two-type model with the cyclic interactions of the three-type variant.

![Two reproductive-weight lines intersect at A frequency 0.75; below the intersection A is favored, above it B is favored. A separate diagram shows three strategies beating one another cyclically.](fig-05-01.svg)

*Figure 5.1.* Equal-weight equilibrium under an own-frequency penalty (left) and nontransitive payoffs (right). Calculated lines and schematic interactions, not empirical or simulation data.

## Procedure

Initialize both types at nonzero frequencies. Use synchronous replacement so all offspring are selected against the same population composition.

```text
inputs: N, k, payoff_parameters, mu, T, initial_counts
n = initial_counts
for t = 0 to T:
    f = n / N
    w = payoff(f, payoff_parameters)
    record(t, n, f, w)
    if t == T:
        break
    q = (f*w) / sum(f*w)
    n = zeros(k)
    repeat N times:
        i = sample_categorical(q)
        if random_uniform(0,1) < mu:
            i = sample_other_label(i, k)
        n[i] += 1
return n and recorded measurements
```

Use the linear penalty with parameters `b, alpha`, or cyclic weights with parameter `beta`, in `payoff`. Computing probabilities costs O(k); each replacement produces exactly N offspring. With mutation disabled, an absent label cannot return.

## Research Question

When does frequency dependence maintain alternative strategies despite differences in baseline performance?

Run 100 seeds per condition with `N = 500`, `T = 1000`, `b = [1.2, 1.0]` and `alpha` in {0, 0.1, 0.2, 0.4, 0.8}. Start at A frequencies of 0.05, 0.5, and 0.95. Use `mu = 0` to test maintenance, then repeat with `mu = 0.005` to measure the effect of reintroduction. The experiments have not been run.

- **Baseline:** Set `alpha = 0`, retaining the baseline performances, mutation rule, population size, starting frequencies, and offspring budget.
- **Cyclic variant:** Use `k = 3`, initial frequencies [0.6, 0.3, 0.1], and `beta` in {0, 0.1, 0.3}, with the same population size, duration, and mutation conditions. The zero-interaction case controls for neutral drift.

Measure:

- Reciprocal invasion: compare each type's weight with its opponent's when introduced at 5% without mutation.
- Persistence: proportion of runs with all types above 5% throughout the final 200 generations, time to first loss, and mean frequencies relative to the predicted equal-weight frequencies when interior.
- Cycling: for the three-type variant, record ordered changes of the dominant label, counting a switch only when its frequency exceeds both others by 0.05. Count consecutive A-to-C-to-B-to-A rotations before first loss and track Euclidean distance from [1/3, 1/3, 1/3].

Compare with the deterministic update `f = q` without mutation or sampling. Report proportions of persisting and cycling runs (at least two rotations) with uncertainty across seeds. Rotations with increasing amplitude and eventual loss are not stable coexistence.

The maintenance hypothesis fails if penalties above the predicted invasion threshold do not improve mutation-free persistence over constant payoffs. Diversity sustained only by mutation is insufficient. The cyclic prediction is weakened if directed rotations are no more frequent than under neutral drift.

Even successful maintenance here would not demonstrate novelty. The strategy set is fixed; mutations rediscover existing alternatives rather than create new capabilities or opportunities.

## Further Reading

- [Ayala and Campbell (1974)]({{< relref "/docs/bibliography#ayala-campbell-1974" >}}) — frequency-dependent selection, polymorphism, and the conditions for coexistence.
- [Fitzpatrick et al. (2007)]({{< relref "/docs/bibliography#fitzpatrick-et-al-2007" >}}) — experimental evidence linking rare-type advantage to genetic variation and resource availability.
- [Sinervo and Lively (1996)]({{< relref "/docs/bibliography#sinervo-lively-1996" >}}) — frequency-dependent interactions that generate oscillations in strategy abundance.

See the [bibliography]({{< relref "/docs/bibliography" >}}) for publication details.
