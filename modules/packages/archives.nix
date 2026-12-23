# Compression and archive tools.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    xz
    gzip
    bzip2
    zstd
    lz4
    unrar
    rar
    ouch
  ];
}
