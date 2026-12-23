# Infrastructure as code.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    ansible
    terraform
    opentofu
    lazydocker
  ];
}
