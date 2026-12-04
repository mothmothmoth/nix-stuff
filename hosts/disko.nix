{
  fileSystems."/nix".neededForBoot  = true;
  fileSystems."/persistent".neededForBoot = true;
  systemd.tmpfiles.rules = [ "d /games-nvme 0755 jesse users -" ];

  disko.devices.nodev = {
    "/" = {
      fsType = "tmpfs";
      mountOptions = [
        "size=25%"
        "mode=755"
      ];
    };

    "/home" = {
      fsType = "tmpfs";
      mountOptions = [
        "size=50%"
        "mode=755"
      ];
    };
  };

  disko.devices.disk.main = {
    type = "disk";
    # device id set per host
    content = {
      type = "gpt";
      partitions = {
        ESP = {
          priority = 1;
          name = "ESP";
          start = "1M";
          end = "512M";
          type = "EF00";
          content = {
            type = "filesystem";
            format = "vfat";
            mountpoint = "/boot";
            mountOptions = [ "umask=0077" ];
          };
        };

        root = {
          size = "100%";
          content = {
            type = "btrfs";
            extraArgs = [ "-f" ];
            subvolumes = {
              "@persistent" = {
                mountpoint = "/persistent";
                mountOptions = [  "compress=zstd" "noatime" ];
              };
              "@nix" = {
                mountpoint = "/nix";
                mountOptions = [ "compress=zstd" "noatime" ];
              };

              "@games" = {
                mountpoint = "/games-nvme";
                mountOptions = [ "compress=zstd" "noatime" ];
              };

              "@swap" = {
                mountpoint = "/swap";
                swap.swapfile.size = "8G";
              };
            };
          };
        };
      };
    };
  };
}
