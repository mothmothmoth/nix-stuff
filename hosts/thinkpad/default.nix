{
  imports = [ ./hardware-configuration.nix ];
  networking.hostName = "thinkpad";
  disko.devices.disk.main.device = "/dev/disk/by-id/nvme-Micron_MTFDKBA512TFK_22113607EC1F";
  services.thermald.enable = true;
  services.tlp.enable = true;
  services.tlp.pd.enable = true;
  services.power-profiles-daemon.enable = false;
  services.tuned.enable = false;

  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };
}
