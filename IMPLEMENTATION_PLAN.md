# Personal Website Implementation Plan

## Goal

Replace the current legacy-generated CV site with a minimal Hugo website that provides:

- A compact academic-style home page
- A Markdown blog
- A browser-readable CV
- A generated, downloadable PDF CV
- Links to GitHub and email
- Automatic deployment to GitHub Pages on merges to `main`

## Selected approach

- **Static site generator:** Hugo
- **Blog format:** Markdown files with Hugo front matter
- **CV format:** JSON Resume-compatible structured data
- **PDF generation:** Generate from the same CV data or from the printable CV page
- **Deployment:** GitHub Actions to GitHub Pages
- **Custom domains:** Preserve `zankowski.pl` and evaluate `zankowski.ch` as a redirect or secondary domain

## Working rules

- Work in clearly separated phases.
- Complete and validate one phase before starting the next.
- Keep the existing repository and generated output intact until a replacement has been tested.
- Use Markdown or structured data for future content updates; avoid maintaining duplicated HTML/CSS content.
- Keep the initial design minimal and accessible.
- Do not rewrite the professional CV content during the migration unless explicitly requested.

## Phase 1 — Baseline and migration inventory

**Outcome:** A clear understanding of the existing build, content, and hosting requirements.

Tasks:

- Inspect the repository and current build scripts.
- Inventory the existing resume sections and theme assets.
- Identify broken or placeholder resume data.
- Identify Hugo/PDF tool availability.
- Confirm whether both custom domains should remain active.
- Record deployment and DNS constraints.
- Establish a baseline build result.

**Validation:**

- Existing build behavior is documented.
- A file-by-file migration inventory exists.
- No implementation decision is blocked by unknown domain or data requirements.

**Stop point:** Present the baseline findings and proceed only after approval.

## Phase 1 findings

- The repository is currently public and tracks `origin/master`.
- The implementation should migrate the default branch to `main` and update deployment automation accordingly.
- Hugo, HackMyResume, wkhtmltopdf, and the GitHub CLI are not currently available in the active environment.
- Homebrew is available for installing Hugo.
- The existing generated `dist/` directory is committed and is not a reusable source.
- The primary source of truth is `src/resume.json` in FRESH 0.6 format.
- The CV has placeholder or mismatched data that must be cleaned during migration, including a placeholder social profile and an old website URL.
- The existing PDF and HTML outputs should remain untouched until the Hugo replacement is validated.
- `zankowski.pl` currently points to `87.98.239.87` and may have an old TLS configuration or private host.
- `zankowski.ch` has no currently resolvable DNS record.
- The repository does not currently have a GitHub Pages site at `https://wojciechzankowski.github.io/zankowskiPL/`.

## Baseline status

Phase 1 is complete. No source files or legacy build output have been modified.

## Phase 2 — Hugo project foundation

**Outcome:** A local Hugo site with the requested minimal structure.

Tasks:

- Initialize Hugo configuration.
- Create the theme/layout structure.
- Add home, CV, posts, and 404 page layouts.
- Add the minimal academic visual style.
- Add RSS configuration and metadata.
- Add a sample page or placeholder post only if needed for local validation.

**Validation:**

- Hugo builds locally without errors.
- Desktop and mobile layouts are usable.
- Navigation has no placeholder or broken links.

**Stop point:** Review the local foundation before migrating content.

## Phase 3 — Resume migration

**Outcome:** The CV is generated from one structured source.

Tasks:

- Convert the FRESH resume data to JSON Resume or an equivalent documented schema.
- Preserve the existing employment, education, certificates, projects, and skills.
- Remove invalid or placeholder values.
- Add missing web and social links where required.
- Generate the browser CV from the structured data.
- Reuse existing resume text initially without a full professional rewrite.

**Validation:**

- All existing CV sections render correctly.
- Links and dates are valid.
- Resume content is stored in one primary source.
- No generated theme XML or legacy HTML is required to update the CV.

**Stop point:** Review the migrated web CV before PDF work begins.

## Phase 4 — PDF generation

**Outcome:** A professional downloadable PDF is generated with the web build.

Tasks:

- Define the printable browser CV layout.
- Select a maintained PDF rendering method.
- Generate the PDF in the Hugo build or a build script.
- Link the PDF from the CV page and navigation.
- Configure browser print behavior.

**Validation:**

- PDF opens correctly.
- Pagination and links are usable.
- PDF and web CV use the same source data.
- PDF filename and metadata are appropriate.

**Stop point:** Review the generated PDF before adding blog features.

## Phase 5 — Blog setup

**Outcome:** Posts can be created and published with Markdown.

Tasks:

- Add the Hugo blog content structure.
- Create the post index and post layout.
- Define front matter conventions.
- Add title, date, summary, tags, and optional draft fields.
- Add RSS output.
- Add initial content guidance or an example post.

**Validation:**

- A Markdown post renders correctly.
- Draft posts are excluded from production.
- Post index is chronological.
- RSS output is valid.

**Stop point:** Review the blogging workflow before deployment configuration.

## Phase 6 — GitHub Pages deployment

**Outcome:** Merging to `main` automatically publishes the site.

Tasks:

- Create a GitHub Actions workflow.
- Build Hugo in a pinned, reproducible environment.
- Generate the PDF during the build.
- Upload and deploy the generated site to GitHub Pages.
- Configure the custom domain and HTTPS if DNS access is available.
- Configure redirect or secondary-domain behavior.

**Validation:**

- A test merge builds successfully.
- The live site loads over HTTPS.
- PDF and blog routes work on GitHub Pages.
- Custom-domain configuration is correct.

**Stop point:** Review deployment and DNS status before final cleanup.

## Phase 7 — Cleanup and final validation

**Outcome:** The repository contains only the maintained implementation and useful documentation.

Tasks:

- Remove obsolete generated files where appropriate.
- Archive or remove the legacy build if no longer needed.
- Update the README with local development and publishing instructions.
- Test all navigation and external links.
- Validate HTML and RSS where practical.
- Record the content maintenance workflow.

**Validation:**

- A new post requires only a Markdown file and rebuild/deployment.
- A CV update requires only the resume source and rebuild/deployment.
- README instructions allow a future local build.
- Main branch is deployable.

## Maintenance workflow after implementation

- Blog: add `content/posts/<post>.md` and merge to `main`.
- CV: edit the resume data and merge to `main`.
- Layout/style: edit Hugo layouts or theme assets and merge to `main`.
- PDF: regenerate automatically through the build/deployment workflow.

## Completion criteria

The project is complete when all of the following are true:

1. The site is live on GitHub Pages.
2. The custom domain and HTTPS work as intended.
3. Blog posts are maintained in Markdown.
4. The web CV and PDF come from structured CV data.
5. Merging to `main` publishes the site automatically.
6. Future updates do not require manually generated or hand-edited HTML.
