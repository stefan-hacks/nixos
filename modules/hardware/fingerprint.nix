# Fingerprint reader (fprintd). Import from a host that has a supported sensor.
# ghost: Synaptics 06cb:00f0, supported by upstream libfprint (no TOD driver).
# If enrollment fails with "enroll-unknown-error", update the reader firmware
# first, then re-run `fprintd-enroll`.
{pkgs, ...}: {
  services.fprintd.enable = true;

  # Lets the GNOME fingerprint settings panel find GDM.
  services.desktopManager.gnome.sessionPath = [pkgs.gdm];
}
