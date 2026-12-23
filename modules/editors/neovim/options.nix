# Core editor options.
{lib, ...}: {
  programs.nvf.settings.vim = {
    viAlias = true;
    vimAlias = false;
    options = {
      number = true;
      relativenumber = true;
      cursorline = true;
      shiftwidth = 2;
      tabstop = 2;
      expandtab = true;
      smartindent = true;
      termguicolors = true;
      clipboard = "unnamedplus";
    };
    spellcheck = {
      enable = true;
      programmingWordlist.enable = true;
    };
  };
}
