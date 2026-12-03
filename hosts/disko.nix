{
  fileSystems."/nix".neededForBoot  = true;
  fileSystems."/presistent".neededForBoot = true;

  disko.devices.nodev = {
    "/" = {
      fsType = "tmpfs";
      mountOptions = [
        "size=25%"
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
                mountOptions = [  "subvol=persistent" "compress=zstd" "noatime" ];
              };

              "@home" = {
                mountpoint = "/home";
                mountOptions = [ "subvol=home" "compress=zstd" "noatime" ];
              };

              "@nix" = {
                mountpoint = "/nix";
                mountOptions = [ "subvol=nix" "compress=zstd" "noatime" ];
              };

              "@games" = {
                mountpoint = "/games-nvme";
                mountOptions = [ "subvol=games" "compress=zstd" "noatime" ];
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
