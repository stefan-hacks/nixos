# Audio configuration
_: {
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;

    # Disable X11 bell module.
    extraConfig.pipewire."10-disable-x11-bell" = {
      "context.modules" = [
        {
          name = "libpipewire-module-x11-bell";
          flags = ["disabled"];
        }
      ];
    };
  };

  # FIX (2026-12-01): Ensure PipeWire user service waits for RTKit before starting.
  # During shutdown, PipeWire tries to acquire realtime scheduling via RTKit, but
  # RTKit may have already exited, causing "RTKit error: NameHasNoOwner". This
  # ordering ensures RTKit is available when PipeWire needs it.
  # To revert: remove this systemd.user.services block.
  systemd.user.services.pipewire = {
    after = ["rtkit-daemon.service"];
    wants = ["rtkit-daemon.service"];
  };
}
