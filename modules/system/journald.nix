# System-wide journal size limits.
{...}: {
  services.journald.settings.Journal = {
    SystemMaxUse = "512M";
    MaxFileSec = "1week";
  };
}
