# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when
working with code in this repository.

## Project overview

EKG Maturity is the Maturity Model for the Enterprise Knowledge Graph
(EKG). The repository contains Markdown-based documentation that
generates a website at https://maturity.ekgf.org using GraphArch.

## Build commands

Use the GraphArch command in [README.md](README.md). The production definitions
live in `.grapharch/project.ttl`. The [docs workflow](.github/workflows/grapharch.yml)
pins the generator, builds the website and PDF, and deploys to GitHub Pages.

## Architecture

### Content structure

- `docs/` - Main documentation source (Markdown files)
- `docs-fragments/` - Markdown incorporated into the generated model pages
- `metadata/` - RDF/Turtle files (`.ttl`) defining the maturity model
  structure
- `docs/diagrams/src/` - PlantUML source files (`.puml`)
- `docs/diagrams/out/` - Generated diagram output (auto-generated)

### Maturity model

The model is defined in RDF 1.1 Turtle files under `metadata/`:

- `0-model.ttl` - Base model with 5 maturity levels (Level 1-5)
- `a-business-pillar.ttl` + `a-1-*.ttl`, `a-2-*.ttl`, `a-3-*.ttl` -
  Business pillar and capability areas
- `b-organization-pillar.ttl` + `b-1-*.ttl` through `b-5-*.ttl` -
  Organization pillar
- `c-data-pillar.ttl` + `c-1-*.ttl` through `c-4-*.ttl` - Data pillar
- `d-technology-pillar.ttl` + `d-1-*.ttl` through `d-3-*.ttl` -
  Technology pillar

GraphArch's maturity documentor combines the RDF model with the authored
Markdown fragments and publishes the model under `pillar/`.

### Navigation

GraphArch reads `.pages.yaml` to order and label authored navigation.
The top-level navigation is defined in `docs/.pages.yaml`.

## Content guidelines

### Markdown formatting

- Maximum line length: 70 characters
- Use `-` for unordered lists (not `*` or `+`)
- Use sentence case for headers (not Title Case)
- Indent nested lists with 2 spaces
- Do not trim trailing whitespace (Markdown uses trailing spaces for
  soft line breaks)
- Add blank line before and after headers and lists

### YAML/frontmatter

- Use multiline syntax (`>-` or `|`) instead of long quoted strings
- Keep lines under 70 characters

### Markdown linting

The project uses markdownlint (config in `.markdownlint.json`):

- Line length: 70 characters (MD013)
- Code blocks: unlimited line length
- Front matter titles: disabled (MD025)

Run manually with:

```bash
markdownlint '**/*.md' --ignore node_modules --ignore output
```

## Git workflow

- **NEVER execute `git push`** - users must push manually
- **NEVER bypass hooks** with `--no-verify`
- **NEVER use `git merge`** - always use `git rebase` for linear
  history
- Commit only when explicitly requested
- Use `git pull --rebase` when pulling remote changes

For commit message format, see [CONTRIBUTING.md](.github/CONTRIBUTING.md)
