#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

hugo --gc --minify

python3 -m http.server 1314 --directory public --bind 127.0.0.1 >/tmp/zankowski-hugo-server.log 2>&1 &
server_pid=$!
trap 'kill "$server_pid" 2>/dev/null || true' EXIT

curl --fail --silent --show-error --retry 20 --retry-delay 0 --retry-connrefused http://127.0.0.1:1314/cv/ >/dev/null
weasyprint http://127.0.0.1:1314/cv/ public/cv.pdf

kill "$server_pid" 2>/dev/null || true
trap - EXIT
