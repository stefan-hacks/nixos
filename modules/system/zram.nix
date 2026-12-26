# Compressed swap in RAM.
{lib, ...}: {
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  # With ZRAM, swapping to compressed RAM is fast, so we can be more
  # aggressive about moving idle pages out of regular RAM than with disk swap.
  boot.kernel.sysctl = {
    "vm.swappiness" = lib.mkDefault 180;
    "vm.page-cluster" = lib.mkDefault 0;
  };
}
