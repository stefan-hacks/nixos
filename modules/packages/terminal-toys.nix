# Terminal novelties.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    cmatrix
    figlet
  ];
}
