# homesite

Personal marketing site — software engineer & bass player.
Plain HTML/CSS/JS served by nginx in a small container image.

## Run locally

```sh
python3 -m http.server 8000
# or
docker build -t homesite . && docker run -p 8080:8080 homesite
```

## Deploy

Deployment is fully GitOps, matching the rest of the biwbass homelab:

1. **This repo's CI** (`.github/workflows/ci.yml`) builds an image for
   arm64 and amd64 on every merge to `main` and pushes it to the local registry
   as `registry.jordanthomas.site/homesite:<short-sha>`. The runners have no
   emulation, so the Dockerfile must stay free of `RUN` steps. No floating
   tags — the cluster policy rejects them.
2. **The bump job** then opens a PR against `biwbass/homelab-webapps` rewriting
   the `image:` line in `apps/homesite/manifests/deployment.yaml`. It skips
   until `BUMP_APP_CLIENT_ID` (variable) and `BUMP_APP_PRIVATE_KEY` (secret)
   are set on this repo and the `bump-app-biwbass` installation includes it.
3. **Argo CD** (`biwbass/homelab-webapps`, `apps/homesite/`) syncs the merged
   change: namespace, Deployment, Service, and an HTTPRoute at
   `www.jordanthomas.site` behind the nginx-gateway.

The site is LAN-only by default (external-dns-internal publishes the name).
Public access needs a Cloudflare DNS record for `www.jordanthomas.site`
pointing at the tunnel/gateway, per the note in the HTTPRoute manifest.

## TODO before going live

- Replace placeholder content in `index.html`: skills, projects, band info,
  email/social links.
- Add a real `resume.pdf` (and uncomment it in `.gitignore` if you keep it
  out of the repo) or drop that button.
- Consider a favicon and an og:image for link previews.
