# Theme, bars and visual effects.
_: {
  programs.nvf.settings.vim = {
    theme = {
      enable = true;
      name = "catppuccin";
      style = "mocha";
      transparent = false;
    };
    statusline.lualine = {
      enable = true;
      setupOpts.options.theme = "catppuccin";
      integrations.breadcrumbs = {
        vanilla.enable = false;
        nvim-navic.enable = true;
        navbuddy.enable = true;
        lspsaga.enable = false;
      };
    };
    tabline.nvimBufferline.enable = true;
    visuals.nvim-scrollbar.enable = true;
    visuals.nvim-web-devicons.enable = true;
    visuals.nvim-cursorline.enable = true;
    visuals.cinnamon-nvim.enable = true;
    visuals.fidget-nvim.enable = true;
    visuals.highlight-undo.enable = true;
    visuals.indent-blankline.enable = true;
    minimap.minimap-vim.enable = true;
    dashboard.alpha.enable = true;
    notify.nvim-notify.enable = true;
    ui.borders.enable = true;
    ui.colorizer.enable = true;
    ui.illuminate.enable = true;
    ui.fastaction.enable = true;
    # noice.nvim stays off: it causes rendering artifacts in Kitty.
    ui.smartcolumn = {
      enable = true;
      setupOpts.custom_colorcolumn = {
        nix = "110";
        ruby = "120";
        java = "130";
        go = ["90" "130"];
      };
    };
  };
}
