#!/bin/bash
set -euo pipefail
rev=70ba462fabf7683f1da0252f8223a94396aca4f6
mkdir -p src-tauri/models
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git init -q "$tmp/upstream"
git -C "$tmp/upstream" remote add origin https://github.com/dkaraush/tinyasr.git
git -C "$tmp/upstream" sparse-checkout init --cone
git -C "$tmp/upstream" sparse-checkout set models
git -C "$tmp/upstream" fetch --depth 1 --filter=blob:none origin "$rev"
git -C "$tmp/upstream" checkout -q FETCH_HEAD
for name in en-fa.tzf fr-de.tzf silero_vad.onnx; do
  file=$(find "$tmp/upstream/models" -type f \( -name "$name" -o -name "$name.gz" \) -print -quit)
  test -n "$file" || { echo "Missing upstream model: $name"; exit 1; }
  if [[ "$file" == *.gz ]]; then gzip -t "$file"; fi
  cp "$file" src-tauri/models/
done
cp "$tmp/upstream/LICENSE" src-tauri/models/TINYASR-LICENSE.txt 2>/dev/null || cp LICENSE src-tauri/models/TINYASR-LICENSE.txt
(cd src-tauri/models && shasum -a 256 *.tzf* silero_vad.onnx* > SHA256SUMS.txt)
