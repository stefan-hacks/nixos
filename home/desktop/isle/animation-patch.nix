# Faster Isle animations. A warning at build time means upstream changed a line.
{
  inputs,
  lib,
  pkgs,
  ...
}: let
  islePatched = inputs.isle.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
    postInstall =
      (old.postInstall or "")
      + ''
        ext="$out/share/gnome-shell/extensions/isle@zickrian.github.io"

          substituteInPlace "$ext/src/expanded.js" \
            --replace-warn 'const HOVER_TAB_MS = 150;' 'const HOVER_TAB_MS = 100;' \
            --replace-warn 'const HOVER_TAB_AFTER_OPEN_MS = 400;' 'const HOVER_TAB_AFTER_OPEN_MS = 280;' \
            --replace-warn 'const SLIDE_DURATION = 260;' 'const SLIDE_DURATION = 180;' \
            --replace-warn 'const OPEN_WARM_MS = 600;' 'const OPEN_WARM_MS = 420;' \
            --replace-warn 'const OPEN_WARM_STEP_MS = 60;' 'const OPEN_WARM_STEP_MS = 42;' \
            --replace-warn 'const WHEEL_REPEAT_MS = 200;' 'const WHEEL_REPEAT_MS = 140;' \
            --replace-warn 'const GESTURE_GAP_MS = 180;' 'const GESTURE_GAP_MS = 120;'

          substituteInPlace "$ext/src/compact.js" \
            --replace-warn 'const SONG_OUT_MS = 160;' 'const SONG_OUT_MS = 100;' \
            --replace-warn 'const SONG_IN_DELAY_MS = 200;' 'const SONG_IN_DELAY_MS = 100;' \
            --replace-warn 'const SONG_IN_MS = 320;' 'const SONG_IN_MS = 180;' \
            --replace-warn 'duration: 200,' 'duration: 120,' \
            --replace-warn 'duration: 150,' 'duration: 100,'

          substituteInPlace "$ext/src/island.js" \
            --replace-warn 'const FADE_OUT = 160;' 'const FADE_OUT = 110;' \
            --replace-warn 'const FADE_IN = 320;' 'const FADE_IN = 220;' \
            --replace-warn 'const AUTO_HIDE_UP = 260;' 'const AUTO_HIDE_UP = 180;' \
            --replace-warn 'const AUTO_HIDE_DOWN = 300;' 'const AUTO_HIDE_DOWN = 210;'

          substituteInPlace "$ext/src/peek.js" \
            --replace-warn 'const ART_FADE_MS = 160;' 'const ART_FADE_MS = 100;' \
            --replace-warn 'const ANSWERED_MS = 850;' 'const ANSWERED_MS = 600;' \
            --replace-warn 'const ARMED_AFTER_MS = 500;' 'const ARMED_AFTER_MS = 350;' \
            --replace-warn 'const MOTION_DELAY = 350;' 'const MOTION_DELAY = 250;' \
            --replace-warn 'const LEVEL_DELAY = 200;' 'const LEVEL_DELAY = 140;'

          substituteInPlace "$ext/src/pages/notifications.js" \
            --replace-warn 'const LEAVE_MS = 240;' 'const LEAVE_MS = 160;' \
            --replace-warn 'const STAGGER_MS = 24;' 'const STAGGER_MS = 16;' \
            --replace-warn 'const STAGGER_MAX_MS = 144;' 'const STAGGER_MAX_MS = 96;' \
            --replace-warn 'const EMPTY_FADE_MS = 180;' 'const EMPTY_FADE_MS = 120;' \
            --replace-warn 'const SWIPE_BACK_MS = 180;' 'const SWIPE_BACK_MS = 120;' \
            --replace-warn 'const SWIPE_GAP_MS = 180;' 'const SWIPE_GAP_MS = 120;'

          substituteInPlace "$ext/src/pages/home.js" \
            --replace-warn 'const TICK_LINGER_MS = 900;' 'const TICK_LINGER_MS = 630;' \
            --replace-warn 'const STRIKE_MS = 180;' 'const STRIKE_MS = 120;' \
            --replace-warn 'duration: 200,' 'duration: 140,'

          substituteInPlace "$ext/src/widgets.js" \
            --replace-warn '(180 + Math.random() * 220)' '(126 + Math.random() * 154)'
      '';
  });
in {
  programs.isle = {
    enable = true;
    package = lib.mkForce islePatched;
  };
}
