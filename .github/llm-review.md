# LLM review notes — homesite

This is a static personal site (plain HTML/CSS/JS) served by nginx in a small
container image. There is no application logic and no test suite; the CI
"check" job builds the image and smoke-tests it over HTTP.

When reviewing:
- Content changes (index.html copy, links, contact info) are intentional and
  personal — do not request changes for tone or placeholder text.
- Keep the image build hermetic: the Dockerfile copies exactly
  index.html, styles.css, script.js, favicon.svg and nginx.conf. If you add a
  file that is served, add it to the Dockerfile COPY line too.
- Do not suggest adding frameworks, build steps, or minification pipelines;
  the site is deliberately dependency-free.
- The release job opens the deploy bump through the org's reusable workflow
  (biwbass/.github). BUMP_APP_CLIENT_ID and BUMP_APP_PRIVATE_KEY are org
  secrets visible to every repo; you cannot see the org's secret store, so do
  not request changes because a secret "might be unset". That workflow (v1.1.1)
  takes the client id as a *secret* — a caller's `with:` block cannot reference
  the secrets context — and defaults the registry to
  registry.jordanthomas.site, so the caller correctly passes neither as an
  input.
