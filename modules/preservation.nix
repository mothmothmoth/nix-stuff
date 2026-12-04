{
  boot.tmp.cleanOnBoot = true;
  systemd.suppressedSystemUnits = [ "systemd-machine-id-commit.service" ]; # we persist it already
  systemd.tmpfiles.rules = [
    "d /home/jesse 0700 jesse users -"
  ];

  preservation = {
    enable = true;

    preserveAt."/persistent" = {
      files = [
        { file = "/etc/machine-id"; inInitrd = true; }
        { file = "/var/lib/systemd/random-seed"; how = "symlink"; inInitrd = true; }
        ".config/katerc"
      ];

      directories = [
        "/var/lib/systemd/timers"
        "/var/lib/systemd/backlight"
        "/var/lib/systemd/rfkill"
        "/var/lib/systemd/coredump"
        "/var/log"
        "/var/lib/upower"
        "/var/lib/bluetooth"
        "/var/lib/NetworkManager"
        "/etc/NetworkManager/system-connections"
        { directory = "/var/lib/nixos"; inInitrd = true; }
        { directory = "/tmp"; mode = "1777"; }
      ];

      users.jesse = {
        directories = [
          "Documents"
          "Downloads"
          "Pictures"
          "nixos-config"
          ".ssh"
          ".mozilla"
          ".config/mozilla"
          ".config/vesktop"
          ".config/gh"
          ".local/share/fish"
          ".local/share/Steam"
          ".steam"

          ".cache/nix"
          ".cache/mozilla"
          ".cache/mesa_shader_cache"
          ".cache/mesa_shader_cache_db"
          ".cache/radv_builtin_shaders"
        ];
      };
    };
  };
}
