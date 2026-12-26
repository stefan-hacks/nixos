# AI coding and local model tools.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    amp
    llama-cpp
  ];
}
