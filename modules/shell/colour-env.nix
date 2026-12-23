# Environment variables that force colour output.
{lib, ...}: {
  environment = {
    # Environment variables — force color in standard tools
    sessionVariables = {
      # Nix command output colorization
      NIX_BUILD_SHELL_COLOR = "1";

      # GCC/clang color output
      GCC_COLORS = "error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01";

      # systemd status colors (built-in, but ensure enabled)
      SYSTEMD_COLORS = "1";

      # Colored grep output (handled by ripgrep / batgrep, but ensure legacy tools work)
      GREP_COLORS = "mt=1;35:fn=1;34:ln=1;33:se=1;36";

      # Make color output
      MAKE_TERMOUT = "1";

      # Cargo/rustc color output
      CARGO_TERM_COLOR = "always";

      # npm color output
      NPM_CONFIG_COLOR = "always";

      LESS = "--RAW-CONTROL-CHARS --mouse";
    };
  };
}
