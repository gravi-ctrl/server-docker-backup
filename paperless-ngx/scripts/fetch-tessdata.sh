#!/bin/bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
dest="$root/custom-tessdata"
base=https://github.com/tesseract-ocr

mkdir -p "$dest"
tmp=$(mktemp -d "$dest/.fetch.XXXXXX")
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"

curl -fsSL -o eng.traineddata "$base/tessdata_best/raw/4.1.0/eng.traineddata"
curl -fsSL -o ara.traineddata "$base/tessdata_fast/raw/4.1.0/ara.traineddata"
sha256sum -c "$root/scripts/SHA256SUMS"
mv -T eng.traineddata "$dest/eng.traineddata"
mv -T ara.traineddata "$dest/ara.traineddata"
