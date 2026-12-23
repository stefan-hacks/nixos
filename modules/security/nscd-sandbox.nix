# Sandbox the name service cache daemon.
_: {
  systemd.services.nscd.serviceConfig = {
    ProtectKernelModules = true;
    ProtectKernelTunables = true;
    ProtectControlGroups = true;
    SystemCallArchitectures = "native";
  };
}
