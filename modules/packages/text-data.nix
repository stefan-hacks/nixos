# Text and data processing.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    miller
    csvkit
    jid
    fx
    jc
    yj
    glow
    hexyl
    hevi
    delta
    colordiff
    ccze
    source-highlight
  ];
}
