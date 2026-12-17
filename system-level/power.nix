# Laptop power management — ghost only (Intel Tiger Lake HP EliteBook 840 G8).
# NOTE: thermald and power-profiles-daemon do NOT conflict.
#   thermald      → Intel thermal emergency throttling
#   p-p-daemon    → GNOME power mode switching (balanced/performance/battery)
_: {
  # Intel Dynamic Platform and Thermal Framework — prevents thermal throttling
  # under sustained CPU load. Complements power-profiles-daemon.
  services = {
    thermald.enable = true;

    # IRQ balancing for asymmetric cores (Tiger Lake P-series)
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
