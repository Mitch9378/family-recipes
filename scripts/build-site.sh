#!/bin/sh
set -eu

OUTPUT_DIR="${1:-_site}"

set -- build web "$OUTPUT_DIR" --base-path recipes --lang en-US
if [ -n "${BASE_URL:-}" ]; then
  set -- "$@" --base-url "$BASE_URL"
fi
if [ -n "${REPO_URL:-}" ]; then
  set -- "$@" --repo-url "$REPO_URL"
fi

cook "$@"

if [ -d images ]; then
  mkdir -p "$OUTPUT_DIR/api/static/images"
  cp -R images/. "$OUTPUT_DIR/api/static/images/"
fi
