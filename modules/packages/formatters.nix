# Code formatters.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    alejandra
    rustfmt
    shfmt
    ruff
    stylua
    black
    isort
    prettier
    gofumpt
    gotools
  ];
}
