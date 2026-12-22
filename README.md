# Constructing Diversity

*Computational Models of Speciation and Open-Ended Evolution*

A starter manuscript by Jason Brownlee. The content is self-contained Markdown and editable SVG files, with no generated site, theme copy, or workflow engine.

## Start the site

Install a recent Hugo extended build (the Hugo Book main branch currently requires Hugo 0.158 or higher), Git, and unzip. From a directory containing the downloaded ZIP:

```bash
hugo new site constructing-diversity
cd constructing-diversity
git init
git submodule add https://github.com/alex-shpak/hugo-book.git themes/hugo-book
unzip -o ../constructing-diversity-starter.zip
hugo server
```

The archive installs content/, hugo.toml, README.md, and REFINEMENT.md into the new site. The config intentionally replaces the blank generated hugo.toml. Visit http://localhost:1313/. Edit baseURL in hugo.toml before deployment. Keep theme commit pinned through Git's submodule reference. After cloning your own repository, use `git submodule update --init --recursive`. To build for deployment, run `hugo --minify`.

Theme documentation: https://book.alxs.dev/docs/getting-started/create-a-site/

Each chapter is a leaf page bundle at content/docs/<slug>/index.md. Its editable SVGs live beside the text. Hugo Book builds the sidebar from docs/ and orders chapters by front matter weight. The home page is content/_index.md and the contents page is content/docs/_index.md. The bibliography is last.

## Refine the catalog

Read REFINEMENT.md. There is one small task per chapter and a short final consistency pass. Attach the most recent manuscript snapshot and any selected PDFs in each new chat. Keep Git as the source of truth.

To prepare a compact snapshot from the site root:

```bash
zip -r ../manuscript.zip content REFINEMENT.md
```

Apply each returned update ZIP from the site root, preview, and commit. Keep PDFs outside the manuscript ZIP and upload them only for the relevant chapter. No task requires revisiting all earlier publications or reading the full manuscript.

The prose and diagrams are initial conceptual models. No simulation results are claimed and the bibliography is an initial reading list for verification.
