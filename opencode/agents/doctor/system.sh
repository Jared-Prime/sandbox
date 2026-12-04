#!/usr/bin/env bash

set -eu

compare() {
    if [[ "$1" == *"$2"* ]]; then
        printf "✅  %-22s\n" "$2"
    else
        printf "⚠️  %-22s  (actual %s)\n" "$2" "$1"
    fi
}

compare "$(cat /etc/os-release)" "Alpine Linux v3.24"
compare "$(uname -a)" "Linux sbx-opencode"
compare "$(id | head -1)" "uid=1000(agent) gid=1000(sandbox)"
compare "$SHELL" "/usr/bin/bash"
compare "$(ls -ld /home/agent)" "drwxr-sr-x    1 agent    sandbox"
