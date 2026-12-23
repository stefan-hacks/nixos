# systemd-boot EFI loader.
{lib, ...}: {
  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 10;
      editor = false; # no kernel command line editing at the boot menu
      # Tolerate bootctl output that the version detection cannot parse.
      graceful = true;
    };
    efi.canTouchEfiVariables = true;
  };
}
