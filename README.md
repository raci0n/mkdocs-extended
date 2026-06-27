# MkDocs with Draw.io

A Docker image based on [MkDocs Material](https://squidfunk.github.io/mkdocs-material/) with pre-installed plugins for draw.io diagrams, print support, and git revision dates.

## Features

- MkDocs Material theme
- Draw.io diagram support via `mkdocs-drawio` (client-side, no desktop app required)
- Printable single-page view via `mkdocs-print-site-plugin`
- Git-based "last updated" dates via `mkdocs-git-revision-date-localized-plugin`

## Usage

### Run locally with Docker Compose

```bash
docker compose up
```

Then open [http://localhost:8000](http://localhost:8000).

### Run with Docker

```bash
docker run --rm -it -p 8000:8000 -v ${PWD}:/docs ghcr.io/raci0n/mkdocs-extended:latest serve --dev-addr=0.0.0.0:8000
```

### Build your documentation

```bash
docker run --rm -v ${PWD}:/docs ghcr.io/raci0n/mkdocs-extended:latest build
```

## Configuration

Edit [`config/mkdocs.yml`](config/mkdocs.yml) to customise your site settings.

Embed draw.io diagrams in Markdown by placing `.drawio` files in your `docs/` directory and referencing them:

```markdown
![Architecture Overview](architecture.drawio)
```

## Docker Image Tags

| Tag | Description |
|-----|-------------|
| `latest` | Latest build from `main` |
| `<sha>` | Build pinned to a specific commit SHA |

## Rebuild

The image is rebuilt automatically on the first day of every month via GitHub Actions. A manual rebuild can be triggered from the **Actions** tab using the `workflow_dispatch` event.
