# Debian and Rocky practice containers, reachable over SSH on localhost.
# Requires podman.nix. Only authorized_keys is shared, never private keys.
{username, ...}: {
  imports = [./podman.nix];

  systemd.tmpfiles.rules = [
    "d /home/${username}/.ssh 0700 ${username} users -"
    "f /home/${username}/.ssh/authorized_keys 0600 ${username} users -"
  ];

  virtualisation = {
    # ── Declarative containers via podman backend ──
    oci-containers = {
      backend = "podman";
      containers = {
        debian = {
          image = "docker.io/library/debian:latest";
          autoStart = true;
          ports = ["127.0.0.1:2222:22"];
          volumes = [
            "/home/${username}/.ssh/authorized_keys:/tmp/host-ssh/authorized_keys:ro"
          ];
          # Run setup inside the container (no access to host /nix/store)
          cmd = [
            "bash"
            "-c"
            ''
              set -e
              export DEBIAN_FRONTEND=noninteractive
              apt-get update -qq
              apt-get install -y -qq openssh-server

              mkdir -p /var/run/sshd

              {
                echo "PermitRootLogin prohibit-password"
                echo "PasswordAuthentication no"
                echo "PubkeyAuthentication yes"
                echo "AuthorizedKeysFile /tmp/host-ssh/authorized_keys"
              } >> /etc/ssh/sshd_config

              # Copy host SSH keys for key-based auth instead of hardcoded password
              if [ -f /tmp/host-ssh/authorized_keys ]; then
                mkdir -p /root/.ssh
                cp /tmp/host-ssh/authorized_keys /root/.ssh/authorized_keys
                chmod 700 /root/.ssh
                chmod 600 /root/.ssh/authorized_keys
              fi

              [ ! -f /etc/ssh/ssh_host_ed25519_key ] && ssh-keygen -A

              exec /usr/sbin/sshd -D
            ''
          ];
        };

        rocky = {
          image = "docker.io/library/rockylinux:9";
          autoStart = true;
          ports = ["127.0.0.1:2223:22"];
          volumes = [
            "/home/${username}/.ssh/authorized_keys:/tmp/host-ssh/authorized_keys:ro"
          ];
          cmd = [
            "bash"
            "-c"
            ''
              set -e
              dnf install -y openssh-server

              mkdir -p /var/run/sshd

              {
                echo "PermitRootLogin prohibit-password"
                echo "PasswordAuthentication no"
                echo "PubkeyAuthentication yes"
                echo "AuthorizedKeysFile /tmp/host-ssh/authorized_keys"
              } >> /etc/ssh/sshd_config

              # Copy host SSH keys for key-based auth instead of hardcoded password
              if [ -f /tmp/host-ssh/authorized_keys ]; then
                mkdir -p /root/.ssh
                cp /tmp/host-ssh/authorized_keys /root/.ssh/authorized_keys
                chmod 700 /root/.ssh
                chmod 600 /root/.ssh/authorized_keys
              fi

              [ ! -f /etc/ssh/ssh_host_ed25519_key ] && ssh-keygen -A

              exec /usr/sbin/sshd -D
            ''
          ];
        };
      };
    };
  };
}
