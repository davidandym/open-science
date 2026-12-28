# Open Science Notebook

Research projects, in progress, in public. Built with [Quartz](https://quartz.jzhao.xyz) and published to GitHub Pages at https://science.damueller.com.

## Writing

Notes live in `content/` as Markdown (an Obsidian vault can point here).

- One folder per project under `content/projects/`, with `index.md`, `log.md` and `results.md`. Copy `content/projects/example-project/` to start one.
- `content/private/` and `content/templates/` are never published. `private/` is also git-ignored.

## Preview locally

Needs Node 22.22 or later.

```
npm ci
npx quartz plugin install
npx quartz build --serve
```

Open http://localhost:8080.

## Deploying

Pushing to `main` runs `.github/workflows/deploy.yml`, which builds the site and publishes it to GitHub Pages. `baseUrl` in `quartz.config.yaml` must match the public address.

## Comments (not enabled)

`@quartz-community/comments` is already in `quartz.config.yaml`, set to `enabled: false`. To turn on Giscus, enable GitHub Discussions on the repo, install the giscus app, and fill in the `repo`, `repoId`, `category` and `categoryId` options.
