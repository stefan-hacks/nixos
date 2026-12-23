# QEMU/KVM with virt-manager.
{
  pkgs,
  username,
  ...
}: {
  virtualisation = {
    libvirtd = {
      enable = true;
      onBoot = "start";
      onShutdown = "shutdown";
      qemu = {
        package = pkgs.qemu_kvm;
        runAsRoot = false;
        verbatimConfig = ''
          bridge_helper = "${pkgs.qemu}/libexec/qemu-bridge-helper"
        '';
      };
    };
    spiceUSBRedirection.enable = true;
  };
  programs.virt-manager.enable = true;
  users.users.${username}.extraGroups = ["libvirtd" "kvm"];

  environment.systemPackages = with pkgs; [
    virt-viewer
    qemu
    libguestfs
    spice-gtk
  ];
}
