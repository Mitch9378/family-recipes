#!/bin/sh
set -eu

OUTPUT_DIR="${1:-_site}"
ROOT_DIR=$(CDPATH= cd "$(dirname "$0")/.." && pwd)
cd "$ROOT_DIR"

(
  cd recipes
  cook doctor validate
)
sh scripts/build-site.sh "$OUTPUT_DIR"

test -s "$OUTPUT_DIR/index.html"
find "$OUTPUT_DIR" -type f -exec test -s {} \;
