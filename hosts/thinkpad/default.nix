{
  imports = [ ./hardware-configuration.nix ];
  networking.hostName = "thinkpad";
  disko.devices.disk.main.device = "/dev/disk/by-id/nvme-Micron_MTFDKBA512TFK_22113607EC1F";
}
