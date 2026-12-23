# Git tooling.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    git
    git-lfs
    gitleaks
    lazygit
    git-filter-repo
  ];
}
