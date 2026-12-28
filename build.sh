#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

hugo --gc --minify

# The PDF is rendered from a root-based copy so assets resolve on the local server.
pdf_dir=$(mktemp -d)
hugo --minify --baseURL http://127.0.0.1:1314/ --destination "$pdf_dir"

python3 -m http.server 1314 --directory "$pdf_dir" --bind 127.0.0.1 >/dev/null 2>&1 &
server_pid=$!
trap 'kill "$server_pid" 2>/dev/null || true; rm -rf "$pdf_dir"' EXIT

curl --fail --silent --show-error --retry 20 --retry-delay 0 --retry-connrefused http://127.0.0.1:1314/cv/ >/dev/null
weasyprint http://127.0.0.1:1314/cv/ public/cv.pdf
