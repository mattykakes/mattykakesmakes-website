The Matty Kakes Makes static website repo using [Hugo](https://gohugo.io/) static website generator and forked [tailbliss](https://github.com/nusserstudios/tailbliss) theme.

## Prerequisite Software
- [Go v1.27.1](https://go.dev/doc/install)
- [Hugo Extended v0.167.0](https://gohugo.io/installation/)
- [Bun v1.4.4](https://bun.sh/)
- Recommended: Use [mise](https://mise.jdx.dev/) to automatically manage and install the exact tool versions defined in `mise.toml` (`mise install`).


## Development

### Available Commands

##### Setup & Installation
```bash
# Install tool versions (if using mise)
mise install

# Install dependencies
bun install
```

##### Development
```bash
# Start development server with auto CSS rebuilding (RECOMMENDED)
bun run dev:watch

# Alternative: Traditional approach
bun run dev

# Manual CSS rebuild (when not using dev:watch)
bun run rebuild
```

##### Production Build
```bash
# Full production build
bun run build
```

### Development Workflow Explained

TailBliss offers two development approaches - select the one that best fits your workflow:

#### Recommended: Auto-Watch Mode
```bash
bun run dev:watch
```
This command:
1. Starts CSS watcher (automatically rebuilds when Tailwind classes change)
2. Starts Hugo server with caching disabled  
3. Opens your site at `http://localhost:1313`
4. **No manual rebuilding needed** - changes appear instantly!

#### Traditional: Manual Mode
```bash
bun run dev
```
This command:
1. Builds CSS once in development mode
2. Starts Hugo server with caching disabled
3. Opens your site at `http://localhost:1313`
4. Requires manual rebuild when changing Tailwind classes

### Making Changes

#### When changing HTML/Tailwind classes:
- Edit your `.html` files in `layouts/`
- Hugo automatically detects changes and reloads
- **No rebuild needed!**

#### When changing colors/CSS variables:
- Edit `assets/css/main.css`
- Run: `bun run rebuild`
- Hugo automatically detects the new CSS and reloads

#### What Each Command Does

| Command | Purpose | When to Use |
|---------|---------|-------------|
| `bun run dev:watch` | **Auto-watch development** (RECOMMENDED) | Best for active development - auto-rebuilds CSS |
| `bun run dev` | Traditional development server | When you prefer manual control |
| `bun run rebuild` | Rebuild CSS only | After changing colors/CSS variables (manual mode) |
| `bun run build` | Production build | Deploying to production |


## Legal
This repository contains two distinct parts:

### Source Code  
Licensed under the [Apache License 2.0](./LICENSE). You are free to use and modify the Hugo templates, configuration, and supporting code under that license.

### Content and Media  
All written content, photos, and branding in `content/`, `assets/` and `static/` are © Matthew Miller 2025. They are not covered by the Apache license and may not be copied or reused without permission.

### Trademarks  
"Matty Kakes Makes" and its associated logos are trademarks of Matthew Miller.

### Additional Information
For more information on copyright and licencing, please see this [NOTICE](./NOTICE.md).
