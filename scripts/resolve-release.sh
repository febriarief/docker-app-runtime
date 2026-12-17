#!/usr/bin/env bash
set -euo pipefail

tag=${1:?Pass a Git release tag}

if [[ "$tag" =~ ^([0-9]+\.[0-9]+(\.[0-9]+)?)-(apache|fpm)(-r[0-9]+)?$ ]]; then
    version=${BASH_REMATCH[1]}
    variant=${BASH_REMATCH[3]}
    printf '%s\n' \
        'context=php' \
        "dockerfile=php/$variant/Dockerfile" \
        "build_arg=PHP_VERSION=$version" \
        "image=kokbisajalan/php:$tag"
elif [[ "$tag" =~ ^node-([0-9]+\.[0-9]+\.[0-9]+)(-r[0-9]+)?$ ]]; then
    version=${BASH_REMATCH[1]}
    printf '%s\n' \
        'context=node' \
        'dockerfile=node/runtime/Dockerfile' \
        "build_arg=NODE_VERSION=$version" \
        "image=kokbisajalan/node:${tag#node-}"
else
    printf 'Invalid release tag: %s\n' "$tag" >&2
    exit 1
fi
