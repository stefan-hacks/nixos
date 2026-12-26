# Graphical terminal emulator.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    kitty
  ];
}
