#!/usr/bin/env bash

set -eu

expect=$2
actual=$($1 --version 2>&1)

if [[ "$actual" == *"$expect"* ]]; then
    printf "✅  %-22s  %-12s\n" "$1" "$2"
else
    printf "⚠️  %-22s  %-12s  (actual: %s)\n" "$1" "$2" "$actual"
fi
