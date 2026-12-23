# Git identity, defaults and aliases.
{lib, ...}: {
  imports = [./lazy.nix];

  # ─────────────────────────────────────────────
  # Git configuration
  # ─────────────────────────────────────────────

  programs.git = {
    enable = true;

    settings = {
      # ── Identity ──
      user.name = "stefan-hacks";
      user.email = "stefanmrobertson@gmail.com";

      # ── Git defaults ──
      init.defaultBranch = "main";
      push.autoSetupRemote = true;
      pull.rebase = false;
      fetch.prune = true;
      log.date = "iso";

      # ── Delta: syntax-aware diff pager ──
      core.pager = "delta";
      interactive.diffFilter = "delta --color-only --features=interactive";
      delta = {
        features = "line-numbers decorations navigate";
        navigate = true;
        light = false;
        line-numbers = true;
        side-by-side = false;
        syntax-theme = "Catppuccin Mocha";
      };
      merge.conflictstyle = "diff3";
      diff.colorMoved = "default";

      # ─────────────────────────────────────────
      # Power-programmer aliases
      # ─────────────────────────────────────────

      alias = {
        # ── Basics ──
        s = "status -sb";
        st = "status";
        ss = "status --short";

        # ── Staging ──
        a = "add";
        aa = "add -A";
        ap = "add -p";
        unstage = "restore --staged";
        "unstage-all" = "restore --staged :";
        co = "checkout";
        cob = "checkout -b";

        # ── Committing ──
        ci = "commit";
        cm = "commit -m";
        amend = "commit --amend";
        amendn = "commit --amend --no-edit";
        undo = "reset --soft HEAD~1";
        "undo-hard" = "reset --hard HEAD~1";
        wip = "!git add -A && git commit -m 'wip: save point'";

        # ── Branching ──
        br = "branch";
        brv = "branch -vv";
        brd = "branch -d";
        brD = "branch -D";
        sw = "switch";
        swc = "switch -c";
        rename = "branch -m";
        current = "rev-parse --abbrev-ref HEAD";

        # ── Diff ──
        d = "diff";
        ds = "diff --staged";
        dw = "diff --word-diff";
        last = "diff HEAD~1";

        # ── Log / History ──
        l = "log --oneline --graph --decorate --all -20";
        lg = "log --oneline --graph --decorate --all";
        lga = "log --oneline --graph --decorate --all --branches";

        hist = "log --pretty=format:'%C(yellow)%h%Creset %C(cyan)%ad%Creset %C(blue)%an%Creset %s' --date=short --graph";

        who = "log -p -M --follow --stat --";
        contributors = "shortlog -sne";

        # ── Remote / Sync ──
        p = "push";
        pf = "push --force-with-lease";
        pl = "pull";
        f = "fetch --all --prune";
        fa = "fetch --all";
        pt = "push --tags";

        # ── Stash ──
        stash = "stash";
        stp = "stash pop";
        sta = "stash apply";
        sts = "stash show -p";
        stl = "stash list";

        # ── Cherry-pick / Rebase ──
        cp = "cherry-pick";
        cpnc = "cherry-pick --no-commit";
        rb = "rebase";
        rbi = "rebase -i";
        rba = "rebase --abort";
        rbc = "rebase --continue";

        # ── Cleanup ──
        cleanup = "!git fetch --all --prune && git branch -vv | grep ': gone]' | awk '{print $1}' | xargs -r git branch -D";

        nuke = "!git reset --hard HEAD && git clean -fd";
      };
    };
  };
}
