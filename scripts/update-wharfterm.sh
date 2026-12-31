#!/usr/bin/env bash
# Set Casks/wharfterm.rb to the latest release of Wharfterm. Prints the new version
# when something changed, nothing when the cask is already up to date.
set -euo pipefail

cask="$(dirname "$0")/../Casks/wharfterm.rb"
auth=()
[ -n "${GITHUB_TOKEN:-}" ] && auth=(-H "Authorization: Bearer $GITHUB_TOKEN")

tag=$(curl -fsSL "${auth[@]}" https://api.github.com/repos/majidninja/wharfterm/releases/latest |
  sed -n 's/^ *"tag_name": *"\(v[0-9][0-9.]*\)".*/\1/p' | head -n 1)
[ -n "$tag" ] || { echo "no release tag found" >&2; exit 1; }
version=${tag#v}

sha=$(curl -fsSL "https://github.com/majidninja/wharfterm/releases/download/$tag/SHA256SUMS" |
  awk '$2 == "wharfterm-macos-universal.dmg" { print $1 }')
[[ "$sha" =~ ^[0-9a-f]{64}$ ]] || { echo "no checksum for the dmg in $tag" >&2; exit 1; }

if grep -q "version \"$version\"" "$cask" && grep -q "sha256 \"$sha\"" "$cask"; then
  exit 0
fi
sed -i.bak -e "s/^  version \".*\"/  version \"$version\"/" \
           -e "s/^  sha256 \".*\"/  sha256 \"$sha\"/" "$cask"
rm -f "$cask.bak"
echo "$version"
