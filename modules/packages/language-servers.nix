# Language servers.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    rust-analyzer
    nixd
    nil
    basedpyright
    bash-language-server
    yaml-language-server
    marksman
    taplo
    lua-language-server
    vscode-langservers-extracted
    clang-tools
    gopls
    ansible-language-server
  ];
}
