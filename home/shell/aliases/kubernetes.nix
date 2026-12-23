# kubectl, k9s and Helm.
{lib, ...}: {
  programs.bash.shellAliases = {
    k = "kubectl";
    kg = "kubectl get";
    kgp = "kubectl get pods -o wide";
    kgn = "kubectl get nodes -o wide";
    kd = "kubectl describe";
    kaf = "kubectl apply -f";
    kdf = "kubectl delete -f";
    kl = "kubectl logs -f";
    kx = "kubectl exec -it";
    kctx = "kubectl config use-context";

    ks = "k9s";
    hl = "helm";
    hli = "helm install";
    hlun = "helm uninstall";
    hlst = "helm status";
    kns = "kubens";
    kctxn = "kubectx";

    gk = "k9s";
  };
}
