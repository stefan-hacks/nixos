# eza in place of ls.
{lib, ...}: let
  base = "eza --icons=auto --git --group-directories-first";
in {
  programs.bash.shellAliases = {
    ls = base;
    ll = "${base} -l --header";
    la = "${base} -a";
    lla = "${base} -la --header";
    lt = "${base} --tree --level=2";
    lta = "${base} -a --tree --level=3";
    lgi = "${base} --tree --git-ignore"; # tree, respecting .gitignore
    lS = "${base} -la --header --sort=size --reverse"; # biggest first
    lm = "${base} -la --header --sort=modified --reverse"; # newest first
  };
}
