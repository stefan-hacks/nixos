# After suspend/resume on HP EliteBook 845 G8 the touchpad (i2c-hid
# Synaptics SYNA30D2:00 06CB:CE08) keeps reporting ABS events (the
# cursor moves) but stops delivering BTN_LEFT / BTN_RIGHT. The kernel
# re-enumerates the device but libinput's seat binding gets stuck, so
# mutter never sees the click.
#
# Re-emitting a `change` udev event for every input device forces
# libinput to re-claim them on resume. Equivalent to replugging the
# device without unplugging it. Mirrors the kanata-resume pattern.
{pkgs, ...}: let
  targets = [
    "suspend.target"
    "hibernate.target"
    "hybrid-sleep.target"
    "suspend-then-hibernate.target"
  ];
in {
  systemd.services.input-resume = {
    description = "Re-bind input devices after resume (fixes stuck touchpad clicks)";
    after = targets;
    wantedBy = targets;
    serviceConfig = {
      Type = "oneshot";
      # --subsystem-match=input scopes the trigger to /dev/input/event*
      # only; everything else (storage, network, etc.) is left alone.
      ExecStart = "${pkgs.systemd}/bin/udevadm trigger --action=change --subsystem-match=input";
    };
  };
}
