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
      # The upstream `programmingWordlist.enable` toggle was removed in nvf
      # (Dirtytalk is unmaintained and no longer works). Plain spellcheck
      # is still on; just no extra programming wordlist.
    };
  };
}
