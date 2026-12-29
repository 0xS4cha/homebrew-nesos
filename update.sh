#!/usr/bin/env bash
# Points the cask to the latest release of Nesos. The checksum is that of the file itself, not one read somewhere.
set -euo pipefail

cd "$(dirname "$0")"
cask=Casks/nesos.rb
repo=0xS4cha/nesos
version=$(gh release view --repo "$repo" --json tagName --jq .tagName)
version=${version#v}
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Unexpected version: $version" >&2; exit 1; }
if grep -q "version \"$version\"" "$cask"; then
    echo "Already at $version"
    exit 0
fi
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
gh release download "v$version" --repo "$repo" --pattern "Nesos-$version.dmg" --dir "$work"
sum=$(shasum -a 256 "$work/Nesos-$version.dmg" | cut -d' ' -f1)
sed -e "s/^  version \".*\"/  version \"$version\"/" -e "s/^  sha256 \".*\"/  sha256 \"$sum\"/" "$cask" > "$work/cask"
cat "$work/cask" > "$cask"
echo "Now at $version"
