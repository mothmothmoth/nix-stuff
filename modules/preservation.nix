{
  boot.tmp.cleanOnBoot = true;

  preservation = {
    enable = true;

    preserveAt."/persistent" = {
      files = [
        { file = "/etc/machine-id"; inInitrd = true; }
      ];

      directories = [
        "/var/lib/systemd/timers"
        "/var/lib/systemd/random-seed"
        "/var/lib/systemd/backlight"
        "/var/lib/nixos"
        "/var/log"
        "/var/lib/upower"
        "/var/lib/bluetooth"
        "/var/lib/NetworkManager"
        "/etc/NetworkManager/system-connections"
        { directory = "/tmp"; mode = "1777"; }
      ];
    };
  };
}
