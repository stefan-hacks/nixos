# Laptop power management — ghost host.
#
# Intel (HP EliteBook 840 G8 — Tiger Lake i5):
#   thermald     → Intel thermal emergency throttling
#   irqbalance   → IRQ balancing for asymmetric cores (Tiger Lake P-series)
#
# AMD (HP EliteBook 845 G8 — Ryzen 7 PRO 5850U):
#   thermald is Intel-specific and NOT needed on AMD.
#   power-profiles-daemon still works (GNOME power modes).
#   For advanced AMD tuning, consider tuned or power-profiles-daemon.
#
# NOTE: thermald and power-profiles-daemon do NOT conflict.
#   thermald      → Intel thermal emergency throttling
#   p-p-daemon    → GNOME power mode switching (balanced/performance/battery)
_: {
  services = {
    # Intel: thermald.enable = true;
    # AMD:   thermald is not needed (no Intel DPTF).
    # thermald.enable = true;

    # IRQ balancing — useful on both Intel (asymmetric cores) and AMD.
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
