# Laptop power management — ghost host (AMD).
# GNOME power modes are handled by power-profiles-daemon.
_: {
  services = {
    # IRQ balancing across cores.
    irqbalance.enable = true;

    # Early OOM killer — prevents system hard-freeze under memory pressure.
    # Frees memory by killing the largest consumer before the kernel OOM kicks in.
    earlyoom = {
      enable = true;
      freeMemThreshold = 5; # % of RAM remaining before acting
    };

    # Weekly SSD TRIM for NVMe longevity and performance.
    fstrim.enable = true;
  };

  # Clean /tmp on every boot.
  boot.tmp.cleanOnBoot = true;
}
