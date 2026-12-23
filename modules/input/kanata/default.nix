# Kanata keyboard remapping. Layout lives in kanata.kbd.
{pkgs, ...}: {
  environment.systemPackages = [pkgs.kanata];

  services.kanata = {
    enable = true;
    keyboards.internal = {
      extraDefCfg = "process-unmapped-keys yes";
      config = builtins.readFile ./kanata.kbd;
    };
  };

  systemd.services.kanata-internal.serviceConfig = {
    Restart = "on-failure";
    RestartSec = "2s";
  };
}
