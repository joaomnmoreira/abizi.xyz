#!/usr/bin/env bash
# Build geek.abizi.xyz (Sphinx) into docs/build/html.
# Used by the Cloudflare Pages project "geek-abizi"; works locally too.
set -euo pipefail
cd "$(dirname "$0")/.."
python3 -m pip install --quiet -r requirements.txt
python3 -m sphinx -b html docs/source docs/build/html
