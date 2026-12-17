# Epomaker HE60 keyboard — udev rules for WebHID access in Chromium.
# Grants user-level access to the hidraw device nodes so the browser can
# connect to the keyboard without root privileges.
_: {
  services.udev.extraRules = ''
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5030", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5038", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="39ab", ATTRS{idProduct}=="9016", TAG+="uaccess"
  '';
}
