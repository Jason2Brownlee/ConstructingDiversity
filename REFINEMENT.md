# Chapter Refinement Guide

## Goal

Build a short research catalog for a programmer with a background in evolutionary computation. Extract computational architectures from speciation and related ecological processes, with a view toward diversity generation, maintenance, and construction in open-ended evolution. Keep chapters practical, modular, and intellectually honest. This is a concept catalog and experiment design resource.

## Workflow

1. Use one chat per chapter. Attach the latest ZIP containing content/ and this guide.
2. Provide one to three relevant papers or book excerpts if available. Start from the leads in the target chapter and bibliography. If suitable evidence is missing, the chat should flag the gap and suggest specific reading. A short source-finding chat is optional.
3. Use the reusable prompt below plus the focus line for the chapter.
4. Review the returned ZIP, extract over the project, preview with Hugo, and commit. Repeat for the next chapter.
5. Refine the introduction, directions, and bibliography when the architecture chapters are stable. Finish with a lightweight consistency pass.

## Shared style

- Use US English and short, direct paragraphs. Write for software developers familiar with evolutionary algorithms and unfamiliar with specialist biology. Define necessary biological and mathematical terms on first use.
- Use active voice and consistent terminology: individual, genotype, phenotype, population, lineage, resource, opportunity, reproductive success. Define a computational lineage operationally; avoid casually equating clusters with biological species.
- Distinguish the biological observation, model assumptions, proposed mechanisms, and expected outcomes. Never present a proposed algorithm or schematic as evidence of behavior.
- Aim for about 500–800 words per architecture. Retain concise treatment when sufficient; the upper target is guidance, not a quota.
- Keep chapter title, slug, weight, and chapter numbering stable. Use the same main headings in architecture chapters: Biological Background, Computational Abstraction, Procedure, Research Question, Further Reading. Use a numbered procedure and/or language-neutral fenced pseudocode with explicit inputs, steps, output, and termination conditions. Identify reproduction rules, handling of capacity, and key parameters where relevant.
- Each chapter illustrates the mechanism using at least one locally stored SVG. Keep existing figure filenames; new figures use fig-NN-MM.svg where NN is the chapter and MM is the figure number (e.g. fig-04-02.svg). Use a short lead-in, meaningful alt text, and a caption on the next paragraph in the form *Figure 4.2.* Description. Indicate schematic vs. measured data and cite a source if adapted. Use simple white backgrounds, dark slate text, blue/orange/green/purple populations, and gray arrows. Ensure darkness and color are not the only means of labeling categories. Aim for a readable landscape viewBox and inspect at actual content width.
- Cross-reference only when useful. Use Hugo relref with the target bundle path, e.g. `[competition-driven branching]({{< relref "/docs/competition-driven-branching" >}})`. Avoid root-absolute image paths; images are relative to the chapter. Keep figure numbers and page links accurate.
- Use author–year citations in prose and link to bibliography entries when an anchor exists: `[Dieckmann and Doebeli (1999)]({{< relref "/docs/bibliography#dieckmann-doebeli-1999" >}})`. On adding a verified source, create a bibliography heading such as `### Dieckmann and Doebeli (1999) {#dieckmann-doebeli-1999}`, followed by full author names, year, exact title, venue, volume/pages or article number, and a DOI or publisher link. Keep a single entry per publication. Record page/figure locators in the chapter when materially useful. Read the attached source before citing detailed findings. Reading leads are explicitly candidates until reviewed.
- For experiments, state the independent variable, measurable outcomes, controls, and a meaningful failure mode. Treat extra clusters, fixed niches, and added capacity carefully. Compare equivalent resource and evaluation budgets.

## Reusable Architecture Prompt

Copy this prompt for each architecture and append its focus line below.

> Use the attached current manuscript ZIP as the source of truth. Read REFINEMENT.md, the specified chapter, the introduction, and the relevant bibliography entries. Consult other chapters only if necessary for specific cross-references. Use the attached publications as evidence. Refine only the specified architecture chapter into a compact, useful research catalog entry, approximately 1000 words. Explain the biological mechanism and one documented example if the evidence supports it. Separate the computational abstraction from the biology. Define the evolving representation, environment, selection or reproduction rule, assumptions, key parameters, and output. Provide a minimal procedure or pseudocode, refine the SVG as needed, and specify an experiment with a baseline, measurements, and a failure condition. Preserve established headings, US English, numbering, references, and paths. Update only relevant bibliography entries with sources actually inspected. Mark gaps in evidence and distinguish conjectures from published findings. Check the chapter's local figure and cross-reference paths. Return a ZIP containing only changed files at their original project-relative paths, plus a brief summary of changes and any evidence gaps. Do not modify other chapters or create a new workflow. Maintain consistent structure with the prior chapter.

## Chapter Tasks

The reading leads are suggestions. The bibliography gives initial publication details. Two papers per chapter will often suffice; collect more only if needed.

| Chapter | Focus line to append | Suggested reading leads |
|---|---|---|
| 2. Geographic Isolation | Refine content/docs/geographic-isolation/index.md. Isolate migration and distinguish transient divergence from persistent separation. | Grant and Grant (2009) |
| 3. Ecological Specialization | Refine content/docs/ecological-specialization/index.md. Define opposed objectives and finite niche capacity; test specialist coexistence. | Filchak et al. (2000); Feder et al. (1994) |
| 4. Competition-Driven Branching | Refine content/docs/competition-driven-branching/index.md. Specify a competition kernel and resource profile; show branching versus one optimum. | Bolnick (2004); Dieckmann and Doebeli (1999); Doebeli and Dieckmann (2005) |
| 5. Rare-Type Advantage | Refine content/docs/rare-type-advantage/index.md. Specify a frequency-payoff rule; distinguish stable coexistence from cycling and novelty. | Doebeli and Dieckmann (2005); seek a dedicated empirical frequency-dependence paper |
| 6. Assortative Reproduction | Refine content/docs/assortative-reproduction/index.md. Specify inherited preferences and mating costs; measure gene exchange. | Boughman (2001); Butlin and Smadja (2018) |
| 7. Accumulating Incompatibility | Refine content/docs/accumulating-incompatibility/index.md. Define epistasis and hybrid evaluation; distinguish evolved from engineered incompatibility. | Brideau et al. (2006) |
| 8. Founder Events | Refine content/docs/founder-events/index.md. Specify group founding, budget allocation, and comparison with independent restarts. | Grant and Grant (2009); seek a dedicated founder-effect review |
| 9. Hybrid Innovation | Refine content/docs/hybrid-innovation/index.md. Define modular crossover and evaluate whether genuinely new capabilities persist. | Lamichhaney et al. (2018); Schumer et al. (2014) |
| 10. Niche Construction | Refine content/docs/niche-construction/index.md. Specify resource transformation, constraints, decay, and an intervention on byproduct production. | Wellborn and Langerhans (2015); seek a dedicated niche-construction review |
| 11. Adaptive Radiation | Refine content/docs/adaptive-radiation/index.md. Integrate earlier mechanisms, allow extinction, and test whether diversification is recursive. | Losos et al. (1998); Wellborn and Langerhans (2015); Moen and Morlon (2014) |

## Other Tasks

### Introduction (first or after the models)

> Use the current ZIP. Read REFINEMENT.md and chapter 1, then skim chapter titles and architecture hooks. Refine the introduction to articulate my motivation, the distinction between generating, maintaining, and constructing diversity, and how to use the catalog. Write in my first-person voice and US English. Aim for 400–600 words. Do not overclaim. Return only the changed chapter in an update ZIP.

### Research Directions (after the models)

> Use the current ZIP. Read REFINEMENT.md, the introduction, the research directions chapter, and the research question sections of the architecture chapters. Refine the directions into three to five staged experiments with concrete baselines, outcomes, ablations, and failure criteria. Highlight relevant algorithmic precedents and the gap motivating the work. Do not claim the proposed methods are novel without evidence. Aim for 600–900 words. Update relevant bibliography entries only if evidence was inspected. Return changed files in an update ZIP.

### Bibliography and final consistency

> Use the current ZIP. Check bibliography entries against chapter citations and supplied evidence. Make citations and bibliography entries consistent, retaining a separate list of unreviewed reading leads. Check chapter and figure numbering, SVG links, Hugo relref targets, terminology, heading order, and US English. Keep this a mechanical and editorial pass; flag scientific uncertainties instead of rewriting the science. If Hugo and the theme are available, build and inspect the generated site. Return a ZIP of changed files and note any unresolved issues.

