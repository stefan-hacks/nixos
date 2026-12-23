# Restart Kanata after sleep, which interrupts its input polling.
{pkgs, ...}: let
  targets = ["suspend.target" "hibernate.target" "hybrid-sleep.target" "suspend-then-hibernate.target"];
in {
  systemd.services.kanata-resume = {
    description = "Restart kanata after resume";
    after = targets;
    wantedBy = targets;
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.systemd}/bin/systemctl try-restart kanata-internal.service";
    };
  };
}
