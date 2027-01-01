# Agent instructions

- Keep Cooklang recipe files under `recipes/`; organize larger collections in
  subfolders there.
- When converting recipes, preserve the supplied metadata, ingredient amounts,
  variations, serving suggestions, and notes. Do not invent missing image files.
- Keep title images beside their recipes with matching basenames
  (`Recipe.cook` and `Recipe.jpg`), including step images such as `Recipe.1.jpg`.
  Do not create a separate repository-level `images/` directory; let CookCLI
  discover and copy recipe images during `sh scripts/build-site.sh`.
- Run local tests only in the Docker Compose test container
  (`docker compose run --build --rm test`) or the flake-provided Nix
  development shell (`nix develop`). From the repository root, run
  `sh scripts/test-site.sh` in either environment; it validates recipes, builds
  `_site/`, and checks generated output. Do not test with host-installed tools.
- The Docker test image builds from Debian Trixie and writes generated output
  to `_site/` through the checkout bind mount.
- Build through `sh scripts/build-site.sh` so recipe images beside the `.cook`
  files are included in the static site.
- The Nix flake provides CookCLI for development without Docker. Keep it
  independent of the Docker test setup.
- Keep the README, Pages workflow, and Compose test paths aligned with the
  `recipes/` directory.
- Do not commit generated `_site/` output.
