# Office suites, notes and documents.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    libreoffice
    onlyoffice-desktopeditors
    joplin-desktop
    zathura
  ];
}
