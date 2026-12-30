# Suppress kernel and systemd boot messages so the splash stays clean.
# Messages are still in the journal: journalctl -b
{lib, ...}: {
  boot = {
    consoleLogLevel = lib.mkDefault 0;
    kernelParams = [
      "quiet"
      "systemd.show_status=auto"
      "rd.systemd.show_status=auto"
      "vt.global_cursor_default=0"
    ];
  };
}
