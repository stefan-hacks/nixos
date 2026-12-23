# Base command line utilities.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    man-pages
    man-pages-posix
    file
    tree
    wget
    curl
    rsync
    unzip
    zip
    p7zip
    less
  ];
}
