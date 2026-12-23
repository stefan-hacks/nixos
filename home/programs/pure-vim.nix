# Vim configuration from the pure-vim flake.
{inputs, ...}: {
  imports = [inputs.pure-vim.homeManagerModules.default];

  programs.pure-vim = {
    enable = true;
    legacy = false;
    enableLanguageTools = true;
  };
}
