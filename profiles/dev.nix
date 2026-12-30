# Development tooling: editor, toolchains and local virtual machines.
_: {
  imports = [
    ../modules/editors/neovim/default.nix
    ../modules/packages/build-tools.nix
    ../modules/packages/language-servers.nix
    ../modules/packages/formatters.nix
    ../modules/packages/linters.nix
    ../modules/packages/infrastructure.nix
    ../modules/packages/ai-tools.nix
    ../modules/virtualisation/libvirt.nix
    ../modules/virtualisation/libvirt-default-network.nix
  ];
}
