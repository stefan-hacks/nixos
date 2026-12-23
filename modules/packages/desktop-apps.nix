# Graphical applications from nixpkgs (most are in desktop/flatpak.nix).
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    kitty
    zathura
    gparted
    guvcview
  ];
}
