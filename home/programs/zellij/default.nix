# Zellij terminal multiplexer — Home Manager module
# Config lives in ./config.kdl and is symlinked to ~/.config/zellij/config.kdl
{lib, ...}: {
  programs.zellij = {
    enable = true;
  };

  xdg.configFile."zellij/config.kdl".source = ./config.kdl;
}
