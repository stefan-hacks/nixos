# System information and monitoring.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    btop
    fastfetch
    cpufetch
    lsof
    dmidecode
    pciutils
    usbutils
    lm_sensors
    smartmontools
    nvme-cli
    iotop
    sysstat
    strace
    ltrace
    hw-probe
    dysk
    duf
    ncdu
  ];
}
