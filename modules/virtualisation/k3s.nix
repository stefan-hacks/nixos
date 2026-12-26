# Single-node k3s practice cluster.
{pkgs, ...}: {
  # ── K3s lightweight Kubernetes ──
  services.k3s = {
    enable = true;
    role = "server";
    # Readable by wheel only; the kubeconfig grants cluster admin.
    extraFlags = "--write-kubeconfig-mode 640 --write-kubeconfig-group wheel";
  };

  # ── Kubernetes tooling ──
  environment.systemPackages = with pkgs; [
    kubectl
    kubernetes-helm
    k9s
    stern
    kubectx
  ];

  # Default kubectl to k3s kubeconfig
  environment.sessionVariables.KUBECONFIG = "/etc/rancher/k3s/k3s.yaml";
}
