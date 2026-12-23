# WebHID access for the Epomaker HE60 (39ab:9016).
{pkgs, ...}: {
  # A 70- prefix is required: uaccess tags added in 99-local.rules are ignored.
  services.udev.packages = [
    (pkgs.writeTextFile {
      name = "epomaker-he60-udev-rules";
      destination = "/etc/udev/rules.d/70-epomaker-he60.rules";
      text = ''
        SUBSYSTEM=="hidraw", ATTRS{idVendor}=="39ab", ATTRS{idProduct}=="9016", MODE="0660", GROUP="input", TAG+="uaccess"
        SUBSYSTEM=="usb", ATTR{idVendor}=="39ab", ATTR{idProduct}=="9016", MODE="0660", GROUP="input", TAG+="uaccess"
      '';
    })
  ];
}
