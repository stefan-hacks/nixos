# Suppress kernel and systemd boot messages.
_: {
  boot.kernelParams = [
    "quiet"
    "systemd.show_status=auto"
    "rd.systemd.show_status=auto"
    "vt.global_cursor_default=0"
  ];
}
