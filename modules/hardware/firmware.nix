# Device firmware, including unfree blobs.
{lib, ...}: {
  hardware.enableAllFirmware = true;
}
