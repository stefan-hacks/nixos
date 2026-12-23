# Audio through PipeWire.
_: {
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    pulse.enable = true;
    extraConfig.pipewire."10-disable-x11-bell"."context.modules" = [
      {
        name = "libpipewire-module-x11-bell";
        flags = ["disabled"];
      }
    ];
  };
}
