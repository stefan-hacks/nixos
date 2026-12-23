# Sandbox the name service cache daemon.
{lib, ...}: {
  systemd.services.nscd.serviceConfig = {
    ProtectKernelModules = true;
    ProtectKernelTunables = true;
    ProtectControlGroups = true;
    SystemCallArchitectures = "native";
  };
}
