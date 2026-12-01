# Audio configuration
{...}: {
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
}
