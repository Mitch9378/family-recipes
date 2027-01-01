# Recipes

A Cooklang recipe collection published as a searchable static site with
[CookCLI](https://cooklang.org/cli/) and GitHub Pages.

## Add recipes

Add `.cook` files under `recipes/`. Use subfolders to organize collections;
CookCLI includes them in the recipe site automatically.

For example:

```text
recipes/
  Breakfast/
    Pancakes.cook
  Rye Bread.cook
  Rye Bread.jpg
```

## Develop with Nix

With Nix flakes enabled, enter the development shell:

```sh
nix develop
sh scripts/test-site.sh
```

The test script validates the recipes, builds `_site/`, and checks the generated
files. The flake provides CookCLI 0.45.0 for Apple Silicon Macs and Linux x86-64
and ARM64. Open `_site/index.html` in a browser.

## Test with Docker

With Docker installed and the daemon running:

```sh
docker compose run --build --rm test
```

The container runs the same `scripts/test-site.sh` check as the Nix shell and
writes the static site into `_site/` through the checkout bind mount. The Compose
test image also uses CookCLI 0.45.0 by default; override it with
`COOKCLI_VERSION` when building, for example:

```sh
COOKCLI_VERSION=0.46.0 docker compose run --build --rm test
```

The generated `_site/` directory is not committed. CookCLI discovers title
images beside their recipes and includes them in the static site's `api/static/`
directory. Keep each image's basename matched to its `.cook` file, such as
`Rye Bread.cook` and `Rye Bread.jpg`.

## Publish with GitHub Pages

The workflow in `.github/workflows/deploy.yml` builds and publishes the site
when changes are pushed to `main`; it can also be started manually from the
repository's **Actions** tab.

After pushing this repository to GitHub, enable Pages in **Settings → Pages**
and select **GitHub Actions** as the build and deployment source. The workflow
chooses the correct URL path for project and user sites automatically.
