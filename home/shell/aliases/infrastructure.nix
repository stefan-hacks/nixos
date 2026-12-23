# Terraform, Ansible and direnv.
{lib, ...}: {
  programs.bash.shellAliases = {
    tf = "terraform";
    tfi = "terraform init";
    tfp = "terraform plan";
    tfa = "terraform apply";
    tfd = "terraform destroy";
    tfv = "terraform validate";
    tff = "terraform fmt -recursive";
    ap = "ansible-playbook";
    apc = "ansible-playbook --check --diff";
    ai = "ansible-inventory --graph";
    alint = "ansible-lint";
    dra = "direnv allow";
    drr = "direnv reload";
  };
}
