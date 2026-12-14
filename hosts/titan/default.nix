{pkgs, ...}: {
  imports = [
    ./hardware-configuration.nix
    ./sensors.nix
    ../../lib/profiles/desktop.nix
  ];

  networking.hostName = "titan";

  boot = {
    # LUKS encrypted root (shared UUID with ghost)
    initrd.luks.devices."cryptroot" = {
      device = "/dev/disk/by-uuid/8a350d7a-ce96-4ba6-938c-61b2739239f6";
      allowDiscards = true;
    };

    # Plymouth graphical boot splash + LUKS unlock prompt.
    # Uses the default theme (spinner) showing a lock icon for LUKS unlock.
    plymouth.enable = true;

    # AMD graphics (titan-specific)
    initrd.kernelModules = ["amdgpu"];
  };

  services.xserver.videoDrivers = ["amdgpu"];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      rocmPackages.clr.icd # OpenCL support for AMD
      libva-vdpau-driver
      libvdpau-va-gl
    ];
  };

  system.stateVersion = "26.11";
}
