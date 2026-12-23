# `git lazy`: stage, commit with a generated summary, and push.
{pkgs, ...}: let
  # Complex shell-based alias: auto-commit with human-readable summary
  gitLazy = pkgs.writeShellScriptBin "git-lazy" ''
    set -euo pipefail

    git add -A

    status="$(git status --porcelain)"

    if [ -z "$status" ]; then
      echo "No changes to commit."
      exit 0
    fi

    added_mods=""
    deletions=""

    while IFS= read -r line; do
      state="''${line:0:2}"
      file="''${line:3}"

      if [[ "$state" =~ [AMR] ]]; then
        added_mods+="\n  - $file"
      fi

      if [[ "$state" == *D* ]]; then
        deletions+="\n  - $file"
      fi
    done <<< "$status"

    msg="Auto-commit summary:"

    if [ -n "$added_mods" ]; then
      msg+=$'\n\n[Added/Modified]:'"$added_mods"
    fi

    if [ -n "$deletions" ]; then
      msg+=$'\n\n[Deleted]:'"$deletions"
    fi

    printf '%b\n' "$msg"

    git commit -m "$msg"
    git push
  '';
in {
  programs.git.settings.alias.lazy = "!${gitLazy}/bin/git-lazy";
}
