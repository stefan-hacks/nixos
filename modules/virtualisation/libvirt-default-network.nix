# Define and start the libvirt NAT network.
{pkgs, ...}: {
  networking.firewall.trustedInterfaces = ["virbr0"];

  systemd.services.libvirt-default-network = {
    description = "Define and start the libvirt default network";
    wantedBy = ["multi-user.target"];
    after = ["libvirtd.service"];
    requires = ["libvirtd.service"];
    path = [pkgs.libvirt pkgs.gnugrep];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      virsh net-list --all --name | grep -qx default || virsh net-define ${./libvirt-default-network.xml}
      virsh net-autostart default
      virsh net-list --name | grep -qx default || virsh net-start default
    '';
    preStop = "virsh net-destroy default || true";
  };
}
