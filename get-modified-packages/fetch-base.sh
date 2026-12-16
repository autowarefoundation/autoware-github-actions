#!/usr/bin/env bash
set -euo pipefail

base_ref=$1
git fetch origin "$base_ref"

# A stacked PR can check out only its own commits and the tip of the PR below it.
# Fetch the missing parents only if Git cannot compare that checkout with the base.
if [[ $(git rev-parse --is-shallow-repository) == true ]] && ! git merge-base "origin/$base_ref" HEAD >/dev/null; then
    git fetch --no-tags --unshallow origin "$(git rev-parse HEAD)"
fi
