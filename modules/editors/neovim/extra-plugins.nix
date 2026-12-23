# Plugins not bundled with nvf.
{
  inputs,
  pkgs,
  ...
}: {
  programs.nvf.settings.vim.extraPlugins = {
    vellum = {
      package = pkgs.runCommand "vellum.nvim" {} ''
        cp -r ${inputs.vellum} $out
        chmod -R +w $out
        rm -f $out/build.lua
      '';
      setup = ''
        require("vellum").setup({ max_width = 100 })
      '';
    };

    kitty-scrollback = {
      package = pkgs.runCommand "kitty-scrollback.nvim" {} ''
        cp -r ${inputs.kitty-scrollback} $out
        chmod -R +w $out
      '';
      setup = ''
        require("kitty-scrollback").setup()
      '';
    };
  };
}
