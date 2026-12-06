#!/usr/bin/env bash
# Copies each graphics test case's render (2.test.png) from the runner's output
# into visualci-out/<devicePixelRatio>/<group>/<case>.png for VisualCI.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf visualci-out
find graphics-out -name '2.test.png' | while read -r f; do
  rel="${f#graphics-out/}"
  rel="${rel%/2.test.png}.png"
  rel="${rel/devicePixelRatio=/dpr-}"
  mkdir -p "visualci-out/$(dirname "$rel")"
  cp "$f" "visualci-out/$rel"
done
find visualci-out -name '*.png' | wc -l
