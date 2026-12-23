# Session variables.
{lib, ...}: {
  home = {
    sessionPath = ["$HOME/.local/bin"];
    sessionVariables.EDITOR = "vim";
  };
}
