# Boot splash on every host: the NixOS logo chase theme.
#
# LUKS hosts get the passphrase prompt drawn by the theme. Hosts without
# encryption show the splash and carry on booting; no extra setting is needed.
# GPU hosts need early KMS in the initrd (modules/hardware/amd-graphics.nix);
# hosts without it also import modules/boot/plymouth-simpledrm.nix.
{
  config,
  inputs,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) mkOption types;
  cfg = config.boot.plymouth;

  mkChase = import ../../pkgs/plymouth-nixos-chase.nix {
    inherit lib pkgs;
    upstreamSrc = inputs.nix-packages;
    inherit (cfg) chaseScheme chaseBackground;
  };
in {
  options.boot.plymouth = {
    chaseTheme = mkOption {
      type = types.enum ["nixos-chase" "nixos-chase-glitch"];
      default = "nixos-chase";
      description = ''
        Which nixos-chase splash to use as `boot.plymouth.theme`.

        - `nixos-chase` (default): the snowflake from the official NixOS
          logo (the wordmark is dropped, see `pkgs/plymouth-nixos-chase.nix`)
          with a light running clockwise around the six lambdas, one lit at
          a time with a short fading trail.

        - `nixos-chase-glitch`: same animation plus a short cyberpunk
          glitch burst (red/cyan split, torn slices, scanlines, neon
          blocks) once per loop.

        Both render the LUKS passphrase prompt on the encrypted root and
        show "Booting…" / "Shutting down…" status text in the corner.
      '';
    };

    chaseHeight = mkOption {
      type = types.ints.positive;
      default = 320;
      example = 320;
      description = ''
        Logo height in pixels. Smaller values give a smaller splash. The
        upstream package uses 400; the rendered
        image is square (the snowflake's tight viewBox is 720×720), so width
        matches height. The viewBox is tightened by this module — without
        that, the upstream SVG's default viewBox of ~4300×3990 wastes ~85%
        of the rendered area.
      '';
    };

    chaseTrail = mkOption {
      type = types.ints.between 0 6;
      default = 4;
      example = 4;
      description = ''
        How many lambdas behind the lit one still glow with a fading trail.
        0 = only the head lambda is bright (no trailing fade). 6 = every
        lambda glows (no "off" lambda, so the chase becomes a continuous
        wave). The upstream package ships 2.
      '';
    };

    chaseScheme = mkOption {
      type = types.nullOr (types.oneOf [
        types.str # base16-schemes name (e.g. "nord", "dracula", "catppuccin-mocha")
        types.path # base16 yaml file
        types.attrs # { base00 = "#…"; … base0F = "#…"; } (Stylix colours)
      ]);
      default = null;
      example = "catppuccin-mocha";
      description = ''
        Recolor the splash with a base16 color scheme instead of the logo's
        native gradient on `chaseBackground`. Accepts a name from nixpkgs'
        `base16-schemes`, a path to a base16 yaml file, or an attrset with
        `base00`..`base0F` keys (the shape Stylix uses — set
        `boot.plymouth.chaseScheme = config.lib.stylix.colors;` to pick up
        your wallpaper's colours).

        `null` keeps the original gradient on `chaseBackground`.
      '';
    };

    chaseBackground = mkOption {
      type = types.str;
      default = "1f1e23";
      example = "#2b2b2b";
      description = ''
        Hex colour (with or without the leading `#`) for the splash
        background, used when `chaseScheme` is `null`. Default is `1f1e23`
        (a dark grey close to the wallpaper's base05 — not pure black).
        Ignored when `chaseScheme` is set; the scheme provides its own
        background.
      '';
    };
  };

  config.boot.plymouth = {
    enable = true;
    theme = cfg.chaseTheme;
    themePackages = [
      (mkChase {
        name = cfg.chaseTheme;
        steps = 4;
        ticks = 4;
        trail = cfg.chaseTrail;
        dim = 0.3;
        height = cfg.chaseHeight;
        glitch =
          if cfg.chaseTheme == "nixos-chase-glitch"
          then 2
          else 0;
      })
    ];
  };
}
