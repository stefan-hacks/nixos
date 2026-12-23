# Shell shortcuts for the git aliases.
{lib, ...}: {
  programs.bash.shellAliases = {
    gs = "git s"; # git status -sb
    ga = "git a"; # git add
    gaa = "git aa"; # git add -A
    gap = "git ap"; # git add -p
    gb = "git br"; # git branch
    gbd = "git brd"; # git branch -d
    gbD = "git brD"; # git branch -D
    gc = "git cm"; # git commit -m
    gca = "git amend"; # git commit --amend
    gcan = "git amendn"; # git commit --amend --no-edit
    gco = "git co"; # git checkout
    gcb = "git cob"; # git checkout -b
    gsw = "git sw"; # git switch
    gswc = "git swc"; # git switch -c
    gcp = "git cp"; # git cherry-pick
    gd = "git d"; # git diff
    gds = "git ds"; # git diff --staged
    gf = "git f"; # git fetch --all --prune
    gl = "git lg"; # git log compact
    gm = "git merge"; # git merge
    gp = "git p"; # git push
    gpl = "git pl"; # git pull
    gr = "git rb"; # git rebase
    gri = "git rbi"; # git rebase -i
    grs = "git unstage"; # git restore --staged
    grss = "git unstage-all"; # git restore --staged :
    gst = "git stash"; # git stash
    gstp = "git stp"; # git stash pop
    gwt = "git worktree"; # git worktree
    gwip = "git wip"; # quick wip commit
    glazy = "git lazy"; # auto-commit summary
  };
}
