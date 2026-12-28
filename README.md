# Wojciech Zankowski's website

A minimal Hugo website with a Markdown blog, browser CV, downloadable PDF CV, and GitHub Pages deployment.

## Development

Install Hugo and WeasyPrint:

```sh
brew install hugo weasyprint
```

Preview the site locally:

```sh
hugo server --bind 127.0.0.1 --port 1313
```

Create a production build and PDF:

```sh
./build.sh
```

The generated site is written to `public/`.

## Content

- Blog posts belong in `content/posts/` and use Hugo Markdown front matter.
  Set `language` to `en` (default), `pl`, `de` or `es` to choose the language label in the list.
- The CV data is stored in `data/resume.json`.
- Layout and visual styles are in `themes/zankowski/`.

## Publishing

Merge changes into `main`. GitHub Actions builds Hugo, generates `public/cv.pdf`, and deploys `public/` to GitHub Pages.

The `zankowski.pl` custom domain must be set in the repository's Pages settings
and in DNS; `static/CNAME` alone does not configure it for Actions deployments.
