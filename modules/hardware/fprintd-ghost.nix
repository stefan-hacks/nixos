# Fingerprint reader for ghost (HP EliteBook 845) — Synaptics 06cb:00f0.
# The sensor is detected by upstream libfprint, but on some EliteBook 840/845 G8 units
# enrollment can fail with "enroll-unknown-error" unless the firmware has been updated
# (e.g. from Windows or HP Linux Imaging and Printing). If enrollment fails here, update
# the reader firmware first, then re-run `fprintd-enroll`.
{
  lib,
  pkgs,
  ...
}: {
  services.fprintd.enable = true;

  # The 06cb:00f0 reader is supported directly by upstream libfprint; no TOD driver needed.
  # If a future sensor needs TOD, uncomment the two lines below and set the correct driver.
  # services.fprintd.tod.enable = true;
  # services.fprintd.tod.driver = pkgs.libfprint-2-tod1-goodix;

  # GNOME fingerprint settings panel needs gdm in the session path and the user in the input group.
  services.desktopManager.gnome.sessionPath = [pkgs.gdm];
}
