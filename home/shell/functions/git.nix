# Commit-and-push and branch pruning.
_: {
  programs.bash.initExtra = ''
    gitup() { git add -A && git commit -m "''${*:-update}" && git push; }

    gprune() {
      git fetch --prune &&
        git branch --merged | grep -Ev '^\*|^\s*(main|master|develop)$' | xargs -r git branch -d
    }
  '';
}
