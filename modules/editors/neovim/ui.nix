# Theme, bars and visual effects.
{lib, ...}: {
  programs.nvf.settings.vim = {
    theme = {
      enable = true;
      # New schema: `default` picks which enabled theme to activate;
      # `themes.<name>` declares the theme and its style/transparent;
      # `vim.theme.<name>.integrations` declares which plugins catppuccin colours.
      default = "catppuccin";
      themes.catppuccin = {
        enable = true;
        setupOpts = {
          style = "mocha";
          transparent = false;
        };
      };
      # Integrations previously auto-enabled by the legacy `name = "catppuccin"`
      # path. Skipped on purpose: lsp_saga (trouble.nvim replaces it), noice
      # (explicitly disabled — Kitty renders artefacts), nvimtree (neo-tree
      # replaces it).
      catppuccin.integrations = {
        alpha.enable = true;
        bufferline.enable = true;
        fidget.enable = true;
        gitsigns.enable = true;
        hop.enable = true;
        leap.enable = true;
        navic.enable = true;
        notify.enable = true;
        telescope.enable = true;
        treesitter_context.enable = true;
        which_key.enable = true;
      };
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
