# System-level declarative flatpak management via nix-flatpak.
# All GUI desktop apps listed here are installed system-wide so every user
# can launch them.  Corresponding nixpkgs packages should be REMOVED from
# system-level/packages.nix to avoid duplication.
{
  inputs,
  pkgs,
  ...
}: {
  imports = [
    inputs.nix-flatpak.nixosModules.nix-flatpak
  ];

  # FIX (2026-12-02): Firefox Flatpak 161 content sandbox crashes on NixOS.
  # The nested content process sandbox fails with EPERM when creating user
  # namespaces inside the Flatpak container. Disabling ONLY the RDD (Remote
  # Data Decoder) sandbox fixes YouTube/media while keeping tab process
  # isolation intact. The Flatpak sandbox itself still isolates Firefox from
  # the host.
  system.activationScripts.flatpak-firefox-sandbox-fix = ''
    ${pkgs.flatpak}/bin/flatpak override --system org.mozilla.firefox \
      --unset-env=MOZ_DISABLE_CONTENT_SANDBOX 2>/dev/null || true
    ${pkgs.flatpak}/bin/flatpak override --system org.mozilla.firefox \
      --env=MOZ_DISABLE_RDD_SANDBOX=1 2>/dev/null || true
  '';

  services.flatpak = {
    # Enable the flatpak subsystem (required by nix-flatpak)
    enable = true;

    # ── Remotes ──
    # Flathub is added by default; declare it explicitly so we can add extras later.
    remotes = [
      {
        name = "flathub";
        location = "https://flathub.org/repo/flathub.flatpakrepo";
      }
    ];

    # ── Packages ──
    # Each string is a flathub app ID.  Add/remove as desired.
    packages = [
      # ── Browsers ──
      "org.mozilla.firefox"
      "org.chromium.Chromium"

      # ── Productivity / Office ──
      "net.cozic.joplin_desktop"
      "org.libreoffice.LibreOffice"
      "org.onlyoffice.desktopeditors"

      # ── Communication ──
      "com.discordapp.Discord"
      "im.riot.Riot"
      "com.ktechpit.whatsie"

      # ── Media ──
      "org.videolan.VLC"
      "io.mpv.Mpv"
      "de.haeckerfelix.Shortwave"
      "org.jellyfin.JellyfinDesktop"
      "org.nickvision.tubeconverter" # Parabolic
      "org.soundconverter.SoundConverter"
      "com.rafaelmardojai.Blanket"
      "com.github.wwmm.easyeffects"

      # ── Utilities ──
      "org.qbittorrent.qBittorrent"
      "org.localsend.localsend_app"
      "io.gitlab.adhami3310.Impression"
      "net.nokyan.Resources"
      "com.usebottles.bottles"
      "com.github.tchx84.Flatseal"

      # ── Email / PIM ──
      "org.gnome.Evolution"

      # ── Security ──
      "com.onepassword.OnePassword"

      # ── User-requested additions ──
      "io.github.diegopvlk.Cine"
      "net.donnybeelo.Convey"
      "org.gnome.Connections"
    ];

    # ── Auto-updates ──
    # Update flatpaks automatically on a weekly cadence.  This is the main
    # reason to use flatpaks: versions newer than nixos-26.05 stable.
    update.auto = {
      enable = true;
      onCalendar = "weekly";
    };

    # Also update on first activation (e.g. after nixos-rebuild switch)
    update.onActivation = false;
  };
}
