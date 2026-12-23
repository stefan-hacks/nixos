# zoxide, hooked in before ble.sh attaches.
{
  lib,
  pkgs,
  ...
}: {
  programs.zoxide = {
    enable = true;
    enableBashIntegration = false;
  };

  programs.bash.initExtra = lib.mkOrder 1950 ''
    eval "$(${pkgs.zoxide}/bin/zoxide init bash)"
  '';
}
