#!/usr/bin/env bash
# Fetch the large binary / generated assets from a live deployment.
# Use this when the repo clone is missing assets/ or index.html
# (e.g. when only the skill definition was distributed).
set -euo pipefail

BASE_URL="${1:-https://diamond-starlight-tree-v33.pages.dev}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"

mkdir -p "$ROOT/assets"

fetch() {
  local path="$1"
  local out="$ROOT/$path"
  echo "→ $BASE_URL/$path"
  curl -fsSL "$BASE_URL/$path" -o "$out"
  echo "  saved $(wc -c < "$out" | tr -d ' ') bytes → $out"
}

fetch "index.html"
fetch "assets/scene-v36.js"
fetch "assets/music-v36.mp3"

echo
echo "Done. Expected sizes:"
echo "  index.html            ~128 KB"
echo "  assets/scene-v36.js   ~2.99 MB"
echo "  assets/music-v36.mp3  ~2.07 MB"
echo
echo "Next: upload the whole directory (index.html + _headers + assets/) to Cloudflare Pages."
