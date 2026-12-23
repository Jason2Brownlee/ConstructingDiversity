# Constructing Diversity

*Computational Models of Speciation and Open-Ended Evolution*

By Jason Brownlee.

A catalog of abstract computational models inspired by biological speciation, intended as a starting point for research into diversity construction in evolutionary computation and open-ended evolution.

Each model describes a biological mechanism, a computational abstraction, a procedure, and potential research directions. The central question is whether existing diversity can create opportunities for further diversity.

Read: <https://jasonbrownlee.me/ConstructingDiversity/>

## Getting Started

Requires Hugo Extended, Git, Make, and zip.

After cloning the repository, initialize the Hugo Book theme:

```bash
git submodule update --init --recursive
```

Serve the site locally:

```bash
make serve
```

Visit http://localhost:8888/.

## Manuscript

The chapters and SVG diagrams are located in `content/docs/`. The manuscript is a work in progress.

See [REFINEMENT.md](REFINEMENT.md) for the chapter development workflow.

Create a manuscript snapshot for chapter refinement:

```bash
make zip
```

The archive is written to `build/manuscript.zip`.