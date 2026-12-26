#!/usr/bin/env bash
# Auto-track the latest isle release tag in the flake input.
# Queries git tags directly (no GitHub API rate limits), updates flake.nix,
# refreshes flake.lock, runs `nix flake check`, then commits and pushes.
set -euo pipefail

REPO_DIR="/home/stefan-hacks/.config/nixos"
FLAKE="$REPO_DIR/flake.nix"
LOCK="$REPO_DIR/flake.lock"
USER="stefan-hacks"
UPSTREAM="https://github.com/zickrian/isle"

# Fetch all tags from upstream and pick the highest version.
LATEST=$(git ls-remote --tags --refs "$UPSTREAM" \
  | awk -F'/' '{print $NF}' \
  | sort -V \
  | tail -n1)

if [ -z "$LATEST" ]; then
  echo "isle-updater: could not determine latest isle tag from $UPSTREAM" >&2
  exit 1
fi

CURRENT=$(grep -oP 'refs/tags/\K[^"]+' "$FLAKE" || true)

if [ "$LATEST" = "$CURRENT" ]; then
  echo "isle-updater: already at latest isle tag $LATEST"
  exit 0
fi

echo "isle-updater: bumping isle $CURRENT -> $LATEST"
sed -i "s|refs/tags/${CURRENT}|refs/tags/${LATEST}|" "$FLAKE"

cd "$REPO_DIR"
nix flake lock --update-input isle --accept-flake-config

# Validate the new input before committing.
if ! nix flake check --accept-flake-config; then
  echo "isle-updater: nix flake check failed; reverting flake changes" >&2
  git checkout -- "$FLAKE" "$LOCK"
  exit 1
fi

# Only commit if there are staged/unstaged changes.
if git diff --quiet && git diff --cached --quiet; then
  echo "isle-updater: no changes to commit"
  exit 0
fi

git add "$FLAKE" "$LOCK"
git commit -m "chore(isle): auto-bump to $LATEST

Updated by scripts/update-isle.sh"
git push origin main

echo "isle-updater: isle bumped to $LATEST and pushed"
