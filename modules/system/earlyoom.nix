# Kill the largest process before memory exhaustion freezes the system.
_: {
  services.earlyoom = {
    enable = true;
    freeMemThreshold = 5;
  };
}
