# Container shell and kube namespace helpers.
{lib, ...}: {
  programs.bash.initExtra = ''
    dsh() { docker exec -it "''${1:?usage: dsh <container> [shell]}" "''${2:-sh}"; }
  '';
}
