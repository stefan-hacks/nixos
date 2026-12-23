# Spread interrupts across CPU cores.
{lib, ...}: {
  services.irqbalance.enable = true;
}
