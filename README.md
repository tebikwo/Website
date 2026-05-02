# Treasure Ebikwo Personal Website

This repository contains an R Markdown personal website configured for GitHub Pages.

## Build the site

Run:

```r
source("build_site.R")
```

This renders the website into `docs/` and copies supporting static assets such as images, PDFs, and embedded local HTML files.

## Publish on GitHub Pages

1. Create a GitHub repository for this project.
2. Push this folder to the `main` branch.
3. In the GitHub repository settings, enable GitHub Pages from the `main` branch and the `/docs` folder.

The live website will be served from the generated files in `docs/`.
