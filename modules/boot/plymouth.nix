# Plymouth boot splash: the NixOS-logo chase theme by Daniel Tallon
# (DanielTallon/nix-packages). Frames are pre-rendered at build time from
# the official logo SVG (under 1 MB; ~24 frames or 48 with glitch).
#
# LUKS password prompt and "Booting…" / "Shutting down…" status text are
# drawn by the theme's script (nixos-chase.script), so this works with the
# encrypted root on ghost as long as the initrd has KMS — amd-graphics.nix
# already sets `hardware.amdgpu.initrd.enable = true`.
#
# Variants:
#   * nixos-chase         — clean: a light runs clockwise around the snowflake.
#   * nixos-chase-glitch  — same chase plus a short cyberpunk glitch burst
#                           (torn slices, red/cyan split, scanlines, neon
#                           blocks) once per loop.
#
# Both can be recolored to any base16 scheme (nord, dracula, catppuccin…)
# via `boot.plymouth.chaseScheme`. The package also exposes
# `settings.{steps,ticks,trail,dim,height,glitch,scheme}` for fine tuning;
# override the package directly if you want to tweak those.
{
  config,
  inputs,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) mkOption types;

  system = pkgs.stdenv.hostPlatform.system;
  chase = inputs.nix-packages.packages.${system}.plymouth-nixos-chase;
  chaseGlitch = inputs.nix-packages.packages.${system}.plymouth-nixos-chase-glitch;

  # `inputs.nix-packages` calls `package.nix` with these `settings` attrsets
  # (see DanielTallon/nix-packages/flake.nix and the defaults in package.nix).
  # `.override { settings = …; }` REPLACES the whole attrset, so we have to
  # re-supply them — otherwise `glitch` would silently fall back to its
  # default 0 and the theme would be built as `nixos-chase`, not
  # `nixos-chase-glitch`.
  variantBaseSettings = {
    "nixos-chase" = {};
    "nixos-chase-glitch" = {glitch = 2;};
  };
in {
  options.boot.plymouth.chaseTheme = mkOption {
    type = types.enum ["nixos-chase" "nixos-chase-glitch"];
    default = "nixos-chase";
    description = ''
      Which nixos-chase splash to use as `boot.plymouth.theme`.

      - `nixos-chase` (default): the official NixOS logo with a light
        running clockwise around the snowflake, one lambda lit at a time
        with a short fading trail.

      - `nixos-chase-glitch`: same animation plus a short cyberpunk glitch
        burst (red/cyan split, torn slices, scanlines, neon blocks) once
        per loop.

      Both render the LUKS passphrase prompt on the encrypted root and
      show "Booting…" / "Shutting down…" status text in the corner.
    '';
  };

  options.boot.plymouth.chaseScheme = mkOption {
    type = types.nullOr (types.oneOf [
      types.str  # base16-schemes name (e.g. "nord", "dracula", "catppuccin-mocha")
      types.path # base16 yaml file
      types.attrs # { base00 = "#…"; … base0F = "#…"; } (Stylix-style)
    ]);
    default = null;
    example = "catppuccin-mocha";
    description = ''
      Recolor the splash with a base16 color scheme instead of the logo's
      native white-on-black. Accepts a name from nixpkgs' `base16-schemes`,
      a path to a base16 yaml file, or an attrset with `base00`..`base0F`
      keys (the shape Stylix uses).

      `null` keeps the original white-on-black look.
    '';
  };

  config = let
    selected =
      if config.boot.plymouth.chaseTheme == "nixos-chase-glitch"
      then chaseGlitch
      else chase;
    themed = selected.override {
      settings =
        variantBaseSettings.${config.boot.plymouth.chaseTheme}
        // {scheme = config.boot.plymouth.chaseScheme;};
    };
  in {
    boot.plymouth = {
      enable = true;
      theme = config.boot.plymouth.chaseTheme;
      themePackages = [themed];
    };
  };
}
