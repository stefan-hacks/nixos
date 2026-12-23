# Audio through PipeWire.
{lib, ...}: {
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    pulse.enable = true;
    extraConfig.pipewire."10-disable-x11-bell"."context.properties"."module.x11.bell" = false;
  };
}
