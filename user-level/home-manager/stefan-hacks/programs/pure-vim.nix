{lib, ...}: {
  programs.pure-vim = {
    enable = true;
    legacy = false;
    enableLanguageTools = true;
    extraRuntimepaths = [];
  };
}
