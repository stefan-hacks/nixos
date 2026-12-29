# Plymouth boot splash: the NixOS-logo chase theme by Daniel Tallon
# (DanielTallon/nix-packages). The upstream package hardcodes its logo file
# path in a `let` block — `.override` can't reach it — so we build our own
# derivation on top, swapping the logo for the no-text logomark from the
# same NixOS-branding release and tightening its viewBox so the snowflake
# fills the rendered image.
#
# The frames come from upstream's `logo-chase.py` and (when `chaseTheme =
# "nixos-chase-glitch"`) `logo-glitch.py`. The Plymouth script and theme
# descriptor come from `nixos-chase.script` and a small inline .plymouth.
#
# LUKS password prompt and "Booting…" / "Shutting down…" status text are
# drawn by the theme's script, so this works with the encrypted root on
# ghost as long as the initrd has KMS — amd-graphics.nix already sets
# `hardware.amdgpu.initrd.enable = true`.
#
# Options:
#   * chaseTheme      "nixos-chase" (clean) or "nixos-chase-glitch"
#   * chaseHeight     logo height in pixels (default 400)
#   * chaseTrail      lit lambda + this many glow behind (default 2; try 4)
#   * chaseBackground hex colour (no #) for the splash background; only
#                     applies when chaseScheme is null. Default is a dark
#                     grey that matches the wallpaper's palette.
#   * chaseScheme     null (default → logo on chaseBackground) |
#                     base16-schemes name | .yaml path | Stylix attrset
{
  config,
  inputs,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) mkOption types;

  upstreamSrc = inputs.nix-packages; # has logo-chase.py, logo-glitch.py, nixos-chase.script

  # The no-text logomark from the same NixOS branding release the upstream
  # uses. It has 6 <polygon> lambdas and 0 <text> elements — logo-chase.py
  # still animates the lambdas; we just lose the wordmark below the snowflake.
  logomark = pkgs.fetchurl {
    url = "https://github.com/NixOS/branding/releases/download/nixos-branding-guide-v0.2.0/nixos-logomark-default-gradient-recommended.svg";
    hash = "sha256-8+hvAZMhEOCtVXlWH9WPASbjcEDJK4N8pJBm8/w+jNU=";
  };

  # Resolve a `chaseScheme` value (null | name | path | attrset) to a file
  # path the upstream `logo-scheme.py` can read, or null for no recolouring.
  # The upstream's `schemeFile` logic is reproduced here so we can keep
  # using its scripts.
  schemeFile = let
    scheme = config.boot.plymouth.chaseScheme;
  in
    if scheme == null || scheme == "nixos"
    then null
    else if builtins.isAttrs scheme
    then
      pkgs.writeText "scheme.json" (
        builtins.toJSON (
          lib.filterAttrs (k: _: builtins.match "base0[0-9A-Fa-f]" k != null) scheme
        )
      )
    else if builtins.isPath scheme || lib.typeOf scheme == "path"
    then toString scheme
    else if builtins.match "[A-Za-z0-9][A-Za-z0-9._-]*" scheme != null
    then "${pkgs.base16-schemes}/share/themes/${scheme}.yaml"
    else throw "plymouth chaseScheme ${builtins.toJSON scheme} is not null, a base16-schemes name, a path, or a base00..base0F attrset";

  # chaseBackground → ("1f1e23", "0.122, 0.118, 0.137"). The Plymouth
  # script takes both forms (background_hex is used for the panel, background
  # is the normalized RGB triple for the script).
  chaseBgHex = let
    v = config.boot.plymouth.chaseBackground;
    h = lib.removePrefix "#" (lib.toLower v);
  in
    if builtins.stringLength h == 6
    then h
    else throw "plymouth chaseBackground ${v} is not a 6-digit hex colour (try \"1f1e23\" or \"#1f1e23\")";

  chaseBgRgb = let
    h = chaseBgHex;
    r = lib.fromHexString (lib.substring 0 2 h);
    g = lib.fromHexString (lib.substring 2 2 h);
    b = lib.fromHexString (lib.substring 4 2 h);
    round3 = x: (builtins.floor (x * 1000.0)) / 1000.0;
  in "${toString (round3 (r / 255.0))}, ${toString (round3 (g / 255.0))}, ${toString (round3 (b / 255.0))}";

  # logo-glitch.py produces *opaque* PNGs flattened onto a background color
  # (its source: `frame = Image.new("RGB", (lw + 2 * pad, lh), background)`).
  # Without a chaseScheme the script defaults that background to (0,0,0) —
  # which would cover Plymouth's `Window.SetBackgroundTopColor(0.121…)`
  # during the glitch burst. To keep `chaseBackground` ("1f1e23" by default)
  # through the burst, we hand logo-glitch.py the same colours.json shape
  # that logo-scheme.py would, just with the theme BG. The neon accents
  # stay as the upstream's hardcoded cyberpunk cyan + pink — those *are*
  # the "glitch with the theme" colors.
  chaseThemeColoursJson =
    if schemeFile == null
    then
      pkgs.writeText "chase-theme-colours.json" (builtins.toJSON {
        background = [
          (lib.fromHexString (lib.substring 0 2 chaseBgHex))
          (lib.fromHexString (lib.substring 2 2 chaseBgHex))
          (lib.fromHexString (lib.substring 4 2 chaseBgHex))
        ];
        # Upstream's logo-glitch.py NEON constant.
        neon = [[0 170 255] [255 42 109]];
      })
    else null;

  # Build a plymouth chase theme package using upstream's scripts but our logomark.
  mkChase = {
    name,
    steps,
    ticks,
    trail,
    dim,
    height,
    glitch,
  }: let
    # logo-glitch.py uses PIL (Pillow). The upstream package wraps python3
    # with `python3.withPackages (ps: [ ps.pillow ])` for that reason.
    python = pkgs.python3.withPackages (ps: [ps.pillow]);
  in
    pkgs.stdenvNoCC.mkDerivation {
      pname = "plymouth-theme-${name}";
      version = "1.0";
      src = logomark;
      dontUnpack = true;

      nativeBuildInputs = [python pkgs.resvg pkgs.optipng];

      buildPhase = ''
        # Tighten the viewBox. The upstream logo (and the logomark) ship with
        # ~4300x3990 of mostly whitespace — with the original 400px height the
        # snowflake was only ~60px. We replace the viewBox on whichever SVG
        # ends up at $logo_file so the rendered frames are dense.
        tight_viewBox() {
          sed -E 's|viewBox="(-?[0-9.]+ +){3}[0-9.]+"|viewBox="-360 -360 720 720"|' "$1"
        }

        # 1. Set up logo_file and colour vars.
        ${
          if schemeFile == null
          then ''
            # No recolour: keep the logo's own colours. Background defaults
            # to dark grey (chaseBackground) instead of pure black.
            cat ${logomark} > logo.svg
            tight_viewBox logo.svg
            background_hex=${chaseBgHex} background="${chaseBgRgb}" text="1, 1, 1"
            label="0.7, 0.7, 0.7" error="1, 0.2, 0.2" message="1, 0.75, 0.2"
            logo_file=$PWD/logo.svg
          ''
          else ''
            # Recolor the logo with the scheme; logo-scheme.py also writes
            # colours.sh (background/text/label/error/message) and colours.json
            # (for the glitch).
            ${python}/bin/python3 -I ${upstreamSrc}/plymouth-nixos-chase/logo-scheme.py \
                ${logomark} ${schemeFile} scheme
            # logo-scheme.py leaves the huge viewBox in place — tighten it.
            tight_viewBox scheme/logo.svg
            . scheme/colours.sh
            logo_file=scheme/logo.svg
          ''
        }

        # 2. Render the chase frames.
        ${python}/bin/python3 -I ${upstreamSrc}/plymouth-nixos-chase/logo-chase.py \
            "$logo_file" frames ${toString steps} ${toString trail} ${toString dim}
        for f in frames/*.svg; do
          ${pkgs.resvg}/bin/resvg --height ${toString height} "$f" "''${f%.svg}.png"
        done
        rm frames/*.svg

        # 3. Optional glitch burst per loop.
        ${lib.optionalString (glitch > 0) ''
          ${python}/bin/python3 -I ${upstreamSrc}/plymouth-nixos-chase/logo-glitch.py \
              frames glitched ${toString glitch} 1 \
              ${
            if schemeFile != null
            then "scheme/colours.json"
            else toString chaseThemeColoursJson
          }
          rm -r frames
          mv glitched frames
        ''}

        # 4. Optimise PNGs.
        ${pkgs.optipng}/bin/optipng -quiet -o1 frames/*.png
      '';

      installPhase = ''
        themedir=$out/share/plymouth/themes/${name}
        mkdir -p "$themedir"
        cp frames/frame-*.png "$themedir/"
        frame_count=$(ls frames/*.png | wc -l)

        sed -e "s/FRAME_COUNT_PLACEHOLDER/$frame_count/" \
            -e "s/TICKS_PER_FRAME_PLACEHOLDER/${toString ticks}/" \
            -e "s|BACKGROUND_PLACEHOLDER|$background|" \
            -e "s/TEXT_PLACEHOLDER/$text/" \
            -e "s/LABEL_PLACEHOLDER/$label/" \
            -e "s/ERROR_PLACEHOLDER/$error/" \
            -e "s/MESSAGE_PLACEHOLDER/$message/" \
            ${upstreamSrc}/plymouth-nixos-chase/nixos-chase.script \
            > "$themedir/${name}.script"

        cat > "$themedir/${name}.plymouth" <<EOF
        [Plymouth Theme]
        Name=${name}
        Description=NixOS logo with a light chasing around the snowflake
        ModuleName=script

        [script]
        ImageDir=$themedir
        ScriptFile=$themedir/${name}.script
        EOF

        install -Dm644 ${upstreamSrc}/plymouth-nixos-chase/LICENSE-MIT \
            $out/share/doc/${name}/LICENSE-MIT
      '';
    };
in {
  options.boot.plymouth = {
    chaseTheme = mkOption {
      type = types.enum ["nixos-chase" "nixos-chase-glitch"];
      default = "nixos-chase";
      description = ''
        Which nixos-chase splash to use as `boot.plymouth.theme`.

        - `nixos-chase` (default): the snowflake from the official NixOS
          logo (the wordmark is dropped, see `modules/boot/plymouth.nix`)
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
      default = 400;
      example = 320;
      description = ''
        Logo height in pixels. Smaller values give a smaller splash. Default
        400 is the upstream-recommended size for a 1080p screen; the rendered
        image is square (the snowflake's tight viewBox is 720×720), so width
        matches height. The viewBox is tightened by this module — without
        that, the upstream SVG's default viewBox of ~4300×3990 wastes ~85%
        of the rendered area.
      '';
    };

    chaseTrail = mkOption {
      type = types.ints.between 0 6;
      default = 2;
      example = 4;
      description = ''
        How many lambdas behind the lit one still glow with a fading trail.
        0 = only the head lambda is bright (no trailing fade). 6 = every
        lambda glows (no "off" lambda, so the chase becomes a continuous
        wave). Default 2 is what the upstream package ships.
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

  config = let
    chaseThemeName = config.boot.plymouth.chaseTheme;
    chaseGlitch =
      if chaseThemeName == "nixos-chase-glitch"
      then 2
      else 0;

    chasePackage = mkChase {
      name = chaseThemeName;
      steps = 4;
      ticks = 4;
      trail = config.boot.plymouth.chaseTrail;
      dim = 0.3;
      height = config.boot.plymouth.chaseHeight;
      glitch = chaseGlitch;
    };
  in {
    boot.plymouth = {
      enable = true;
      theme = chaseThemeName;
      themePackages = [chasePackage];
    };
  };
}
