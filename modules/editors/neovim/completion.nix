# Completion and snippets.
_: {
  programs.nvf.settings.vim = {
    autocomplete = {
      nvim-cmp.enable = false;
      blink-cmp.enable = true;
    };
    snippets.luasnip.enable = true;
  };
}
