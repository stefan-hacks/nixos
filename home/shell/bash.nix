# Bash history, completion and editing mode.
{lib, ...}: {
  programs.bash = {
    enable = true;
    enableCompletion = true;
    historyControl = ["ignoredups" "ignorespace"];
    historySize = 100000;
    historyFileSize = 200000;
    initExtra = "set -o vi";
  };
}
