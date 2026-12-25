#!/usr/bin/env bash
# Keep the isle flake input pinned to the latest GitHub release tag.
set -euo pipefail

REPO_DIR="/home/stefan-hacks/.config/nixos"
FLAKE="$REPO_DIR/flake.nix"
USER="stefan-hacks"

# Query all annotated/lightweight tags from the upstream git repo (no GitHub API rate limits).
LATEST=$(git ls-remote --tags --refs https://github.com/zickrian/isle \
  | awk -F'/' '{print $NF}' \
  | sort -V \
  | tail -n1)

if [ -z "$LATEST" ]; then
  echo "isle-updater: could not determine latest isle tag" >&2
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
nix flake lock --update-input isle

echo "isle-updater: flake.lock updated to $LATEST"
echo "isle-updater: review changes with 'git diff' and run 'sudo nixos-rebuild switch --flake .#ghost'"
