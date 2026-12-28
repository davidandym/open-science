# Open Science Notebook

Research projects, in progress, in public. Built with [Quartz](https://quartz.jzhao.xyz) and published to GitHub Pages at https://science.damueller.com.

## Writing

The notes live in an Obsidian vault at `~/Documents/OpenResearch`, outside this repo. To publish:

```
./scripts/sync-vault.sh   # copies the vault into content/
git add -A && git commit -m "Update notes" && git push
```

The script skips `.obsidian/`, `private/` and `templates/` folders and empty notes. It publishes `0.1 Welcome.md` as the home page, unless the vault has its own `index.md`. Set `VAULT=...` or `HOME_NOTE=...` to change either. Do not edit `content/` by hand, since the next sync overwrites it.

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
