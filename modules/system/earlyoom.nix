# Kill the largest process before memory exhaustion freezes the system.
{lib, ...}: {
  services.earlyoom = {
    enable = true;
    freeMemThreshold = 5;
  };
}
