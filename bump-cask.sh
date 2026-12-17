#!/bin/zsh
# Point a cask at a new release: its version and the SHA-256 of the release DMG.
#
#   ./bump-cask.sh <cask> <version> <dmg>
#
# Commits the change in this tap but does not push it: push only after the GitHub release with
# that DMG is published, or `brew install` would fail its checksum or download.
set -euo pipefail
(( $# == 3 )) || { echo "usage: $0 <cask> <version> <dmg>" >&2; exit 2; }
cask=Casks/$1.rb version=$2 dmg=${3:A}
cd "${0:A:h}"
[[ -f $cask ]] || { echo "error: no $cask" >&2; exit 1; }
[[ -f $dmg ]] || { echo "error: no $dmg" >&2; exit 1; }
[[ -z $(git status --porcelain -- "$cask") ]] || { echo "error: $cask has uncommitted changes" >&2; exit 1; }
git pull -q --ff-only || echo "warning: could not pull the tap; updating the local copy" >&2
sha=$(shasum -a 256 "$dmg" | cut -d' ' -f1)
sed -i '' -E "s/^  version \"[^\"]*\"/  version \"$version\"/; s/^  sha256 \"[^\"]*\"/  sha256 \"$sha\"/" "$cask"
if git diff --quiet -- "$cask"; then
  echo "$1 is already at $version ($sha)"; exit 0
fi
grep -q "^  version \"$version\"$" "$cask" && grep -q "^  sha256 \"$sha\"$" "$cask" \
  || { git checkout -- "$cask"; echo "error: could not update $cask" >&2; exit 1; }
command -v brew >/dev/null && HOMEBREW_NO_AUTO_UPDATE=1 brew style "$cask"
git commit -q -m "$1 $version" -- "$cask"
echo "Committed $1 $version ($sha) in ${PWD}."
echo "After the GitHub release is published: git -C ${PWD} push"
