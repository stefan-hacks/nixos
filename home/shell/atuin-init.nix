# atuin must initialise after ble-attach.
{lib, ...}: {
  programs.bash.initExtra = lib.mkOrder 2100 ''
    export ATUIN_CONFIG_DIR="''${HOME}/.config/atuin"
    if command -v atuin >/dev/null 2>&1; then eval "$(atuin init bash)"; fi
  '';
}
