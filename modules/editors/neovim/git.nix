# Git integration.
{lib, ...}: {
  programs.nvf.settings.vim = {
    git = {
      enable = true;
      gitsigns = {
        enable = true;
        codeActions.enable = false;
      };
      neogit.enable = true;
    };
    utility.diffview-nvim.enable = true;
  };
}
