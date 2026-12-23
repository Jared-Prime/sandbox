#!/usr/bin/env bash

function download() {
    if [[ -s "$1" ]]; then
        echo "$1 present, skipping"
    else
        curl -fsSL -o "$1" "https://registry.color.org/profile-registry/profiles/$1"
    fi
}

download "GRACoL2013_CRPC6.icc"
