# Enabled languages.
{lib, ...}: {
  programs.nvf.settings.vim = {
    languages = {
      enableFormat = true;
      enableTreesitter = true;
      enableExtraDiagnostics = true;
      nix.enable = true;
      markdown.enable = true;
      bash.enable = true;
      clang.enable = true;
      cmake.enable = true;
      css.enable = true;
      scss.enable = true;
      html.enable = true;
      json.enable = true;
      sql.enable = true;
      java.enable = true;
      kotlin.enable = true;
      typescript.enable = true;
      go.enable = true;
      lua.enable = true;
      zig.enable = true;
      python.enable = true;
      typst.enable = true;
      toml.enable = true;
      xml.enable = true;
      tex.enable = true;
      env.enable = true;
      rust = {
        enable = true;
        extensions = {
          rustaceanvim.enable = false;
          crates-nvim.enable = true;
        };
      };
    };
  };
}
