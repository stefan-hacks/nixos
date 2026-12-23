# Neovim (nvf), split by concern.
{inputs, ...}: {
  imports = [
    inputs.nvf.nixosModules.nvf
    ./options.nix
    ./ui.nix
    ./editing.nix
    ./completion.nix
    ./git.nix
    ./lsp.nix
    ./languages.nix
    ./extra-plugins.nix
  ];

  programs.nvf = {
    enable = true;
    defaultEditor = true;
  };
}
