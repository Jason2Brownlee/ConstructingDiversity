---
title: "7. Accumulating Incompatibility"
weight: 70
---

# 7. Accumulating Incompatibility

Let innovations become dependent on their genetic backgrounds.

## Biological Background

Epistasis occurs when the effect of a genetic variant depends on variants at other genetic locations (loci). Changes that work in separate populations can interfere in hybrids. Such Dobzhansky–Muller incompatibilities contribute to postzygotic isolation (reduced survival or fertility after fertilization).

Consider an ancestor with alleles a and b. In one population, A replaces a; in the other, B replaces b. Both substitutions can be viable without selection testing AB. Neither lineage needs to pass through a low-fitness intermediate.

[Brideau et al. (2006)]({{< relref "/docs/bibliography#brideau-et-al-2006" >}}) studied hybrid males from crosses between female *Drosophila melanogaster* and male *D. simulans*. Disrupting either the *D. melanogaster* gene *Hmr* or the *D. simulans* gene *Lhr* can rescue otherwise lethal first-generation male hybrids. This supports an interaction between functionally diverged alleles (Fig. 1 and Table 1). Expressing *D. simulans* *Lhr* in pure *D. melanogaster* did not reproduce lethality, implicating other features of the hybrid background.

[Orr (1995)]({{< relref "/docs/bibliography#orr-1995" >}}) predicts a snowball effect: under a constant probability `p` of incompatibility per newly possible pair and substitutions at distinct loci, the expected number of pairwise incompatibilities after `k` substitutions is `p*k*(k-1)/2` (Eq. 6). [Matute et al. (2010)]({{< relref "/docs/bibliography#matute-et-al-2010" >}}) found 65 versus 10 hybrid inviability regions using a comparable set of chromosomal deletions in two pairs of *Drosophila* species differing approximately 2.4-fold in estimated divergence time (Fig. 3). Their results favor a quadratic over a linear accumulation model. These regions are not individually resolved gene pairs, and some incompatibilities may have arisen after speciation.

## Computational Abstraction

Extend [geographic isolation]({{< relref "/docs/geographic-isolation" >}}) with a fitness function containing interactions among components. The same evaluator scores all solutions, regardless of their ancestry or population.

For a minimal implementation:

- **Representation:** An individual has a haploid binary genotype `x` of length `L` (one allele per locus). Initialize both populations with the all-zero ancestor.
- **Environment:** Draw fixed main effects `h_i` uniformly from [-1, 1]. For each unordered pair of loci, include an interaction independently with probability `q`, drawing its coefficient `J_ij` uniformly from [-1, 1]. Set all other coefficients to zero. Use these same values in both populations.
- **Evaluation:** Calculate the score `F(x) = (sum(h_i*x_i) + lambda*sum(J_ij*x_i*x_j))/L`, with the second sum over `i < j`. Maximize this score. Negative interactions may make two individually favorable changes deleterious in combination; positive interactions may favor coadapted combinations.
- **Reproduction:** Select each parent independently by a tournament of three uniformly sampled adults (with replacement; ties random). Create one child by independently copying each locus from a randomly chosen parent, then flip each bit with probability `mu`.
- **Parameters:** Per-population capacity `N`, genotype length `L`, interaction probability `q`, interaction strength `lambda`, mutation probability `mu`, isolation duration `T`, contact duration `C`, and probe interval and sample size.

The landscape is engineered; the evolved combinations and cost of mixing them are not assigned by group. The model assumes a static environment, pairwise interactions, and no dominance or separate fertility effects. Hybrids are recombinant haploid children, not first-generation diploids.

Figure 7.1 shows a two-locus case with `h_1 = h_2 = 1`, `lambda = 1`, and `J_12 = -3`. Recombination can produce both favorable and unfavorable offspring.

![Two independently improved binary genotypes 10 and 01 yield four equally probable recombinant genotypes, including low-scoring 11.](fig-07-01.svg)

*Figure 7.1.* Background-dependent performance under uniform crossover without mutation. Illustrative scores from the proposed evaluator, not measured data.

## Procedure

Maintain nonoverlapping generations of fixed size. Use evaluated adult scores for parent selection and evaluate each new child once. Probes are diagnostic crosses without selection or mutation, sampled with replacement; do not add their children to the populations.

```text
inputs: N, L, q, lambda, mu, T, C, interval, M
h, J = sample_shared_landscape(L, q)
P, Q = initialize_two_populations(N, L, allele=0)
for t = 0 to T:
    if t % interval == 0 or t == T:
        probe_and_record(P, Q, M, h, J, lambda)
    if t == T:
        break
    P = reproduce(P, N, mu, h, J, lambda)
    Q = reproduce(Q, N, mu, h, J, lambda)
references = majority_genotypes(P, Q)
R = concatenate(P, Q)
for t = 1 to C:
    R = reproduce(R, 2*N, mu, h, J, lambda)
    record_contact(t, R, references)
return R and recorded measurements
```

In each probe, sample two adults from each population. Evaluate four children: one cross within P, one within Q, and two between P and Q, using each sampled parent once per category. Repeat `M` times. Compare the mean scores of within-population and between-population children on the same evaluator.

## Research Question

Can the independent evolution of interacting components reduce the performance of recombinants, and can that deficit help maintain divergence after contact?

Run 100 paired landscape and evolution seeds per condition with `N = 100`, `L = 64`, `q = 4/(L-1)`, `mu = 1/L`, `T = 500`, `C = 200`, and `lambda` in {0, 1, 2}. Probe every 25 generations using `M = 100`.

- **Baseline:** Set `lambda = 0` (additive fitness) using the same main effects and budgets. The expected probe score gap is zero because both sets of crosses sample the same parental alleles.
- **Control:** Fork each run at contact and continue its two populations in isolation for `C` generations. Keep total population size, selection, and offspring evaluation budgets equal; match diagnostic evaluation budgets across conditions.

Measure:

- Mean adult scores and genotype divergence (mean between- minus mean within-population Hamming distance, the number of differing bits).
- The compatibility gap: mean within-population child score minus mean between-population child score. Record its trajectory and uncertainty across seeds; compare gaps at similar parental distances where possible.
- For each between-population parent pair, count negative interactions where the parents carry 10 and 01 at the two loci in either order. These are candidate incompatibilities exposed by bringing two derived alleles together. Relate the count to parental distance; it need not grow quadratically on a finite, sparse landscape.
- At contact, identify loci at which the two majority genotypes differ (break ties toward zero). Track adult scores and the fraction of these loci matching P's reference. Individuals matching at least 80% of either reference are parental-like; others are intermediates. Exclude runs with fewer than five differing reference loci from this classification and count them as failures of divergence.

Test the final gap against the additive baseline using a paired 95% bootstrap confidence interval; its lower bound should exceed zero. Report the frequency of runs where both populations improve on the ancestral score and the gap is positive. Test persistence separately: each parental-like class must comprise at least 10% of the merged population throughout the final 50 generations. Compare success frequencies with the additive and continued-isolation controls, and among runs of similar contact divergence where available.

The hypothesis fails if the gap does not emerge between improved lineages. A gap followed by convergence supports incompatibility but not maintenance. Thresholds are illustrative; experiments have not been run. Genotype divergence alone demonstrates neither functional diversity nor open-ended evolution.

## Further Reading

- [Orr (1995)]({{< relref "/docs/bibliography#orr-1995" >}}) — theoretical accumulation of incompatibilities.
- [Brideau et al. (2006)]({{< relref "/docs/bibliography#brideau-et-al-2006" >}}) — experimentally identified genetic interactions contributing to hybrid lethality.
- [Matute et al. (2010)]({{< relref "/docs/bibliography#matute-et-al-2010" >}}) — an empirical test of the snowball prediction.

See the [bibliography]({{< relref "/docs/bibliography" >}}) for publication details.
