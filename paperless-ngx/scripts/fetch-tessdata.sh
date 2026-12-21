#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/../custom-tessdata"
base=https://github.com/tesseract-ocr
curl -fsSL -o eng.traineddata "$base/tessdata_best/raw/4.1.0/eng.traineddata"
curl -fsSL -o ara.traineddata "$base/tessdata_fast/raw/4.1.0/ara.traineddata"
sha256sum -c ../scripts/SHA256SUMS
