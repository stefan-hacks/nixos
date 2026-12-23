# Battery-powered additions.
{lib, ...}: {
  imports = [
    ../modules/system/irqbalance.nix
  ];
}
