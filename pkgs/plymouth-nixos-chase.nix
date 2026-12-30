# Builds the nixos-chase Plymouth theme: upstream animation scripts
# (DanielTallon/nix-packages) with the no-text NixOS logomark.
# Options that feed this live in modules/boot/plymouth.nix.
{
  lib,
  pkgs,
  upstreamSrc, # has logo-chase.py, logo-glitch.py, nixos-chase.script
  chaseScheme,
  chaseBackground,
}: let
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
    scheme = chaseScheme;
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
    v = chaseBackground;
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
  # during the glitch burst. To keep chaseBackground through the burst, hand
  # logo-glitch.py the same colours.json shape logo-scheme.py would produce,
  # just with the theme BG. The neon accents stay as upstream's hardcoded
  # cyberpunk cyan + pink — those *are* the "glitch" colors.
  chaseThemeColoursJson =
    if schemeFile == null
    then
      pkgs.writeText "chase-theme-colours.json" (builtins.toJSON {
        background = [
          (lib.fromHexString (lib.substring 0 2 chaseBgHex))
          (lib.fromHexString (lib.substring 2 2 chaseBgHex))
          (lib.fromHexString (lib.substring 4 2 chaseBgHex))
        ];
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
in
  mkChase
