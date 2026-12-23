# Theme, bars and visual effects.
{lib, ...}: {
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
    visuals = {
      nvim-scrollbar.enable = true;
      nvim-web-devicons.enable = true;
      nvim-cursorline.enable = true;
      cinnamon-nvim.enable = true;
      fidget-nvim.enable = true;
      highlight-undo.enable = true;
      indent-blankline.enable = true;
    };
    minimap.minimap-vim.enable = true;
    dashboard.alpha.enable = true;
    notify.nvim-notify.enable = true;
    ui = {
      borders.enable = true;
      colorizer.enable = true;
      illuminate.enable = true;
      fastaction.enable = true;
      # noice.nvim stays off: it causes rendering artifacts in Kitty.
      smartcolumn = {
        enable = true;
        setupOpts.custom_colorcolumn = {
          nix = "110";
          ruby = "120";
          java = "130";
          go = ["90" "130"];
        };
      };
    };
  };
}
