# sudo policy.
{lib, ...}: {
  security.sudo.execWheelOnly = true;
}
