# Audio configuration
{pkgs, ...}: {
  services.pipewire = {
    enable = true;
    pulse.enable = true;

    # Disable the x11-bell module — causes pipewire to segfault when the
    # GDM X11 display closes during the transition to the Wayland session.
    # We run pure Wayland; X11 bell is irrelevant here.
    extraConfig.pipewire."10-disable-x11-bell" = {
      "context.modules" = [
        {
          name = "libpipewire-module-x11-bell";
          flags = ["disabled"];
        }
      ];
    };
  };

  # Workaround for HP laptop mute LED always on.
  # The ALSA ctl-led "follow-mute" mode does not correctly drive the LED on
  # some HP EliteBook models (ALC285 codec).  Writing "off" disables the
  # LED-following logic entirely so the light stays off.
  # See: https://discourse.nixos.org/t/mute-key-indicator-light-is-always-on/39528
  systemd.services.fix-mute-led = {
    description = "Disable mute LED follow-mute mode";
    after = ["sound.target"];
    wantedBy = ["multi-user.target"];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = pkgs.writeShellScript "fix-mute-led" ''
        for led in mic speaker; do
          path="/sys/class/sound/ctl-led/$led/mode"
          if [ -f "$path" ]; then
            echo off | tee "$path" >/dev/null
          fi
        done
      '';
    };
  };
}