# Deploying to cloudflare pages
Use `Hugo` preset and change the command to:
```sh
bun install && hugo --gc --minify
```

# Cloudflare Pages v1
Version 1 uses old Hugo, Go and Node.js version (0.54.0, 1.14.4 and 12.18.0), you need to switch to a supported ones (>= 0.104.0, 1.20, 18) using env vars:
```sh
HUGO_VERSION=0.152.2
GO_VERSION=1.25.5
NODE_VERSION=24.12.0
```

# Cloudflare Pages v2
Version 2 uses appropriate versions of Hugo, Go and Node.js by default.
