{lib, ...}: {
  programs.carapace = {
    enable = true;
    enableBashIntegration = true;
  };
}
