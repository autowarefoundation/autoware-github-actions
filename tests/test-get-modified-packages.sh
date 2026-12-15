#!/usr/bin/env bash
set -euo pipefail

action_dir=$(realpath get-modified-packages)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

git init -q -b main "$work/source"
cp -r tests/dummy_packages/empty_target_cmake "$work/source/"
cd "$work/source"
git commit -qs --allow-empty -m "initial commit"
git add .
git commit -qs -m "base package"
git switch -qc stack
git commit -qs --allow-empty -m "lower PR"
echo >>empty_target_cmake/package.xml
git commit -qas -m "upper PR"

for depth in 2 3; do
    git init -q "$work/checkout-$depth"
    cd "$work/checkout-$depth"
    git remote add origin "file://$work/source"
    git fetch -q --depth="$depth" origin stack
    git checkout -q --detach FETCH_HEAD
    bash "$action_dir/fetch-base.sh" main
    [[ $(bash "$action_dir/get-modified-packages.sh" origin/main) == "empty_target_cmake" ]]
    if [[ $depth == 3 ]]; then
        # The initial checkout already included the base.
        [[ $(git rev-parse --is-shallow-repository) == true ]]
    fi
done
