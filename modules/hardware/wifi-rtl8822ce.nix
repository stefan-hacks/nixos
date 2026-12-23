# Stability settings for the Realtek RTL8822CE Wi-Fi card.
{lib, ...}: {
  # Power saving on this card causes latency spikes and dropouts.
  networking.networkmanager.wifi.powersave = false;

  boot.extraModprobeConfig = ''
    options rtw88_core disable_lps_deep=Y
    options rtw88_pci disable_aspm=Y
  '';
}
