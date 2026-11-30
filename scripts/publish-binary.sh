#!/usr/bin/env bash
set -euo pipefail

if [[ $# != 3 ]]; then
    echo "usage: $0 OWNER/REPO TAG ARTIFACT_DIRECTORY" >&2
    exit 2
fi
repo=$1
tag=$2
artifact_dir=$3
module=$(jq -r .module engine.json)
revision=$(jq -r .revision engine.json)
asset="$module.xcframework.zip"
checksum=$(swift package compute-checksum "$artifact_dir/$asset")
url="https://github.com/$repo/releases/download/$tag/$asset"

[[ $checksum == "$(cat "$artifact_dir/checksum.txt")" ]]
swift package dump-package | jq -e --arg module "$module" --arg url "$url" --arg checksum "$checksum" \
    'any(.targets[]; .name == $module and .url == $url and .checksum == $checksum)' >/dev/null
gh api "repos/$repo/immutable-releases" --jq .enabled | grep -qx true
gh release create "$tag" "$artifact_dir/$asset" "$artifact_dir/checksum.txt" \
    --repo "$repo" --verify-tag --draft --title "$tag" --notes "Engine revision: $revision"
gh release edit "$tag" --repo "$repo" --draft=false
