# Agent instructions

- Keep Cooklang recipe files under `recipes/`; organize larger collections in
  subfolders there.
- When converting recipes, preserve the supplied metadata, ingredient amounts,
  variations, serving suggestions, and notes. Do not invent missing image files.
- Keep source image files in the repository-level `images/` directory and use
  paths relative to `recipes/` in recipe image metadata.
- Use `docker compose run --build --rm test` for local recipe validation and
  static-site smoke tests. The test image builds from Debian Trixie and writes
  generated output to `_site/`.
- Build through `sh scripts/build-site.sh` so repository-level images are
  included in the static site.
- The Nix flake provides CookCLI for development without Docker. Keep it
  independent of the Docker test setup.
- Keep the README, Pages workflow, and Compose test paths aligned with the
  `recipes/` directory.
- Do not commit generated `_site/` output.
