# fzf with Catppuccin Mocha colours.
{lib, ...}: {
  programs.fzf.enable = true;

  programs.bash.initExtra = ''
    export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS --color=fg:#CDD6F4,bg:#1E1E2E,hl:#89B4FA,fg+:#CDD6F4,bg+:#313244,hl+:#B4BEFE,info:#A6E3A1,prompt:#89B4FA,pointer:#F38BA8,marker:#A6E3A1,spinner:#CBA6F7,header:#6C7086"
  '';
}
