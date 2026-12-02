# system-level/steelseries.nix — SteelSeries GG for Linux (gg-linux)
# Unofficial Linux port of SteelSeries GG: Engine, Sonar, Moments, Prism & GameSense.
# Uses the official AppImage release from: https://github.com/TheWoomy27/steelseries-gg-linux
{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.hardware.steelseries;

  # Latest release: v0.2.0 (2026-11-20)
  appimage = pkgs.fetchurl {
    url = "https://github.com/TheWoomy27/steelseries-gg-linux/releases/download/v0.2.0/SteelSeries_GG-0.2.0-x86_64.AppImage";
    sha256 = "e2d45206bf7f13b4108d02f3f97387325a0dc276886f650e50c1ee5350b3510c";
  };

  # Wrapper that runs the AppImage through appimage-run
  steelseries-gg = pkgs.writeShellScriptBin "steelseries-gg" ''
    exec ${pkgs.appimage-run}/bin/appimage-run ${appimage} "$@"
  '';

  # Wrapper for ggd (the daemon) — runs the AppImage with "ggd" argument
  steelseries-ggd = pkgs.writeShellScriptBin "steelseries-ggd" ''
    exec ${pkgs.appimage-run}/bin/appimage-run ${appimage} ggd "$@"
  '';

  # Wrapper for ggctl (CLI tool)
  steelseries-ggctl = pkgs.writeShellScriptBin "steelseries-ggctl" ''
    exec ${pkgs.appimage-run}/bin/appimage-run ${appimage} ggctl "$@"
  '';
in {
  options.hardware.steelseries = {
    enable = lib.mkEnableOption "SteelSeries GG for Linux (keyboard/mouse configuration)";

    user = lib.mkOption {
      type = lib.types.str;
      default = "stefan-hacks";
      description = "Username that owns SteelSeries devices (for udev ACLs and input group).";
    };
  };

  config = lib.mkIf cfg.enable {
    # ── Packages ──
    environment.systemPackages = [
      steelseries-gg
      steelseries-ggd
      steelseries-ggctl
      pkgs.appimage-run
    ];

    # ── Udev rules ──
    # Give the logged-in user access to SteelSeries HID devices.
    # Vendor 0x1038 = SteelSeries (USB), 0x0111 = SteelSeries (Bluetooth).
    services.udev.extraRules = ''
      # SteelSeries HID raw devices (USB)
      KERNEL=="hidraw*", ATTRS{idVendor}=="1038", MODE="0660", GROUP="input", TAG+="uaccess"
      # SteelSeries HID raw devices (Bluetooth)
      KERNEL=="hidraw*", KERNELS=="0005:0111:*", MODE="0660", GROUP="input", TAG+="uaccess"
      # SteelSeries USB devices
      SUBSYSTEM=="usb", ATTRS{idVendor}=="1038", MODE="0660", GROUP="input", TAG+="uaccess"
      # SteelSeries mouse input (for motion/rotation)
      SUBSYSTEM=="input", KERNEL=="event*", ATTRS{idVendor}=="1038", ENV{ID_INPUT_MOUSE}=="1", MODE="0660", GROUP="input", TAG+="uaccess"
      SUBSYSTEM=="input", KERNEL=="event*", KERNELS=="0005:0111:*", ENV{ID_INPUT_MOUSE}=="1", MODE="0660", GROUP="input", TAG+="uaccess"
      # Virtual uinput (macros and motion playback)
      KERNEL=="uinput", SUBSYSTEM=="misc", MODE="0660", GROUP="input", TAG+="uaccess"
    '';

    # ── User group ──
    # Macro recording reads keyboard/mouse via the input group.
    users.users."${cfg.user}".extraGroups = ["input"];

    # ── ggd user service ──
    # The daemon emulates the Windows SteelSeries Engine API.
    systemd.user.services.steelseries-ggd = {
      description = "SteelSeries GG daemon (ggd)";
      after = ["graphical-session-pre.target"];
      wantedBy = ["graphical-session.target"];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${steelseries-ggd}/bin/steelseries-ggd";
        Restart = "on-failure";
        RestartSec = 5;
      };
    };

    # ── FUSE ──
    # AppImage needs FUSE to mount itself.
    boot.supportedFilesystems = ["fuse"];
  };
}
