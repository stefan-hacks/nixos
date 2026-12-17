# Epomaker keyboards — universal WebHID udev rules for Chromium/Via browser configurator.
# Covers the full device ID matrix from setup-epomaker-all.sh (75 hidraw rules),
# enabling browser-based driver/configurator access without root privileges.
#
# The TAG+="uaccess" directive grants the currently-logged-in user (via systemd-logind)
# permission to open the hidraw device nodes. Chromium, running as your user, inherits
# these permissions automatically — no additional group membership required.
#
# To use after rebuild + switch:
#   1. Unplug/replug the USB receiver
#   2. Open Chromium → Epomaker/Via driver page
#   3. Click "Bind Device" and select your keyboard
{
  config,
  lib,
  pkgs,
  ...
}: {
  services.udev.extraRules = ''
    # Apple-ish / generic
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="05ac", ATTRS{idProduct}=="024f", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="05ac", ATTRS{idProduct}=="0250", TAG+="uaccess"

    # Sonix / various OEM
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="8006", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="8007", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="8009", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="800a", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="800b", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="8010", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="8011", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="8012", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="8092", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="8100", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="fefa", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="fefe", TAG+="uaccess"

    # Unknown OEM
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="1919", ATTRS{idProduct}=="1919", TAG+="uaccess"

    # 2e3c series
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="c365", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="c366", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="c367", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="c368", TAG+="uaccess"

    # Epomaker 3151 series (comprehensive)
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="4015", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="402a", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="402d", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5002", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5006", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5029", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="502b", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="502d", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="502f", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5030", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5031", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5032", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5038", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="503a", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5040", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5043", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5045", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5048", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="504a", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5052", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5054", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5056", TAG+="uaccess"

    # 3302 series
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3302", ATTRS{idProduct}=="2334", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3302", ATTRS{idProduct}=="2342", TAG+="uaccess"

    # 342d series
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="342d", ATTRS{idProduct}=="e489", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="342d", ATTRS{idProduct}=="e491", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="342d", ATTRS{idProduct}=="e4c6", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="342d", ATTRS{idProduct}=="e4d2", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="342d", ATTRS{idProduct}=="e506", TAG+="uaccess"

    # 3554 series
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3554", ATTRS{idProduct}=="f515", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3554", ATTRS{idProduct}=="f517", TAG+="uaccess"

    # 36b0 series (extensive)
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="304a", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="3055", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="3066", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="306a", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="3075", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="3081", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="30a3", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="30aa", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="30af", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="30b9", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="30c4", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="30d4", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="30df", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="30e3", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="3101", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="3120", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="3128", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="313d", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="36b0", ATTRS{idProduct}=="31ac", TAG+="uaccess"

    # 38b1 series
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="38b1", ATTRS{idProduct}=="341e", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="38b1", ATTRS{idProduct}=="3d1e", TAG+="uaccess"

    # 39ab series
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="39ab", ATTRS{idProduct}=="9016", TAG+="uaccess"

    # USB-level enumeration for WebHID in Chromium
    SUBSYSTEM=="usb", ATTR{idVendor}=="39ab", ATTR{idProduct}=="9016", TAG+="uaccess"
  '';

  # Trigger udev for existing Epomaker devices after rebuild + on boot
  system.activationScripts.epomaker-udev = lib.mkIf config.services.udev.enable ''
    echo "Triggering udev for Epomaker HID devices..."
    ${pkgs.udev}/bin/udevadm trigger --subsystem-match=hidraw --attr-match=idVendor=39ab || true
    ${pkgs.udev}/bin/udevadm trigger --subsystem-match=usb --attr-match=idVendor=39ab || true
  '';

  # Also run at boot via systemd for devices already plugged in
  systemd.services.epomaker-udev-trigger = {
    description = "Trigger udev for Epomaker HID devices";
    after = ["systemd-udevd.service"];
    wantedBy = ["multi-user.target"];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.udev}/bin/udevadm trigger --subsystem-match=hidraw --attr-match=idVendor=39ab";
    };
  };
}
