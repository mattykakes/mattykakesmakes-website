# Deploying to Cloudflare Workers

This site is configured as a **Cloudflare Workers** static assets project (`wrangler.toml`).

## Cloudflare Workers Builds (Git Integration)

In the Cloudflare Dashboard under **Workers & Pages** → create or configure your Worker with Git integration:

- **Build command:**
  ```sh
  bash ./build.sh
  ```
- **Deploy command:**
  ```sh
  bun wrangler deploy
  ```
- **Preview command** *(non-production branches)*:
  ```sh
  bun wrangler versions upload
  ```
  *(Or `bun wrangler preview` if using Worker Previews.)*
- **Build environment variables** (**Settings** → **Build** → **Build variables and secrets**):
  ```sh
  HUGO_ENV=production
  ```
  *(Optional: set `BUN_VERSION=1.4.4` to pin Bun in Cloudflare's build image. `build.sh` parses `hugo-extended` directly from `mise.toml` so `HUGO_VERSION` doesn't need to be maintained in the dashboard. `[vars]` in `wrangler.toml` are runtime Worker variables, not build-time variables.)*

## Local Preview & Manual Deploy

```sh
# Build the site and preview locally with Wrangler (includes _headers)
bun run preview

# Build and deploy directly to Cloudflare Workers
bun run deploy
```

## Notes

- Static assets are served from `public/` (configured under `[assets]` in `wrangler.toml`).
- `static/_headers` is copied to `public/_headers` by Hugo and automatically applied to static asset responses by Workers Static Assets.
