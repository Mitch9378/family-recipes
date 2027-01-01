# Recipes

A Cooklang recipe collection published as a searchable static site with
[CookCLI](https://cooklang.org/cli/) and GitHub Pages.

## Add recipes

Add `.cook` files under `recipes/`. Use subfolders to organize collections;
CookCLI includes them in the recipe site automatically.

For example:

```text
images/
  rye_bread.jpg
recipes/
  Breakfast/
    Pancakes.cook
  Rye Bread.cook
```

## Develop with Nix

With Nix flakes enabled, enter the development shell:

```sh
nix develop
(cd recipes && cook doctor validate)
sh scripts/build-site.sh _site
```

The flake provides CookCLI 0.45.0 for Apple Silicon Macs and Linux x86-64 and
ARM64. Open `_site/index.html` in a browser.

## Test with Docker

With Docker installed and the daemon running:

```sh
docker compose run --build --rm test
```

The container validates every recipe and builds the static site into `_site/`.
The Compose test image also uses CookCLI 0.45.0 by default; override it with
`COOKCLI_VERSION` when building, for example:

```sh
COOKCLI_VERSION=0.46.0 docker compose run --build --rm test
```

The generated `_site/` directory is not committed. The build script copies
images from the repository's `images/` directory into the static site's
`api/static/images/` directory.

## Publish with GitHub Pages

The workflow in `.github/workflows/deploy.yml` builds and publishes the site
when changes are pushed to `main`; it can also be started manually from the
repository's **Actions** tab.

After pushing this repository to GitHub, enable Pages in **Settings → Pages**
and select **GitHub Actions** as the build and deployment source. The workflow
chooses the correct URL path for project and user sites automatically.
