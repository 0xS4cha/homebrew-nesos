#!/usr/bin/env bash
# Points each file to the latest release of its project. The checksum is that of the file itself, not one read somewhere.
set -euo pipefail

cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

follow() {
    local file=$1 repo=$2 name=$3 version old asset sum
    version=$(gh release view --repo "$repo" --json tagName --jq .tagName)
    version=${version#v}
    [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Unexpected version of $repo: $version" >&2; return 1; }
    old=$(sed -nE 's/.*(version "|download\/v)([0-9]+\.[0-9]+\.[0-9]+).*/\2/p' "$file" | head -1)
    [[ -n "$old" ]] || { echo "No version in $file" >&2; return 1; }
    if [[ "$old" == "$version" ]]; then
        echo "$file already at $version"
        return
    fi
    asset=${name//VERSION/$version}
    gh release download "v$version" --repo "$repo" --pattern "$asset" --dir "$work"
    sum=$(shasum -a 256 "$work/$asset" | cut -d' ' -f1)
    sed -E -e "/^  (version|url) /s/${old//./\\.}/$version/g" -e "s/^  sha256 \".*\"/  sha256 \"$sum\"/" "$file" > "$work/new"
    cat "$work/new" > "$file"
    echo "$file now at $version"
}

follow Casks/nesos.rb 0xS4cha/nesos Nesos-VERSION.dmg
follow Formula/amorce-cli.rb 0xS4cha/amorce-cli amorce-cli-vVERSION-macos.tar.gz
