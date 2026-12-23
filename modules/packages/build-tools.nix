# Compilers and runtimes.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    gcc
    gnumake
    python3
    cargo
    rustc
    bacon
  ];
}
