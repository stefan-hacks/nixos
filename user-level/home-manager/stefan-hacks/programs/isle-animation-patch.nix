# isle-animation-patch.nix — Patch upstream Isle's JS animation timings post-install.
# Keeps us on upstream source while making the island feel snappier.
{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: let
  # Build Isle from the upstream flake input, then patch animation constants.
  islePatched =
    (pkgs.callPackage "${inputs.isle}/nix/package.nix" {
      src = inputs.isle;
      version = "1.9.0";
    })
    .overrideAttrs (old: {
      postInstall =
        (old.postInstall or "")
        + ''
          ext="$out/share/gnome-shell/extensions/isle@zickrian.github.io"

          # expanded.js — page slides, hover delays, warm-up timings
          sed -i \
            -e 's/const HOVER_TAB_MS = 150;/const HOVER_TAB_MS = 100;/' \
            -e 's/const HOVER_TAB_AFTER_OPEN_MS = 400;/const HOVER_TAB_AFTER_OPEN_MS = 280;/' \
            -e 's/const SLIDE_DURATION = 260;/const SLIDE_DURATION = 180;/' \
            -e 's/const OPEN_WARM_MS = 600;/const OPEN_WARM_MS = 420;/' \
            -e 's/const OPEN_WARM_STEP_MS = 60;/const OPEN_WARM_STEP_MS = 42;/' \
            -e 's/const WHEEL_REPEAT_MS = 200;/const WHEEL_REPEAT_MS = 140;/' \
            -e 's/const GESTURE_GAP_MS = 180;/const GESTURE_GAP_MS = 120;/' \
            "$ext/src/expanded.js"

          # compact.js — song transitions, clock/sign fades
          sed -i \
            -e 's/const SONG_OUT_MS = 160;/const SONG_OUT_MS = 100;/' \
            -e 's/const SONG_IN_DELAY_MS = 200;/const SONG_IN_DELAY_MS = 100;/' \
            -e 's/const SONG_IN_MS = 320;/const SONG_IN_MS = 180;/' \
            -e 's/duration: 200,/duration: 120,/g' \
            -e 's/duration: 150,/duration: 100,/g' \
            "$ext/src/compact.js"

          # island.js — cross-fade, auto-hide
          sed -i \
            -e 's/const FADE_OUT = 160;/const FADE_OUT = 110;/' \
            -e 's/const FADE_IN = 320;/const FADE_IN = 220;/' \
            -e 's/const AUTO_HIDE_UP = 260;/const AUTO_HIDE_UP = 180;/' \
            -e 's/const AUTO_HIDE_DOWN = 300;/const AUTO_HIDE_DOWN = 210;/' \
            "$ext/src/island.js"

          # peek.js — alert artwork, motion delays
          sed -i \
            -e 's/const ART_FADE_MS = 160;/const ART_FADE_MS = 100;/' \
            -e 's/const ANSWERED_MS = 850;/const ANSWERED_MS = 600;/' \
            -e 's/const ARMED_AFTER_MS = 500;/const ARMED_AFTER_MS = 350;/' \
            -e 's/const MOTION_DELAY = 350;/const MOTION_DELAY = 250;/' \
            -e 's/const LEVEL_DELAY = 200;/const LEVEL_DELAY = 140;/' \
            "$ext/src/peek.js"

          # notifications.js — card fold-away, swipe, stagger
          sed -i \
            -e 's/const LEAVE_MS = 240;/const LEAVE_MS = 160;/' \
            -e 's/const STAGGER_MS = 24;/const STAGGER_MS = 16;/' \
            -e 's/const STAGGER_MAX_MS = 144;/const STAGGER_MAX_MS = 96;/' \
            -e 's/const EMPTY_FADE_MS = 180;/const EMPTY_FADE_MS = 120;/' \
            -e 's/const SWIPE_BACK_MS = 180;/const SWIPE_BACK_MS = 120;/' \
            -e 's/const SWIPE_GAP_MS = 180;/const SWIPE_GAP_MS = 120;/' \
            "$ext/src/pages/notifications.js"

          # home.js — reminder ticks, strikes
          sed -i \
            -e 's/const TICK_LINGER_MS = 900;/const TICK_LINGER_MS = 630;/' \
            -e 's/const STRIKE_MS = 180;/const STRIKE_MS = 120;/' \
            -e 's/duration: 200,/duration: 140,/g' \
            "$ext/src/pages/home.js"

          # voice.js — mic button scale
          sed -i \
            -e 's/duration: 220,/duration: 160,/' \
            "$ext/src/voice.js"

          # widgets.js — progress bars, bounces
          sed -i \
            -e 's/duration: this._progress > 0 ? 300 : 1000,/duration: this._progress > 0 ? 210 : 700,/' \
            -e 's/duration: 450,/duration: 315,/' \
            -e 's/(180 + Math.random() * 220)/(126 + Math.random() * 154)/' \
            "$ext/src/widgets.js"
        '';
    });
in {
  programs.isle = {
    enable = true;
    package = lib.mkDefault islePatched;
  };
}
