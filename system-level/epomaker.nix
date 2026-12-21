# Epomaker HE60 Wireless — WebHID udev rules for Chromium/Via browser configurator.
# Device confirmed via lsusb: 39ab:9016
#
# Each rule sets:
#   MODE="0660"     → owner + group read/write
#   GROUP="input"   → members of the 'input' group can access
#   TAG+="uaccess"  → systemd-logind ACL for the active user (fallback)
#
# The user must be in the 'input' group (configured in lib/base-system.nix).
# After a rebuild + switch, unplug/replug the USB receiver once.
{
  config,
  lib,
  pkgs,
  ...
}: {
  services.udev.extraRules = ''
    # 39ab:9016 — Epomaker HE60 Wireless (confirmed via lsusb)
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="39ab", ATTRS{idProduct}=="9016", MODE="0660", GROUP="input", TAG+="uaccess"

    # USB-level enumeration for WebHID in Chromium
    SUBSYSTEM=="usb", ATTR{idVendor}=="39ab", ATTR{idProduct}=="9016", MODE="0660", GROUP="input", TAG+="uaccess"
  '';

  # Trigger udev for existing Epomaker devices after rebuild
  systemd.services.epomaker-udev-trigger = {
    description = "Trigger udev for Epomaker HID devices";
    after = ["systemd-udevd.service"];
    wantedBy = ["multi-user.target"];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.systemd}/bin/udevadm trigger --subsystem-match=hidraw --attr-match=idVendor=39ab";
    };
  };
}
