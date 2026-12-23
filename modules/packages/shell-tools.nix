# Interactive shell utilities.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    fzf
    television
    direnv
    eza
    bat
    ripgrep
    fd
    jq
    yq-go
    lolcat
    toolong
    lnav
    tailspin
    tealdeer
    yazi
    zellij
    gum
  ];
}
