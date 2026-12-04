#!/usr/bin/env bash

set -eu

doctor="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

"$doctor/version.sh" "bash" "5"
"$doctor/version.sh" "jq" "1.8.2"
"$doctor/version.sh" "node" "26.13"
"$doctor/version.sh" "opencode" "2.4.3"
"$doctor/version.sh" "pnpm" "12.21.0"
"$doctor/version.sh" "rg" "15"
"$doctor/version.sh" "tsc" "7.0.2"
